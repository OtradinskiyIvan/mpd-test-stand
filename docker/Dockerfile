FROM git.jinr.ru:5005/nica/nicadist/a9:alibuild-dev

ENV WORKDIR=/work
WORKDIR /work

COPY run-bench.sh /usr/local/bin/run-bench.sh
RUN chmod +x /usr/local/bin/run-bench.sh

CMD ["/usr/local/bin/run-bench.sh"]
