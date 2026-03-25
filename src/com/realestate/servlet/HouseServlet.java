package com.realestate.servlet;

import com.realestate.dao.HouseDao;
import com.realestate.entity.House;
import com.realestate.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

/**
 * 房源Servlet - 处理房源的增删改查请求
 */
@WebServlet("/house")
public class HouseServlet extends HttpServlet {
    private HouseDao houseDao = new HouseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                list(request, response);
                break;
            case "detail":
                detail(request, response);
                break;
            case "add":
                add(request, response);
                break;
            case "edit":
                edit(request, response);
                break;
            case "update":
                update(request, response);
                break;
            case "delete":
                delete(request, response);
                break;
            case "search":
                search(request, response);
                break;
            case "myHouses":
                myHouses(request, response);
                break;
            case "toggleStatus":
                toggleStatus(request, response);
                break;
            default:
                list(request, response);
        }
    }

    /**
     * 房源列表
     */
    private void list(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String type = request.getParameter("type");
        List<House> houses;
        if (type != null && !type.isEmpty()) {
            houses = houseDao.findByType(type);
            request.setAttribute("currentType", type);
        } else {
            houses = houseDao.findActive();
        }
        request.setAttribute("houses", houses);
        request.getRequestDispatcher("house_list.jsp").forward(request, response);
    }

    /**
     * 房源详情
     */
    private void detail(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            int id = Integer.parseInt(idStr);
            House house = houseDao.findById(id);
            request.setAttribute("house", house);
        }
        request.getRequestDispatcher("house_detail.jsp").forward(request, response);
    }

    /**
     * 添加房源
     */
    private void add(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        House house = buildHouseFromRequest(request);
        house.setUserId(user.getId());
        house.setStatus(1);

        if (houseDao.add(house)) {
            request.setAttribute("success", "房源添加成功");
            response.sendRedirect("house?action=myHouses");
        } else {
            request.setAttribute("error", "房源添加失败");
            request.getRequestDispatcher("house_add.jsp").forward(request, response);
        }
    }

    /**
     * 编辑房源页面
     */
    private void edit(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            int id = Integer.parseInt(idStr);
            House house = houseDao.findById(id);
            
            // 验证权限：只有房源所有者或管理员可以编辑
            User user = (User) session.getAttribute("user");
            if (house != null && (house.getUserId() == user.getId() || user.getRole() == 1)) {
                request.setAttribute("house", house);
                request.getRequestDispatcher("house_edit.jsp").forward(request, response);
                return;
            }
        }
        response.sendRedirect("house?action=list");
    }

    /**
     * 更新房源
     */
    private void update(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            int id = Integer.parseInt(idStr);
            House existingHouse = houseDao.findById(id);
            
            User user = (User) session.getAttribute("user");
            if (existingHouse != null && (existingHouse.getUserId() == user.getId() || user.getRole() == 1)) {
                House house = buildHouseFromRequest(request);
                house.setId(id);
                house.setUserId(existingHouse.getUserId());
                
                String statusStr = request.getParameter("status");
                house.setStatus(statusStr != null ? Integer.parseInt(statusStr) : existingHouse.getStatus());

                if (houseDao.update(house)) {
                    request.setAttribute("success", "房源更新成功");
                } else {
                    request.setAttribute("error", "房源更新失败");
                }
            }
        }
        response.sendRedirect("house?action=myHouses");
    }

    /**
     * 删除房源
     */
    private void delete(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            int id = Integer.parseInt(idStr);
            House house = houseDao.findById(id);
            
            User user = (User) session.getAttribute("user");
            if (house != null && (house.getUserId() == user.getId() || user.getRole() == 1)) {
                houseDao.delete(id);
            }
        }
        response.sendRedirect("house?action=myHouses");
    }

    /**
     * 搜索房源
     */
    private void search(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        String type = request.getParameter("type");
        String minPriceStr = request.getParameter("minPrice");
        String maxPriceStr = request.getParameter("maxPrice");

        BigDecimal minPrice = null;
        BigDecimal maxPrice = null;
        try {
            if (minPriceStr != null && !minPriceStr.isEmpty()) {
                minPrice = new BigDecimal(minPriceStr);
            }
            if (maxPriceStr != null && !maxPriceStr.isEmpty()) {
                maxPrice = new BigDecimal(maxPriceStr);
            }
        } catch (NumberFormatException e) {
            // 忽略无效的价格输入
        }

        List<House> houses = houseDao.search(keyword, type, minPrice, maxPrice);
        request.setAttribute("houses", houses);
        request.setAttribute("keyword", keyword);
        request.setAttribute("currentType", type);
        request.setAttribute("minPrice", minPriceStr);
        request.setAttribute("maxPrice", maxPriceStr);
        request.getRequestDispatcher("house_list.jsp").forward(request, response);
    }

    /**
     * 我的房源
     */
    private void myHouses(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        List<House> houses;
        
        // 管理员可以看到所有房源
        if (user.getRole() == 1) {
            houses = houseDao.findAll();
        } else {
            houses = houseDao.findByUserId(user.getId());
        }
        
        request.setAttribute("houses", houses);
        request.setAttribute("isMyHouses", true);
        request.getRequestDispatcher("my_houses.jsp").forward(request, response);
    }

    /**
     * 切换房源状态（上架/下架）
     */
    private void toggleStatus(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            int id = Integer.parseInt(idStr);
            House house = houseDao.findById(id);
            
            User user = (User) session.getAttribute("user");
            if (house != null && (house.getUserId() == user.getId() || user.getRole() == 1)) {
                int newStatus = house.getStatus() == 1 ? 0 : 1;
                houseDao.updateStatus(id, newStatus);
            }
        }
        response.sendRedirect("house?action=myHouses");
    }

    /**
     * 从请求中构建House对象
     */
    private House buildHouseFromRequest(HttpServletRequest request) {
        House house = new House();
        house.setTitle(request.getParameter("title"));
        house.setAddress(request.getParameter("address"));
        
        String priceStr = request.getParameter("price");
        if (priceStr != null && !priceStr.isEmpty()) {
            house.setPrice(new BigDecimal(priceStr));
        }
        
        String areaStr = request.getParameter("area");
        if (areaStr != null && !areaStr.isEmpty()) {
            house.setArea(Double.parseDouble(areaStr));
        }
        
        String roomsStr = request.getParameter("rooms");
        if (roomsStr != null && !roomsStr.isEmpty()) {
            house.setRooms(Integer.parseInt(roomsStr));
        }
        
        String hallsStr = request.getParameter("halls");
        if (hallsStr != null && !hallsStr.isEmpty()) {
            house.setHalls(Integer.parseInt(hallsStr));
        }
        
        String bathroomsStr = request.getParameter("bathrooms");
        if (bathroomsStr != null && !bathroomsStr.isEmpty()) {
            house.setBathrooms(Integer.parseInt(bathroomsStr));
        }
        
        house.setFloor(request.getParameter("floor"));
        house.setOrientation(request.getParameter("orientation"));
        house.setDecoration(request.getParameter("decoration"));
        house.setType(request.getParameter("type"));
        house.setDescription(request.getParameter("description"));
        house.setImage(request.getParameter("image"));
        
        return house;
    }
}
