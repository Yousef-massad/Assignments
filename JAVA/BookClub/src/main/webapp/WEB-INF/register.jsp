
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Join Book Club</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'DM Sans', sans-serif; }
        .serif { font-family: 'Playfair Display', serif; }
    </style>
</head>

<body class="min-h-screen bg-[#f7f4ef] flex items-center justify-center p-5">

<div class="w-full max-w-5xl grid md:grid-cols-2 bg-white rounded-3xl overflow-hidden shadow-2xl">

    <div class="bg-[#28143f] text-white p-10 md:p-14 flex flex-col justify-between">
        <div>
            <a href="${pageContext.request.contextPath}/login"
               class="text-sm text-purple-200 hover:text-white">← Back to login</a>

            <h1 class="serif text-5xl font-bold mt-16 leading-tight">
                Every book<br>
                opens a new<br>
                <span class="text-[#d9b8ff]">world.</span>
            </h1>

            <p class="text-purple-200 mt-6 leading-7">
                Join a community of readers, discover amazing stories,
                and share the books that changed your perspective.
            </p>
        </div>

        <div class="mt-16 border-t border-purple-700 pt-6">
            <p class="text-sm text-purple-300">BOOK CLUB</p>
            <p class="text-xs text-purple-400 mt-1">A little corner for people who love stories.</p>
        </div>
    </div>

    <div class="p-8 md:p-14">
        <div class="mb-9">
            <p class="text-[#8054a5] font-bold text-sm tracking-widest uppercase">Get started</p>
            <h2 class="serif text-4xl font-bold text-[#28143f] mt-2">Create account</h2>
            <p class="text-gray-500 mt-2">Your next favorite book is waiting.</p>
        </div>

        <form:form action="${pageContext.request.contextPath}/register"
                   method="POST" modelAttribute="newUser" class="space-y-5">

            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-2">Username</label>
                <form:input path="username" placeholder="Choose a username"
                    class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3 outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent"/>
                <form:errors path="username" cssClass="text-red-500 text-xs mt-1 block"/>
            </div>

            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-2">Email address</label>
                <form:input path="email" type="email" placeholder="you@example.com"
                    class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3 outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent"/>
                <form:errors path="email" cssClass="text-red-500 text-xs mt-1 block"/>
            </div>

            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-2">Password</label>
                <form:password path="password" placeholder="At least 8 characters"
                    class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3 outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent"/>
                <form:errors path="password" cssClass="text-red-500 text-xs mt-1 block"/>
            </div>

            <button type="submit"
                class="w-full bg-[#6b3c91] hover:bg-[#512b70] text-white font-bold py-3.5 rounded-xl shadow-lg shadow-purple-200 transition duration-200">
                Create my account →
            </button>
        </form:form>

        <p class="text-center text-sm text-gray-500 mt-7">
            Already have an account?
            <a href="${pageContext.request.contextPath}/login" class="font-bold text-[#6b3c91] hover:underline">Log in</a>
        </p>
    </div>
</div>

</body>
</html>
