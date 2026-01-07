<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Farm Security & Alerts | I'm an Indian Farmer</title>
    <style>
        :root {
            --green:#1b5e20;
            --light:#f4f7f5;
        }
        *{box-sizing:border-box;font-family:system-ui,-apple-system,"Segoe UI",sans-serif;margin:0;padding:0;}
        body{background:var(--light);}
        .top{
            background:var(--green);
            color:#fff;
            padding:10px 26px;
            display:flex;
            justify-content:space-between;
            align-items:center;
        }
        .top a{color:#ffeb3b;text-decoration:none;font-size:13px;}
        main{max-width:1100px;margin:18px auto 32px;padding:0 18px;}
        h1{color:var(--green);margin-bottom:4px;}
        .lead{font-size:14px;color:#555;margin-bottom:16px;}
        .grid{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
            gap:14px;
        }
        .card{
            background:#fff;
            padding:14px 16px;
            border-radius:14px;
            box-shadow:0 6px 14px rgba(0,0,0,.04);
            border:1px solid #e0e0e0;
            font-size:13px;
        }
        .card h3{margin-bottom:6px;color:#2e7d32;font-size:15px;}
        ul{padding-left:18px;margin-top:4px;}
        li{margin-bottom:4px;}
        .tagrow{margin-top:10px;font-size:11px;color:#666;}
        .tag{display:inline-block;padding:2px 8px;border-radius:999px;background:#e8f5e9;margin-right:4px;}
    </style>
</head>
<body>
<div class="top">
    <div><strong>Farm Security & Safety</strong></div>
    <div><a href="loginsuccess.html">← Back </a></div>
</div>

<main>
    <h1>Farm Security & Alerts</h1>
    <p class="lead">
        Yahan farmer ko apne khet ki suraksha ke basic ideas milte hain – CCTV, motion sensors,
        fencing, night patrol, insurance ke liye record keeping, etc.
    </p>

    <div class="grid">
        <div class="card">
            <h3>1. CCTV & Motion Sensors</h3>
            <ul>
                <li>Entry gate par low-cost CCTV camera lagao.</li>
                <li>Motion sensor lights se raat me movement detect hota hai.</li>
                <li>Mobile se live feed dekhne wale camera (future scope).</li>
            </ul>
            <div class="tagrow">
                <span class="tag">Night safety</span>
                <span class="tag">Camera</span>
            </div>
        </div>

        <div class="card">
            <h3>2. Animal / Theft Alerts</h3>
            <ul>
                <li>Boundary par simple alarm + bell system.</li>
                <li>Gaon ke WhatsApp group par turant alert message bhejo.</li>
                <li>Wild animals ke liye solar light / sound device use karo.</li>
            </ul>
            <div class="tagrow">
                <span class="tag">Wild animal</span>
                <span class="tag">Alert</span>
            </div>
        </div>

        <div class="card">
            <h3>3. Digital Record & Insurance</h3>
            <ul>
                <li>Damage hone par turant photo / video record rakho.</li>
                <li>Nearby police / talathi / insurance agent ka contact note karo.</li>
                <li>Ye app future me ye data auto store kar sakti hai (scope).</li>
            </ul>
            <div class="tagrow">
                <span class="tag">Insurance</span>
                <span class="tag">Evidence</span>
            </div>
        </div>
    </div>
</main>
</body>
</html>