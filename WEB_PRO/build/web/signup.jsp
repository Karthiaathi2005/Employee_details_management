
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<html>
<head>
<title>Signup</title>

<style>
    button:active{
    transform: scale(0.97);
    box-shadow:0 4px 10px rgba(37,99,235,0.6);
}
.popup-box{
    font-family:"Segoe UI", Tahoma, Arial, sans-serif;
    font-weight:600;
}


    form input[type="text"],
form input[type="password"],
form input[type="date"]{
    background:#f9fafb;
    color:#111827;
}

    form {
    line-height: 1.6;
}

form label,
form {
    font-weight: 500;
    color: #1f2937;
}

    /* FORMAL OFFICE FONT */
body, form, input, button {
    font-family: "Segoe UI", Tahoma, Arial, sans-serif;
    font-size: 14px;
}

    /* ===== PAGE BACKGROUND (VIBRANT BUT OFFICE SAFE) ===== */
body{
    margin:0;
    min-height:100vh;
    background: linear-gradient(135deg, #1e3c72, #2a5298, #0f172a);
    font-family: Arial, sans-serif;
    color:#111;
}

/* ===== CENTER & STYLE FORM WITHOUT CHANGING HTML ===== */
form{
    background:#ffffff;
    width:420px;
    margin:30px auto;
    padding:30px 40px;
    border-radius:16px;
    text-align:left;
    box-shadow:
        0 0 15px rgba(59,130,246,0.35),
        0 15px 35px rgba(0,0,0,0.35);
}

/* ===== HEADING ===== */
/* SIGNUP TITLE – FORMAL & PROMINENT */
h2{
    font-family: "Segoe UI", Tahoma, Arial, sans-serif;
    font-size: 32px;          /* larger */
    font-weight: 700;         /* formal bold */
    color: #ffffff;           /* white */
    text-align: center;
    margin-bottom: 20px;
    letter-spacing: 0.5px;
    text-shadow: 
        0 2px 6px rgba(0,0,0,0.4);
}


/* ===== ALIGN LABELS & INPUTS IN STRAIGHT LINE ===== */
form input[type="text"],
form input[type="password"],
form input[type="date"]{
    width:100%;
    padding:9px;
    margin-top:6px;
    margin-bottom:14px;
    border-radius:6px;
    border:1px solid #cbd5e1;
    box-sizing:border-box;
}

/* ===== INPUT FOCUS (SUBTLE) ===== */
input:focus{
    border:1px solid #2563eb;
    box-shadow:0 0 6px rgba(37,99,235,0.45);
    outline:none;
}

/* ===== RADIO COLOR ===== */
input[type="radio"]{
    accent-color:#2563eb;
}

/* ===== SIGNUP BUTTON ===== */
button{
    width:100%;
    padding:11px;
    font-size:16px;
    font-weight:bold;
    border:none;
    border-radius:8px;
    cursor:pointer;
    background: linear-gradient(135deg, #2563eb, #1e40af);
    color:#fff;
    transition:all 0.3s ease;
    box-shadow:0 6px 15px rgba(37,99,235,0.45);
}

/* ===== BUTTON HOVER EFFECT ===== */
button:hover{
    background: linear-gradient(135deg, #1e40af, #2563eb);
    box-shadow:
        0 0 10px rgba(37,99,235,0.8),
        0 0 20px rgba(37,99,235,0.6);
}
.popup-overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.4);
    display: flex;
    justify-content: center;
    align-items: center;
}

.popup-box {
    background: #fff;
    padding: 25px 35px;
    border-radius: 10px;
    text-align: center;
    font-size: 18px;
    color: #333;
    box-shadow: 0 0 20px #4CAF50;
    animation: glow 1.5s infinite alternate;
}

@keyframes glow {
    from { box-shadow: 0 0 10px #4CAF50; }
    to   { box-shadow: 0 0 25px #2E7D32; }
}

.popup-box.error {
    box-shadow: 0 0 20px #ff4d4d;
}

.popup-box button {
    margin-top: 15px;
    padding: 8px 20px;
    border: none;
    background: #4CAF50;
    color: white;
    font-size: 15px;
    border-radius: 5px;
    cursor: pointer;
}
/* REDUCE VERTICAL SPACING – SAFE & CLEAN */
form{
    padding: 24px 36px;   /* slightly smaller padding */
}

form input[type="text"],
form input[type="password"],
form input[type="date"]{
    margin-bottom: 10px; /* reduced from 14px */
}

/* reduce space after labels */
form br{
    line-height: 0.8;
}

/* button spacing */
button{
    margin-top: 12px;
}
/* SLIGHT FONT SIZE INCREASE – NO POSITION CHANGE */
form,
form input,
form button {
    font-size: 15px;   /* was ~14px, this is subtle */
}

h2{
    font-size: 34px;   /* keeps title prominent */
}


</style>

<%
    String errorMsg = (String) request.getAttribute("error");
    String successMsg = (String) request.getAttribute("success");
%>

<script>
var redirectAfterSuccess = false;

window.onload = function () {
    <% if (errorMsg != null) { %>
        showPopup("<%= errorMsg %>", true);
    <% } %>

    <% if (successMsg != null) { %>
        showPopup("<%= successMsg %>", false);
        redirectAfterSuccess = true;   // mark success
    <% } %>
};

function showPopup(msg, isError) {
    document.getElementById("popupMsg").innerText = msg;
    let box = document.getElementById("popupBox");
    box.className = isError ? "popup-box error" : "popup-box";
    document.getElementById("popup").style.display = "flex";
}

function closePopup() {
    document.getElementById("popup").style.display = "none";

    // ✅ redirect to login page after success
    if(redirectAfterSuccess){
        window.location.href = "index.jsp";
    }
}

</script>

</head>

<body>

<h2 align="center">Signup</h2>

<form action="<%= request.getContextPath() %>/sigupservlet"
      method="post" align="center">

User ID: <input type="text" name="userid" required><br><br>
First Name: <input type="text" name="fname" required><br><br>
Last Name: <input type="text" name="lname" required><br><br>
Email: <input type="text" name="email" required><br><br>
Phone: <input type="text" name="phone" required><br><br>
Hire Date: <input type="date" name="hiredate" required><br><br>
Job ID: <input type="text" name="jobid" required><br><br>
Salary: <input type="text" name="salary" required><br><br>

Password: <input type="password" name="password" required><br><br>

Gender:
<input type="radio" name="gender" value="Male" required>Male
<input type="radio" name="gender" value="Female">Female
<input type="radio" name="gender" value="Others" required>Others

<br><br>
<br><br>

<button type="submit">Signup</button>

</form>

<!-- Popup -->
<div id="popup" class="popup-overlay" style="display:none;">
    <div id="popupBox" class="popup-box">
        <div id="popupMsg"></div>
        <button onclick="closePopup()">OK</button>
    </div>
</div>

</body>
</html>
