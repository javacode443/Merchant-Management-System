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


import com.cl.dao.NianjiantongdaoDao;
import com.cl.entity.NianjiantongdaoEntity;
import com.cl.service.NianjiantongdaoService;
import com.cl.entity.view.NianjiantongdaoView;

@Service("nianjiantongdaoService")
public class NianjiantongdaoServiceImpl extends ServiceImpl<NianjiantongdaoDao, NianjiantongdaoEntity> implements NianjiantongdaoService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<NianjiantongdaoEntity> page = this.selectPage(
                new Query<NianjiantongdaoEntity>(params).getPage(),
                new EntityWrapper<NianjiantongdaoEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<NianjiantongdaoEntity> wrapper) {
		  Page<NianjiantongdaoView> page =new Query<NianjiantongdaoView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<NianjiantongdaoView> selectListView(Wrapper<NianjiantongdaoEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public NianjiantongdaoView selectView(Wrapper<NianjiantongdaoEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
