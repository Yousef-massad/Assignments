<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | Christmas Projects</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-[#f8f1e9] text-[#32121d]">

<div class="fixed inset-0 pointer-events-none overflow-hidden">
    <span class="absolute top-24 left-[8%] text-white text-xl animate-bounce">❄</span>
    <span class="absolute top-52 left-[42%] text-white text-lg animate-pulse">✦</span>
    <span class="absolute top-32 right-[12%] text-white text-2xl animate-bounce">❄</span>
    <span class="absolute bottom-10 right-[4%] text-5xl opacity-50">🎄</span>
    <span class="absolute bottom-10 left-[3%] text-5xl opacity-50">🎄</span>
</div>

<div class="relative">

    <header class="bg-gradient-to-r from-[#32121d] via-[#501a2c] to-[#72243b]
                   text-white border-b border-[#c6a15b]/60 shadow-xl">

        <div class="max-w-7xl mx-auto px-5 py-5 flex flex-wrap
                    items-center justify-between gap-4">

            <a href="/dashboard" class="flex items-center gap-3">
                <span class="text-3xl text-[#e5c98e]">✦</span>
                <span class="font-serif text-2xl">Christmas Projects</span>
            </a>

            <div class="flex items-center gap-5">
                <span class="text-sm text-[#ead8d2]">
                    Welcome, <strong class="text-white">${currentUser.firstName}</strong>
                </span>

                <a href="/logout"
                   class="rounded-xl border border-[#c6a15b]/70 px-4 py-2
                          text-sm hover:bg-[#c6a15b] hover:text-[#32121d] transition">
                    Logout
                </a>
            </div>
        </div>
    </header>

    <main class="max-w-7xl mx-auto px-5 py-10">

        <!-- Welcome Banner -->
        <section class="relative overflow-hidden rounded-3xl
                        bg-gradient-to-r from-[#32121d] via-[#571d30] to-[#7d263d]
                        text-white p-8 md:p-12 shadow-xl mb-12">

            <div class="absolute right-8 top-4 text-8xl opacity-10">🎄</div>
            <div class="absolute right-36 bottom-0 text-6xl opacity-10">✦</div>

            <div class="relative">
                <p class="text-xs uppercase tracking-[0.3em] text-[#e5c98e]">
                    Your workspace
                </p>

                <h1 class="font-serif text-4xl md:text-5xl mt-3">
                    Good things are happening.
                </h1>

                <p class="text-[#ead8d2] mt-4 max-w-xl leading-7">
                    Manage your projects, collaborate with your team,
                    and keep your goals moving forward.
                </p>

                <a href="/projects/new"
                   class="inline-block mt-7 rounded-xl bg-gradient-to-r
                          from-[#e5c98e] to-[#c6a15b] px-6 py-3
                          font-bold text-[#32121d] shadow-lg
                          hover:brightness-110 hover:-translate-y-1 transition">
                    + Create New Project
                </a>
            </div>
        </section>

        <!-- Joined Projects -->
        <section class="mb-14">

            <div class="flex flex-wrap items-end justify-between gap-3 mb-6">
                <div>
                    <p class="text-xs uppercase tracking-[0.25em] text-[#9b7540] font-bold">
                        Your commitments
                    </p>
                    <h2 class="font-serif text-3xl mt-2">My Projects</h2>
                </div>

                <span class="rounded-full bg-[#ead9b9] text-[#785a28]
                             px-4 py-2 text-xs font-bold">
                    Joined Projects
                </span>
            </div>

            <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">

                <c:forEach var="project" items="${joinedProjects}">

                    <article class="bg-[#fffdf9] rounded-2xl border border-[#e5d5bd]
                                    shadow-lg p-6 hover:-translate-y-1
                                    hover:shadow-xl transition">

                        <div class="flex justify-between items-center">
                            <span class="text-xs uppercase tracking-wider
                                         text-[#9b7540] font-bold">
                                Team Project
                            </span>
                            <span class="text-2xl text-[#c6a15b]">✦</span>
                        </div>

                        <h3 class="font-serif text-2xl mt-5 text-[#32121d]">
                            ${project.title}
                        </h3>

                        <div class="mt-4 space-y-2 text-sm text-[#806f6d]">
                            <p>
                                <span class="text-[#9b7540]">Due date:</span>
                                ${project.dueDate}
                            </p>
                            <p>
                                <span class="text-[#9b7540]">Team Lead:</span>
                                ${project.teamLead.firstName}
                            </p>
                        </div>

                        <div class="border-t border-[#eadfce] my-5"></div>

                        <div class="flex flex-wrap gap-2">

                            <a href="/projects/${project.id}"
                               class="rounded-lg border border-[#c6a15b] px-4 py-2
                                      text-sm font-semibold text-[#785a28]
                                      hover:bg-[#c6a15b] hover:text-white transition">
                                View
                            </a>

                            <c:if test="${project.teamLead.id == currentUser.id}">
                                <a href="/projects/${project.id}/edit"
                                   class="rounded-lg bg-[#8f263d] px-4 py-2
                                          text-sm font-semibold text-white
                                          hover:bg-[#6f1d32] transition">
                                    Edit
                                </a>
                            </c:if>

                            <c:if test="${project.teamLead.id != currentUser.id}">
                                <form action="/projects/${project.id}/leave" method="POST">
                                    <button type="submit"
                                            class="rounded-lg border border-red-200
                                                   px-4 py-2 text-sm font-semibold
                                                   text-red-700 hover:bg-red-50 transition">
                                        Leave
                                    </button>
                                </form>
                            </c:if>

                        </div>
                    </article>

                </c:forEach>

                <c:if test="${empty joinedProjects}">
                    <div class="col-span-full bg-[#fffdf9] rounded-2xl
                                border border-[#e5d5bd] p-10 text-center shadow">
                        <div class="text-5xl mb-4">🎄</div>
                        <h3 class="font-serif text-2xl">Your journey starts here</h3>
                        <p class="text-[#806f6d] mt-2">
                            Create a project or join an existing one.
                        </p>
                    </div>
                </c:if>

            </div>
        </section>

        <!-- Available Projects -->
        <section>

            <div class="flex flex-wrap items-end justify-between gap-3 mb-6">
                <div>
                    <p class="text-xs uppercase tracking-[0.25em] text-[#9b7540] font-bold">
                        Discover opportunities
                    </p>
                    <h2 class="font-serif text-3xl mt-2">Available Projects</h2>
                </div>

                <span class="rounded-full bg-[#ead9b9] text-[#785a28]
                             px-4 py-2 text-xs font-bold">
                    Join a Team
                </span>
            </div>

            <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">

                <c:forEach var="project" items="${availableProjects}">

                    <article class="bg-[#fffdf9] rounded-2xl border border-[#e5d5bd]
                                    shadow-lg p-6 hover:-translate-y-1
                                    hover:shadow-xl transition">

                        <div class="flex justify-between items-center">
                            <span class="text-xs uppercase tracking-wider
                                         text-[#9b7540] font-bold">
                                Open Project
                            </span>
                            <span class="text-2xl text-[#c6a15b]">✧</span>
                        </div>

                        <h3 class="font-serif text-2xl mt-5 text-[#32121d]">
                            ${project.title}
                        </h3>

                        <div class="mt-4 space-y-2 text-sm text-[#806f6d]">
                            <p>
                                <span class="text-[#9b7540]">Due date:</span>
                                ${project.dueDate}
                            </p>
                            <p>
                                <span class="text-[#9b7540]">Team Lead:</span>
                                ${project.teamLead.firstName}
                            </p>
                        </div>

                        <div class="border-t border-[#eadfce] my-5"></div>

                        <form action="/projects/${project.id}/join" method="POST">
                            <button type="submit"
                                    class="w-full rounded-xl bg-gradient-to-r
                                           from-[#8f263d] to-[#641b31] py-3
                                           text-white font-bold shadow-md
                                           hover:brightness-110 transition">
                                Join Project ✦
                            </button>
                        </form>

                    </article>

                </c:forEach>

                <c:if test="${empty availableProjects}">
                    <div class="col-span-full bg-[#fffdf9] rounded-2xl
                                border border-[#e5d5bd] p-10 text-center shadow">
                        <div class="text-5xl mb-4">❄</div>
                        <h3 class="font-serif text-2xl">No available projects</h3>
                        <p class="text-[#806f6d] mt-2">
                            There are currently no projects to join.
                        </p>
                    </div>
                </c:if>

            </div>
        </section>

        <footer class="text-center text-sm text-[#9b8983] mt-16">
            <p>✦ Made with a little Christmas magic ✦</p>
        </footer>

    </main>
</div>

</body>
</html>