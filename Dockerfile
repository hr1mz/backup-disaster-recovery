FROM postgres:16-alpine
COPY dr /usr/local/bin/dr
ENTRYPOINT ["dr"]
CMD ["schedule"]
