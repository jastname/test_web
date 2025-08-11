<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c"         uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form"      uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>
<%@ taglib prefix="spring"    uri="http://www.springframework.org/tags"%>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js" integrity="sha512-894YE6QWD5I59HgZOGReFYm4dnWc1Qt5NtvYSaNcOP+u1T9qYdvdihz0PPSiiqn/+/3e7Jo4EaG7TubfWGUrMQ==" crossorigin="anonymous" referrerpolicy="no-referrer"></script> 


<input type="text" id ="id" class="login" placeholder="아이디"/><br>
<input type="text" id ="pwd" class="login" placeholder="비밀번호"/>
<br>
<input type="button" id="chkLogin" value="로그인"/>



<script>
$(document).ready(function() {
    $('#chkLogin').click(function() {
        var userId = $('#id').val().trim();
        var userPwd = $('#pwd').val().trim();

        // 입력값 널체크
        if (userId === "") {
            alert("아이디를 입력해주세요.");
            $('#id').focus();
            return; // 여기서 중단
        }
        if (userPwd === "") {
            alert("비밀번호를 입력해주세요.");
            $('#pwd').focus();
            return; // 여기서 중단
        }

        console.log("ID:", userId);
        console.log("PWD:", userPwd);
        
        $.ajax({
            url: '<c:url value="/login.do"/>',
            type: 'POST',
            contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
            data: { id: userId, pwd: userPwd },
            dataType: 'json',
            success: function(result) {
            	console.log(result)
                if (result.success) {
                    alert("로그인 성공!");
                    location.href = '/info.do?userId=' + userId;
                    
                } else {
                    alert("로그인 실패");
                }
            }
        });

    });
});
</script>
