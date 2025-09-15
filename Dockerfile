FROM debian:bullseye-slim
LABEL maintainer="yury@codescar.eu"
ENV DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1

WORKDIR /app
RUN apt update; apt install -y wget
RUN wget https://duplicator.com/misc/tools/DupArchiveExtractor/Linux/DupArchiveExtract -O /app/daf-extractor
RUN chmod +x /app/daf-extractor
COPY ./docker-entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

ENTRYPOINT ["/app/entrypoint.sh"]
# CMD []
