
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Discover Books | Book Club</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'DM Sans', sans-serif; }
        .serif { font-family: 'Playfair Display', serif; }
    </style>
</head>

<body class="min-h-screen bg-[#f7f4ef]">

<nav class="bg-white border-b border-gray-100">
    <div class="max-w-7xl mx-auto px-6 py-5 flex justify-between items-center">
        <a href="${pageContext.request.contextPath}/books" class="serif text-2xl font-bold text-[#28143f]">
            Book<span class="text-[#9b6bc2]">Club.</span>
        </a>

        <div class="flex items-center gap-5">
            <span class="hidden sm:block text-sm text-gray-500">
                Welcome, <strong class="text-[#28143f]"><c:out value="${user.username}"/></strong>
            </span>
            <a href="${pageContext.request.contextPath}/logout"
               class="text-sm font-bold text-[#6b3c91] hover:text-purple-900">Logout</a>
        </div>
    </div>
</nav>

<main class="max-w-7xl mx-auto px-6 py-12">

    <section class="bg-[#28143f] rounded-3xl p-8 md:p-14 text-white relative overflow-hidden">
        <div class="relative z-10 max-w-2xl">
            <p class="text-purple-300 font-bold tracking-[0.25em] text-xs uppercase">Your reading community</p>

            <h1 class="serif text-4xl md:text-6xl font-bold mt-5 leading-tight">
                Discover your<br>next great read.
            </h1>

            <p class="text-purple-200 mt-5 max-w-lg leading-7">
                Explore books shared by readers like you.
                Find a new perspective, a new adventure, or your next favorite story.
            </p>

            <a href="${pageContext.request.contextPath}/books/new"
               class="inline-block mt-8 bg-[#d9b8ff] hover:bg-white text-[#28143f] font-bold px-6 py-3 rounded-xl transition">
                + Share a book
            </a>
        </div>

        <div class="absolute -right-12 -bottom-24 w-80 h-80 rounded-full border-[40px] border-purple-700 opacity-30"></div>
        <div class="absolute right-24 top-10 w-32 h-32 rounded-full bg-purple-500 opacity-10 blur-3xl"></div>
    </section>

    <section class="mt-12">
        <div class="flex flex-col sm:flex-row sm:justify-between sm:items-end gap-3 mb-7">
            <div>
                <p class="text-[#8054a5] text-xs font-bold tracking-widest uppercase">Community bookshelf</p>
                <h2 class="serif text-3xl font-bold text-[#28143f] mt-2">Explore the collection</h2>
            </div>

            <p class="text-sm text-gray-500">Books recommended by our readers</p>
        </div>

        <c:choose>
            <c:when test="${not empty books}">
                <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">

                    <c:forEach items="${books}" var="book">
                        <article class="bg-white rounded-2xl p-7 border border-gray-100 shadow-sm hover:shadow-xl hover:-translate-y-1 transition duration-300 flex flex-col">

                            <div class="w-12 h-12 rounded-xl bg-purple-100 flex items-center justify-center text-2xl">
                                📖
                            </div>

                            <h3 class="serif text-2xl font-bold text-[#28143f] mt-6">
                                <c:out value="${book.title}"/>
                            </h3>

                            <p class="text-sm text-gray-500 mt-2">
                                by <span class="font-semibold text-gray-700"><c:out value="${book.author}"/></span>
                            </p>

                            <div class="border-t border-gray-100 mt-6 pt-4">
                                <p class="text-xs text-gray-400 uppercase tracking-wider">Recommended by</p>
                                <p class="text-sm font-semibold text-[#8054a5] mt-1">
                                    <c:out value="${book.user.username}"/>
                                </p>
                            </div>

                            <a href="${pageContext.request.contextPath}/books/${book.id}"
                               class="mt-6 text-center bg-[#f2eaf8] hover:bg-[#6b3c91] hover:text-white text-[#6b3c91] font-bold py-3 rounded-xl transition">
                                View book details →
                            </a>
                        </article>
                    </c:forEach>

                </div>
            </c:when>

            <c:otherwise>
                <div class="bg-white rounded-3xl border border-dashed border-purple-200 text-center py-20 px-6">
                    <div class="text-5xl">📚</div>
                    <h3 class="serif text-2xl font-bold text-[#28143f] mt-5">The bookshelf is empty</h3>
                    <p class="text-gray-500 mt-2">Be the first to share a book with the community.</p>
                    <a href="${pageContext.request.contextPath}/books/new"
                       class="inline-block mt-6 bg-[#6b3c91] text-white font-bold px-6 py-3 rounded-xl hover:bg-[#512b70] transition">
                        Add the first book
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </section>

</main>

<footer class="text-center text-sm text-gray-400 py-8">
    Made for readers, by readers. © Book Club
</footer>

</body>
</html>
