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

import com.cl.entity.ZhucebiaoEntity;
import com.cl.entity.view.ZhucebiaoView;

import com.cl.service.ZhucebiaoService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;
import com.cl.service.StoreupService;
import com.cl.entity.StoreupEntity;

/**
 * 注册表
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-02 21:43:33
 */
@RestController
@RequestMapping("/zhucebiao")
public class ZhucebiaoController {
    @Autowired
    private ZhucebiaoService zhucebiaoService;

    @Autowired
    private StoreupService storeupService;


    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,ZhucebiaoEntity zhucebiao,
		HttpServletRequest request){
        EntityWrapper<ZhucebiaoEntity> ew = new EntityWrapper<ZhucebiaoEntity>();

		PageUtils page = zhucebiaoService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, zhucebiao), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,ZhucebiaoEntity zhucebiao, 
		HttpServletRequest request){
        EntityWrapper<ZhucebiaoEntity> ew = new EntityWrapper<ZhucebiaoEntity>();

		PageUtils page = zhucebiaoService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, zhucebiao), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( ZhucebiaoEntity zhucebiao){
       	EntityWrapper<ZhucebiaoEntity> ew = new EntityWrapper<ZhucebiaoEntity>();
      	ew.allEq(MPUtil.allEQMapPre( zhucebiao, "zhucebiao")); 
        return R.ok().put("data", zhucebiaoService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(ZhucebiaoEntity zhucebiao){
        EntityWrapper< ZhucebiaoEntity> ew = new EntityWrapper< ZhucebiaoEntity>();
 		ew.allEq(MPUtil.allEQMapPre( zhucebiao, "zhucebiao")); 
		ZhucebiaoView zhucebiaoView =  zhucebiaoService.selectView(ew);
		return R.ok("查询注册表成功").put("data", zhucebiaoView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ZhucebiaoEntity zhucebiao = zhucebiaoService.selectById(id);
		zhucebiao = zhucebiaoService.selectView(new EntityWrapper<ZhucebiaoEntity>().eq("id", id));
        return R.ok().put("data", zhucebiao);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ZhucebiaoEntity zhucebiao = zhucebiaoService.selectById(id);
		zhucebiao = zhucebiaoService.selectView(new EntityWrapper<ZhucebiaoEntity>().eq("id", id));
        return R.ok().put("data", zhucebiao);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody ZhucebiaoEntity zhucebiao, HttpServletRequest request){
    	zhucebiao.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(zhucebiao);
        zhucebiaoService.insert(zhucebiao);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody ZhucebiaoEntity zhucebiao, HttpServletRequest request){
    	zhucebiao.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(zhucebiao);
        zhucebiaoService.insert(zhucebiao);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody ZhucebiaoEntity zhucebiao, HttpServletRequest request){
        //ValidatorUtils.validateEntity(zhucebiao);
        zhucebiaoService.updateById(zhucebiao);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        zhucebiaoService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
