<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách Cầu Thủ</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        h2 {
            color: #2c3e50;
        }
        table {
            border-collapse: collapse;
            width: 100%;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        thead {
            background-color: #3498db;
            color: #fff;
        }
        th, td {
            padding: 10px;
            text-align: center;
            border: 1px solid #ddd;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        img {
            border-radius: 8px;
        }
    </style>
</head>
<body>
<h2>Danh sách Cầu Thủ</h2>
<table>
    <thead>
    <tr>
        <th>STT</th>
        <th>Mã Cầu Thủ</th>
        <th>Họ Tên</th>
        <th>Ngày Sinh</th>
        <th>Kinh Nghiệm</th>
        <th>Vị Trí</th>
        <th>Hình Ảnh</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${cauthuList}" var="cauthu" varStatus="status">
        <tr>
            <td>${status.count}</td>
            <td>${cauthu.maCauThu}</td>
            <td>${cauthu.hoTen}</td>
            <td>${cauthu.ngaySinh}</td>
            <td>${cauthu.kinhNghiem}</td>
            <td>${cauthu.vitri}</td>
            <td>
                <img src="${pageContext.request.contextPath}${cauthu.hinhAnh}"
                     alt="Ảnh cầu thủ" width="120" height="160"/>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</body>
</html>
