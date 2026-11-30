<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %> 

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>List BurBank Location Ninjas</title>
</head>
<body>
	<div class="max-w-4xl mx-auto bg-white p-8 rounded-xl shadow-lg">
 
        <h1 class="text-3xl font-bold text-gray-800 mb-8 text-center">
            Burbank Location Ninjas
        </h1>
 
        <div>
            <table>
 
                <thead>
                    <tr>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Age</th>
                    </tr>
                </thead>
 
                <tbody>
                    <c:forEach var="ninja" items="${ninja}">
                        <tr>
 
                            <td>
                                <c:out value="${ninja.firstName}"/>
                            </td>
 
                            <td >
                                <c:out value="${ninja.lastName}"/>
                            </td>
 
                            <td>
                                <c:out value="${ninja.age}"/>
                            </td>
 
                        </tr>
                    </c:forEach>
                </tbody>
 
            </table>
        </div>
 
        <div>
            <a href="/ninja">
                Add New Ninja
            </a>
        </div>
 
    </div>
</body>
</html>