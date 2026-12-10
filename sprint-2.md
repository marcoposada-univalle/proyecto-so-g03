# Sprint 2 · Servicios

En este sprint configuré los servicios de la máquina virtual de consola: usuarios, permisos, firewall, SSH con llave, scripts, gestión de procesos e instalación de Docker Engine.

**Código del Sprint:** `YN03-86WX`

![Código en Gráfica](img/s2_codigo_grafica.png)
![Código en Consola](img/s2_codigo_consola.png)

---

## 1. Usuarios y grupo

**Comandos usados:**
```bash
sudo groupadd proyecto
sudo mkdir -p /srv/proyecto
sudo chown root:proyecto /srv/proyecto
sudo chmod 770 /srv/proyecto
sudo usermod -aG proyecto marco
sudo adduser invitado
```

**Explicación:**
Se creó el grupo `proyecto` y la carpeta `/srv/proyecto` con permisos `770` (el dueño y el grupo leen/escriben/ejecutan, los demás no tienen acceso). Se demostró que el usuario `marco` (en el grupo) puede acceder, mientras que el usuario `invitado` (fuera del grupo) recibe un error de "Permiso denegado".

![Usuarios y permisos](img/s2_usuarios_permisos.png)

---

## 2. sudo y permisos

**Comandos usados:**
```bash
getent group sudo
sudo whoami
touch archivo_prueba.txt
chmod 640 archivo_prueba.txt
sudo chown root:proyecto archivo_prueba.txt
su - invitado && sudo whoami
```

**Explicación:**
El grupo de administradores en Ubuntu es `sudo`. Se demostró que `marco` puede usar `sudo`, pero `invitado` no (error "no está en el archivo sudoers"). Se aplicó `chmod` (cambio de permisos a 640) y `chown` (cambio de dueño a root:proyecto).

![sudo y permisos](img/s2_sudo_chmod_chown.png)
