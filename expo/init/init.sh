#!/bin/bash

set -eou pipefail

## front

if [ ! -f "src/front/package.json" ]; then
  docker compose run --rm front npx --yes create-expo-app@latest . --no-install --template blank-typescript
  cp -r init/front/* src/front/
  rm -rf src/front/.git
  docker compose run --rm front bun install
else
  echo "already front project"
fi
