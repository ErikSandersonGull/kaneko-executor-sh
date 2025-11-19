FROM gcr.io/kaniko-project/executor:v1.24.0-debug AS extractor

FROM alpine:3.19

RUN apk add --no-cache busybox-static ca-certificates

# Copy to a neutral directory that Kaniko is NOT using
COPY --from=extractor /kaniko/executor /usr/local/bin/kaniko-executor

RUN chmod +x /usr/local/bin/kaniko-executor

ENV PATH="/usr/local/bin:${PATH}"

ENTRYPOINT ["/bin/sh"]
