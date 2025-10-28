package com.cl.dao;

import com.cl.entity.NianjiantongdaoEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.NianjiantongdaoView;


/**
 * 年检通道
 * 
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
public interface NianjiantongdaoDao extends BaseMapper<NianjiantongdaoEntity> {
	
	List<NianjiantongdaoView> selectListView(@Param("ew") Wrapper<NianjiantongdaoEntity> wrapper);

	List<NianjiantongdaoView> selectListView(Pagination page,@Param("ew") Wrapper<NianjiantongdaoEntity> wrapper);
	
	NianjiantongdaoView selectView(@Param("ew") Wrapper<NianjiantongdaoEntity> wrapper);
	

}
