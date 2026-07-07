FROM registry.cn-hangzhou.aliyuncs.com/hiapi/ubuntu:22.04
MAINTAINER AdinZ-adinz@adinz.com
LABEL author=AdinZ
LABEL email=adinz@adinz.com
LABEL maintainer="AdinZ  adinz@adinz.com"
ENV LANG="C.UTF-8"
ENV TZ="Asia/Shanghai"

ENV JAVA_VERSION="21.0.11"

RUN rm -rf /etc/apt/sources.list
RUN echo   "deb http://mirrors.aliyun.com/ubuntu/ jammy main restricted universe multiverse" > /etc/apt/sources.list && \
                                                        echo   "deb http://mirrors.aliyun.com/ubuntu/ jammy-security main restricted universe multiverse" >> /etc/apt/sources.list && \
                                                        echo   "deb http://mirrors.aliyun.com/ubuntu/ jammy-updates main restricted universe multiverse" >> /etc/apt/sources.list && \
                                                        echo   "deb http://mirrors.aliyun.com/ubuntu/ jammy-proposed main restricted universe multiverse" >> /etc/apt/sources.list && \
                                                        echo   "deb http://mirrors.aliyun.com/ubuntu/ jammy-backports main restricted universe multiverse " >> /etc/apt/sources.list  && \
                                                        apt-get update && \
                                                        apt-get install -y --no-install-recommends libssl3 libstdc++6 libcurl4 libzip4 && \
                                                        rm -rf /var/lib/apt/lists/* \

RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

RUN cd /home/ && \
  apt-get update && \
  apt-get install -y wget && \
  wget https://all-style.oss-cn-hangzhou.aliyuncs.com/jdk/jdk-21_linux-x64_bin.tar.gz && \
  tar -zxvf jdk-21_linux-x64_bin.tar.gz -C  /usr/local/ && \
  rm -rf jdk-21_linux-x64_bin.tar.gz

ENV JAVA_HOME="/usr/local/jdk-${JAVA_VERSION}"
ENV PATH="${PATH}:${JAVA_HOME}/bin"
