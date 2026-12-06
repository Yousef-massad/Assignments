<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | Christmas Projects</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-[#f8f1e9] text-[#32121d]">

<div class="fixed inset-0 pointer-events-none overflow-hidden">
    <span class="absolute top-10 left-[10%] text-white text-2xl animate-bounce">❄</span>
    <span class="absolute top-32 left-[30%] text-white text-lg animate-pulse">✦</span>
    <span class="absolute top-20 right-[15%] text-white text-3xl animate-bounce">❄</span>
    <span class="absolute top-64 right-[35%] text-white text-xl animate-pulse">✧</span>
    <span class="absolute bottom-20 left-[8%] text-4xl opacity-70">🎄</span>
    <span class="absolute bottom-16 right-[8%] text-4xl opacity-70">🎄</span>
</div>

<main class="relative min-h-screen flex items-center justify-center px-4 py-10">

    <div class="w-full max-w-5xl grid md:grid-cols-2 overflow-hidden rounded-3xl shadow-2xl">

        <!-- Left Christmas Panel -->
        <section class="bg-gradient-to-br from-[#32121d] via-[#571d30] to-[#7d263d]
                        text-[#fff8ed] p-10 md:p-12 flex flex-col justify-between">

            <div>
                <div class="flex items-center gap-3">
                    <span class="text-3xl text-[#e5c98e]">✦</span>
                    <span class="text-2xl font-serif tracking-wide">Christmas Projects</span>
                </div>

                <div class="h-px bg-gradient-to-r from-transparent via-[#c6a15b] to-transparent my-12"></div>

                <p class="text-xs uppercase tracking-[0.3em] text-[#e5c98e]">
                    A season of possibilities
                </p>

                <h1 class="font-serif text-5xl leading-tight mt-5">
                    Make this season
                    <span class="block text-[#e5c98e] italic">productive.</span>
                </h1>

                <p class="text-[#ead8d2] leading-8 mt-6 max-w-sm">
                    Bring your ideas to life, work with your team,
                    and make every project count.
                </p>
            </div>

            <div class="mt-16 text-center">
                <div class="text-6xl">🎄</div>
                <p class="text-sm tracking-widest text-[#e5c98e] mt-3">
                    BUILD • COLLABORATE • ACHIEVE
                </p>
            </div>
        </section>

        <!-- Registration Form -->
        <section class="bg-[#fffdf9] p-8 md:p-12">

            <p class="text-xs uppercase tracking-[0.25em] text-[#9b7540] font-bold">
                Create your account
            </p>

            <h2 class="font-serif text-4xl mt-3 text-[#32121d]">
                Join the team
            </h2>

            <p class="text-[#8a7773] mt-2 mb-8">
                Start organizing your projects today.
            </p>

            <form action="/register" method="POST" class="space-y-5">

                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <div>
                        <label for="firstName" class="block text-sm font-semibold mb-2">
                            First Name
                        </label>
                        <input id="firstName" name="firstName" type="text"
                               placeholder="First name" required
                               class="w-full rounded-xl border border-[#e6d9cc] bg-[#fffefa]
                                      px-4 py-3 outline-none focus:border-[#c6a15b]
                                      focus:ring-4 focus:ring-[#c6a15b]/20">
                    </div>

                    <div>
                        <label for="lastName" class="block text-sm font-semibold mb-2">
                            Last Name
                        </label>
                        <input id="lastName" name="lastName" type="text"
                               placeholder="Last name" required
                               class="w-full rounded-xl border border-[#e6d9cc] bg-[#fffefa]
                                      px-4 py-3 outline-none focus:border-[#c6a15b]
                                      focus:ring-4 focus:ring-[#c6a15b]/20">
                    </div>
                </div>

                <div>
                    <label for="email" class="block text-sm font-semibold mb-2">
                        Email Address
                    </label>
                    <input id="email" name="email" type="email"
                           placeholder="you@example.com" required
                           class="w-full rounded-xl border border-[#e6d9cc] bg-[#fffefa]
                                  px-4 py-3 outline-none focus:border-[#c6a15b]
                                  focus:ring-4 focus:ring-[#c6a15b]/20">
                </div>

                <div>
                    <label for="password" class="block text-sm font-semibold mb-2">
                        Password
                    </label>
                    <input id="password" name="password" type="password"
                           placeholder="Create a password" required
                           class="w-full rounded-xl border border-[#e6d9cc] bg-[#fffefa]
                                  px-4 py-3 outline-none focus:border-[#c6a15b]
                                  focus:ring-4 focus:ring-[#c6a15b]/20">
                </div>

                <div>
                    <label for="confirmPassword" class="block text-sm font-semibold mb-2">
                        Confirm Password
                    </label>
                    <input id="confirmPassword" name="confirmPassword" type="password"
                           placeholder="Confirm your password" required
                           class="w-full rounded-xl border border-[#e6d9cc] bg-[#fffefa]
                                  px-4 py-3 outline-none focus:border-[#c6a15b]
                                  focus:ring-4 focus:ring-[#c6a15b]/20">
                </div>

                <button type="submit"
                        class="w-full rounded-xl bg-gradient-to-r from-[#8f263d] to-[#641b31]
                               py-3.5 text-white font-bold shadow-lg shadow-[#8f263d]/20
                               hover:brightness-110 hover:-translate-y-0.5 transition">
                    Create Account <span class="text-[#e5c98e]">✦</span>
                </button>

            </form>

            <p class="text-center text-sm text-[#8a7773] mt-8">
                Already have an account?
                <a href="/login" class="font-bold text-[#8f263d] hover:underline">
                    Sign in
                </a>
            </p>

            <div class="text-center text-[#c6a15b] mt-8 tracking-[0.5em]">
                ✦ ❄ ✦
            </div>

        </section>
    </div>
</main>

</body>
</html>