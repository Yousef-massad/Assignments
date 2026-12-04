<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Project Tasks</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">

<div class="max-w-4xl mx-auto py-10 px-4">

    <div class="bg-white p-8 rounded-xl shadow mb-8">

        <h1 class="text-3xl font-bold mb-2">Project Tasks</h1>

        <h2 class="text-xl text-purple-700 font-semibold mb-4">
            ${project.title}
        </h2>

        <p class="text-gray-600 mb-6">
            Project Lead:
            ${project.teamLead.firstName}
            ${project.teamLead.lastName}
        </p>

        <a href="/dashboard"
           class="text-purple-700 hover:underline">
            Back to Dashboard
        </a>

    </div>

    <!-- Add New Task -->

    <div class="bg-white p-8 rounded-xl shadow mb-8">

        <h2 class="text-2xl font-bold mb-5">Add New Task</h2>

        <c:if test="${not empty errors}">
            <div class="bg-red-100 text-red-700 p-3 rounded mb-4">
                <c:forEach var="error" items="${errors}">
                    <p>${error.defaultMessage}</p>
                </c:forEach>
            </div>
        </c:if>

        <form action="/projects/${project.id}/tasks/new"
              method="POST"
              class="space-y-4">

            <div>
                <label class="block font-medium mb-2">
                    Task Description
                </label>

                <textarea name="content"
                          required
                          class="w-full p-3 border rounded-lg"
                          placeholder="Describe the task..."></textarea>
            </div>

            <button type="submit"
                    class="bg-purple-700 text-white px-6 py-3 rounded-lg hover:bg-purple-800">
                Add Task
            </button>

        </form>

    </div>

    <!-- Existing Tasks -->

    <div class="bg-white p-8 rounded-xl shadow">

        <h2 class="text-2xl font-bold mb-6">Existing Tasks</h2>

        <c:choose>

            <c:when test="${empty tasks}">
                <p class="text-gray-500">
                    No tasks have been added to this project yet.
                </p>
            </c:when>

            <c:otherwise>

                <div class="space-y-4">

                    <c:forEach var="task" items="${tasks}">

                        <div class="border rounded-lg p-5">

                            <p class="text-lg font-semibold mb-3">
                                ${task.content}
                            </p>

                            <div class="text-sm text-gray-500 space-y-1">

                                <p>
                                    Created by:
                                    ${task.creator.firstName}
                                    ${task.creator.lastName}
                                </p>

                                <p>
                                    Created at: ${task.createdAt}
                                </p>

                            </div>

                        </div>

                    </c:forEach>

                </div>

            </c:otherwise>

        </c:choose>

    </div>

</div>

</body>
</html>