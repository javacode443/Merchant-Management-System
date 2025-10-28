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


import com.cl.dao.XukezhengshenpiDao;
import com.cl.entity.XukezhengshenpiEntity;
import com.cl.service.XukezhengshenpiService;
import com.cl.entity.view.XukezhengshenpiView;

@Service("xukezhengshenpiService")
public class XukezhengshenpiServiceImpl extends ServiceImpl<XukezhengshenpiDao, XukezhengshenpiEntity> implements XukezhengshenpiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<XukezhengshenpiEntity> page = this.selectPage(
                new Query<XukezhengshenpiEntity>(params).getPage(),
                new EntityWrapper<XukezhengshenpiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<XukezhengshenpiEntity> wrapper) {
		  Page<XukezhengshenpiView> page =new Query<XukezhengshenpiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<XukezhengshenpiView> selectListView(Wrapper<XukezhengshenpiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public XukezhengshenpiView selectView(Wrapper<XukezhengshenpiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
