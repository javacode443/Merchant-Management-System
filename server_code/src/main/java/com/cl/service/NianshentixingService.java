package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.NianshentixingEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.NianshentixingView;


/**
 * 年审提醒
 *
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
public interface NianshentixingService extends IService<NianshentixingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<NianshentixingView> selectListView(Wrapper<NianshentixingEntity> wrapper);
   	
   	NianshentixingView selectView(@Param("ew") Wrapper<NianshentixingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<NianshentixingEntity> wrapper);
   	

}

