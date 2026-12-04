
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Book Club</title>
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
            <p class="text-sm tracking-[0.3em] text-purple-300 font-bold">BOOK CLUB</p>

            <h1 class="serif text-5xl font-bold mt-20 leading-tight">
                Stories are<br>
                better when<br>
                <span class="text-[#d9b8ff]">shared.</span>
            </h1>

            <p class="text-purple-200 mt-6 leading-7">
                Come back to your reading community.
                Find inspiration in what others are reading.
            </p>
        </div>

        <p class="text-sm text-purple-400 mt-16">Read. Discover. Share.</p>
    </div>

    <div class="p-8 md:p-14 flex flex-col justify-center">
        <div class="mb-9">
            <p class="text-[#8054a5] font-bold text-sm tracking-widest uppercase">Welcome back</p>
            <h2 class="serif text-4xl font-bold text-[#28143f] mt-2">Sign in</h2>
            <p class="text-gray-500 mt-2">Your bookshelf missed you.</p>
        </div>

        <c:if test="${not empty error}">
            <div class="bg-red-50 border border-red-200 text-red-600 rounded-xl p-3 text-sm mb-5">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="POST" class="space-y-5">

            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-2">Email address</label>
                <input type="email" name="email" required placeholder="you@example.com"
                    class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3 outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent">
            </div>

            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-2">Password</label>
                <input type="password" name="password" required placeholder="Enter your password"
                    class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3 outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent">
            </div>

            <button type="submit"
                class="w-full bg-[#6b3c91] hover:bg-[#512b70] text-white font-bold py-3.5 rounded-xl shadow-lg shadow-purple-200 transition duration-200">
                Login to your account →
            </button>
        </form>

        <p class="text-center text-sm text-gray-500 mt-7">
            New to Book Club?
            <a href="${pageContext.request.contextPath}/register" class="font-bold text-[#6b3c91] hover:underline">Create an account</a>
        </p>
    </div>
</div>

</body>
</html>
