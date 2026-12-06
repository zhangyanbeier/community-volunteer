package com.volunteer.platform.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.volunteer.platform.common.BusinessException;
import com.volunteer.platform.dto.CommunityDTO;
import com.volunteer.platform.entity.Community;
import com.volunteer.platform.mapper.CommunityMapper;
import com.volunteer.platform.service.CommunityService;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

@Service
public class CommunityServiceImpl implements CommunityService {

    private final CommunityMapper communityMapper;

    public CommunityServiceImpl(CommunityMapper communityMapper) {
        this.communityMapper = communityMapper;
    }

    @Override
    public Page<Community> page(long page, long pageSize, String keyword) {
        long current = Math.max(page, 1);
        long size = Math.min(Math.max(pageSize, 1), 100);

        LambdaQueryWrapper<Community> wrapper = Wrappers.<Community>lambdaQuery();
        if (StringUtils.hasText(keyword)) {
            String value = keyword.trim();
            wrapper.and(w -> w.like(Community::getName, value)
                    .or().like(Community::getAddress, value)
                    .or().like(Community::getContactName, value));
        }
        wrapper.orderByDesc(Community::getCreatedAt);
        return communityMapper.selectPage(new Page<>(current, size), wrapper);
    }

    @Override
    public Community getById(Long id) {
        Community community = communityMapper.selectById(id);
        if (community == null) {
            throw new BusinessException(404, "社区不存在");
        }
        return community;
    }

    @Override
    public Long create(CommunityDTO dto) {
        String name = checkName(dto);
        checkNameUnique(name, null);

        Community community = new Community();
        community.setName(name);
        community.setAddress(trimToNull(dto.getAddress()));
        community.setContactName(trimToNull(dto.getContactName()));
        community.setContactPhone(trimToNull(dto.getContactPhone()));
        community.setDescription(trimToNull(dto.getDescription()));
        community.setStatus(dto.getStatus() == null ? 1 : dto.getStatus());
        communityMapper.insert(community);
        return community.getId();
    }

    @Override
    public void update(Long id, CommunityDTO dto) {
        Community community = getById(id);
        String name = checkName(dto);
        checkNameUnique(name, id);

        community.setName(name);
        community.setAddress(trimToNull(dto.getAddress()));
        community.setContactName(trimToNull(dto.getContactName()));
        community.setContactPhone(trimToNull(dto.getContactPhone()));
        community.setDescription(trimToNull(dto.getDescription()));
        if (dto.getStatus() != null) {
            community.setStatus(dto.getStatus());
        }
        communityMapper.updateById(community);
    }

    @Override
    public void delete(Long id) {
        getById(id);
        communityMapper.deleteById(id);
    }

    private String checkName(CommunityDTO dto) {
        if (dto == null || !StringUtils.hasText(dto.getName())) {
            throw new BusinessException(400, "社区名称不能为空");
        }
        return dto.getName().trim();
    }

    private void checkNameUnique(String name, Long excludeId) {
        Long count = communityMapper.selectCount(Wrappers.<Community>lambdaQuery()
                .eq(Community::getName, name)
                .ne(excludeId != null, Community::getId, excludeId));
        if (count != null && count > 0) {
            throw new BusinessException(400, "社区名称已存在");
        }
    }

    private String trimToNull(String value) {
        return StringUtils.hasText(value) ? value.trim() : null;
    }
}
