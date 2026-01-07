<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - I'm an Indian Farmer</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Montserrat:300,400,600">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

    <style>
        /* same CSS as pehle wale green dashboard ka (short kiya hai) */
        * { box-sizing:border-box; }
        body { margin:0; font-family:"Montserrat",sans-serif;
               background:linear-gradient(135deg,#0c5f2c,#1f8a3b); color:#f1f1f1; }
        a { text-decoration:none; color:inherit; }

        .top-nav{position:fixed;top:0;left:0;width:100%;padding:10px 24px;
                 background:rgba(0,0,0,0.9);display:flex;align-items:center;
                 justify-content:space-between;z-index:999;}
        .logo-area{display:flex;align-items:center;gap:10px;}
        .logo-area img{width:40px;height:40px;border-radius:50%;object-fit:contain;}
        .logo-text{display:flex;flex-direction:column;font-size:13px;}
        .logo-text span:first-child{font-weight:600;letter-spacing:.5px;}
        .logo-text span:last-child{font-size:11px;opacity:.8;}
        .nav-links{display:flex;gap:16px;font-size:13px;}
        .nav-links a{color:#f1f1f1;padding:4px 8px;border-radius:4px;}
        .nav-links a:hover{background:rgba(255,255,255,0.1);}

        .page-wrapper{padding-top:70px;padding-bottom:30px;}
        .page-inner{max-width:1180px;margin:0 auto;padding:18px;}
        .page-header{margin-bottom:18px;display:flex;flex-wrap:wrap;
                     align-items:baseline;gap:10px;justify-content:space-between;}
        .page-header h1{margin:0;font-size:26px;}
        .badge-role{padding:2px 8px;font-size:11px;border-radius:999px;
                    background:#1b5e20;border:1px solid rgba(255,255,255,0.2);margin-left:6px;}
        .sub{font-size:13px;opacity:.85;}

        .grid{display:grid;grid-template-columns:1.1fr 1.4fr;gap:18px;}
        @media(max-width:900px){.grid{grid-template-columns:1fr;}}

        .panel{background:rgba(0,0,0,0.72);border-radius:14px;padding:16px 18px;
               box-shadow:0 12px 35px rgba(0,0,0,0.45);}
        .panel-header{display:flex;justify-content:space-between;align-items:center;margin-bottom:8px;}
        .panel-title{font-size:14px;font-weight:600;text-transform:uppercase;letter-spacing:.7px;}
        .panel-sub{font-size:11px;opacity:.75;}
        .pill{padding:3px 8px;border-radius:999px;font-size:11px;background:rgba(255,255,255,0.08);}

        .stats-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:10px;margin-top:10px;}
        .stat-card{background:radial-gradient(circle at top left,#43a047,#1b5e20);
                   border-radius:10px;padding:10px 12px;position:relative;overflow:hidden;}
        .stat-label{font-size:11px;opacity:.9;}
        .stat-value{margin-top:4px;font-size:20px;font-weight:600;}
        .stat-foot{font-size:11px;opacity:.8;margin-top:2px;}
        .stat-icon{position:absolute;right:8px;top:8px;font-size:22px;opacity:.25;}

        .quick-actions{margin-top:16px;}
        .quick-actions h3{font-size:13px;margin:0 0 8px;}
        .quick-grid{display:grid;grid-template-columns:1fr 1fr;gap:8px;}
        .quick-btn{font-size:12px;border-radius:999px;border:1px solid rgba(255,255,255,0.2);
                   padding:7px 10px;text-align:left;cursor:pointer;background:rgba(255,255,255,0.02);color:#f1f1f1;}
        .quick-btn.green{background:#2e7d32;border-color:#4caf50;}
        .quick-btn:hover{background:rgba(255,255,255,0.08);}
        .quick-btn.green:hover{background:#388e3c;}

        table{width:100%;border-collapse:collapse;font-size:12px;}
        th,td{padding:6px 6px;text-align:left;}
        th{font-size:11px;text-transform:uppercase;letter-spacing:.5px;
           opacity:.8;border-bottom:1px solid rgba(255,255,255,0.12);}
        tr:nth-child(even) td{background:rgba(255,255,255,0.02);}

        .tag{padding:2px 6px;border-radius:999px;font-size:10px;display:inline-block;}
        .tag-green{background:rgba(76,175,80,0.15);border:1px solid #66bb6a;}
        .tag-blue{background:rgba(3,169,244,0.15);border:1px solid #29b6f6;}

        .feedback-list{list-style:none;padding:0;margin:4px 0 0;}
        .feedback-item{padding:6px 0;border-bottom:1px solid rgba(255,255,255,0.1);}
        .feedback-item:last-child{border-bottom:none;}
        .feedback-meta{font-size:11px;opacity:.85;}
        .feedback-text{font-size:12px;margin-top:2px;}

        .announce-textarea{width:100%;min-height:80px;border-radius:8px;
                           border:1px solid rgba(255,255,255,0.25);padding:8px 10px;
                           background:rgba(0,0,0,0.35);color:#f1f1f1;font-size:12px;}
        .announce-btn{margin-top:8px;padding:6px 10px;border-radius:999px;border:none;
                      background:#ffb300;color:#000;font-size:12px;cursor:pointer;}
        .footer{text-align:center;font-size:11px;opacity:.8;margin-top:18px;}
    </style>
</head>
<body>

<%
    // ====== DB SE REAL DATA ======
    String url  = "jdbc:mysql://localhost:3305/sdp?useSSL=false&serverTimezone=UTC";
    String user = "root";
    String pass = "root";

    int totalUsers = 0;
    int todayLogins = 0;

    ResultSet rsUsers = null;
    ResultSet rsLogs  = null;
    Connection con = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);

        // Total registered users
        PreparedStatement pst1 = con.prepareStatement("SELECT COUNT(*) FROM userlogin1");
        ResultSet r1 = pst1.executeQuery();
        if (r1.next()) { totalUsers = r1.getInt(1); }
        r1.close(); pst1.close();

        // Today logins from login_logs
        PreparedStatement pst2 = con.prepareStatement(
                "SELECT COUNT(*) FROM login_logs WHERE DATE(login_time) = CURDATE()");
        ResultSet r2 = pst2.executeQuery();
        if (r2.next()) { todayLogins = r2.getInt(1); }
        r2.close(); pst2.close();

        // Last 5 registered users
        PreparedStatement pstUsers = con.prepareStatement(
                "SELECT username, email, phone FROM userlogin1 ORDER BY username DESC LIMIT 5");
        rsUsers = pstUsers.executeQuery();

        // Last 5 login logs
        PreparedStatement pstLogs = con.prepareStatement(
                "SELECT username, action, status, login_time FROM login_logs ORDER BY login_time DESC LIMIT 5");
        rsLogs = pstLogs.executeQuery();

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!-- TOP NAV -->
<div class="top-nav">
    <div class="logo-area">
        <img src="https://pngimage.net/wp-content/uploads/2018/06/namaskar-images-png-6.png" alt="logo">
        <div class="logo-text">
            <span>I'm an Indian Farmer</span>
            <span>Admin Dashboard (Live Data)</span>
        </div>
    </div>
    <div class="nav-links">
        <a href="index.html"><i class="fa fa-home"></i> Home</a>
        <a href="adminlogin.html"><i class="fa fa-lock"></i> Admin Login</a>
        <a href="login.html"><i class="fa fa-user"></i> User Login</a>
        <a href="index.html"><i class="fa fa-sign-out"></i> Logout</a>
        <!-- <a href="Security.jsp"><i class="fa fa-shield"></i> farm Security & Alerts</a> -->
    </div>
</div>

<div class="page-wrapper">
    <div class="page-inner">

        <div class="page-header">
            <div>
                <h1>Welcome, Admin <span class="badge-role">Live Farmer Data</span></h1>
                <span class="sub">
                    Yahaan pe jo LOGS dikh rahe hain, vo <b>mere MySQL database se aa rahe hain</b>
                    (userlogin1 &amp; login_logs tables).
                </span>
            </div>
        </div>

        <div class="grid">
            <!-- LEFT : STATS -->
            <section class="panel">
                <div class="panel-header">
                    <div>
                        <div class="panel-title">Total Activity</div>
                        <div class="panel-sub">Registered users & login activity</div>
                    </div>
                    <span class="pill"><i class="fa fa-sun-o"></i> Live snapshot</span>
                </div>

                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-label">Total Registered Users</div>
                        <div class="stat-value"><%= totalUsers %></div>
                        <div class="stat-foot">From userlogin1 table</div>
                        <i class="fa fa-users stat-icon"></i>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Logins Today</div>
                        <div class="stat-value"><%= todayLogins %></div>
                        <div class="stat-foot">From login_logs table</div>
                        <i class="fa fa-sign-in stat-icon"></i>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Login Log Entries</div>
                        <div class="stat-value">
                            <%-- simple count of rows we loaded --%>
                            <!-- demo: dikhane ke liye todayLogins hi -->
                            <%= todayLogins %>
                        </div>
                        <div class="stat-foot">Today ke successful + failed logins</div>
                        <i class="fa fa-database stat-icon"></i>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Sample Metric</div>
                        <div class="stat-value">—</div>
                        <div class="stat-foot">Future: pending queries, schemes, etc.</div>
                        <i class="fa fa-line-chart stat-icon"></i>
                    </div>
                </div>

                <div class="quick-actions">
                    <h3>Quick Actions (for future)</h3>
                    <div class="quick-grid">
                        <button class="quick-btn green"><i class="fa fa-plus-circle"></i>Add / Edit Scheme</button>
                        <button class="quick-btn"><i class="fa fa-book"></i>Update Crop Guide</button>
                        <button class="quick-btn"><i class="fa fa-bell-o"></i>Send Alert</button>
                        <button class="quick-btn"><i class="fa fa-download"></i>Export Users</button>
                    </div>
                </div>
            </section>

            <!-- RIGHT : USERS + LOGS -->
            <section class="panel">
                <div class="panel-header">
                    <div>
                        <div class="panel-title">Latest Farmer Registrations (userlogin1)</div>
                        <div class="panel-sub">Real users from your table</div>
                    </div>
                </div>

                <table>
                    <thead>
                    <tr>
                        <th>User Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Status</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        if (rsUsers != null) {
                            while (rsUsers.next()) {
                    %>
                    <tr>
                        <td><%= rsUsers.getString("username") %></td>
                        <td><%= rsUsers.getString("email") %></td>
                        <td><%= rsUsers.getString("phone") %></td>
                        <td><span class="tag tag-green">Active</span></td>
                    </tr>
                    <%
                            }
                        }
                    %>
                    </tbody>
                </table>

                <br>

                <div class="panel-header">
                    <div>
                        <div class="panel-title">Recent Logins & Activity (login_logs)</div>
                        <div class="panel-sub">Successful + failed login attempts</div>
                    </div>
                </div>

                <table>
                    <thead>
                    <tr>
                        <th>User</th>
                        <th>Action</th>
                        <th>Time</th>
                        <th>Status</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        if (rsLogs != null) {
                            while (rsLogs.next()) {
                    %>
                    <tr>
                        <td><%= rsLogs.getString("username") %></td>
                        <td><%= rsLogs.getString("action") %></td>
                        <td><%= rsLogs.getTimestamp("login_time") %></td>
                        <td>
                            <span class="tag <%= "SUCCESS".equals(rsLogs.getString("status")) ? "tag-green" : "tag-blue" %>">
                                <%= rsLogs.getString("status") %>
                            </span>
                        </td>
                    </tr>
                    <%
                            }
                        }
                    %>
                    </tbody>
                </table>
            </section>
        </div>

        <!-- ANNOUNCEMENT / NOTE -->
        <div class="grid" style="margin-top:18px;">
            <section class="panel">
                <div class="panel-header">
                    <div>
                        <div class="panel-title">Admin Notes / Announcements</div>
                        <div class="panel-sub">
                            it for Announcements and any notes
                        </div>
                    </div>
                </div>
                <textarea class="announce-textarea"
                          placeholder="Example: 'Heavy rain alert in Solapur, please postpone spraying for 2 days.'"></textarea>
                <button class="announce-btn">Save (demo only)</button>
            </section>
        </div>

        <div class="footer">
          ye sab data dashboard pe jo users & logins hain wo <b>mere  MySQL database</b> se aa rahe hain. 😊
        </div>
    </div>
</div>

<%
    // Close resources
    try {
        if (rsUsers != null) rsUsers.getStatement().close();
        if (rsUsers != null) rsUsers.close();
        if (rsLogs  != null) rsLogs.getStatement().close();
        if (rsLogs  != null) rsLogs.close();
        if (con != null) con.close();
    } catch (Exception e) { e.printStackTrace(); }
%>

</body>
</html>