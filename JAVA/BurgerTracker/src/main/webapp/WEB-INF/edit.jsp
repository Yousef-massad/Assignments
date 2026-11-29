<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<h1>Edit Burger</h1>

<a href="/">Go back</a>

<form:form action="/burgers/edit/${burger.id}"
           method="post"
           modelAttribute="burger">

    <p>
        Burger Name:
        <form:input path="name"/>
        <form:errors path="name"/>
    </p>

    <p>
        Restaurant Name:
        <form:input path="restaurantName"/>
        <form:errors path="restaurantName"/>
    </p>

    <p>
        Rating:
        <form:input path="rating" type="number"
                    min="1" max="5"/>
        <form:errors path="rating"/>
    </p>

    <p>
        Notes:
        <form:textarea path="notes"/>
        <form:errors path="notes"/>
    </p>

    <button type="submit">Submit</button>

</form:form>