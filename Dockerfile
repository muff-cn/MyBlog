# 直接使用 Halo 社区版官方 Docker 镜像（替换为 Docker Hub 地址，兼容性更好）
FROM halohub/halo:2.22

# 维护者信息（可选）
LABEL maintainer="muff-cn 2138543006@qq.com"

# 复用官方镜像的环境变量、端口、工作目录配置，无需额外修改
# 官方镜像已内置：暴露8090端口、工作目录/root/.halo2、JVM参数配置等

# 自定义JVM参数（可选，覆盖官方默认值）
ENV JVM_OPTS="-Xmx256m -Xms256m"

# 启动命令沿用官方镜像的默认启动逻辑
CMD ["sh", "-c", "java $JVM_OPTS -jar /app/halo.jar"]