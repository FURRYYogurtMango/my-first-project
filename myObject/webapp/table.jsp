<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@ page import="bean.Student"%>
<html>
<head><title>表格数据来自数组和List</title></head>
<body>
<h3>从数组中获取数据</h3>
<%
    Student[] stuArray = new Student[3];
    stuArray[0] = new Student("001", "张三", "13812345678");
    stuArray[1] = new Student("002", "李四", "13987654321");
    stuArray[2] = new Student("003", "王五", "13511223344");
%>
<table border="1" bgcolor="#aaff88">
    <tr><th>学号</th><th>姓名</th><th>电话</th><th>详细信息</th></tr>
    <%
        for(int i=0; i<stuArray.length; i++) {
    %>
    <tr>
        <td><%= stuArray[i].getXh() %></td>
        <td><%= stuArray[i].getName() %></td>
        <td><%= stuArray[i].getTeleno() %></td>
        <td><a href="detail.jsp?xh=<%= stuArray[i].getXh() %>">查看详情</a></td>
    </tr>
    <%
        }
    %>
</table>

<h3>从List中获取数据</h3>
<%
    List<Student> lstu = new ArrayList<Student>();
    lstu.add(new Student("004", "赵六", "13811112222"));
    lstu.add(new Student("005", "钱七", "13933334444"));
    lstu.add(new Student("006", "孙八", "13555556666"));
%>
<table border="1" bgcolor="#88ffaa">
    <tr><th>学号</th><th>姓名</th><th>电话</th><th>详细信息</th></tr>
    <%
        for(int i=0; i<lstu.size(); i++) {
    %>
    <tr>
        <td><%= lstu.get(i).getXh() %></td>
        <td><%= lstu.get(i).getName() %></td>
        <td><%= lstu.get(i).getTeleno() %></td>
        <td><a href="detail.jsp?xh=<%= lstu.get(i).getXh() %>">查看详情</a></td>
    </tr>
    <%
        }
    %>
</table>
</body>
</html>