	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import news from '@/views/news/list'
	import xukezhengshenqing from '@/views/xukezhengshenqing/list'
	import zhucebiao from '@/views/zhucebiao/list'
	import systemintro from '@/views/systemintro/list'
	import nianshentixing from '@/views/nianshentixing/list'
	import storeup from '@/views/storeup/list'
	import xukezhengshenpi from '@/views/xukezhengshenpi/list'
	import config from '@/views/config/list'
	import shangjia from '@/views/shangjia/list'
	import nianjiantongdao from '@/views/nianjiantongdao/list'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/news',
			name: '公告信息',
			component: news
		}
		,{
			path: '/xukezhengshenqing',
			name: '许可证申请',
			component: xukezhengshenqing
		}
		,{
			path: '/zhucebiao',
			name: '注册表',
			component: zhucebiao
		}
		,{
			path: '/systemintro',
			name: '网站介绍',
			component: systemintro
		}
		,{
			path: '/nianshentixing',
			name: '年审提醒',
			component: nianshentixing
		}
		,{
			path: '/storeup',
			name: '我的收藏',
			component: storeup
		}
		,{
			path: '/xukezhengshenpi',
			name: '许可证审批',
			component: xukezhengshenpi
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/shangjia',
			name: '商家',
			component: shangjia
		}
		,{
			path: '/nianjiantongdao',
			name: '年检通道',
			component: nianjiantongdao
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
