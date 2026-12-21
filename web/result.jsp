<%-- 
    Document   : result
    Created on : 21 Dec 2026, 12:25:02 pm
    Author     : Jeshurun
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
 <title>JSP Lab 2 - Result</title>
</head>
<body>
    
 <h2>Calculation Result</h2>
 
 <%
    String sNum1 = request.getParameter("num1");
    String sNum2 = request.getParameter("num2");
    String operator = request.getParameter("operator");
    
 if (sNum1 != null && sNum2 != null && operator != null) {
     try {
        double num1 = Double.parseDouble(sNum1);
        double num2 = Double.parseDouble(sNum2);
        double answer = 0;
        boolean valid = true;
        
        switch (operator) {
        case "+":
        answer = num1 + num2;
        break;
        case "-":
        answer = num1 - num2;
        break;
        case "*":
        answer = num1 * num2;
        break;
        case "/":
        if (num2 != 0) {
            answer = num1 / num2;
        } else {
            out.println("<p style='color:red;'><strong>Error:</strong> Cannot divide by zero!</p>");
        valid = false;
        }
        
        break;
        default:
            out.println("<p style='color:red;'><strong>Error:</strong> Invalid operator.</p>");
            valid = false;
        }
        
     if (valid) {
     %>
 
        <p>
            <strong><%= num1 %> <%= operator %> <%= num2 %> = <%=String.format("%.2f", answer) %></strong>
        </p>
        
    <%
        }
        } catch (NumberFormatException e) {
             out.println("<p style='color:red;'><strong>Error:</strong> Please enter valid numbers.</p>");
    }
        } else {out.println("<p>No data submitted. Please use the calculator form first.</p>");
    }
    %>
    
 <br>
 
 <a href="calculator.jsp">&larr; Back to Calculator</a>
</body>
</html>
