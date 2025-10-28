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

import com.cl.entity.XukezhengshenqingEntity;
import com.cl.entity.view.XukezhengshenqingView;

import com.cl.service.XukezhengshenqingService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 许可证申请
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
@RestController
@RequestMapping("/xukezhengshenqing")
public class XukezhengshenqingController {
    @Autowired
    private XukezhengshenqingService xukezhengshenqingService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,XukezhengshenqingEntity xukezhengshenqing,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("shangjia")) {
			xukezhengshenqing.setGongsimingcheng((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<XukezhengshenqingEntity> ew = new EntityWrapper<XukezhengshenqingEntity>();

		PageUtils page = xukezhengshenqingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, xukezhengshenqing), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,XukezhengshenqingEntity xukezhengshenqing, 
		HttpServletRequest request){
        EntityWrapper<XukezhengshenqingEntity> ew = new EntityWrapper<XukezhengshenqingEntity>();

		PageUtils page = xukezhengshenqingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, xukezhengshenqing), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( XukezhengshenqingEntity xukezhengshenqing){
       	EntityWrapper<XukezhengshenqingEntity> ew = new EntityWrapper<XukezhengshenqingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( xukezhengshenqing, "xukezhengshenqing")); 
        return R.ok().put("data", xukezhengshenqingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(XukezhengshenqingEntity xukezhengshenqing){
        EntityWrapper< XukezhengshenqingEntity> ew = new EntityWrapper< XukezhengshenqingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( xukezhengshenqing, "xukezhengshenqing")); 
		XukezhengshenqingView xukezhengshenqingView =  xukezhengshenqingService.selectView(ew);
		return R.ok("查询许可证申请成功").put("data", xukezhengshenqingView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        XukezhengshenqingEntity xukezhengshenqing = xukezhengshenqingService.selectById(id);
		xukezhengshenqing = xukezhengshenqingService.selectView(new EntityWrapper<XukezhengshenqingEntity>().eq("id", id));
        return R.ok().put("data", xukezhengshenqing);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        XukezhengshenqingEntity xukezhengshenqing = xukezhengshenqingService.selectById(id);
		xukezhengshenqing = xukezhengshenqingService.selectView(new EntityWrapper<XukezhengshenqingEntity>().eq("id", id));
        return R.ok().put("data", xukezhengshenqing);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody XukezhengshenqingEntity xukezhengshenqing, HttpServletRequest request){
    	xukezhengshenqing.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(xukezhengshenqing);
        xukezhengshenqingService.insert(xukezhengshenqing);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody XukezhengshenqingEntity xukezhengshenqing, HttpServletRequest request){
    	xukezhengshenqing.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(xukezhengshenqing);
        xukezhengshenqingService.insert(xukezhengshenqing);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody XukezhengshenqingEntity xukezhengshenqing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(xukezhengshenqing);
        xukezhengshenqingService.updateById(xukezhengshenqing);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        xukezhengshenqingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
