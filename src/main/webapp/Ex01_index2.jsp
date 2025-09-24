<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.Date" %>

<%
    // 스크립트릿 영역 (요청 시 실행되는 자바 코드)
    Date date = new Date();
    String name = "hello world";
%>

<%! 
    // 선언부 (공통 함수, 전역 메서드)
    public int add(int i, int j) {
        return i + j;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>JSP 예제</title>
</head>
<body>
    <h3>JSP 실행하기</h3>

    날짜 : <%= date %> <hr>
    이름 : <%= name %> <hr>
    함수 : <%= add(100, 200) %> <hr>

    <%
        // 스크립트릿 안에서 함수 호출
        int result = add(1, 2);
    %>
    결과 : <%= result %>
</body>
</html>
