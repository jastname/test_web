/*
 * Copyright 2008-2009 the original author or authors.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package egovframework.fuck.service.impl;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.egovframe.rte.fdl.idgnr.EgovIdGnrService;
import org.egovframe.rte.psl.dataaccess.util.EgovMap;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.dao.DataAccessException;
import org.springframework.stereotype.Service;

import egovframework.fuck.service.mainService;
import lombok.RequiredArgsConstructor;

/**
 * @Class Name : EgovSampleServiceImpl.java
 * @Description : Sample Business Implement Class
 * @Modification Information
 * @
 * @  수정일      수정자              수정내용
 * @ ---------   ---------   -------------------------------
 * @ 2009.03.16           최초생성
 *
 * @author 개발프레임웍크 실행환경 개발팀
 * @since 2009. 03.16
 * @version 1.0
 * @see
 *
 *  Copyright (C) by MOPAS All right reserved.
 */

@Service("mainService")
public class mainServiceImpl extends EgovAbstractServiceImpl implements mainService {
	
	@Resource(name = "mainMapper") // 또는 @Autowired
	private mainMapper mainMapper;
	
	@Override
	public List<Map<String, Object>> selectUser(EgovMap paramMap) throws DataAccessException {
		
		System.out.println("유저 조회");
		return mainMapper.selectUser(paramMap);

	}
	
	@Override
	public Boolean selectUserChk(Map<String, Object> paramMap) throws DataAccessException {
		
		Boolean result= false;
		
		System.out.println("유저 로그인 체크");
		
		System.out.println(paramMap);
		
		Map<String, Object> userInfo = mainMapper.selectUserChk(paramMap);
		
		System.out.println(result);
		if (!userInfo.isEmpty()) {
			result = true;
		}
		
		System.out.println(result);
		
		return result;

	}
	
	@Override
	public Map<String, Object> selectUserInfo(Map<String, Object> paramMap) throws DataAccessException {
		
		System.out.println("유저 조회");
		return mainMapper.selectUserInfo(paramMap);

	}
	
}
