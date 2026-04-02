package com.example.project.controller;

import cn.dev33.satoken.annotation.SaIgnore;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.project.common.Result;
import com.example.project.common.annotation.AutoLog;
import com.example.project.controller.domain.HotVideoDTO;
import com.example.project.entity.VideoProgress;
import com.example.project.service.VideoProgressService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * <p>
 * 前端控制器
 * </p>
 */
//通常由后台管理系统调用，不会面向普通学习记录，是一个后端的数据管理接口
@RestController
@RequestMapping("/videoProgress")
@Slf4j
public class VideoProgressController {

    @Resource
    private VideoProgressService videoProgressService;

    // 新增或者更新
    @AutoLog("新增学习记录")
    @PostMapping
    public Result save(@RequestBody VideoProgress VideoProgress) {
        videoProgressService.saveVideoProgress(VideoProgress);
        return Result.success();
    }

    /**
     * 获取热门视频学习分布数据
     *
     * @param limit 返回的视频数量
     * @return 热门视频学习数据
     */
    @GetMapping("/hot-videos")
    public Result getHotVideos(
            @RequestParam(defaultValue = "5") int limit) {
        List<HotVideoDTO> hotVideos = videoProgressService.getHotVideos(limit);
        return Result.success(hotVideos);
    }

    @AutoLog("编辑学习记录")
    @PutMapping
    public Result update(@RequestBody VideoProgress VideoProgress) {
        videoProgressService.updateById(VideoProgress);
        return Result.success(VideoProgress);
    }

    @AutoLog("删除学习记录")
    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        videoProgressService.removeById(id);
        return Result.success();
    }

    @AutoLog("批量删除学习记录")
    @PostMapping("/del/batch")
    public Result deleteBatch(@RequestBody List<Integer> ids) {
        videoProgressService.removeByIds(ids);
        return Result.success();
    }

    @GetMapping
    @SaIgnore
    public Result findAll() {
        return Result.success(videoProgressService.list());
    }

    @GetMapping("/{id}")
    public Result findOne(@PathVariable Integer id) {
        return Result.success(videoProgressService.getById(id));
    }

    @GetMapping("/page")
    public Result findPage(@RequestParam(defaultValue = "") String name,
                           @RequestParam(defaultValue = "") String address,
                           @RequestParam Integer pageNum,
                           @RequestParam Integer pageSize) {
        QueryWrapper<VideoProgress> queryWrapper = new QueryWrapper<VideoProgress>().orderByDesc("id");
        queryWrapper.like(StrUtil.isNotBlank(name), "name", name);
        // and
        queryWrapper.like(StrUtil.isNotBlank(address), "address", address);
        return Result.success(videoProgressService.page(new Page<>(pageNum, pageSize), queryWrapper));
    }
}
