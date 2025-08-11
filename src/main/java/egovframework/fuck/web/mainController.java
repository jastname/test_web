package egovframework.fuck.web;

import java.util.Map;
import javax.annotation.Resource;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.*;

import egovframework.fuck.service.mainService;

@Controller
public class mainController {
	
    @Resource(name = "mainService")
    private mainService mainService;
    
    private String unescapeBasic(String s) {
        if (s == null) return "";
        return s.replace("&apos;", "'")
                .replace("&quot;", "\"")
                .replace("&lt;", "<")
                .replace("&gt;", ">")
                .replace("&amp;", "&")
                .replace("&20;", " ");
    }
    
    /** 메인(선택) */
    @RequestMapping("index.do")
    public String main(ModelMap model) {
        return "main/login";
    }

    /** 로그인 페이지 */
    @RequestMapping(value = "login.do", method = RequestMethod.GET)
    public String loginPage() {
        return "main/login";
    }

    @ResponseBody
    @RequestMapping(value = "login.do", method = RequestMethod.POST)
    public ResponseEntity<String> loginJson(@RequestParam Map<String, Object> paramMap) {
        String id  = paramMap.get("id")  != null ? paramMap.get("id").toString()  : "";
        String pwd = paramMap.get("pwd") != null ? paramMap.get("pwd").toString() : "";

        id  = unescapeBasic(id);
        pwd = unescapeBasic(pwd);

        paramMap.put("id", id);
        paramMap.put("pwd", pwd);
        boolean ok = mainService.selectUserChk(paramMap);

        String body = "{\"success\":" + ok + "}";
        return ResponseEntity
                .ok()
                .contentType(MediaType.APPLICATION_JSON) // ← 이게 포인트
                .body(body);
    }


    /** 정보 확인 페이지 — 중간 단계(flags.id=flagKey) */
    @RequestMapping(value = "info.do", method = RequestMethod.GET)
    public String infoPage(ModelMap model, @RequestParam Map<String, Object> paramMap) {
    	System.out.println(paramMap);
        String flagKey = paramMap.get("flagKey") != null ? paramMap.get("flagKey").toString() : "1";
        String userId  = paramMap.get("userId")  != null ? paramMap.get("userId").toString()  : "admin";

        paramMap.put("flagKey", unescapeBasic(flagKey));
        System.out.println(paramMap);
        System.out.println(paramMap.get("flagKey"));
        Map<String, Object> userInfo = mainService.selectUserInfo(paramMap); // flags에서 조회

        model.addAttribute("flagKey", flagKey);
        model.addAttribute("userId", userId);
        model.addAttribute("userInfo", userInfo); // {id, flag_name, flag_value}

        return "main/info";
    }
}
