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

import com.cl.entity.NianshentixingEntity;
import com.cl.entity.view.NianshentixingView;

import com.cl.service.NianshentixingService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 年审提醒
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
@RestController
@RequestMapping("/nianshentixing")
public class NianshentixingController {
    @Autowired
    private NianshentixingService nianshentixingService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,NianshentixingEntity nianshentixing,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("shangjia")) {
			nianshentixing.setGongsimingcheng((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<NianshentixingEntity> ew = new EntityWrapper<NianshentixingEntity>();

		PageUtils page = nianshentixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, nianshentixing), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,NianshentixingEntity nianshentixing, 
		HttpServletRequest request){
        EntityWrapper<NianshentixingEntity> ew = new EntityWrapper<NianshentixingEntity>();

		PageUtils page = nianshentixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, nianshentixing), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( NianshentixingEntity nianshentixing){
       	EntityWrapper<NianshentixingEntity> ew = new EntityWrapper<NianshentixingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( nianshentixing, "nianshentixing")); 
        return R.ok().put("data", nianshentixingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(NianshentixingEntity nianshentixing){
        EntityWrapper< NianshentixingEntity> ew = new EntityWrapper< NianshentixingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( nianshentixing, "nianshentixing")); 
		NianshentixingView nianshentixingView =  nianshentixingService.selectView(ew);
		return R.ok("查询年审提醒成功").put("data", nianshentixingView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        NianshentixingEntity nianshentixing = nianshentixingService.selectById(id);
		nianshentixing = nianshentixingService.selectView(new EntityWrapper<NianshentixingEntity>().eq("id", id));
        return R.ok().put("data", nianshentixing);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        NianshentixingEntity nianshentixing = nianshentixingService.selectById(id);
		nianshentixing = nianshentixingService.selectView(new EntityWrapper<NianshentixingEntity>().eq("id", id));
        return R.ok().put("data", nianshentixing);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody NianshentixingEntity nianshentixing, HttpServletRequest request){
    	nianshentixing.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(nianshentixing);
        nianshentixingService.insert(nianshentixing);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody NianshentixingEntity nianshentixing, HttpServletRequest request){
    	nianshentixing.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(nianshentixing);
        nianshentixingService.insert(nianshentixing);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody NianshentixingEntity nianshentixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(nianshentixing);
        nianshentixingService.updateById(nianshentixing);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        nianshentixingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
