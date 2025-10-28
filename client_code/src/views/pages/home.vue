<template>
	<div>
		<div class="home_box">
			<!-- 系统简介 -->
			<div class="systemInfo_view">
				<div class="systemInfo_title">{{systemInfoDetail.title}}</div>
				<div class="systemInfo_subtitle">{{systemInfoDetail.subtitle}}</div>
				<div class="systemInfo_content"><div v-html="systemInfoDetail.content"></div></div>
				<div class="systemInfo_img_box">
					<img class="systemInfo_img1" :src="systemInfoDetail.picture1?$config.url + systemInfoDetail.picture1:''" alt="">
					<img class="systemInfo_img2" :src="systemInfoDetail.picture2?$config.url + systemInfoDetail.picture2:''" alt="">
					<img class="systemInfo_img3" :src="systemInfoDetail.picture3?$config.url + systemInfoDetail.picture3:''" alt="">
				</div>
				<div class="systemInfo_default1"></div>
				<div class="systemInfo_default2"></div>
				<div class="systemInfo_default3"></div>
				<div class="systemInfo_default4"></div>
			</div>
			<!-- 注册表首页展示 -->
			<div class="homeList_view">
				<div class="homeList_title">注册表展示</div>
				<div class="home_list_two">
					<mySwiper :data="zhucebiaoHomeList" :type="3"
						:loop="true"
						:navigation="true"
						:pagination="false"
						:paginationType="2"
						:scrollbar="false"
						:slidesPerView="5"
						:spaceBetween="50"
						:autoHeight="false"
						:centeredSlides="false"
						:freeMode="true"
						:effectType="0"
						:direction="horizontal"
						:autoplay="true"
						:slidesPerColumn="1">
						<template #default="scope">
							<div class="home_item animation_box" @click="detailClick('zhucebiao',scope.row.id)">
								<div class="home_img_box">
									<img class="home_img" v-if="isHttp(scope.row.fengmian)" :src="scope.row.fengmian.split(',')[0]" alt="">
									<img class="home_img" v-else :src="scope.row.fengmian?$config.url + scope.row.fengmian.split(',')[0]:''" alt="">
								</div>
								<div class="home_content">
									<div class='home_title'>
										{{scope.row.zhucebiaomingcheng}}
									</div>
								</div>
							</div>
						</template>
					</mySwiper>
				</div>
				<div class="homeList_more_view" @click="moreClick('zhucebiao')">
					<span class="homeList_more_text">LEARN MORE</span>
				</div>
			</div>
			<!-- 年检通道首页展示 -->
			<div class="homeList_view">
				<div class="homeList_title">年检通道展示</div>
				<div class="home_list_two">
					<mySwiper :data="nianjiantongdaoHomeList" :type="3"
						:loop="true"
						:navigation="true"
						:pagination="false"
						:paginationType="2"
						:scrollbar="false"
						:slidesPerView="5"
						:spaceBetween="50"
						:autoHeight="false"
						:centeredSlides="false"
						:freeMode="true"
						:effectType="0"
						:direction="horizontal"
						:autoplay="true"
						:slidesPerColumn="1">
						<template #default="scope">
							<div class="home_item animation_box" @click="detailClick('nianjiantongdao',scope.row.id)">
								<div class="home_img_box">
									<img class="home_img" v-if="isHttp(scope.row.fengmian)" :src="scope.row.fengmian.split(',')[0]" alt="">
									<img class="home_img" v-else :src="scope.row.fengmian?$config.url + scope.row.fengmian.split(',')[0]:''" alt="">
								</div>
								<div class="home_content">
									<div class='home_title'>
										{{scope.row.didian}}
									</div>
								</div>
							</div>
						</template>
					</mySwiper>
				</div>
				<div class="homeList_more_view" @click="moreClick('nianjiantongdao')">
					<span class="homeList_more_text">LEARN MORE</span>
				</div>
			</div>
			<!-- 公告信息 -->
			<div class="newsList_view">
				<div class="newsList_title">公告信息</div>
				<div class="news_list_four">
					<div class="news_left">
						<template v-for="(item,index) in newsList" :key="index">
							<div class="four_left_item animation_box" v-if="index<4" @click="newsDetailClick(item.id)">
								<div class="time_box">
									<div class="date">{{item.addtime.split(' ')[0].split('-')[1]}}/{{item.addtime.split(' ')[0].split('-')[2]}}</div>
									<div class="year">{{item.addtime.split(' ')[0].split('-')[0]}}</div>
								</div>
								<div class="content">
									<div class="news_title">{{item.title}}</div>
									<div class="news_text">{{item.introduction}}</div>
								</div>
							</div>
						</template>
					</div>
					<div class="news_right">
						<template v-for="(item,index) in newsList" :key="index" @click="newsDetailClick(item.id)">
							<div class="four_right_item animation_box" v-if="index>3">
								<div class="img_box">
									<img class="news_img" v-if="isHttp(item.picture)" :src="item.picture.split(',')[0]" alt="">
									<img class="news_img" v-else :src="item.picture?$config.url + item.picture.split(',')[0]:''" alt="">
								</div>
								<div class="content">
									<div class="news_title">{{item.title}}</div>
								</div>
							</div>
						</template>
					</div>
				</div>
				<div class="news_more_view" @click="moreClick('news')">
					<span class="news_more_text">LEARN MORE</span>
				</div>
			</div>
		</div>
		<formModel ref="newsFormModelRef"></formModel>
	</div>
</template>

<script setup>
	import {
		ref,
		getCurrentInstance
	} from 'vue';
	import {
		useRouter
	} from 'vue-router';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const router = useRouter()
	//系统简介
	const systemInfoDetail = ref({})
	const getSystemInfo = () => {
		context?.$http({
			url: 'systemintro/detail/1',
			method: 'get',
		}).then(res=>{
			systemInfoDetail.value = res.data.data
		})
	}
	//注册表首页展示
	const zhucebiaoHomeList = ref([])
	const getzhucebiaoHomeList = () => {
		context?.$http({
			url: 'zhucebiao/list',
			method: 'get',
			params: {
				page: 1,
				limit: 12
			}
		}).then(res => {
			zhucebiaoHomeList.value = res.data.data.list
		})
	}
	//年检通道首页展示
	const nianjiantongdaoHomeList = ref([])
	const getnianjiantongdaoHomeList = () => {
		context?.$http({
			url: 'nianjiantongdao/list',
			method: 'get',
			params: {
				page: 1,
				limit: 12
			}
		}).then(res => {
			nianjiantongdaoHomeList.value = res.data.data.list
		})
	}
	//公告信息弹窗
	import formModel from './news/formModel'
	const newsFormModelRef = ref(null)
	//公告信息
	const newsList = ref([])
	const getNewsList = () => {
		context?.$http({
			url: 'news/list',
			method: 'get',
			params:{
				page:1,
				limit: 4
			}
		}).then(res=>{
			newsList.value = res.data.data.list
		})
	}
	const newsDetailClick = (id=null) => {
		if (id){
			newsFormModelRef.value.init(id)
		}
	}
	//判断图片链接是否带http
	const isHttp = (str) => {
        return str && str.substr(0,4)=='http';
    }
	//跳转详情
	const detailClick = (table,id) => {
		router.push(`/index/${table}Detail?id=${id}`)
	}
	const moreClick = (table) => {
		router.push(`/index/${table}List`)
	}
	const init = () => {
		getSystemInfo()
		//注册表首页展示
		getzhucebiaoHomeList()
		//年检通道首页展示
		getnianjiantongdaoHomeList()
		//公告信息
		getNewsList()
	}
	init()
</script>

<style lang="scss">
	.home_box {
		padding: 0;
		margin: 0 auto;
		overflow: hidden;
		color: #666;
		display: flex;
		width: 100%;
		font-size: 14px;
		justify-content: space-between;
		align-items: flex-start;
		flex-wrap: wrap;
	}
	
	.systemInfo_view {
		padding: 30px 18%;
		margin: 40px auto 0;
		background: #f5f4f9;
		display: flex;
		width: 100%;
		justify-content: space-between;
		align-items: flex-start;
		flex-wrap: wrap;
		order: 5;
	
		.systemInfo_title {
			margin: 0 0 10px;
			color: #666;
			background: none;
			font-weight: 500;
			width: 100%;
			font-size: 24px;
			text-align: center;
		}
	
		.systemInfo_subtitle {
			padding: 0 20px;
			margin: 0 auto -10px;
			z-index: 1;
			color: #999;
			background: #f5f4f9;
			width: auto;
			font-size: 16px;
			text-align: center;
		}
	
		.systemInfo_content {
			border: 0px solid #eee;
			padding: 0px;
			margin: 20px 0 0;
			color: #666;
			font-size: 14px;
			line-height: 24px;
			float: right;
			overflow: hidden;
			text-indent: 2em;
			background: none;
			width: 100%;
			order: 6;
			height: auto;
		}
		.systemInfo_img_box {
			padding: 0;
			margin: 20px 0 0;
			display: none;
			width: 48%;
			justify-content: space-between;
			align-items: center;
			float: left;
			flex-wrap: wrap;
			height: 390px;
			order: 5;
			.systemInfo_img1 {
			object-fit: cover;
			width: 100%;
			height: 100%;
			}
	
			.systemInfo_img2 {
			display: none;
			width: 100%;
			}
	
			.systemInfo_img3 {
			display: none;
			width: 100%;
			}
		}
		// 自定义盒子一
		.systemInfo_default1 {
			margin: 0 0 20px;
			background: #e5e5e5;
			display: block;
			width: 100%;
			height: 1px;
			order: 0;
		}
		// 自定义盒子二
		.systemInfo_default2 {
			margin: 0 auto;
			background: #0058ab;
			display: inline-block;
			width: 75px;
			height: 3px;
			order: 1;
		}
		// 自定义盒子三
		.systemInfo_default3 {
			margin: 0 auto;
			background: #f5f4f9;
			display: block;
			width: 100%;
			height: 10px;
			order: 2;
		}
		// 自定义盒子四
		.systemInfo_default4 {
			margin: 0 auto;
			background: #d5a1b1;
			display: none;
			width: 100px;
			height: 100px;
		}
	}
	// 推荐
	.recomList_view {
		padding: 40px 0 60px;
		margin: 0px 0 0;
		background: #eef0f4;
		width: 100%;
		order: 3;
		.recomList_title {
			margin: 0 auto 20px;
			color: #666;
			font-weight: 500;
			width: 600px;
			font-size: 24px;
			text-align: center;
		}
		// list
		.recommend_list_two {
			padding: 0 18%;
			display: flex;
			width: 100%;
			flex-wrap: wrap;
			.recommend_item {
				cursor: pointer;
				margin: 0 10px;
				background: #fff;
				width: 100%;
				position: relative;
				.recommend_img_box {
					cursor: pointer;
					width: 100%;
					height: 375px;
					.recommend_img {
						object-fit: cover;
						width: 100%;
						height: 100%;
					}
				}
				.recommend_content {
					padding: 10px 20px;
					background: rgba(0,0,0,.3);
					bottom: 0;
					width: 100%;
					position: absolute;
					.recommend_title {
						color: #fff;
						font-weight: 500;
						width: 100%;
						font-size: 16px;
						text-align: left;
					}
					.recommend_price {
						color: #f00;
						width: auto;
						font-size: 14px;
						text-align: right;
					}
				}
			}
		}
		// list
		// animation
		.animation_box {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, -10px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		.animation_box img {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box img:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		// animation
		// 更多
		.recommend_more_view {
			cursor: pointer;
			border: 1px solid #ddd;
			border-radius: 30px;
			padding: 8px 0;
			margin: 20px auto 0;
			color: #999;
			background: #f6f6f6;
			display: none;
			width: 120px;
			text-align: center;
			.recommend_more_text {
			}
		}
	}
	// 推荐
	// 新闻资讯
	.newsList_view {
		padding: 40px 0 0;
		margin: 0 auto;
		background: #fff;
		width: 100%;
		order: 4;

		.newsList_title {
			margin: 0 auto 20px;
			color: #666;
			background: none;
			font-weight: 500;
			width: 600px;
			font-size: 24px;
			text-align: center;
		}
		// list
		.news_list_four {
			padding: 0 18%;
			margin: 20px 0 0;
			display: flex;
			width: 100%;
			justify-content: space-between;
			.news_left {
				flex-direction: row;
				display: flex;
				width: 100%;
				justify-content: space-between;
				flex-wrap: wrap;
				.four_left_item{
					border: 0px solid #ddd;
					cursor: pointer;
					padding: 20px 20px 20px;
					margin: 0 0 4px;
					display: flex;
					width: 48%;
					border-width: 0 0 1px;
					justify-content: space-between;
					align-items: center;
					.time_box {
						padding: 18px 0 0;
						color: #fff;
						background: url(http://clfile.zggen.cn/20231025/338cd75fb54f495c87646a84feb04c4e.png) no-repeat left center;
						display: block;
						width: 67px;
						min-height: 74px;
						text-align: center;
						.year{
							padding: 4px 0 0;
							color: inherit;
							line-height: 1;
						}
						.date{
							font-weight: bold;
							width: 100%;
							font-size: 20px;
							line-height: 1;
						}
					}
				}
				.content{
					margin: 0 0 0 10px;
					width: calc(100% - 90px);
					.news_title{
						color: #333;
						font-weight: 600;
						font-size: 14px;
					}
					.news_text{
						padding: 10px 0 0;
						overflow: hidden;
						color: #999;
						display: -webkit-box;
						font-size: 14px;
						text-overflow: ellipsis;
						-webkit-box-orient: vertical;
						-webkit-line-clamp: 2;
					}
				}
				
			}
			.news_right {
				margin: 0 0 0 20px;
				display: none;
				width: calc(30% - 20px);
				.four_right_item {
					.img_box {
					width: 100%;
					font-size: 0;
					height: 300px;
						.news_img {
					object-fit: cover;
					width: 100%;
					height: 100%;
						}
					}
					.content {
						width: 100%;
						text-align: center;
						.news_title {
							font-size: 16px;
						}
					}
				}
			}
		}
		// list
		// animation
		.animation_box {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		.animation_box img {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box img:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		// animation
		// 更多
		.news_more_view {
			cursor: pointer;
			border: 1px solid #ddd;
			border-radius: 30px;
			padding: 8px 0;
			margin: 20px auto 0;
			color: #999;
			background: #f6f6f6;
			display: none;
			width: 120px;
			text-align: center;
			.news_more_text {
			}
		}
	}
	// 新闻资讯
	// 首页展示
	.homeList_view {
		padding: 40px 0 10px;
		margin: 0 auto;
		width: 100%;
		order: 1;

		.homeList_title {
			margin: 0px auto;
			color: #666;
			background: none;
			font-weight: 500;
			width: 600px;
			font-size: 24px;
			text-align: center;
		}
		// list
		.home_list_two {
			padding: 0 18%;
			margin: 20px auto;
			display: flex;
			width: 100%;
			flex-wrap: wrap;
			.home_item {
				margin: 0 10px;
				background: #fff;
				width: 100%;
				.home_img_box {
					width: 100%;
					font-size: 0;
					.home_img {
						width: 100%;
					}
				}
				.home_content {
					.home_title {
						color: #000;
						background: url(http://clfile.zggen.cn/20231025/9df71975afcd486bb53b85692ea9b4ea.png) no-repeat left top;
						font-weight: 500;
						width: 100%;
						font-size: 14px;
						line-height: 40px;
						text-align: center;
					}
				}
			}
		}
		// list
		// animation
		.animation_box {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, -10px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		.animation_box img {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box img:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		// animation
		// 更多
		.homeList_more_view {
			cursor: pointer;
			border: 1px solid #ddd;
			border-radius: 30px;
			padding: 8px 0;
			margin: 20px auto;
			color: #999;
			background: #f6f6f6;
			display: none;
			width: 120px;
			text-align: center;
			.homeList_more_text {
			}
		}
	}
	// 首页展示
</style>