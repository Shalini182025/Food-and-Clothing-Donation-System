import java.sql.*;
import Connection.DbConnection;
import java.time.LocalDateTime;
import java.util.Timer;
import java.util.TimerTask;

public class ExpiryScheduler {

    private static Timer timer;

    public static void startScheduler() {
        if (timer != null) {
            return;
        }
        timer = new Timer("hotel-food-expiry-scheduler", true);

        timer.scheduleAtFixedRate(new TimerTask() {
            @Override
            public void run() {
                DbConnection db = new DbConnection();
                String query = "UPDATE hotelfood_upload SET status2='expired' "
                        + "WHERE expiry_datetime <= NOW() "
                        + "AND status2='not_expired'";
                try (Connection con = db.getConnection();
                     PreparedStatement ps = con.prepareStatement(query)) {
                    ps.executeUpdate();

                    System.out.println("Expiry check executed at " + LocalDateTime.now());
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }, 0, 60_000);
    }

    public static void stopScheduler() {
        if (timer != null) {
            timer.cancel();
            timer = null;
        }
    }
}