package com.meerkatgram.v1.global.response;

import com.meerkatgram.v1.global.error.constant.CustomErrorCode;

public record GlobalResponseDTO<T>(
    String code,
    String message,
    T payload
) {
    private  static final String SUCCESS_CODE = "00";
    private  static final String SUCCESS_MESSAGE = "SUCCESS";

    // 정적 팩토리 매소드 : 객체를 생성할 때 new 키워드를 직접 사용하는 대신, 클래스에서 제공하는 static 메서드를 호출해서 객체를 생성하는 방식
    public static <T> GlobalResponseDTO<T> success(T payload){
        return new GlobalResponseDTO<>(SUCCESS_CODE,SUCCESS_MESSAGE,payload);
    }

    public static GlobalResponseDTO<Void> success(){
        return success(null);
    }

    public static GlobalResponseDTO<Void> error(CustomErrorCode customErrorCode){
        return new GlobalResponseDTO<>(customErrorCode.getCode(), customErrorCode.name(), null);
    }
}
