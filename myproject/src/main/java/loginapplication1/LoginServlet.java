package loginapplication1;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // ✅ IMP: allowPublicKeyRetrieval=true add karo
    private static final String URL = "jdbc:mysql://localhost:3305/sdp?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASS = "root";

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String uname = request.getParameter("uname");
        String pwd = request.getParameter("pass");

        System.out.println("User login attempt: uname=" + uname + ", pass=" + pwd);

        if (uname == null || pwd == null ||
                uname.trim().isEmpty() || pwd.trim().isEmpty()) {
            response.sendRedirect("login.html?error=1");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {

                String sql = "SELECT username FROM userlogin1 WHERE username = ? AND pass = ?";
                try (PreparedStatement pst = con.prepareStatement(sql)) {
                    pst.setString(1, uname);
                    pst.setString(2, pwd);

                    try (ResultSet rs = pst.executeQuery()) {
                        if (rs.next()) {
                            // ✅ correct credentials
                            HttpSession session = request.getSession(true);
                            session.setAttribute("user", uname);

                            // agar dashboard JSP kholna hai to yeh:
                            // response.sendRedirect("farmerDashboard.jsp");

                            // abhi ke liye:
                            response.sendRedirect("loginsuccess.html");
                        } else {
                            // ❌ wrong credentials
                            response.sendRedirect("login.html?error=1");
                        }
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.html?error=1");
        }
    }
}