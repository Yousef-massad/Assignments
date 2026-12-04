<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Project Manager Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">

<div class="max-w-6xl mx-auto p-8">

    <!-- Header -->
    <div class="flex justify-between items-center mb-8">

        <div>
            <h1 class="text-3xl font-bold">Project Manager</h1>
            <p class="text-gray-500">Welcome, ${currentUser.firstName}</p>
        </div>

        <div class="flex gap-3">
            <a href="/projects/new"
               class="bg-purple-700 text-white px-5 py-2 rounded">
                New Project
            </a>

            <a href="/logout"
               class="bg-red-600 text-white px-5 py-2 rounded">
                Logout
            </a>
        </div>

    </div>

    <!-- Joined Projects -->
    <div class="bg-white p-6 rounded-xl shadow mb-8">

        <h2 class="text-xl font-bold mb-4">My Projects</h2>

        <table class="w-full text-left">

            <thead>
            <tr class="border-b">
                <th class="p-3">Project</th>
                <th class="p-3">Due Date</th>
                <th class="p-3">Team Lead</th>
                <th class="p-3">Action</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="project" items="${joinedProjects}">
                <tr class="border-b">

                    <td class="p-3">
                        <a href="/projects/${project.id}"
                           class="text-purple-700">
                            ${project.title}
                        </a>
                    </td>

                    <td class="p-3">${project.dueDate}</td>

                    <td class="p-3">
                        ${project.teamLead.firstName}
                    </td>

                    <td class="p-3">
                        <c:choose>

                            <c:when test="${project.teamLead.id == currentUser.id}">
                                <a href="/projects/${project.id}/edit"
                                   class="text-blue-600">
                                    Edit
                                </a>
                            </c:when>

                            <c:otherwise>
                                <form action="/projects/${project.id}/leave" method="POST">
                                    <button type="submit" class="text-red-600">
                                        Leave Team
                                    </button>
                                </form>
                            </c:otherwise>

                        </c:choose>
                    </td>

                </tr>
            </c:forEach>
            </tbody>

        </table>

    </div>

    <!-- Available Projects -->
    <div class="bg-white p-6 rounded-xl shadow">

        <h2 class="text-xl font-bold mb-4">Other Projects</h2>

        <table class="w-full text-left">

            <thead>
            <tr class="border-b">
                <th class="p-3">Project</th>
                <th class="p-3">Due Date</th>
                <th class="p-3">Team Lead</th>
                <th class="p-3">Action</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="project" items="${availableProjects}">
                <tr class="border-b">

                    <td class="p-3">${project.title}</td>

                    <td class="p-3">${project.dueDate}</td>

                    <td class="p-3">
                        ${project.teamLead.firstName}
                    </td>

                    <td class="p-3">
                        <form action="/projects/${project.id}/join" method="POST">
                            <button type="submit"
                                    class="text-green-600">
                                Join Team
                            </button>
                        </form>
                    </td>

                </tr>
            </c:forEach>
            </tbody>

        </table>

    </div>

</div>

</body>
</html>