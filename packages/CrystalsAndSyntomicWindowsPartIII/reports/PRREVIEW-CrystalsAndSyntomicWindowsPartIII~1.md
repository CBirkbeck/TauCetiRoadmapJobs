# Review of CrystalsAndSyntomicWindowsPartIII (pull request #9802 at bf267df)
**Verdict:** accepted

**Summary.** Accepted with no findings. The tiny-point theorem (2.2(c)) and the four clauses of the weak logarithm (4.4(f)) are stated correctly in `Suggested.lean` at the generality the README claims, the sampled locators match the formal library (including the claim of 1.5 that dagger-finiteness of the base enters 1.1 only at the descent step), and the supplier section AdicSpacesPartIV §F1.19 is placed, numbered and sourced correctly. There are two small corrections, none blocking: the id F1.19 is also taken by the AbelianDualityAndLiftingPartII package, and one sentence of the description leaves out four supplier roadmaps that are not yet on main. There are also two format notes, and nothing is left for the human reviewers to decide.

## C01 — The id F1.19 is given to two different new sections of AdicSpacesPartIV Layer F1

On main, Layer F1 ends at F1.18. This pull request adds the Čech comparison there as F1.19. The AbelianDualityAndLiftingPartII package on the board adds its own unit, *weak completeness relative to a subring*, to the same layer, also as F1.19 (its additions record at its board head says so). That package comes earlier in the merge order. Whichever of the two merges second renumbers its unit and every citation of it. If this pull request is second, those are its F1.19 heading in AdicSpacesPartIV and the twelve mentions of F1.19 in this README: 1.1(c), the *Needs:* of 1.1, the Layer 1 Dependencies, the Scope and ownership, the contracts and the References. This README cites the other unit by its title only, so nothing else here changes.

## C02 — The description says that every roadmap it names other than those on main is a consumer; four of them are suppliers that are not yet on main

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." But the *Needs:* lines of every section cite AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII (for example 1.1, lines 312–319; 2.2, lines 560–564; 4.4, lines 836–843). None of the four is on main or in an open pull request: all four are packages on the board, earlier in the merge order. The Conventions (lines 65–71) and the *Needs:* of 1.1, 1.5, 3.3, 4.4 and 4.7 also rest on the section AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1, which is not on main either.

A reader of the description would therefore think the pull request can merge on its own. Here is wording that would be right: "Roadmaps on main are cited by name. The README also rests on four roadmaps earlier in the merge order that are not yet on main (AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII), and on the section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1. This pull request merges after them. The other roadmaps it names are consumers."

## N01 — Supplier sections on the *Needs:* lines carry no section sign

The *Needs:* lines and Dependencies paragraphs write other roadmaps' sections without a sign, for example `AbelianDualityAndLifting 1.1` and `CrystalsAndSyntomicWindows 2.3`; the house style is `AbelianDualityAndLifting §1.1`. The repository's citation reader takes each of them correctly today, because the roadmap's name stands before every id.

## N02 — AdicSpacesPartIV's Downstream consumers does not name the user of F1.19

The addition adds no sentence to AdicSpacesPartIV's `## Downstream consumers` saying that CrystalsAndSyntomicWindowsPartIII uses F1.19 (in 1.1(c)). Would add one line there.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 weak universality | library class at the pin; p = 0; A = Spec K | `WeakUniversality.universal`: DagFinite p K, WTest p R, s, IsUniversal (WTest p) s = README hypotheses; p = 0: A† = A, every ring a test ring | holds; matches the source | none |
| 1.1 rank 0 | A = Spec K, n = 0, E = A, P = Spec K | only point 0; every normalised cocycle 0; unique splitting 0; g constant | Check true | none |
| 1.5 every base | dagger-finiteness in the library proof | `universal` takes hK only to pass it to `h1_descend` (Unique.lean); `split`, `split_unique`, `eq_zero`, `constant` take none | route claim supported | none |
| 1.5 Checks | K = 𝔽_p(t); K = ℤ_p[[t]]; K = ℚ | 𝔽_p(t) not finite, so not dagger-finite; 𝔽_p[[t]] uncountable vs countable; ⋂ pⁿ(ℤ_p[[t]][1/p]) ≠ 0; ℚ-test ring forces R = 0 | all true | none |
| 2.2(c) tiny points, both directions | 𝔾_m over ℤ/4, a = 2; 𝔾_a; a = 0 | tiny₂(v) = 1+2v: tiny₂(0)=1, tiny₂(1)=3; equal ⇔ 2v=2w; 𝔾_a: tiny_a(v)=av; a=0: only 1 | iff holds both ways | none |
| 2.2(c) needs a² = 0 | ℤ/8, a = 2 | units ≡ 1 mod 2 = {1,3,5,7} ≅ (ℤ/2)²; aR = {0,2,4,6} cyclic of order 4 | no isomorphism; hypothesis needed | none |
| 2.2(c) Lean | TangentBasis fields on 𝔾_m; route via joint quotient | jet v = 1+vε; scaleEps r gives 1+rvε = jet(rv); ker q = Ann(a)ε; ker f ∩ ker j = 0 | statement and route consistent | none |
| 2.2(e)(iv) regularity | R = ℤ[y]/(2y), 𝔾_a, d = 2 | 2φ(y) = φ(2y) = 0, so y and 0 are both first-order parts of 0; 2 ∤ y | regularity needed | none |
| 2.2(f) | 𝔾_m over ℤ[[t]], δ = d/dt, x = 1+dt, v = t | cLog x − dδv = d/(1+dt) − d = −d²t/(1+dt) | divisible by d² | none |
| 3.3 coordinates | n = 0; library `Coord.exists_of_ffree` | empty families are coordinates; source needs [Nontrivial k] and FFree = README "nonzero, finite flat free" | true | none |
| 3.6 coordinates ⇔ free | K = 0; K a field | K = 0: tangent module 0 = Kⁿ, any n-family a basis, both sides hold; field: module free, coordinates exist | true | none |
| 4.4(a)/(f) normalisation | 𝔾_m over ℤ₃, x = 4, m = 1, 2 | 4⁹ ≡ 28 = 1+9·3 (mod 81) ⇒ v ≡ 3 (9); 4²⁷ ≡ 568 = 1+27·21 (mod 729) ⇒ v ≡ 21 (27); 3-adic log 4 ≡ 3, 21 | agree | none |
| 4.4(a) wrong model 3v | same | 1+9·(3·3) = 82 ≡ 1 ≢ 28 (mod 81) | rescaling excluded | none |
| 4.4(f) at p = 2 | 𝔾_m over ℤ₂, x = −1 and x = 3 | −1: v = 0; 3^{2,4,8,16} mod 4,16,64,256 = 1,1,33,65 ⇒ v ≡ 4 (16); log(−3) ≡ −12 ≡ 4 | agree, p = 2 included | none |
| 4.4(f) uniqueness, degenerate p | p = 0; p = 1 | p = 0: (0:R) ∣ vᵢ forces v = 0; p = 1: test ring ⇒ ⋂1ⁿR = R = 0 | unique | none |
| 4.4(f) Lean vs library | `exists_log`, `unique`, `add`, `map` (HasLog.lean) | hypotheses p.Prime, ArcLiftable, WTest, Faint p x = Lean's; unique needs WTest; add, map need none | same generality | none |
| 4.4(f) additivity, downstream | Lean probe against the file's declarations | additivity of the chosen weak logarithm follows from `exists_isWeakLog`, `IsWeakLog.mul`, `IsWeakLog.unique`; no extra hypothesis | composes | none |
| 4.4(b)(i) | p=2,m=1,2,3; p=3,m=2 | 2∣2; 3 unit (3 = 1−2·(−1)); 4∣8; 3∣9 | true | none |
| 4.4 Comparison (odd p) | n(m+2) − ord_p n − (2m+2) | = (n−2)(m+2)+2−ord_p n: n=2 → 2; n=3,p=3,m=0 → 2; p = 2 fails e > e/(p−1) | estimate holds for odd p | none |
| 4.7(i) composite p | p = 6, R = ℤ localised away from 2, 3, m = 4 | 1296 divisible by 2,3,4; 1296 ≡ 1 mod 5, 5 unit in R, not in ℤ | true | none |
| 4.7(ii) controls | ℤ/4 at 2; ℚ | v = 0, 2 both weak logs of 1 (2^{m+1}·2 = 0); in ℚ every v is one | both hypotheses needed | none |
| `IsWeaklyComplete`, `IsTestRing` | p = 0, p = 1; ADLII §1.1(a) | p=0: span{0⁰}=A, sum x₀, all rings; p=1: only 0; ℤ-combinations of ≤ n+1 factors = design | match | none |
| `IsArcLiftable` not vacuous | 𝔾_m | ker q ⊆ pT ⊆ J(T) (1−pa units), so units lift | satisfiable | none |
| F1.19 (supplier addition) | ι a point; ℙ¹_R, F = O; p = 0; p = 1 | R′ → R′† bijective; H⁰ = R, H¹ = 0 both sides; A† = A; all rings 0 | Checks true | id shared (C01) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbelianDualityAndLifting 1.1 | design §1.1 (board) | yes: (a) groups over a base, (g) tangent modules | package text at its head not read |
| 1.1 | AbelianDualityAndLiftingPartII 1.1 | design §1.1(a)–(d) | yes: weak completeness, test, dagger-finite; (iii) C† dagger-finite | |
| 1.1 | AbelianDualityAndLiftingPartII 1.2 | design §1.2(b), (c) | yes: cocycles, splittings, universality | |
| 1.1 | CrystalsAndSyntomicWindows 1.2 | design §1.2(d), (h), (i) | yes: testers, Taylor-good descent, lifting | |
| 1.1 | SchemeAndStackFoundations §0.8 | main | yes: *rational_point_component* | |
| 1.1 | SchemeAndStackFoundations Layer 4 (Jouanolou, added by CrystalsAndSyntomicWindows) | package unit, id 4.27 at its board head | yes: affine torsor, lifts of maps from affine schemes | cited by title |
| 1.1 | AdicSpacesPartIV §F1.19 | added here | yes: (i), (ii), (iii) | C01 |
| 1.1 | AdicSpacesPartIV Layer F1 (ADLII section) | ADLII plan, addition 5(a) | yes: A†/pⁿA†, extension, regular p | not on main (C02) |
| 1.5 | AbelianDualityAndLifting 1.1 | design | yes: abelian schemes | |
| 1.5 | AbelianDualityAndLiftingPartII 1.1 | design | yes: K₀† dagger-finite | |
| 1.5 | AdicSpacesPartIV Layer F1 (ADLII section) | plan | yes: unique extension s₁ | |
| 1.5 | CrystalsAndSyntomicWindows 1.2 | design | yes: testers | |
| 1.5 | SchemeAndStackFoundations §0.8 | main | yes: *flat_proper_fibre_loci*, *rational_point_component* | |
| 1.5 | SchemeAndStackFoundations §0.9 | main | yes: *finite_presentation_limits* with smooth, proper, closed immersion | |
| 2.2 | AbelianDualityAndLifting 1.1 | design | yes: (g) tangent modules | |
| 2.2 | CrystalsAndSyntomicWindows 2.3 | design | yes: (a) tangent maps, (g) tangent bases | |
| 2.2 | CrystalsAndSyntomicWindowsPartII 1.1 | design | yes: (c) edges, (d) fixing, (e) log derivative | |
| 2.2 | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | main | yes: Spec(B ×_C A′) square, unique map from pushout | |
| 2.2 | ReductiveGroupsPartII §RG2.0.3 | main | yes: the name *congruence subgroup* | name only |
| 3.3 | AbelianDualityAndLiftingPartII 1.1 | design | yes: (b) reductions, (d) free flat modules | |
| 3.3 | AbelianDualityAndLiftingPartII 1.2 | design | yes: (c) UVE | |
| 3.3 | AbelianDualityAndLiftingPartII 3.5 | design §3.5(e) | yes: models | |
| 3.3 | AdicSpacesPartIV Layer F1 (ADLII section) | plan, (b), (c) | yes: Noetherian, free flat modules | |
| 3.3 | CrystalsAndSyntomicWindows 2.3 | design | yes: (a), (e), (f), (g) | |
| 3.6 | CrystalsAndSyntomicWindows 2.3 | design | yes: (f) dimensions; (g) extension of a finite basis | |
| 3.6 | AbelianDualityAndLiftingPartII 1.2 | design | yes: UVE of rank n | |
| 4.4 | AbelianDualityAndLifting 1.1 | design | yes | |
| 4.4 | AbelianDualityAndLiftingPartII 1.1 | design | yes: (i) complete ⇒ weakly complete | |
| 4.4 | AdicSpacesPartIV Layer F1 (ADLII section) | plan | yes: 1 − pr unit, p regular on A† | |
| 4.4 | CrystalsAndSyntomicWindows 1.2 | design §1.2(i) | yes: E(s) → E(φ∘s) onto | |
| 4.4 | CrystalsAndSyntomicWindows 1.6 | design | yes: unique extension of derivations | |
| 4.4 | CrystalsAndSyntomicWindows 2.3 | design | yes: (g) i(εv) has coordinates (0, v) | |
| 4.4 | CrystalsAndSyntomicWindows 1.1 | design §1.1(e), (f)(i) | yes: W(R) weakly complete, p regular | Check only |
| 4.4 | CrystalsAndSyntomicWindowsPartII 1.1 | design | yes: (e) | through 2.2(f) |
| 4.4 | HeightsRationalPointsAndObstructions §1.15b | main | yes: formal identity charts | Comparison |
| 4.4 | HeightsRationalPointsAndObstructions §1.16 | main | yes: unique log, radius; n⁻¹ denominators in its route | Comparison |
| 4.7 | AbelianDualityAndLiftingPartII 1.1 | design | yes: separation in the definition | |
| 4.7 | AdicSpacesPartIV Layer F1 (ADLII section) | plan | yes: p in the Jacobson radical | |

Downstream use: 4.4(f) existence (used by CrystalsAndSyntomicWindowsPartIV 2.2(b)), 7 clauses: p prime → Mathlib `Nat.Prime`; commutative group over Spec K → Mathlib `GrpObj`, `IsCommMonObj` on `Over (Spec K)`, AbelianDualityAndLifting §1.1(a); tangent basis → CrystalsAndSyntomicWindows §2.3(g), `TangentBasis`; arc-liftable → 4.4(d), `IsArcLiftable`; test ring → AbelianDualityAndLiftingPartII §1.1(a), `IsTestRing`; trivial mod p → 2.2(c), `IsTrivialMod`; weak logarithm → 4.4(a), `TangentBasis.IsWeakLog` with 2.2(b) `TangentBasis.tiny`.
Downstream use: 1.1 weak universality (used by CrystalsAndSyntomicWindowsPartIV 2.3(a) and FunctionFieldLeadingTermsPartIV), 6 clauses: K dagger-finite → AbelianDualityAndLiftingPartII §1.1(a); A abelian scheme → AbelianDualityAndLifting §1.1(a); U of rank n → AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c); R test ring → AbelianDualityAndLiftingPartII §1.1(a); universal for test rings → AbelianDualityAndLiftingPartII §1.2(c); route → 1.1(a)–(g), AdicSpacesPartIV §F1.19, CrystalsAndSyntomicWindows §1.2, SchemeAndStackFoundations §0.8 and its Layer 4 Jouanolou unit.
Downstream use: 2.2(c) (used by CrystalsAndSyntomicWindowsPartIV 2.2(b)), 5 clauses: G with tangent basis → `TangentBasis`; a² = 0 → `ha`; trivial mod a → `IsTrivialMod`; tiny point → 2.2(b), `TangentBasis.tiny`; gluing → 2.2(a), NeronModelsAndSemistableAbelianVarietiesPartII §1.1.

- Source locators checked: 1.1 (WeakUniversality, WeakUniversalityProof `weakUniversality`, `gaga`, Defs `WC`/`WTest`/`DagFinite`, Probe `Probe`), 1.1(d)–(f) (H1Descend `h1_descend`, Split `split`, Unique `split_unique`, `eq_zero`, `universal`), 2.2(c) (TinyExact six declarations; First `First`, `exists_first`, `unique_mod`; Faint), 3.3 (CoordMake `exists_of_aBasis`, ModelCoord `Coord.exists_of_ffree`, `ffree`, `exists_coord`, `exists_coordB`), 4.4 (HasLog five declarations, Interpolate `ArcLiftable`, `interpolate`), OAI26TCD Definition 13.10 (printed p. 68), Stacks 01Q3 (5); 1.5, 3.6, 4.7 are written here and their cited supplier labels were opened. No README locator is flagged unverified.
- Library declarations opened at the pins: Tau Ceti `TauCeti.HopfAlgebra.congruenceSubgroup`, `congruenceQuotientEquiv`, `congruenceCotangentHom`, `pow_pow_mem_congruenceSubgroup_pow_succ`, `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`, `subsingleton_cohomologyOn_succ_of_isAffineOpen`, `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf`, `AdicCompletion.faithfullyFlat_of_le_jacobson`, `TauCeti.Dagger.weakCompletion` with `quotientPowEquiv`, `algHom_ext`, `quotientAlgEquiv`, `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology`, `topHomologyIso`, `TauCeti.AlgebraicGeometry.AbelianScheme`, `TauCeti.IsTestRing`; Mathlib `AdicCompletion.flat_of_isNoetherian`, `CategoryTheory.Hom.commGroup`. No universal vector extension at the pins; no Tau Ceti predicate of weak completeness for arbitrary rings (only `TauCeti.Dagger.IsWeaklyCompleteFG`, another notion).
- Cross-roadmap citations resolved: 38 rows above; main at the content checkout; the four family suppliers against their accepted designs on the board; the AbelianDualityAndLiftingPartII and CrystalsAndSyntomicWindows additions records read at their board heads; the repository's citation reader drops none of the README's ids.
- Automatic checks: every automatic check passes at this head; the dependency check prints `depcheck: 156 roadmaps, 1024 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s) against 83e3e2c0d9d9`. Elaboration of `Suggested.lean`: six `sorry` warnings, nothing else; `#check @name` of all 18 declarations elaborated, binders as in the README; one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `simp_all`, `aesop`) closes none of the six theorems.
- Filed text: 4 sections compared (§§1–4 of board issue 45403 with its Notation, Owned elsewhere and Why it matters); departures: none. The addition filed "at AdicSpacesPartIV §F1.8" is the unit F1.19 at the end of Layer F1, as the rule on additions places it. The Jouanolou citation filed through TransferToTheTorus follows the statement to the unit CrystalsAndSyntomicWindows adds at the end of SchemeAndStackFoundations Layer 4; TransferToTheTorus is not in the merge order. The family's §N(x) ids follow the board's numbering of the parts. Beyond the filed text: 1.5, 3.6 and 4.7 (general forms, with 1.1, 3.3(b), (c) and 4.4 kept as targets), the Lean acceptance test, and the Checks and Examples; all checked above.
- Overlap check: read CrystalsAndSyntomicWindowsPartIV, AbelianDualityOnToriPartII and NeronModelsAndHeights (scope and ownership), and searched DivisorClassesOnSurfacesOverFiniteFieldsPartIII and TwistedBundlesAndHermitianPencilsPartII for the objects; the two lists of roadmaps on main are empty; nothing shared (CrystalsAndSyntomicWindowsPartIV cites §§1.1, 2.2(b), 2.2(c), 2.2(f), 3.3(c), 4.4 of this roadmap and owns shells and the crystal). No other open pull request changes this roadmap; ownership against the open pull requests was checked through the repository search.

Source independence: 14 passages compared with 3 sources (OAI26lib: docstrings and statements of WeakUniversality, Defs, Probe, TinyExact, Faint, First, HasLog, Interpolate, CoordMake, ModelCoord, Unique against the Summary, 1.1, the Conventions, 2.2(c), 2.2(e), 4.4(a), 4.4(d), 3.3; Stacks 01Q3 (5) against the References entry and the route of F1.19; OAI26TCD Definition 13.10 against the manuscript contact), longest shared run six words in the paraphrase of 01Q3 (5), which the statement forces; largest share OAI26lib, 26 of 28 locator groups; contents compared with OAI26lib's folder layout (WeakCompletion serves Layer 1 and F1.19, CrystallineCohomology is divided over Layers 2, 3 and 4, and the order 2, 3 before 4 is forced by the *Needs:* of 4.4): independent.

Research link: The layers are steps of the formal proof, in the OpenAI mathematics collection (2026), that the leading-coefficient formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; the weak logarithm is compared with the formal-group logarithm of HeightsRationalPointsAndObstructions §1.16 (Katz; Mattuck). Rests on the README's Summary and on OAI26lib as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (github.com/openai/math, not refereed), where `WeakUniversality`, `exists_log`, `tiny_eq_iff` were opened. Field: arithmetic algebraic geometry. Author CBirkbeck matches no source author. Fit: Mathlib `GrpObj`, `DualNumber`; Tau Ceti weak completions, Čech cohomology, congruence subgroups.

## Not verifiable

- The package READMEs of AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII at their board heads: not in this checkout; their citations were resolved against the accepted designs, and two additions records were read at their board heads.
- OAI26lib Assembly/BirchSwinnertonDyer.lean (`WeakUniversality.functionBSD`, the closed term) and the ChartGAGA, ProjectiveComparison and TwistAcyclic files behind F1.19: not opened; the statuses resting on them were not checked against the files.

## Source issues

- none

## For the human reviewers

- none
