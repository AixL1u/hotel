package com.realestate.entity;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 房源实体类
 */
public class House {
    private int id;
    private String title;           // 房源标题
    private String address;         // 地址
    private BigDecimal price;       // 价格
    private double area;            // 面积(平方米)
    private int rooms;              // 房间数
    private int halls;              // 厅数
    private int bathrooms;          // 卫生间数
    private String floor;           // 楼层信息
    private String orientation;     // 朝向
    private String decoration;      // 装修情况
    private String type;            // 类型：出售/出租
    private String description;     // 描述
    private String image;           // 图片路径
    private int status;             // 状态：0-下架, 1-上架
    private Date createTime;        // 创建时间
    private int userId;             // 发布者ID

    public House() {}

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public double getArea() {
        return area;
    }

    public void setArea(double area) {
        this.area = area;
    }

    public int getRooms() {
        return rooms;
    }

    public void setRooms(int rooms) {
        this.rooms = rooms;
    }

    public int getHalls() {
        return halls;
    }

    public void setHalls(int halls) {
        this.halls = halls;
    }

    public int getBathrooms() {
        return bathrooms;
    }

    public void setBathrooms(int bathrooms) {
        this.bathrooms = bathrooms;
    }

    public String getFloor() {
        return floor;
    }

    public void setFloor(String floor) {
        this.floor = floor;
    }

    public String getOrientation() {
        return orientation;
    }

    public void setOrientation(String orientation) {
        this.orientation = orientation;
    }

    public String getDecoration() {
        return decoration;
    }

    public void setDecoration(String decoration) {
        this.decoration = decoration;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    /**
     * 获取户型描述
     */
    public String getLayout() {
        return rooms + "室" + halls + "厅" + bathrooms + "卫";
    }
}
