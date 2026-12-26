# Review of Resultants (pull request #8345 at 231998b)
**Verdict:** needs changes

**Summary.** Changes are needed, for two findings; no stated theorem came out false, and every value I recomputed (degrees, terms of the complexes, signs, dimension counts, the Lean statements at their degenerate cases) agrees with the text. Three Tau Ceti declarations that §0.1, §1.1 and the supplier contracts cite do not exist at the pinned Tau Ceti, and the fourth statement of §0.1 is also planned, in a more general form, by the open roadmap HomogeneousBorelWeilBott in its §0.5, with no owner named. The three findings of the previous review are repaired. There is one small correction and one format note, neither blocking. For the human reviewers there is only the list of sources that could not be read.

## R01 (P2) — Three Tau Ceti declarations cited in §0.1, §1.1 and the supplier contracts are not in the pinned Tau Ceti

A `*Needs:*` line or a contract that names a library declaration tells an implementer the object is there to use; here the route of §1.1 starts from one that is not. I searched the whole of the pinned Tau Ceti (commit f98bd9c) and the pinned Mathlib for each name and for the object.

- `SheafOfModules.koszulComplex` and `SheafOfModules.koszulComplex.map` (route of §1.1, line 368; its `*Needs:*`, line 378; contracts, lines 1657–1658, "the Koszul complex of a map from a sheaf of modules to the structure sheaf, and its naturality"). The identifier `koszulComplex` occurs only under `TauCeti/RingTheory/KoszulComplex/`, `TauCeti/RingTheory/FormalGlueing/`, `TauCeti/RingTheory/LocalRing/` and `TauCeti/Geometry/Manifold/Morse/Boundary/`, always for modules over a ring (`TauCeti.koszulComplex` in `TauCeti/RingTheory/KoszulComplex/Basic.lean`); no file defines a Koszul complex of a sheaf of modules, and Mathlib has none.
- `TauCeti.LinearSpecialContraction.baseChange` (`*Needs:*` of §0.1, line 162; contracts, line 1660, "their base change"). No file that mentions `LinearSpecialContraction` contains a base change; the nearest declarations are `TauCeti.LinearSpecialContraction.lTensor` and `rTensor` in `TauCeti/Algebra/Homology/Contraction/Linear/TensorProduct.lean`, the tensor product of a contraction with a fixed module.

The smallest change: §1.1 already asks to construct `K(s)` and prove its naturality, and §0.1 already asks that an additive functor preserve a contraction, so drop the three names from the route, the two `*Needs:*` lines and the two contract entries (or cite `TauCeti.koszulComplex` on affine opens and `lTensor`/`rTensor`), so that the constructions read as this roadmap's targets. If the declarations were added to Tau Ceti after the pin, say so as §0.2 and §4.5 do for theirs, subject to C01.

## R02 (P2) — The fourth statement of §0.1 is also a target of the open roadmap HomogeneousBorelWeilBott §0.5, and neither text names an owner

Two roadmaps that each ask for one lemma get it formalised twice. §0.1, lines 152–155, asks: for a bounded above complex of flat modules with `H^j(C)` flat for `j > i`, the map `H^i(C) ⊗_R R' → H^i(C ⊗_R R')` is an isomorphism, by descending induction on the flatness of `C^j/B^j`. HomogeneousBorelWeilBott (pull request #8424), §0.5 "Base change for complexes of flat modules" of its `README.md`, first bullet, asks the same with the same induction, a little more generally (only `C^j` for `j > i` is assumed flat, and the comparison is for every `R`-module). Neither README mentions the other for it. That section also names what the pin has for the two steps, which §0.1 does not cite: `HomologicalComplex.homologyBaseChange_bijective_of_flat_quotient` in `TauCeti/Algebra/Homology/ModuleCat/FlatQuotient.lean` (I opened it: the comparison is bijective when the next term and the next cokernel are flat) and `HomologicalComplex.flat_cycles_of_flat_X_of_flat_cokernel` in `TauCeti/Algebra/Homology/ModuleCat/FlatCycles.lean`.

One of the two must own it and the other cite it. This roadmap is the earlier of the two in the merge order, so the smaller change is to keep the statement here, in the generality of the other text, add the two declarations to the `*Needs:*` line of §0.1, and say in *Scope and ownership* that §0.1 owns it; HomogeneousBorelWeilBott §0.5 then cites `Resultants §0.1` for its first bullet. The reverse is possible only if that roadmap is placed before this one.

## C01 — Three passages describe Tau Ceti "after the pin, at commit `97a439ed29`", which a reader cannot check and which will not stay true

§0.2 (lines 177–179), §0.5 (lines 335–337) and §4.5 (lines 1128–1130) each say what Tau Ceti has at a later commit, and two of them give names (`TauCeti.exact_baseChangeKoszulDifferential_symmetricAlgebra`, `AlgebraicGeometry.isClosedImmersion_iff_injective_rationalPoints_and_tangent`) that the pinned library does not contain; the pinned checkout does not contain that commit either, so I could not confirm them. The three statements are targets here with their own routes, which is the repair the previous review asked for, so nothing rests on these sentences. Would you drop them, or keep only "the pinned Tau Ceti does not state this"? When the pin moves, the declarations are cited in the ordinary way.

## N01 — A pull-request number stands twice in the README

"MultivariateResultantsAndDiscriminants §3.7 (PR #7190)" in §4.7 (line 1262) and in *Resultants of forms* (line 1590): the roadmap's name and section are the citation, and the number means nothing once that roadmap is merged.

## Earlier findings

- R01 of the previous review (a `set_option` in `Suggested.lean`): repaired. The file has no `set_option`; a local `AddCommGroup` instance for the terms (line 161) replaces it, and the file elaborates with `sorry` as its only warning.
- R02 (five Tau Ceti names absent at the pin): repaired for those five. §0.1 now cites `HomologicalComplex.exists_homotopyEquiv_d_eq_zero`, §3.3 `Module.Basis.cohomologyTopLinearEquivLinearMap` with "§3.3 uses the chosen basis to identify `H(−n)` with the base ring", §4.3 the criterion `…isRelativeEffectiveCartier_iff_forall_isEffectiveCartier_comap_fiberι` with flatness of the quotient supplied by Stacks 00MF; the free case of §0.2 and the closed immersion criterion of §4.5 are now targets with routes ("The pinned Tau Ceti doesn't state this, so prove it here"). R01 above is about three other names.
- R03 (the degree-zero inertia ideal owned twice): repaired. §4.7 now has "MultivariateResultantsAndDiscriminants §3.7 … owns the statements about its generator, regularity and primality over domains. These consequences add no target here", and the scope paragraph says the same; that roadmap's scope section agrees at its head.
- C01 (docstring silent on missing headlines): repaired, the module docstring names §§2.4, 4.3 and 4.10 with the construction each lacks. C02 (unfolding lemmas): two remain and the docstring says what they serve. N01, N02: repaired (declarations are in the roadmap's namespace; the README has *Lean* paragraphs).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 projective cohomology | `ℤ →2 ℤ`; `⊕_ℚ ℤ → ℚ` | no map `ℤ/2 → ℤ`; `H⁰` free, `B¹ = ℚ` not projective, first statement only | agrees | none |
| 0.1 fourth statement | `ℤ →2 ℤ`, `i = 0` and `i = 1` | `H¹ = ℤ/2` not flat, `H⁰(C ⊗ 𝔽_2) = 𝔽_2 ≠ 0`; `i = 1` holds by right exactness | true; second owner | R02 |
| 0.2 split Koszul; Lean `exact_koszulDifferential_of_split` | `N = 0`; `N = M = R`; zero map | trivial; `R[x] →x R[x]`, kernel `0` in degree 1; `H_1 ⊇ N ≠ 0`, excluded by the retraction | agrees | none |
| 0.3 weights | `s = 2`, `M = 3`, `d = 1` | `w = (10, 12)`; `w·α < 2·9` forces `|β+γ| ≤ 1`; digits give `β + γ = α` | agrees | none |
| 0.4 explicit differential | `h = 0`; `h ↦ −h`; column of the `ℓ`-th term | `π d_h ι`; all signs `+`, as [Cr] 2.1 with `ip = 1 + bh + hb`; `−a ↦ −(a−ℓ−1)` | agrees | none |
| 0.5 minimal complexes; Lean `isIso_hom_of_isGradedMinimal` | `A → A` identity; `ℤ[x] →2`; `𝒜` with negative degrees; lowest term with `H_i = 0` | not minimal; `2A ⊄ A_+`; `A_+^j M_{≥b} ⊆ M_{≥b+j}` still; `F_i = A_+F_i ⇒ 0` | agrees | none |
| 1.1 Koszul complex of a cosection | `s = 0`; `ℰ = 𝒪`, `s = f` | zero differentials; `f : 𝒪 → 𝒪` | agrees; library names absent | R01 |
| 1.3 Koszul-regular | `σ = 0`, `ξ ≠ 0`; `σ = t` on `𝔸¹`; its pullback to `t = 0` | `H_1 ≠ 0`; `tx` nonzerodivisor in `R[t, x]`; zero map | agrees | none |
| 2.3 base change | `V = Spec ℤ/2` over `ℤ`, `R' = ℤ/2`; `V` affine flat | `Tor_0, Tor_1` both `≠ 0` against one degree; `Γ(V, W) ⊗ R'` | agrees | none |
| 2.4 minimal complex (headline 1) | `ℙ¹`, `ξ = 𝒪(−1)`, `W = 𝒪(−2)`; `ξ = 𝒪`, `σ = 1`, `W = 𝒪 ⊕ 𝒪(−2)` | `F_{−1} = A`, `F_0 = A(−1)²`; `A(−1) → A ⊕ A(−1) → A` | agrees | none |
| 2.5 homology | blow-up of `𝔸²`, `W = 𝒪(−2)`; `ξ = R`, `σ = 0` | `⊕_d H¹(𝒪(d−2)) = R` in degree 0 = `coker(A(−1)² → A)`; `H_1 = A(−1)` | agrees | none |
| 2.6 over a field | `V` a point; `V = 𝔸¹` | `W ⊗ A`; `F_0 = k[t] ⊗ A`, infinite rank | agrees | none |
| 3.1–3.2 terms and resolution (headline 2) | `(m, n) = (3, 2)`; `m = n`; `n = 1`; `ℤ/4` | ranks `1, 3, 2`, twists `0, 2, 3`; `A(−n) → A`; Koszul; `J_n` and minors both saturated of rank `binom(m, n)` | agrees with SchemeKTheoryOperations §5.3 | none |
| 3.3 Lean `eagonNorthcottD_comp…`, `range_…FirstDifferential` | `d_1d_2` on `x ⊗ l ⊗ μ`; `n = 0`; `F = G = A`, `φ = a` | `μ(ι_l ⋀^{n+1}φ(x)) = 0`; range `⊤` = minors of size 0; `(a)` both sides | agrees | none |
| 3.4 Lean `exactAt_…genericMap`, `…of_isWeaklyRegular`, `projectiveDimension_…` | `n = 0`; `m < n`; `rs = [1, 0, 0]`; unit `1 × 1` | `A → A` identity; positive terms zero; forces `I = R`, contractible; quotient `0`, excluded by `hne` | agrees | none |
| 3.4 acyclicity lemma; Lean `ChainComplex.one_le_depth_homology` | field; `k[[x]]`: `R →x R`, `R →0 R` | `C_i = 0` for `i ≥ 1`; `H_1 = 0`, depth `⊤`; `H_1 = R`, depth 1 | agrees with Stacks 00N0 | none |
| 4.1 determinant class; Lean `IsDeterminant` and its six theorems | `[B →a B]` in degrees 1, 0 and 2, 1; `K = 0`; `(d+h')(d+h)` | `a`; `a^{−1}`; all equalities hold in the zero ring; `1 + kd + h'h`, `dkd = 0` | agrees; torsion convention at the pin is the inverse | none |
| 4.2 order | diagonal `π^{a_i}` over a DVR; degrees 2, 1 | `Σ a_i` both sides; `−ord(a)` | agrees | none |
| 4.3 resultant divisor (headline 3) | `X = S`; `k'/k` with `𝒱 = k'`, `k`; `S ⊔ S`; `k[ε]`; depth count | `t`; norm form, `t^{[k':k]}`; `t_1t_2`; `a²`; `dim Z_s ≤ dim 𝕍_s − 1`, fibre over a codimension-one point finite | agrees | none |
| 4.4 multiplicity | curve, `𝒪 ⊕ L`; surface, `𝒪² ⊕ L` | `∇ = {c = 0}`, degree `deg L`, `c^d` on `ℙ¹`; `∇ = {c_1 = c_2 = 0}`, codimension 2 | agrees | none |
| 4.5 multiplicity one | counts; `r = 1`, `X = Spec k'` separable; `𝒪 ⊕ 𝒪(d)`, `d ≥ 2` | `N−2`, `N−3`, `N−2` against `dim Z = N−1`; union of `[k':k]` distinct hyperplanes; kernel `(c)` against `c^d` | agrees; both directions of the first bullet checked on `k × k` and `k[ε]` | none |
| 4.6 degree | `ℙ^{r−1}`, `𝒪(1)^r`; `ℙ¹`, `𝒪(d_1) ⊕ 𝒪(d_2)`; point, `E = 𝒱 = k²` | `(−1)^{r+1} r (−1)^{r−1} = r`; `(1−d_1) − (1−d_1−d_2) = d_2`; `2 − 2 = 0` | agrees | none |
| 4.7 forms | `r = 1`; all `d_i = 1`; `d_1 = 0`; `P = c·e` | `c`; `A(−r) → A`, `± det`; `± c^{d_2⋯d_r}`; `c = 1` from the value at `(x_i^{d_i})` | agrees | none |
| 4.8 binary forms | `W = 𝒪(m+n−1)`, `𝒪(d−1)`, `𝒪(m−1)`; `m = n = 1` | `A(−1)^{m+n} → A^{m+n}`; `A(−2)^d → A^d`; `A(−2)^n ⊕ A(−1)^{m−n} → A^m`; sizes 2, 1, 1 | agrees; `binaryResultant_X_pow_X_pow` is `1` at the pin | none |
| 4.10 determinantal resultant (headline 4) | `ℙ¹`, `𝒪(−2)² → 𝒪`, `𝒱 = ⟨x², y²⟩²`; `k² → k`; `dim D_s` | `Res(aX+bY, a'X+b'Y)^2 = (ab'−a'b)²`; kernel line; `dim X_s + rank 𝒱 − c ≤ rank 𝒱 − 1` | agrees | none |
| 4.11 principal case | `ℙ¹`, `𝒪(−1)³ → 𝒪²`; `𝒪³ → 𝒪(1)²`; rank `< r` stratum | `2·(−3) − 3·(−4) = 6 = n·c_1(E^∨)`; `6 = 2·3`; codimension `c + (m−r) + (n−r) + 1 ≥ c + 3` | agrees | none |
| 4.12 rules | composition with `g` of degree `h`; `ℓ = y^d` on `ℙ¹` | rank `h^{r−1}`, `Res(g) = ±1`; `(coefficient of x^n)^d` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §3.1 | yes | yes | stalks and pullback of exterior powers |
| 1.2 | SchemeAndStackFoundations §0.7 | yes | yes | dimension over a field |
| 2.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| 2.2 | SchemeAndStackFoundations §2.18 | yes | yes | derived category of quasi-coherent complexes, direct images |
| 2.6 | JacobianChallenge §C.1 | yes | yes | coherent direct images under proper maps |
| 3.1 | SchemeKTheoryOperations §5.3 | yes | yes | `R^{r−1}π_*𝒪(n) = (Sym^{−r−n}E)^∨ ⊗ (det E)^∨` |
| 3.3 | SchemeKTheoryOperations §5.3 | yes | yes | same formula |
| 3.4 | SchemeAndStackFoundations §0.17 | yes | yes | depth |
| 4.1 | SchemeAndStackFoundations §0.17 | yes | yes | depth |
| 4.2 | SchemeAndStackFoundations §0.17 | yes | yes | depth |
| 4.3 | EnhancedDerivedSheaves §E1.9 | yes | yes | `perfect_proper_pushforward`: perfect and compatible with every base change for proper, flat, finitely presented maps; `spaceProperSupport_approximation` |
| 4.3 | SchemeAndStackFoundations §§0.7, 0.9, 0.17 | yes | yes | dimension, Noetherian approximation, depth |
| 4.4 | SchemeAndStackFoundations §0.7 | yes | yes | dimension |
| 4.5 | SchemeAndStackFoundations §§0.7, 0.11, 0.17 | yes | yes | dimension, descent along field extensions, depth |
| 4.7 | SchemeAndStackFoundations §2.6 | yes | yes | cohomology of twists on projective space |
| 4.8 | ArithmeticDynamics §0.4 | yes | yes | binary resultant at formal degrees by dehomogenization |
| 4.10 | AlgebraicModuliForArithmeticGeometry §1.7 | yes | yes | rank locus by `(r+1)`-minors, base change |

- Source locators checked against the text: 17 in 6 sources ([Cr] 2.1, 2.3, 2.4, 3.2; [Ji] Construction 2.23, p. 22; [Bu] Theorem 2.1 with its proof, Proposition 2.3, Remark 2.4; [GZ] Proposition 1.3 and equation (8); [Ha] Remark at the end of §3; [St] 00MF, 00N0, 062D, 01ZM, 01ZR, 0B8W, 04AI, 081F).
- Library declarations opened at the pin: 31 (file and namespace read for each name on a `*Needs:*` line or in the contracts, among them `TauCeti.GradedModuleCat.isIso_of_sub_id_mem_positive_smul_top` in `TauCeti/Algebra/Category/GradedModuleCat/Projective.lean`, `IsLocalRing.depth_eq_add_of_flat` in `TauCeti/RingTheory/Depth/Flat.lean`, `Submodule.minorsIdeal` in `TauCeti/RingTheory/FittingIdeal/Basic.lean`, `MvPolynomial.binaryResultant` in `TauCeti/RingTheory/Polynomial/Resultant/BinaryForm.lean`); 3 absent (R01); 2 said by the README itself not to be at the pin (C01).
- Cross-roadmap citations resolved on main (f06a390): 17 supplier citations (table above) and the 14 boundary sections of *Scope and ownership*, each heading found; MultivariateResultantsAndDiscriminants §3.7 and its scope paragraph read at the open head.
- Automatic checks: the dependency check gives `depcheck: 159 roadmaps, 845 edges, 0 problem(s)`; the section check gives `sections: 0 finding(s)`; the supplier-gap check and the targeted build did not fail.
- Elaboration: `Suggested.lean` gives 19 `sorry` warnings and no error, with no `set_option`. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 19 closes. The 37 elaborated signatures compared with the README: the three leads on dropped binders are not defects (the `Projective` instances are in the types as `Module.Projective`; `IsGradedMinimal` does not need `GradedAlgebra`).
- Downstream use: resultant divisor of §4.3, 8 clauses: proper flat finitely presented `X → S` → Mathlib; fibre dimension → SchemeAndStackFoundations §0.7; bundles and total space → Tau Ceti `totalSpaceScheme`; Koszul complex and zero scheme → §§1.1–1.3 (R01 for the library name); perfect direct image and base change → EnhancedDerivedSheaves §E1.9; determinant class and effectiveness → §§4.1–4.2; relative effective Cartier → Tau Ceti `IsRelativeEffectiveCartier` and its fibre criterion; arbitrary base → SchemeAndStackFoundations §0.9. Not in Lean, and the docstring says why.
- Downstream use: Eagon–Northcott resolution, 6 clauses: finite projective `F`, `G` of ranks `m ≥ n` → Mathlib `rankAtStalk`; terms → §3.1 and SchemeKTheoryOperations §5.3; exactness and minimality → §§2.5, 3.2, 0.5; differentials → §3.3; specialization → §3.4, Mathlib `IsWeaklyRegular`; ideal of minors → Tau Ceti `Submodule.minorsIdeal`. In Lean. Complex `F(σ, W)` of §2.4, 6 clauses: data → Conventions; projective cohomology → hypothesis; Čech model → §2.1, Tau Ceti `orderedCechComplex`; graded derived category → Tau Ceti `GradedModuleCat`, Mathlib `DerivedCategory`; assembly → §0.3; uniqueness → §0.5. Not in Lean, and the docstring says why.
- Filed text: none found.

Overlap check: read MultivariateResultantsAndDiscriminants (open), HomogeneousBorelWeilBott (open), SchemeAndStackFoundations, SchemeKTheoryOperationsPartII and DeformationAndDerivedPatchingAlgebra (main); shared: base change of cohomology for a bounded above complex of flat modules, in §0.1 here and HomogeneousBorelWeilBott §0.5, no owner named (R02); the degree-zero inertia ideal, owner MultivariateResultantsAndDiscriminants §3.7, named here; nothing else shared.

Source independence: 9 passages compared with 6 sources, none shared (longest run, five words, in the acyclicity lemma of §3.4 against [St] 00N0, a statement that can be written one way); largest share [W], 17 of 59 locators; contents not compared with [W], whose text and table of contents could not be read: by the locators alone Layers 2, 3 and 4 use its Chapters 5, 6 and 9, in an order that the needs §2.4 → §3.1 and §3.3 → §4.11 force, and Layers 0, 1 and §§4.1–4.3, 4.10–4.12 have no counterpart chapter.

Research link: The determinant of a Koszul direct image as resultant is the method of Gelfand–Kapranov–Zelevinsky (1994), Weyman (2003), Busé (2004) and Groh–Zach (2026); the divisor of a perfect complex is Knudsen–Mumford (1976). Rests on the README's citations and on [Bu], [GZ] as read.

Scope: mainstream mathematics — Gelfand–Kapranov–Zelevinsky (Birkhäuser 1994), Weyman (Cambridge Tracts 149, CUP 2003), Knudsen–Mumford (Math. Scand. 39, 1976), Jouanolou (Adv. Math. 90, 1991), Busé (J. Pure Appl. Algebra 193, 2004); venues from the DOIs, which resolve to those publishers; no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- [W] (Cambridge University Press): no open copy; (1.2.12), (1.3.4), (5.1.1), (5.1.2), (5.2.5), (5.5.1)–(5.5.2), (6.1.6)–(6.1.9), (9.1.1), (9.1.3) not checked, so the source side of 0.4, 0.5, 1.3, 2.5, 2.6, 3.2, 4.3, 4.4 and 4.5 rests on [Cr], [St], [Bu] and [GZ] alone, and what §4.5 says of the proof of (9.1.1)(b) is unchecked.
- [GKZ] (Birkhäuser): no open copy; Chapter 2, Proposition 1.4, Lemmas 5.6–5.7 and Theorem 5.5, Chapter 3, Proposition 3.1, §3C, Theorems 3.10 and 4.11, Appendix A, Theorem 30 not checked (1.3, 4.5, 4.8). In particular the report in §4.5 of its definition of very ample is unchecked; the computation on the README's side (`∇ = {c = 0}` of degree 1 against `∫ c_1(E) = deg L`) is right.
- [KM]: the journal's page is not classified as open by the sources service; Chapter II (Theorem 3, Proposition 9, Lemma 2) not checked (4.1–4.3).
- [J] (Elsevier), [BV] (Springer), [Del] (AMS), [M] (CUP): paywalled; Propositions 2.3 and 2.7, (3.3.8)–(3.3.9), Lemma 4.8.9, §§5.7 and 5.12 of [J] (4.7, 4.12), the five locators of [BV] (4.9), and (7.1.1), Construction 7.2 of [Del] (4.3) not checked.
- [D]: the publisher's page is not classified as open by the sources service; Définition 3 not checked (4.7).
- The historical sentences of the Summary attributed to Jouanolou's introduction: not checked, same reason.
- What Tau Ceti contains at commit 97a439ed29 (C01): that commit is not in the pinned checkout.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged lines 900 and 1421–1422 of the README, which stand inside fenced code blocks indented under list items, where such syntax is allowed; the scan of backticked names took four Tau Ceti declarations cited on `*Needs:*` lines and in the contracts (the homotopy equivalence with a complex with zero differential and its splitting lemma, the determinant formula for Reidemeister torsion, the Auslander–Buchsbaum formula) for names of this roadmap's own, and all four are in the pinned Tau Ceti.

## Source issues

- **Error** in Bu at Theorem 2.1, proof (arXiv v1, pp. 4–5): the source says the maps of rank at most `r` along a tangent vector are the pairs with value and derivative both of rank at most `r`, of codimension `2(m−r)(n−r)`; it should be that this set contains every jet whose value has rank below `r`, of codimension `(m−r+1)(n−r+1)`, smaller when `m−r = n−r = 3`; affects the proof.
- **Misprint** in GZ at §1.2, before Proposition 1.3 (p. 4): the source says the multiplicity `[K(W) : K(∇)]` is the transcendence degree of the function fields; it should be the degree of the finite extension of function fields; affects nothing.

## For the human reviewers

- Not tested: [W] carries the largest share of the locators (17 of 59) and neither its text nor its table of contents could be read; the wording and arrangement checks were not made against it.
- Not tested: [GKZ], the second source by share (10 of 59), could not be read either; the README's statement in §4.5 that its notion of very ample (Chapter 3, §3C) is too weak for its Theorem 3.10 is unchecked.
