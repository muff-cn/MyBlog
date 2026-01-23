# 基于Halo官方社区版镜像，复用所有官方启动逻辑
FROM halohub/halo:2.22

# 维护者信息（可选，删了也不影响）
LABEL maintainer="muff-cn 2138543006@qq.com"

# 自定义JVM参数（可选，也可在运行时通过-e传递，优先级更高）
ENV JVM_OPTS="-Xmx256m -Xms256m"

# 显式暴露8090端口（与官方一致，平台检测更友好）
EXPOSE 8090

# 声明数据卷（与官方一致，保证数据持久化，平台自动挂载）
VOLUME ["/root/.halo2"]

# 【关键】不写CMD/ENTRYPOINT，完全复用官方镜像的默认启动命令