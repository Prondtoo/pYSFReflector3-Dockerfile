# 使用最新的 Python 3.12 Alpine
FROM python:3.12-alpine

# 1. 创建非特权用户 (UID 10232)，提升容器安全性
RUN adduser -D -u 10232 ysfuser

WORKDIR /opt/pYSFReflector3
ENV TZ=UTC

# 2. 安装依赖、拉取代码、清理缓存
RUN apk add --no-cache tzdata git && \
    git clone https://github.com/iu5jae/pYSFReflector3.git . && \
    sed -i -E 's/datetime(\.datetime)?\.utcfromtimestamp\(([^)]+)\)/datetime.datetime.fromtimestamp(\2, datetime.UTC)/g' YSFReflector && \
    pip install --no-cache-dir aprslib tinydb threaded && \
    rm -rf .git && \
    apk del git && \
    # 3. 将工作目录的所有权移交给非特权用户
    chown -R ysfuser:ysfuser /opt/pYSFReflector3

# 4. 切换到非 root 用户运行
USER ysfuser

EXPOSE 42000/udp
EXPOSE 42223/tcp 

CMD ["python", "YSFReflector", "/opt/pYSFReflector3/pysfreflector.ini"]
