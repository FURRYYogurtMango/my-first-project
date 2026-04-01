<%@ page contentType="text/html;charset=UTF-8"%>
<html>
<head><title>three.jsp</title></head>
<body bgcolor="yellow">
<jsp:include page="head.txt"/>
<p><font size="3" color="red">这是three.jsp页面</font></p>
<font size="3">
    <%
        String s = request.getParameter("number");
        out.println("<br>传递过来的值是：" + s);
    %>
</font><br>
<img src="../img/ayst.jpg" width="<%= s %>" height="<%= s %>">
<p><a href="one.jsp">返回one页面</a>
</body>
</html>