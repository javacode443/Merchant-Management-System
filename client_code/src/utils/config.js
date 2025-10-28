const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '网站介绍管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'网站介绍',
							url:'/index/systemintroList'
						},
					]
				},
				{
					name: '公告信息管理',
					icon: 'icon-common9',
					child:[
						{
							name:'公告信息',
							url:'/index/newsList'
						},
					]
				},
				{
					name: '注册表管理',
					icon: 'icon-common22',
					child:[
						{
							name:'注册表',
							url:'/index/zhucebiaoList'
						},
					]
				},
				{
					name: '年检通道管理',
					icon: 'icon-common24',
					child:[
						{
							name:'年检通道',
							url:'/index/nianjiantongdaoList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "工商局商家管理系统"
        } 
    }
}
export default config
