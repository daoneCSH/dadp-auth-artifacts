# DADP Auth Service Dockerfile
FROM openjdk:17-jdk-slim

# 메타데이터
LABEL maintainer="DADP Development Team"
LABEL version="1.0.2"
LABEL description="DADP Authentication & Authorization Service"

# wget 설치 (healthcheck용)
RUN apt-get update && apt-get install -y wget && rm -rf /var/lib/apt/lists/*

# 작업 디렉토리 설정
WORKDIR /app

# 애플리케이션 JAR 파일 복사 (통일된 파일명 사용)
COPY dadp-auth.jar app.jar
COPY application.properties application.properties

RUN ls -la /app/ && \
    jar tf app.jar | head -10

# 애플리케이션 실행

# 애플리케이션 실행
ENTRYPOINT ["java", \
  "-Djava.security.egd=file:/dev/./urandom", \
  "-Xms512m", \
  "-Xmx1g", \
  "-XX:+UseG1GC", \
  "-XX:+UseStringDeduplication", \
  "-jar", \
  "app.jar"]