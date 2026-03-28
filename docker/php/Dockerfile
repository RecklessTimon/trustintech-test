FROM ubuntu:14.04

ENV PHP_VERSION=5.1.6

RUN set -eux; \
  apt-get update; \
  apt-get install -y \
      build-essential \
      flex \
      gcc \
      libgdbm-dev \
      libmysqlclient-dev \
      libxml2-dev \
      libxpm-dev \
      libxslt1-dev \
      make \
      wget

RUN ln -s /usr/lib/x86_64-linux-gnu/libXpm.so /usr/lib/libXpm.so
RUN ln -s /usr/lib/x86_64-linux-gnu/libmysqlclient.so /usr/lib/libmysqlclient.so

RUN cd /tmp && wget https://archive.apache.org/dist/httpd/httpd-2.2.9.tar.gz \
    && tar -xzvf httpd-2.2.9.tar.gz \
    && cd httpd-2.2.9 \
    && ./configure --enable-so --prefix=/usr/local/apache2 --enable-rewrite \
    && make \
    && make install \
    && make clean

RUN cd /tmp && wget "http://museum.php.net/php5/php-$PHP_VERSION.tar.gz" \
  && tar xzvf "php-$PHP_VERSION.tar.gz" \
  && cd "php-$PHP_VERSION" \
  && ./configure --with-mysql=/usr/lib/ --with-config-file=/usr/local/lib/php.ini --with-apxs2=/usr/local/apache2/bin/apxs --enable-so --enable-fastcgi --enable-force-cgi-redirect --disable-xml --without-pear --disable-dom  --disable-simplexml \
  && make \
  && make install \
  && make clean

COPY docker/apache2/httpd.conf /usr/local/apache2/conf/httpd.conf
COPY docker/php/php.ini /usr/local/lib/php.ini

WORKDIR /srv/app

COPY . .

RUN rm -rf docker

EXPOSE 80

CMD ["/usr/local/apache2/bin/apachectl", "-D", "FOREGROUND"]
