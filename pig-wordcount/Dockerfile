FROM public.ecr.aws/amazoncorretto/amazoncorretto:8

# Gerekli araçları kur (Amazon Corretto tabanlı)
RUN yum update -y && yum install -y wget tar gzip && yum clean all

# Pig indir ve kur
ENV PIG_VERSION=0.17.0
RUN wget -q https://archive.apache.org/dist/pig/pig-$PIG_VERSION/pig-$PIG_VERSION.tar.gz && \
    tar -xzf pig-$PIG_VERSION.tar.gz && \
    mv pig-$PIG_VERSION /opt/pig && \
    rm pig-$PIG_VERSION.tar.gz

ENV PIG_HOME=/opt/pig
ENV PATH=$PATH:$PIG_HOME/bin

WORKDIR /app