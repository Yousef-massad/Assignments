
<!DOCTYPE html>
<html>
<head>
    <title>New Product</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen flex items-center justify-center">

<div class="bg-white w-full max-w-lg p-8 rounded-2xl shadow-sm">

    <h1 class="text-3xl font-bold text-gray-800 mb-2">
        Create Product
    </h1>

    <p class="text-gray-500 mb-8">
        Add a new product to your store.
    </p>

    <form action="/products/create" method="POST">

        <div class="mb-5">
            <label class="block text-gray-700 font-medium mb-2">
                Product Name
            </label>

            <input type="text"
                   name="name"
                   required
                   class="w-full border border-gray-300 rounded-lg p-3 focus:ring-2 focus:ring-indigo-500 outline-none">
        </div>

        <div class="mb-5">
            <label class="block text-gray-700 font-medium mb-2">
                Price
            </label>

            <input type="number"
                   name="price"
                   step="0.01"
                   min="0"
                   required
                   class="w-full border border-gray-300 rounded-lg p-3 focus:ring-2 focus:ring-indigo-500 outline-none">
        </div>

        <div class="mb-6">
            <label class="block text-gray-700 font-medium mb-2">
                Description
            </label>

            <textarea name="description"
                      rows="4"
                      class="w-full border border-gray-300 rounded-lg p-3 focus:ring-2 focus:ring-indigo-500 outline-none"></textarea>
        </div>

        <button type="submit"
                class="w-full bg-indigo-600 text-white py-3 rounded-lg font-semibold hover:bg-indigo-700">
            Create Product
        </button>

    </form>

    <a href="/"
       class="block text-center text-gray-500 mt-5 hover:text-indigo-600">
        ← Back to Home
    </a>

</div>

</body>
</html>
