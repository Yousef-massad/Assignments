
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Project</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen flex items-center justify-center">

<div class="bg-white p-8 rounded-xl shadow-md w-full max-w-lg">

    <h1 class="text-3xl font-bold mb-6">Edit Project</h1>

    <!-- Validation Errors -->
    <c:if test="${not empty errors}">
        <div class="bg-red-100 text-red-700 p-3 rounded mb-4">
            <c:forEach var="error" items="${errors}">
                <p>${error.defaultMessage}</p>
            </c:forEach>
        </div>
    </c:if>

    <form action="/projects/${project.id}/edit" method="POST" class="space-y-4">

        <!-- Project Title -->
        <div>
            <label class="block mb-1">Project Title</label>
            <input
                type="text"
                name="title"
                value="${project.title}"
                required
                class="w-full p-3 border rounded"
            >
        </div>

        <!-- Description -->
        <div>
            <label class="block mb-1">Description</label>
            <textarea
                name="description"
                required
                class="w-full p-3 border rounded"
            >${project.description}</textarea>
        </div>

        <!-- Due Date -->
        <div>
            <label class="block mb-1">Due Date</label>
            <input
                type="date"
                name="dueDate"
                value="${project.dueDate}"
                min="<%= java.time.LocalDate.now() %>"
                required
                class="w-full p-3 border rounded"
            >
        </div>

        <!-- Buttons -->
        <div class="flex gap-3">

            <button
                type="submit"
                class="bg-purple-700 text-white px-5 py-2 rounded hover:bg-purple-800"
            >
                Update Project
            </button>

            <a
                href="/dashboard"
                class="bg-gray-300 px-5 py-2 rounded hover:bg-gray-400"
            >
                Cancel
            </a>

        </div>

    </form>

</div>

</body>
</html>
