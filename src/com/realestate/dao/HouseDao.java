package com.realestate.dao;

import com.realestate.entity.House;
import com.realestate.util.DBUtil;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 房源数据访问层
 */
public class HouseDao {

    /**
     * 添加房源
     */
    public boolean add(House house) {
        String sql = "INSERT INTO house (title, address, price, area, rooms, halls, bathrooms, floor, orientation, decoration, type, description, image, status, user_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, house.getTitle());
            pstmt.setString(2, house.getAddress());
            pstmt.setBigDecimal(3, house.getPrice());
            pstmt.setDouble(4, house.getArea());
            pstmt.setInt(5, house.getRooms());
            pstmt.setInt(6, house.getHalls());
            pstmt.setInt(7, house.getBathrooms());
            pstmt.setString(8, house.getFloor());
            pstmt.setString(9, house.getOrientation());
            pstmt.setString(10, house.getDecoration());
            pstmt.setString(11, house.getType());
            pstmt.setString(12, house.getDescription());
            pstmt.setString(13, house.getImage());
            pstmt.setInt(14, house.getStatus());
            pstmt.setInt(15, house.getUserId());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt);
        }
        return false;
    }

    /**
     * 更新房源
     */
    public boolean update(House house) {
        String sql = "UPDATE house SET title = ?, address = ?, price = ?, area = ?, rooms = ?, halls = ?, bathrooms = ?, floor = ?, orientation = ?, decoration = ?, type = ?, description = ?, image = ?, status = ? WHERE id = ?";
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, house.getTitle());
            pstmt.setString(2, house.getAddress());
            pstmt.setBigDecimal(3, house.getPrice());
            pstmt.setDouble(4, house.getArea());
            pstmt.setInt(5, house.getRooms());
            pstmt.setInt(6, house.getHalls());
            pstmt.setInt(7, house.getBathrooms());
            pstmt.setString(8, house.getFloor());
            pstmt.setString(9, house.getOrientation());
            pstmt.setString(10, house.getDecoration());
            pstmt.setString(11, house.getType());
            pstmt.setString(12, house.getDescription());
            pstmt.setString(13, house.getImage());
            pstmt.setInt(14, house.getStatus());
            pstmt.setInt(15, house.getId());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt);
        }
        return false;
    }

    /**
     * 删除房源
     */
    public boolean delete(int id) {
        String sql = "DELETE FROM house WHERE id = ?";
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt);
        }
        return false;
    }

    /**
     * 根据ID查询房源
     */
    public House findById(int id) {
        String sql = "SELECT * FROM house WHERE id = ?";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                return mapResultSetToHouse(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return null;
    }

    /**
     * 查询所有房源
     */
    public List<House> findAll() {
        List<House> houses = new ArrayList<>();
        String sql = "SELECT * FROM house ORDER BY create_time DESC";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                houses.add(mapResultSetToHouse(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return houses;
    }

    /**
     * 查询上架的房源
     */
    public List<House> findActive() {
        List<House> houses = new ArrayList<>();
        String sql = "SELECT * FROM house WHERE status = 1 ORDER BY create_time DESC";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                houses.add(mapResultSetToHouse(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return houses;
    }

    /**
     * 根据类型查询房源
     */
    public List<House> findByType(String type) {
        List<House> houses = new ArrayList<>();
        String sql = "SELECT * FROM house WHERE type = ? AND status = 1 ORDER BY create_time DESC";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, type);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                houses.add(mapResultSetToHouse(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return houses;
    }

    /**
     * 搜索房源
     */
    public List<House> search(String keyword, String type, BigDecimal minPrice, BigDecimal maxPrice) {
        List<House> houses = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM house WHERE status = 1");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (title LIKE ? OR address LIKE ? OR description LIKE ?)");
            String likeKeyword = "%" + keyword.trim() + "%";
            params.add(likeKeyword);
            params.add(likeKeyword);
            params.add(likeKeyword);
        }
        if (type != null && !type.trim().isEmpty()) {
            sql.append(" AND type = ?");
            params.add(type);
        }
        if (minPrice != null) {
            sql.append(" AND price >= ?");
            params.add(minPrice);
        }
        if (maxPrice != null) {
            sql.append(" AND price <= ?");
            params.add(maxPrice);
        }
        sql.append(" ORDER BY create_time DESC");

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql.toString());
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) {
                    pstmt.setString(i + 1, (String) param);
                } else if (param instanceof BigDecimal) {
                    pstmt.setBigDecimal(i + 1, (BigDecimal) param);
                }
            }
            rs = pstmt.executeQuery();
            while (rs.next()) {
                houses.add(mapResultSetToHouse(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return houses;
    }

    /**
     * 根据用户ID查询房源
     */
    public List<House> findByUserId(int userId) {
        List<House> houses = new ArrayList<>();
        String sql = "SELECT * FROM house WHERE user_id = ? ORDER BY create_time DESC";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                houses.add(mapResultSetToHouse(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return houses;
    }

    /**
     * 更新房源状态
     */
    public boolean updateStatus(int id, int status) {
        String sql = "UPDATE house SET status = ? WHERE id = ?";
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, status);
            pstmt.setInt(2, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt);
        }
        return false;
    }

    /**
     * 统计房源数量
     */
    public int count() {
        String sql = "SELECT COUNT(*) FROM house";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return 0;
    }

    /**
     * 将ResultSet映射为House对象
     */
    private House mapResultSetToHouse(ResultSet rs) throws SQLException {
        House house = new House();
        house.setId(rs.getInt("id"));
        house.setTitle(rs.getString("title"));
        house.setAddress(rs.getString("address"));
        house.setPrice(rs.getBigDecimal("price"));
        house.setArea(rs.getDouble("area"));
        house.setRooms(rs.getInt("rooms"));
        house.setHalls(rs.getInt("halls"));
        house.setBathrooms(rs.getInt("bathrooms"));
        house.setFloor(rs.getString("floor"));
        house.setOrientation(rs.getString("orientation"));
        house.setDecoration(rs.getString("decoration"));
        house.setType(rs.getString("type"));
        house.setDescription(rs.getString("description"));
        house.setImage(rs.getString("image"));
        house.setStatus(rs.getInt("status"));
        house.setCreateTime(rs.getTimestamp("create_time"));
        house.setUserId(rs.getInt("user_id"));
        return house;
    }
}
