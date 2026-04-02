package com.example.project.controller;

import cn.hutool.core.io.FileUtil;
import cn.hutool.core.lang.Dict;
import cn.hutool.core.util.IdUtil;
import cn.hutool.core.util.StrUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.net.URLEncoder;

import com.example.project.common.Result;
import com.example.project.common.annotation.AutoLog;

@RestController
@RequestMapping("/file")
@Slf4j
public class FileController {

    private static final String FILES_DIR = "/files/";

    @Value("${server.port:9090}")
    private String port;
    @Value("${file.download.ip:localhost}")
    private String downloadIp;

    @PostMapping("/upload")
    @AutoLog("上传文件")
    public Result upload(MultipartFile file) throws IOException {
        String originalFilename = file.getOriginalFilename();
        String extName = FileUtil.extName(originalFilename);
        String uniFileFlag = IdUtil.fastSimpleUUID();
        String fileFullName = uniFileFlag + StrUtil.DOT + extName;
        String fileUploadPath = getFileUploadPath(fileFullName);

        try {
            File uploadFile = new File(fileUploadPath);
            File parentFile = uploadFile.getParentFile();
            if (!parentFile.exists()) {
                parentFile.mkdirs();
            }
            file.transferTo(uploadFile);
        } catch (Exception e) {
            log.error("文件上传失败", e);
            return Result.error("文件上传失败");
        }

        String url = "http://" + downloadIp + ":" + port + "/api/file/download/" + fileFullName;
        return Result.success(url);
    }

    @AutoLog("富文本-上传图片")
    @PostMapping("/uploadImg")
    public Dict uploadImg(MultipartFile file) throws IOException {
        String originalFilename = file.getOriginalFilename();
        String extName = FileUtil.extName(originalFilename);
        String uniFileFlag = IdUtil.fastSimpleUUID();
        String fileFullName = uniFileFlag + StrUtil.DOT + extName;
        String fileUploadPath = getFileUploadPath(fileFullName);

        try {
            File uploadFile = new File(fileUploadPath);
            File parentFile = uploadFile.getParentFile();
            if (!parentFile.exists()) {
                parentFile.mkdirs();
            }
            file.transferTo(uploadFile);
        } catch (Exception e) {
            log.error("文件上传失败", e);
            return Dict.create().set("errno", 1);
        }

        String url = "http://" + downloadIp + ":" + port + "/api/file/download/" + fileFullName;
        return Dict.create().set("errno", 0).set("data", Dict.create().set("url", url));
    }

    @GetMapping("/download/{fileFullName}")
    @AutoLog("下载文件")
    public void downloadFile(@PathVariable String fileFullName, HttpServletResponse response) {
        // ✅ 绝对路径：直接指向你电脑真实的 files 文件夹
        String filePath = "D:/Graduation Project/SpringBoot + Vue3在线学习网站/backend/files/" + fileFullName;
        File file = new File(filePath);

        if (!file.exists()) {
            log.error("文件不存在：{}", filePath);
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        try (FileInputStream fis = new FileInputStream(file);
             ServletOutputStream os = response.getOutputStream()) {

            // 图片类型 → 浏览器直接显示
            if (fileFullName.endsWith(".png")) {
                response.setContentType("image/png");
            } else if (fileFullName.endsWith(".jpg") || fileFullName.endsWith(".jpeg")) {
                response.setContentType("image/jpeg");
            } else if (fileFullName.endsWith(".mp4")) {
                response.setContentType("video/mp4");
            } else {
                // 其他文件 → 下载
                response.setContentType("application/octet-stream");
                response.setHeader("Content-Disposition", "attachment;filename=" + URLEncoder.encode(fileFullName, "UTF-8"));
            }

            byte[] buffer = new byte[1024 * 1024];
            int len;
            while ((len = fis.read(buffer)) != -1) {
                os.write(buffer, 0, len);
            }
            os.flush();
        } catch (IOException e) {
            log.error("文件下载失败", e);
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    // ✅ 固定获取你电脑上的真实路径
    private String getFileUploadPath(String fileFullName) {
        return "D:/Graduation Project/SpringBoot + Vue3在线学习网站/backend/files/" + fileFullName;
    }

}