#!/usr/bin/env bash
set -e
rm -rf dist
mkdir -p dist
cp -a . dist/
rm -rf dist/.git dist/dist
