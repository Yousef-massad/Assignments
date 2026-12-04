<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Project Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">

<div class="max-w-3xl mx-auto mt-12 bg-white p-8 rounded-xl shadow">

    <h1 class="text-3xl font-bold mb-6">Project Details</h1>

    <div class="space-y-4">

        <div>
            <h2 class="text-gray-500 text-sm">Project Title</h2>
            <p class="text-xl font-semibold">${project.title}</p>
        </div>

        <div>
            <h2 class="text-gray-500 text-sm">Description</h2>
            <p>${project.description}</p>
        </div>

        <div>
            <h2 class="text-gray-500 text-sm">Due Date</h2>
            <p>${project.dueDate}</p>
        </div>

        <div>
            <h2 class="text-gray-500 text-sm">Project Lead</h2>
            <p>${project.teamLead.firstName} ${project.teamLead.lastName}</p>
        </div>

    </div>

    <div class="flex flex-wrap gap-3 mt-8">

        <a href="/projects/${project.id}/tasks"
           class="bg-purple-700 text-white px-5 py-2 rounded hover:bg-purple-800">
            See Tasks
        </a>

        <c:if test="${currentUser.id == project.teamLead.id}">

            <a href="/projects/${project.id}/edit"
               class="bg-blue-600 text-white px-5 py-2 rounded hover:bg-blue-700">
                Edit Project
            </a>

            <form action="/projects/${project.id}/delete"
                  method="POST"
                  onsubmit="return confirm('Are you sure you want to delete this project?');">

                <button type="submit"
                        class="bg-red-600 text-white px-5 py-2 rounded hover:bg-red-700">
                    Delete Project
                </button>

            </form>

        </c:if>

        <a href="/dashboard"
           class="bg-gray-300 px-5 py-2 rounded hover:bg-gray-400">
            Back to Dashboard
        </a>

    </div>

</div>

</body>
</html>