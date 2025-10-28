package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.ZhucebiaoEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.ZhucebiaoView;


/**
 * 注册表
 *
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
public interface ZhucebiaoService extends IService<ZhucebiaoEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ZhucebiaoView> selectListView(Wrapper<ZhucebiaoEntity> wrapper);
   	
   	ZhucebiaoView selectView(@Param("ew") Wrapper<ZhucebiaoEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<ZhucebiaoEntity> wrapper);
   	

}

