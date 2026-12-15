FROM eclipse-temurin:21.0.13.1_2-jdk-alpine

LABEL "author"="weixiang@163.com"

ENV LANG=C.UTF-8 \
    TZ=Asia/Shanghai
	

#修改时区及默认字符集	
RUN ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime
RUN echo 'Asia/Shanghai' >/etc/timezone



#添加常用工具及字符集字体等 
RUN apk add --update --no-cache shadow ttf-dejavu  font-noto-cjk  fontconfig busybox-extras iproute2 curl net-tools tcpdump wget  ca-certificates  tzdata less tree && \
	     groupadd -g 2000 app && \
     useradd -g 2000 -u 2000 -m -s /bin/bash app && \
	rm -rf /var/cache/apk/*
