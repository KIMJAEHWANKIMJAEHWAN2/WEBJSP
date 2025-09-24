<%@page import="kr.or.kosa.Emp"%>
<%@page import="kr.or.kosa.EmpDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
EmpDao dao = new EmpDao();
Emp emp = dao.getEmpByNo(1000); // 조회할 사원번호
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>사원 정보</title>
</head>
<body>
<h3>사원 정보</h3>
<% if(emp != null) { %>
    사원번호: <%= emp.getEmpno() %><br>
    사원이름: <%= emp.getEname() %><br>
    전체: <%= emp.toString() %>
<% } else { %>
    해당 사원은 존재하지 않습니다.
<% } %>
</body>
</html>
