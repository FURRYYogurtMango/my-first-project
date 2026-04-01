<%@ page language="java" import="java.util.*" pageEncoding="gbk"%>
<html>
<head>
    <title>Date</title>
</head>
<body>
<%
    // 使用Calendar类来表示时间，现在更常用，所以选择使用了它
    Calendar date = Calendar.getInstance(); // 得到Calendar对象，不能简单地用new来创建
    int year = date.get(Calendar.YEAR);      // 年
    int month = date.get(Calendar.MONTH) + 1; // 月，需+1来调整
    int day = date.get(Calendar.DATE);       // 日
    int weekDay = date.get(Calendar.DAY_OF_WEEK) - 1; // 星期几
    String[] sWeekDay = {"日", "一", "二", "三", "四", "五", "六"}; // 将英文表示为中文
    int hour = date.get(Calendar.HOUR_OF_DAY); // 得到现在是几点
    String weclome = ""; // 初始化欢迎词

    if (
            hour >= 0 && hour < 12) {
        weclome = "上午";
    } else if (hour >= 12 && hour < 18) {
        weclome = "下午";
    } else {
        weclome = "晚上";
    }
%>
<%= weclome %>好！今天是<%= year %>年<%= month %>月<%= day %>日，星期<%= sWeekDay[weekDay] %>
</body>
</html>
