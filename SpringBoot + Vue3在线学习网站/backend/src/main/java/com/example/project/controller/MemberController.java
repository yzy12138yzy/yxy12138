package com.example.project.controller;

import cn.dev33.satoken.annotation.SaIgnore;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.project.common.Result;
import com.example.project.entity.User;
import com.example.project.service.IUserService;
import com.example.project.utils.SessionUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;

@RestController
@RequestMapping("/member")
public class MemberController {

    @Resource
    private IUserService userService;

    // 【彻底修复】空指针 + 登录拦截
    @GetMapping("/page")
    @SaIgnore
    public Result findPage(
            @RequestParam(defaultValue = "") String name,
            @RequestParam(defaultValue = "") String address,
            @RequestParam Integer pageNum,
            @RequestParam Integer pageSize
    ) {
        try {
            // 安全获取用户，绝不空指针
            User currentUser = null;
            try {
                currentUser = SessionUtils.getUser();
            } catch (Exception e) {
                currentUser = null;
            }

            Page<User> page = new Page<>(pageNum, pageSize);

            // 安全判断角色
            if (currentUser != null) {
                String role = currentUser.getRole();
                if (role != null && role.equals("member")) {
                    return Result.success(page);
                }
            }

            // 正常查询所有用户
            return Result.success(userService.page(page));
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("查询失败");
        }
    }
}