import java.awt.Color;
import java.awt.image.BufferedImage;
import java.io.File;
import javax.imageio.ImageIO;

/**
 * Draws the icon for Modrinth: the book on paper, a bit smaller, so it does not touch the rounded corners of the box around it.
 * Call: java GenerateIcon.java icon.png gallery/icon.png
 * icon.png is the one from the mod, a drawing of 32x32 pixels in any multiple of this size.
 */
public class GenerateIcon {
    static final int SIZE = 40, SCALE = 12, DARK = 0xcdb27c, LIGHT = 0xf6ead0;

    public static void main(String[] args) throws Exception {
        var icon = ImageIO.read(new File(args[0]));
        int pixel = icon.getWidth() / 32, edge = (SIZE - 32) / 2;
        var small = new BufferedImage(SIZE, SIZE, BufferedImage.TYPE_INT_RGB);
        for (int y = 0; y < SIZE; y++) for (int x = 0; x < SIZE; x++) {
            // Steps with a chessboard where they meet, like painted pixels
            double distance = Math.hypot(x - (SIZE - 1) / 2.0, y - (SIZE - 1) / 2.0) / (SIZE * .68);
            int step = (int) Math.clamp(Math.floor(distance * 5 + ((x + y) % 2 == 0 ? .18 : -.18)), 0, 4);
            small.setRGB(x, y, mix(LIGHT, DARK, step / 4.0));
        }
        for (boolean shadow : new boolean[] {true, false}) for (int y = 0; y < 32; y++) for (int x = 0; x < 32; x++) {
            int color = icon.getRGB(x * pixel + pixel / 2, y * pixel + pixel / 2);
            if (color >>> 24 == 0) continue;
            if (shadow) small.setRGB(x + edge + 1, y + edge + 1, mix(DARK, 0, .35)); else small.setRGB(x + edge, y + edge, color);
        }
        var out = new BufferedImage(SIZE * SCALE, SIZE * SCALE, BufferedImage.TYPE_INT_RGB);
        out.createGraphics().drawImage(small, 0, 0, out.getWidth(), out.getHeight(), null);
        ImageIO.write(out, "png", new File(args[1]));
    }

    static int mix(int from, int to, double share) {
        Color a = new Color(from), b = new Color(to);
        return new Color((int) Math.round(a.getRed() + (b.getRed() - a.getRed()) * share),
            (int) Math.round(a.getGreen() + (b.getGreen() - a.getGreen()) * share),
            (int) Math.round(a.getBlue() + (b.getBlue() - a.getBlue()) * share)).getRGB();
    }
}
