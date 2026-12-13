# Sprint 3 · Cierre

En este sprint final creé una imagen propia de Docker, la publiqué en Docker Hub, desplegué esa imagen en Kubernetes usando Minikube, y completé el sitio web con las conclusiones y la declaración de IA.

**Código del Sprint:** `YN03-LMCJ`

![Código en Gráfica](img/s3_codigo_grafica.png)
![Código en Consola](img/s3_codigo_consola.png)

---

## 1. Dockerfile

**Explicación:**
Creé un `Dockerfile` partiendo de la imagen base asignada (Fedora). Instalé las herramientas requeridas usando el gestor de paquetes `dnf`: git, curl, vim (editor) y gcc/make (compilador). Además, creé el usuario `proyecto` sin permisos de administrador y configuré un comando `sleep infinity` para mantener el contenedor vivo.

**Código en el repositorio:** [Dockerfile](Dockerfile)

**Captura de la construcción (`docker build`):**
![Build de Docker](img/s3_docker_build.png)

**Captura de las imágenes (`docker images`):**
![Imágenes de Docker](img/s3_docker_images.png)

---

## 2. Contenedor

**Explicación:**
Ejecuté un contenedor interactivo con la imagen creada. Demostré el uso de `docker run` (para crear el contenedor), `docker ps` (para verlo corriendo), `docker exec` (para verificar que `git` y el usuario `proyecto` funcionan), `docker logs` (para ver la salida), `docker stop` y `docker rm` (para detenerlo y borrarlo), y `docker inspect` (para ver su configuración interna).

**Captura de ejecución y `ps`:**
![Run y ps](img/s3_contenedor_run_ps.png)

**Captura de `exec` y `logs`:**

![Exec y logs](img/s3_contenedor_exec_logs.png)

**Captura de `stop`, `rm` e `inspect`:**
![Stop rm inspect](img/s3_contenedor_stop_rm_inspect.png)

---

## 3. Docker Hub

**Explicación:**
Etiqueté la imagen con mi usuario (`marcoposadadocker/g03-fedora:v1`), la subí con `docker push` y luego la borré localmente con `docker rmi` y la volví a descargar con `docker pull` para demostrar que está pública en la nube. También escribí el README en la página de Docker Hub con la descripción del grupo, la base y las herramientas.

**URL pública en Docker Hub:**
[marcoposadadocker/g03-fedora](https://hub.docker.com/r/marcoposadadocker/g03-fedora)

**Captura del Push:**

![Docker Push](img/s3_docker_push.png)

**Captura del Pull:**

![Docker Pull](img/s3_docker_pull.png)

**Captura del README:**
![Docker README](img/s3_docker_readme.png)

---

## 4. Kubernetes (Minikube)

**Explicación:**
Instalé Minikube y arranqué el clúster con `minikube start --driver=docker` usando el usuario normal. Creé un Deployment con 2 réplicas de mi imagen de Docker Hub usando el archivo `deployment.yaml` con `command: ["sleep", "infinity"]`. Entré a un pod con `exec`, verifiqué el usuario `proyecto` y escalé a 4 réplicas. Finalmente, borré un pod y observé cómo el **ReplicaSet** lo recreó automáticamente para mantener el número deseado de réplicas.

**Código en el repositorio:**
[deployment.yaml](deployment.yaml)

**Captura de los nodos (`get nodes`):**

![Nodos K8s](img/s3_k8s_nodes.png)

**Captura de los pods (`get pods -o wide`):**
![Pods K8s](img/s3_k8s_pods.png)

**Captura de `exec` en el pod (git y whoami):**

![Exec K8s](img/s3_k8s_exec.png)

**Captura de escalado y borrado (recreación por el ReplicaSet):**
![Escalado y borrado](img/s3_k8s_escalado_borrado.png)

---

## Video del Sprint 3

[Enlace al video en YouTube](AQUI_PEGAS_EL_ENLACE_DE_YOUTUBE)
