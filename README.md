# Godot Web Docker Image

Static container for the Godot web build published at:

`https://github.com/dottox/lab-videojuegos-2026/tree/main/builds/web`

Build:

```sh
docker build -t lab-videojuegos-web .
```

Run:

```sh
docker run --rm -p 8080:8080 lab-videojuegos-web
```

Open `http://localhost:8080`.

Build from another ref:

```sh
docker build --build-arg REPO_REF=<commit-or-tag> -t lab-videojuegos-web .
```
