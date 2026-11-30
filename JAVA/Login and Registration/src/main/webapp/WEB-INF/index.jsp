<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>
 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login and Registration</title>
</head>
<body>
 
	<h1>Login</h1>
 
	<form:form action="/login" method="post" modelAttribute="newLogin">
		<p>
			<form:label path="email">Email</form:label>
			<form:errors path="email"/>
			<form:input path="email"/>
		</p>
		<p>
			<form:label path="password">Password</form:label>
			<form:errors path="password"/>
			<form:password path="password"/>
		</p>
		<input type="submit" value="Login">
	</form:form>
 
	<br>
	<h1>Registration</h1>
 
	<form:form action="/register" method="post" modelAttribute="newUser">
		<p>
			<form:label path="userName">User name</form:label>
			<form:errors path="userName"/>
			<form:input path="userName"/>
		</p>
		<p>
			<form:label path="email">Email</form:label>
			<form:errors path="email"/>
			<form:input path="email"/>
		</p>
		<p>
			<form:label path="password">Password</form:label>
			<form:errors path="password"/>
			<form:password path="password"/>
		</p>
		<p>
			<form:label path="confirm">Confirm password</form:label>
			<form:errors path="confirm"/>
			<form:password path="confirm"/>
		</p>
		<input type="submit" value="Register">
	</form:form>
 
</body>
</html>
 