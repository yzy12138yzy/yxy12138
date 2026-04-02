package com.example.project.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Getter
@Setter
@TableName("plan")
@ApiModel(value = "Plan对象", description = "学习计划表")
public class Plan {

    @TableId(type = IdType.AUTO)
    private Integer id;

    @ApiModelProperty("用户ID")
    private Integer userId;

    @ApiModelProperty("计划名称")
    private String name;

    @ApiModelProperty("学习目标")
    private String target;

    @ApiModelProperty("开始时间")
    private LocalDateTime startTime;

    @ApiModelProperty("结束时间")
    private LocalDateTime endTime;

    @ApiModelProperty("每日任务")
    private String dailyTask;

    @ApiModelProperty("进度")
    private Double progress;

    @ApiModelProperty("学习时长")
    private Integer studyDuration;

    @ApiModelProperty("总视频")
    private Integer totalVideo;

    @ApiModelProperty("完成视频")
    private Integer finishVideo;
}