# Jenkins Vion build worker

The optional `vion-build` service builds Vion project code and processes
Blender assets on the `vion-build` Jenkins node. It runs as UID/GID
1000:1000, has its own `portfolio-agent-work` volume, drops all Linux capabilities,
and uses `no-new-privileges`. The existing `portfolio-agent-work` volume name is
retained to preserve any workspaces created before the worker was renamed.

It joins only the existing Compose `internal` network, publishes no ports, and
connects to `http://jenkins:8080/` using inbound WebSocket. This needs no published
TCP agent port (50000). The network is named `internal` but is not configured with
Docker's `internal: true`; outbound Git, npm, and Git LFS downloads remain available.
The worker has no Docker socket, Docker CLI, host bind mounts, or controller home
volume. It can still reach other services on that shared network.

The main `jenkins` controller keeps its existing writable
`/var/run/docker.sock:/var/run/docker.sock` mount and Docker tools for existing
container-management jobs. Do not move those jobs to this worker or change the
controller's executor configuration as part of this setup.

## Pinned tools

The worker currently targets **linux/amd64**. Compose selects that platform and the
Dockerfile rejects other target architectures.

| Component | Pin | Verification |
| --- | --- | --- |
| Jenkins inbound agent / Java 21 | `3391.va_37fa_a_305d6d-3-jdk21` | Base image SHA-256 digest in Dockerfile |
| Git LFS | `3.8.0`, bundled in the base image | Base image digest and build-time version check |
| Node.js / bundled npm | `22.23.3` | SHA-256 before extracting the upstream archive |
| Blender LTS | `4.5.14` | SHA-256 before extracting the upstream archive |

The image also includes Git, Python 3, make, g++, and Blender's runtime libraries.
Additional Debian packages use Debian's signed repositories; their patch versions
can change on rebuild. Tool archive versions and hashes are pinned in
`platform-stack/vion-build/Dockerfile`. When updating a tool, update
its version and checksum together; changing the Blender release series also
requires updating its download directory.

Upstream references:

- [Pinned Jenkins image metadata](https://hub.docker.com/v2/repositories/jenkins/inbound-agent/tags/3391.va_37fa_a_305d6d-3-jdk21)
- [Pinned Jenkins image source and bundled Git LFS version](https://github.com/jenkinsci/docker-agent/blob/3391.va_37fa_a_305d6d-3/debian/Dockerfile)
- [Jenkins inbound agent configuration](https://github.com/jenkinsci/docker-agent/blob/3391.va_37fa_a_305d6d-3/README_inbound-agent.md)
- [Node.js checksums](https://nodejs.org/dist/v22.23.3/SHASUMS256.txt)
- [Blender checksums](https://download.blender.org/release/Blender4.5/blender-4.5.14.sha256)

## 1. Create the Jenkins node

In Jenkins at `http://jenkins.vion.test/` (or `http://localhost:8081/`), open
**Manage Jenkins > Nodes > New Node** and create a **Permanent Agent**:

- Name: `vion-build`
- Number of executors: `1`
- Remote root directory: `/home/jenkins/agent`
- Labels: `vion-build`
- Usage: **Only build jobs with label expressions matching this node**
- Launch method: **Launch agent by connecting it to the controller**
- Enable **Use WebSocket** if the UI offers that option. Compose also sets
  `JENKINS_WEB_SOCKET=true`.
- Availability: **Keep this agent online as much as possible**

Save, then open the offline node's page and copy its inbound agent secret. Use
the node secret shown with `-secret`, not a Jenkins user password or API token.
Do not change the controller's public Jenkins URL; the worker uses its own
internal connection URL.

## 2. Store the secret locally

Run from the platform repository in WSL. Compose 2.24.0 or newer is required for
the optional `env_file` syntax (the inspected host has Compose 5.0.2).

```bash
cd /home/baelint/Vion/vion-project
mkdir -p .secrets
# Preserve any existing file; this copies only on first setup.
(umask 077; cp -n platform-stack/vion-build/agent.env.example .secrets/vion-build.env)
chmod 600 .secrets/vion-build.env
nano .secrets/vion-build.env
```

Fill the empty `JENKINS_SECRET=` value with the secret from the node page.
The local file is ignored by Git and lies outside the image build context.
During the rename, any existing `.secrets/portfolio-build-agent.env` was copied to
`.secrets/vion-build.env` only if the new path did not already exist. The original
file remains ignored and preserved; Compose now reads `.secrets/vion-build.env`.
The tracked example deliberately has an empty value. Do not add a real secret to
Compose, Docker build arguments, the Dockerfile, or documentation.

Compose reads this file only into the worker's container environment; no
`--env-file` flag or shell export is needed. Docker administrators can inspect
container environment variables. Use `config --quiet` for validation because a
fully rendered Compose configuration can reveal the secret.

The worker is disabled without the profile. The env file is optional for config
validation before setup; the entrypoint refuses to launch the agent with an empty
or missing secret.

## 3. Validate, build, publish, and start when ready

The registry image name is:

```text
registry.vion.test:80/vion/vion-build:node22.23.3-blender4.5.14
```

Before pushing, make sure the registry is reachable through the platform's
Traefik route. The registry container alone does not publish a host port.

- Start the existing Traefik and registry services yourself if needed:
  `docker compose up -d --no-deps --no-build traefik registry`.
- Make `registry.vion.test` resolve to the platform host on both the CLI machine
  and the Docker daemon host, using your team DNS or hosts configuration.
- Merge `"insecure-registries": ["registry.vion.test:80"]` into the daemon's
  existing JSON settings without replacing other settings. Apply that change
  with a Docker daemon restart when you are ready; this can interrupt containers.
  See [registry setup](registry.md).
- Check resolution and the routed endpoint:

```bash
getent hosts registry.vion.test
curl --fail --show-error http://registry.vion.test:80/v2/
```

The endpoint should return HTTP 200 with `{}`. The read-only check during the
rename found the registry running, but no running Traefik service in this Compose
project, no WSL DNS resolution for this name, and no explicit daemon HTTP registry
entry. Those host settings were not changed.


These are operator commands. Editing this configuration does not start anything.

```bash
cd /home/baelint/Vion/vion-project
docker compose config --quiet
docker compose --profile vion-build config --quiet
docker compose --profile vion-build build vion-build
docker compose --profile vion-build push vion-build
docker compose --profile vion-build up -d --no-deps --no-build vion-build
docker compose --profile vion-build logs --tail=100 vion-build
```

The existing controller must already be running. The build creates a local image
with the registry tag; the push stores it in the registry. Building alone does
not upload the image. You can skip the push and start from the local image while
registry connectivity is being configured.

`--no-deps` keeps the start operation limited to the worker. No controller or
full-stack restart is needed for this addition. The build verifies archive hashes
and checks Node.js, npm, Git, Git LFS, Java, and headless Blender before producing
the image. `pull_policy: missing` lets another configured host fetch a published
image when it has no local copy.

To fetch a published image explicitly on another host with this Compose project
and its own local node secret configuration, use:

```bash
docker compose --profile vion-build pull --policy always vion-build
docker compose --profile vion-build up -d --no-deps --no-build vion-build
```

Run only one agent container for a given Jenkins node name. For simultaneous
workers on multiple hosts, create distinct Jenkins node names and secrets while
sharing the `vion-build` label.

If you choose to restart the existing platform yourself, use `docker compose
restart`, then the worker start command above. A restart alone does not create a
new service or apply Compose configuration changes. Do not use `down -v`.

After changing the worker secret, recreate only the worker so it reads the new
env file:

```bash
docker compose --profile vion-build up -d --no-deps --no-build --force-recreate vion-build
```

After an image/tool update, repeat the build and push commands, then recreate the
worker using the command above. Wait until Jenkins shows the node online.
`restart: unless-stopped` reconnects an already-created worker after daemon or
host restarts; the profile controls Compose selection, not Docker restart policy.
To stop the worker explicitly:

```bash
docker compose --profile vion-build stop vion-build
```

## 4. Route Vion jobs to the worker

Use the label explicitly in each Vion project's Jenkinsfile:

```groovy
pipeline {
  agent { label 'vion-build' }
  stages {
    stage('Verify worker') {
      steps {
        sh '''
          test "$(id -u)" != 0
          test ! -S /var/run/docker.sock
          node --version
          npm --version
          git lfs version
          blender --background --factory-startup --python-exit-code 1 --python-expr 'import bpy; print(bpy.app.version_string)'
        '''
      }
    }
    stage('Build') {
      steps {
        sh 'git lfs pull'
        sh 'npm ci'
        sh 'npm run build'
      }
    }
  }
}
```

Use each project's actual build commands and configure its SCM
credentials in Jenkins. LFS downloads require access to the repository's LFS
endpoint. Use ordinary shell steps on this node; Docker-based pipeline agents and
Docker management steps require the existing Docker-capable execution lane.
The exclusive node usage setting keeps unrelated `agent any` jobs off this node.

If the node stays offline, check that its name and secret match, the controller
is running, and the agent log reports a WebSocket connection. The expected URL
inside the container is `http://jenkins:8080/`, not `localhost:8081`.
A controller rejection of the Remoting version requires selecting a compatible
pinned agent version or planning a controller update separately.
