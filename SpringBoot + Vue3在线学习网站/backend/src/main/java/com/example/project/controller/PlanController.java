package com.example.project.controller;

import cn.dev33.satoken.annotation.SaCheckPermission;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.project.common.Result;
import com.example.project.entity.Plan;
import com.example.project.service.IPlanService;
import com.example.project.utils.SessionUtils;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@RestController
@RequestMapping("/plan")
public class PlanController {

    @Resource
    private IPlanService planService;

    @PostMapping
    public Result save(@RequestBody Plan plan) {
        Integer currentUserId = SessionUtils.getUser().getId();
        plan.setUserId(currentUserId);
        plan.setProgress(0.0);
        plan.setStudyDuration(0);
        planService.save(plan);
        return Result.success();
    }

    @GetMapping("/my")
    public Result findMyPlans() {
        Integer currentUserId = SessionUtils.getUser().getId();
        QueryWrapper<Plan> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", currentUserId);
        wrapper.orderByDesc("create_time");
        List<Plan> list = planService.list(wrapper);
        return Result.success(list);
    }

    @GetMapping("/page")
    public Result findPage(@RequestParam Integer pageNum,
                           @RequestParam Integer pageSize) {
        Integer currentUserId = SessionUtils.getUser().getId();
        QueryWrapper<Plan> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", currentUserId);
        wrapper.orderByDesc("create_time");
        Page<Plan> page = planService.page(new Page<>(pageNum, pageSize), wrapper);
        return Result.success(page);
    }

    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        planService.removeById(id);
        return Result.success();
    }

    @PostMapping("/del/batch")
    public Result deleteBatch(@RequestBody List<Integer> ids) {
        planService.removeByIds(ids);
        return Result.success();
    }

    @PostMapping("/update/progress")
    public Result updateProgress(@RequestParam Integer planId,
                                 @RequestParam Integer addMinutes) {
        Plan plan = planService.getById(planId);
        if (plan == null) {
            return Result.error("计划不存在");
        }

        Integer currentUserId = SessionUtils.getUser().getId();
        if (!plan.getUserId().equals(currentUserId)) {
            return Result.error("只能更新自己的计划");
        }

        plan.setStudyDuration(plan.getStudyDuration() + addMinutes);

        double newProgress = plan.getProgress() + 5.0;
        if (newProgress > 100) {
            newProgress = 100.0;
        }
        plan.setProgress(newProgress);

        planService.updateById(plan);
        return Result.success();
    }
}
