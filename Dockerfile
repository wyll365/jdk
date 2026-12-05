FROM registry.cn-hangzhou.aliyuncs.com/hiapi/ubuntu:22.04
MAINTAINER AdinZ-adinz@adinz.com
LABEL author=AdinZ
LABEL email=adinz@adinz.com
LABEL maintainer="AdinZ  adinz@adinz.com"
ENV LANG="C.UTF-8"
ENV TZ="Asia/Shanghai"

# Temurin 21.0.13.1+2:修复 CVE-2026-114938(Java4Shell)
# 不再用 Oracle JDK:Oracle JDK 21 自 2026-10 起的更新改为 OTN 许可,生产商用需付费订阅
ENV JAVA_VERSION="21.0.13.1"
ARG JDK_URL=https://electron-publish.oss-cn-hangzhou.aliyuncs.com/jdk/OpenJDK21U-jdk_x64_linux_hotspot_21.0.13.1_2.tar.gz
# 与 Adoptium 官方发布的 sha256 一致,包被替换或下载不完整时构建直接失败
ARG JDK_SHA256=bb8a93f9ae6e7a693b2b721e85dbeff26ae1a77447985a8d7afcdd9c7cf6222e

RUN rm -rf /etc/apt/sources.list
RUN echo "deb http://mirrors.aliyun.com/ubuntu/ jammy main restricted universe multiverse" > /etc/apt/sources.list && \
    echo "deb http://mirrors.aliyun.com/ubuntu/ jammy-security main restricted universe multiverse" >> /etc/apt/sources.list && \
    echo "deb http://mirrors.aliyun.com/ubuntu/ jammy-updates main restricted universe multiverse" >> /etc/apt/sources.list && \
    echo "deb http://mirrors.aliyun.com/ubuntu/ jammy-proposed main restricted universe multiverse" >> /etc/apt/sources.list && \
    echo "deb http://mirrors.aliyun.com/ubuntu/ jammy-backports main restricted universe multiverse" >> /etc/apt/sources.list && \
    apt-get update && \
    apt-get install -y --no-install-recommends libssl3 libstdc++6 libcurl4 libzip4 && \
    rm -rf /var/lib/apt/lists/*

RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

RUN cd /home/ && \
    apt-get update && \
    apt-get install -y wget && \
    wget -O jdk.tar.gz "${JDK_URL}" && \
    echo "${JDK_SHA256}  jdk.tar.gz" | sha256sum -c - && \
    tar -zxf jdk.tar.gz -C /usr/local/ && \
    rm -f jdk.tar.gz && \
    mv /usr/local/jdk-21* /usr/local/jdk21 && \
    rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME="/usr/local/jdk21"
ENV PATH="${JAVA_HOME}/bin:${PATH}"
