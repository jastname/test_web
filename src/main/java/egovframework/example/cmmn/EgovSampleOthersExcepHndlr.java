package egovframework.example.cmmn;

import org.egovframe.rte.fdl.cmmn.exception.handler.ExceptionHandler;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class EgovSampleOthersExcepHndlr implements ExceptionHandler {

    private static final Logger LOGGER = LoggerFactory.getLogger(EgovSampleOthersExcepHndlr.class);

    @Override
    public void occur(Exception exception, String packageName) {
        LOGGER.warn("기타 예외 처리 - 패키지: {}, 메시지: {}", packageName, exception.getMessage());
    }
}
