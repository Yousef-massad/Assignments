
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Expense Details</title>
</head>
<body>

    <h1>Expense Details</h1>

    <p>
        <strong>Expense Name:</strong>
        <c:out value="${expense.expenseName}"/>
    </p>

    <p>
        <strong>Vendor:</strong>
        <c:out value="${expense.vendor}"/>
    </p>

    <p>
        <strong>Amount:</strong>
        $<c:out value="${expense.amount}"/>
    </p>

    <p>
        <strong>Description:</strong>
        <c:out value="${expense.description}"/>
    </p>

    <a href="/expenses/${expense.id}/edit">Edit Expense</a>

    <br><br>

    <a href="/expenses">Back to Expenses</a>

</body>
</html>
