<%-- 
    Document   : calculator
    Created on : 21 Dec 2026, 12:24:55 pm
    Author     : Jeshurun
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
    <head>
        <title>JSP Lab 2</title>
    </head>
    <body>
        <h2>JSP Lab 2: Simple Calculator</h2>
        
        <%-- Submitting the form data to a separate page: result.jsp --%>
        <form action="result.jsp" method="POST">
            <label for="num1">First Number:</label><br>
            <input type="number" step="any" id="num1" name="num1" required><br><br> 
            
            <label for="operator">Operation:</label><br> 
            
            <select id="operator" name="operator">
                <option value="+">Addition (+)</option>
                <option value="-">Subtraction (-)</option>
                <option value="*">Multiplication (*)</option>
                <option value="/">Division (/)</option>
            </select><br><br>
 
            <label for="num2">Second Number:</label><br>
            <input type="number" step="any" id="num2" name="num2" required><br><br>
 
            <input type="submit" value="Calculate">
            <input type="reset" value="Clear">
        </form>
    </body>
</html>
