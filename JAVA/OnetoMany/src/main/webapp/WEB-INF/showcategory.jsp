
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Category Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">

<div class="max-w-5xl mx-auto px-6 py-12">

    <a href="/" class="text-indigo-600 hover:underline">
        ← Back to Home
    </a>

    <!-- Category Information -->
    <div class="bg-white rounded-xl shadow-sm p-8 mt-6">

        <p class="text-sm text-indigo-600 font-semibold uppercase">
            Category
        </p>

        <h1 class="text-3xl font-bold text-gray-800 mt-2">
            <c:out value="${category.name}"/>
        </h1>

    </div>

    <!-- Assigned Products -->
    <div class="mt-10">

        <h2 class="text-2xl font-bold text-gray-800 mb-5">
            Products in this Category
        </h2>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">

            <c:forEach var="product" items="${products}">
                <div class="bg-white p-5 rounded-xl shadow-sm">

                    <h3 class="font-semibold text-gray-800">
                        <c:out value="${product.name}"/>
                    </h3>

                    <p class="text-indigo-600 font-semibold mt-2">
                        $<c:out value="${product.price}"/>
                    </p>

                    <a href="/products/${product.id}"
                       class="text-indigo-600 text-sm mt-3 inline-block hover:underline">
                        View Product →
                    </a>

                </div>
            </c:forEach>

            <c:if test="${empty products}">
                <p class="text-gray-500">
                    No products assigned to this category yet.
                </p>
            </c:if>

        </div>

    </div>

    <!-- Add Product -->
    <div class="bg-white rounded-xl shadow-sm p-8 mt-10">

        <h2 class="text-2xl font-bold text-gray-800 mb-5">
            Add a Product
        </h2>

        <form action="/categories/${category.id}/addProduct" method="POST">

            <label class="block text-gray-700 font-medium mb-2">
                Select Product
            </label>

            <select name="productId"
                    required
                    class="w-full border border-gray-300 rounded-lg p-3 mb-5">

                <option value="" disabled selected>
                    Choose a product
                </option>

                <c:forEach var="product" items="${notProducts}">
                    <option value="${product.id}">
                        <c:out value="${product.name}"/>
                    </option>
                </c:forEach>

            </select>

            <c:choose>
                <c:when test="${not empty notProducts}">
                    <button type="submit"
                            class="bg-indigo-600 text-white px-6 py-3 rounded-lg hover:bg-indigo-700">
                        Add Product
                    </button>
                </c:when>

                <c:otherwise>
                    <p class="text-gray-500">
                        All available products are already assigned.
                    </p>
                </c:otherwise>
            </c:choose>

        </form>

    </div>

</div>

</body>
</html>
