#!/bin/bash

containerName="ansible-steam"
imageName="localhost/ansible-basic:3.11-trixie"

containerInspectResult="$(podman container inspect $containerName 2>&1) | jq '.[].State.Status'"

if [[ $containerInspectResult == *"no such container"* ]]; then
    imageInspectResult="$(podman image inspect $imageName 2>&1) | jq '.[] | type'"
    if [[ $imageInspectResult == *"image not known"* ]]; then
     podman build -t $imageName .
    fi
    podman run -it --workdir "/ansible" --name $containerName -v "$PWD:/ansible:z" $imageName /bin/bash
elif [[ $containerInspectResult == *"running"* ]]; then
    podman exec -it $containerName /bin/bash
else
    podman start -ia $containerName
fi