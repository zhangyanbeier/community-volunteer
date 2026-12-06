package com.volunteer.platform.service;

import com.volunteer.platform.dto.LoginDTO;
import com.volunteer.platform.vo.LoginVO;

public interface AuthService {

    /**
     * 账号密码登录，成功后签发 JWT
     */
    LoginVO login(LoginDTO dto);
}
