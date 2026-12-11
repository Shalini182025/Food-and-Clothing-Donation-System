import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter(urlPatterns = {"*.jsp", "/admin_log", "/log", "/login1", "/login2", "/hotel_log", "/delivery_login"})
public class AuthFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        String uri = httpRequest.getRequestURI();
        String page = uri.substring(uri.lastIndexOf('/') + 1);

        if (isPublic(page)) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = httpRequest.getSession(false);
        if (session == null || session.getAttribute("U_Id") == null && session.getAttribute("name") == null) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/index.jsp");
            return;
        }
        chain.doFilter(request, response);
    }

    private boolean isPublic(String page) {
        return page.equals("index.jsp")
                || page.equals("Admin.jsp")
                || page.equals("User.jsp")
                || page.equals("User_login.jsp")
                || page.equals("Donar_reg.jsp")
                || page.equals("Donar_login.jsp")
                || page.equals("hotel_reg.jsp")
                || page.equals("hotel_log.jsp")
                || page.equals("orphanage_reg.jsp")
                || page.equals("orphanage_login.jsp")
                || page.equals("delivery_login.jsp")
                || page.equals("add_deliveryperson.jsp")
                || page.equals("admin_log")
                || page.equals("log")
                || page.equals("login1")
                || page.equals("login2")
                || page.equals("hotel_log")
                || page.equals("delivery_login");
    }

    @Override
    public void destroy() {
    }
}
