import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import newsList from '@/views/pages/news/list'
import shangjiaList from '@/views/pages/shangjia/list'
import shangjiaDetail from '@/views/pages/shangjia/formModel'
import shangjiaAdd from '@/views/pages/shangjia/formAdd'
import shangjiaRegister from '@/views/pages/shangjia/register'
import shangjiaCenter from '@/views/pages/shangjia/center'
import zhucebiaoList from '@/views/pages/zhucebiao/list'
import zhucebiaoDetail from '@/views/pages/zhucebiao/formModel'
import zhucebiaoAdd from '@/views/pages/zhucebiao/formAdd'
import xukezhengshenqingList from '@/views/pages/xukezhengshenqing/list'
import xukezhengshenqingDetail from '@/views/pages/xukezhengshenqing/formModel'
import xukezhengshenqingAdd from '@/views/pages/xukezhengshenqing/formAdd'
import xukezhengshenpiList from '@/views/pages/xukezhengshenpi/list'
import xukezhengshenpiDetail from '@/views/pages/xukezhengshenpi/formModel'
import xukezhengshenpiAdd from '@/views/pages/xukezhengshenpi/formAdd'
import nianshentixingList from '@/views/pages/nianshentixing/list'
import nianshentixingDetail from '@/views/pages/nianshentixing/formModel'
import nianshentixingAdd from '@/views/pages/nianshentixing/formAdd'
import nianjiantongdaoList from '@/views/pages/nianjiantongdao/list'
import nianjiantongdaoDetail from '@/views/pages/nianjiantongdao/formModel'
import nianjiantongdaoAdd from '@/views/pages/nianjiantongdao/formAdd'
import storeupList from '@/views/pages/storeup/list'
import systemintroList from '@/views/pages/systemintro/list'
import systemintroDetail from '@/views/pages/systemintro/formModel'
import systemintroAdd from '@/views/pages/systemintro/formAdd'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'newsList',
			component: newsList
		}
		, {
			path: 'shangjiaList',
			component: shangjiaList
		}, {
			path: 'shangjiaDetail',
			component: shangjiaDetail
		}, {
			path: 'shangjiaAdd',
			component: shangjiaAdd
		}
		, {
			path: 'shangjiaCenter',
			component: shangjiaCenter
		}
		, {
			path: 'zhucebiaoList',
			component: zhucebiaoList
		}, {
			path: 'zhucebiaoDetail',
			component: zhucebiaoDetail
		}, {
			path: 'zhucebiaoAdd',
			component: zhucebiaoAdd
		}
		, {
			path: 'xukezhengshenqingList',
			component: xukezhengshenqingList
		}, {
			path: 'xukezhengshenqingDetail',
			component: xukezhengshenqingDetail
		}, {
			path: 'xukezhengshenqingAdd',
			component: xukezhengshenqingAdd
		}
		, {
			path: 'xukezhengshenpiList',
			component: xukezhengshenpiList
		}, {
			path: 'xukezhengshenpiDetail',
			component: xukezhengshenpiDetail
		}, {
			path: 'xukezhengshenpiAdd',
			component: xukezhengshenpiAdd
		}
		, {
			path: 'nianshentixingList',
			component: nianshentixingList
		}, {
			path: 'nianshentixingDetail',
			component: nianshentixingDetail
		}, {
			path: 'nianshentixingAdd',
			component: nianshentixingAdd
		}
		, {
			path: 'nianjiantongdaoList',
			component: nianjiantongdaoList
		}, {
			path: 'nianjiantongdaoDetail',
			component: nianjiantongdaoDetail
		}, {
			path: 'nianjiantongdaoAdd',
			component: nianjiantongdaoAdd
		}
		, {
			path: 'storeupList',
			component: storeupList
		}
		, {
			path: 'systemintroList',
			component: systemintroList
		}, {
			path: 'systemintroDetail',
			component: systemintroDetail
		}, {
			path: 'systemintroAdd',
			component: systemintroAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/shangjiaRegister',
		component: shangjiaRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
