<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>




<html>
<head>
<title>Employee Management</title>
<style>
/* ================= GLOBAL ================= */
body{
    margin:0;
    background: linear-gradient(135deg,#0f2027,#203a43,#2c5364);
    font-family:"Segoe UI", Tahoma, Arial, sans-serif;
    color:#111;
}

/* ================= LAYOUT ================= */
.main-container{
    display:flex;
    gap:30px;
    padding:25px;
}

/* ================= LEFT FORM PANEL ================= */
.left-box{
    width:350px;
    background:#ffffff;
    border-radius:16px;
    padding:22px;
    box-shadow:
        0 0 20px rgba(0,229,255,0.4),
        0 20px 40px rgba(0,0,0,0.25);
}

/* LABEL ALIGNMENT */
.left-box label{
    display:inline-block;
    width:100px;
    font-weight:600;
    color:#1f2937;
}

/* INPUTS */
.left-box input[type="text"],
.left-box input[type="date"]{
    width:180px;
    padding:7px;
    border-radius:7px;
    border:1px solid #cbd5e1;
    transition:0.3s;
}

.left-box input:focus{
    border-color:#00e5ff;
    box-shadow:0 0 8px rgba(0,229,255,0.8);
    outline:none;
}

/* RADIO */
.left-box input[type="radio"]{
    accent-color:#2979ff;
}

/* ================= BUTTONS ================= */
.left-box button{
    margin:6px 4px;
    min-width:90px;
    padding:7px 16px;
    border:none;
    border-radius:22px;
    cursor:pointer;
    font-weight:600;
    color:#ffffff;
    background:linear-gradient(135deg,#00e5ff,#2979ff);
    box-shadow:0 6px 14px rgba(0,0,0,0.35);
    transition:0.3s;
}

.left-box button:hover{
    transform:translateY(-2px);
    box-shadow:
        0 0 14px rgba(0,229,255,0.9),
        0 0 28px rgba(41,121,255,0.6);
}

.left-box button:active{
    transform:scale(0.96);
}

/* ================= RIGHT TABLE PANEL ================= */
.right-box{
    flex:1;
    background:#ffffff;
    border-radius:16px;
    padding:0;
    height:420px;
    overflow:auto;
    box-shadow:
        0 0 25px rgba(0,229,255,0.4),
        0 15px 35px rgba(0,0,0,0.25);
}

/* inner padding for table only */
.right-box table{
    margin:0;
}

/* ================= TABLE ================= */
table{
    width:100%;
    border-collapse:separate;
    border-spacing:0;
    font-size:14px;
}

/* ===== TABLE HEADER (SAME AS BUTTON COLOR) ===== */
th{
    background:linear-gradient(135deg,#00e5ff,#2979ff); /* SAME AS BUTTONS */
    color:#ffffff;
    padding:11px 10px;
    text-transform:uppercase;
    letter-spacing:0.6px;
    border:none;
}

/* ROUND ALL TABLE CORNERS SMOOTHLY */
table tr:first-child th:first-child{
    border-top-left-radius:14px;
}
table tr:first-child th:last-child{
    border-top-right-radius:14px;
}

/* ===== TABLE DATA ===== */
td{
    padding:9px 10px;
    background:#f9fbff;
    border-bottom:1px solid #e5e7eb;
    color:#1f2937;
}

/* STRIPED ROWS */
table tr:nth-child(even) td{
    background:#eef6ff;
}

/* HOVER EFFECT */
table tr:hover td{
    background:#e0f7fa;
    cursor:pointer;
    box-shadow:inset 0 0 12px rgba(0,229,255,0.25);
}

/* ===== SMOOTH LEFT & RIGHT EDGES ===== */
table tr td:first-child{
    border-left:1px solid #e5e7eb;
}
table tr td:last-child{
    border-right:1px solid #e5e7eb;
}

/* ROUND BOTTOM CORNERS */
table tr:last-child td:first-child{
    border-bottom-left-radius:14px;
}
table tr:last-child td:last-child{
    border-bottom-right-radius:14px;
}

/* ===== HIRE DATE COLUMN FIX ===== */
th:nth-child(6),
td:nth-child(6){
    white-space: nowrap;      /* prevents line break */
    min-width: 120px;         /* enough for yyyy-mm-dd */
    text-align: center;       /* formal alignment */
    font-weight: 500;
}

/* Slightly more breathing space for all cells */
th, td{
    padding-left: 14px;
    padding-right: 14px;
}


/* ================= MESSAGE ================= */
.message-box{
    position: fixed;                /* 🔥 key */
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    
    z-index: 9999;

    text-align: center;
    padding: 16px 36px;
    border-radius: 18px;
    font-weight: 600;
    font-size: 16px;

    background: linear-gradient(135deg,#00e5ff,#2979ff);
    color: #ffffff;

    box-shadow:
        0 0 18px rgba(0,229,255,0.9),
        0 0 40px rgba(41,121,255,0.6);

    
}


@keyframes fadePop{
    from{opacity:0; transform:scale(0.9);}
    to{opacity:1; transform:scale(1);}
}

/* ================= POPUP ================= */
.popup-overlay{
    display:none;
    position:fixed;
    inset:0;
    background:rgba(0,0,0,0.45);
    justify-content:center;
    align-items:center;
}

.popup-box{
    background:#ffffff;
    padding:26px 32px;
    border-radius:16px;
    text-align:center;
    box-shadow:
        0 0 18px rgba(0,229,255,0.9),
        0 0 35px rgba(41,121,255,0.6);
}

.popup-box h3{
    margin-bottom:12px;
    color:#0d47a1;
}

/* ================= HEADING ================= */
h2{
    text-align:center;
    color:#ffffff;
    font-size:28px;
    margin-top:15px;
    text-shadow:
        0 2px 6px rgba(0,0,0,0.4);
}


</style>

<script>
    
  function fillForm(userid, fname, lname, email, phone, hiredate, jobid, salary, gender){

    document.getElementsByName("userid")[0].value = userid;
    document.getElementsByName("fname")[0].value = fname;
    document.getElementsByName("lname")[0].value = lname;
    document.getElementsByName("email")[0].value = email;
    document.getElementsByName("phone")[0].value = phone;
    document.getElementsByName("hiredate")[0].value = hiredate;
    document.getElementsByName("jobid")[0].value = jobid;
    document.getElementsByName("salary")[0].value = salary;

    // radio buttons
    let radios = document.getElementsByName("gender");
    for(let i=0; i<radios.length; i++){
        radios[i].checked = (radios[i].value === gender);
    }
}
function clearFields(){
    document.querySelectorAll("#empform input[type='text'], #empform input[type='date']")
        .forEach(i => i.value = "");

    document.querySelectorAll("#empform input[type='radio']")
        .forEach(r => r.checked = false);

    // 🔥 clear table rows (keep header)
    let table = document.querySelector(".right-box table");
    while(table.rows.length > 1){
        table.deleteRow(1);
    }
}

function editEmployee(){
    document.getElementById("action").value="edit";
    document.getElementById("empform").submit();
}

function deleteEmployee(){
    document.getElementById("confirmAction").value = "delete";

    document.getElementById("popupTitle").innerText =
        "Are you sure you want to delete this employee?";

    document.getElementById("ppwd").style.display = "none";

    document.getElementById("popup").style.display = "flex";
}

function openPopup(){
    document.getElementById("confirmAction").value = "add";

    document.getElementById("popupTitle").innerText = "Create Password";

    document.getElementById("ppwd").value = "";
    document.getElementById("ppwd").style.display = "block";

    document.getElementById("popup").style.display = "flex";
}


function closePopup(){
    document.getElementById("popup").style.display="none";
}

function submitWithPassword(){
    var pwd = document.getElementById("ppwd").value;

    if(pwd.trim() === ""){
        alert("Enter password");
        return;
    }

    document.getElementById("password").value = pwd;

    // 🔥 THIS LINE WAS MISSING
    document.getElementById("action").value = "add";

    document.getElementById("empform").submit();
}


function findEmployee(){
    document.getElementById("action").value="find";
    document.getElementById("empform").submit();
}

function displayEmployees(){
    document.getElementById("action").value="display";
    document.getElementById("empform").submit();
}

setTimeout(() => {
    const msg = document.querySelector(".message-box");
    if(msg){
        msg.style.opacity = "0";
        msg.style.transform = "translate(-50%, -50%) scale(0.9)";
        setTimeout(() => msg.remove(), 400);
    }
}, 1000);
function confirmYes(){
    let action = document.getElementById("confirmAction").value;

    if(action === "add"){
        submitWithPassword();
    }
    else if(action === "delete"){
        document.getElementById("action").value = "delete";
        document.getElementById("empform").submit();
    }
}


</script>
</head>

<body>
<!-- POPUP -->
<div class="popup-overlay" id="popup">
    <div class="popup-box">
        <h3 id="popupTitle">Create Password</h3>

        <!-- password box (used only for ADD) -->
        <input type="password" id="ppwd"><br><br>

        <!-- buttons -->
        <button type="button" onclick="confirmYes()">OK</button>
        <button type="button" onclick="closePopup()">Cancel</button>
    </div>
</div>

<h2 align="center">Employee Management</h2>

<div class="main-container">

<!-- LEFT SIDE : YOUR ORIGINAL FORM -->
<div class="left-box">

<form id="empform" align="left"
      action="<%=request.getContextPath()%>/emp"
      method="post">

<input type="hidden" name="action" id="action">
<input type="hidden" name="password" id="password">
<input type="hidden" id="confirmAction">


<label>User ID:</label>
<input type="text" name="userid"
       value="<%=request.getAttribute("userid")==null?"":request.getAttribute("userid")%>" required=""><br><br>

<label>First Name:</label>
<input type="text" name="fname"
value="<%=request.getAttribute("fname")==null?"":request.getAttribute("fname")%>"><br><br>

<label>Last Name:</label>
<input type="text" name="lname"
value="<%=request.getAttribute("lname")==null?"":request.getAttribute("lname")%>"><br><br>

<label>Email:</label>
<input type="text" name="email"
value="<%=request.getAttribute("email")==null?"":request.getAttribute("email")%>"><br><br>

<label>Phone:</label>
<input type="text" name="phone"
value="<%=request.getAttribute("phone")==null?"":request.getAttribute("phone")%>"><br><br>

<label>Hire Date:</label>
<%
String hd = (String) request.getAttribute("hiredate");
String hireDateValue = "";

if (hd != null && !hd.trim().isEmpty()) {
    hireDateValue = LocalDate.parse(hd)
            .format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
}
%>

<input type="date" name="hiredate" value="<%= hireDateValue %>">

<label>Job ID:</label>
<input type="text" name="jobid"
value="<%=request.getAttribute("jobid")==null?"":request.getAttribute("jobid")%>"><br><br>

<label>Salary:</label>
<input type="text" name="salary"
value="<%=request.getAttribute("salary")==null?"":request.getAttribute("salary")%>"><br><br>

<label>Gender:</label>
<input type="radio" name="gender" value="Male"
<%="Male".equals(request.getAttribute("gender"))?"checked":""%>>Male
<input type="radio" name="gender" value="Female"
<%="Female".equals(request.getAttribute("gender"))?"checked":""%>>Female
<input type="radio" name="gender" value="Others"
<%="Others".equals(request.getAttribute("gender"))?"checked":""%>>Others
<br><br>

<button type="button" onclick="openPopup()">ADD</button>
<button type="button" onclick="findEmployee()">FIND</button>
<button type="button" onclick="editEmployee()">EDIT</button>
<button type="button" onclick="deleteEmployee()">DELETE</button>
<button type="button" onclick="displayEmployees()">DISPLAY</button>
<button type="button" onclick="clearFields()">CLEAR</button>

</form>
</div>

<!-- RIGHT SIDE : TABLE -->
<div class="right-box">
<table>
<tr>
<th>User ID</th>
<th>First Name</th>
<th>Last Name</th>
<th>Email</th>
<th>Phone</th>
<th>Hire Date</th>
<th>Job Id</th>
<th>Salary</th>
<th>Gender</th>
</tr>

<%
List<String[]> list=(List<String[]>)request.getAttribute("emplist");
if(list!=null){
    for(String[] e:list){
%>
<tr style="cursor:pointer"
onclick="fillForm(
'<%=e[0]%>',
'<%=e[1]%>',
'<%=e[2]%>',
'<%=e[3]%>',
'<%=e[4]%>',
'<%=e[5]%>',
'<%=e[6]%>',
'<%=e[7]%>',
'<%=e[8]%>'
)">


<td><%=e[0]%></td>
<td><%=e[1]%></td>
<td><%=e[2]%></td>
<td><%=e[3]%></td>
<td><%=e[4]%></td>
<td>
<%
if(e[5] != null){
    out.print(
        LocalDate.parse(e[5])
        .format(DateTimeFormatter.ofPattern("dd-MM-yyyy"))
    );
}
%>
</td>

<td><%=e[6]%></td>
<td><%=e[7]%></td>
<td><%=e[8]%></td>

</tr>


<%
    }
}
%>
</table>
</div>

</div>

<% if(request.getAttribute("msg")!=null){ %>
<p align="center">
    <span class="message-box">
        <%=request.getAttribute("msg")%>
    </span>
</p>
<% } %>


<!-- POPUP -->
<div class="popup-overlay" id="popup">
<div class="popup-box">
<h3>Create Password</h3>
<input type="password" id="ppwd"><br><br>
<button type="button" onclick="submitWithPassword()">OK</button>
<button type="button" onclick="closePopup()">Cancel</button>
</div>
</div>

</body>
</html>
