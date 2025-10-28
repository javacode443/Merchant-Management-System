package com.cl.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.cl.utils.PageUtils;
import com.cl.utils.Query;


import com.cl.dao.NianshentixingDao;
import com.cl.entity.NianshentixingEntity;
import com.cl.service.NianshentixingService;
import com.cl.entity.view.NianshentixingView;

@Service("nianshentixingService")
public class NianshentixingServiceImpl extends ServiceImpl<NianshentixingDao, NianshentixingEntity> implements NianshentixingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<NianshentixingEntity> page = this.selectPage(
                new Query<NianshentixingEntity>(params).getPage(),
                new EntityWrapper<NianshentixingEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<NianshentixingEntity> wrapper) {
		  Page<NianshentixingView> page =new Query<NianshentixingView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<NianshentixingView> selectListView(Wrapper<NianshentixingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public NianshentixingView selectView(Wrapper<NianshentixingEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
