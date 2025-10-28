package com.cl.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.cl.utils.ValidatorUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.cl.annotation.IgnoreAuth;

import com.cl.entity.XukezhengshenpiEntity;
import com.cl.entity.view.XukezhengshenpiView;

import com.cl.service.XukezhengshenpiService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 许可证审批
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
@RestController
@RequestMapping("/xukezhengshenpi")
public class XukezhengshenpiController {
    @Autowired
    private XukezhengshenpiService xukezhengshenpiService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,XukezhengshenpiEntity xukezhengshenpi,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("shangjia")) {
			xukezhengshenpi.setGongsimingcheng((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<XukezhengshenpiEntity> ew = new EntityWrapper<XukezhengshenpiEntity>();

		PageUtils page = xukezhengshenpiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, xukezhengshenpi), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,XukezhengshenpiEntity xukezhengshenpi, 
		HttpServletRequest request){
        EntityWrapper<XukezhengshenpiEntity> ew = new EntityWrapper<XukezhengshenpiEntity>();

		PageUtils page = xukezhengshenpiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, xukezhengshenpi), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( XukezhengshenpiEntity xukezhengshenpi){
       	EntityWrapper<XukezhengshenpiEntity> ew = new EntityWrapper<XukezhengshenpiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( xukezhengshenpi, "xukezhengshenpi")); 
        return R.ok().put("data", xukezhengshenpiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(XukezhengshenpiEntity xukezhengshenpi){
        EntityWrapper< XukezhengshenpiEntity> ew = new EntityWrapper< XukezhengshenpiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( xukezhengshenpi, "xukezhengshenpi")); 
		XukezhengshenpiView xukezhengshenpiView =  xukezhengshenpiService.selectView(ew);
		return R.ok("查询许可证审批成功").put("data", xukezhengshenpiView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        XukezhengshenpiEntity xukezhengshenpi = xukezhengshenpiService.selectById(id);
		xukezhengshenpi = xukezhengshenpiService.selectView(new EntityWrapper<XukezhengshenpiEntity>().eq("id", id));
        return R.ok().put("data", xukezhengshenpi);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        XukezhengshenpiEntity xukezhengshenpi = xukezhengshenpiService.selectById(id);
		xukezhengshenpi = xukezhengshenpiService.selectView(new EntityWrapper<XukezhengshenpiEntity>().eq("id", id));
        return R.ok().put("data", xukezhengshenpi);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody XukezhengshenpiEntity xukezhengshenpi, HttpServletRequest request){
    	xukezhengshenpi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(xukezhengshenpi);
        xukezhengshenpiService.insert(xukezhengshenpi);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody XukezhengshenpiEntity xukezhengshenpi, HttpServletRequest request){
    	xukezhengshenpi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(xukezhengshenpi);
        xukezhengshenpiService.insert(xukezhengshenpi);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody XukezhengshenpiEntity xukezhengshenpi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(xukezhengshenpi);
        xukezhengshenpiService.updateById(xukezhengshenpi);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        xukezhengshenpiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
