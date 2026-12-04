
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Book | Book Club</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'DM Sans', sans-serif;
        }
        h1 {
            font-family: 'Playfair Display', serif;
        }
    </style>
</head>

<body class="min-h-screen bg-[#f8f5ef] text-gray-800">

    <nav class="bg-white border-b border-gray-200 px-8 py-5">
        <div class="max-w-4xl mx-auto flex justify-between items-center">
            <a href="${pageContext.request.contextPath}/books"
               class="text-2xl font-bold text-purple-900">
                Book Club
            </a>

            <a href="${pageContext.request.contextPath}/logout"
               class="text-sm text-gray-500 hover:text-purple-800">
                Logout
            </a>
        </div>
    </nav>

    <main class="max-w-2xl mx-auto px-6 py-16">

        <a href="${pageContext.request.contextPath}/books/${book.id}"
           class="text-sm text-purple-800 hover:underline">
            ← Back to book
        </a>

        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-8 mt-6">

            <p class="text-sm uppercase tracking-widest text-purple-700 font-semibold mb-3">
                Your bookshelf
            </p>

            <h1 class="text-4xl font-bold mb-3">
                Edit your book
            </h1>

            <p class="text-gray-500 mb-8">
                Update the book details and your thoughts about it.
            </p>

            <form:form
                action="${pageContext.request.contextPath}/books/${book.id}/edit"
                method="POST"
                modelAttribute="book">

                <div class="mb-5">
                    <form:label path="title"
                                class="block text-sm font-semibold mb-2">
                        Book Title
                    </form:label>

                    <form:input path="title"
                                class="w-full border border-gray-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-purple-500"/>
                </div>

                <div class="mb-5">
                    <form:label path="author"
                                class="block text-sm font-semibold mb-2">
                        Author
                    </form:label>

                    <form:input path="author"
                                class="w-full border border-gray-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-purple-500"/>
                </div>

                <div class="mb-8">
                    <form:label path="thought"
                                class="block text-sm font-semibold mb-2">
                        Your Thoughts
                    </form:label>

                    <form:textarea path="thought"
                                   rows="5"
                                   class="w-full border border-gray-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-purple-500"/>
                </div>

                <div class="flex gap-3">
                    <button type="submit"
                            class="flex-1 bg-purple-900 text-white py-3 rounded-lg font-semibold hover:bg-purple-800 transition">
                        Save Changes
                    </button>

                    <a href="${pageContext.request.contextPath}/books/${book.id}"
                       class="px-6 py-3 rounded-lg border border-gray-300 text-gray-600 hover:bg-gray-50">
                        Cancel
                    </a>
                </div>

            </form:form>

        </div>
    </main>

</body>
</html>
