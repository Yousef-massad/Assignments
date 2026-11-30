<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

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
				<td>Burger Name</td>
				<td>Restaurant Name</td>
				<td>Rating (out of 5)</td>
				<td>Action!</td>
			</tr>
		</thead>
		
	<tbody>
    <c:forEach var="burger" items="${burgers}">
        <tr>
            <td><c:out value="${burger.name}"/></td>
            <td><c:out value="${burger.restaurant}"/></td>
            <td><c:out value="${burger.rate}"/></td>
            <td><a href="/burgers/${burger.id}/edit">Edit</a></td>
        </tr>
    </c:forEach>
</tbody>
		
	</table>

	<h2>Add a Burger:</h2>

	<form:form action="/" method="post" modelAttribute="burger">

		<p>
			<form:label path="name">Burger Name</form:label>
			<form:errors path="name" />
			<form:input path="name" />
		</p>


		<p>
			<form:label path="restaurant">Restaurant Name</form:label>
			<form:errors path="restaurant" />
			<form:input path="restaurant" />
		</p>


		<p>
			<form:label path="rate">Rating</form:label>
			<form:errors path="rate" />
			<form:input path="rate" />
		</p>
		
		<p>
			<form:label path="notes">Notes</form:label>
			<form:errors path="notes" />
			<form:input path="notes" />
		</p>
		
		<input type="submit" value="submit" />




	</form:form>


</body>
</html>