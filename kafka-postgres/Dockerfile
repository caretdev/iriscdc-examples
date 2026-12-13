# The IRIS enterprise image has no web server: add the Web Gateway (nginx) from InterSystems' image,
# so the Management Portal and REST are reachable on port 80 of each member.
FROM containers.intersystems.com/intersystems/webgateway-nginx:latest-em AS webgateway

FROM containers.intersystems.com/intersystems/iris:latest-em

USER root
RUN --mount=type=bind,from=webgateway,source=/,target=/webgateway \
    --mount=type=bind,target=/build \
    cp -R /webgateway/opt/* /opt/ && cp /webgateway/startWebGateway / && \
    sed -i 's/^\(user .*\)/#\1/' /opt/nginx/conf/nginx.conf && \
    cp /build/CSP.conf /opt/nginx/conf/CSP.conf && \
    cp /build/entrypoint.sh /entrypoint.sh && chmod +x /entrypoint.sh && \
    chown -R irisowner:irisowner /opt/ && \
    printf 'SYS' > /opt/password.txt && chown irisowner:irisowner /opt/password.txt

USER irisowner
ENTRYPOINT ["/entrypoint.sh"]
# demo password for _SYSTEM and the other predefined users (read once at the first start)
CMD ["--password-file", "/opt/password.txt"]
