package com.example.project.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.project.entity.VideoPlayLog;
import com.example.project.mapper.VideoPlayLogMapper;
import com.example.project.service.IVideoPlayLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@Slf4j
@Service
public class VideoPlayLogServiceImpl extends ServiceImpl<VideoPlayLogMapper, VideoPlayLog> implements IVideoPlayLogService {

    @Override
    public List<Map<String, Object>> getPlayTrend(Integer userId) {
        return baseMapper.getPlayTrend(userId);
    }

    @Override
    public List<Map<String, Object>> getCategoryAnalysis(Integer userId) {
        return baseMapper.getCategoryAnalysis(userId);
    }

    // 数据入库方法，完全不动
    @Override
    public boolean reportPlayLog(VideoPlayLog playLog) {
        if (playLog.getVideoId() == null || playLog.getPlayDuration() == null) {
            log.error("参数不全");
            return false;
        }
        playLog.setPlayTime(LocalDateTime.now());
        return save(playLog);
    }
}