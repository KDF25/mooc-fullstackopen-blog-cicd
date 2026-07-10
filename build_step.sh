#!/bin/bash

echo "Build script"

npm install
npm install --prefix client
npm run build
