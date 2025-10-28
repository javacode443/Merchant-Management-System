package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.XukezhengshenpiEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.XukezhengshenpiView;


/**
 * 许可证审批
 *
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
public interface XukezhengshenpiService extends IService<XukezhengshenpiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<XukezhengshenpiView> selectListView(Wrapper<XukezhengshenpiEntity> wrapper);
   	
   	XukezhengshenpiView selectView(@Param("ew") Wrapper<XukezhengshenpiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<XukezhengshenpiEntity> wrapper);
   	

}

