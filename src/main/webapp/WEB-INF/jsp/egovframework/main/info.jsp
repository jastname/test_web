<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
<head>
    <meta charset="utf-8"/>
    <title>Info</title>
    <style>
        body { font-family: system-ui, sans-serif; padding: 40px; }
        .wrap { max-width: 720px; margin: 0 auto; }
        .kv { margin: 6px 0; }
        table { border-collapse: collapse; width: 100%; margin-top: 16px; }
        th, td { border: 1px solid #ddd; padding: 8px; }
        th { background: #f7f7f7; text-align: left; }
    </style>
</head>
<body>
    <div class="wrap">
        <h2>정보 확인</h2>

        <div class="kv">
            <b>userId:</b> <c:out value="${userId}"/>
        </div>

        <c:choose>
            <c:when test="${not empty userInfo}">
                <table>
                    <tr>
                        <th>id</th>
                        <td><c:out value="${userInfo.id}"/></td>
                    </tr>
                    <tr>
                        <th>flag_value</th>
                        <td><c:out value="${userInfo.flag_value}"/></td>
                    </tr>
                </table>

                <c:if test='${userInfo.id eq 0}'>
                    <p style="margin-top:12px">※ 쉬움 플래그 값입니다.</p>
                </c:if>
                <c:if test='${userInfo.id eq 1}'>
                    <p style="margin-top:12px">※ 중간 플래그 값입니다.</p>
                </c:if>
            </c:when>

            <c:otherwise>
                <p>조회 결과가 없습니다.</p>
            </c:otherwise>
        </c:choose>

        <p style="margin-top:20px;">
            <a href="login.do">← 로그인 화면으로</a>
        </p>
    </div>
</body>
</html>
