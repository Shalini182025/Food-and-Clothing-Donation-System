import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class AppContextListener1 implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("Starting Expiry Scheduler...");
        ExpiryScheduler1.startScheduler1();   // ✅ VERY IMPORTANT
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        ExpiryScheduler1.stopScheduler1();
        System.out.println("Application Stopped");
    }
}