FROM python:3.14.11-alpine3.25@sha256:9d944bbbe74e157fd2489f44c5217fdf29c5edde90a11f1a99626570ae0ce193

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    TZ=UTC

RUN apk upgrade --no-cache && \
    adduser -D -u 10232 ysfuser

WORKDIR /opt/pYSFReflector3

# 固定上游提交并用 SHA256 校验，避免拉取到未预期的代码变更
RUN wget -q -O /tmp/src.tar.gz https://github.com/iu5jae/pYSFReflector3/archive/8a9dbd755c45872d14f5a8bd1a22245d24bf7755.tar.gz && \
    echo "358da8c5cef8b16c83b1a9e7f21a7a323c6a6c4f2c093e8421433fad10714c07  /tmp/src.tar.gz" | sha256sum -c - && \
    tar -xzf /tmp/src.tar.gz --strip-components=1 && \
    rm /tmp/src.tar.gz && \
    pip install --no-cache-dir aprslib==0.7.2 tinydb==4.9.0 threaded==4.2.0 && \
    pip uninstall -y pip && \
    rm -rf /usr/local/lib/python3.14/ensurepip && \
    chown -R ysfuser:ysfuser /opt/pYSFReflector3

USER ysfuser

EXPOSE 42000/udp
EXPOSE 42223/udp

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD pidof python >/dev/null || exit 1

CMD ["python", "YSFReflector", "/opt/pYSFReflector3/pysfreflector.ini"]
