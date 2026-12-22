# Review of QuantumGroupsAtRootsOfUnity (pull request #7803 at c4fd0ee)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `7c6feff`. Accepted with no findings: the corrected route of 9.3 is sound, and both counterexamples it answers hold (for `PGL₂` at `ℓ = 4` no wall carries a weight, and for `E₈` at `ℓ = 30` the only lower wall of the alcove of `θ + ρ` carries no dominant weight). The replacement argument for `E₈` is sound over every field, as the mixed-case item now says: computed on the 120 positive roots, the Gram determinant is `v⁻⁸Φ₆₀(v)`, its minor without node 2 is `[8]` and `d_θ(q) = −1`. There is one small correction (the exception item omits the data that make two of its steps checkable), no format notes, and nothing left for a human to decide.

## C01 — The exception item says `T(ω₁), …, T(ω₇)` are negligible "by the route above", which has just excluded `E₈` at `ℓ = 30`, and it gives the Gram matrix without its basis

The sentence at lines 1217–1218 asserts that `T(ω₁), …, T(ω₇)` are negligible "by the route above", but that route has just excluded `E₈` at `ℓ = 30`. An implementer therefore has to work out for themselves which of the seven weights lie on walls and which wall the others are translated off. The next sentence (lines 1218–1220) gives "the Gram matrix" of the form on `Δ(θ)₀` without naming the basis, and the reason for corank one is not stated.

The facts, computed on the 120 positive roots:

- `ω₁ + ρ`, `ω₂ + ρ` and `ω₃ + ρ` pair to `30` with the roots of heights 28, 27 and 26, so they lie on walls.
- `ω₄, …, ω₇` lie on no wall.
- For `i = 4, …, 7`, the weight `(9 − i)ω₈ + ρ` lies on exactly one wall, `⟨x, β^∨⟩ = 30` with `β` the root of height `21 + i`. It is on the same side as `ωᵢ + ρ` of every other hyperplane, and below it.
- On the basis `Fᵢx_(αᵢ)` the contravariant form has `[2]` on the diagonal and `±1` at the edges, and its minor without node 2 is `[8]`, which is nonzero at `q`.

The description of the pull request already says all this. One added clause would carry it into the README: "(`ω₁, ω₂, ω₃` lie on walls; for `i = 4, …, 7` the alcove of `ωᵢ` has a lower wall through `(9 − i)ω₈ + ρ`)", together with "on the basis `Fᵢx_(αᵢ)` … its minor without node 2 is `[8]`, nonzero at `q`, so it has corank one".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.3 route: simply connected simple factor except `E₈`, `ℓ = 30`, so every other alcove has a lower wall with `λ + ρ`, `λ ∈ X⁺` | affine faces of `A_n`, `E₈` at 31, `F₄` at 13, `G₂` at 7; the `H_(αᵢ,0)` faces | excess over the coefficient sum: 1, with a coefficient 1 (`A_n`); 2, with a coefficient 2 (others); `ρ − ωᵢ` on each `H_(αᵢ,0)` face | holds | none |
| `PGL₂` at `ℓ = 4`: no wall carries a weight of `X` | `X = ℤα`, `λ = aα` | `⟨λ + ρ, h⟩ = 2a + 1` is odd, walls at `4ℤ`; `2α` has value 5, outside `C_4 = {0, α}` | holds | none |
| `T(ν) ∣ T(λ) ⊗ T(γ)` with `γ` outside `C_ℓ` | `SL₂`, `ℓ = 2`: `ν = 2`, `λ = 1`, `γ = 1` | `C_2 = {0}`; `T(1) ⊗ T(1)` has Weyl factors `Δ(2)`, `Δ(0)` and dimension 4, the same as `T(2)` | holds | none |
| `E₈`, `ℓ = 30`: `C_ℓ = {0}`; the only lower wall of `θ + ρ` is `⟨x, θ^∨⟩ = 30`, with no dominant `λ + ρ` on it | all 120 positive roots | `⟨θ + ρ, θ^∨⟩ = 31`, every other value ≤ 29; `Σ cᵢyᵢ ≥ 29` with least coefficient 2, so 30 is unattainable | holds | none |
| `T(ω₁), …, T(ω₇)` negligible by the route | each `ωᵢ` | `ω₁`–`ω₃` take the value 30 at heights 28, 27, 26; `ω₄`–`ω₇` have lower walls through `5ω₈`, …, `2ω₈` (+ `ρ`) | holds | C01 |
| Gram determinant `v⁻⁸Φ₆₀(v)`, corank one at `q` | basis `Fᵢx_(αᵢ)` | `det(v·C) = Φ₆₀(v)` at `v = 2, …, 21`; the `A₇` minor equals `v⁷[8]` (21845 at `v = 2`); `q¹⁶ ≠ 1` since `ord q = 60` | holds | C01 |
| `dim Ext¹(Δ(0), Δ(θ)) = 1`; `T(θ)` has factors `Δ(θ)`, `Δ(0)` | long exact sequences on `0 → L(0) → Δ(θ) → L(θ) → 0` | `Ext¹(L(θ), L(0)) ≅ Hom(L(0), L(0)) = k`; the only dominant weights `≤ θ` are `θ` and `0` | holds | none |
| `quantumDim T(θ) = −1 + 1 = 0` | `q = e^(2πi/60)` | `8 + Σ_(β ∈ Φ) q^(2 ht β) = −1.000`; the Weyl product also gives `−1.000`; `θ = s_(θ,1)·0` | holds | none |
| mixed case: the `E₈` argument holds over every field | `char k = p`, `p ∤ 30` | `q` is a primitive 60th root, so `Φ₆₀(q) = 0`, `[8]_q ≠ 0` and `d_θ(q) = −1` in `k` | holds | none |
| 9.3 statement (unchanged): non-negligible iff `λ ∈ C_ℓ` | `E₈` at 30; `SL₂` at 2 | only `T(0)` survives in both; `T(1)` lies on a wall, and `T(2) = T(1) ⊗ T(1)` is negligible | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.3 route | 1.7 | yes | yes | `Rep_q(G)` inside `Rep_q(G_sc × torus)`, preserving `T(λ)` and quantum dimensions; factorwise as in 9.5 |
| 9.3 route | 7.3 | yes | yes | blocks on walls have quantum dimension 0 |
| 9.3 route | 7.2, 8.2 | yes | yes | blocks and tensor closure, the inputs of translation off the wall |
| 9.3 exception | 9.1 | yes | yes | negligible morphisms form a tensor ideal |
| 9.3 mixed case | 9.3 exception item | yes | yes | holds over every field (row above) |

- Source locators checked against the text: Sawin2006 Theorem 2 (line 816), Lemma 10 (line 910), Lemma 11 with `γ ∈ Λ_l` (line 932), proof of Theorem 2 (lines 956–984); venue JKTR 15 (2006) 1245–1277, DOI 10.1142/S0218216506005160, through Crossref.
- Cross-roadmap citations: the changed text cites no other roadmap. AffineLieAlgebraTensorCategories §5.2 (open) cites 9.3 for `(E₈, 1)`, that is `ℓ = 31`, which the change leaves on the general route (excess 2).
- Duplication: no layer, item or id is removed or renamed (the merge-base README has 11 layers, all kept). The other open pull request that changes this README leaves 9.3 as at the merge base and merges cleanly.
- Overlap check: searched KacMoodyPartII, TemperleyLieb, SpidersAndWebs (main), QuantumEnvelopingAlgebras and AffineLieAlgebraTensorCategories (open) for translation functors and the alcove description. None owns them; the alcove description is 9.3's own, and the change adds no object.
- Fingerprint: one unit (9.3), recorded and read as editorial. At base and head, the statement and the mixed-case statement are unchanged and only the route changed, so editorial is right.
- Downstream use: 9.3 (`char k = 0`, Sawin's bound, `T(λ)` non-negligible iff `λ ∈ C_ℓ`), 5 clauses: `T(λ)` → 8.1–8.2; negligibility → 9.1–9.2; `C_ℓ` → 0.3; walls of quantum dimension 0 → 7.3, 0.4; off-wall summands → 7.2, 8.2, reduction 1.7, and for `E₈` at 30, 1.5, 8.1 and 0.4.
- Automatic checks: the full gate is OK (every key 0, including the supplier-gap check). Dependency check: `depcheck: 77 roadmaps, 273 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7c6feffdfb46`. `Suggested.lean` (unchanged) elaborates with 19 `sorry` warnings and no errors.
- Filed text: none found.

Source independence: changed passages only: 9 passages (the four new sentences of the route, the four of the exception item and the sentence added to the mixed case) compared with 1 source (Sawin2006 §4: Theorem 2, Lemmas 9–11 and the proof of Theorem 2). They share no run of five or more words; one four-word run, "a lower wall whose", is standard vocabulary. Contents not compared: no layer is added, removed or reordered.

Research link: 9.3 is the alcove description of Andersen (1992) and Sawin (2006), the step by which Sawin finds the simple objects of the semisimplified tilting category at a root of unity on the way to its modularity. AffineLieAlgebraTensorCategories §5.2 uses it for `(E₈, 1)`. Based on the README's 9.3 and references, and on Sawin's text as read.

Scope: mainstream mathematics — the change corrects a proof route and adds no target or source; 9.3 rests on Sawin, J. Knot Theory Ramifications 15 (2006), 1245–1277 (venue verified through Crossref), and Andersen, Comm. Math. Phys. 149 (1992), whose venue is as the README gives it.

## Not verifiable

- Andersen 1992 (Comm. Math. Phys. 149) is not in the sources cache. The change keeps the pointer to it at the head of the route and adds no locator into it.
- Andersen, arXiv:1802.08706, §§5–6 was not re-read: the sentence added to the mixed case routes `E₈` at `ℓ = 30` through this roadmap's own argument, not through Andersen's.

## Filed text

Filed text: none found.

## Source issues

- **Error** in Sawin2006 at the proof of Theorem 2, p. 22: the source says some fundamental weight always pairs to 1 with the highest coroot; it should exclude `E₈`, whose coefficients are 2, 3, 4, 6, 5, 4, 3, 2, so that at `l′ = 30` the affine wall carries no dominant weight; affects the proof.
- **Gap** in Sawin2006 at the proof of Theorem 2, p. 21: the source says `µ − λ` is Weyl conjugate into the principal alcove, as Lemma 11 needs; this fails when the alcove is small (`sl₂`, `l′ = 2`: `µ = 2`, `λ = 1`, alcove `{0}`); affects the proof.
- **Misprint** in Sawin2006 at the proof of Theorem 2, p. 22, case `F₄`: the source says the level exceeds `12 − h`; it should say it exceeds `12 = h`; affects nothing.

## For the human reviewers

- none
