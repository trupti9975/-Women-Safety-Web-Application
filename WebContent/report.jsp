

<%@ page session="true" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.html");
    }
%>

<!DOCTYPE html>
<html>
<head>
  <title>Report Unsafe Area</title>
  <link rel="stylesheet" href="style.css">
  <style>
    input{
        background-color: rgb(249, 204, 211);
        padding: 10px;
        text-align: center;
        border-radius: 10px;
       
    }
    select{
        background-color: rgb(249, 204, 211);
        padding: 10px;
        text-align: center;
        border-radius: 10px;
    }
    textarea{
        background-color: rgb(249, 204, 211);
        padding: 10px;
        border-radius: 10px;
    }
    .btn{
        padding: 10px;
        background-color: pink;
        border-radius: 10px;
        margin: 10px;
        width: 200px;
        color: rgb(23, 19, 19);
    }
    .container{
      background-image: url("images/colo.jpeg");
    background-size: cover; /* optional: scale properly */
    background-repeat: no-repeat;

    }
  </style>
</head>
<body>
  <div class="container">
    <h2>Report an Unsafe Area</h2>
    <form action="ReportServlet" method="post">
      <input type="text" name="username" placeholder="Your Name" required><br><br>
      <input type="text" name="area" placeholder="Area " required><br><br>
      <select name="category" required>
        <option value="">--Select Category--</option>
        <option value="Harassment">Harassment</option>
        <option value="Stalking">Stalking</option>
        <option value="Unsafe Street">Unsafe Street</option>
        <option value="Others">Others</option>
      </select><br><br>
      <textarea name="description" rows="4" cols="50" placeholder="Describe the situation..." required></textarea><br><br>
      <button type="submit" class="btn">Submit Report</button><br><br>
      <a href="index.jsp" class="btn">Back to Home</a>
    </form>
  </div>
  
</body>
</html>
