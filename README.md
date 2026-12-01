
## Baseline scan (Trivy, before hardening)
| Image | HIGH+CRITICAL | Note |
|---|---|---|
| nginx:1.14 | N | Debian 9.8, end of life |
| mysql:5.7 | M | Oracle Linux 7.9, end of life, count is a lower bound |

## Baseline scan (Trivy, before hardening)
| Image | HIGH+CRITICAL | Note |
|---|---|---|
| nginx:1.14 | 113 | Debian 9.8, end of life |
| mysql:5.7 | 110 | Oracle Linux 7.9, end of life, count is a lower bound |

Command: `trivy image --scanners vuln --timeout 15m --severity HIGH,CRITICAL -f json <image>`
Goal for week 2: hardened images with a measurable drop, enforced by a CI gate.




> The lab contains intentionally vulnerable containers (privileged mode, mounted Docker socket, weak DB password). Run it only in an isolated VM. Never expose it to a network.
