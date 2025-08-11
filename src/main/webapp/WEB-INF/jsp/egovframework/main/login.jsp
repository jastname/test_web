<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
<head>
  <meta charset="utf-8"/>
  <title>Login</title>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
  <style>
    body { font-family: system-ui, sans-serif; padding: 40px; }
    .wrap { max-width: 420px; margin: 0 auto; }
    input, button, select { padding: 10px; width: 100%; margin: 8px 0; }
    .msg { margin-top: 12px; }
  </style>
</head>
<body>
<div class="wrap">
  <h2>로그인 (쉬움 단계)</h2>

  <label>아이디</label>
  <input type="text" id="id" value=""/>

  <label>비밀번호</label>
  <input type="text" id="pwd" value=""/>

  <label>flagKey (중간 단계 info.do에서 사용할 값)</label>
  <input type="hidden" id="flagKey" value="0" min="0"/>

  <button id="btnLogin">로그인</button>
  <div class="msg" id="msg"></div>
</div>

<script>
  const loginUrl = '<c:url value="/login.do"/>';
  const infoUrl  = '<c:url value="/info.do"/>';
  $(function(){
    $("#btnLogin").on("click", function(){
      const id = $("#id").val();
      const pwd = $("#pwd").val();
      const flagKey = $("#flagKey").val() || "1";

      $.ajax({
        url: loginUrl,
        type: "POST",
        dataType: "json",
        data: { id: id, pwd: pwd },
        success: function(data){
          console.log("login success payload:", data);
          if (data && data.success === true) {
            location.href = infoUrl + "?userId=" + encodeURIComponent(id)
                           + "&flagKey=" + encodeURIComponent(flagKey);
          } else {
            $("#msg").text("로그인 실패");
          }
        },
        error: function(xhr){
          console.log("AJAX ERROR", xhr.status, xhr.responseText);
          $("#msg").text("요청 실패: " + xhr.status);
        }
      });
    });
  });
</script>

</body>
</html>
