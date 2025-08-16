<!-- panic.html -->
<%@ page session="true" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.html");
    }
%>

<!DOCTYPE html>
<html>
<head>
  <title>Panic Alert</title>
  <link rel="stylesheet" href="style.css">
  <style>
    input{
        background-color: rgb(249, 204, 211);
        padding: 10px;
        text-align: center;
        border-radius: 10px;
    }
    button{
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
    <h2>Send Panic Alert</h2>
    <p>Enter your name and click the button to send your location.</p>

    <input type="text" id="username" placeholder="Enter your name" required><br><br>
    <button onclick="sendAlert()" class="btn">Send Alert</button><br><br>
    <a href="index.jsp" class="btn">Back to Home</a>
  </div>

  <script>
    function sendAlert() {
      const user = document.getElementById('username').value;

      if (!user) {
        alert("Please enter your name.");
        return;
      }

      if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(function(position) {
          const lat = position.coords.latitude;
          const lon = position.coords.longitude;

          fetch("PanicServlet", {
            method: "POST",
            headers: { "Content-Type": "application/x-www-form-urlencoded" },
            body: "lat=" + lat + "&lon=" + lon + "&user=" + encodeURIComponent(user)
          })
          .then(response => alert("Panic Alert Sent Successfully!"))
          .catch(err => alert("Error sending alert!"));
        });
      } else {
        alert("Geolocation not supported!");
      }
    }
  </script>
</body>
</html>
