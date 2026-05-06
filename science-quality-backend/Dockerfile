FROM openjdk:8-jre-slim
WORKDIR /app
# 假设你已经在自己电脑上使用 mvn package 打包好了，直接把 jar 包拷进去即可
COPY target/*.jar app.jar
ENV TZ=Asia/Shanghai
EXPOSE 8080
# 限制 JVM 内存，防止 4G 服务器 OOM
ENTRYPOINT ["java", "-Xms256m", "-Xmx512m", "-jar", "app.jar"]