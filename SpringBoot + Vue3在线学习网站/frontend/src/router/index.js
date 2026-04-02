import {createRouter, createWebHistory} from 'vue-router'
import Plan from '@/views/front/Plan.vue'

const modules = import.meta.glob('../views/**/*.vue')

const router = createRouter({
    history: createWebHistory(import.meta.env.BASE_URL),
    routes: [
        {
            path: '/',
            name: 'Layout',
            redirect: '/home',
            component: () => import('../layout/Layout.vue'),
            children: [
                {path: 'home', name: 'Home', component: () => import('../views/Home.vue')},
                {path: 'person', name: 'Person', component: () => import('../views/Person.vue')},
                {path: 'password', name: 'Password', component: () => import('../views/Password.vue')},
            ]
        },
        {
            path: '/login',
            name: 'Login',
            component: () => import('../views/Login.vue')
        },
        {
            path: '/register-member',
            name: 'Register-member',
            component: () => import('../views/Register-member.vue')
        },
        {
            path: '/404',
            name: '404',
            component: () => import('../views/404.vue')
        },

        {
            path: '/front',
            name: 'Front',
            redirect: '/front/home',
            component: () => import('../layout/Front.vue'),
            children: [
                {path: 'home', name: 'FrontHome', component: () => import('../views/front/Home.vue')},
                {path: 'notice', name: 'notice', component: () => import('../views/front/Notice.vue')},
                {path: 'vedio', name: 'vedio', component: () => import('../views/front/Vedio.vue')},
                {path: 'feedback', name: 'feedback', component: () => import('../views/front/Feedback.vue')},
                {path: 'collect', name: 'collect', component: () => import('../views/front/Collect.vue')},
                {path: 'follow', name: 'follow', component: () => import('../views/front/Follow.vue')},
                {path: 'notice-detail', name: 'notice-detail', component: () => import('../views/front/NoticeDetail.vue')},
                {path: 'vedio-detail', name: 'vedio-detail', component: () => import('../views/front/VedioDetail.vue')},
                {path: 'plan', name: 'Plan', component: Plan, meta: { requiresAuth: true }},

                // ✅ 核心修复：用绝对别名路径，彻底解决层级错误
                {
                    path: 'analysis',
                    name: 'Analysis',
                    component: () => import('@/views/front/Analysis.vue'),
                    meta: { requiresAuth: true }
                }
            ]
        }
    ]
})

export const setRoutes = (menus) => {
    if (!menus || !menus.length) {
        const manager = localStorage.getItem('manager')
        if (!manager) return
        menus = JSON.parse(manager).managerInfo.menus
    }
    if (menus.length) {
        menus.forEach(item => {
            if (item.path) {
                router.addRoute('Layout', {
                    path: item.path,
                    name: item.page,
                    component: modules['../views/' + item.page + '.vue']
                })
            } else if (item.children && item.children.length) {
                item.children.forEach(sub => {
                    if (sub.path) {
                        router.addRoute('Layout', {
                            path: sub.path,
                            name: sub.page,
                            component: modules['../views/' + sub.page + '.vue']
                        })
                    }
                })
            }
        })
    }
}
setRoutes()

router.beforeEach((to, from, next) => {
    if (!to.matched.length) next('/404')
    else next()
})

export default router