<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %> 

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ninja</title>
</head>
<body>
	<h1>New Ninja</h1>
	
	<form:form action="/ninja/addNinja" method="post" modelAttribute="ninja">
		<form:label path="firstName">First Name:</form:label>
		<form:input path="firstName"></form:input>
		<form:errors path="firstName"></form:errors>
		
		<form:label path="lastName">Last Name:</form:label>
		<form:input path="lastName"></form:input>
		<form:errors path="lastName"></form:errors>
		
		<form:label path="age">Age Name:</form:label>
		<form:input path="age"></form:input>
		<form:errors path="age"></form:errors>
		
		<form:select path="dojo">
             <form:option value="">Select Dojo</form:option>
                    <c:forEach var="dojo" items="${dojos}">
                        <form:option value="${dojo.id}">
                            <c:out value="${dojo.name}"/>
                        </form:option>
                    </c:forEach>
                </form:select>
		<form:errors path="dojo"></form:errors>
		
		<input type="submit" value="Create"/>
	</form:form>
	<a href="/ninja/burbank"></a>
</body>
</html>