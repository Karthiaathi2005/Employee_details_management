
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<!DOCTYPE html>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>

<html>
<head>
<title>Login</title>

<style>
body{
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#ff9a9e,#fad0c4,#a18cd1);
    font-family:Arial, sans-serif;
}

.login-box{
    background:#fff;
    padding:30px 40px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 20px 40px rgba(0,0,0,0.25);
    width:320px;
}

/* CARTOON FACE */
.face{
    width:120px;
    height:120px;
    background:#ffeb3b;
    border-radius:50%;
    margin:0 auto 15px;
    position:relative;
    transition:0.4s;
}

.eye{
    width:14px;
    height:14px;
    background:#000;
    border-radius:50%;
    position:absolute;
    top:35px;
}

.eye.left{ left:30px; }
.eye.right{ right:30px; }

.mouth{
    width:50px;
    height:25px;
    border-bottom:5px solid #000;
    border-radius:0 0 50px 50px;
    position:absolute;
    bottom:30px;
    left:50%;
    transform:translateX(-50%);
    transition:0.4s;
}

/* SAD FACE */
.face.sad{
    background:#ffcdd2;
}

.face.sad .mouth{
    border-bottom:none;
    border-top:5px solid #000;
    border-radius:50px 50px 0 0;
    top:65px;
}

/* HAPPY ANIMATION */
.face.happy{
    animation:bounce 0.6s ease;
}

@keyframes bounce{
    0%{transform:translateY(0);}
    50%{transform:translateY(-10px);}
    100%{transform:translateY(0);}
}

/* FORM */
input{
    width:90%;
    padding:8px;
    margin:8px 0;
    border-radius:6px;
    border:1px solid #ccc;
}

.btn{
    padding:10px 20px;
    font-size:1em;
    color:#fff;
    background:#2575fc;
    border:none;
    border-radius:20px;
    cursor:pointer;
    margin-top:10px;
    box-shadow:0 6px 15px rgba(0,0,0,0.25);
}

.error-msg{
    color:#d32f2f;
    font-weight:bold;
    align-content: center;
}
.alert-box{
    display: none;
    position: fixed;

    /* Center of screen */
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);

    /* Formal + clean theme */
    background: #ffffff;
    color: #1f2937;

    padding: 18px 34px;
    border-radius: 14px;

    font-size: 15px;
    font-weight: 600;
    letter-spacing: 0.3px;

    /* Soft professional depth */
    box-shadow:
        0 10px 28px rgba(0,0,0,0.18);

    border-left: 6px solid #2979ff;   /* subtle accent */

    z-index: 9999;
}
.alert-box{
    animation: fadeSlide 0.35s ease;
}

@keyframes fadeSlide{
    from{
        opacity: 0;
        transform: translate(-50%, -60%);
    }
    to{
        opacity: 1;
        transform: translate(-50%, -50%);
    }
}







/* EXTRA GLOW FOR LOGIN BOX */
.login-box{
    box-shadow:
        0 0 20px rgba(255,255,255,0.6),
        0 0 40px rgba(255,0,0,0.3);
}
/* SIGNUP LINK EFFECT */
.signup-link{
    display:inline-block;
    margin-top:10px;
    text-decoration:none;
    font-weight:bold;
    color:#2575fc;
    padding:6px 14px;
    border-radius:20px;
    transition:all 0.3s ease;
    position:relative;
}

/* Glow + bounce on hover */
.signup-link:hover{
    color:#fff;
    background:#2575fc;
    box-shadow:
        0 0 10px #2575fc,
        0 0 20px #2575fc,
        0 0 40px #6a11cb;
    animation:signupBounce 0.6s ease;
}

/* Soft pulse */
.signup-link::after{
    
    position:absolute;
    right:-18px;
    top:-5px;
    opacity:0;
    transition:0.3s;
}

.signup-link:hover::after{
    opacity:1;
}

@keyframes signupBounce{
    0%{transform:scale(1);}
    50%{transform:scale(1.1);}
    100%{transform:scale(1);}
}


</style>

<%
    String errorMsg = (String) request.getAttribute("error");
%>

<script>
    window.onload=function(){
    var hasError = <%= (errorMsg != null) %>;
    var face = document.getElementById("face");

    // clear fields on refresh
    document.querySelector("form").reset();

    if(hasError){
        face.classList.add("sad");
    }else{
        face.classList.add("happy");
    }
};
window.onload=function(){
    var hasError = <%= (errorMsg != null) %>;
    var face = document.getElementById("face");
    var alertBox = document.getElementById("alertBox");

    if(hasError){
        face.classList.add("sad");
        alertBox.style.display="block";

        // auto-hide after 4 seconds
        setTimeout(function(){
            alertBox.style.display="none";
        },4000);
    }else{
        face.classList.add("happy");
    }
};
</script>


</head>
<body>
    <div class="alert-box" id="alertBox">
    ❌ Invalid username or password.<br>
    👉 If you are a new user, signup
</div>


<div class="login-box">

    <!-- CARTOON -->
    <div class="face" id="face">
        <div class="eye left"></div>
        <div class="eye right"></div>
        <div class="mouth"></div>
    </div>

    <h2>Welcome Back!</h2>

    <form action="<%= request.getContextPath() %>/loginservlet"
          method="post">

        <input type="text" name="userid" placeholder="User ID" required>
        <input type="password" name="pass" placeholder="Password" required>

        <input type="submit" value="Login" class="btn">
    </form>

    <% if(errorMsg != null){ %>
        <div class="error-msg">
            😢 Invalid username or password
        </div>
    <% } %>

    <br>
    <a href="signup.jsp" class="signup-link">New User? Sign Up</a>


</div>

</body>
</html>
