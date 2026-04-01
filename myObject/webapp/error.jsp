<%@ page contentType="text/html;charset=UTF-8"%>
<html>
<head><title>error.jsp</title></head>
<body bgcolor="yellow">
<jsp:include page="head.txt"/>
<p><font size="4" color="red">这是error.jsp页面</font></p>
<font size="2">
    <%
        String s = request.getParameter("mess");
        out.println("<br>输入的不是数值哦！<br>数据格式异常信息：" + s);
    %>
</font><br>
<img src="../img/error.jpg" width="120" height="120">
<p><a href="one.jsp">返回one页面</a>
</body>
</html>