
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Expense Tracker</title>
</head>
<body>

    <h1>My Expenses</h1>

    <table border="1" cellpadding="10">
        <thead>
            <tr>
                <th>Expense Name</th>
                <th>Vendor</th>
                <th>Amount</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="expense" items="${expenses}">
                <tr>
                    <td>
                        <a href="/expenses/${expense.id}">
                            <c:out value="${expense.expenseName}"/>
                        </a>
                    </td>

                    <td>
                        <c:out value="${expense.vendor}"/>
                    </td>

                    <td>
                        $<c:out value="${expense.amount}"/>
                    </td>

                    <td>
                        <a href="/expenses/${expense.id}/edit">Edit</a>

                        <form action="/expenses/${expense.id}/delete" method="post"
                              style="display:inline;">
                            <input type="submit" value="Delete"
                                   onclick="return confirm('Delete this expense?');">
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <hr>

    <h2>Add an Expense</h2>

    <form:form action="/expenses" method="post" modelAttribute="expense">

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

        <input type="submit" value="Add Expense">

    </form:form>

</body>
</html>
