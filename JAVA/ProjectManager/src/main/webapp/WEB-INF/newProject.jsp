<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New Project | Christmas Projects</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-[#f8f1e9] text-[#32121d]">

<div class="fixed inset-0 pointer-events-none overflow-hidden">
    <span class="absolute top-16 left-[12%] text-white text-2xl animate-bounce">❄</span>
    <span class="absolute top-40 right-[15%] text-white text-xl animate-pulse">✦</span>
    <span class="absolute top-72 left-[5%] text-white text-lg animate-pulse">✧</span>
    <span class="absolute bottom-10 right-[5%] text-5xl opacity-50">🎄</span>
</div>

<div class="relative">

    <header class="bg-gradient-to-r from-[#32121d] to-[#72243b]
                   border-b border-[#c6a15b]/60 shadow-lg">
        <div class="max-w-6xl mx-auto px-5 py-5 flex justify-between items-center">
            <a href="/dashboard" class="text-white font-serif text-2xl">
                <span class="text-[#e5c98e]">✦</span> Christmas Projects
            </a>

            <a href="/dashboard"
               class="text-sm text-[#ead8d2] hover:text-[#e5c98e] transition">
                ← Back to Dashboard
            </a>
        </div>
    </header>

    <main class="max-w-3xl mx-auto px-5 py-12">

        <div class="text-center mb-8">
            <div class="text-5xl mb-4">🎄</div>

            <p class="text-xs uppercase tracking-[0.3em] text-[#9b7540] font-bold">
                Start something meaningful
            </p>

            <h1 class="font-serif text-4xl md:text-5xl mt-3">
                Create a Project
            </h1>

            <p class="text-[#806f6d] mt-3">
                Give your team a goal worth working toward.
            </p>
        </div>

        <section class="bg-[#fffdf9] rounded-3xl border border-[#e5d5bd]
                        shadow-xl p-7 md:p-10">

            <div class="flex items-center gap-3 mb-7">
                <span class="text-2xl text-[#c6a15b]">✦</span>
                <h2 class="font-serif text-2xl">Project Information</h2>
            </div>

            <c:if test="${not empty errors}">
                <div class="bg-red-50 border border-red-200 text-red-700
                            rounded-xl p-4 mb-6 text-sm">
                    <c:forEach var="error" items="${errors}">
                        <p>${error}</p>
                    </c:forEach>
                </div>
            </c:if>

            <form action="/projects/new" method="POST" class="space-y-6">

                <div>
                    <label for="title" class="block text-sm font-bold mb-2">
                        Project Title
                    </label>

                    <input id="title" name="title" type="text"
                           placeholder="Enter your project title"
                           required
                           class="w-full rounded-xl border border-[#e5d5bd]
                                  bg-[#fffefa] px-4 py-3 outline-none
                                  focus:border-[#c6a15b]
                                  focus:ring-4 focus:ring-[#c6a15b]/20">
                </div>

                <div>
                    <label for="description" class="block text-sm font-bold mb-2">
                        Description
                    </label>

                    <textarea id="description" name="description"
                              rows="5" placeholder="Describe your project..."
                              required
                              class="w-full rounded-xl border border-[#e5d5bd]
                                     bg-[#fffefa] px-4 py-3 outline-none resize-y
                                     focus:border-[#c6a15b]
                                     focus:ring-4 focus:ring-[#c6a15b]/20"></textarea>
                </div>

                <div>
                    <label for="dueDate" class="block text-sm font-bold mb-2">
                        Due Date
                    </label>

                    <input id="dueDate" name="dueDate" type="date"
                           min="<%= java.time.LocalDate.now() %>"
                           required
                           class="w-full rounded-xl border border-[#e5d5bd]
                                  bg-[#fffefa] px-4 py-3 outline-none
                                  focus:border-[#c6a15b]
                                  focus:ring-4 focus:ring-[#c6a15b]/20">
                </div>

                <div class="border-t border-[#eadfce] pt-6 flex flex-col-reverse sm:flex-row
                            justify-end gap-3">

                    <a href="/dashboard"
                       class="text-center rounded-xl border border-[#c6a15b]
                              px-6 py-3 font-semibold text-[#785a28]
                              hover:bg-[#f8f1e9] transition">
                        Cancel
                    </a>

                    <button type="submit"
                            class="rounded-xl bg-gradient-to-r from-[#8f263d] to-[#641b31]
                                   px-7 py-3 font-bold text-white shadow-lg
                                   hover:brightness-110 transition">
                        Create Project ✦
                    </button>

                </div>

            </form>
        </section>

        <p class="text-center text-sm text-[#9b8983] mt-7">
            ✦ Every great project begins with an idea. ✦
        </p>

    </main>
</div>

</body>
</html>