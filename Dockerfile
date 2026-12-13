# Imagen base asignada al Grupo 03
FROM fedora:latest

# Actualizar e instalar git, curl, editor y compilador
RUN dnf update -y && \
    dnf install -y git curl vim gcc gcc-c++ make && \
    dnf clean all

# Crear un usuario sin permisos de administrador
RUN useradd -m -s /bin/bash proyecto

# Cambiar al usuario sin privilegios
USER proyecto

# Directorio de trabajo
WORKDIR /home/proyecto

# Comando por defecto para mantener el contenedor activo
CMD ["sleep", "infinity"]
