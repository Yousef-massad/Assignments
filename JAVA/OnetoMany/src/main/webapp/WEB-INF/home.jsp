
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Products & Categories</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">

<div class="max-w-6xl mx-auto px-6 py-12">

    <div class="flex justify-between items-center mb-10">
        <div>
            <h1 class="text-3xl font-bold text-gray-800">
                Products & Categories
            </h1>
            <p class="text-gray-500 mt-2">
                Manage your products and categories
            </p>
        </div>

        <div class="flex gap-3">
            <a href="/products/new"
               class="bg-indigo-600 text-white px-5 py-3 rounded-lg hover:bg-indigo-700">
                + New Product
            </a>

            <a href="/categories/new"
               class="bg-gray-800 text-white px-5 py-3 rounded-lg hover:bg-gray-900">
                + New Category
            </a>
        </div>
    </div>

    <!-- Products -->
    <section class="mb-12">
        <h2 class="text-2xl font-semibold mb-5 text-gray-800">
            Products
        </h2>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-5">

            <c:forEach var="product" items="${products}">
                <div class="bg-white p-6 rounded-xl shadow-sm border border-gray-200">

                    <h3 class="text-xl font-bold text-gray-800">
                        <c:out value="${product.name}"/>
                    </h3>

                    <p class="text-indigo-600 font-semibold mt-2">
                        $<c:out value="${product.price}"/>
                    </p>

                    <p class="text-gray-500 mt-3">
                        <c:out value="${product.description}"/>
                    </p>

                    <a href="/products/${product.id}"
                       class="inline-block mt-5 text-indigo-600 font-semibold hover:underline">
                        View Product →
                    </a>

                </div>
            </c:forEach>

            <c:if test="${empty products}">
                <p class="text-gray-500">No products found.</p>
            </c:if>

        </div>
    </section>

    <!-- Categories -->
    <section>
        <h2 class="text-2xl font-semibold mb-5 text-gray-800">
            Categories
        </h2>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-5">

            <c:forEach var="category" items="${categories}">
                <div class="bg-white p-6 rounded-xl shadow-sm border border-gray-200">

                    <h3 class="text-xl font-bold text-gray-800">
                        <c:out value="${category.name}"/>
                    </h3>

                    <a href="/categories/${category.id}"
                       class="inline-block mt-5 text-indigo-600 font-semibold hover:underline">
                        View Category →
                    </a>

                </div>
            </c:forEach>

            <c:if test="${empty categories}">
                <p class="text-gray-500">No categories found.</p>
            </c:if>

        </div>
    </section>

</div>

</body>
</html>
