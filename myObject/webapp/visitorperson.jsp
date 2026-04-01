<%@ page contentType="text/html;charset=UTF-8"%>
<html>
<body bgcolor="yellow">
<%!
    int count = 0;
    StringBuffer person = new StringBuffer();

    public void judge() {
        if (count == 0) {
            person = new StringBuffer();
        }
    }

    public void addPerson(String p) {
        if (count == 0) {
            person.append(p);
        } else {
            person.append("," + p);
        }
        count++;
    }
%>
<%
    String name = request.getParameter("name");
    if (name == null || name.length() == 0 || name.length() >= 10) {
%>
<jsp:forward page="inputName.jsp"/>
<%
} else {
    judge();
    addPerson(name);
%>
<p>到目前为止访问过该页面的所有用户是：<%= person.toString() %></p>
<p>共计<%= count %>人访问过该页面。</p>
<%
    }
%>
</body>
</html>