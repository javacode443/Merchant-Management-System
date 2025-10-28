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

import com.cl.entity.NianjiantongdaoEntity;
import com.cl.entity.view.NianjiantongdaoView;

import com.cl.service.NianjiantongdaoService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;
import com.cl.service.StoreupService;
import com.cl.entity.StoreupEntity;

/**
 * 年检通道
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
@RestController
@RequestMapping("/nianjiantongdao")
public class NianjiantongdaoController {
    @Autowired
    private NianjiantongdaoService nianjiantongdaoService;

    @Autowired
    private StoreupService storeupService;


    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,NianjiantongdaoEntity nianjiantongdao,
		HttpServletRequest request){
        EntityWrapper<NianjiantongdaoEntity> ew = new EntityWrapper<NianjiantongdaoEntity>();

		PageUtils page = nianjiantongdaoService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, nianjiantongdao), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,NianjiantongdaoEntity nianjiantongdao, 
		HttpServletRequest request){
        EntityWrapper<NianjiantongdaoEntity> ew = new EntityWrapper<NianjiantongdaoEntity>();

		PageUtils page = nianjiantongdaoService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, nianjiantongdao), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( NianjiantongdaoEntity nianjiantongdao){
       	EntityWrapper<NianjiantongdaoEntity> ew = new EntityWrapper<NianjiantongdaoEntity>();
      	ew.allEq(MPUtil.allEQMapPre( nianjiantongdao, "nianjiantongdao")); 
        return R.ok().put("data", nianjiantongdaoService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(NianjiantongdaoEntity nianjiantongdao){
        EntityWrapper< NianjiantongdaoEntity> ew = new EntityWrapper< NianjiantongdaoEntity>();
 		ew.allEq(MPUtil.allEQMapPre( nianjiantongdao, "nianjiantongdao")); 
		NianjiantongdaoView nianjiantongdaoView =  nianjiantongdaoService.selectView(ew);
		return R.ok("查询年检通道成功").put("data", nianjiantongdaoView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        NianjiantongdaoEntity nianjiantongdao = nianjiantongdaoService.selectById(id);
		nianjiantongdao = nianjiantongdaoService.selectView(new EntityWrapper<NianjiantongdaoEntity>().eq("id", id));
        return R.ok().put("data", nianjiantongdao);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        NianjiantongdaoEntity nianjiantongdao = nianjiantongdaoService.selectById(id);
		nianjiantongdao = nianjiantongdaoService.selectView(new EntityWrapper<NianjiantongdaoEntity>().eq("id", id));
        return R.ok().put("data", nianjiantongdao);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody NianjiantongdaoEntity nianjiantongdao, HttpServletRequest request){
    	nianjiantongdao.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(nianjiantongdao);
        nianjiantongdaoService.insert(nianjiantongdao);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody NianjiantongdaoEntity nianjiantongdao, HttpServletRequest request){
    	nianjiantongdao.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(nianjiantongdao);
        nianjiantongdaoService.insert(nianjiantongdao);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody NianjiantongdaoEntity nianjiantongdao, HttpServletRequest request){
        //ValidatorUtils.validateEntity(nianjiantongdao);
        nianjiantongdaoService.updateById(nianjiantongdao);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        nianjiantongdaoService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
