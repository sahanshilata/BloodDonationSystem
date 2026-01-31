package com.blooddonation.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.blooddonation.model.Donor;
import util.DBConnection;

public class DonorDAO {

    // ===== Add donor to database =====
    public static boolean addDonor(Donor donor) {
        boolean status = false;
        String sql = "INSERT INTO donors(name, blood_group, age, gender, city, weight, height, phone, email, disease) "
                   + "VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, donor.getName());
            ps.setString(2, donor.getBloodGroup());
            ps.setInt(3, donor.getAge());
            ps.setString(4, donor.getGender());
            ps.setString(5, donor.getCity());
            ps.setDouble(6, donor.getWeight());
            ps.setDouble(7, donor.getHeight());
            ps.setString(8, donor.getPhone());
            ps.setString(9, donor.getEmail());
            ps.setString(10, donor.getDisease());

            int rows = ps.executeUpdate();
            if (rows > 0) status = true;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }

    // ===== Update donor in database =====
    public static boolean updateDonor(Donor donor) {
        boolean status = false;
        String sql = "UPDATE donors SET name=?, blood_group=?, age=?, gender=?, city=?, weight=?, height=?, phone=?, email=?, disease=? "
                   + "WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, donor.getName());
            ps.setString(2, donor.getBloodGroup());
            ps.setInt(3, donor.getAge());
            ps.setString(4, donor.getGender());
            ps.setString(5, donor.getCity());
            ps.setDouble(6, donor.getWeight());
            ps.setDouble(7, donor.getHeight());
            ps.setString(8, donor.getPhone());
            ps.setString(9, donor.getEmail());
            ps.setString(10, donor.getDisease());
            ps.setInt(11, donor.getId());

            int rows = ps.executeUpdate();
            if (rows > 0) status = true;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }

    // ===== Fetch all donors =====
    public static List<Donor> getAllDonors() {
        List<Donor> list = new ArrayList<>();
        String sql = "SELECT * FROM donors";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Donor d = new Donor();
                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setBloodGroup(rs.getString("blood_group"));
                d.setAge(rs.getInt("age"));
                d.setGender(rs.getString("gender"));
                d.setCity(rs.getString("city"));
                d.setWeight(rs.getDouble("weight"));
                d.setHeight(rs.getDouble("height"));
                d.setPhone(rs.getString("phone"));
                d.setEmail(rs.getString("email"));
                d.setDisease(rs.getString("disease"));
                list.add(d);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    // ===== Delete donor by ID =====
    public static boolean deleteDonor(int id) {
        boolean status = false;
        String sql = "DELETE FROM donors WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            int rows = ps.executeUpdate();
            if (rows > 0) status = true;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }

    // ===== Get donors by page (simple pagination) =====
    public static List<Donor> getDonorsByPage(int offset, int limit) {
        List<Donor> list = new ArrayList<>();
        String sql = "SELECT * FROM donors LIMIT ? OFFSET ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, limit);
            ps.setInt(2, offset);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Donor d = new Donor();
                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setBloodGroup(rs.getString("blood_group"));
                d.setPhone(rs.getString("phone"));
                d.setEmail(rs.getString("email"));
                d.setCity(rs.getString("city"));
                list.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ===== Get total donor count =====
    public static int getTotalDonorCount() {
        String sql = "SELECT COUNT(*) FROM donors";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // ===== Get donors by page with server-side search =====
    public static List<Donor> getDonorsByPageAndSearch(int offset, int recordsPerPage, String search) {
        List<Donor> list = new ArrayList<>();

        String sql = "SELECT * FROM donors " +
                     "WHERE name LIKE ? OR city LIKE ? OR blood_group LIKE ? " +
                     "LIMIT ?, ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            String keyword = "%" + search + "%";

            ps.setString(1, keyword);
            ps.setString(2, keyword);
            ps.setString(3, keyword);
            ps.setInt(4, offset);
            ps.setInt(5, recordsPerPage);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Donor d = new Donor();
                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setBloodGroup(rs.getString("blood_group"));
                d.setPhone(rs.getString("phone"));
                d.setEmail(rs.getString("email"));
                d.setCity(rs.getString("city"));
                list.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ===== Get total count for search results =====
    public static int getSearchCount(String search) {
        int count = 0;

        String sql = "SELECT COUNT(*) FROM donors " +
                     "WHERE name LIKE ? OR city LIKE ? OR blood_group LIKE ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            String keyword = "%" + search + "%";

            ps.setString(1, keyword);
            ps.setString(2, keyword);
            ps.setString(3, keyword);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }
}
