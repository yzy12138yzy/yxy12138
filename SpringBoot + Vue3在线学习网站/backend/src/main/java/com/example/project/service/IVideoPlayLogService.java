package com.example.project.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.project.entity.VideoPlayLog;
import java.util.List;
import java.util.Map;

public interface IVideoPlayLogService extends IService<VideoPlayLog> {
    // 统一为Map
    List<Map<String, Object>> getPlayTrend(Integer userId);
    List<Map<String, Object>> getCategoryAnalysis(Integer userId);
    boolean reportPlayLog(VideoPlayLog playLog);
}