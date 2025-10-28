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


import com.cl.dao.XukezhengshenqingDao;
import com.cl.entity.XukezhengshenqingEntity;
import com.cl.service.XukezhengshenqingService;
import com.cl.entity.view.XukezhengshenqingView;

@Service("xukezhengshenqingService")
public class XukezhengshenqingServiceImpl extends ServiceImpl<XukezhengshenqingDao, XukezhengshenqingEntity> implements XukezhengshenqingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<XukezhengshenqingEntity> page = this.selectPage(
                new Query<XukezhengshenqingEntity>(params).getPage(),
                new EntityWrapper<XukezhengshenqingEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<XukezhengshenqingEntity> wrapper) {
		  Page<XukezhengshenqingView> page =new Query<XukezhengshenqingView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<XukezhengshenqingView> selectListView(Wrapper<XukezhengshenqingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public XukezhengshenqingView selectView(Wrapper<XukezhengshenqingEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
