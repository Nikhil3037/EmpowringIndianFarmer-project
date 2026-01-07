package loginapplication1;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String JDBC_URL = "jdbc:mysql://localhost:3305/sdp?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";    
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = "root";

    public AdminLogin() {
        super();
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String uname = request.getParameter("uname"); // adminlogin.html ka field name
        String pass = request.getParameter("pass");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS)) {

                // ✅ Admin table se check
                String sql = "SELECT * FROM admin WHERE username = ? AND pass = ?";
                try (PreparedStatement pst = con.prepareStatement(sql)) {
                    pst.setString(1, uname);
                    pst.setString(2, pass);

                    try (ResultSet rs = pst.executeQuery()) {

                        if (rs.next()) {
                            // ✔ Admin login success
                            HttpSession session = request.getSession(true);
                            session.setAttribute("admin", uname);

                            // 🔹 Login logs me entry daal do
                            String logSql = "INSERT INTO login_logs(username, action, status) VALUES (?,?,?)";
                            try (PreparedStatement logPst = con.prepareStatement(logSql)) {
                                logPst.setString(1, uname);
                                logPst.setString(2, "Admin login");
                                logPst.setString(3, "SUCCESS");
                                logPst.executeUpdate();
                            }
                        
                    

                            // Admin dashboard JSP (DB se real data dikhayega)
                            RequestDispatcher rd = request.getRequestDispatcher("farmerDashboard.jsp");
                            rd.forward(request, response);

                        }

                        else {
                            // ❌ Wrong username / password
                            String logSql = "INSERT INTO login_logs(username, action, status) VALUES (?,?,?)";
                            try (PreparedStatement logPst = con.prepareStatement(logSql)) {
                                logPst.setString(1, uname);
                                logPst.setString(2, "Admin login");
                                logPst.setString(3, "FAILED");
                                logPst.executeUpdate();
                            }

                            // error=1 se adminlogin.html pe message dikha sakte ho
                            RequestDispatcher rd = request.getRequestDispatcher("adminlogin.html?error=1");
                            rd.forward(request, response);
                        }
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();

            // Agar koi exception aaya to bhi failed ke saath adminlogin pe bhej do
            RequestDispatcher rd = request.getRequestDispatcher("adminlogin.html?error=1");
            rd.forward(request, response);
        }
        // }
        // }
    }
}
// }