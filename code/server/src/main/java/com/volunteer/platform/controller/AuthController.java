package com.volunteer.platform.controller;

import com.volunteer.platform.common.Result;
import com.volunteer.platform.dto.LoginDTO;
import com.volunteer.platform.service.AuthService;
import com.volunteer.platform.vo.LoginVO;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.LinkedHashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @PostMapping("/login")
    public Result<LoginVO> login(@RequestBody LoginDTO dto) {
        return Result.success(authService.login(dto));
    }

    /**
     * 获取当前登录人信息，用于校验 token 是否有效
     */
    @GetMapping("/me")
    public Result<Map<String, Object>> me(HttpServletRequest request) {
        Map<String, Object> data = new LinkedHashMap<>();
        data.put("userId", request.getAttribute("userId"));
        data.put("username", request.getAttribute("username"));
        data.put("role", request.getAttribute("role"));
        return Result.success(data);
    }
}
