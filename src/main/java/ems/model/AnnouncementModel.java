package ems.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletContext;

import ems.entity.Announcement;

public class AnnouncementModel {
	
	public List<Announcement> findByRecipient(ServletContext context, int recipientId) {
		List<Announcement> list = new ArrayList<>();
		
		try {
			Class.forName("org.sqlite.JDBC");
			Connection conn = DriverManager.getConnection("jdbc:sqlite:" + context.getRealPath("WEB-INF/ems.db"));
			
			String sql = "SELECT a.*, s.name as sender_name, r.name as recipient_name " +
			             "FROM announcements a " +
			             "LEFT JOIN employee s ON a.sender_id = s.emp_id " +
			             "LEFT JOIN employee r ON a.recipient_id = r.emp_id " +
			             "WHERE a.recipient_id = ? " +
			             "ORDER BY a.created_at DESC";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setInt(1, recipientId);
			ResultSet rs = stmt.executeQuery();
			
			while(rs.next()) {
				Announcement announcement = new Announcement();
				announcement.setAnnouncementId(rs.getInt("announcement_id"));
				announcement.setSenderId(rs.getInt("sender_id"));
				announcement.setSenderName(rs.getString("sender_name"));
				announcement.setRecipientId(rs.getInt("recipient_id"));
				announcement.setRecipientName(rs.getString("recipient_name"));
				announcement.setTitle(rs.getString("title"));
				announcement.setContent(rs.getString("content"));
				announcement.setCreatedAt(rs.getString("created_at"));
				list.add(announcement);
			}
			conn.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	public Announcement findById(ServletContext context, int announcementId) {
		
		try {
			Class.forName("org.sqlite.JDBC");
			Connection conn = DriverManager.getConnection("jdbc:sqlite:" + context.getRealPath("WEB-INF/ems.db"));
			
			String sql = "SELECT a.*, s.name as sender_name, r.name as recipient_name " +
			             "FROM announcements a " +
			             "LEFT JOIN employee s ON a.sender_id = s.emp_id " +
			             "LEFT JOIN employee r ON a.recipient_id = r.emp_id " +
			             "WHERE a.announcement_id = ?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setInt(1, announcementId);
			
			ResultSet rs = stmt.executeQuery();
			
			if(rs.next()) {
				Announcement announcement = new Announcement();
				announcement.setAnnouncementId(rs.getInt("announcement_id"));
				announcement.setSenderId(rs.getInt("sender_id"));
				announcement.setSenderName(rs.getString("sender_name"));
				announcement.setRecipientId(rs.getInt("recipient_id"));
				announcement.setRecipientName(rs.getString("recipient_name"));
				announcement.setTitle(rs.getString("title"));
				announcement.setContent(rs.getString("content"));
				announcement.setCreatedAt(rs.getString("created_at"));
				
				conn.close();
				return announcement;
			}
			conn.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return null;
	}
	
	public void insert(ServletContext context, Announcement announcement) {
		
		try {
			Class.forName("org.sqlite.JDBC");
			Connection conn = DriverManager.getConnection("jdbc:sqlite:" + context.getRealPath("WEB-INF/ems.db"));
			
			String sql = "insert into announcements(sender_id, recipient_id, title, content) values(?, ?, ?, ?)";
			PreparedStatement stmt = conn.prepareStatement(sql);
			
			stmt.setInt(1, announcement.getSenderId());
			stmt.setInt(2, announcement.getRecipientId());
			stmt.setString(3, announcement.getTitle());
			stmt.setString(4, announcement.getContent());
			
			stmt.executeUpdate();
			conn.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
}