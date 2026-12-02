
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Product Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">

<div class="max-w-5xl mx-auto px-6 py-12">

    <a href="/" class="text-indigo-600 hover:underline">
        ← Back to Home
    </a>

    <!-- Product Information -->
    <div class="bg-white rounded-xl shadow-sm p-8 mt-6">

        <h1 class="text-3xl font-bold text-gray-800">
            <c:out value="${product.name}"/>
        </h1>

        <p class="text-2xl text-indigo-600 font-semibold mt-3">
            $<c:out value="${product.price}"/>
        </p>

        <p class="text-gray-600 mt-5">
            <c:out value="${product.description}"/>
        </p>

    </div>

    <!-- Assigned Categories -->
    <div class="mt-10">

        <h2 class="text-2xl font-bold text-gray-800 mb-5">
            Product Categories
        </h2>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">

            <c:forEach var="category" items="${categories}">
                <div class="bg-white p-5 rounded-xl shadow-sm">
                    <h3 class="font-semibold text-gray-800">
                        <c:out value="${category.name}"/>
                    </h3>

                    <a href="/categories/${category.id}"
                       class="text-indigo-600 text-sm mt-3 inline-block hover:underline">
                        View Category →
                    </a>
                </div>
            </c:forEach>

            <c:if test="${empty categories}">
                <p class="text-gray-500">This product has no categories yet.</p>
            </c:if>

        </div>

    </div>

    <!-- Add Category -->
    <div class="bg-white rounded-xl shadow-sm p-8 mt-10">

        <h2 class="text-2xl font-bold text-gray-800 mb-5">
            Add a Category
        </h2>

        <form action="/products/${product.id}/addCategory" method="POST">

            <label class="block text-gray-700 font-medium mb-2">
                Select Category
            </label>

            <select name="categoryId"
                    required
                    class="w-full border border-gray-300 rounded-lg p-3 mb-5">

                <option value="" disabled selected>
                    Choose a category
                </option>

                <c:forEach var="category" items="${notCategories}">
                    <option value="${category.id}">
                        <c:out value="${category.name}"/>
                    </option>
                </c:forEach>

            </select>

            <c:choose>
                <c:when test="${not empty notCategories}">
                    <button type="submit"
                            class="bg-indigo-600 text-white px-6 py-3 rounded-lg hover:bg-indigo-700">
                        Add Category
                    </button>
                </c:when>

                <c:otherwise>
                    <p class="text-gray-500">
                        All available categories are already assigned.
                    </p>
                </c:otherwise>
            </c:choose>

        </form>

    </div>

</div>

</body>
</html>
