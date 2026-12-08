# Review of WeightedBlowUps (pull request #4787 at 64c83ff)

**Verdict:** accepted

**Summary.** Accepted: a second full reading of this head found no finding. The five `Suggested.lean` statements are true on every instance computed (fields, the zero ring, non-decreasing families, zero weights, `d = 0`, a non-finitely-generated group or submonoid), the fifteen sampled targets are supported at their locators, and the three declared supplier gaps are precise and minimal. The head is the one the previous review read, so its three small corrections still stand and are restated here (two overstated locators, the owner of toroidal embeddings, the case `m = 0` in 4.6); there are two format notes, none blocking. One question goes to the author and one item (an unpublished manuscript among the sources) to the human reviewers.

## C01 — Two locators are attached to more than their source states

In the first bullet of 0.2 (line 186), "(Brenner–Schröer, §2, opening paragraph)" closes a sentence that asserts an anti-equivalence for quasi-coherent algebras over a scheme `S`, its inverse and its compatibility with base change. That paragraph only records, with a reference to SGA 3, that gradings of a ring by `D` correspond to actions of the diagonalizable group on its spectrum (brenner-schroer2003 line 236–238). A reader who opens it for the relative statement finds nothing. Write "(Brenner–Schröer, §2, opening paragraph, for a ring)", or move the locator to the clause on rings.

In 4.1 (line 759), "Abramovich–Temkin–Włodarczyk, Definition 3.3.1" is given for the blow-up along an arbitrary Rees algebra. That definition blows up a valuative `ℚ`-ideal through the algebra `⊕ I_{mγ}` (abramovich-temkin-wlodarczyk2024 line 505–510); the general definition is Quek's §4.2, which the sentence also cites. Add "for the algebra of a valuative `ℚ`-ideal" to the second locator, as 5.4 already does when it cites part (2).

## C02 — Toroidal embeddings have an owner the scope does not name, and that owner cannot consume this roadmap

The scope lists "toroidal embeddings" as outside the roadmap with no owner (line 1532) and builds the logarithmic part "on toroidal embeddings" (line 1521). ToroidalEmbeddings, a package on the board placed before this roadmap in the merge order, owns toroidal schemes, their cone complexes and toroidal blow-ups, and itself lists weighted toroidal blow-ups and destackification as outside it. In Downstream consumers (line 1458), destackification "and through them toroidal embeddings" are said to use 4.7 and 6.1; a roadmap earlier in the order consumes nothing from here, and what uses 4.7 and 6.1 is the destackification of toroidal orbifolds. Name ToroidalEmbeddings at lines 1521 and 1532, and at line 1458 write "toroidal destackification" or drop the clause.

## C03 — The hypothesis of 4.6 at `m = 0` contradicts `𝔞₀ = A[x]` under pointwise scaling

In 4.6 (line 872), `𝔞_m` is spanned by the monomials `x^b` with `b ∈ (m/ℓ)P` "for every `m`". With `0·P = {0}` this gives `𝔞₀ = A·1`, while a Rees algebra has `𝔞₀ = A[x₁, …, x_n]`; only the convention `0·P =` recession cone gives the orthant. For the zero Rees algebra (`P = ∅`) the clause at `m = 0` fails under either reading. Write "for every `m ≥ 1`".

## N01 — In the route of 0.1 the letter `A` changes meaning

After "replace `M` by the finitely generated subgroup `M′ = ⟨N⟩`" (line 134), "By the equivalence, `A` is then generated over `A₀`" (line 136) can only mean `A_{M′}`: for `M` not finitely generated the equivalence does not apply to `A`. Write `A_{M′}` there.

## N02 — "A Part II of this roadmap" and "a logarithmic Part of this roadmap" exist nowhere

Lines 1457, 1517 and 1521 hand destackification and weighted toroidal blow-ups to parts that are neither on main, nor an open pull request, nor a package. Say that they are outside this roadmap and planned; the inputs are already listed.

## Questions for the author

- Is the global form of the coarse-space theorem of 4.5 out of reach of the acceptance test? The module docstring names it as not statable because the graded quasi-coherent algebra `⊕ I_n tⁿ` of a filtration of ideal sheaves is missing. Tau Ceti builds that algebra for the powers of one ideal sheaf from a general constructor for homogeneous families (TauCeti/AlgebraicGeometry/IdealSheaf/ReesAlgebra.lean). What stopped me: I did not write the unit and associativity data for a `SetLike.GradedMonoid` family at the pin, so I cannot say whether it is a short definition or library work.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.1 `isNoetherianRing_tfae` (BS Lemma 2.4, brenner-schroer2003 line 289) | `M = ℚ`, `A = k[t^q]`; zero ring; `M` finite | ℚ: homogeneous ideals `0, A`, yet `(t^{1/n!} − 1)` strictly increase (spread `a ≠ an + spread h`); zero ring: all three hold | true with `AddGroup.FG M` | none |
| 0.1 `isNoetherianRing_subring_of_fg` | `N = ⟨2,3⟩`, `k[x]`; `N = ℕ`, degrees `±1`; `N = {0} ∪ {a ≥ 1}` in `ℤ²` | `k[x², x³]` (saturation would give `k[x]`); `k[xy, x]`; `𝔪/𝔪² ≅ x·k[y]` infinite | true for any abelian `M`; closure of union is `⊕_{m∈N} A_m` | none |
| 0.2 gradings and actions (BS §2 opening) | `A = A₀`; `R[x^{±1}]`; `ℤ → ℤ/d` on `R[x]` | trivial action; homogeneous ideals `I·R[x^{±1}]`; invariants `R[x^d]`; source: rings only | true; locator overstated | C01 |
| 0.4 change of group (AQ Lemma A.1, abramovich-quek2024 line 2463) | `ℤ[x^{±1}]`, `deg x = d`; `M = ℤ/2`, `k[r^{±1}]` | inverse `[y]v^α ↦ y r^{−k}` well defined: telescoping sum `0`; finite order: point `r² = 1` in `𝔾_m` | true; infinite order needed | none |
| 0.5 periodic rings, `Proj` (BS Def. 2.2, Lemmas 2.1, 2.7, Props 2.5, 3.1, 3.2) | `k[X,Y]`, degrees `±1`; `K[u][x,y,z,w]/(x² − yz − uw)`; `ℕ`-grading | doubled origin; `A₊` has no element of degree `(1,1)`, image misses relevant `x`, radicals agree via `yz`; relevant = positive degree or nilpotent | true | none |
| 1.1 `𝒫roj` and functor of points (ATW §3.1; Quek §4.1 (a); AH 2.1.1; QR 1.5.1, quek-rydh-weighted-blowups line 342) | `R = 𝒪_X`; `𝒪_X[T]`, `deg T = 1, 2` | empty; `X` with `𝒪(1) ≅ 𝒪`; `Bμ₂`; `T′`-points of `Spec ⊕ L^n` are isomorphisms `L → 𝒪` | true | none |
| 1.2 finite diagonal | `f, g` of degrees `d, d′` | `1⊗f ↦ s^d f`, `(g⊗1)(1⊗g⁻¹) ↦ s^{−d′}`, so `s^{±1}` integral | true | none |
| 1.3 coarse space (QR 1.6.1 (iii); ATW §3.1; Quek §4.1 (b)) | chart `R_f/(f − 1)`; `𝒪_X[T]`, `deg T = 2`; degree one | `ℤ/d`-degree 0 is `(R_f)₀`; `Bμ₂ → X` coarse, not iso; `ℙⁿ = Proj` | true, with the declared gap | none |
| 2.1 weighted projective stacks (AH Defs 2.1.1, 2.1.2, Lemma 2.1.3, abramovich-hassett2011 line 216–273) | `w = (1,…,1)`; `n = 0`, `w = (d)` | `ℙⁿ`; `Bμ_d` against `P(d) = Spec ℤ` | true | none |
| 2.2 `exists_iso_weightedProj_smul` | `w = (1,2)`, `d = 2`; some `w_i = 0`; all `w = 0`; `d = 0` | degree `m` for `dw` = degree `m/d` for `w`; both `Proj` empty when `w = 0`; `d = 0`: empty against nonempty | true for `d ≥ 1`, any `w` | none |
| 2.2 gerbe `𝒫(dw) → 𝒫(w)` | `(1,2)`, `d = 2` | `s_i ∈ Γ(L^{d w_i}) = Γ((L^d)^{w_i})`; generic stabilisers `μ₂`, `μ₁` | true | none |
| 3.1 Rees algebras (Quek Def. 2.5, quek2022 line 326–331) | `(x^{⌈n/2⌉})`; `(x^{⌈√n⌉})` | generated by `xt, xt²`, `I₂ ≠ I₁²`; `⌈√(rd)⌉ < r⌈√d⌉` for large `r`, so not finitely generated | true | none |
| 3.3 extended Rees algebras (QR Rem. 3.2.4; AQ Rem. 3.5) | `(x^{⌈n/2⌉})`; `f = 1`; zero and unit algebras | `k[u, x′]`, `xt = x′u`; `t⁻¹ ∉ I_•`; `𝒪[u]`, `𝒪[t^{±1}]`; degree `n` of `I^ext/u` is `I_n/I_{n+1}` | true | none |
| 3.4 integral closure in `𝒪_X[t]` (ICIR Part II §§6.1, 6.2, 11.4 at its open head) | `k[ε]/ε²`; `(x², y²)`; `f t^{n+1}` | `εtⁿ` integral for all `n`; `(xy)² ∈ I²`; `a_i ∈ I_{i(n+1)} ⊆ I_{in}` | true | none |
| 4.1 weighted blow-up, `E` (Quek §4.2, §4.1 (c); ATW Def. 3.3.1) | `(x^{⌈n/2⌉})`; zero algebra | `[𝔸¹_u/μ₂]`, `E = V(u)`, `2E = V(x)`; empty; ATW defines it for `⊕ I_{mγ}` | true; one locator narrower than cited | C01 |
| 4.5 `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra` | `(x^{⌈n/2⌉})`; weights `(1,2)`; `I_n = A` for even `n`, `0` for odd; zero ring; `d = 0` | `e = 2`, `I_{2r} = (x)^r`; `(x², y)^r = I_{2r}`, `I₂ ≠ I₁²`; `A[t²]`, `A[t]` both give `Spec A`; `d = 0` gives `Spec A` | true; decreasing condition unused | none |
| 4.6 monomial Rees algebras (AQ Def. 3.4, §3.1.1, Rem. 3.5, abramovich-quek2024 line 944–976) | `(x², y³)^{1/6}`; `m = 0`; zero algebra | `𝔞₆ = (x², xy², y³)`, charts `μ₃`, `μ₂`; `0·P = {0}` gives `A·1`; `P = ∅` | junk at `m = 0` | C03 |
| 4.7 over a stack (Quek §4.1, quek2022 line 786; ATW §3 opening, line 487) | smooth atlas | base change is `Bl_{I_•𝒪_U}U` by flatness (4.4); both sources allow a stack base | true, with the declared gap | none |
| 5.3 `isIntegral_coeffSubalgebra_iff` (Quek Prop. 2.9, quek2022 line 463) | `A` a field; `ℤ`, `I = (2)`; `R = A`; `V = K` | field: both ⇔ some `I_m ≠ 0`; `t` fails at `ℤ_(2)`; `R = A`: `f_n = 0`; `m = e` works; converse: `e·v(g) ≥ m·v(I_e)` | true; existential `g` right | none |
| 5.3 correspondence (Quek Cor. 2.11), Nagata | `k[x][xt, xt²]`; `(x², y²)` | `γ = v(x)/2`, `R_γ = R`; `R_γ` gains `xy·t` | true on Nagata `Y` | none |
| 6.1 model over any base | `w = (1,2)` over `𝔽₂`; `k = 0`; `k = 1`; `c w` | `μ₂` at `u = x′₁ = 0`; zero algebra, empty; `[𝔸¹_u/μ_w]`; `I_{cw,m} = I_{w,⌈m/c⌉}` | true | none |
| 6.2 weighted regular parameters (ATW §3.4, Rem. 2.4.2; Quek Not. 2.12, §4.4) | `z² = xy`; `𝔽_p(s)`, `a^p − s`; `a + a^p + a^{p+1}`; `(2,3)` | `(x,y)` not closed; all partials vanish at `u = 0`; `dx = (1+a)^p`, `x(−1) = −1`, slice singular at `(−1,−1)`; `I₆ = (x³, x²y, y²)` | true | none |
| 6.5 centres (ATW Def. 2.4.1, 2.4.3, Lemma 2.4.4) | `(x², y³)`; `(x^{1/2}, y^{1/2})`; family `(1)` | `ℓ = 6`, `w = (3,2)`; `ℓ = 1/2`; `(1^a) = 0`, blow-up `Y` | true | none |
| 7.3 divisors and transforms (AQ §2.3.1, Rem. 2.12, Prop. 2.14, Defs 2.17, 2.18, Rem. 2.19, Ex. 2.20) | `(y, z)`, `I = (x)`; `k[a,c]/(ac)`, `I = (a + cx)`; Ex. 2.20 | both `(x′)`; `c(a + cx′u) = c²x′u`, `a·h(0) = c²x′` impossible mod `a`; `x² + z ↦ u₁²u₂²(x′²u₁⁴ + z′)` | true; domain needed | none |
| 7.4 weighted as multi-weighted | `n = 1`, `w = (2)`; `w = (2,4)` | `E((x)) = ∅`, `𝔸¹ ≠ [𝔸¹/μ₂]`; normal `(1,2)`, `b = 2` | `n ≥ 2` needed, as stated | none |
| 7.5 along monomial Rees algebras (AQ Def. 3.1, Lemma 3.2, Rems 3.3, 3.9–3.11) | `(x², y³)^{1/6}`; `ℓ → rℓ` | `b̃_u = 6/gcd(6,6) = 1`, standard rays `6/gcd(6,0) = 1`; `rℓ/gcd(rℓ, rN) = ℓ/gcd(ℓ, N)` | true | none |
| Scope: toroidal embeddings | ToroidalEmbeddings package scope; merge order | owns toroidal embeddings, excludes weighted toroidal blow-ups and destackification; placed before this roadmap | owner missing, consumer clause wrong | C02 |

- Earlier review: it had no findings; its three small corrections are not repaired, the head being the same commit, and are restated as C01–C03 with their passages.
- Source locators checked against the text: about 70, in brenner-schroer2003 (12), abramovich-temkin-wlodarczyk2024 (17), quek2022 (15), abramovich-quek2024 (17), abramovich-hassett2011 (6), quek-rydh-weighted-blowups (4), alper2013 (2).
- Library declarations opened or elaborated at the pins: 24, among them `TauCeti.coeffSubalgebra`, `TauCeti.coeffSubalgebra.grade`, `reesAlgebra.grade`, `reesAlgebra_eq_coeffSubalgebra`, `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow` (TauCeti/RingTheory/GradedAlgebra/Veronese.lean), `AlgebraicGeometry.Proj.toSpecCoeff`, `TauCeti.Comodule.isInternal_weightSpace`, `TauCeti.Toric.Fan.starSubdivisionAlong`, Mathlib `AddSubmonoid.fg_eqLocusM`, `IsLocalization.integralClosure`, `TensorProduct.toIntegralClosure_bijective_of_smooth`. Neither pin has algebraic stacks, coarse moduli spaces, Zariski–Riemann spaces or a Veronese invariance of `Proj` (searched by object).
- Cross-roadmap citations resolved: 16 roadmaps, about 60 section and name citations; 13 on main, and IntegralClosureOfIdealsAndReductionsPartII, LocalUniformization and ConeComplexesAndSubdivisions at their open heads. All found; ICIR §7.3 (a) and §7.4 are stated for arbitrary domains, as the ring form of 5.3 needs.
- Declared gaps: the three slugs agree between the plan and the README contracts; each is precise and minimal (SchemeAndStackFoundations §1.23 proves `finite_quotient_coarse` for a finite group only, §1.22 has no algebra objects, EquivariantIntersectionTheory §0.1 takes `AddSubgroup ℤ`). The acceptance is conditional on them.
- Dependency check: `depcheck: 45 roadmaps, 162 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` gives five `sorry` warnings and nothing else; the five elaborated types equal the README statements, no binder lost; none of the five closes with `rfl`, `simp`, `infer_instance` or `aesop`.
- Pull request text: title and description read against the head; no sentence contradicted (five declarations, three open suppliers, a new roadmap).

Overlap check: read ToricWeakFactorization, LocalUniformization, EquivariantIntersectionTheory, StackPointsAndResidualGerbes, SchemeAndStackFoundations, and also GroebnerGeometry §4.1, IntegralClosureOfIdealsAndReductionsPartII (scope) and ResolutionOfSingularitiesCharacteristicZero; shared objects and owners: monomial valuations (LocalUniformization §1.2, cited), degrees of homogeneous units (EquivariantIntersectionTheory §0.1, cited with a gap), quotient stacks, root stacks and coarse spaces (SchemeAndStackFoundations, cited), Veronese invariance of the relative Proj (StableReduction §2.5, cited), extended Rees ring of one ideal (GroebnerGeometry §4.2, cited), star subdivisions and normal fans (ConeComplexesAndSubdivisions, cited); Rees algebras of filtrations, weighted blow-ups and valuative `ℚ`-ideals are excluded by ICIR Part II's scope and owned here; marked ideals of ResolutionOfSingularitiesCharacteristicZero are a different carrier. Nothing is owned twice.

Downstream use: Quek's criterion in ring form (5.3), 6 clauses: domain → Mathlib `IsDomain`; graded subalgebra with `R₀ = A` → `TauCeti.coeffSubalgebra` of a `SetLike.GradedMonoid` family; finite generation → `Subalgebra.FG`; integrality → `IsIntegral`; valuation rings over `A` → `ValuationSubring (FractionRing A)`; route → ICIR Part II §§6.1, 6.2, 7.3 (a), 7.4 with `exists_grade_mul_eq_pow`. A probe specialising it to `fun n ↦ J ^ n` for a finitely generated ideal `J` elaborates with `reesAlgebra_eq_coeffSubalgebra` and `reesAlgebra.fg`, no extra hypothesis.

Downstream use: coarse space of a weighted blow-up (4.5, for weak factorization), 6 clauses: quasi-compact `X` → Mathlib; Rees algebra and its graded algebra → 3.1; `e` → 3.2; `Proj_X` → Tau Ceti `relativeProj`; `Bl_{I_d}X` → Tau Ceti `IdealSheafData.blowup` (4.3); coarse space → 1.3 with `gap:ssf-finite-flat-quotient-coarse`.

Downstream use: blow-up of a reduced centre on a regular Deligne–Mumford stack (weighted resolution), 7 clauses: centre → 6.5; its Rees algebra → 5.3, 6.2; algebras on a stack → 3.5 with `gap:ssf-graded-algebras-on-stacks`; blow-up → 4.7, 1.5; regular atlas, Deligne–Mumford where weights are invertible → 6.2; `E` Cartier → 4.1, 4.7; preimage of the centre is `v(E)` → 6.3.

Source independence: about 78 passages compared (the 70 locators and 8 further: the route of 0.1, the definitions of periodic and relevant in 0.5, the functor of points of 1.1, the cyclotomic definition of 2.3, the statement of 0.4, the centre definition of 6.5, the definition of 7.5, the docstring of `isIntegral_coeffSubalgebra_iff`) with 7 sources, none shared beyond what the mathematics forces (longest shared run 6 words, in the quantifier order of the centre definition, abramovich-temkin-wlodarczyk2024 line 433); largest share abramovich-temkin-wlodarczyk2024, about 33 of 134 locators; contents compared with abramovich-temkin-wlodarczyk2024: independent (the source puts valuative ideals and centres, §2, before blow-ups, §3; the roadmap puts Rees algebras and blow-ups before valuative ideals and adds Layers 0, 2 and 7, which have no counterpart there; Layer 7 draws on abramovich-quek2024 §§2.1, 2.3, 2.2, 3.1 with two sections on §2.1 and the order of §2.2 and §2.3 exchanged).

Research link: Layers 3–6 are the foundations used by Abramovich–Temkin–Włodarczyk (2024, §§2–3) and Quek (2022, §§2.2, 4) for weighted and logarithmic resolution; Layer 7 is Abramovich–Quek (2024, §§2–3); Layer 2 is Abramovich–Hassett (2011, §2). Rests on the README Summary and on the sources read.

## Not verifiable

- olsson2016 §10.2.7: uncertified; cited for the attribution of the stack-theoretic Proj, which abramovich-temkin-wlodarczyk2024 (line 480) and quek2022 (line 788) both make.
- mumford-fogarty-kirwan1994 Definition 0.6: uncertified; Theorem 1.1 and Amplification 1.3 are the numbers Brenner–Schröer cite.
- wlodarczyk2023: uncertified, in the References only.
- alper2013: Definition 4.1 and Theorem 4.16 read in the operator's copy of the preprint; the journal numbering the README's DOI points to was not compared.
- bergh2017, bergh-rydh2019, wlodarczyk2025-torus-actions: named only for what is outside the roadmap; not opened.

Automatic checks set aside as false positives: the name resolver's two unresolved names, the geometric-fibre criterion for tame stacks and the stack of a sheaf, are names of SchemeAndStackFoundations §1.23 and §1.18, which writes the first as a suffix after `IsTame` and the second in italics.

## Source issues

- **Gap** in brenner-schroer2003 at Lemma 2.4, proof of the last assertion (arXiv v3, p. 8): the source says the finitely generated submonoid may be assumed saturated; it should treat the given submonoid, since saturating `⟨2, 3⟩ ⊆ ℤ` replaces `k[x², x³]` by `k[x]`; affects the proof.
- **Error** in brenner-schroer2003 at Example 2.8 (arXiv v3, p. 9): the source says the example shows that the ideal generated by the relevant elements does not commute with base change; it should say only that a non-relevant element becomes relevant, since `(yz, xy, xz)` extends to `(x)` once `u` is a unit; affects nothing.
- **Error** in abramovich-quek2024 at Example 2.10 (p. 10): the source says the weighted blow-up with weights `w` is the multi-weighted blow-up for every `n`; it should require `n ≥ 2`, since for `n = 1`, `w = (d)`, `d ≥ 2`, the ideal `(x)` has no exceptional ray; affects a stated result.
- **Misprint** in abramovich-quek2024 at Example 2.10 (p. 10): the source writes `b = gcd(2, 3, 3)` for the ideal `(x², y³, z³)`; it should be the greatest common divisor of the weights `(3, 2, 2)`, also `1`; affects nothing.
- **Misprint** in abramovich-quek2024 at Example 2.20 (ii) (p. 14): the source writes the factor of `x² + y²` with `x′` to the first power; it should be `x′²`, as in part (i); affects nothing.

## For the human reviewers

- quek-rydh-weighted-blowups (Quek–Rydh, « Weighted blow-ups », 2022) is an unpublished manuscript read from a copy the operator holds; the README (References) cites it only for proof routes it writes out itself.
