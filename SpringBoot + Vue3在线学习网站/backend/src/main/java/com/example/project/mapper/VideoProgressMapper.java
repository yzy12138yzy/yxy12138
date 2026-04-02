package com.example.project.mapper;

import com.example.project.controller.domain.HotVideoDTO;
import com.example.project.entity.VideoProgress;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
* @author 29914
* @description 针对表【video_progress】的数据库操作Mapper
* @createDate 2025-04-28 16:28:55
* @Entity com.example.project.entity.VideoProgress
*/
public interface VideoProgressMapper extends BaseMapper<VideoProgress> {

    @Select("SELECT " +
            "   vp.video_id as videoId, " +
            "   v.name as videoTitle, " +
            "   v.img as coverUrl, " +
            "   COUNT(DISTINCT vp.user_id) as learnerCount " +
            "FROM video_progress vp " +
            "LEFT JOIN vedio v ON vp.video_id = v.id " +
            "GROUP BY vp.video_id, v.name, v.img " +
            "ORDER BY learnerCount DESC " +
            "LIMIT #{limit}")
    List<HotVideoDTO> selectHotVideos(@Param("limit") int limit);
}




