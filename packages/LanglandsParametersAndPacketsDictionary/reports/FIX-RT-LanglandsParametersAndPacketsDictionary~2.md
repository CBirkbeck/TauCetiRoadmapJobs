# FIX-RT-LanglandsParametersAndPacketsDictionary~2

Repair of red-team round 2. Both passes asked for changes. Between them there are 2 findings (P2,
one in each pass), 1 small correction raised by both passes, and 3 format notes, one of them raised
by both passes. I checked every item against the suppliers on main, the pinned libraries and the
cached texts. Five sections follow: four applied and one not actionable in this package. Pass a's
report lists its finding as F01 and calls it S01 in its body and tables; it is the same item.

## RT-LanglandsParametersAndPacketsDictionary~2a/F01 (P2) — applied

§7.3: infinite places now take the contragredient `recGL(μ_{i,v}^∨)`, with one sentence on the
normalizations and one on the geometric family `(ψ_v^∨)`; *Needs* gains §0.1. Checks: the
`|·|_𝔸^{it}` witness and a new unitary `(z/z̄)^{∓k}` Check. Pattern: §0.1's last Check rewritten
(the components of `2 ∈ ℚˣ` give norm product 1, the mixed rule 4); one Conventions sentence.

## RT-LanglandsParametersAndPacketsDictionary~2b/F01 (P2) — applied

§1.3: "If `Z(G)` is connected" → "If `Z(G)` is a torus" (`μ_p` is connected in characteristic p).
`SL₂` Check: "not connected" → "not a torus", plus the `𝔽₂((t))` negative control
(`|H¹(F, PGL₂)| = 2`, `|B(SL₂)_basic| = 1`). Supplier contracts: "(connected-centre surjectivity)"
→ "(surjectivity … when `Z(G)` is a torus)", as BunGAndNewtonStrata §1.44 states.

## RT-LanglandsParametersAndPacketsDictionary~2a/C01, RT-LanglandsParametersAndPacketsDictionary~2b/C01 (small correction) — applied

§4.2: "essentially tempered if its image in `Ĝ_ad(ℂ)` is relatively compact" → "if the image in
`Ĝ_ad(ℂ)` of the `Ĝ(ℂ)`-coordinate of `φ(W_F)` is relatively compact". The Steinberg parameter of
`GL₂` is then essentially tempered, as the fourth Check and the theorem need. The `Suggested.lean`
docstring speaks of homomorphisms of `W_F` and is already unambiguous, so it is unchanged.

## RT-LanglandsParametersAndPacketsDictionary~2b/N01 (format note) — applied

§1.6: "for finite multiplicative Z" → "for finite multiplicative Z split over E, so that
`Gal(E/F)` acts on `Hom(μ_n, Z)` and its norm is defined". This is Kaletha's "suitable `(E/F, n)`"
before (3.3) (`kaletha-rigid` lines 479–486). The Check below the bullet uses `Z = μ₂`, which is
split over every E, so it stands.

## RT-LanglandsParametersAndPacketsDictionary~2a/N01, RT-LanglandsParametersAndPacketsDictionary~2b/N02 (format note) — not actionable in this package: the second of the two ReductiveGroups §9D.10 adders to merge renumbers, and no edit here decides which merges first

On main (10b6e83), `### 9D.9` is still the last unit of Layer 9D, so the addition keeps the next
free id, as the rule asks. Pass b says this needs no change, and the reason given in round 1
still holds. The worker renumbers the unit and its citations at the port if the open revision of
ReductiveGroups merges first.

## Checks run

- **Elaboration:** `lake env lean packages/LanglandsParametersAndPacketsDictionary/Suggested.lean`,
  run from the content checkout, exited 0 with no output in about 3 s. `Suggested.lean` is
  unchanged and still declares nothing.
- **`#check @name` scratch file:** not applicable, because the file has no declaration.
- **Dependency check** (the brief's command), output:

  ```
  depcheck: 24 roadmaps, 108 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line. The counts match both reviews, so no new supplier was added.
- **Scratch gate** (README, `Suggested.lean` and `metadata.toml` on top of the unedited copy):
  every count is 0, and the result is `OK`.
- **`roadmaps resolve`:** the only lead is `AutomorphicLFunctionsAndLocalFactors §AL.4.1.3`, which
  is this package's own supplier addition. No Lean names were reported.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | BunGAndNewtonStrata §1.44 | yes (main, line 996) | yes | "If `Z(G)` is a connected torus, `B(G)_basic → B(G_ad)_basic ≅ H¹(E, G_ad)` is surjective"; equal characteristic is covered there |
| 1.3 | BunGAndNewtonStrata §1.11, §1.18 | yes | yes | `B(G)_basic ≅ π₁(G)_Γ`, used in the `𝔽₂((t))` Check |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes (main, *classical-llc-normalization*) | yes | "reciprocity sends a uniformizer to arithmetic Frobenius"; rank one: the scalar a acts by `det r(w)` for w over a |
| 7.3 | AutomorphicFormsOnReductiveGroups §2.5 | yes (main, line 428) | yes | `recGL` commutes with contragredients; it pulls `|x|^s sgn(x)^ε` back along `norm` (`|z|^{2s}` at z); at `n = 1` it is character theory |
| 7.3 | §0.1 (own) | yes | yes | the normalization Check |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 bullet, `Z(G)` a torus | `GL₂`; `PGL₂` (rank-0 torus); `SL₂/𝔽₂((t))`; `SL₂/ℚ_p` | `B(GL₂)_basic = ℤ` onto `H¹(PGL₂) = ℤ/2` (slopes 0, ½); `π₁(PGL₂)_Γ = ℤ/2 ≅ H¹`; `μ₂` connected, not a torus, `1 < 2`; `μ₂` disconnected | holds; old wording false at `𝔽₂((t))` | hypothesis |
| 1.3 Check, `SL₂` | `F = 𝔽₂((t))` | `x² − 1 = (x − 1)²`, one point; `Br(F)[2] = ℤ/2`; `π₁(SL₂) = 0` | true | new negative control |
| 1.6 bullet (3.3) | `Z = μ₂`, `E/F` quadratic, n = 2; Z of order 3 with Galois acting by −1, `E = K` its splitting field, n = 3 | norm 2 = 0, both sides `ℤ/2`; `ℤ/3[G]₀` is the sign module, norm `1 + σ = 0`, both sides `ℤ/3`; cubic E not splitting Z: right side undefined | holds where defined | hypothesis |
| 4.2 definition | Steinberg of `GL₂`; `χ‖·‖^s ⊕ χ‖·‖^{−s}`, `s ≠ 0` | image of `φ(W_F)` in `PGL₂` is `{1}`, essentially tempered, `a = 1`; `diag(q^{sn}, q^{−sn})` unbounded | agrees with Checks 2 and 4 | wording |
| 0.1 Check, real component | principal idele `2 ∈ ℚˣ` | arithmetic: `2 · 1 · (1/2) = 1`; geometric: `(1/2) · 2 = 1`; mixed: `2 · 2 = 4` | only the uniform rules are coherent | rewritten |
| Conventions sentence | complex place, `x ∈ ℂˣ ↦ x⁻¹ ∈ W_ℂ` | `‖x⁻¹‖ = |x|_ℂ⁻¹` | uniform with the finite places | new sentence |
| 7.3 localization, `GL₁` | `χ = |·|_𝔸^{it}`, `t ≠ 0` | finite: `|ϖ|^{it}` at `Fr_arith`, so `‖·‖^{−it}`; real: `recGL(|·|^{−it}) = |N|^{−it} = ‖·‖^{−it}`; old real: `‖·‖^{it}` | coherent | definition |
| 7.3 geometric remark | same χ | geometric finite `‖·‖^{it}`, real `χ ∘ N = ‖·‖^{it}`, which is `(‖·‖^{−it})^∨` | `(ψ_v^∨)` | new sentence |
| 7.3 first bullet | conjugate self-dual μ | `recGL(μ^∨) = recGL(μ)^∨`, and `(μ^∨)^∨ = μ` | still (conjugate) self-dual | none |
| 7.3 split-place bullet | E real at a split infinite v | `recGL(μ_w̄^∨) = recGL(μ_w) = recGL(μ_w^∨)^∨` | `ψ_w̄ ≅ ψ_w^∨` | none |
| 7.3 new Check, self-dual | `SO_{2n+1}`, `1 ⊠ ν_{2n}`; `μ ⊞ μ^∨` | trivial character unchanged; the two summands swap | `ψ_v` unchanged | new Check |
| 7.3 new Check, unitary | χ of imaginary quadratic E, `χ_∞ = (z/z̄)^k`, `k = 1`, `z = e^{iπ/4}` | `z/z̄ = i`: new value `i⁻¹ = −i`, `recGL(χ_∞)` gives `i` | differ | new Check |

## For the maintainer

- No Lean name, section id or layer id changed. `additions.json`, both additions, `sources.toml`,
  `metadata.toml`, `Suggested.lean` and `design/plan.json` are unchanged.
- §7.3 now localizes at infinite places through the contragredient of `recGL`, so the family is
  arithmetic at every place. A consumer comparing with a source that normalizes geometrically
  (uniformizers to geometric Frobenius, as Haines §4 does) gets `(ψ_v^∨)` instead. For the self-dual
  parameters of symplectic and orthogonal groups the two families agree; for unitary groups they do
  not, as the new Check shows.
- The pattern search for F01 of pass a found no other place that pairs the arithmetic Artin map
  with `recGL` across places. Layers 0–6 are stated at one place, and §§7.1–7.2 and the AL.4.1.3
  addition use only unramified finite places.
- Pass b's question about how Kaletha's duality and the κ of BunGAndNewtonStrata §1.11 compare is
  not a finding. The `GL₂` Checks of §§1.9 and 5.3 fix the roadmap's own convention, so I changed
  nothing.
- Ownership: this round adds no new object. The localization stays this roadmap's own §7.3, and
  the corrected hypothesis is BunGAndNewtonStrata's own, as stated in §1.44.
