package com.volunteer.platform.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.volunteer.platform.annotation.RequireRole;
import com.volunteer.platform.common.Result;
import com.volunteer.platform.dto.CommunityDTO;
import com.volunteer.platform.entity.Community;
import com.volunteer.platform.service.CommunityService;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/communities")
public class CommunityController {

    private final CommunityService communityService;

    public CommunityController(CommunityService communityService) {
        this.communityService = communityService;
    }

    @GetMapping
    public Result<Page<Community>> page(@RequestParam(defaultValue = "1") long page,
                                        @RequestParam(defaultValue = "10") long pageSize,
                                        @RequestParam(required = false) String keyword) {
        return Result.success(communityService.page(page, pageSize, keyword));
    }

    @GetMapping("/{id}")
    public Result<Community> detail(@PathVariable Long id) {
        return Result.success(communityService.getById(id));
    }

    @PostMapping
    @RequireRole("ADMIN")
    public Result<Long> create(@RequestBody CommunityDTO dto) {
        return Result.success(communityService.create(dto));
    }

    @PutMapping("/{id}")
    @RequireRole("ADMIN")
    public Result<Void> update(@PathVariable Long id, @RequestBody CommunityDTO dto) {
        communityService.update(id, dto);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    @RequireRole("ADMIN")
    public Result<Void> delete(@PathVariable Long id) {
        communityService.delete(id);
        return Result.success();
    }
}
