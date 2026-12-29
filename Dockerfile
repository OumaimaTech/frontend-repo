FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY . .
RUN mvn -B -ntp package -DskipTests

FROM eclipse-temurin:21-jre
RUN apt-get update && apt-get install -y --no-install-recommends \
      xvfb x11vnc novnc websockify openbox \
      libgtk-3-0 libgl1 libxtst6 libxxf86vm1 libasound2t64 fonts-dejavu fonts-noto-color-emoji \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=build /app/client/target/client.jar app.jar
COPY start.sh .
RUN useradd -m appuser && chmod 755 start.sh
USER appuser
EXPOSE 6080
ENTRYPOINT ["./start.sh"]
