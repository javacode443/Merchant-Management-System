package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.XukezhengshenqingEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.XukezhengshenqingView;


/**
 * 许可证申请
 *
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
public interface XukezhengshenqingService extends IService<XukezhengshenqingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<XukezhengshenqingView> selectListView(Wrapper<XukezhengshenqingEntity> wrapper);
   	
   	XukezhengshenqingView selectView(@Param("ew") Wrapper<XukezhengshenqingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<XukezhengshenqingEntity> wrapper);
   	

}

