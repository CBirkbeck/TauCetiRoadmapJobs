# Review of ArakelovGeometryAndAbelianHeights (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `7d85c93`. I recomputed every statement, proof paragraph and Check of the new §3.7, resolved its supplier sections and the Tau Ceti declarations it names, read its consumer and the description's account of this folder, and found no finding; the folder is unchanged since the previous review, which had none either. There are two small corrections (the symmetric-power part of §3.7 repeats a general construction stated elsewhere, and §3.7 cites no source although Bost's exposé in the References has this construction) and four format notes, none blocking. Nothing is left for the human reviewers to decide.

## C01 — The symmetric powers in §3.7 repeat a general construction that SlopesOfHermitianVectorBundles states and that the other open revision of this roadmap adds as §1.2a

The isometric base change of hermitian symmetric powers would be proved in two places. §3.7 (line 1000) forms `Sym^n t̄` and `Sym^n t̄^∨` as quotients of tensor powers with the quotient metrics of §1.2, its Base-change paragraph (line 1017) derives their base change from `pullbackSymmetricPowerIso` and `tildeSymmetricPowerIso`, and its last Check (line 1029) computes the norms `1, ½, 1` in `Sym²`. SlopesOfHermitianVectorBundles §1.3a states all three for every hermitian bundle (its (ii) is `‖e^α‖² = α!/n!`), but it consumes this roadmap's §§1.1–1.6, so §3.7 cannot cite it. Pull request #3027, the other open pull request that changes this README, adds the general statement here as "§1.2a Symmetric powers of a hermitian bundle"; it adds no §3.7, and the two changes to this README do not collide.

The text is correct as it stands. Whichever of the two pull requests merges second should have §3.7 cite §1.2a for the symmetric powers and their base change, and point the `Sym²` Check there.

## C02 — §3.7 gives no source, although the construction is Bost's and his exposé is already in the References

A reader who wants to compare the normalisation with the text the consumer works from has no pointer. In [Bost](https://www.numdam.org/item/SB_1994-1995__37__115_0/), §2.1.2, pp. 117–118, the Riemann form of an ample `L` gives the hermitian structure on the tangent space, normalised so that the period lattice has covolume `χ(A, L)` (which is what the second Check gives: covolume `m` for `O_E(m[0])`). §5.1.1, pp. 132–133, takes the tangent module of a semi-abelian model after a semistable extension with these metrics, defines the height of a subspace through its saturated lattice with restricted metrics, and notes independence of the extension and the model. Appendice A.4, p. 149 with its footnote 4, fixes the quotient metric on symmetric powers.

One parenthesis at the end of the first paragraph of §3.7 would do: "(Bost, §2.1.2, pp. 117–118; §5.1.1, pp. 132–133; Appendice A.4, p. 149)". Bost assumes `L` symmetric in §5.1.1; §3.7 rightly does not need it.

## N01 — In §3.7, line 1000, "the modules `Sym^n_{O_{K′}}`" lacks its argument

Read "the modules `Sym^n_{O_{K′}} Lie(𝒜′)` and `Sym^n_{O_{K′}} ω_{𝒜′}`".

## N02 — The dependency lists leave out sections that §3.7 uses

The *Needs:* line of §3.7 (line 1021) omits §2.1 and §3.1, which the second Check uses, and §3.6, which the hypotheses paragraph cites. Layer 3's Dependencies (line 1037) and the supplier contract for AbelianSchemesAndArithmeticModuli (line 1830, which lists A5.1 and A5.3–A5.4) do not name §A5.2 (`RiemannForm.hermitian`), which §3.7 now consumes. Also, in the Module paragraph (line 1013), rank `g` of `ω_{𝒜′}` comes from NeronModelsAndSemistableAbelianVarieties §1.11 rather than from the Hodge-line interface, which is about the rank-one determinant.

## N03 — The name "semistable hermitian tangent bundle" can be read as a slope-semistability claim

Bost (Appendice A.3–A.4) and SlopesOfHermitianVectorBundles use "semistable hermitian bundle" in the slope sense, and in that sense the bundle is not semistable in general: for `E₁ × E₂` with the product principal polarization, `t̄` is the orthogonal sum of two lines of normalized slopes `−h_st(E₁)` and `−h_st(E₂)` (second Check, `m = 1`). A name such as "the hermitian tangent bundle of `(A, L)` after semistable reduction" would avoid this; the consumer says "semistable tangent metric", so a rename would be made in both places.

## N04 — Untouched text: §5.3, line 1377, uses two notations in one sentence

The sentence writes `ω̄_G|_S` and then "the extension `ω_G`". One notation would do. This text is not part of the change.

## Questions for the author

- FaltingsFinitenessAndIsogenyTheoremsPartII still addresses two gaps to this roadmap at this head: `gap:hermitian-symmetric-power-slope` (`μ̂_max(SymⁿĒ) ≤ n(μ̂_max(Ē) + 2 log r)`, its line 1149) and `gap:cubist-model-symmetric-ample` (its line 1157). Neither is closed here nor named among the description's gaps that stay declared. Are they meant for a later change to this roadmap? The contracts sit in the consumer's folder, so I cannot tell what is intended.

## Previous review

The previous report read the same text of this folder (the folder is unchanged between the two heads) and had no finding. Its two small corrections and four format notes are not repaired and are restated above (C01, C02, N01–N04); its question stands, extended by the second gap.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §3.7 metric `h_τ(v,w) = H(w,v)` | `H = v w̄` on `ℂ` | `h(iv,w) = conj(i)·h(v,w)`: conjugate-linear in first argument, as Conventions demand; `h(v,v) = |v|² > 0` | holds |
| Riemann form convention (A5.2) | `H = E(Jv,w) + iE(v,w)` | `E = Im(v w̄)`, `E(i,1) = 1`, `E(Jv,v) = |v|² > 0`; linear in first variable as §3.7 says | holds |
| Conjugation condition of §1.1 | antiholomorphic `c : A_σ → A_σ̄` | `E_σ̄(cx,cy) = −E_σ(x,y)`; `H_σ̄(cx,cy) = E_σ(ix,y) − iE_σ(x,y) = conj H_σ(x,y)`; `c` is the identity on `Lie(A)⊗1` | holds |
| Base-change isometry `K″/K′` | semistable `A_{K′}`; 27.a3 from `ℚ` as control | NeronModels §3.3 gives `𝒜′⁰⊗O_{K″} ≅ 𝒜″⁰`; for additive 27.a3 the Lie map has index `≥ 3` (§3.6) | holds; control fails as it should |
| Saturated sub-bundles pull back | `F ⊂ E` with `E/F` projective | `(E/F)⊗O_{K″}` projective, generic fibre of `F⊗O_{K″}` is `W⊗K″`; `ℤ(1,1) ⊂ ℤ²` to `ℤ[i]`: quotient `ℤ[i]` | holds |
| Normalized slope invariant; `K₁, K₂` | 11.a2, `ℚ → ℚ(i)` | degree `0.3080 → 0.6160`, divided by `[K″:ℚ]`: `0.3080` both; compositum semistable, compare through it | holds |
| `t̄(L^{⊗m}) = t̄(L)(−½ log m)` | `m = 4`, `g = 1` | norms `× √m = e^{−c}`, `c = −½ log m = −log 2`; §1.1 `Ē(c)` has metrics `e^{−c}‖·‖`; slope changes by `c` | holds |
| Check 1 | `ℂ/(ℤ+iℤ)`, `O([0])` | `‖1‖ = 1`; `4H`: `‖1‖ = 2`, dual `‖dz‖ = ½`; slope drop `log 2` | true |
| Check 2 | `ℂ/Λ`, `O(m[0])` | `H = m v w̄/covol`; `‖dz‖²_dual = covol/m = ‖dz‖²_Fal/m`; `deĝ t̄^∨/[K:ℚ] = h + ½ log m`; 11.a2: `−h = 0.3080098`; lattice covolume `m = χ(L)` as in Bost §2.1.2 | true |
| Check 3 | 27.a3 | `h(E/ℚ) > h_st(E)` (§3.4, §3.6), so `−h − ½ log m < −h_st − ½ log m`; dual of `ω_{𝒜′} ⊊ ω_𝒜⊗O_{K′}` gives `Lie(𝒜)⊗O_{K′} ⊊ Lie(𝒜′)` | true |
| Check 4 | `g = 0` | `t̄ = 0`; `Sym⁰ = Ō_{K′}`, degree 0, rank 1, slope 0; `Sym^n`, `n ≥ 1`, rank 0, excluded by "positive rank" | true |
| Check 5 | orthonormal `e₁, e₂` | `e₁e₂` lifts to `(e₁⊗e₂ + e₂⊗e₁)/2`, squared norm `2/4 = ½`; `e_i²`: 1 | true |
| Downstream line (line 1742) | consumer at this head | consumer cites §3.7 at its lines 272 and 1155 for tangent height and slope independence | holds |
| C01 | Slopes §1.3a; §1.2a at #3027 | both state `α!/n!` and base change for every `Ē`; #3027 has no §3.7 | small correction |
| C02 | Bost1996 lines 104–120, 503–516, 822–838 | scan page 2 prints 115, so pages 4–5 are pp. 117–118, pages 19–20 pp. 132–133, page 36 p. 149 | locator found |

Downstream use: the tangent height `h(W)` of FaltingsFinitenessAndIsogenyTheoremsPartII §2.3, 5 clauses: semistable `k′` → §3.4; Néron tangent lattice → §3.7 with NeronModelsAndSemistableAbelianVarieties §1.11; Riemann metric → §3.7 with AbelianSchemesAndArithmeticModuli §§A5.2–A5.3; saturated lattice of `W` and its normalized degree → §3.7 with §§1.2 (v), 1.3; independence of `k′` → §3.7 (the `K₁, K₂` clause).

- Change: +33 lines (§3.7) and +2 lines (Downstream consumers); no heading, layer or item removed or retitled; `Suggested.lean` unchanged; nothing changed outside the pull request's own roadmap folders.
- Source locators checked against the text: 3 places in Bost1996 (Numdam), for C02; §3.7 itself carries none. Of the seeded sample only §3.7 lies in the change; the other targets are untouched, unaffected text and were not re-read. The statements of §§1.1, 1.2, 1.3, 1.6, 2.1, 3.1, 3.3, 3.4, 3.6 that §3.7 uses were read here.
- Library declarations opened at the Tau Ceti pin: `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.symmetricPower` (`AlgebraicGeometry/VectorBundle/SymmetricPower/Basic.lean`), `…FiniteLocallyFreeSheaf.pullbackSymmetricPowerIso` (`…/SymmetricPower/Pullback.lean`), `TauCeti.AlgebraicGeometry.tildeSymmetricPowerIso` (`AlgebraicGeometry/Modules/SymmetricPower/Affine.lean`): all exist.
- Cross-roadmap citations resolved on main: AbelianSchemesAndArithmeticModuli §A5.1 (`AbelianLattice`), §A5.2 (`RiemannForm.hermitian`, linear in the first variable), §A5.3 (`appellHumbert`, with the `Pic⁰` statement and the `ℤ + iℤ` Check); NeronModelsAndSemistableAbelianVarieties §1.1 (`NeronMappingProperty`), §1.11 (`DifferentialLattice`), §3.3 (`SemistableIdentityBasechange`). 7 of 7 resolve.
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 185 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing (its docstring says why, layer by layer), so there was no `#check` comparison and no one-tactic probe; §3.7 is no headline and needs Néron models, which the docstring names as missing for Layers 2–3.
- Pull request text: the table row "ArakelovGeometryAndAbelianHeights | §3.7", "a new unit at the end of its layer", "one line per supplier naming the new consumer" and "units without a source line derive their statement from the sections named in their *Needs:* line" all agree with this head.
- Ownership: no roadmap on main or at an open head defines the Néron tangent lattice with Riemann metrics; this roadmap owns hermitian bundles and Néron-lattice heights and the consumer asked it for the object.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems (main), FaltingsFinitenessAndIsogenyTheoremsPartII (main and this head), SlopesOfHermitianVectorBundles (main and this head) and ArakelovGeometryAndAbelianHeightsPartII with the revision of this roadmap at #3027. The tangent bundle of §3.7 is owned here only; hermitian symmetric powers are stated in SlopesOfHermitianVectorBundles §1.3a (a consumer) and in §1.2a of this roadmap at #3027, and by this roadmap's scope belong here (C01).

Source independence: changed passages only; 6 passages of §3.7 (statement, Metric and Base-change paragraphs, Checks 2, 3, 5) compared with 1 source (Bost1996 §§2.1.2, 5.1.1, A.4), none shared (the source is French and far shorter); largest share Deligne (Bourbaki 616), 37 of 184 linked locators; no layer added, removed or reordered, so contents not compared.

Research link: Layers 3–6 are the height inputs to Faltings' finiteness theorems (Faltings 1983; Deligne 1985). §3.7 is the tangent lattice with Riemann metrics of Bost's slope-method account of the Masser–Wüstholz period theorem (Bost 1996, §5.1.1), used by FaltingsFinitenessAndIsogenyTheoremsPartII. Rests on the README's summary and Downstream consumers, and on Bost1996.

## Not verifiable

- none (the one source this review needed, Bost1996, is open on Numdam).

## Source issues

- none

## For the human reviewers

- none
