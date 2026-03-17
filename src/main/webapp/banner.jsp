<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<div class="banner-container mb-3" style="width: 100%; max-width: 400px; margin-left: 250px; overflow: hidden;">
    <img src="<%=request.getContextPath()%>/uploads/profiles/banner.png" 
         alt="Banner" 
         style="width: 100%; height: auto; display: block;"
         onerror="this.src='<%=request.getContextPath()%>/uploads/profiles/banner.jpeg'">
</div>
