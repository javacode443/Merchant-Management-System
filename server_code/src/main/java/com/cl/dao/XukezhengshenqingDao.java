package com.cl.dao;

import com.cl.entity.XukezhengshenqingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.XukezhengshenqingView;


/**
 * 许可证申请
 * 
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
public interface XukezhengshenqingDao extends BaseMapper<XukezhengshenqingEntity> {
	
	List<XukezhengshenqingView> selectListView(@Param("ew") Wrapper<XukezhengshenqingEntity> wrapper);

	List<XukezhengshenqingView> selectListView(Pagination page,@Param("ew") Wrapper<XukezhengshenqingEntity> wrapper);
	
	XukezhengshenqingView selectView(@Param("ew") Wrapper<XukezhengshenqingEntity> wrapper);
	

}
