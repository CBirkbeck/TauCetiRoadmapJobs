# Review of QuantumGroupsAtRootsOfUnity (pull request #7803 at 222636b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `7c6feff`. Accepted with no findings: the corrected route of 9.3 is sound, the two wall facts and the Gram minor that the last commit added to the `E₈` exception were recomputed on the 120 positive roots and hold, and the statement of 9.3 is unchanged. There is one small correction (the fingerprint-change record still names the fingerprint of the previous head, so the change to 9.3 is read as unclassified), no format notes, and nothing left for a human to decide.

## C01 — The fingerprint-change record classifies a fingerprint of 9.3 that this head no longer has

The record file `goals/fingerprint-changes/QuantumGroupsAtRootsOfUnity-ea4f1686.toml` has one entry for 9.3, `622afc4f5c06 → 2f818243187c`, kind `editorial`. The last commit reworded the exception item of 9.3, and the unit's fingerprint at this head is `96351aa657fa`. The entry therefore classifies nothing, and the content repository's check reads the change to 9.3 as unclassified.

The kind itself is right: at the merge base and at this head the statement of 9.3 and of its mixed case are word for word the same, and only the route changed. The repair is to regenerate the entry for the present fingerprint, with `tauceti-roadmap fingerprints --pr 7803 --kinds FILE` or the repository's `check_fingerprint_changes.py --base main`, keeping `editorial`.

## Verified sound

Previous review (at `c4fd0ee`): no findings; its one small correction (the exception item said "by the route above" and gave the Gram matrix without its basis) is repaired: the item now reads "negligible by the two steps above: `ω₁ + ρ`, `ω₂ + ρ`, `ω₃ + ρ` lie on walls, and for `i = 4, …, 7` …" and "On the basis `Fᵢx_(αᵢ)` of `Δ(θ)₀` … its minor without node 2 is `[8]`, nonzero at `q`".

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.3 exception: `ω₁ + ρ`, `ω₂ + ρ`, `ω₃ + ρ` lie on walls (`E₈`, `ℓ = 30`) | all 120 positive roots, Bourbaki numbering | value 30 at the roots of height 28, 27, 26 respectively; Weyl-formula `d_(ωᵢ)(q) = 0` for `i = 1, 2, 3` | holds | none |
| 9.3 exception: for `i = 4, …, 7` the alcove of `ωᵢ + ρ` has a lower wall whose open facet contains `(9 − i)ω₈ + ρ` | `i = 4, 5, 6, 7` | `(9 − i)ω₈ + ρ` has value 30 at exactly one root (height `21 + i`), where `ωᵢ + ρ` has 31; same side of every other hyperplane | holds | none |
| `ω₄, …, ω₇` on no wall | all 120 roots | no value divisible by 30; `d_(ωᵢ)(q) = −1, 1, −1, 1` | holds | none |
| only lower wall of the alcove of `θ + ρ` is `⟨x, θ^∨⟩ = 30`, with no `λ + ρ`, `λ ∈ X⁺` | all 120 roots | `⟨θ + ρ, θ^∨⟩ = 31`, next largest value 29; least value of a dominant `λ + ρ` on `θ^∨` is 29, coefficients 2, 3, 4, 6, 5, 4, 3, 2, so 30 needs a coefficient 1 | holds | none |
| Gram determinant `v⁻⁸Φ₆₀(v)`, minor without node 2 equal to `[8]` | `v = 2, 3, 5/7` (exact) | `det = Φ₆₀(v)/v⁸` and `A₇` minor `= (v⁸ − v⁻⁸)/(v − v⁻¹)` at each; `[8]_q = 0` only if `q¹⁶ = 1`, and `ord(q²) = 30 ∤ 8` | holds; corank one | none |
| `quantumDim T(θ) = −1 + 1 = 0` | `q² = e^(2πi/30)` | Weyl product gives `d_θ(q) = −1.000`, `d_0 = 1` | holds | none |
| route: `T(ν) ∣ T(λ) ⊗ T(γ)` with `γ` outside `C_ℓ` | `SL₂`, `ℓ = 2`: `ν = 2`, `λ = 1`, `γ = 1` | `C_2 = {0}`; `T(1) ⊗ T(1)` has Weyl factors `Δ(2)`, `Δ(0)`, as `T(2)` has | holds | none |
| `PGL₂` at `ℓ = 4`: no wall carries a weight of `X` | `λ = aα` | `⟨λ + ρ, h⟩ = 2a + 1` odd; walls at multiples of 4 | holds | none |
| 9.3 statement (unchanged): non-negligible iff `λ ∈ C_ℓ` | `E₈` at 30 | `C_ℓ = {0}`; `T(ω₁..ω₇)`, `T(θ)` negligible by the rows above, hence every `T(λ)`, `λ ≠ 0` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.3 | (no other roadmap) | n/a | n/a | the changed text cites only this roadmap's 1.7, 7.2, 7.3, 8.2, 9.1, 9.5, all present |

- Source locators checked against the text: Sawin2006 Theorem 2 (line 816), Lemma 11 with its hypothesis that `γ` lies in the alcove (lines 932–934), proof of Theorem 2 (lines 956–984, printed pp. 21–22), in arXiv:math/0308281v2. The seeded sample falls outside the changed and affected passages.
- Duplication and record: the merge-base README has 11 layers, all kept; no heading, id or Lean declaration is removed or added.
- Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII; nothing shared (the change adds no object). The five other open pull requests that change this README leave 9.3 as at the merge base. AffineLieAlgebraTensorCategories §5.2 and TypeAFusionReconstruction (both open) cite 9.3 for its statement, which is unchanged.
- Fingerprints: one unit changed (9.3); statement compared at base and head, identical; the record's entry is stale (C01).
- Downstream use: 9.3 (`char k = 0`, Sawin's bound, `T(λ)` non-negligible iff `λ ∈ C_ℓ`), 5 clauses: `T(λ)` → 8.1–8.2; negligibility → 9.1–9.2; `C_ℓ` → 0.3; walls of dimension 0 → 7.3, 0.4; off-wall summands → 7.2, 8.2, reduction 1.7, and for `E₈` at 30 the exception item (1.5, 8.1, 0.4).
- Automatic checks: all passed. Dependency check: `depcheck: 90 roadmaps, 372 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7c6feffdfb46`. `Suggested.lean` (unchanged) elaborates with 19 `sorry` warnings and no error. No file changed outside the folder beyond the pull request's own record file.
- The pull request's title and description agree with this head.
- Filed text: none found.

Source independence: changed passages only: 9 passages (the route's new sentences, the exception item, the sentence added to the mixed case) compared with 1 source (Sawin2006 §4), none shared; contents not compared, since no layer is added, removed or reordered.

Research link: 9.3 is the alcove description of Andersen (1992) and Sawin (2006), by which Sawin finds the simple objects of the semisimplified tilting category at a root of unity on the way to modularity; AffineLieAlgebraTensorCategories §5.2 uses it for `(E₈, 1)`. Rests on the README and on Sawin's text as read.

Scope: mainstream mathematics — the change corrects a proof route and adds no target or source; 9.3 rests on Sawin, J. Knot Theory Ramifications 15 (2006), 1245–1277 (venue verified through Crossref), and Andersen, Comm. Math. Phys. 149 (1992), whose venue is as the README gives it.

## Not verifiable

- Andersen 1992 (Comm. Math. Phys. 149) was not read: the change keeps the pointer to it at the head of the route and adds no locator into it.
- Andersen, arXiv:1802.08706, §§5–6 was not re-read: the sentence added to the mixed case sends `E₈` at `ℓ = 30` through this roadmap's own argument.

## Filed text

Filed text: none found.

## Source issues

- **Error** in Sawin2006 at the proof of Theorem 2, p. 22: the source says some fundamental weight always pairs to 1 with the highest coroot; it should exclude `E₈`, whose coefficients are 2, 3, 4, 6, 5, 4, 3, 2, so that at `l′ = 30` the affine wall carries no dominant weight; affects the proof.
- **Gap** in Sawin2006 at the proof of Theorem 2, p. 21: the source says `µ − λ` is Weyl conjugate into the principal alcove, as Lemma 11 needs; this fails when the alcove is small (`sl₂`, `l′ = 2`: `µ = 2`, `λ = 1`, alcove `{0}`); affects the proof.
- **Misprint** in Sawin2006 at the proof of Theorem 2, p. 22, case `F₄`: the source says the level exceeds `12 − h`; it should say it exceeds `12 = h`; affects nothing.

## For the human reviewers

- none
