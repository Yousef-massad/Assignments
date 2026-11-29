
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Expense</title>
</head>
<body>

    <h1>Edit Expense</h1>

    <form:form action="/expenses/${expense.id}/update"
               method="post"
               modelAttribute="expense">

        <div>
            <form:label path="expenseName">Expense Name:</form:label>
            <form:input path="expenseName"/>
            <form:errors path="expenseName" cssStyle="color:red"/>
        </div>

        <br>

        <div>
            <form:label path="vendor">Vendor:</form:label>
            <form:input path="vendor"/>
            <form:errors path="vendor" cssStyle="color:red"/>
        </div>

        <br>

        <div>
            <form:label path="amount">Amount:</form:label>
            <form:input path="amount" type="number"
                        step="0.01" min="0.01"/>
            <form:errors path="amount" cssStyle="color:red"/>
        </div>

        <br>

        <div>
            <form:label path="description">Description:</form:label>
            <form:textarea path="description" rows="5" cols="30"/>
            <form:errors path="description" cssStyle="color:red"/>
        </div>

        <br>

        <input type="submit" value="Update Expense">

    </form:form>

    <br>

    <a href="/expenses">Cancel</a>

</body>
</html>
