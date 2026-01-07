package loginapplication1;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CreateUserServlet")
public class CreateUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // ✅ tumhara MySQL config
    private static final String JDBC_URL = "jdbc:mysql://localhost:3305/sdp?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";    
    private static final String USER = "root";
    private static final String PASS = "root";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ⭐ Form ke name EXACT ye hi honge
        String uname = request.getParameter("uname");
        String email = request.getParameter("email");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("phone");
        String pwd = request.getParameter("pass");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(JDBC_URL, USER, PASS)) {

                String sql = "INSERT INTO userlogin1(username, email, gender, phone, pass) "
                        + "VALUES (?,?,?,?,?)";

                try (PreparedStatement pst = con.prepareStatement(sql)) {
                    pst.setString(1, uname);
                    pst.setString(2, email);
                    pst.setString(3, gender);
                    pst.setString(4, phone);
                    pst.setString(5, pwd);

                    int row = pst.executeUpdate();

                    RequestDispatcher rd;
                    if (row > 0) {
                        rd = request.getRequestDispatcher("createsuccess.html");
                    } else {
                        rd = request.getRequestDispatcher("createsuccess.html");
                    }
                    rd.forward(request, response);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            RequestDispatcher rd = request.getRequestDispatcher("createfail.html");
            rd.forward(request, response);
        }
    }
    }
    
// }
