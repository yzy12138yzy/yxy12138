package com.example.project.controller.domain;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class HotVideoDTO {
    private Long videoId; // 视频ID
    private String videoTitle; // 视频标题
    private Long learnerCount; // 学习人数
    private Double percentage; // 百分比
}
