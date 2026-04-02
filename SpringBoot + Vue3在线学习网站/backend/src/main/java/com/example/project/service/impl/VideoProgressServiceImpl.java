package com.example.project.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.CollectionUtils;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.project.controller.domain.HotVideoDTO;
import com.example.project.entity.VideoProgress;
import com.example.project.service.VideoProgressService;
import com.example.project.mapper.VideoProgressMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Collections;
import java.util.List;

/**
* @author 29914
* @description 针对表【video_progress】的数据库操作Service实现
* @createDate 2025-04-28 16:28:55
*/
@Service
public class VideoProgressServiceImpl extends ServiceImpl<VideoProgressMapper, VideoProgress>
    implements VideoProgressService{

    @Resource
    private VideoProgressMapper videoProgressMapper;

    @Override
    public void saveVideoProgress(VideoProgress videoProgress) {
        // 获取学习用户ID
        Long userId = videoProgress.getUserId();
        // 获取视频ID
        Long videoId = videoProgress.getVideoId();
        // 获取视频进度
        int progress = videoProgress.getProgress();

        // 检查是否已存在该用户对该视频的进度记录
        QueryWrapper<VideoProgress> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("user_id", userId).eq("video_id", videoId);
        VideoProgress existingProgress = getOne(queryWrapper);

        if (existingProgress != null) {
            // 累加进度
            progress += existingProgress.getProgress();
            // 如果存在，则更新进度
            existingProgress.setProgress(progress);
            updateById(existingProgress);
        } else {
            // 如果不存在，则插入新的进度记录
            save(videoProgress);
        }
    }

    @Override
    public List<HotVideoDTO> getHotVideos(int limit) {
        // 从数据库获取热门视频数据
        List<HotVideoDTO> hotVideos = videoProgressMapper.selectHotVideos(limit);

        if (CollectionUtils.isEmpty(hotVideos)) {
            return Collections.emptyList();
        }

        // 计算总学习人数
        long totalLearners = hotVideos.stream()
                .mapToLong(HotVideoDTO::getLearnerCount)
                .sum();

        // 计算每个视频的占比
        hotVideos.forEach(video ->
                video.setPercentage(totalLearners > 0 ?
                        (double)video.getLearnerCount() / totalLearners * 100 : 0)
        );

        return hotVideos;
    }
}




