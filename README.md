# Particle Lenia — WebGPU

A single-file WebGPU implementation of **Particle Lenia** (Mordvintsev, Niklasson, Randazzo — [znah.net/lenia](https://znah.net/lenia/), [Google Research](https://google-research.github.io/self-organising-systems/particle-lenia/)).

Unlike grid-based Lenia, matter is represented as discrete **particles**. Each particle greedily descends its own local energy gradient `−∇E`, and lifelike cells self-organize out of uniform noise.

The energy gradient is derived **analytically** and evaluated directly in a WGSL compute shader (no autodiff), `O(N²)` per step:

- `U = w_k · Σ K(r)`, kernel `K(r) = exp(−((r−μ_k)/σ_k)²)`
- `G = exp(−((U−μ_g)/σ_g)²)`, soft repulsion `R = (c_rep/2) Σ max(1−r,0)²`
- velocity `= −∇E = ∇G − ∇R = (dG/dU)·∇U + c_rep·Σ max(1−r,0)·û`

## Run

Requires a **WebGPU** browser (Chrome / Edge latest, or Safari 18+ with WebGPU enabled).

```bash
bash run.sh          # serves on http://localhost:8230/
```

Then open <http://localhost:8230/> in a WebGPU-capable browser.

## Controls

- **drag** — pan · **wheel** — zoom
- Sliders (μ_g, σ_g, μ_k, σ_k, w_k, c_rep, dt, substeps, particles, glow, color) update **live**
- **Respawn** — reseed random particles

## Implementation notes

- Positions stored in ping-pong storage buffers, swapped each substep in the compute pass
- Per-particle field value `U` stored to a buffer and used for coloring
- Rendering: instanced quads with additive blending for glow (IQ cosine palette)

Defaults follow the reference: `μ_k=4, σ_k=1, w_k=0.022, μ_g=0.6, σ_g=0.15, c_rep=1, dt=0.1`.
