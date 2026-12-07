# kirocrew

Mirror of the installers of [KiroCrew](https://github.com/kirodotdev/KiroCrew) by kirodotdev,
as container images and release files.

All copyrights belong to the KiroCrew authors. This repository only mirrors official release files.

## Files

| System | File | Image tag |
|---|---|---|
| macOS arm64 (Apple Silicon) | `KiroCrew-0.14.2-arm64.dmg` | `v0.14.2-mac` |
| Windows x64 | `KiroCrew-0.14.2-Setup-x64.exe` | `v0.14.2-windows` |
| Linux x64 (Ubuntu, Debian) | `KiroCrew-0.14.2-amd64.deb` | `v0.14.2-linux-deb` |

Each tag also has a `latest-...` form, for example `latest-windows`.

The upstream release publishes no file hashes.
`SHA256SUMS` holds hashes of files downloaded from the official release.
The build workflow downloads each file again and checks it against `SHA256SUMS`.

## Way 1: docker pull

Each image holds only one installer file. It needs no login.

macOS or Linux:

```sh
TAG=v0.14.2-mac
FILE=KiroCrew-0.14.2-arm64.dmg
docker pull ghcr.io/aston668334/kirocrew:$TAG
id=$(docker create ghcr.io/aston668334/kirocrew:$TAG x)
docker cp "$id":/$FILE .
docker rm "$id"
shasum -a 256 $FILE
```

Windows PowerShell:

```powershell
docker pull ghcr.io/aston668334/kirocrew:v0.14.2-windows
$id = docker create ghcr.io/aston668334/kirocrew:v0.14.2-windows x
docker cp "${id}:/KiroCrew-0.14.2-Setup-x64.exe" .
docker rm $id
Get-FileHash KiroCrew-0.14.2-Setup-x64.exe
```

## Way 2: Release

Download the files from the Releases page.

## New version

1. Add the new hashes to `SHA256SUMS`.
2. Run the **Build installer image** workflow with the new tag.
