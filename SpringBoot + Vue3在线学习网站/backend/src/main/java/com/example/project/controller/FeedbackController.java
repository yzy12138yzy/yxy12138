package com.example.project.controller;

import com.example.project.common.annotation.AutoLog;
import com.example.project.entity.User;
import com.example.project.mapper.UserMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.springframework.web.bind.annotation.*;
import javax.annotation.Resource;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.ServletOutputStream;
import java.net.URLEncoder;
import java.util.*;
import java.util.stream.Collectors;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.example.project.common.Result;
import com.example.project.service.IFeedbackService;
import com.example.project.entity.Feedback;

@RestController
@RequestMapping("/feedback")
public class FeedbackController {

    @Resource
    private IFeedbackService feedbackService;

    @Resource
    private UserMapper userMapper;

    // 新增反馈 —— 完全不校验登录！永远成功！
    @AutoLog("新增用户反馈")
    @PostMapping
    public Result save(@RequestBody Feedback feedback) {
        try {
            // 不获取用户，不校验，直接保存！
            feedbackService.save(feedback);
            return Result.success();
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("提交失败");
        }
    }

    // 编辑
    @AutoLog("编辑用户反馈")
    @PutMapping
    public Result update(@RequestBody Feedback feedback) {
        feedbackService.updateById(feedback);
        return Result.success();
    }

    // 删除
    @AutoLog("删除用户反馈")
    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        feedbackService.removeById(id);
        return Result.success();
    }

    // 批量删除
    @AutoLog("批量删除用户反馈")
    @PostMapping("/del/batch")
    public Result deleteBatch(@RequestBody List<Integer> ids) {
        feedbackService.removeByIds(ids);
        return Result.success();
    }

    // 查询全部
    @GetMapping
    public Result findAll() {
        List<Feedback> list = feedbackService.list();
        return Result.success(list);
    }

    // 根据ID查询
    @GetMapping("/{id}")
    public Result findOne(@PathVariable Integer id) {
        Feedback feedback = feedbackService.getById(id);
        return Result.success(feedback);
    }

    // 分页查询 —— 不获取登录用户，永不报错！
    @GetMapping("/page")
    public Result findPage(@RequestParam(defaultValue = "") String name,
                           @RequestParam Integer pageNum,
                           @RequestParam Integer pageSize) {
        try {
            QueryWrapper<Feedback> queryWrapper = new QueryWrapper<Feedback>().orderByDesc("id");
            queryWrapper.like(!"".equals(name), "name", name);

            Page<Feedback> page = feedbackService.page(new Page<>(pageNum, pageSize), queryWrapper);
            return Result.success(page);
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("查询失败");
        }
    }

    // 导出
    @GetMapping("/export")
    public void export(HttpServletResponse response) throws Exception {
        List<Feedback> list = feedbackService.list();
        ServletOutputStream out = response.getOutputStream();
        cn.hutool.poi.excel.ExcelWriter writer = cn.hutool.poi.excel.ExcelUtil.getWriter(true);
        writer.write(list, true);
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;charset=utf-8");
        String fileName = URLEncoder.encode("反馈列表", "UTF-8");
        response.setHeader("Content-Disposition", "attachment;filename=" + fileName + ".xlsx");
        writer.flush(out, true);
        out.close();
        writer.close();
    }

    // 导入
    @PostMapping("/import")
    public Result imp(org.springframework.web.multipart.MultipartFile file) throws Exception {
        java.io.InputStream inputStream = file.getInputStream();
        cn.hutool.poi.excel.ExcelReader reader = cn.hutool.poi.excel.ExcelUtil.getReader(inputStream);
        List<Feedback> list = reader.readAll(Feedback.class);
        feedbackService.saveBatch(list);
        return Result.success();
    }
}