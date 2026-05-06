FROM nginx:alpine
# 假设已经在本地使用 pnpm run build 打包好，直接复制产物
COPY dist /usr/share/nginx/html
# 复制自定义 Nginx 配置
COPY default.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]