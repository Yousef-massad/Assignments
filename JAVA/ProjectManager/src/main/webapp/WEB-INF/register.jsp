<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex items-center justify-center">

<div class="bg-white p-8 rounded-xl shadow-md w-full max-w-md">

    <h1 class="text-3xl font-bold text-center mb-6">
        Create Account
    </h1>

    <form action="/register" method="POST" class="space-y-4">

        <input type="text" name="firstName"
               placeholder="First Name"
               required class="w-full p-3 border rounded">

        <input type="text" name="lastName"
               placeholder="Last Name"
               required class="w-full p-3 border rounded">

        <input type="email" name="email"
               placeholder="Email"
               required class="w-full p-3 border rounded">

        <input type="password" name="password"
               placeholder="Password"
               required class="w-full p-3 border rounded">

        <input type="password" name="confirmPassword"
               placeholder="Confirm Password"
               required class="w-full p-3 border rounded">

        <button type="submit"
                class="w-full bg-purple-700 text-white p-3 rounded hover:bg-purple-800">
            Register
        </button>

    </form>

    <p class="text-center mt-4">
        Already have an account?
        <a href="/login" class="text-purple-700">Login</a>
    </p>

</div>
</body>
</html>