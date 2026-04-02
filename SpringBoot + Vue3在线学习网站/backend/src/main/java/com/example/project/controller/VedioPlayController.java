package com.example.project.controller;

import cn.dev33.satoken.annotation.SaIgnore;
import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.example.project.common.Result;
import com.example.project.entity.Vedio;
import com.example.project.entity.VideoPlayLog;
import com.example.project.service.IVedioService;
import com.example.project.service.IVideoPlayLogService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/play")
public class VedioPlayController {

    @Resource
    private IVideoPlayLogService playLogService;

    @Resource
    private IVedioService vedioService;

    // ========== 【真实保存】播放记录 ==========
    @PostMapping("/log")
    @SaIgnore
    public Result log(@RequestBody VideoPlayLog log) {
        try {
            if (!StpUtil.isLogin()) {
                return Result.success("请先登录");
            }

            Integer userId = StpUtil.getLoginIdAsInt();
            log.setUserId(userId);
            log.setPlayTime(LocalDateTime.now());

            // 真实插入数据库
            playLogService.save(log);

            return Result.success("记录成功");
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("记录失败");
        }
    }

    // ========== 【真实查询】学习数据 ==========
    @GetMapping("/analysis")
    @SaIgnore
    public Result analysis() {
        try {
            if (!StpUtil.isLogin()) {
                Map<String, Object> empty = new HashMap<>();
                empty.put("playTrend", new ArrayList<>());
                empty.put("categoryAnalysis", new ArrayList<>());
                empty.put("recommendations", new ArrayList<>());
                return Result.success(empty);
            }

            Integer userId = StpUtil.getLoginIdAsInt();

            List<Map<String, Object>> trend = playLogService.getPlayTrend(userId);
            List<Map<String, Object>> category = playLogService.getCategoryAnalysis(userId);
            List<Vedio> rec = getRecommendations(userId);

            Map<String, Object> data = new HashMap<>();
            data.put("playTrend", trend);
            data.put("categoryAnalysis", category);
            data.put("recommendations", rec);

            return Result.success(data);
        } catch (Exception e) {
            Map<String, Object> empty = new HashMap<>();
            empty.put("playTrend", new ArrayList<>());
            empty.put("categoryAnalysis", new ArrayList<>());
            empty.put("recommendations", new ArrayList<>());
            return Result.success(empty);
        }
    }

    // 真实推荐：排除已看
    private List<Vedio> getRecommendations(Integer userId) {
        List<Integer> watched = playLogService.list(new QueryWrapper<VideoPlayLog>()
                        .eq("user_id", userId))
                .stream().map(VideoPlayLog::getVideoId).collect(Collectors.toList());

        QueryWrapper<Vedio> qw = new QueryWrapper<Vedio>()
                .eq("state_radio", "审核通过")
                .notIn(!watched.isEmpty(), "id", watched)
                .orderByDesc("views");

        return vedioService.list(qw);
    }
}