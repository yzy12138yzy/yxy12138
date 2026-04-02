package com.example.project.entity;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import java.io.Serializable;
import cn.hutool.core.annotation.Alias;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@ApiModel(value = "Banner对象", description = "轮播图")
public class Banner implements Serializable {

    private static final long serialVersionUID = 1L;

    // 轮播图编号
    @ApiModelProperty("轮播图编号")
    @Alias("轮播图编号")
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    // 图片
    @ApiModelProperty("图片")
    @Alias("图片")
    private String img;

    // 链接地址
    @ApiModelProperty("链接地址")
    @Alias("链接地址")
    private String url;

    // 是否首页
    @ApiModelProperty("是否首页")
    @Alias("是否首页")
    private String indexRadio;

    // 🔥🔥🔥 就是少了这一行！！！
    @ApiModelProperty("关联视频ID")
    @Alias("关联视频ID")
    private Integer vedioId;

}