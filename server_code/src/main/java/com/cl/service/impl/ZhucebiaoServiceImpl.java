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


import com.cl.dao.ZhucebiaoDao;
import com.cl.entity.ZhucebiaoEntity;
import com.cl.service.ZhucebiaoService;
import com.cl.entity.view.ZhucebiaoView;

@Service("zhucebiaoService")
public class ZhucebiaoServiceImpl extends ServiceImpl<ZhucebiaoDao, ZhucebiaoEntity> implements ZhucebiaoService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ZhucebiaoEntity> page = this.selectPage(
                new Query<ZhucebiaoEntity>(params).getPage(),
                new EntityWrapper<ZhucebiaoEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ZhucebiaoEntity> wrapper) {
		  Page<ZhucebiaoView> page =new Query<ZhucebiaoView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<ZhucebiaoView> selectListView(Wrapper<ZhucebiaoEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ZhucebiaoView selectView(Wrapper<ZhucebiaoEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
