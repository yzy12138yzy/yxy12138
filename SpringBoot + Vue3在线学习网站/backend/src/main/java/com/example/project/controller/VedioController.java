package com.example.project.controller;

import com.example.project.common.Result;
import com.example.project.common.annotation.AutoLog;
import com.example.project.entity.User;
import com.example.project.entity.Vedio;
import com.example.project.service.IVedioService;
import com.example.project.utils.SessionUtils;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.springframework.web.bind.annotation.*;
import javax.annotation.Resource;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.ServletOutputStream;
import java.net.URLEncoder;
import java.util.List;

@RestController
@RequestMapping("/vedio")
public class VedioController {

    @Resource
    private IVedioService vedioService;

    // 新增视频（自动审核中）
    @AutoLog("新增视频")
    @PostMapping
    public Result save(@RequestBody Vedio vedio) {
        User dbUser = SessionUtils.getUser();
        if (dbUser == null) {
            // 方案1：如果 Result 有 error(String msg) 方法
            return Result.error("请先登录");
            // 方案2：如果 Result 有 error(String code, String msg) 方法，则改为：
            // return Result.error("401", "请先登录");
        }
        vedio.setUserId(dbUser.getId());
        vedio.setId(null);
        vedio.setStateRadio("审核中");
        vedio.setReason("");

        if (vedio.getParentId() != null) {
            QueryWrapper<Vedio> qw = new QueryWrapper<>();
            qw.eq("parent_id", vedio.getParentId());
            qw.orderByDesc("episode_no");
            qw.last("limit 1");
            Vedio last = vedioService.getOne(qw);
            vedio.setEpisodeNo(last == null ? 1 : last.getEpisodeNo() + 1);
        } else {
            vedio.setEpisodeNo(0);
        }
        vedio.setViews(0);
        vedioService.save(vedio);
        return Result.success();
    }

    // 修改视频
    @AutoLog("编辑视频")
    @PutMapping
    public Result update(@RequestBody Vedio vedio) {
        vedioService.updateById(vedio);
        return Result.success();
    }

    // 删除视频
    @AutoLog("删除视频")
    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        vedioService.removeById(id);
        return Result.success();
    }

    // 批量删除
    @AutoLog("批量删除视频")
    @PostMapping("/del/batch")
    public Result deleteBatch(@RequestBody List<Integer> ids) {
        vedioService.removeByIds(ids);
        return Result.success();
    }

    @GetMapping
    public Result findAll() {
        QueryWrapper<Vedio> qw = new QueryWrapper<>();
        qw.isNull("parent_id");
        qw.eq("state_radio", "审核通过");
        return Result.success(vedioService.list(qw));
    }

    @GetMapping("/{id}")
    public Result findOne(@PathVariable Integer id) {
        return Result.success(vedioService.getById(id));
    }

    // 核心修复：findPage 不再返回 401，而是根据用户角色调整查询条件
    @GetMapping("/page")
    public Result findPage(@RequestParam(defaultValue = "") String name,
                           @RequestParam Integer pageNum,
                           @RequestParam Integer pageSize) {
        QueryWrapper<Vedio> queryWrapper = new QueryWrapper<Vedio>().orderByDesc("id");
        queryWrapper.like(!"".equals(name), "name", name);
        queryWrapper.isNull("parent_id");

        User currentUser = SessionUtils.getUser();
        if (currentUser != null && "member".equals(currentUser.getRole())) {
            // 普通用户只能看到自己上传的审核通过的视频
            queryWrapper.eq("user_id", currentUser.getId());
            queryWrapper.eq("state_radio", "审核通过");
        } else {
            // 未登录用户或管理员：只展示审核通过的公开视频
            queryWrapper.eq("state_radio", "审核通过");
        }

        return Result.success(vedioService.page(new Page<>(pageNum, pageSize), queryWrapper));
    }

    // 审核接口
    @AutoLog("视频审核")
    @PostMapping("/audit")
    public Result audit(@RequestBody Vedio vedio){
        if(vedio.getId() == null){
            return Result.error("视频ID不能为空");
        }
        vedioService.updateById(vedio);
        return Result.success("审核成功");
    }

    @GetMapping("/export")
    public void export(HttpServletResponse response) throws Exception {
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;charset=utf-8");
        String fileName = URLEncoder.encode("视频信息", "UTF-8");
        response.setHeader("Content-Disposition", "attachment;filename=" + fileName + ".xlsx");
        ServletOutputStream out = response.getOutputStream();
        out.close();
    }

    @GetMapping("/episodes/{parentId}")
    public Result getEpisodes(@PathVariable Integer parentId) {
        QueryWrapper<Vedio> wrapper = new QueryWrapper<>();
        wrapper.eq("parent_id", parentId);
        wrapper.orderByAsc("episode_no");
        return Result.success(vedioService.list(wrapper));
    }
}