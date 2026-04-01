<%@ page contentType="text/html;charset=UTF-8"%>
<html>
<head><title>one.jsp</title></head>
<body bgcolor="yellow">
<jsp:include page="head.txt"/>
<form action="" method="get">
    请输入1~100之间的整数：<br>
    1~50转two.jsp，51~100转three.jsp。<br>
    (输入非数字则转error.jsp)：<p>
    <input type="text" name="number"><p>
    <input type="submit" value="送出">
</form>
<%
    String num = request.getParameter("number");
    if (num != null) {
        try {
            int n = Integer.parseInt(num);
            if (n >= 1 && n <= 50) {
%>
<jsp:forward page="two.jsp">
    <jsp:param name="number" value="<%= n %>"/>
</jsp:forward>
<%
} else if (n >= 51 && n <= 100) {
%>
<jsp:forward page="three.jsp">
    <jsp:param name="number" value="<%= n %>"/>
</jsp:forward>
<%
    }
} catch (Exception e) {
%>
<jsp:forward page="error.jsp">
    <jsp:param name="mess" value="<%= e.toString() %>"/>
</jsp:forward>
<%
        }
    }
%>
</body>
</html>