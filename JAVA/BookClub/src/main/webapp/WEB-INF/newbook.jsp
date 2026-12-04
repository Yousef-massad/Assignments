
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Share a Book | Book Club</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'DM Sans', sans-serif; }
        .serif { font-family: 'Playfair Display', serif; }
    </style>
</head>

<body class="min-h-screen bg-[#f7f4ef]">

<nav class="bg-white border-b border-gray-100">
    <div class="max-w-6xl mx-auto px-6 py-5 flex justify-between items-center">
        <a href="${pageContext.request.contextPath}/books" class="serif text-2xl font-bold text-[#28143f]">
            Book<span class="text-[#9b6bc2]">Club.</span>
        </a>
        <a href="${pageContext.request.contextPath}/books" class="text-sm font-semibold text-gray-500 hover:text-[#6b3c91]">
            ← Back to bookshelf
        </a>
    </div>
</nav>

<main class="max-w-3xl mx-auto px-6 py-14">

    <div class="text-center mb-10">
        <div class="inline-flex items-center justify-center w-16 h-16 rounded-2xl bg-purple-100 text-3xl">
            ✨
        </div>

        <p class="text-[#8054a5] font-bold text-xs tracking-widest uppercase mt-6">Share the inspiration</p>
        <h1 class="serif text-4xl md:text-5xl font-bold text-[#28143f] mt-3">Add a new book</h1>
        <p class="text-gray-500 mt-3">Every great recommendation starts with you.</p>
    </div>

    <div class="bg-white rounded-3xl shadow-xl shadow-purple-100/50 border border-gray-100 p-8 md:p-10">

        <form:form action="${pageContext.request.contextPath}/books"
                   method="POST" modelAttribute="book" class="space-y-6">

            <div>
                <label class="block text-sm font-bold text-gray-700 mb-2">Book title</label>
                <form:input path="title" placeholder="e.g. The Great Gatsby"
                    class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3.5 outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent"/>
                <form:errors path="title" cssClass="text-red-500 text-xs mt-1 block"/>
            </div>

            <div>
                <label class="block text-sm font-bold text-gray-700 mb-2">Author</label>
                <form:input path="author" placeholder="Who wrote this book?"
                    class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3.5 outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent"/>
                <form:errors path="author" cssClass="text-red-500 text-xs mt-1 block"/>
            </div>

            <div>
                <label class="block text-sm font-bold text-gray-700 mb-2">Your thoughts</label>
                <p class="text-xs text-gray-400 mb-2">Tell the community why you recommend this book.</p>
                <form:textarea path="thought" rows="6" placeholder="What did you love about this book?"
                    class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3.5 outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent resize-y"/>
                <form:errors path="thought" cssClass="text-red-500 text-xs mt-1 block"/>
            </div>

            <div class="flex flex-col sm:flex-row gap-3 pt-2">
                <button type="submit"
                    class="flex-1 bg-[#6b3c91] hover:bg-[#512b70] text-white font-bold py-4 rounded-xl shadow-lg shadow-purple-200 transition">
                    Publish book →
                </button>

                <a href="${pageContext.request.contextPath}/books"
                   class="text-center px-7 py-4 rounded-xl bg-gray-100 hover:bg-gray-200 text-gray-600 font-bold transition">
                    Cancel
                </a>
            </div>

        </form:form>
    </div>

</main>

</body>
</html>
