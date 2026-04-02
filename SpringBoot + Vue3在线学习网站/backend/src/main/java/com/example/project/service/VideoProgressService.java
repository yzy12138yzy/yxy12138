package com.example.project.service;

import com.example.project.controller.domain.HotVideoDTO;
import com.example.project.entity.VideoProgress;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
* @author 29914
* @description 针对表【video_progress】的数据库操作Service
* @createDate 2025-04-28 16:28:55
*/
public interface VideoProgressService extends IService<VideoProgress> {

    void saveVideoProgress(VideoProgress videoProgress);

    List<HotVideoDTO> getHotVideos(int limit);
}
