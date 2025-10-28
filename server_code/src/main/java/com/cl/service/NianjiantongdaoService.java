package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.NianjiantongdaoEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.NianjiantongdaoView;


/**
 * 年检通道
 *
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
public interface NianjiantongdaoService extends IService<NianjiantongdaoEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<NianjiantongdaoView> selectListView(Wrapper<NianjiantongdaoEntity> wrapper);
   	
   	NianjiantongdaoView selectView(@Param("ew") Wrapper<NianjiantongdaoEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<NianjiantongdaoEntity> wrapper);
   	

}

