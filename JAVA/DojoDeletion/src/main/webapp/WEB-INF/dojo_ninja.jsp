<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dojo</title>
</head>
<body>

	
	<h1><c:out value="${dojo.name}"/> Location Ninjas</h1>

	<table>
		<thead>
			<tr>
				<th>First Name</th>
				<th>Last Name</th>
				<th>Age</th>
			</tr>
		</thead>
		<tbody>
		
			<c:forEach var="ninja" items="${dojo.ninja}">
				<tr>
					<td><c:out value="${ninja.firstName}"/></td>
					<td><c:out value="${ninja.lastName}"/></td>
					<td><c:out value="${ninja.age}"/></td>
				</tr>
			</c:forEach>
		</tbody>
	</table>

	<p><a href="/ninja">Add another ninja</a></p>

	<form action="/dojos/${dojo.id}" method="post" onsubmit="return confirm('Delete this dojo? Its ninjas will be kept, but they will no longer belong to any dojo.');">
		<input type="hidden" name="_method" value="delete">
		<input type="submit" value="Delete Dojo">
	</form>

</body>
</html>
