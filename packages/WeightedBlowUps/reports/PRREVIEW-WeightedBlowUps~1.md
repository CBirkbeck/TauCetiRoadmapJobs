# Review of WeightedBlowUps (pull request #4787 at 64c83ff)

**Verdict:** accepted

**Summary.** Accepted: there are no findings. All five `Suggested.lean` statements are true as written. I tested them on fields, zero filtrations, filtrations that do not decrease, weights equal to zero and the factor `d = 0`. The locators of the fifteen sampled targets support the statements as written, and the three declared supplier gaps are precise and minimal. There are three small corrections, none blocking: an overstated locator in 0.2, the owner of toroidal embeddings in the scope and consumer lists, and the case `m = 0` in the hypothesis of 4.6. There are no format notes. One question goes to the author. One item goes to the human reviewers: a cited source is an unpublished manuscript.

## C01 — The locator of 0.2 is attached to claims the source does not make

At the end of the first bullet of 0.2 (line 186), the locator (Brenner–Schröer, §2, opening paragraph) follows the relative anti-equivalence over a scheme and its compatibility with base change. That paragraph says only that the gradings of a ring by `D` correspond to actions of the diagonalizable group over `S₀` on the affine scheme, citing SGA 3 (brenner-schroer2003 line 236–238). It says nothing about quasi-coherent algebras over a base, inverse functors or base change. Write "(Brenner–Schröer, §2, opening paragraph, for affine schemes)", or move the locator to the clause about rings.

## C02 — Toroidal embeddings have an owner that the scope does not name, and that owner does not consume this roadmap

The scope (line 1532) lists "toroidal embeddings" as outside the roadmap without an owner, and line 1521 builds the logarithmic part on them. The board package ToroidalEmbeddings owns toroidal schemes, their cone complexes and toroidal blow-ups, and it comes before this roadmap in the merge order. In Downstream consumers (line 1458), destackification "and through them toroidal embeddings" are said to use 4.7 and 6.1. ToroidalEmbeddings, however, lists toroidal orbifolds, weighted toroidal blow-ups and toroidal destackification as having no owner, so it consumes nothing from here. Name ToroidalEmbeddings as the owner of toroidal embeddings at lines 1521 and 1532. At line 1458, write "toroidal destackification" in place of "toroidal embeddings", or drop the clause.

## C03 — The hypothesis of 4.6 read at `m = 0` contradicts the Rees algebra condition

In 4.6 (line 872), `𝔞_m` is spanned by the monomials `x^b` with `b ∈ (m/ℓ)P` "for every `m`". Under the usual scaling `0·P = {0}`, this makes `𝔞₀ = A·1`. A Rees algebra has `𝔞₀ = A[x₁, …, x_n]`, so the hypothesis read literally holds for no Rees algebra with `n ≥ 1`. Write "for every `m ≥ 1`".

## Questions for the author

- Could the global form of the coarse-space theorem of 4.5 be stated at the pins? Tau Ceti builds `AlgebraicGeometry.Scheme.IdealSheafData.reesAlgebra` for the powers of one ideal sheaf with `GradedQuasicoherentAlgebra.ofHomogeneous`, `Scheme.IdealSheafData.sheafMul` and `sheafLift`. The same tools might build the graded algebra of a `SetLike.GradedMonoid` family of ideal sheaves. The module docstring names the global form as not statable for lack of exactly this construction. What stopped me: I did not write the unit, associativity and commutativity proofs at the pin. I cannot say whether this is a short definition that the acceptance test could carry, or a construction that belongs to the library.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.1 `isNoetherianRing_tfae` | `M = ℚ`, `A = k[t^q]`; `M = 0` | ℚ: homogeneous ideals `0, A`, chain condition holds; `(t^{1/n!} − 1)` strictly increase (spread `an > a`): not Noetherian; `M = 0`: all coincide | true with `AddGroup.FG M` | none |
| 0.1 `isNoetherianRing_subring_of_fg` | `N = ⟨2,3⟩ ⊆ ℤ`, `A = k[x]`; `N = ⊥`; `N = {0} ∪ {a ≥ 1}` in `ℤ²` | `A_N = k[x², x³]` (saturation gives `k[x]`); `N = ⊥`: `JA ∩ A₀ = J`, so `A₀` is Noetherian; non-f.g. `N`: `𝔪/𝔪² ≅ x·k[y]`, infinite | true for any abelian `M` | none |
| 2.2 `exists_iso_weightedProj_smul` | `w = (1,2)`, `d = 2`; some `w_i = 0`; `d = 0` | `k[x₀², x₁]` gives `ℙ¹`; `d`-Veronese of the `d•w` grading is the `w` grading; `Proj S ≅ Proj S^{(d)}` always; `d = 0`: empty vs nonempty | true for `d ≥ 1` | none |
| 4.5 `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra` | `I_n = (x^{⌈n/2⌉})`; weights `(1,2)`; `I_n = 0` for `n ≥ 1`; `(x,y)ⁿ`, `d = 0` | `e = 2`: `I_{2r} = I₂^r`, `I₂ ≠ I₁²`; `(x², y)^r = I_{2r}`; zero: both empty; `d = 0` gives `Spec A` | true; decreasing condition unused | none |
| 5.3 `isIntegral_coeffSubalgebra_iff` | `A` a field; `ℤ`, `I = (2)`; `R = k[x][xt²]` (not decreasing); `R = A` | field: each side ⇔ some `I_m ≠ 0`; `t` fails at `ℤ_(2)`, `2t` passes; `(xt)² = x·xt²`; `R = A`: `f_n = 0` | true; existential `g` correct (minimum attained at `I_e`) | none |
| 5.3 correspondence (Quek Cor. 2.11), Nagata | `R = k[x][xt, xt²]`; `(x², y²)` | `γ_R = v(x)/2`, `I_m = (x^{⌈m/2⌉})`, so `R = R_γ`; `R_γ` gains `xy·t` | true on Nagata `Y` | none |
| 1.3 coarse space of `𝒫roj` | `𝒪_X[T]`, `deg T = 2`; degree one | `Bμ₂ → X` coarse, not iso; `ℙⁿ = Proj` | true | none |
| 6.1 model over any base | `w = (1,2)` over `𝔽₂`; `k = 0`; `k = 1` | `μ₂` at `u = x′₁ = 0`, not étale; `k = 0` zero Rees algebra, empty; `[𝔸¹_u/μ_w]`, `x = u^w` | true | none |
| 2.2 gerbe `𝒫(dw) → 𝒫(w)` | `w = (1,2)`, `d = 2` | generic stabilisers `μ₂` vs `μ₁`; `s_i ∈ Γ((L^d)^{w_i}) = Γ(L^{dw_i})` | true | none |
| 0.2 (BS §2 opening) | `A = A₀`; `ℤ → ℤ/d` on `R[x]` | trivial action; `μ_d` invariants `R[x^d]` = degree 0 of `ℤ/d` grading; source: affine case only | locator overstated | C01 |
| 0.3 (Alper Def. 4.1, Thm 4.16 (i)–(iii)) | `k[x,y]`, degrees `±1`; `μ₂` on `ℤ[x]`; `ℤ/2` on `ℤ[i]` | `A₀ = k[xy]`, three orbits over `0`; `𝔽₂[x²] = A₀ ⊗ 𝔽₂`; invariants `𝔽₂[ε]/ε² ≠ 𝔽₂` | true; locators match (alper2013 lines 538–543, 721–728) | none |
| 1.1 (ATW §3.1; Quek §4.1 (a); AH 2.1.1; QR 1.5.1) | `R = 𝒪_X`; `deg T = 2`; `B𝔾_m`, `Sym ℒ` | empty; `Bμ₂`; lift `(L, φ₁: M ≅ L)` unique, so `𝒫roj ≅ 𝒳` | true | none |
| 1.3 (QR 1.6.1 (iii); ATW §3.1; Quek §4.1 (b)) | chart `R_f/(f−1)`, `deg f = d` | `f` maps `(R_f)_a ≅ (R_f)_{a+d}`, so `ℤ/d`-degree 0 is `(R_f)₀` | true | none |
| 1.5 (Quek §4.1; ATW §2, §3 openings) | `B𝔾_m` Check | as 1.1; Quek allows a stack base (quek2022 line 786) | true | none |
| 2.2 (AH after Def. 2.1.1) | `P(1,1,2)`; `d = 0` | quadric cone from `(x₀², x₀x₁, x₁², x₂)`; `d = 0`: Proj empty | true | none |
| 2.3 (AH Def. 2.3.1, §1.5, Lemma 2.3.6) | `Bμ_p/𝔽_p`; `B(ℤ/2)/𝔽₂`; infinite rank `V` | cyclotomic, not DM; étale `ℤ/2`, not cyclotomic; `D₊(x₁)` not finite type | true | none |
| 3.1 (Quek Def. 2.5) | `(x^{⌈n/2⌉})`; `(x^{⌈√n⌉})` | `I₂ = (x) ≠ I₁²`; `⌈√m⌉ + ⌈√n⌉ ≥ ⌈√(m+n)⌉` but `r⌈√d⌉ > ⌈√(rd)⌉` for large `r` | true | none |
| 3.2 (Tau Ceti `exists_grade_mul_eq_pow`) | `(x^{⌈n/2⌉})` | `e = 2`: `(x^r) = (x)^r`; `d = 1`: `I₂ = (x) ≠ (x²)` | true; lcm over a finite cover | none |
| 3.4 (ICIR §§6.1, 6.2, 11.4) | `k[ε]/ε²`; `(x², y²)`; `f t^{n+1}` ⇒ `f tⁿ` | `εtⁿ` integral, closure not f.g.; `(xy)² ∈ I²`; uses `R_{i(n+1)} ⊆ R_{in}` | true | none |
| 4.1 (Quek §4.2, §4.1 (c); ATW Def. 3.3.1) | `(x^{⌈n/2⌉})`; zero Rees algebra | `[𝔸¹_u/μ₂]`, `E = V(u)`, `2E = V(x)`; empty | true | none |
| 6.2 (ATW §3.4, Rem. 2.4.2; Quek Not. 2.12, §4.4) | `z² = xy`; `𝔽_p(s)`, `x = a^p − s`; `x = a + a^p + a^{p+1}` | `(x,y)` not integrally closed; all partials vanish at `u = 0`; `dx = (1+a)^p`, `x(−1) = −1`, slice singular at `(−1,−1)` | true | none |
| 6.3 (ATW §3.4, Lemma 3.4.1; Quek Lemmas 4.2–4.3) | `H = V(x₁)`; `w = (1,2)` | `I_{x,w}𝒪_H = I_{x_H,w_H}`; `x_j = u^{w_j}x′_j` gives `min v(x_j)/w_j = v(u)` | true | none |
| 6.4 (ATW §3.6; AQ Ex. 2.10) | `w = (1,2)` | `det((1,2),(0,1)) = 1`, `det((1,2),(1,0)) = −2`; chart degree 0: `m₂ ≥ 0`, `m₁ + 2m₂ ≥ 0` = `σ₁^∨` | true | none |
| 4.6 hypothesis | `m = 0`; `(x², y³)^{1/6}` | `0·P = {0}` gives `𝔞₀ = A·1 ≠ A[x]`; `𝔞₆ = (x², xy², y³)`, charts `μ₃`, `μ₂` | junk at `m = 0` | C03 |
| 7.4 (AQ Ex. 2.10) | `n = 1`, `w = (2)`; `w = (2,4)` | `E((x)) = ∅`, so `Bl^{mw} = 𝔸¹ ≠ [𝔸¹/μ₂]`; `b = 2`, `2·(1,2) = (2,4)` | README's `n ≥ 2` correct | none |
| 7.3 Checks | `A = k[a,c]/(ac)`, `I = (a + cx)`; AQ Ex. 2.20 | `c(a + cx′u) = c²x′u`; mod `a`: `c²x′ ≠ 0`; `x² + z ↦ u₁²u₂²(x′²u₁⁴ + z′)` | true | none |
| Scope: toroidal embeddings | ToroidalEmbeddings package scope, merge order | owns toroidal embeddings; toroidal destackification unowned; precedes this roadmap | owner missing, consumer claim wrong | C02 |

- Source locators checked against the text: about 60 (abramovich-temkin-wlodarczyk2024 15, quek2022 16, brenner-schroer2003 11, abramovich-quek2024 8, abramovich-hassett2011 6, quek-rydh-weighted-blowups 3, alper2013 2).
- Library declarations opened at the pins: `TauCeti.coeffSubalgebra`, `.grade` (TauCeti/RingTheory/GradedAlgebra/CoeffSubalgebra/Basic.lean), `reesAlgebra.grade`, `reesAlgebra_eq_coeffSubalgebra` (TauCeti/RingTheory/ReesAlgebra/Grading.lean), `AlgebraicGeometry.Proj.toSpecCoeff` (TauCeti/AlgebraicGeometry/ProjectiveSpectrum/BaseChange.lean), `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow` (TauCeti/RingTheory/GradedAlgebra/Veronese.lean), `Scheme.IdealSheafData.reesAlgebra` (TauCeti/AlgebraicGeometry/IdealSheaf/ReesAlgebra.lean). From Mathlib: `GradedRing.GradeZero.isNoetherianRing` (Mathlib/RingTheory/GradedAlgebra/Noetherian.lean), `Submonoid.fg_eqLocusM` with its additive form (Mathlib/GroupTheory/Finiteness.lean), `TensorProduct.toIntegralClosure_bijective_of_smooth`, `IsLocalization.integralClosure`, `Polynomial.isIntegral_iff_isIntegral_coeff`. Neither pinned library has algebraic stacks, coarse moduli spaces or Zariski–Riemann spaces (searched by object).
- Cross-roadmap citations resolved: about 60 section and name citations into 16 roadmaps (13 on main, and IntegralClosureOfIdealsAndReductionsPartII, LocalUniformization and ConeComplexesAndSubdivisions at their open heads). All were found. Notably, ICIR §7.3 (a) and §7.4 hold for arbitrary domains, as the ring-form route of 5.3 needs.
- Declared gaps: `ssf-finite-flat-quotient-coarse`, `ssf-graded-algebras-on-stacks` and `eit-m-graded-unit-degrees` have the same slugs and wording in the plan and in the README's contracts. Each is precise and minimal: SchemeAndStackFoundations §1.23 covers constant groups only, §1.22 gives no algebra objects, and EquivariantIntersectionTheory §0.1 is for `ℤ` only.
- Dependency check: `depcheck: 45 roadmaps, 162 edges, 0 problem(s)`. Every supplier is on main or earlier in the merge order, and the open suppliers are named in the merge-order paragraph.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else. `#check @name` for all five declarations matches the README statements, with no binder lost. The one-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop`) closes none of them. Two downstream probes elaborate with no extra hypothesis: the criterion and the coarse-space theorem specialised to Mathlib's Rees algebra of a finitely generated ideal (via `reesAlgebra_eq_coeffSubalgebra`, `reesAlgebra.fg`).
- Overlap check: I read the scope of ToricWeakFactorization, LocalUniformization, EquivariantIntersectionTheory (main and its open revisions), StackPointsAndResidualGerbes, SchemeAndStackFoundations and GroebnerGeometry (Layer 4). Shared objects and their owners: monomial valuations (LocalUniformization §1.2, cited); degrees of homogeneous units (EquivariantIntersectionTheory §0.1, cited with a gap); quotient stacks, root stacks and coarse spaces (SchemeAndStackFoundations, cited); Veronese invariance of Proj (StableReduction §2.5, cited); star subdivisions (ConeComplexesAndSubdivisions, cited); Rees algebras of increasing weight filtrations (GroebnerGeometry §4.1, a different object). No object is owned twice.
- Downstream use: Quek's criterion in ring form (headline 5.3), 6 clauses: domain → Mathlib `IsDomain`; graded subalgebra with `R₀ = A` → `TauCeti.coeffSubalgebra` of a `SetLike.GradedMonoid` family; finite generation → `Subalgebra.FG`; integrality → `IsIntegral`; valuation rings over `A` → `ValuationSubring (FractionRing A)`; route → ICIR §§6.1, 6.2, 7.3 (a), 7.4, with `exists_grade_mul_eq_pow`.
- Downstream use: coarse-space theorem for weighted blow-ups (4.5, used by weak factorization), 6 clauses: quasi-compact `X` → Mathlib; Rees algebra and its graded algebra → 3.1; `e` → 3.2; `Proj_X` → Tau Ceti `relativeProj`; `Bl_{I_d}X` → Tau Ceti `IdealSheafData.blowup`; coarse space → 1.3 with `gap:ssf-finite-flat-quotient-coarse`.
- Downstream use: blow-up of a reduced centre on a regular Deligne–Mumford stack (WeightedResolutionCharacteristicZero), 7 clauses: centre → 6.5; its Rees algebra → 5.3, 5.4, 6.2; algebras on a stack → 3.5 with `gap:ssf-graded-algebras-on-stacks`; blow-up → 4.7, 1.5; regular atlas and Deligne–Mumford where the weights are invertible → 6.2; `E` Cartier → 4.1, 4.7; preimage of the centre equals `v(E)` → 6.3, locally for the étale topology.

Source independence: about 68 passages compared (the 60 locators and 8 further passages: the route of 0.1, the functor-of-points route of 1.1, the 2.2 representability bullet, the cyclotomic definition of 2.3, the exceptional divisor of 4.1, the centre definition of 6.5, the definition of 7.5, and the `isIntegral_coeffSubalgebra_iff` docstring) with 7 sources. Nothing is shared beyond forced wording: the longest shared run is 5 words, in the quantifier order of the centre definition (abramovich-temkin-wlodarczyk2024 line 433). The largest share of locators is abramovich-temkin-wlodarczyk2024, about 33 of 120. Contents compared with ATW: independent. ATW sets valuative ℚ-ideals (§2) before blow-ups (§3); the roadmap reverses that order and adds Layers 0, 2 and 7, which have no counterpart there. Layer 7 follows Abramovich–Quek §§2.1, 2.1.3, 2.3, 2.2, 3.1, in an order forced by its Needs lines.

Research link: Layers 3–6 are the foundations that Abramovich–Temkin–Włodarczyk (2024, §§2–3) and Quek (2022, §§2.2, 4) use for weighted and logarithmic resolution. Layer 7 is Abramovich–Quek (2024, §§2–3), and Layer 2 is the weighted projective stack theory of Abramovich–Hassett (2011, §2) for moduli of stable varieties. The README Summary and the sources read support this.

## Not verifiable

- olsson2016 §10.2.7: paywalled and recorded as uncertified. It is cited only as an attribution for the stack-theoretic Proj.
- wlodarczyk2023 and mumford-fogarty-kirwan1994: uncertified, cited in the References only.
- alper2013: numbering checked in the arXiv v3 text. The journal numbering that the README's DOI points to was not compared.
- bergh2017, bergh-rydh2019, wlodarczyk2025-torus-actions: named only for the out-of-scope parts. Not opened for any target.

Automatic checks set aside as false positives: the citation resolver's two unresolved Lean names, the geometric-fibre property of tame stacks and the embedding of sheaves into stacks, are SchemeAndStackFoundations names. That roadmap writes them as `.geometric_fibres` after `IsTame` (§1.23) and in italics (§1.18).

## Source issues

- **Gap** in brenner-schroer2003 at Lemma 2.4, proof of the last assertion (arXiv v3, p. 8): the source says one may assume the finitely generated submonoid is saturated (brenner-schroer2003 line 334), which replaces its Veronese subring by a larger ring; it should prove generation for the given submonoid, for instance by Gordan's lemma on the fibre product of the two degree maps; affects the proof.
- **Error** in brenner-schroer2003 at Example 2.8 (arXiv v3, p. 9): the source says the example shows that the ideal generated by relevant elements does not commute with base change; but `S₊ = (ux, xy, xz)` extends to `(x) = R₊` once `u` is a unit, so it shows only that a non-relevant element can become relevant; affects nothing.
- **Error** in abramovich-quek2024 at Example 2.10 (p. 10): the source says the weighted blow-up along `(x_i^{1/w_i})` is the multi-weighted blow-up for all `n`; for `n = 1`, `w = (d)`, `d ≥ 2`, the Newton polyhedron of `(x)` has no exceptional ray and gives `𝔸¹`, not `[𝔸¹/μ_d]`; it should require `n ≥ 2`, with `n = 1` given by Remark 2.9 with `b̃ = d`; affects a stated result.
- **Misprint** in abramovich-quek2024 at Example 2.20 (ii) (p. 14): the source writes the factor of `x² + y²` and of the first generator with `x′` to the first power (abramovich-quek2024 lines 667–668); it should be `x′²`, as in part (i); affects nothing.

## For the human reviewers

- quek-rydh-weighted-blowups (Quek–Rydh, « Weighted blow-ups », 2022) is an unpublished manuscript, read from a copy the operator holds. The README (References) cites it only for proof routes that it writes out itself.
