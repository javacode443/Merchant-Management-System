package com.cl.dao;

import com.cl.entity.NianshentixingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.NianshentixingView;


/**
 * 年审提醒
 * 
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
public interface NianshentixingDao extends BaseMapper<NianshentixingEntity> {
	
	List<NianshentixingView> selectListView(@Param("ew") Wrapper<NianshentixingEntity> wrapper);

	List<NianshentixingView> selectListView(Pagination page,@Param("ew") Wrapper<NianshentixingEntity> wrapper);
	
	NianshentixingView selectView(@Param("ew") Wrapper<NianshentixingEntity> wrapper);
	

}
