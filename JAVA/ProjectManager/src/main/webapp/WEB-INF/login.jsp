<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen flex items-center justify-center">

<div class="bg-white p-8 rounded-xl shadow-md w-full max-w-md">

    <h1 class="text-3xl font-bold text-center mb-6">
        Welcome Back
    </h1>

    <% if (request.getAttribute("error") != null) { %>
        <p class="text-red-600 text-center mb-4">
            <%= request.getAttribute("error") %>
        </p>
    <% } %>

    <form action="/login" method="POST" class="space-y-4">

        <input type="email" name="email"
               placeholder="Email"
               required class="w-full p-3 border rounded">

        <input type="password" name="password"
               placeholder="Password"
               required class="w-full p-3 border rounded">

        <button type="submit"
                class="w-full bg-purple-700 text-white p-3 rounded hover:bg-purple-800">
            Login
        </button>

    </form>

    <p class="text-center mt-4">
        Don't have an account?
        <a href="/register" class="text-purple-700">Register</a>
    </p>

</div>

</body>
</html>