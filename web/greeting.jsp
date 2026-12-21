<%-- 
    Document   : Welcome
    Created on : 21 Dec 2026, 11:45:13 am
    Author     : Jeshurun
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Lab 1</title>
    </head>
    <body>
        <h2>Welcome to JSP Lab 1</h2>
        
        <%-- Displaying current server date and time using a JSP expresssion --%>
        <p>Current Server Date &amp; Time:<strong><%=new Date() %></strong></p>
        
        <hr>
        
    <%-- Simple HTML form submitting back to the same page --%>
      <form action="greeting.jsp" method="POST">
      <label for="username">Enter your name:</label>
      <input type="text" id="username" name="username" required>
     <input type="submit" value="Greet Me">
     
     <%
 // Java scriptlet to process the form input
 String name = request.getParameter("username");
 if (name != null && !name.trim().isEmpty()) {
 %>
 <h3>Hello, <%= name %>! Welcome to JavaServer Pages.</h3>
 <%
 }
 %>
     </form>   
    </body>
</html>
