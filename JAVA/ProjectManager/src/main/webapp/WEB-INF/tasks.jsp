<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Project Tasks | Christmas Projects</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-[#f8f1e9] text-[#32121d]">

<div class="fixed inset-0 pointer-events-none overflow-hidden">
    <span class="absolute top-20 left-[10%] text-white text-2xl animate-bounce">❄</span>
    <span class="absolute top-48 right-[15%] text-white text-xl animate-pulse">✦</span>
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
                ← Dashboard
            </a>

        </div>
    </header>

    <main class="max-w-4xl mx-auto px-5 py-12">

        <div class="mb-8">
            <p class="text-xs uppercase tracking-[0.3em] text-[#9b7540] font-bold">
                Team Workspace
            </p>

            <h1 class="font-serif text-4xl md:text-5xl mt-3">
                ${project.title}
            </h1>

            <p class="text-[#806f6d] mt-3">
                Organize your team's work, one task at a time.
            </p>

            <p class="text-sm text-[#9b7540] mt-3">
                Team Lead:
                <strong class="text-[#32121d]">
                    ${project.teamLead.firstName}
                    ${project.teamLead.lastName}
                </strong>
            </p>
        </div>

        <!-- Add Task Form -->
        <section class="bg-[#fffdf9] rounded-3xl border border-[#e5d5bd]
                        shadow-xl p-7 md:p-9 mb-10">

            <div class="flex justify-between items-center mb-6">
                <div>
                    <p class="text-xs uppercase tracking-[0.25em] text-[#9b7540] font-bold">
                        Keep the momentum
                    </p>

                    <h2 class="font-serif text-2xl mt-2">
                        Add a New Task
                    </h2>
                </div>

                <span class="text-4xl">🎄</span>
            </div>

            <c:if test="${not empty errors}">
                <div class="bg-red-50 border border-red-200 text-red-700
                            rounded-xl p-4 mb-5 text-sm">
                    <c:forEach var="error" items="${errors}">
                        <p>${error}</p>
                    </c:forEach>
                </div>
            </c:if>

            <form action="/projects/${project.id}/tasks/new"
                  method="POST" class="space-y-5">

                <div>
                    <label for="content" class="block text-sm font-bold mb-2">
                        Task Description
                    </label>

                    <textarea id="content" name="content"
                              rows="4" required
                              placeholder="What needs to be done?"
                              class="w-full rounded-xl border border-[#e5d5bd]
                                     bg-[#fffefa] px-4 py-3 outline-none resize-y
                                     focus:border-[#c6a15b]
                                     focus:ring-4 focus:ring-[#c6a15b]/20"></textarea>
                </div>

                <div class="flex justify-end">
                    <button type="submit"
                            class="rounded-xl bg-gradient-to-r from-[#8f263d] to-[#641b31]
                                   px-7 py-3 font-bold text-white shadow-lg
                                   hover:brightness-110 transition">
                        Add Task ✦
                    </button>
                </div>

            </form>
        </section>

        <!-- Tasks List -->
        <section>

            <div class="flex flex-wrap items-end justify-between gap-3 mb-6">
                <div>
                    <p class="text-xs uppercase tracking-[0.25em] text-[#9b7540] font-bold">
                        Team Activity
                    </p>

                    <h2 class="font-serif text-3xl mt-2">
                        Project Tasks
                    </h2>
                </div>

                <span class="rounded-full bg-[#ead9b9] text-[#785a28]
                             px-4 py-2 text-xs font-bold">
                    Shared Tasks
                </span>
            </div>

            <div class="space-y-4">

                <c:forEach var="task" items="${tasks}">

                    <article class="bg-[#fffdf9] rounded-2xl
                                    border border-[#e5d5bd] shadow-md
                                    p-6 hover:shadow-lg transition">

                        <div class="flex gap-4">

                            <div class="w-10 h-10 shrink-0 rounded-full
                                        bg-[#f0e3ca] text-[#9b7540]
                                        flex items-center justify-center text-xl">
                                ✦
                            </div>

                            <div class="flex-1 min-w-0">

                                <p class="text-[#463337] leading-7 whitespace-pre-line">
                                    ${task.content}
                                </p>

                                <div class="border-t border-[#eadfce] mt-5 pt-4
                                            flex flex-wrap gap-x-5 gap-y-2
                                            text-xs text-[#8a7773]">

                                    <span>
                                        Added by:
                                        <strong class="text-[#57333b]">
                                            ${task.creator.firstName}
                                            ${task.creator.lastName}
                                        </strong>
                                    </span>

                                    <span>
                                        ${task.createdAt}
                                    </span>

                                </div>

                            </div>
                        </div>

                    </article>

                </c:forEach>

                <c:if test="${empty tasks}">
                    <div class="bg-[#fffdf9] rounded-2xl border border-[#e5d5bd]
                                shadow-md p-10 text-center">

                        <div class="text-5xl mb-4">❄</div>

                        <h3 class="font-serif text-2xl">
                            A fresh start
                        </h3>

                        <p class="text-[#806f6d] mt-2">
                            No tasks have been added yet.
                            Create the first one above.
                        </p>

                    </div>
                </c:if>

            </div>

        </section>

        <div class="text-center mt-10">
            <a href="/dashboard"
               class="inline-block rounded-xl border border-[#c6a15b]
                      px-6 py-3 text-[#785a28] font-semibold
                      hover:bg-[#fffdf9] transition">
                ← Back to Dashboard
            </a>
        </div>

        <p class="text-center text-sm text-[#9b8983] mt-8">
            ✦ One team. One goal. Many little wins. ✦
        </p>

    </main>
</div>

</body>
</html>