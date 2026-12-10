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

---

## 3. Firewall (UFW)

**Comandos usados:**
```bash
sudo ufw enable
sudo ufw allow ssh
sudo ufw default deny incoming
sudo ufw status verbose
python3 -m http.server 8080 &
curl http://192.168.56.101:8080
sudo ufw allow 8080
```

**Explicación:**
Se activó el firewall (`ufw`) permitiendo solo SSH y denegando lo demás. Se levantó un servidor en el puerto 8080. Desde la VM gráfica, el primer `curl` falló (puerto bloqueado). Luego se abrió el puerto 8080 y el segundo `curl` respondió exitosamente.

![Estado del Firewall](img/s2_firewall_estado.png)
![Curl fallido](img/s2_firewall_curl_falla.png)
![Curl exitoso](img/s2_firewall_curl_exito.png)

---

## 4. Llave SSH y actualización

**Comandos usados:**
```bash
ssh-keygen -t ed25519
ssh-copy-id marco@192.168.56.101
ssh marco@192.168.56.101
sudo apt update && sudo apt upgrade -y
```

**Explicación:**
Se generó un par de llaves en `g03-grafica` y se copió la pública a `g03-consola`. Ahora el acceso por SSH es sin contraseña. Se actualizó todo el sistema operativo.

![Ingreso por llave SSH](img/s2_llave_ssh.png)
![Actualización del sistema](img/s2_actualizacion.png)

---

## 5. Script Gráfico (Fedora)

**Explicación:**
Se creó el script `organizar_descargas.sh` que organiza archivos por extensión usando una función, un `if`, un ciclo `for` y comentarios. Se configuró un lanzador `.desktop` para ejecutarlo desde el menú de aplicaciones de Fedora.

**Código en el repositorio:** [organizar_descargas.sh](scripts/organizar_descargas.sh)


**Captura del código:**
![Código Script Gráfico](img/s2_script_grafico_codigo.png)

**Captura del ícono en el menú:**
![Ícono en el menú](img/s2_script_grafico_icono.png)

**Captura de la ejecución:**
![Ejecución del script](img/s2_script_grafico_ejecucion.png)

---

## 6. Script de Consola (Ubuntu)

**Explicación:**
Se creó el script `backup_proyecto.sh` que realiza una copia de seguridad comprimida de `/srv/proyecto`. Incluye validaciones (si falta el argumento, si el directorio no existe) y devuelve códigos de salida distintos de cero (`exit 1`, `exit 2`, `exit 3`) si falla.

**Código en el repositorio:** [backup_proyecto.sh](scripts/backup_proyecto.sh)

**Captura del código:**

![Código Script Consola](img/s2_script_consola_codigo.png)

**Caso que falla (sin argumento):**

![Fallo del script](img/s2_script_consola_falla.png)

**Caso que funciona:**
![Éxito del script](img/s2_script_consola_exito.png)

---

## 7. Procesos

**Explicación:**
Se demostraron los comandos `ps`, `top`, `pstree`, `pgrep`, `kill`, `pkill`, `nice` y `renice`. Se leyeron datos de `/proc`. Se capturaron los 4 estados de los procesos: **R** (Running), **S** (Sleeping), **T** (Stopped) y **Z** (Zombie). El zombi se generó con el script `zombi.py`, donde el padre hace `fork()` pero nunca llama a `wait()`, dejando al hijo como `<defunct>`.

**Código en el repositorio:** [zombi.py](zombi.py)

**Captura de los estados (R, S, T, Z):**

![Estados de procesos](img/s2_procesos_estados.png)

**Captura de comandos (pstree, pgrep, renice, /proc):**
![Comandos de procesos](img/s2_procesos_comandos.png)

---

## 8. Docker Engine

**Explicación:**
Se instaló Docker Engine usando la guía oficial para Ubuntu (`apt`). Se agregó al usuario `marco` al grupo `docker`, lo que permite ejecutar comandos sin `sudo`. **Nota:** Pertenecer a este grupo equivale a tener privilegios de root en el anfitrión, por lo que no debe considerarse una medida de seguridad.

Se ejecutó `hello-world` exitosamente y se verificó la ruta de almacenamiento de Docker.

**Captura de instalación y configuración:**

![Instalación de Docker](img/s2_docker_instalacion.png)

**Captura de `hello-world` sin sudo:**

![Hello World Docker](img/s2_docker_hola_mundo.png)

---

## Video del Sprint 2

[Enlace al video en YouTube](AQUI_PEGAS_EL_ENLACE_DE_YOUTUBE)
