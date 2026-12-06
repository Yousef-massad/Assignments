<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Project Details | Christmas Projects</title>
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

    <main class="max-w-5xl mx-auto px-5 py-12">

        <div class="mb-8">
            <p class="text-xs uppercase tracking-[0.3em] text-[#9b7540] font-bold">
                Project Overview
            </p>

            <h1 class="font-serif text-4xl md:text-5xl mt-3">
                ${project.title}
            </h1>

            <p class="text-[#806f6d] mt-3">
                Everything you need to know about this project.
            </p>
        </div>

        <section class="bg-[#fffdf9] rounded-3xl border border-[#e5d5bd]
                        shadow-xl overflow-hidden">

            <div class="bg-gradient-to-r from-[#32121d] to-[#72243b]
                        px-7 md:px-10 py-8 text-white">

                <div class="flex flex-wrap justify-between items-center gap-4">
                    <div>
                        <p class="text-xs uppercase tracking-[0.25em] text-[#e5c98e]">
                            Project Details
                        </p>

                        <h2 class="font-serif text-3xl mt-2">
                            ${project.title}
                        </h2>
                    </div>

                    <div class="text-5xl opacity-80">🎄</div>
                </div>

            </div>

            <div class="p-7 md:p-10">

                <div class="grid sm:grid-cols-2 gap-5 mb-8">

                    <div class="rounded-2xl bg-[#f8f1e9] border border-[#eadfce] p-5">
                        <p class="text-xs uppercase tracking-widest text-[#9b7540] font-bold">
                            Team Lead
                        </p>

                        <p class="font-semibold text-lg mt-2">
                            ${project.teamLead.firstName}
                            ${project.teamLead.lastName}
                        </p>
                    </div>

                    <div class="rounded-2xl bg-[#f8f1e9] border border-[#eadfce] p-5">
                        <p class="text-xs uppercase tracking-widest text-[#9b7540] font-bold">
                            Due Date
                        </p>

                        <p class="font-semibold text-lg mt-2">
                            ${project.dueDate}
                        </p>
                    </div>

                </div>

                <div>
                    <h3 class="font-serif text-2xl mb-3">
                        About this Project
                    </h3>

                    <p class="text-[#6f5b59] leading-8 whitespace-pre-line">
                        ${project.description}
                    </p>
                </div>

                <div class="border-t border-[#eadfce] my-8"></div>

                <div class="flex flex-wrap gap-3">

                    <a href="/projects/${project.id}/tasks"
                       class="rounded-xl bg-gradient-to-r from-[#8f263d] to-[#641b31]
                              px-6 py-3 text-white font-bold shadow-md
                              hover:brightness-110 transition">
                        View Project Tasks ✦
                    </a>

                    <a href="/dashboard"
                       class="rounded-xl border border-[#c6a15b] px-6 py-3
                              text-[#785a28] font-semibold hover:bg-[#f8f1e9] transition">
                        Back to Dashboard
                    </a>

                </div>

                <c:if test="${currentUser.id == project.teamLead.id}">

                    <div class="border-t border-[#eadfce] my-8"></div>

                    <div>
                        <p class="text-xs uppercase tracking-[0.2em]
                                  text-[#9b7540] font-bold mb-4">
                            Project Management
                        </p>

                        <div class="flex flex-wrap gap-3">

                            <a href="/projects/${project.id}/edit"
                               class="rounded-xl bg-[#c6a15b] px-6 py-3
                                      text-[#32121d] font-bold
                                      hover:brightness-110 transition">
                                Edit Project
                            </a>

                            <form action="/projects/${project.id}/delete"
                                  method="POST"
                                  onsubmit="return confirm('Are you sure you want to delete this project?');">

                                <button type="submit"
                                        class="rounded-xl border border-red-200
                                               bg-red-50 px-6 py-3 font-bold
                                               text-red-700 hover:bg-red-100 transition">
                                    Delete Project
                                </button>

                            </form>

                        </div>
                    </div>

                </c:if>

            </div>
        </section>

        <p class="text-center text-sm text-[#9b8983] mt-8">
            ✦ Great projects are built together. ✦
        </p>

    </main>
</div>

</body>
</html>