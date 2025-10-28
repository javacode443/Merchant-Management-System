package com.cl.dao;

import com.cl.entity.XukezhengshenpiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.XukezhengshenpiView;


/**
 * 许可证审批
 * 
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
public interface XukezhengshenpiDao extends BaseMapper<XukezhengshenpiEntity> {
	
	List<XukezhengshenpiView> selectListView(@Param("ew") Wrapper<XukezhengshenpiEntity> wrapper);

	List<XukezhengshenpiView> selectListView(Pagination page,@Param("ew") Wrapper<XukezhengshenpiEntity> wrapper);
	
	XukezhengshenpiView selectView(@Param("ew") Wrapper<XukezhengshenpiEntity> wrapper);
	

}
