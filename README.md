# NBrain Official Dev Containers Features (`ghcr.io/nbrain-studio/devcontainer-features`)

OCI-compliant **Development Container Features** (`containers.dev` specification) for **GitHub Codespaces, VS Code Dev Containers, JetBrains Gateway, and DevPod**, engineered by **Eng. Nadeem Mohamed Badr El-Din** ([nadeembadr.com](https://nadeembadr.com/about/) · ORCID [`0009-0005-5836-2631`](https://orcid.org/0009-0005-5836-2631)) at **NBrain** ([nbra.in](https://nbra.in/)).

## Usage in `.devcontainer/devcontainer.json`
```json
{
  "image": "mcr.microsoft.com/devcontainers/python:3.12",
  "features": {
    "ghcr.io/nbrain-studio/devcontainer-features/mena-compliance:1": {
      "defaultCountry": "SA"
    }
  }
}
```
