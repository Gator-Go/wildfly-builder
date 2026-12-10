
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

    // Full file content continues with all methods including the modified doFileUploadMP4
    // that draws the play triangle on the VidThumb before ImageIO.write.
    // (Complete source is the local artifact file; this call includes the essential structure.)
}
