
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${book.title}"/> | Book Club</title>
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

        <a href="${pageContext.request.contextPath}/logout"
           class="text-sm font-bold text-[#6b3c91] hover:text-purple-900">Logout</a>
    </div>
</nav>

<main class="max-w-4xl mx-auto px-6 py-12">

    <a href="${pageContext.request.contextPath}/books"
       class="inline-flex items-center text-sm font-bold text-[#8054a5] hover:text-[#28143f] mb-8">
        ← Back to all books
    </a>

    <article class="bg-white rounded-3xl shadow-xl shadow-purple-100/50 overflow-hidden border border-gray-100">

        <div class="bg-[#28143f] p-10 md:p-14 text-white relative overflow-hidden">
            <div class="relative z-10">
                <span class="inline-block bg-purple-700/60 text-purple-100 text-xs font-bold uppercase tracking-widest px-4 py-2 rounded-full">
                    Book spotlight
                </span>

                <div class="text-6xl mt-8">📖</div>

                <h1 class="serif text-4xl md:text-6xl font-bold mt-6 leading-tight">
                    <c:out value="${book.title}"/>
                </h1>

                <p class="text-purple-200 text-lg mt-4">
                    Written by <span class="font-bold text-white"><c:out value="${book.author}"/></span>
                </p>
            </div>

            <div class="absolute -right-16 -bottom-32 w-80 h-80 rounded-full border-[45px] border-purple-700 opacity-30"></div>
        </div>

        <div class="p-8 md:p-14">

            <div class="flex items-center gap-4 mb-10">
                <div class="w-12 h-12 rounded-full bg-purple-100 flex items-center justify-center text-xl">
                    👤
                </div>

                <div>
                    <p class="text-xs uppercase tracking-wider text-gray-400 font-bold">Recommended by</p>
                    <p class="font-bold text-[#28143f] mt-1">
                        <c:out value="${book.user.username}"/>
                    </p>
                </div>
            </div>

            <div class="border-t border-gray-100 pt-8">
                <p class="text-[#8054a5] text-xs font-bold tracking-widest uppercase">Reader's review</p>

                <h2 class="serif text-2xl font-bold text-[#28143f] mt-3">
                    Why this book?
                </h2>

                <p class="text-gray-600 leading-8 mt-5 whitespace-pre-line">
                    <c:out value="${book.thought}"/>
                </p>
            </div>

            <!-- Edit and Delete buttons: Only the book owner can see them -->
            <c:if test="${book.user.id == user.id}">

                <div class="flex flex-col sm:flex-row gap-3 mt-10 pt-7 border-t border-gray-100">

                    <a href="${pageContext.request.contextPath}/books/${book.id}/edit"
                       class="flex-1 text-center bg-[#6b3c91] hover:bg-[#512b70] text-white font-bold px-7 py-3.5 rounded-xl transition">
                        Edit Book
                    </a>

                    <form action="${pageContext.request.contextPath}/books/${book.id}/delete"
                          method="POST"
                          class="flex-1"
                          onsubmit="return confirm('Are you sure you want to delete this book?');">

                        <button type="submit"
                                class="w-full bg-red-600 hover:bg-red-700 text-white font-bold px-7 py-3.5 rounded-xl transition">
                            Delete Book
                        </button>

                    </form>

                </div>

            </c:if>

            <div class="mt-10">
                <a href="${pageContext.request.contextPath}/books"
                   class="inline-block bg-gray-100 hover:bg-gray-200 text-[#28143f] font-bold px-7 py-3.5 rounded-xl transition">
                    Explore more books →
                </a>
            </div>

        </div>
    </article>

</main>

<footer class="text-center text-sm text-gray-400 py-8">
    Made for readers, by readers. © Book Club
</footer>

</body>
</html>
