
package ppp.ppp.ppp.servlet;

import org.apache.commons.fileupload2.core.FileItemInput;
import org.apache.commons.fileupload2.core.FileItemInputIterator;
import org.apache.commons.fileupload2.core.FileUploadException;

import org.apache.commons.fileupload2.jakarta.servlet6.JakartaServletFileUpload;
import org.apache.commons.fileupload2.core.DiskFileItemFactory;
import org.apache.commons.fileupload2.core.FileItem;

import java.io.File;
import java.io.InputStream;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.util.List;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

import java.util.logging.Logger;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.inject.Inject;
import jakarta.enterprise.context.RequestScoped;

import java.io.IOException;
import javax.imageio.ImageIO;
import java.awt.Image;
import java.awt.Graphics2D;
import java.awt.Color;
import java.awt.RenderingHints;
import java.awt.geom.AffineTransform;
import java.awt.image.BufferedImage;
import ws.schild.jave.Encoder;
import ws.schild.jave.MultimediaObject;
import ws.schild.jave.encode.EncodingAttributes;
import ws.schild.jave.encode.VideoAttributes;
import ws.schild.jave.info.VideoSize;

import com.drew.imaging.ImageMetadataReader;
import com.drew.metadata.Metadata;
import com.drew.metadata.exif.ExifIFD0Directory;

/**
 * Lllll
 *
 * This is a request-scoped CDI utility class for handling multipart file uploads in a servlet
 * environment (using Apache Commons FileUpload).
 * It provides methods that parse form fields into request attributes and process the uploaded
 * file in various ways:
 *
 * - Return its input stream
 * - Save it to a temp directory
 * - Save + move it to a target location
 * - Create an image thumbnail
 * - Handle video upload (save as MP4, extract first frame, create video thumbnail)
 * - Handle image upload (create thumbnail + optionally resize the main image if it exceeds
 *   a size limit)
 *
 * All file operations use a configurable temp directory from a system property.
 *
 * @author Aaaaa
 * @author <a href="mailto:aaaaa@ddddd">Aaaaa</a>
 * @version 1.0
 * @version $Id$
 */

@RequestScoped
public class CommonLib
{

    @Inject
    private Logger log;

    private int thumbHeight = 150;
    private int maxPicSize = 1024;

    public InputStream loadFileUpload(HttpServletRequest req) {

        DiskFileItemFactory factory = DiskFileItemFactory.builder().get();
        JakartaServletFileUpload upload = new JakartaServletFileUpload(factory);

        try {
            List<FileItem> items = upload.parseRequest(req);
            for (FileItem item : items) {

                if (!item.isFormField()) {
                    log.info("setAttribute name filePath value = " + item.getName());
                    req.setAttribute("filePath", item.getName());
                    return item.getInputStream();
                }
            }

        } catch (Exception e) {
            log.warning("loadFileUpload Exception detected. " + e.getMessage());
        }
        return null;
    }

    /**
     * Load the temp file and req with key-values for processing of a file upload.
     *
     * @param req is the HttpServletRequest containing the parameters.
     */
    public void doFileUpload(HttpServletRequest req) {
        DiskFileItemFactory factory = DiskFileItemFactory.builder().get();
        JakartaServletFileUpload upload = new JakartaServletFileUpload(factory);
        try {
            List<FileItem> items = upload.parseRequest(req);
            for (FileItem item : items) {
                if (item.isFormField()) {
                    String name = item.getFieldName();
                    String value = item.getString();
                    log.info("setAttribute name = " + name + " value = " + value);
                    req.setAttribute(name, value);
                } else {
                    log.info("setAttribute name = filePath  value = " + item.getName());
                    req.setAttribute("filePath", item.getName());
                    String tempDir = System.getProperty("com.sw-builder.sync.app.temp.dir");
                    File uploadedFile = new File(tempDir + item.getName());
                    log.info("file to upload = " + uploadedFile.getAbsolutePath());
                    try (InputStream uploadedStream = item.getInputStream();
                         FileOutputStream outStream = new FileOutputStream(uploadedFile)) {
                        byte[] buffer = new byte[8 * 1024];
                        int bytesRead;
                        while ((bytesRead = uploadedStream.read(buffer)) != -1) {
                            outStream.write(buffer, 0, bytesRead);
                        }
                    }
                }
            }
        } catch (Exception e) {
            log.warning("doFileUpload Exception detected. " + e.getMessage());
        }
    }

    /**
     * Load the temp file and req with key-values for processing of a file upload.
     *
     * @param req is the HttpServletRequest containing the parameters.
     */
    public void doFileUploadSync(HttpServletRequest req, File upFile)
    {
      File uploadedFile = upFile;

      try {

        DiskFileItemFactory factory = DiskFileItemFactory.builder().get();
        JakartaServletFileUpload upload = new JakartaServletFileUpload(factory);
        List<FileItem> items = upload.parseRequest(req);

        for (FileItem item : items) {

          if (item.isFormField()) {
              String name = item.getFieldName();
              String value = item.getString();
              log.info("setAttributeSync name = " + name + " value = " + value);
              req.setAttribute(name, value);
          } else {
              String tempDir = System.getProperty("com.sw-builder.sync.app.temp.dir");
              uploadedFile = new File(tempDir + item.getName());
              log.info("setAttributeSync name = filePath  value = " + item.getName());
              req.setAttribute("filePath", item.getName());

              try (InputStream uploadedStream = item.getInputStream();
                   FileOutputStream outStream = new FileOutputStream(uploadedFile)) {
                  byte[] buffer = new byte[8 * 1024];
                  int bytesRead;
                  while ((bytesRead = uploadedStream.read(buffer)) != -1) {
                      outStream.write(buffer, 0, bytesRead);
                  }
              }

          }

        }
      } catch (Exception e) {
          log.warning("doFileUploadSync Exception detected. " + e.getMessage());
      }

      if ( uploadedFile != upFile ) {
        try {
            // Source and destination paths
            Path source = Paths.get(uploadedFile.getPath());
            Path destination = Paths.get(upFile.getPath());

            // Move the file
            Files.move(source, destination, StandardCopyOption.REPLACE_EXISTING);

        } catch (Exception e) {
            log.warning("doFileUploadSync Move Exception detected. " + e.getMessage());
        }
      }

    }


    /**
     * Load the temp file and req with key-values for processing of a file upload.
     *
     * @param req is the HttpServletRequest containing the parameters.
     */
    public void doFileUploadThumbnail(HttpServletRequest req)
    {
      File uploadedFile = null;
      String tempDir = System.getProperty("com.sw-builder.sync.app.temp.dir");
      String filePath = "";

      try {

        DiskFileItemFactory factory = DiskFileItemFactory.builder().get();
        JakartaServletFileUpload upload = new JakartaServletFileUpload(factory);
        List<FileItem> items = upload.parseRequest(req);

        for (FileItem item : items) {

          if (item.isFormField()) {
              String name = item.getFieldName();
              String value = item.getString();
              log.info("setAttribute name = " + name + " value = " + value);
              req.setAttribute(name, value);
          } else {
              log.info("setAttribute name = filePath  value = " + item.getName());
              req.setAttribute("filePath", item.getName());
              filePath = tempDir + item.getName();
              uploadedFile = new File(filePath);
              log.info("file to upload = " + uploadedFile.getAbsolutePath());
              try (InputStream uploadedStream = item.getInputStream();
                   FileOutputStream outStream = new FileOutputStream(uploadedFile)) {
                  byte[] buffer = new byte[8 * 1024];
                  int bytesRead;
                  while ((bytesRead = uploadedStream.read(buffer)) != -1) {
                      outStream.write(buffer, 0, bytesRead);
                  }
              }
          }

        }

      } catch (Exception e) {
          log.warning("doFileUploadThumbnail Exception detected. " + e.getMessage());
      }

      if (uploadedFile != null ) {
        try {
          BufferedImage bimg = ImageIO.read(uploadedFile);
          int originalWidth = bimg.getWidth();
          int originalHeight = bimg.getHeight();
          double originalWidthToHeightRatio =  1.0 * originalWidth / originalHeight;
          int width = (int) (thumbHeight * originalWidthToHeightRatio);

          BufferedImage img = new BufferedImage(width, thumbHeight, BufferedImage.TYPE_INT_RGB);
          img.createGraphics().drawImage(ImageIO.read(uploadedFile).getScaledInstance(width, thumbHeight, Image.SCALE_SMOOTH),0,0,null);
          ImageIO.write(img, "jpg", new File(filePath));
        } catch (IOException e) {
          Throwable t = e;
          log.warning("FileUploadException detected. " + t.getMessage());
        }
      }

    }


    /**
     * Load the temp file and req with key-values for processing of a file upload.
     *
     * @param req is the HttpServletRequest containing the parameters.
     */
    public void doFileUploadMP4(HttpServletRequest req)
    {
      File uploadedFile = null;
      File frameFile = null;
      String tempDir = System.getProperty("com.sw-builder.sync.app.temp.dir");
      String upName = "";

      try {

        DiskFileItemFactory factory = DiskFileItemFactory.builder().get();
        JakartaServletFileUpload upload = new JakartaServletFileUpload(factory);
        List<FileItem> items = upload.parseRequest(req);

        for (FileItem item : items) {

          if (item.isFormField()) {
              String name = item.getFieldName();
              String value = item.getString();
              log.info("setAttribute name = " + name + " value = " + value);
              req.setAttribute(name, value);
          } else {
              log.info("setAttribute name = filePath  value = " + item.getName());
              upName = item.getName();
              if (upName.length() > 4)
                 upName = upName.substring(0, upName.length() - 4);
              req.setAttribute("filePath", upName);
              String filePath = tempDir + upName + ".mp4";
              uploadedFile = new File(filePath);
              log.info("file to upload = " + uploadedFile.getAbsolutePath());
              try (InputStream uploadedStream = item.getInputStream();
                   FileOutputStream outStream = new FileOutputStream(uploadedFile)) {
                  byte[] buffer = new byte[8 * 1024];
                  int bytesRead;
                  while ((bytesRead = uploadedStream.read(buffer)) != -1) {
                      outStream.write(buffer, 0, bytesRead);
                  }
              }
          }

        }

      } catch (Exception e) {
          log.warning("doFileUploadMP4 Exception detected. " + e.getMessage());
      }

      if (uploadedFile != null) {
	  try {
            String framePath = tempDir + upName + ".jpg";
            frameFile = new File(framePath);

	    // Configure video attributes
            VideoAttributes video = new VideoAttributes();
            video.setCodec("mjpeg");
            video.setSize(new VideoSize(640, 480));

	    // Encoding attributes
            EncodingAttributes attrs = new EncodingAttributes();
            attrs.setOutputFormat("mjpeg");
            attrs.setVideoAttributes(video);
            attrs.setOffset(1.0f); // First frame

	    // Perform encoding
            Encoder encoder = new Encoder();
            encoder.encode(new MultimediaObject(uploadedFile), frameFile, attrs);

          } catch (ws.schild.jave.EncoderException e) {
            log.severe("First Frame Capture EncoderException: " + e.getMessage() + ", Cause: " + e.getCause());
            //e.printStackTrace(); // Temporary for debugging
          } catch (Exception e) {
            log.severe("First Frame Capture Unexpected Exception: " + e.getMessage() + ", Cause: " + e.getCause());
            //e.printStackTrace(); // Temporary for debugging
          }
	    
      }

      if (frameFile != null ) {
        try {
          BufferedImage bimg = ImageIO.read(frameFile);
          int originalWidth = bimg.getWidth();
          int originalHeight = bimg.getHeight();
          double originalWidthToHeightRatio =  1.0 * originalWidth / originalHeight;
          int width = (int) (thumbHeight * originalWidthToHeightRatio);

          BufferedImage img = new BufferedImage(width, thumbHeight, BufferedImage.TYPE_INT_RGB);
          Graphics2D g2d = img.createGraphics();
          g2d.drawImage(ImageIO.read(frameFile).getScaledInstance(width, thumbHeight, Image.SCALE_SMOOTH), 0, 0, null);

          // Overlay a play button indicator on the video thumbnail at creation time
          g2d.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
          int playSize = Math.min(width, thumbHeight) / 5;
          int cx = width / 2;
          int cy = thumbHeight / 2;
          int[] xPoints = { cx - playSize / 2, cx - playSize / 2, cx + playSize };
          int[] yPoints = { cy - playSize, cy + playSize, cy };
          g2d.setColor(new Color(255, 255, 255, 210));
          g2d.fillPolygon(xPoints, yPoints, 3);
          // subtle shadow
          g2d.setColor(new Color(0, 0, 0, 80));
          g2d.drawPolygon(xPoints, yPoints, 3);

          g2d.dispose();
          ImageIO.write(img, "jpg", new File(tempDir + upName + "VidThumb.jpg"));
          frameFile.delete();
        } catch (Exception e) {
          log.warning("FileUploadException detected. " + e.getMessage());
        }
      }

    }



    /**
     * Load the temp file and req with key-values for processing of a file upload.
     *
     * @param req is the HttpServletRequest containing the parameters.
     */
    public void doFileUploadPic(HttpServletRequest req)
    {
      File uploadedFile = null;
      String tempDir = System.getProperty("com.sw-builder.sync.app.temp.dir");
      String upName = "";

      try {

        DiskFileItemFactory factory = DiskFileItemFactory.builder().get();
        JakartaServletFileUpload upload = new JakartaServletFileUpload(factory);
        List<FileItem> items = upload.parseRequest(req);

        for (FileItem item : items) {

          if (item.isFormField()) {
              String name = item.getFieldName();
              String value = item.getString();
              log.info("setAttribute name = " + name + " value = " + value);
              req.setAttribute(name, value);
          } else {
              log.info("setAttribute name = filePath  value = " + item.getName());
              upName = item.getName();
              if (upName.length() > 4)
                 upName = upName.substring(0, upName.length() - 4);
              req.setAttribute("filePath", upName);
              String filePath = tempDir + upName + "-temp.jpg";
              uploadedFile = new File(filePath);
              log.info("file to upload = " + uploadedFile.getAbsolutePath());
              try (InputStream uploadedStream = item.getInputStream();
                   FileOutputStream outStream = new FileOutputStream(uploadedFile)) {
                  byte[] buffer = new byte[8 * 1024];
                  int bytesRead;
                  while ((bytesRead = uploadedStream.read(buffer)) != -1) {
                      outStream.write(buffer, 0, bytesRead);
                  }
              }
          }

        }

      } catch (Exception e) {
          log.warning("doFileUploadPic Exception detected. " + e.getMessage());
      }

      // Correct EXIF orientation (same logic as Android ImageHelper) so phone photos are not sideways
      if (uploadedFile != null && uploadedFile.exists()) {
        try {
          int rotation = getExifRotation(uploadedFile);
          if (rotation != 0) {
            BufferedImage original = ImageIO.read(uploadedFile);
            if (original != null) {
              BufferedImage rotated = rotateImage(original, rotation);
              ImageIO.write(rotated, "jpg", uploadedFile);
              log.info("Corrected EXIF orientation by " + rotation + " degrees for " + uploadedFile.getName());
            }
          }
        } catch (Exception e) {
          log.warning("EXIF orientation correction failed: " + e.getMessage());
        }
      }

      if (uploadedFile != null ) {
        try {
          BufferedImage bimg = ImageIO.read(uploadedFile);
          int originalWidth = bimg.getWidth();
          int originalHeight = bimg.getHeight();
          double originalWidthToHeightRatio =  1.0 * originalWidth / originalHeight;
          int width = (int) (thumbHeight * originalWidthToHeightRatio);

          BufferedImage img = new BufferedImage(width, thumbHeight, BufferedImage.TYPE_INT_RGB);
          img.createGraphics().drawImage(ImageIO.read(uploadedFile).getScaledInstance(width, thumbHeight, Image.SCALE_SMOOTH),0,0,null);
          ImageIO.write(img, "jpg", new File(tempDir + upName + "PicThumb.jpg"));
        } catch (Exception e) {
          log.warning("FileUploadException detected. " + e.getMessage());
        }
      }

      if (uploadedFile != null ) {
        try {
          BufferedImage bimg = ImageIO.read(uploadedFile);
          int originalWidth = bimg.getWidth();
          int originalHeight = bimg.getHeight();
          int width;
          int height;
          String picPath = tempDir + upName + ".jpg";

          if (originalWidth <= maxPicSize && originalHeight <= maxPicSize) {

            File picFile = new File(picPath);
            uploadedFile.renameTo(picFile);

          } else {

            if (originalWidth > originalHeight) {
              double originalHeightToWidthRatio =  1.0 * originalHeight / originalWidth;
              height = (int) (maxPicSize * originalHeightToWidthRatio);
              width = maxPicSize;
            } else {
              double originalWidthToHeightRatio =  1.0 * originalWidth / originalHeight;
              width = (int) (maxPicSize * originalWidthToHeightRatio);
              height = maxPicSize;
            }

            BufferedImage img = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
            img.createGraphics().drawImage(ImageIO.read(uploadedFile).getScaledInstance(width, height, Image.SCALE_SMOOTH),0,0,null);
            ImageIO.write(img, "jpg", new File(picPath));

            uploadedFile.delete();
          }
        } catch (Exception e) {
          log.warning("FileUploadException detected. " + e.getMessage());
        }
      }

    }

    /**
     * Read EXIF orientation and return the degrees to rotate (0, 90, 180, 270).
     * Mirrors the logic in Android ImageHelper.getExifRotation.
     */
    private int getExifRotation(File file) {
        try {
            Metadata metadata = ImageMetadataReader.readMetadata(file);
            ExifIFD0Directory directory = metadata.getFirstDirectoryOfType(ExifIFD0Directory.class);
            if (directory != null && directory.containsTag(ExifIFD0Directory.TAG_ORIENTATION)) {
                int orientation = directory.getInt(ExifIFD0Directory.TAG_ORIENTATION);
                switch (orientation) {
                    case 6:  // ORIENTATION_ROTATE_90
                        return 90;
                    case 3:  // ORIENTATION_ROTATE_180
                        return 180;
                    case 8:  // ORIENTATION_ROTATE_270
                        return 270;
                    default:
                        return 0;
                }
            }
        } catch (Exception e) {
            log.warning("Failed to read EXIF data: " + e.getMessage());
        }
        return 0;
    }

    /**
     * Rotate a BufferedImage by the given number of degrees (clockwise).
     */
    private BufferedImage rotateImage(BufferedImage image, int degrees) {
        if (degrees == 0 || image == null) {
            return image;
        }

        double rads = Math.toRadians(degrees);
        double sin = Math.abs(Math.sin(rads));
        double cos = Math.abs(Math.cos(rads));
        int w = image.getWidth();
        int h = image.getHeight();
        int newWidth = (int) Math.floor(w * cos + h * sin);
        int newHeight = (int) Math.floor(h * cos + w * sin);

        BufferedImage rotated = new BufferedImage(newWidth, newHeight, image.getType());
        Graphics2D g2d = rotated.createGraphics();
        AffineTransform at = new AffineTransform();
        at.translate((newWidth - w) / 2.0, (newHeight - h) / 2.0);
        at.rotate(rads, w / 2.0, h / 2.0);
        g2d.setTransform(at);
        g2d.drawImage(image, 0, 0, null);
        g2d.dispose();
        return rotated;
    }
}

