<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Burger!</title>
</head>
<body>

	  <h1>Edit <c:out value="${burger.name}"/></h1>
	  
	  <h2><a href="/">Cancel</a></h2>


	<form:form action="/burgers/${burger.id}/edit" method="post" modelAttribute="burger">
	<input type="hidden" name="_method" value="put">
	<form:hidden path="id"/>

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

		<input type="submit" value="Update!" />




	</form:form>
</body>
</html>