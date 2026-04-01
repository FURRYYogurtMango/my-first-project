<%@ page language="java" pageEncoding="UTF-8"%>
<%
    String xh = request.getParameter("xh");
    // 对中文参数进行转码（如需要）
    // byte[] bytes = xh.getBytes("ISO-8859-1");
    // xh = new String(bytes, "UTF-8");
%>
<html>
<head><title>学生详细信息</title></head>
<body>
学号为 <font size="4" color="red"><%= xh %></font> 同学的详细信息如下：<br>
<img src="../img/<%= xh %>.jpg" width="200" height="250">
<p><a href="table.jsp">返回表格页</a></p>
</body>
</html>