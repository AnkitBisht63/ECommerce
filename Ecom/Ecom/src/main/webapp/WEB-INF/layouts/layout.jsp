<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title><tiles:insertAttribute name="title" /></title>
    <style>
        nav { background: #333; color: white; padding: 10px; }
        nav a { color: white; margin-right: 20px; text-decoration: none; }
        .content { padding: 20px; }
    </style>
</head>
<body>
    <nav>
        <a href="/">Home</a>
        <a href="/products">Shop</a>
        <a href="/cart">Cart</a>
        <a href="/admin/products">Admin</a>
    </nav>

    <div class="content">
        <tiles:insertAttribute name="body" />
    </div>
</body>
</html>