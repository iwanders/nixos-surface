
Simple docker container to build this stuff from Debian.

Start the container with:
```
docker compose up -d
```

Enter container with
```
docker exec -it docker-nix-1 bash
```

This repo is mounted at `/repo`, so we can then do
```
cd /repo
./build_toplevel.priv.sh
```

to build the closure.
