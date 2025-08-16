<!-- File: index.jsp -->
<%@ page session="true" %>
<%
    String uname = (String) session.getAttribute("username");
    if (uname == null) {
        response.sendRedirect("login.html");
    }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Home - Women Safety App</title>
  <link rel="stylesheet" href="style.css">
   <style>
    .container{
      background-image: url("images/safety.png");
    background-size:cover; /* optional: scale properly */
     background-repeat: no-repeat;
    }
    </style>
</head>
<body>
  <div class="container">
    <h1>Welcome, <%= uname %>!</h1>
     <p style="color: rgb(19, 10, 10);"><b>Your safety is our priority.</b></p>
    <div class="buttons">
      <a href="panic.jsp" class="btn">Panic Button</a> 
      <a href="report.jsp" class="btn">Report Crime</a> 
      <a href="tips.html" class="btn">Safety Tips</a> 
      <a href="LogoutServlet" class="btn">Logout</a>
    </div>
  </div>
</body>
</html>
