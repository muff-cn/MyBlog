# 基础镜像：使用官方JDK 17（Eclipse Temurin，开源且稳定）
FROM eclipse-temurin:17-jre-alpine

# 维护者信息（可选）
LABEL maintainer="muff-cn 2138543006@qq.com"

# 设置工作目录
WORKDIR /app

# 定义环境变量（可根据需求调整）
# Halo 工作目录（与官方部署的 /root/.halo2 对应）
ENV HALO_WORK_DIR=/root/.halo2
# JVM 参数（默认 256M 堆内存，可根据服务器配置调整）
ENV JVM_OPTS="-Xmx256m -Xms256m"
# Halo 版本（可替换为需要的版本，如 2.22.0）
ENV HALO_VERSION=2.22

# 下载 Halo Pro 可执行 JAR 包（使用官方镜像仓库的包，保证完整性）
# 若服务器网络慢，可替换为国内镜像源，或先下载到本地再 COPY
# 替换下载命令为社区版
RUN wget -O halo.jar https://registry.fit2cloud.com/halo/halo/releases/download/v${HALO_VERSION}/halo-${HALO_VERSION}.jar \
    && mkdir -p ${HALO_WORK_DIR}

# 暴露 Halo 默认端口（与官方部署的 8090 一致）
EXPOSE 8090

# 数据卷：挂载工作目录（持久化配置、数据库、静态资源）
VOLUME ["${HALO_WORK_DIR}"]

# 启动命令：适配 Halo 运行参数，指定工作目录和 JVM 参数
ENTRYPOINT ["sh", "-c", "java $JVM_OPTS -jar halo.jar --halo.work-dir=${HALO_WORK_DIR}"]