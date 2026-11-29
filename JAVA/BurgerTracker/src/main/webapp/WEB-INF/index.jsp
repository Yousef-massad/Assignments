<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Burger Tracker</title>
</head>
<body>
    <h1>Burger Tracker</h1>
    <table>
        <thead>
            <tr>
                <th>Burger Name</th>
                <th>Restaurant Name</th>
                <th>Rating (out of 5)</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="burger" items="${burgers}">
                <tr>
                    <td><c:out value="${burger.name}"/></td>
                    <td><c:out value="${burger.restaurantName}"/></td>
                    <td><c:out value="${burger.rating}"/></td>
                    <td><a href="/burgers/edit/${burger.id}">edit</a></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <h2>Add a Burger:</h2>
    <form:form action="/burgers" method="post" modelAttribute="burger">
        <div>
            <form:label path="name">Burger Name</form:label><br>
            <form:errors path="name" style="color:red;"/><br>
            <form:input path="name"/>
        </div>
        <div>
            <form:label path="restaurantName">Restaurant Name</form:label><br>
            <form:errors path="restaurantName" style="color:red;"/><br>
            <form:input path="restaurantName"/>
        </div>
        <div>
            <form:label path="rating">Rating</form:label><br>
            <form:errors path="rating" style="color:red;"/><br>
            <form:input type="number" path="rating"/>
        </div>
        <div>
            <form:label path="notes">Notes</form:label><br>
            <form:errors path="notes" style="color:red;"/><br>
            <form:textarea path="notes"/>
        </div>
        <br>
        <input type="submit" value="Submit">
    </form:form>
</body>
</html>