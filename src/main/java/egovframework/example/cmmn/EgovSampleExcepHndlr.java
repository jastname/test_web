package egovframework.example.cmmn;

import org.egovframe.rte.fdl.cmmn.exception.handler.ExceptionHandler;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class EgovSampleExcepHndlr implements ExceptionHandler {

    private static final Logger LOGGER = LoggerFactory.getLogger(EgovSampleExcepHndlr.class);

    @Override
    public void occur(Exception exception, String packageName) {
        LOGGER.error("예외 발생! 패키지: {}, 메시지: {}", packageName, exception.getMessage());
    }
}
