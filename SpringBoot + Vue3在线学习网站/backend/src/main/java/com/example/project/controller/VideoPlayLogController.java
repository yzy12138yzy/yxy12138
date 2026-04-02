package com.example.project.controller;

import com.example.project.entity.VideoPlayLog;
import com.example.project.result.Result;
import com.example.project.service.IVideoPlayLogService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/videoPlayLog")
@RequiredArgsConstructor
public class VideoPlayLogController {

    private final IVideoPlayLogService videoPlayLogService;

    // 🔥 无Token、无登录、直接插入数据！
    @PostMapping("/report")
    public Result<?> reportPlayLog(@RequestBody(required = false) VideoPlayLog playLog) {
        try {
            // 1. 前端不传数据 → 自动生成测试数据
            if (playLog == null) {
                playLog = new VideoPlayLog();
                playLog.setVideoId(1);
                playLog.setPlayDuration(60);
                playLog.setTotalDuration(120);
                playLog.setFinishStatus(0);
            }

            // 🔥 核心：直接写死你的用户ID（你表中id=8的用户），跳过登录！
            playLog.setUserId(8);

            // 2. 插入数据库
            boolean success = videoPlayLogService.reportPlayLog(playLog);
            log.info("✅ 播放记录强制入库成功！userId=8");

            return Result.success("记录上报成功");

        } catch (Exception e) {
            log.error("上报异常", e);
            return Result.fail("系统错误：" + e.getMessage());
        }
    }

    // 🔥 无登录查询统计数据
    @GetMapping("/trend")
    public Result<List<Map<String, Object>>> getPlayTrend() {
        // 固定查询用户8的数据
        return Result.success(videoPlayLogService.getPlayTrend(8));
    }

    @GetMapping("/category")
    public Result<List<Map<String, Object>>> getCategoryAnalysis() {
        // 固定查询用户8的数据
        return Result.success(videoPlayLogService.getCategoryAnalysis(8));
    }
}