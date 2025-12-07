FROM debian:12

ENV DEBIAN_FRONTEND=noninteractive \
    KOHA_INSTANCE=library \
    KOHA_USER=koha \
    KOHA_PASS=koha123 \
    KOHA_DB=koha_library \
    KOHA_DB_USER=kohauser \
    KOHA_DB_PASS=koha_db_pass

RUN apt-get update && apt-get install -y \
    git perl curl wget sudo gnupg libdbi-perl libdbd-mysql-perl \
    build-essential mariadb-client \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt

RUN git clone https://github.com/Koha-Community/Koha.git

WORKDIR /opt/Koha

RUN ./misc/devel/install_dependencies.pl --force

EXPOSE 8081

CMD ["./misc/devel/run_with_plack.sh"]
