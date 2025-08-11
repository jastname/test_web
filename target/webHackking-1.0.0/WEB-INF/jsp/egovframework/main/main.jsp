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
        var userId = $('#id').val();
        var userPwd = $('#pwd').val();

        console.log("ID:", userId);
        console.log("PWD:", userPwd);
        
        $.ajax({
            url: '/login.do',      
            type: 'POST',         
            data: {
                id: userId,
                pwd: userPwd
            },
            dataType: 'json',         
            success: function(result) {
                console.log('로그인 되었습니다:', result);
               
            },
            error: function(xhr, status, error) {
                console.error('오류 발생:', error);
                alert("에러: " + xhr.status);
            }
        });
    });
});
</script>