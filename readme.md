# Knote

Aplicacion Spring Boot para crear notas con texto Markdown e imagenes. El texto se almacena en MongoDB y las imagenes se almacenan en MinIO. La aplicacion esta preparada para ejecutarse localmente con Docker Compose y dentro de un cluster Kubernetes local con Minikube.

## Requisitos

- Docker Desktop
- Git
- Minikube
- kubectl
- Cuenta de DockerHub

## Ejecutar Localmente Con Docker Compose

Construir y levantar MongoDB, MinIO y Knote:

```bash
docker compose up --build -d
```

Verificar contenedores:

```bash
docker compose ps
```

Abrir la aplicacion:

```text
http://localhost:8080
```

Detener todo:

```bash
docker compose down
```

## Imagen Docker

Construir la imagen:

```bash
docker build -t samdg441/knote:2.0.0 -f dockerfile .
```

Subir la imagen a DockerHub:

```bash
docker push samdg441/knote:2.0.0
```

Repositorio DockerHub:

```text
https://hub.docker.com/r/samdg441/knote
```

## Despliegue En Minikube

Iniciar Minikube:

```bash
minikube start --driver=docker
```

Verificar estado:

```bash
minikube status
kubectl cluster-info
```

Desplegar MongoDB, MinIO y Knote:

```bash
kubectl apply -f kube
```

Verificar pods y servicios:

```bash
kubectl get pods
kubectl get svc
```

Obtener la URL de la aplicacion:

```bash
minikube service knote --url
```

Escalar la aplicacion:

```bash
kubectl scale --replicas=2 deployment/knote
kubectl get pods -l app=knote
```

Eliminar los recursos del cluster:

```bash
kubectl delete -f kube
minikube stop
```

## Evidencias Para La Entrega

Tomar capturas de pantalla de:

1. `minikube status` mostrando el cluster activo.
2. `kubectl get pods` mostrando `knote`, `mongo` y `minio` en estado `Running`.
3. `kubectl get svc` mostrando el servicio `knote`.
4. URL generada por `minikube service knote --url`.
5. Aplicacion abierta en el navegador desde Minikube.
6. Creacion de una nota de texto.
7. Subida de una imagen.
8. Nota publicada mostrando texto e imagen.
9. DockerHub mostrando la imagen `samdg441/knote:2.0.0`.
10. Repositorio GitHub con los cambios subidos.

## Links De Entrega

Repositorio GitHub:

```text
https://github.com/samdg441/Knote
```

Repositorio DockerHub:

```text
https://hub.docker.com/r/samdg441/knote
```