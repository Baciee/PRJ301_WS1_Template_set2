</html><%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Add New Laptop</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f4f6f8;
                margin: 0;
                padding: 40px;
                display: flex;
                justify-content: center;
            }
            .container {
                background-color: #ffffff;
                padding: 40px;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.05);
                width: 100%;
                max-width: 500px;
            }
            h2 {
                margin-top: 0;
                margin-bottom: 25px;
                color: #333;
                font-weight: 500;
                font-size: 24px;
            }
            .form-group {
                margin-bottom: 18px;
            }
            label {
                display: block;
                margin-bottom: 8px;
                color: #444;
                font-size: 14px;
            }
            input[type="text"], input[type="number"] {
                width: 100%;
                padding: 10px 12px;
                border: 1px solid #ced4da;
                border-radius: 6px;
                box-sizing: border-box;
                font-size: 14px;
                outline: none;
            }
            input[type="text"]:focus, input[type="number"]:focus {
                border-color: #86b7fe;
                box-shadow: 0 0 0 0.25rem rgba(13,110,253,.25);
            }
            .btn-group {
                margin-top: 25px;
            }
            .btn {
                padding: 10px 20px;
                border: none;
                border-radius: 6px;
                font-size: 14px;
                cursor: pointer;
                text-decoration: none;
                display: inline-block;
            }
            .btn-primary {
                background-color: #0d6efd;
                color: white;
            }
            .btn-primary:hover {
                background-color: #0b5ed7;
            }
            .btn-secondary {
                background-color: #6c757d;
                color: white;
                margin-left: 8px;
            }
            .btn-secondary:hover {
                background-color: #5c636a;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Add New Laptop</h2>
            <form action="laptops?action=create" method="POST">
                <div class="form-group">
                    <label>Brand</label>
                    <input type="text" name="brand" required placeholder="e.g. Dell">
                </div>
                <div class="form-group">
                    <label>Model</label>
                    <input type="text" name="model" required placeholder="e.g. XPS 16">
                </div>
                <div class="form-group">
                    <label>Release Year</label>
                    <input type="number" id="releaseYear" name="releaseYear" required placeholder="e.g. 2026">
                </div>
                <div class="form-group">
                    <label>Price ($)</label>
                    <input type="number" step="0.01" min="0.01" name="price" required placeholder="e.g. 1599.00">
                </div>
                <div class="form-group">
                    <label>Quantity</label>
                    <input type="number" min="0" name="quantity" required placeholder="e.g. 10"> 
                </div>

                <div class="btn-group">
                    <button type="submit" class="btn btn-primary">Add Laptop</button>
                    <a href="laptops?action=list" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>

        <script>
            const currentYear = new Date().getFullYear();
            document.getElementById('releaseYear').value = currentYear;
            // Bật comment 2 dòng dưới nếu bạn muốn ép buộc năm nhập vào phải bằng năm hiện tại trên HTML5
            // document.getElementById('releaseYear').min = currentYear;
            // document.getElementById('releaseYear').max = currentYear;
        </script>
    </body>
</html>