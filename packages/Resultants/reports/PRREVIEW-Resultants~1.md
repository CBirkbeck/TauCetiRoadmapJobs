# Review of Resultants (pull request #8345 at fa208eb)
**Verdict:** needs changes

**Summary.** Changes are needed, for three findings, none of which is a false theorem: every statement I computed (the degree formulas, the Eagon–Northcott terms, the sign and weight conventions, the dimension counts of §§4.5 and 4.11) came out as written. `Suggested.lean` elaborates only under a `set_option`; five Tau Ceti declarations that the README's `*Needs:*` lines and supplier contracts cite do not exist at the pinned Tau Ceti, and for two of them nothing at the pin states the fact; and the third bullet of §4.7 asks for the same theorem that the open roadmap MultivariateResultantsAndDiscriminants owns in its §3.7, with no owner named here. There are two small corrections and two format notes, none blocking. Nothing is left for a human to decide beyond the unread sources listed at the end.

## R01 (P2) — `Suggested.lean` elaborates only under `set_option maxSynthPendingDepth 3`

The acceptance file may carry no `set_option`: a statement that needs an override is not a statement against the pinned libraries as an implementer will meet them. Line 38 of `TauCetiRoadmap/Resultants/Suggested.lean` sets `maxSynthPendingDepth 3` for the whole file. On a copy with that line removed, elaboration fails at two places, both with "failed to synthesize `AddCommGroup (EagonNorthcottTerm A F G n i)`": in `eagonNorthcottX` (line 195 of the file) and in the statement of `exists_extendScalars_eagonNorthcottComplex_iso` (line 267). Everything else elaborates without it.

The smallest change: delete line 38 and give those two places the instance they cannot find, for instance by writing the term there as the explicit tensor product `(⋀[A]^(n + i) F ⊗[A] Dual A (Sym[A]^i G)) ⊗[A] Dual A (⋀[A]^n G)` instead of through the `abbrev`, or by making `EagonNorthcottTerm` a `def` with its `AddCommGroup` and `Module` instances stated once. I did not test a repair.

## R02 (P2) — Five Tau Ceti declarations the README cites are not in the pinned Tau Ceti, and two of them have no counterpart there

A `*Needs:*` line that names a library declaration tells an implementer the fact is available. I searched the pinned Tau Ceti (commit f98bd9c) and the pinned Mathlib for each name and for its stem.

Three exist under another name, and the citation should use it:

- `HomologicalComplex.nonempty_homotopyEquiv_homologyComplex` (§0.1, line 155; contracts, line 1591): the pin has `HomologicalComplex.exists_homotopyEquiv_d_eq_zero` in `TauCeti/Algebra/Homology/Split.lean`.
- `Module.Basis.cohomologyTopLinearEquivDual` (§3.3, line 679; contracts, line 1607): the pin has `Module.Basis.cohomologyTopLinearEquivLinearMap` and `Module.Basis.bijective_cohomologyMul_flip` in `TauCeti/AlgebraicGeometry/Cohomology/ProjectiveSpace/Duality.lean`. Its target is `𝒜 j →ₗ H^{n+1}(𝒪(m + j))`, not a dual, so the sentence "the duality between the top cohomology … and `Sym^kG`" needs the identification of `H^{n+1}(𝒪(−n−2))` with the base ring said.
- `AlgebraicGeometry.Scheme.IdealSheafData.isRelativeEffectiveCartier_of_locallyPrincipal_of_forall_isEffectiveCartier_comap_fiberι` (§4.3, line 968; contracts, line 1621): the pin has `isRelativeEffectiveCartier_iff_forall_isEffectiveCartier_comap_fiberι` in `TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Fiber.lean`, which asks for `X` locally Noetherian and the closed subscheme flat over `S`, not for local principality. The route of §4.3 has to supply that flatness.

Two have no counterpart that I could find, so the routes that rest on them have an unowned input:

- `TauCeti.exact_baseChangeKoszulDifferential_symmetricAlgebra` (§0.2, line 191; contracts, line 1571). The route of §0.2 says the positive strands of `Sym N ⊗ ⋀^• N` for `N` free of finite rank "are exact by the lemma of Tau Ceti". No file under `TauCeti/RingTheory/KoszulComplex/` or `TauCeti/LinearAlgebra/SymmetricAlgebra/` states exactness of a Koszul complex over a symmetric algebra; the nearest are `TauCeti.exact_koszulDifferential_of_retract` and `TauCeti.koszulComplex.exactAt_of_isWeaklyRegular`.
- `AlgebraicGeometry.isClosedImmersion_iff_injective_rationalPoints_and_tangent` (§4.5, line 1108; contracts, line 1624). No criterion for a closed immersion by points and tangent vectors is at the pin.

For these two, either state the fact as a target of this roadmap (the free case of §0.2 as the first statement of §0.2, by the regular sequence of variables and `TauCeti.koszulComplex.exactAt_of_isWeaklyRegular`; the criterion as a statement of §4.5 with its hypotheses), or cite the roadmap section that owns it.

## R03 (P2) — The third bullet of §4.7 is the theorem that MultivariateResultantsAndDiscriminants §3.7 owns, and this README names no owner for it

Two roadmaps that each ask for a proof of one theorem get it formalised twice. §4.7, lines 1188–1193, asks to prove that over every ring `k` the kernel of `k ⊗ U_d → Γ(Z_k, 𝒪)` is the set of `a` with `x_i^N a ∈ (f_1, …, f_r)`, is generated by the image of `e`, which is a nonzerodivisor, and is prime when `k` is a domain. The open roadmap MultivariateResultantsAndDiscriminants (pull request #7190), §3.7 of its `README.md`, asks to prove that for every commutative ring `k` the degree-zero inertia ideal of the generic forms is generated by the image of the universal resultant, that this image is a nonzerodivisor, and that it is prime over a domain. By the second bullet of §4.7 and §2.1 there, `e` is that universal resultant, so these are one statement. That README's scope section records it: Resultants §4.7 "restates for the equation of that divisor the statements of §3.7 …; §3.7 here owns those statements." The scope paragraph *Resultants of forms* here (lines 1512–1520) puts inertia forms outside the roadmap only "in positive degree" and says the kernel in §4.7 is a statement about `Res(E)`, so both texts own the degree-zero case.

What is this roadmap's own is already in §4.5: `Res(E)` is the scheme-theoretic image of `Z`, after every base change. The smallest change is to say in §4.7 that the third bullet is the case `E = ⊕_i 𝒪(d_i)` over `ℤ` of that statement of §4.5, a consequence and not a further target, and to say in *Resultants of forms* that the principal generator, nonzerodivisor and primality of the degree-zero inertia ideal over every ring belong to MultivariateResultantsAndDiscriminants §3.7. If the two authors prefer the reverse, that README has to change instead; one of the two must cite the other.

## C01 — The module docstring of `Suggested.lean` does not say which headline theorems are missing or why

Of the four main theorems of the Summary, the file states only the second (Eagon–Northcott) and, from the fourth layer, the determinant class of §4.1. The docstring says only that "the comparison with the resultant (§4.3) is not prototyped here". A reader cannot tell whether the complex `F(σ, W)` of §2.4, the resultant divisor of §4.3 and the determinantal resultant of §4.10 were judged not statable or left out. Each needs a definition that is itself a construction (the Čech model in the derived category of graded modules; the divisor defined by local determinants of a perfect direct image), so "not statable without that definition" is a sound reason; say it, one line each, with the carrier that is missing.

## C02 — About fifteen declarations of `Suggested.lean` are proved in place by `rfl`, `Iff.rfl` or `simp` and ask an implementer for nothing

`HomologicalComplex.isGradedMinimal_iff` and `CochainComplex.isDeterminant_iff` restate their definitions by `Iff.rfl`; `eagonNorthcottD_zero`, `eagonNorthcottD_succ`, `eagonNorthcottComplex_d_succ`, `symDualContract_tmul`, `eagonNorthcottAugmentation_tmul`, `Homotopy.oddToEven_lof` and the two lemmas on `ModuleCat.extendScalarsDirectSumEquiv` unfold one. They are implementation lemmas for the definitions the headline statements need, not targets. Would you keep only the definitions and the statements with `sorry`, or mark these as the unfolding lemmas of kept definitions? The nineteen statements with `sorry` are real: none closes with `rfl`, `simp` or `infer_instance`.

## N01 — Twenty declarations are placed in root namespaces (`_root_.HomologicalComplex.…`, `_root_.CochainComplex.IsDeterminant`, `_root_.exteriorPower.comul`, `_root_.Homotopy.oddToEven`, `_root_.ModuleCat.…`)

They leave `TauCetiRoadmap.Resultants`, so a library declaration of the same name added later breaks the file. No other roadmap's `Suggested.lean` declares any of these names today.

## N02 — The README names none of the Lean declarations

`eagonNorthcottComplex`, `CochainComplex.IsDeterminant`, `HomologicalComplex.IsGradedMinimal` and the others appear nowhere in §§0.5, 3.3, 3.4 and 4.1, so a prose statement cannot be matched to its formal one.

## Questions for the author

- §4.5, *The meaning of very ample* (lines 1091–1104), says that [GKZ], Chapter 3, §3C, defines very ample by the codimension-`r` and Grassmannian-embedding condition, and that Theorem 3.10 then fails for `𝒪 ⊕ L` on a curve with `deg L > 1`. The computation on the README's side is right (`∇ = {c = 0}` has degree `1`, `∫ c_1(E) = deg L`), and [Ha] has the remark cited. I could not open [GKZ]: is the definition there worded as the README reports, with no further condition?
- §4.5 (lines 1086–1087) says the proof of [W], (9.1.1)(b), stops at a fibre with one point. I could not open [W]: does the statement there assume characteristic zero, in which case there is no missing step?

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.4 explicit differential | `h = 0`; `h ↦ −h`; column shift of the `ℓ`-th term | `π d_h ι`; all signs `+`, as [Cr] 2.2 with `ip = 1 + bh + hb`; column `−a ↦ −(a−ℓ−1)` | agrees | none |
| 0.5 minimal complexes | `A → A` identity; `ℤ[x] → ℤ[x]` by `2`; grading with negative part | not minimal, contractible, not `≅ 0`; not minimal; `A_+^k ⊆ 𝒜_{≥k}` so `1 + n` invertible degreewise | agrees; Lean needs no nonnegativity | none |
| 0.2 split Koszul | `N = M`; `N = 0`; zero map | resolves `R`; `Sym M`; zero differential | agrees; free case unowned at the pin | R02 |
| 0.3 weights | `s = 2`, `d = 1`, `M = 3` | `w = (10, 12)`; `w·α < (d+1)M^s`; base-`M` digits recover `α` | agrees | none |
| 1.1 Koszul complex of a cosection | `s = 0`; `ℰ = 𝒪`, `s = f` | zero differentials; `f : 𝒪 → 𝒪`; `H_0 = 𝒪/f` | agrees | none |
| 1.2 incidence scheme | `V = 𝔸¹`, `σ = t`; `ξ = 0` | `Z = {tx = 0}`, not flat over `V`; `Z = V × X` | agrees | none |
| 1.3 Koszul-regular | `σ = 0`, `ξ ≠ 0`; `σ = t` and its pullback to `t = 0` | `H_1 ≠ 0`; regular; pullback is zero map, not regular | agrees | none |
| 2.1 Čech model | `V = Spec R`; `ξ = 0` | Koszul complex of `ξ → A` with coefficients `W`; `RΓ(V, W) ⊗ A` | agrees | none |
| 2.2 comparison | `V` affine | both sides the sections of `K(σ) ⊗ p^*W` | agrees | none |
| 2.4 minimal complex (headline 1) | `ℙ¹`, `ξ = 𝒪(−1)`, `W = 𝒪(−2)`; `ℙ¹`, `ξ = 𝒪`, `W = 𝒪 ⊕ 𝒪(−2)` | terms `A` in degree `−1`, `A(−1)²` in degree `0`; `A(−1) → A ⊕ A(−1) → A`, the stated automorphism is `1 + (dh + hd)` | agrees | none |
| 2.5 homology | blow-up of `𝔸²`, `W = 𝒪(−2)` | `⊕_d H¹(𝒪(d−2)) = R` in degree `0` | agrees | none |
| 2.6 over a field | `V` a point; `V = 𝔸¹` | `W ⊗ A`; `F_0` of infinite rank | agrees | none |
| 3.1 terms (headline 2) | `(m, n) = (3, 2)`; `m = n`; `n = 1` | ranks `1, 3, 2`, twists `0, 2, 3`; `A(−n) → A`; Koszul terms | agrees with `H^{n−1}(𝒪(−n−k)) = (Sym^kG)^∨ ⊗ (det G)^∨` of the supplier | none |
| 3.3 differentials | `(m, n) = (4, 2)` over `𝔽_2`; `d_1d_2` | `e² ↦ 2e ⊗ e = 0`; value of `μ` on a contraction of `⋀^{n+1}G = 0` | agrees | none |
| 3.4 grade | rows `(x, y, 0)`, `(0, x, y)`; unit `1 × 1`; `φ = 0` | minors `x², xy, y²`, grade `2 = m − n + 1`; quotient `0`; `0 : R → R` | agrees | none |
| Lean `exactAt_eagonNorthcottComplex_genericMap` | `n = 0`; `m < n` | complex `A → A` by the identity; all terms of positive index zero | true without `m ≥ n ≥ 1` | none |
| 4.1 determinant class | `[B → B]` by `a` in degrees `1, 0` and `2, 1`; Koszul on `x, y`; `k[ε]` | `a`; `a^{−1}`; unit; `(d+h)² = 1 + h²` | agrees | none |
| 4.2 order | diagonal `π^{a_i}` over a DVR; degrees `2, 1` | both sides `Σ a_i`; `−ord(a)` | agrees | none |
| 4.3 resultant divisor (headline 3) | `X = S`; `k'/k`; `S ⊔ S`; `k[ε]`; depth count | `t`; norm form and `t^{[k':k]}`; `t_1t_2`; `a²`; `dim Z_s ≤ dim 𝕍_s − 1` | agrees | R02 (name of the fibre criterion) |
| 4.5 multiplicity one | counts for two points, a tangent vector, the singular locus | `N − 2`, `N − 3`, `N − 2` | agrees; hypothesis as in [Bu] Theorem 2.1 | R02 (closed immersion criterion) |
| 4.6 degree | `ℙ^{r−1}`, `𝒪(1)^r`; `ℙ¹`, `𝒪(d_1) ⊕ 𝒪(d_2)`; `𝒪 ⊕ 𝒪(d)` | `r`; total `d_1 + d_2`, partial `d_2` and `d_1`; `d` in `c`, `0` in `f` | agrees with `c^d` of the Summary | none |
| 4.7 forms | `r = 1`; all `d_i = 1`; `d_1 = 0` | `c`; `± det`; `± c^{d_2⋯d_r}` | agrees; third bullet has a second owner | R03 |
| 4.8 binary forms | twists `m+n−1`, `d−1` (`m = n = d`), `m−1` | `A(−1)^{m+n} → A^{m+n}`; `A(−2)^d → A^d`; `A(−2)^n ⊕ A(−1)^{m−n} → A^m`; `binaryResultant(x^m, y^n) = 1` at the pin | agrees | none |
| 4.9 generic rank locus | `m = n = 2`, `r = 1`; `r = 0` | `ad` standard, `bc` not; dimension `3 = r(m+n−r)`; ring `B` | agrees | none |
| 4.10 determinantal resultant (headline 4) | `n = 1`, `r = 0`; `X = S`, `m = n`, `r = n − 1` | `c = m`, `D = Z` for `E^∨`; `c = 1`, `det = 0` | agrees | none |
| 4.11 principal case | `ℙ¹`, `𝒪(−1)³ → 𝒪²`; `𝒪³ → 𝒪(1)²`; `m − r = n − r = 3` | `2·(−3) − 3·(−4) = 6` both; `16 < 2c − 1 = 17`, so the split by rank is needed | agrees; [Bu] proof step fails there | none |
| Lean file under default options | line 38 removed | two failures to synthesize `AddCommGroup (EagonNorthcottTerm …)` | does not elaborate | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §3.1 | yes | yes | exterior powers commute with pullback |
| 1.2 | SchemeAndStackFoundations §0.7 | yes | yes | dimension over a field |
| 2.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology, Čech |
| 2.2 | SchemeAndStackFoundations §2.18 | yes | yes | `DQCoh`, `Rf_*` and its cohomology |
| 2.6 | JacobianChallenge §C.1 | yes | yes | coherent direct images, proper over locally Noetherian |
| 3.1 | SchemeKTheoryOperations §5.3 | yes | yes | `R^{r−1}π_*𝒪(n)` formula |
| 3.3 | SchemeKTheoryOperations §5.3 | yes | yes | same formula |
| 3.4 | SchemeAndStackFoundations §0.17 | yes | yes | depth |
| 4.1 | SchemeAndStackFoundations §0.17 | yes | yes | depth |
| 4.2 | SchemeAndStackFoundations §0.17 | yes | yes | depth |
| 4.3 | EnhancedDerivedSheaves §E1.9 | yes | yes | `perfect_proper_pushforward`, the case of the structure sheaf; `spaceProperSupport_approximation` |
| 4.3 | SchemeAndStackFoundations §§0.7, 0.9, 0.17 | yes | yes | dimension, Noetherian approximation, depth |
| 4.4 | SchemeAndStackFoundations §0.7 | yes | yes | dimension |
| 4.5 | SchemeAndStackFoundations §§0.7, 0.11, 0.17 | yes | yes | dimension, descent along field extensions, depth |
| 4.7 | SchemeAndStackFoundations §2.6 | yes | yes | cohomology of `𝒪(d)` on projective space over a ring |
| 4.8 | ArithmeticDynamics §0.4 | yes | yes | formal-degree binary resultant, value `1` at `(X₀^d, X₁^d)` |
| 4.10 | AlgebraicModuliForArithmeticGeometry §1.7 | yes | yes | rank locus by minors, base change |

- Source locators checked against the text: 12 in 6 sources ([Cr] 2.3(iii), 2.4, 3.2; [Ji] Construction 2.23; [Bu] Theorem 2.1 and proof, Proposition 2.3, Remark 2.4, Theorem 4.4, Proposition 5.5; [GZ] Proposition 1.3; [St] 00N0, 062D; [Ha] remark at the end of §3).
- Library declarations opened at the pin: 14 (among them `Submodule.minorsIdeal` in `TauCeti/RingTheory/FittingIdeal/Basic.lean`, `MvPolynomial.binaryResultant` in `TauCeti/RingTheory/Polynomial/Resultant/BinaryForm.lean`, `Homotopy.normalize` in `TauCeti/Algebra/Homology/Contractible.lean`); about 45 further names confirmed present by search; 5 absent (R02).
- Cross-roadmap citations resolved on main: 17 supplier citations (table above), each section opened; the 15 roadmaps named as boundaries in the scope section are all on main, their sections opened only for ArithmeticDynamics §0.12, AlgebraicModuliForArithmeticGeometry §1.6 and ColemanIntegration L3.Fa.1.
- Automatic checks: the dependency check reports `157 roadmaps, 815 edges, 0 problem(s)`; the section check reports `0 finding(s)`; the targeted build passes with the option of line 38 in place.
- Elaboration: the file as it stands gives 19 `sorry` warnings and no error; `#check` signatures compared with the README, two leads on dropped binders were false (the `Projective` instances are present) and one is deliberate (`IsGradedMinimal` needs no `GradedAlgebra`).
- Downstream use: resultant divisor of §4.3, 10 clauses: proper flat finitely presented `X → S` → Mathlib; fibre dimension → SchemeAndStackFoundations §0.7; bundles and total space → Tau Ceti `totalSpaceScheme`; Koszul complex and zero scheme → §§1.1–1.3; perfect direct image and base change → EnhancedDerivedSheaves §E1.9; determinant class → §§4.1–4.2; relative effective Cartier → Tau Ceti `IsRelativeEffectiveCartier` and its fibre criterion (R02 for the name). Not in Lean (C01).
- Downstream use: Eagon–Northcott resolution, 6 clauses: finite projective `F`, `G` of ranks `m ≥ n` → Mathlib `rankAtStalk`; terms → §3.1 and SchemeKTheoryOperations §5.3; exactness → §§2.5, 3.2; minimality → §0.5; specialization → §3.4, Mathlib `IsWeaklyRegular`; ideal of minors → Tau Ceti `Submodule.minorsIdeal`. In Lean, under the option (R01).
- Downstream use: complex `F(σ, W)` of §2.4, 6 clauses: data `(V, σ, W)` → Conventions; projective cohomology → hypothesis; Čech model → §2.1, Tau Ceti `orderedCechComplex`; graded derived category → Tau Ceti `GradedModuleCat`, Mathlib `DerivedCategory`; assembly → §0.3; uniqueness → §0.5. Not in Lean (C01).
- Filed text: none found.

Overlap check: read MultivariateResultantsAndDiscriminants (open), HomogeneousBorelWeilBott (open, its boundary with the geometric technique), SchemeAndStackFoundations, SchemeKTheoryOperationsPartII and DeformationAndDerivedPatchingAlgebra (main); shared: the degree-zero inertia ideal over every ring, owner MultivariateResultantsAndDiscriminants §3.7 (R03); nothing else shared.

Source independence: 8 passages compared with 6 sources, none shared (longest run, six words, in the acyclicity lemma of §3.4 against [St] 00N0, a statement that can be written one way); largest share [W], 18 of 72 locators; contents not compared with [W], whose text could not be read: by the locators alone, Layers 2, 3 and 4 use its Chapters 5, 6 and 9 in an order that §§2.4 → 3.1 and 3.3 → 4.11 force, and Layers 0, 1 and §§4.1–4.3, 4.10–4.12 have no counterpart chapter.

Research link: The determinant of a Koszul direct image as resultant is the method of Gelfand–Kapranov–Zelevinsky (1994), Weyman (2003), Busé (2004) and Groh–Zach (2026); the divisor of a perfect complex is Knudsen–Mumford (1976). Rests on the README's citations and on [Bu], [GZ] as read.

Scope: mainstream mathematics — Gelfand–Kapranov–Zelevinsky (Birkhäuser 1994), Weyman (Cambridge Tracts 149, CUP 2003), Knudsen–Mumford (Math. Scand. 39, 1976), Jouanolou (Adv. Math. 90, 1991), Busé (J. Pure Appl. Algebra 193, 2004); venues from the DOIs, which resolve to those publishers; no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- [W] (Cambridge University Press): no open copy; (5.1.1), (5.1.2), (5.2.5), (5.5.1), (6.1.6)–(6.1.7), (9.1.1), (9.1.3) not checked, so the source side of 0.4, 0.5, 1.3, 2.4, 2.6 and 4.5 rests on [Cr], [St] and [Bu] alone.
- [GKZ] (Birkhäuser): no open copy; Chapter 2, Proposition 1.4 and Theorem 5.5, Chapter 3, Proposition 3.1, §3C, Theorems 3.10 and 4.11 not checked (1.1, 1.3, 2.4, 4.5, 4.8).
- [KM]: the DOI resolves to the journal's page, which the sources service does not classify as open; Chapter II not checked (4.1).
- [J] (Elsevier), [BV] (Springer), [Del] (AMS), [M] (CUP): paywalled; Proposition 2.3 and (3.3.8)–(3.3.9) of [J] (4.7) and the five locators of [BV] (4.9) not checked.
- [D]: the publisher's page is not classified as open by the sources service; Définition 3 not checked (4.7).
- The historical sentences of the Summary attributed to Jouanolou's introduction: not checked, same reason.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged lines 854 and 1352–1353 of the README, which stand inside fenced code blocks indented under list items, where such syntax is allowed.

## Source issues

- **Error** in Bu at Theorem 2.1, proof (arXiv v1, p. 5): the source says the maps of rank at most `r` along a tangent vector are the pairs with value and derivative both of rank at most `r`, of codimension `2(m−r)(n−r)`; it should be that this set contains every jet whose value has rank below `r`, of codimension `(m−r+1)(n−r+1)`, smaller when `m−r = n−r = 3`; affects the proof.
- **Misprint** in GZ at §1.2, before Proposition 1.3 (p. 4): the source says the multiplicity `[K(W) : K(∇)]` is the transcendence degree of the function fields; it should be the degree of the finite extension of function fields; affects nothing.

## For the human reviewers

- Not tested: [W] carries the largest share of the locators (18 of 72) and neither its text nor its table of contents could be read; the wording and arrangement checks were not made against it.
- Not tested: [GKZ], the second source by share (11 of 72), could not be read either; the README's statement that its notion of very ample (Chapter 3, §3C) is too weak for its Theorem 3.10 is unchecked.
