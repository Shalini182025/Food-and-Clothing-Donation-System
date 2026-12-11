import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

public final class PasswordUtils {
    private PasswordUtils() {
    }

    public static String hash(String password) {
        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);
        byte[] digest = pbkdf2(password, salt);
        return "PBKDF2$10000$" + Base64.getEncoder().encodeToString(salt) + "$"
                + Base64.getEncoder().encodeToString(digest);
    }

    public static boolean matches(String password, String stored) {
        if (stored == null) {
            return false;
        }
        if (!stored.startsWith("PBKDF2$")) {
            return password.equals(stored);
        }

        String[] parts = stored.split("\\$");
        if (parts.length != 4) {
            return false;
        }
        try {
            int iterations = Integer.parseInt(parts[1]);
            byte[] salt = Base64.getDecoder().decode(parts[2]);
            byte[] expected = Base64.getDecoder().decode(parts[3]);
            byte[] actual = pbkdf2(password, salt, iterations);
            if (actual.length != expected.length) {
                return false;
            }
            int diff = 0;
            for (int i = 0; i < actual.length; i++) {
                diff |= actual[i] ^ expected[i];
            }
            return diff == 0;
        } catch (Exception ex) {
            return false;
        }
    }

    private static byte[] pbkdf2(String password, byte[] salt) {
        return pbkdf2(password, salt, 10000);
    }

    private static byte[] pbkdf2(String password, byte[] salt, int iterations) {
        byte[] passwordBytes = password.getBytes(StandardCharsets.UTF_8);
        byte[] result = new byte[32];
        byte[] block = new byte[salt.length + 4];
        System.arraycopy(salt, 0, block, 0, salt.length);

        for (int blockIndex = 1, offset = 0; blockIndex <= 1 && offset < 32; blockIndex++, offset += 32) {
            byte[] previous = null;
            block[block.length - 4] = (byte) (blockIndex >>> 24);
            block[block.length - 3] = (byte) (blockIndex >>> 16);
            block[block.length - 2] = (byte) (blockIndex >>> 8);
            block[block.length - 1] = (byte) blockIndex;
            for (int i = 1; i <= iterations; i++) {
                try {
                    java.security.MessageDigest digest = MessageDigest.getInstance("SHA-256");
                    digest.update(passwordBytes);
                    digest.update(previous == null ? block : previous);
                    previous = digest.digest();
                } catch (Exception ex) {
                    throw new IllegalStateException(ex);
                }
                for (int j = 0; j < previous.length && offset + j < result.length; j++) {
                    result[offset + j] ^= previous[j];
                }
            }
        }
        return result;
    }
}
