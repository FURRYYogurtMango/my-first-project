<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@ page import="bean.Student"%>
<html>
<head><title>表格数据来自Map</title></head>
<body>
<%
    Map<String, Student> mstu = new HashMap<String, Student>();
    mstu.put("A011", new Student("007", "周九", "13844488101"));
    mstu.put("A012", new Student("008", "吴十", "13848888108"));
    mstu.put("A013", new Student("009", "郑十一", "18844488158"));
%>
<h3>从Map中获取数据</h3>
<table border="1" bgcolor="#ffaa88">
    <tr><th>学号</th><th>姓名</th><th>电话</th><th>详细信息</th></tr>
    <%
        Set<String> xhSet = mstu.keySet();
        for(String key : xhSet) {
            Student s = mstu.get(key);
    %>
    <tr>
        <td><%= s.getXh() %></td>
        <td><%= s.getName() %></td>
        <td><%= s.getTeleno() %></td>
        <td><a href="detail.jsp?xh=<%= s.getXh() %>">查看详情</a></td>
    </tr>
    <%
        }
    %>
</table>
</body>
</html>