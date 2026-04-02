package com.example.project.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.project.entity.VideoPlayLog;
import org.apache.ibatis.annotations.MapKey;
import org.apache.ibatis.annotations.Param;
import java.util.List;
import java.util.Map;

public interface VideoPlayLogMapper extends BaseMapper<VideoPlayLog> {

    // 加@MapKey，彻底解决IDE报错
    @MapKey("date")
    List<Map<String, Object>> getPlayTrend(@Param("userId") Integer userId);

    @MapKey("categoryName")
    List<Map<String, Object>> getCategoryAnalysis(@Param("userId") Integer userId);
}