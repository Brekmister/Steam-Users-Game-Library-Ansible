#!/bin/bash

containerName="ansible-steam"
imageName="localhost/ansible-basic:3.11-trixie"

containerInspectResult="$(docker container inspect $containerName 2>&1) | jq '.[].State.Status'"

if [[ $containerInspectResult == *"no such container"* ]]; then
    imageInspectResult="$(docker image inspect $imageName 2>&1) | jq '.[] | type'"
    if [[ $imageInspectResult == *"image not known"* ]]; then
     docker build -t $imageName .
    fi
    docker run -it --workdir "/ansible" --name $containerName -v "$PWD:/ansible:z" $imageName /bin/bash
elif [[ $containerInspectResult == *"running"* ]]; then
    docker exec -it $containerName /bin/bash
else
    docker start -ia $containerName
fi