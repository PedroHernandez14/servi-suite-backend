# Utilizamos la imagen oficial de PHP 8.2
FROM php:8.2

# Instalamos las dependencias necesarias para Laravel
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    zip \
    unzip \
    git \
    libzip-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd pdo pdo_mysql zip exif

# Establecemos el directorio de trabajo en /var/www
WORKDIR /var/www

# Copiamos los archivos del proyecto Laravel al contenedor
COPY . /var/www

# Instalamos las dependencias de PHP usando Composer
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer
RUN composer install

# Aseguramos que el contenedor pueda acceder a las carpetas de almacenamiento de Laravel
RUN chown -R www-data:www-data /var/www/storage /var/www/bootstrap

# Exponemos el puerto 8000 para PHP (puedes cambiar el número de puerto si es necesario)
EXPOSE 9100

# Iniciamos el servidor PHP integrado de Laravel
CMD php -S 0.0.0.0:9100 -t public
