# Review of ArakelovGeometryAndAbelianHeights (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `7d85c93`. I checked every statement, proof paragraph and Check of the new §3.7 by computation, together with its supplier sections, the Tau Ceti declarations it names, its consumer, and what the description says about this folder; there is no finding. There are two small corrections: the symmetric-power part of §3.7 repeats a general construction that SlopesOfHermitianVectorBundles §1.3a states and that the other open revision of this roadmap adds as §1.2a, and §3.7 cites no source, although Bost's Bourbaki exposé, already in the References, has exactly this construction. There are four format notes, none blocking, and nothing is left for the human reviewers to decide.

## C01 — The symmetric powers in §3.7 repeat a general construction that another roadmap on main states, and that the other open revision of this roadmap adds as §1.2a

As a result, the base change of hermitian symmetric powers is proved in two places. §3.7 (line 1000) forms `Sym^n t̄` and `Sym^n t̄^∨` as quotients of tensor powers with the quotient metrics of §1.2. Its Base-change paragraph (line 1017) derives their isometric base change from Tau Ceti's `pullbackSymmetricPowerIso` and `tildeSymmetricPowerIso`. Its last Check (line 1029, monomial norms `1, ½, 1` in `Sym²`) is the case `n = 2` of the norm formula `‖e^α‖² = α!/n!`. SlopesOfHermitianVectorBundles §1.3a states all of this for every hermitian bundle: (ii) is the norm formula and (iv) is the isometric base change. That roadmap consumes this one (§§1.1–1.6), so §3.7 cannot cite it, and this roadmap's Scope and ownership already says it equips symmetric powers with hermitian metrics. The general statement therefore belongs in Layer 1 here. Pull request #3027, the other open pull request that changes this roadmap, adds it as §1.2a, with the same (ii), (iv) and `Sym²` Check. The two heads merge without a textual conflict in this README.

The text is correct as it stands. Whichever of the two pull requests merges second should cite §1.2a (ii) and (iv) in §3.7 for the symmetric powers and their base change, and drop the duplicated `Sym²` Check, or point it to §1.2a.

## C02 — §3.7 gives no source, although the construction is Bost's and his exposé is already in the References

A reader who wants to check the normalisation against the text the consumer works from cannot find it from §3.7. In [Bost](https://www.numdam.org/item/SB_1994-1995__37__115_0/), §2.1.2, pp. 117–118, the Riemann form of an ample `L` defines the hermitian structure on the tangent space `t_A`. §5.1.1, pp. 132–133, takes the `O_{K′}`-module `t_𝒜` of a semi-abelian model after semistable extension with these metrics, defines the height of a subspace through the saturated lattice `t_𝒜 ∩ (F ⊗ K′)` with the restricted metrics, and notes that it is independent of `K′` and of the model. Appendice A, p. 149, note 4, fixes the quotient metric on symmetric powers that §3.7 uses.

One parenthesis at the end of the first paragraph of §3.7 would fix this: "(Bost, §2.1.2, pp. 117–118; §5.1.1, pp. 132–133; Appendice A, p. 149, note 4)". This keeps the description's rule that new units cite only sources the READMEs already give.

## N01 — In §3.7, line 1000, "the modules `Sym^n_{O_{K′}}`" lacks its argument

Read "the modules `Sym^n_{O_{K′}} Lie(𝒜′)` and `Sym^n_{O_{K′}} ω_{𝒜′}`".

## N02 — The dependency lists leave out sections that §3.7 uses

The *Needs:* line (1021) omits §2.1 and §3.1, which the second Check uses, and §3.6, which the hypotheses paragraph cites. Layer 3's Dependencies (line 1037) and the AbelianSchemesAndArithmeticModuli supplier contract (line 1830) do not list §§A5.1–A5.3, and in particular §A5.2 (`RiemannForm.hermitian`), which §3.7 now consumes.

## N03 — The name "semistable hermitian tangent bundle" can be read as a slope-semistability claim

A reader of Bost, or of SlopesOfHermitianVectorBundles, which use "semistable hermitian bundle" in the slope sense, could take the name as a claim that the bundle is semistable. In that sense the claim is false. For `E₁ × E₂` with the product polarization, `t̄` is the orthogonal sum of two lines of normalized slopes `−h_st(E_i)`, which differ in general. A name such as "the hermitian tangent bundle of `(A, L)` after semistable reduction" would avoid this. The consumer uses "semistable tangent metric", so any rename would have to be made in both places.

## N04 — Untouched text: §5.3, line 1377, uses two notations in one sentence

The sentence writes `ω̄_G|_S` and then "the extension `ω_G`". One notation would do. This text is not part of the change.

## Questions for the author

- FaltingsFinitenessAndIsogenyTheoremsPartII still addresses `gap:hermitian-symmetric-power-slope` to this roadmap (`μ̂_max(SymⁿĒ) ≤ n(μ̂_max(Ē) + 2 log r)`, its supplier contracts, line 1149 at this head). SlopesOfHermitianVectorBundles §4.5 (b2) gives it only for `r ≤ 2`, and neither this change nor the description's list of gaps that stay declared mentions it. Is this roadmap meant to state it? The contract sits in the consumer, so I cannot tell what is intended.

## Previous review

The previous report on this folder reviewed another pull request's head and had no finding (no R-numbered remark). Its N01 concerned a §1.5b that does not exist at this head. Its N02 (the §5.3 notation) is in untouched text here and is written again as N04. Its question about `gap:hermitian-symmetric-power-slope` stands, as asked above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §3.7 metric `h_τ(v,w) = H(w,v)` | `ℂ/(ℤ+iℤ)`, `H = v w̄` | `h(i·1,1) = conj(i) = −i`, `h(1,i) = i`: conjugate-linear in the first argument, as Conventions and §2.1's Check require; `h(v,v) = |v|² > 0` | holds |
| Riemann form convention (A5.2) | `H(v,w) = E(Jv,w) + iE(v,w)` | `H(Jv,w) = iH(v,w)`, so linear in the first variable; `E(i,1) = Im(i) = 1`, matches A5.2's Check | holds |
| Conjugation condition of §1.1 | `c : A_σ → A_σ̄` antiholomorphic | `E_σ̄∘c = −E_σ`; `H_σ̄(cx,cy) = E_σ(ix,y) − iE_σ(x,y) = conj H_σ(x,y)`; on `Lie(A)⊗1`, `c` is the identity | holds |
| Base-change isometry over `K″/K′` | semistable `A_{K′}`; 27.a3 as control | iso from NeronModels §3.3 (`𝒜′⁰⊗O″ ≅ 𝒜″⁰`), localised; for additive 27.a3 the map has index `> 1` (§3.6) | holds; control fails as it should |
| Saturated sub-bundles pull back | `E = ℤ²`, `W = ℚ(1,1)`, `K″ = ℚ(i)` | `F = ℤ(1,1)`, `E/F ≅ ℤ`; `F⊗ℤ[i] = ℤ[i]² ∩ ℚ(i)(1,1)`, quotient `ℤ[i]` projective | holds |
| Normalized slope invariant; `K₁,K₂` independence | 11.a2, `ℚ → ℚ(i)` | deg `0.3080 → 0.6160`; `/[K″:ℚ]` gives `0.3080` both; compositum `K₁K₂` semistable (NeronModels §3.1 `finite_basechange`) | holds |
| `t̄(L^{⊗m}) = t̄(L)(−½ log m)` | `g = 1`, `m = 4` | `H ↦ 4H`, norms `×2 = e^{−c}` with `c = −log 2`; §1.3: deg change `r[K:ℚ]c`, slope `−log 2` | holds |
| Check 1 | `ℂ/(ℤ+iℤ)`, `O([0])` | `‖1‖ = 1`; for `4H`, `‖1‖ = 2`; dual `‖dz‖ = sup|v|/(2|v|) = ½`; A5.3 gives `deg +1` for `H = z w̄` | true |
| Check 2 | `ℂ/Λ`, `O(m[0])` | `E(ω₁,ω₂) = −m`, `c₁ = m`; `‖dz‖²_dual = covol/m`, `‖dz‖²_Fal = covol` (§2.1); `deĝ t̄^∨/[K:ℚ] = h + ½ log m`; 11.a2: `−h = 0.3080098` (§3.1) | true |
| Check 3 | 27.a3 | `h(E/ℚ) > h_st(E)` (§3.4 Check, §3.6 `≥ log 3/[K′:ℚ]`), so `−h − ½log m < −h_st − ½log m`; `Lie(𝒜)⊗O_{K′} ⊊ Lie(𝒜′)` | true |
| Check 4 | `g = 0` | `t̄ = 0`; `Sym^0 = Ō_{K′}`, slope 0; `Sym^n`, `n ≥ 1`, rank `binom(n−1,n) = 0`, excluded by "positive rank" | true |
| Check 5 | orthonormal `e₁,e₂` | lift `e₁⊗e₂` projects to `(e₁⊗e₂+e₂⊗e₁)/2`, norm² `½`; `α!/n!` gives `1, ½, 1`; Bost A.4 uses the same quotient convention | true |
| Downstream line | consumer head | §3.7 cited at its lines 272, 290, 307, 436, 1155; Layer 2 is "Periods and endomorphism estimates"; jets use dual and symmetric powers | holds |
| C01 overlap | Slopes §1.3a (main); §1.2a at #3027 | both state (ii) `α!/n!` and (iv) base change for every `Ē`; same `Sym²` Check; three-way merge of the READMEs: 0 conflicts | small correction |
| C02 locator | Bost1996 lines 104–129, 503–516, 822–838 | §2.1.2 on pages 4–5 of the 48-page scan (cover + pp. 115–161), so pp. 117–118; §5.1.1 on pages 19–20, so pp. 132–133; A.4 note 4 on page 36, so p. 149 | locator found |

Downstream use: FaltingsFinitenessAndIsogenyTheoremsPartII §2.3's tangent height `h(W)` and period norm `r`, 5 clauses: semistable `k′` → §3.4; Néron tangent lattice → §3.7 with NeronModels §1.11; Riemann metric → §3.7 with AbelianSchemesAndArithmeticModuli §§A5.2–A5.3; saturated lattice of `W` and its normalized degree → §3.7 with §§1.2 (v), 1.3; independence of `k′` → §3.7 (the `K₁, K₂` clause).

- Change: +33 lines (§3.7) and +2 lines (Downstream consumers); no heading removed, no layer removed or retitled; `Suggested.lean` unchanged. No file changes outside the pull request's own folders.
- Source locators checked against the text: 3 places in Bost1996 (Numdam scan), for C02; §3.7 itself has none. The seeded targets lie in untouched, unaffected text and were not re-read; the statements of §§1.3, 1.6, 2.1, 3.1, 3.3, 3.4 and 3.6 that §3.7 uses were checked against their wording here.
- Library declarations opened at the Tau Ceti pin: `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.symmetricPower` (`AlgebraicGeometry/VectorBundle/SymmetricPower/Basic.lean`), `…FiniteLocallyFreeSheaf.pullbackSymmetricPowerIso` (`…/SymmetricPower/Pullback.lean`, no flatness needed), `TauCeti.AlgebraicGeometry.tildeSymmetricPowerIso` (`AlgebraicGeometry/Modules/SymmetricPower/Affine.lean`): all exist with the stated meaning.
- Cross-roadmap citations resolved on main: AbelianSchemesAndArithmeticModuli §A5.1 (`AbelianLattice`), §A5.2 (`RiemannForm.hermitian`, linear in the first variable), §A5.3 (`appellHumbert`, Pic⁰ ambiguity); NeronModelsAndSemistableAbelianVarieties §1.1 (`NeronMappingProperty`), §1.11 (`DifferentialLattice`), §3.3 (`SemistableIdentityBasechange`); FaltingsFinitenessAndIsogenyTheoremsPartII's `gap:semistable-abelian-tangent-metric` matches §3.7 clause by clause.
- Automatic checks: every check passed. Dependency check: `depcheck: 48 roadmaps, 185 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has 0 declarations, so there was nothing to `#check` and no one-tactic probe; §3.7 is not a headline and needs Néron models, which the docstring already names as missing for Layers 2–3.
- Ownership: no roadmap on main or at an open head defines a hermitian tangent lattice with Riemann metrics. This roadmap owns hermitian bundles and the Néron-lattice heights, and the consumer asked it for this object. Hermitian symmetric powers are shared with SlopesOfHermitianVectorBundles §1.3a (C01).

Overlap check: read FaltingsFinitenessAndIsogenyTheorems (main), FaltingsFinitenessAndIsogenyTheoremsPartII (main and this head), SlopesOfHermitianVectorBundles (main) and ArakelovGeometryAndAbelianHeightsPartII (open, #3027). The tangent bundle of §3.7 is owned here only. Hermitian symmetric powers with their base change are stated in SlopesOfHermitianVectorBundles §1.3a, a consumer of this roadmap, and in §1.2a of this roadmap at #3027; by this roadmap's scope they are owned here (C01).

Source independence: changed passages only. 6 passages of §3.7 (statement, Metric and Base-change paragraphs, Checks 2, 3 and 5) were compared with 1 source (Bost1996 §§2.1.2, 5.1.1, A.4), and none is shared: §3.7 is a longer English development, and Bost's text is French. §3.7 cites no source. The largest share of the README's locators is Deligne (Bourbaki 616), 36 of 178 linked citations, unchanged by this change. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–6 are the height inputs to Faltings' finiteness theorems (Faltings 1983; Deligne 1985). The new §3.7 is the semistable tangent lattice with Riemann metrics of Bost's slope-method proof of the Masser–Wüstholz period theorem (Bost 1996, §5.1.1), which FaltingsFinitenessAndIsogenyTheoremsPartII uses for its period and isogeny estimates. This rests on the README's summary and Downstream consumers, and on Bost1996 §5.1.1.

## Not verifiable

- none (the one source this review needed, Bost1996, is open on Numdam).

## Source issues

- none

## For the human reviewers

- none
