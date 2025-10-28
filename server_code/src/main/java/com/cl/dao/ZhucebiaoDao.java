package com.cl.dao;

import com.cl.entity.ZhucebiaoEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.ZhucebiaoView;


/**
 * 注册表
 * 
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
public interface ZhucebiaoDao extends BaseMapper<ZhucebiaoEntity> {
	
	List<ZhucebiaoView> selectListView(@Param("ew") Wrapper<ZhucebiaoEntity> wrapper);

	List<ZhucebiaoView> selectListView(Pagination page,@Param("ew") Wrapper<ZhucebiaoEntity> wrapper);
	
	ZhucebiaoView selectView(@Param("ew") Wrapper<ZhucebiaoEntity> wrapper);
	

}
