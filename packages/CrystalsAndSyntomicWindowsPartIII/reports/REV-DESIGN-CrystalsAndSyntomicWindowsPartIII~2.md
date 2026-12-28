<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48179#issuecomment-8138222007 -->
Review (claude) of 26a663c

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (the statement of 1.1 and the definitions of test and dagger-finite rings against the docstrings of `WeakUniversality.lean` and `Defs.lean`; 2.2(c), 3.3(b), 4.4(a), 4.4(c) against the docstrings of `TinyExact.lean`, `ModelCoord.lean`, `HasLog.lean`, `Arc.lean`; the manuscript contact against OAI26TCD Definition 13.10; the reference entry against Stacks 01Q3 (5)), none shared beyond a formula and standard names; largest share OAI26lib, 26 of 28 locator groups; contents compared with OAI26lib's folders: independent (one WeakCompletion folder serves Layer 1 and the supplier addition, one CrystallineCohomology folder is split over Layers 2, 3, 4 by what the weak logarithm needs).

**Research link:** The layers feed the crystal of a universal vector extension and the syntomic window comparison of OpenAI's 2026 formal proof of the Birch and Swinnerton-Dyer formula over global function fields; this rests on the README's Summary and on OAI26lib, Assembly/BirchSwinnertonDyer.lean, where weak universality is a closed input.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried” by the OpenAI mathematics collection, covers the unrefereed formal source here. OAI26lib carries weak universality, tiny points, coordinates and weak logarithms; the added statements are deductions using those notions. The field is arithmetic algebraic geometry, the assembly supplies the BSD connection, and the pinned libraries provide scheme, group and cohomology foundations.

**Summary.** The design is accepted: I found no false, vacuous or unsupported statement, and the one finding of the first round is settled as far as a design can settle it, since every family citation now resolves to a clause of the supplier's own design, which I opened. The seven sampled sections agree with the formal library at their locators, and the three sections written here (1.5, 3.6, 4.7) hold on every instance I computed. There are two small corrections and one format note, none blocking.

## C01 — The family's sections are cited without a section sign on every Needs line and in every Dependencies paragraph.

A reader, and the tools that schedule from these lines, meet two ways of writing a supplier's section in one README: `SchemeAndStackFoundations §0.8` beside `AbelianDualityAndLifting 1.1` (the Needs lines of 1.1, 1.5, 2.2, 3.3, 3.6, 4.4 and 4.7, lines 289–291, 344–345, 511–512, 584–587, 608–609, 780–783 and 805, and the four Dependencies paragraphs). The house form is the roadmap's full name with `§` or `§§`, and the accepted design of AbelianDualityAndLiftingPartII (`packages/AbelianDualityAndLiftingPartII/design/README.md`, its Needs lines) writes the same parent that way: `AbelianDualityAndLifting §§1.1 and 1.2`.

No dependency is lost by the present form: I ran the content repository's citation reader over the README with the four family names known, and each unsigned citation is read as a section of the named roadmap (on the Needs line of 1.5, for instance, `AbelianDualityAndLifting 1.1`, `AbelianDualityAndLiftingPartII 1.1` and `CrystalsAndSyntomicWindows 1.2`, none taken for this roadmap's own 1.1 or 1.2; in the Layer 3 Dependencies, six readings of `CrystalsAndSyntomicWindows 2.3` and two of `AbelianDualityAndLiftingPartII 1.2`). What is lost is only that the section check no longer looks these citations up, so its clean result says nothing about them. The correction would be to write each as `AbelianDualityAndLifting §1.1`, `AbelianDualityAndLiftingPartII §§1.1 and 1.2`, `CrystalsAndSyntomicWindows §§1.2 and 2.3`, `CrystalsAndSyntomicWindowsPartII §1.1`, as the Conventions and the supplier contracts of this README already do in prose.

## C02 — The route of 4.4(c) points to CrystalsAndSyntomicWindows §1.6, which no Needs line, Dependencies paragraph or supplier contract lists.

In 4.4(c) (line 664) the extension of a derivation to the dagger ring is argued in full and then attributed, in a parenthesis, to CrystalsAndSyntomicWindows §1.6. That section exists in the supplier's design and covers the use (a derivation `d` of `A` with `d(C) ⊂ C` extends uniquely to the weak completion relative to `C`; here `C` is the image of `ℤ` and `d(n·1) = 0`), but the Needs line of 4.4, the Layer 4 Dependencies, the list in the Conventions bullet on the family's suppliers and the contract under "From TauCetiRoadmap.CrystalsAndSyntomicWindows" all stop at §§1.1, 1.2 and 2.3. An implementer cannot tell whether §1.6 is a prerequisite or a comparison. Either add §1.6 to those four places, or say in the parenthesis that the inline argument is the route and §1.6 is named for comparison only.

## N01 — "The steps, in the library's order" (1.1, line 161) presents the order of (a)–(g) as a source's.

The order is forced by the mathematics: transitions need probes, descent needs the dagger-finite case, splitting needs H¹-surjectivity, uniqueness and rigidity need functions on `E`. The phrase could go, or read "The steps, in the order their dependencies force".

## Verified sound

**The first round's finding, checked.**

- F01 (P1), "essential prerequisites have no available supplier sections": repaired as far as a design can repair it. The repair's answer was that the cited sections are the suppliers' own planned work and that each contract was checked against the supplier's design; I checked that claim rather than rely on it. The repaired passages are the Conventions bullet "Groups given by their points" (lines 67–83: "the good projective commutative groups of AbelianDualityAndLifting, which its §1.1(a) identifies with the projective abelian schemes") and the contract "From TauCetiRoadmap.AbelianDualityAndLifting" (lines 912–918). Resolution of every family citation, against the supplier designs on the board:

  | cited | where read | states what is used? |
  | --- | --- | --- |
  | AbelianDualityAndLifting §1.1(a), (g), Conventions | `packages/AbelianDualityAndLifting/design/README.md` (design submitted, under review) | yes: groups over a base are commutative group objects, separated and of finite type; (a3) good projective groups are the projective abelian schemes; (g) `Tan(G, s)` is the kernel of reduction over `R[ε]`, `a` acting through `ε ↦ aε` |
  | AbelianDualityAndLiftingPartII §1.1(a)–(d), §1.2(b), (c), §3.5(e) | `packages/AbelianDualityAndLiftingPartII/design/README.md` (design accepted) | yes: (a)(i) `1 − pa` a unit, `p = 0` gives a test ring; (a)(ii) extension property and `W/pⁿW = A/pⁿA` for every `p`; (a)(iii) dagger-finite rings Noetherian; (a)(v) flatness for every `p`; (c) normalised cocycles, splittings, universality, with the same three laws as 1.1 here; (e) models with the fields 3.3(c) lists (`k` a domain and a principal ideal ring) |
  | its addition to AdicSpacesPartIV Layer F1, clauses (a)–(c) | same file, under "From TauCetiRoadmap.AdicSpacesPartIV" | yes: (b) for `p` prime; (c) free flat modules over a Noetherian weakly complete ring with `p` regular |
  | CrystalsAndSyntomicWindows §1.1(e), (f)(i); §1.2(a), (d), (h)(i), (ii), (i); §1.6; §2.3(a), (e), (f), (g) | `packages/CrystalsAndSyntomicWindows/design/README.md` (design submitted, under review) | yes: (h)(ii) asks `K` dagger-finite, which 1.1(d) and step (5) of 1.5 supply; (i) lifts along kernels in the radical of `pR`, which covers kernels in `pT` of 4.4(d); (g) extends a finite basis at the identity for `G` smooth |
  | CrystalsAndSyntomicWindowsPartII §1.1(c)–(e) | `packages/CrystalsAndSyntomicWindowsPartII/design/README.md` at the head of its board pull request (under review) | yes, and for every ring, not only in characteristic `p`: `dlog_D(x) = G(edge_D)(x) − G(edge_0)(x)`, additive; this is what 2.2(f) uses over `(R[X])†` |
  | Jouanolou's device, the addition of TransferToTheTorus to SchemeAndStackFoundations Layer 4 | `packages/TransferToTheTorus/target.md`, Addition (4)(ii) | planned there as a whole addition; no design yet (see Not verifiable) |

  The four family roadmaps and TransferToTheTorus are packages on the board, not yet in the merge order; placing them before this roadmap is the intake's step. No statement of theirs is planned again here.
- C01 of the first round (the zero ring in 3.6): repaired. Line 598–600 now reads "the module equals `Kⁿ = 0`, and `b` is taken to be the family of `n` zero vectors indexed by `{1, …, n}`, a basis of it", which is the index set 3.3(a) consumes.

**Sampled targets against the source.** OAI26lib, files under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` at the commit of the manifest; all seven sampled sections, no locator was flagged unverified.

| target | declarations opened | result |
| --- | --- | --- |
| 1.1 | `WeakCompletion/WeakUniversality.lean`: class `WeakUniversality`, field `universal` with `DagFinite p K`, `U : A.UVE`, `WTest p R`, `s` (OAI26lib line 26–30); `WeakUniversalityProof.lean`: `instance weakUniversality`, no class argument (line 44–49); `Assembly/BirchSwinnertonDyer.lean`: `WeakUniversality.functionBSD` (line 369–371); `Defs.lean`: `WC`, `WTest` (`p = 0 ∨ IsRegular p`), `DagFinite`; `Unique.lean`: `universal` | hypotheses and status as stated; `p : ℕ` arbitrary |
| 1.5 | written here; uses `Unique.lean`: `universal` (its hypothesis `H` is H¹-surjectivity at every dagger-finite base), SchemeAndStackFoundations §§0.8, 0.9 | route checked step by step (below) |
| 2.2 | `CrystallineCohomology/TinyExact.lean`: `Faint`, `faint_tiny`, `exists_tiny`, `tiny_eq_iff` (`tiny v = tiny w ↔ a • v = a • w`, line 147–148) | as stated; no regularity of `a` |
| 3.3 | `CoordMake.lean`: `exists_of_aBasis` for a basis indexed by `Fin U.n` (line 109); `ModelCoord.lean`: `Coord.exists_of_ffree` with `[Nontrivial k]`, `ffree`, `exists_coord`, `exists_coordB`; `TanOver.lean`: `tan_p_mapOver`, `tan_mapOver_tanI` | as stated, the nonzero ring included |
| 3.6 | written here; `exists_of_aBasis`, CrystalsAndSyntomicWindows §2.3(f), (g) | both directions checked |
| 4.4 | `HasLog.lean`: `HasLog` (fields `dvd`, `first` at `p^(n+1)`, line 42–44), `exists_log` (`p.Prime`, `ArcLiftable`, `WTest`, `Faint p x`, line 97), `unique` (needs `WTest`), `add`, `map`; `Moment.lean`: `weight_dvd`, `primitive_moment` (`p·L(z′) = z(p) − z(0)`); `Arc.lean`: `Arc`, `exists_arc`; `Interpolate.lean`: `ArcLiftable`, `interpolate` | as stated; existence has no oddness hypothesis |
| 4.7 | written here; `weight_dvd`, `HasLog.unique` | both clauses checked |

Also read: Stacks, Proposition 27.13 (Tag 01Q3), condition (5), stated for a quasi-compact scheme (Stacks line 1942–1954), which is what the route of the planned addition uses on `ℙ^ι` over `R`; OAI26TCD, §13.3.1 and Definition 13.10 on the page whose running head prints 68 (OAI26TCD line 3399–3407): curves in a smooth commutative formal group over a finite field, another object, as the README says.

**Adversarial table** (the sampled targets, the headlines, and every passage the repair changed).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, normalisation Check | `𝔾_m` over `ℤ_3`, `x = 4`, `m = 0, 1` | `4³ = 64 ≡ 1 (mod 9)`, so `3v ≡ 0 (mod 9)`; `4⁹ = 262144 = 3236·81 + 28`, `28 = 1 + 9·3`, so `v ≡ 3 (mod 9)`; candidate `3v`: `1 + 9·9 = 82 ≡ 1 ≠ 28` | Check true; it excludes the rescaling | none |
| Conventions, abelian scheme (repaired) | `A = Spec K`; an elliptic curve over a field | both smooth, closed in `Spec K × ℙ^N` (`N = 0`, `2`), fibres geometrically connected; the route of 1.1(a) (ample bundle) and of 1.1(c) (`X` closed in `Spec R × ℙ^ι`) needs exactly this | agrees with AbelianDualityAndLifting §1.1(a3) | none |
| 1.1, clauses (1)–(3) | `A = E = Spec K`, `n = 0`; `p = 0`; `p = 1` | one point, so `c = 0`, `f = 0`, `g = g(0, 0)`; at `p = 0`, `0ⁿA = 0` for `n ≥ 1`, `A† = A`, every ring a test ring; at `p = 1`, `⋂ A = A` forces `R = 0` | consistent; the Checks are true | none |
| 1.5, steps (2)–(5) | `K = ℚ`, `K_λ = ℤ`, bad locus `V(N)`; `K = 𝔽_p(t)` | `J = (N)`, `1 = (1/N)·N`, `K₀ = ℤ[1/N]`, `J·K₀ = K₀`; maps `B₀ ⊗_(K₀) K → T` over `i∘s`, `B₀ → T` over `i∘s₀` and `B₀ ⊗_(K₀) K₀† → T` over `i∘s₁` correspond one to one, so matched pairs agree; `𝔽_p(t)` is not finitely generated as a ring, hence not dagger-finite | the general statement holds and 1.1 is its dagger-finite case | none |
| 2.2(a) | `ℤ/6 → ℤ/2, ℤ/3`; `k[ε] → k` twice | kernels `(2) ∩ (3) = 0`, `C₀ = 0`, `2·3 = 6` pairs for `6` elements; in the control `0` and `ε` have the same two images and the kernels meet in `(ε)` | hypothesis needed and sufficient here | none |
| 2.2(c) | `𝔾_m` over `ℤ/4`, `a = 2`; `ℤ/8`, `a = 2`; `a = 0` | `Ann(2) = {0, 2}`, `P` has `16/2 = 8` elements, `S = ℤ/2`; `tiny_2(v) = 1 + 2v` has fibres `{0, 2}`, `{1, 3}`, the fibres of `2v`; over `ℤ/8` the kernel `{1, 3, 5, 7}` is `ℤ/2 × ℤ/2` and `2R` is cyclic of order `4` | theorem in both directions; `a² = 0` needed | none |
| 2.2(d), (e), (f) | `𝔾_m` over `ℤ/16`: `x = 5`, `a = 4`, `p = 2`; `x = 3`; `ℤ[y]/(2y)`, `d = 2`; `ℤ[[t]]`, `x = 1 + dt` | `5² = 25 ≡ 1 (mod 8)`; `3² = 9 ≡ 1 (mod 4)`, `3⁴ = 81 ≡ 1 (mod 8)`; `2y = 0` but `y ∉ 2R` (`R/2R = 𝔽₂[y]`); `d/(1 + dt) − d = −d²t/(1 + dt)` | each clause holds; regularity is needed in (e)(iv) | none |
| 3.6 (repaired) | `K = 0`, `n = 1`; `K` a field, `n = 1` | `K¹ = 0`: one zero vector is a basis indexed by `{1}`, the empty family is a basis indexed by `∅`, and only the first has the `n` elements 3.3(a) takes; over a field `Tan ≅ K` | iff holds; the route now supplies the right index set | none |
| 4.4(b) | `p = 2`, `m = 1, 2, 3`; `p = 3`, `m = 2`; `z = X²` over `ℤ_p` | `2 ∣ 2`; `3 ∣ 4` as `3 = 1 − 2·(−1)` is a unit; `4 ∣ 8`; `3 ∣ 9`; `L(2X) = 2·p/2 = p`, `p·L = p² = z(p) − z(0)` | true, `p = 2` included | none |
| 4.4(c), pointer to §1.6 (repaired) | `A = R[X]`, `D = d/dX`, `C` the image of `ℤ` | `D(n·1) = 0 ∈ C`; `D(X²) = 2X` by either route; the composite with `ε ↦ 0` is the identity on `R[X]`, hence on `(R[X])†` by uniqueness | the cited statement covers the use | C02 |
| 4.4(e), (f) | `𝔾_a` over `ℤ_p`, `x = pu`; `𝔾_m`, `x = −1` over `ℤ₂`; `p = 0` in `R` | `y = p·t·u`: `λ(y) = 0`, `ρ(y) = p²u = p·x`, `y ∈ pS`; `v = pu`: `p^(m+1)·x = p^(m+2)u = p^(m+1)·v`; `(−1)^(2^(m+1)) = 1 = tiny(0)`; trivial modulo `0` gives `x = 0` | existence, uniqueness and the endpoint convention agree | none |
| 4.4, Comparison | `n = 2`, `m = 0`; `n = p = 3`, `m = 0`; `p = 2` | `n(m + 2) − ord_p(n) − (2m + 2) = (n − 2)(m + 2) + 2 − ord_p(n)`: `2` and `4`; at `p = 2`, `e > e/(p − 1)` reads `e > e`, false | inequality true for odd `p`; oddness is used | none |
| 4.7 | `ℤ`, `p = 3`, `m = 1`, `l = 2`; `ℤ_(3)`; `ℚ` | `2 ∤ 3` in `ℤ`, `3 = 2·(3/2)` in `ℤ_(3)`; in `ℚ` the only target with `p^(2m+2) = 0` is `0`, so `v = 0` and `v = 1` are both weak logarithms of `0` | both hypotheses needed | none |
| planned addition, clauses (i), (iii) | one chart; `ℙ¹_R`, `F = O`; `p = 0` | `R′† = R′`; kernel of `R[t]† × R[t⁻¹]† → R[t, t⁻¹]†` is `R`, cokernel `0`; at `p = 0` the two complexes are equal | Checks true | none |
| family citations (repaired form) | the README read with the four family names known | every unsigned id read as a section of the named roadmap; none read as this roadmap's 1.1 or 2.2 | no dependency lost; form only | C01 |

**Library declarations opened at the pins** (file under the pinned package root). Mathlib: `DualNumber.lift` (`Mathlib/Algebra/DualNumber.lean`), `Ring.jacobson` (`Mathlib/RingTheory/Jacobson/Radical.lean`), `AdicCompletion.flat_of_isNoetherian` (`Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean`). Tau Ceti: `TauCeti.HopfAlgebra.congruenceSubgroup` (`TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/Basic.lean`), `congruenceCotangentHom` and `congruenceQuotientEquiv` (`…/CongruenceSubgroup/Quotient.lean`), `pow_pow_mem_congruenceSubgroup_pow_succ` (`…/CongruenceSubgroup/ProP.lean`: `(p : R) ∈ I` and `x` in the subgroup at `I` give `x ^ p ^ n` in the subgroup at `I ^ (n + 1)`, which at `I = pR` is 2.2(d)(ii)); `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` (`TauCeti/AlgebraicGeometry/Cohomology/Cech/Basic.lean`), `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen` (`TauCeti/AlgebraicGeometry/Cohomology/Affine.lean`); `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf` (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/TwistingSheaf/GlobalGeneration.lean`); `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology`, `topHomologyIso` (`TauCeti/AlgebraicGeometry/Cohomology/ProjectiveSpace/LaurentCech.lean`); `TauCeti.Dagger.weakCompletion.quotientAlgEquiv` (`TauCeti/RingTheory/Dagger/WeakCompletion/Presentation.lean`, under `IsNoetherianRing` of the weak completion); `AdicCompletion.faithfullyFlat_of_le_jacobson` (`TauCeti/RingTheory/AdicCompletion/Flat/Basic.lean`). Every name the README cites exists with the namespace it writes.

**Citations of roadmaps on main, resolved.** SchemeAndStackFoundations §0.8 (`flat_proper_fibre_loci`, `rational_point_component`) and §0.9 (`finite_presentation_limits`); NeronModelsAndSemistableAbelianVarietiesPartII §1.1 (finite pinching for a surjection and a finite map; compatible maps to a target induce a unique map from the pushout); HeightsRationalPointsAndObstructions §1.15b (formal identity charts for smooth separated finite-type commutative `G` over `O`) and §1.16 (unique logarithm, denominators dividing `n`, `r > e/(p − 1)`); ReductiveGroupsPartII §RG2.0.3 (congruence subgroups); AdicSpacesPartIV Layer F1 with §§F1.5, F1.8, F1.17. All exist and state what is used.

**The planned addition.** One entry, the comparison of algebraic and weakly complete Čech cochains, for AdicSpacesPartIV "Layer F1: dagger geometry and overconvergent de Rham complexes", a layer that roadmap has on main. It is general (every natural number `p`, every quasi-coherent module, every closed subscheme of `Spec R × ℙ^ι` over a dagger-finite `R`), belongs with §F1.8 and §F1.17(a), is stated by no roadmap, Mathlib or Tau Ceti (a search of the open roadmaps and of main for the comparison found only §F1.8, over a complete field, and the affine exactness of §F1.17(a)), and the README lists it under that supplier as a section the package adds. Its clause (ii) is cited from Tau Ceti and not added. AbelianDualityAndLiftingPartII plans its own section for the same layer; the second to merge renumbers its addition and its citations.

**Duplication.** No roadmap on main or open states the weak logarithm, tiny points, or the kernel of reduction modulo a square-zero element for groups given by their points (searched by object); the affine case is Tau Ceti's and is cited, not restated; 2.2(a) is cited to its owner.

Overlap check: read TwistedBundlesAndHermitianPencilsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartIII, TwistedBundlesAndHermitianPencilsPartV (the open list; the two other lists are empty); nothing shared. Their jets are of panels and curves, and the tangent space of DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.4 is that of a Picard representing group.

**Supplier order.** The dependency check:

```text
candidate: CrystalsAndSyntomicWindowsPartIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1068 edges, 0 problem(s)
```

The section check:

```text
sections: 0 finding(s) against 2696e5821096 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The section check's count does not cover the family citations (C01); those I resolved by hand, above. Inside the roadmap the needs are 1.5 → 1.1, 3.6 → 3.3, 4.4 → 2.2 and 3.3, 4.7 → 2.2 and 4.4: no cycle, and Layers 1, 2, 3 are independent, so the layer order is the roadmap's own.

**Completeness and form.** Every theorem has its hypotheses and a locator or says it is written here; every section has a Needs line; every Check I evaluated is true and separates a wrong variant (the rescaled logarithm, `ℤ/8`, `ℤ[y]/(2y)`, `ℚ`). No machine path, pull-request number, `set_option`, algorithm or sorry'd data. This lane does not elaborate, and a design has no Lean file: the acceptance-test bullet of the Conventions plans the tiny-point theorem and the weak logarithm as the statable headlines and names weak universality as not statable for want of the cocycle-form universal vector extension, which neither pinned library has.

Downstream use: weak universality (Summary; consumers CrystalsAndSyntomicWindowsPartIV and FunctionFieldLeadingTermsPartIV), 6 clauses: `p ∈ ℕ`, test rings, dagger-finite → AbelianDualityAndLiftingPartII §1.1(a); abelian scheme → AbelianDualityAndLifting §1.1(a); universal vector extension, cocycles, splittings → AbelianDualityAndLiftingPartII §1.2(b), (c); splitting exists → 1.1(a)–(e) with the planned addition; uniqueness and rigidity → 1.1(f); every base ring → 1.5.

Downstream use: tiny points (Summary; consumer CrystalsAndSyntomicWindowsPartIV), 5 clauses: group over `Spec K` and its points → AbelianDualityAndLifting §1.1(a); tangent basis → CrystalsAndSyntomicWindows §2.3(g); `a² = 0` and `ev_a` → Mathlib `DualNumber.lift`, 2.2(b); every point trivial modulo `a` is tiny → 2.2(a), (c); `tiny_a(v) = tiny_a(w) ⇔ a·v = a·w` → 2.2(c).

Downstream use: the weak logarithm (Summary; consumer CrystalsAndSyntomicWindowsPartIV), 6 clauses: `p` prime, test ring → AbelianDualityAndLiftingPartII §1.1(a); arc-liftable → 4.4(d), CrystalsAndSyntomicWindows §1.2(i); trivial modulo `p` → 2.2(c); the congruences for all `m` → 4.4(a); existence → 4.4(b), (c), (e), (f), 2.2(f) with CrystalsAndSyntomicWindowsPartII §1.1(e); uniqueness, additivity, naturality → 4.4(f), 2.2(e).

Filed text: 4 sections compared; departures: none

Compared with the filed text of board issue 45403: §1 with its steps (a)–(g), its status (proved in the named development, closed term at the assembly) and its addition is 1.1 and the planned section; §2(a)–(f) is 2.2; §3(a)–(d) is 3.3; §4(a)–(g), the Comparison and the manuscript contact are 4.4. Hypotheses, quantifiers and statuses are as filed; the family citations follow the filed owners under the numbering their designs took; the addition is placed at the end of Layer F1 and says it belongs with §F1.8. Beyond the filed text: 1.5, 3.6 and 4.7 (the filed statements stay targets beside them), the spreading-out inputs, the Stacks locator, and Checks.

Source independence: 9 passages compared with 3 sources (the statement of 1.1 and the definitions of test and dagger-finite rings against the docstrings of `WeakUniversality.lean` and `Defs.lean`; 2.2(c), 3.3(b), 4.4(a), 4.4(c) against the docstrings of `TinyExact.lean`, `ModelCoord.lean`, `HasLog.lean`, `Arc.lean`; the manuscript contact against OAI26TCD Definition 13.10; the reference entry against Stacks 01Q3 (5)), none shared beyond a formula and standard names; largest share OAI26lib, 26 of 28 locator groups; contents compared with OAI26lib's folders: independent (one WeakCompletion folder serves Layer 1 and the supplier addition, one CrystallineCohomology folder is split over Layers 2, 3, 4 by what the weak logarithm needs).

Research link: The layers feed the crystal of a universal vector extension and the syntomic window comparison of OpenAI's 2026 formal proof of the Birch and Swinnerton-Dyer formula over global function fields; this rests on the README's Summary and on OAI26lib, Assembly/BirchSwinnertonDyer.lean, where weak universality is a closed input.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried” by the OpenAI mathematics collection, covers the unrefereed formal source here. OAI26lib carries weak universality, tiny points, coordinates and weak logarithms; the added statements are deductions using those notions. The field is arithmetic algebraic geometry, the assembly supplies the BSD connection, and the pinned libraries provide scheme, group and cohomology foundations.

## Not verifiable

- Jouanolou's device as a supplier section: TransferToTheTorus has a triaged target and no design, so the statement 1.1(a) uses could be compared only with the target's record of its Addition (4)(ii) and with the wording of the contract here and in CrystalsAndSyntomicWindows §1.2(i), which agree.
- The designs of AbelianDualityAndLifting, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII are under review; a later round of theirs may move an id cited here.
- The routes marked T2 were checked against the signatures of the library's declarations, read as text; nothing was built, and this lane does not elaborate.
- The identity of the pull request's author was not given, so no comparison with the sources' authors was made; the scope decision covers the source.

Automatic checks set aside as false positives: the four family names reported as found on no main and in no open roadmap pull request are packages on the board, whose designs I read.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "26a663cf72f9f73845122a377b486a9b3901e3b3", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
