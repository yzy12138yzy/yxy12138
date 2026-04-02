package com.example.project.controller;

import cn.dev33.satoken.annotation.SaIgnore;
import cn.hutool.core.util.StrUtil;
import cn.hutool.poi.excel.ExcelUtil;
import cn.hutool.poi.excel.ExcelReader;
import cn.hutool.poi.excel.ExcelWriter;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.ServletOutputStream;
import java.net.URLEncoder;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.project.common.annotation.AutoLog;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;
import javax.annotation.Resource;
import java.io.InputStream;
import java.util.List;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.example.project.common.Result;
import org.springframework.web.multipart.MultipartFile;
import com.example.project.service.IUserService;
import com.example.project.entity.User;

@RestController
@Slf4j
public class UserController {

    @Resource
    private IUserService userService;

    // ====================== 【绝对修复 /puser 404】 ======================
    @GetMapping("/puser")
    @SaIgnore
    public Result getPuser(Integer uid) {
        try {
            if (uid == null) return Result.success(null);
            return Result.success(userService.getById(uid));
        } catch (Exception e) {
            return Result.success(null);
        }
    }

    // ====================== 原接口不动 ======================
    @AutoLog("新增用户")
    @PostMapping("/user")
    public Result save(@RequestBody User user) {
        try {
            userService.saveUser(user);
            return Result.success();
        } catch (Exception e) {
            return Result.error("新增失败");
        }
    }

    @AutoLog("编辑用户")
    @PutMapping("/user")
    public Result update(@RequestBody User user) {
        userService.updateById(user);
        return Result.success(user);
    }

    @AutoLog("删除用户")
    @DeleteMapping("/user/{id}")
    public Result delete(@PathVariable Integer id) {
        userService.removeById(id);
        return Result.success();
    }

    @AutoLog("批量删除用户")
    @PostMapping("/user/del/batch")
    public Result deleteBatch(@RequestBody List<Integer> ids) {
        userService.removeByIds(ids);
        return Result.success();
    }

    @GetMapping("/user")
    @SaIgnore
    public Result findAll() {
        return Result.success(userService.list());
    }

    @GetMapping("/user/{id}")
    public Result findOne(@PathVariable Integer id) {
        return Result.success(userService.getById(id));
    }

    @GetMapping("/user/page")
    @SaIgnore
    public Result findPage(@RequestParam(defaultValue = "") String name,
                           @RequestParam(defaultValue = "") String address,
                           @RequestParam Integer pageNum,
                           @RequestParam Integer pageSize) {
        try {
            QueryWrapper<User> queryWrapper = new QueryWrapper<User>().orderByDesc("id");
            queryWrapper.like(StrUtil.isNotBlank(name), "name", name);
            queryWrapper.like(StrUtil.isNotBlank(address), "address", address);
            return Result.success(userService.page(new Page<>(pageNum, pageSize), queryWrapper));
        } catch (Exception e) {
            return Result.error("查询失败");
        }
    }

    @GetMapping("/user/export")
    public void export(HttpServletResponse response) throws Exception {
        List<User> list = userService.list();
        ExcelWriter writer = ExcelUtil.getWriter(true);
        writer.write(list, true);
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;charset=utf-8");
        String fileName = URLEncoder.encode("User信息表", "UTF-8");
        response.setHeader("Content-Disposition", "attachment;filename=" + fileName + ".xlsx");
        ServletOutputStream out = response.getOutputStream();
        writer.flush(out, true);
        out.close();
        writer.close();
    }

    @PostMapping("/user/import")
    public Result imp(MultipartFile file) throws Exception {
        InputStream inputStream = file.getInputStream();
        ExcelReader reader = ExcelUtil.getReader(inputStream);
        List<User> list = reader.readAll(User.class);
        for (User user : list) {
            userService.saveUser(user);
        }
        return Result.success();
    }

}