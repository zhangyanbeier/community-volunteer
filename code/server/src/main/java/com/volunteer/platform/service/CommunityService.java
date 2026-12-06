package com.volunteer.platform.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.volunteer.platform.dto.CommunityDTO;
import com.volunteer.platform.entity.Community;

public interface CommunityService {

    Page<Community> page(long page, long pageSize, String keyword);

    Community getById(Long id);

    Long create(CommunityDTO dto);

    void update(Long id, CommunityDTO dto);

    void delete(Long id);
}
