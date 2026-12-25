# Triage report: TARGET-CrystalsAndSyntomicWindowsPartV (board issue #45405)

## 1. Verdict

`part-ii`, Name CrystalsAndSyntomicWindowsPartV, Base CrystalsAndSyntomicWindows (Part I, DESIGN
#45528).

- The target is Part V of a seven-part family filed together (#45401–#45407).
- It continues the family in the same direction:
  - it uses Part I's rings, maps on universal vector extensions and Artin–Schreier class;
  - it uses Part III 1.3(d);
  - it uses the class of crystal theories of Part IV through (C1)–(C4) and the naturality of `P`;
  - FunctionFieldLeadingTermsPartIII and Part IV consume its headline.
- No roadmap, pull request, board package or pinned library states the divisibility of the
  determinant of a crystal matrix by the degree, the resultant criterion, orbit products of a
  Verschiebung matrix or the trace identity (§3). Main has counterparts for other objects only:
  Dieudonné modules (ASAM-II §§F1.1, F1.3) and crystalline or rigid cohomology (PDERC §§RD.6.23,
  RD.7.7).
- The filed name is free: it is not on main, in the open roadmap pull requests or on the board
  (the board has only `filed.md` in this folder).
- No references request.

The filed text was read whole from `packages/CrystalsAndSyntomicWindowsPartV/filed.md`. I fetched
the issue body read-only and checked that each of the 42 quoted lines of the filed text occurs in
it verbatim.

## 2. Consolidation

I compared the target with every open target and design listed in the brief, by object.

- **CSW Parts I–IV, VI, VII** (#45528 and #45551 and #45550 designs for I–III; #45404, #45406,
  #45407 targets). I read the issues of all seven parts whole.
  - Part IV §4 defines packages, (C1)–(C4) and the class of crystal theories, and constructs one;
    it states no degree, determinant or trace, and its last paragraph says that degrees and
    Frobenius traces on the crystal are not in it ("Part V §§1, 2").
  - Parts VI and VII mention Part V only in the shared Scope paragraph. They cite no Part V
    section.
  - So the siblings are disjoint from this part; nothing to merge.
- **DESIGN-AbelianDualityAndLifting** (#45481), **DESIGN-AbelianDualityAndLiftingPartII** (#45514):
  suppliers (groups, isogenies, the class IsogenyTheory; reductions, dagger-finite rings, the
  existence classes UVExists and ModelExists). Neither states anything about crystals or traces.
- **DESIGN-NeronModelsAndHeightsPartII** (#45529): supplier of the Frobenius polynomial and its
  trace (1.1(a)–(c)). Its triage lists this part as a consumer of exactly these clauses and of its
  addition (1). It states no criterion through matrix realisations.
- **DESIGN-TransferToTheTorus** (#45527): supplier of the trace sum (1.3, filed §1(c)); its triage
  lists this part as the consumer of that section.
- **FunctionFieldLeadingTerms I–IV, AbelianDualityOnTori I–II, NeronModelsAndHeights I**: I read
  the issues (#45398, #45408–#45413).
  - FunctionFieldLeadingTermsPartIII cites "CSW V §2(e)" twice (its input at `p` and its Needs);
    FunctionFieldLeadingTermsPartIV lists "CSW V §2(e): CrystalTrace (388)" among the closed terms
    of its assembly.
  - None states any object of this part.
- **The other open targets and designs** (torsor points, ambient abelian varieties, restriction
  spaces, Gaussian flags, length categories and the rest): none concerns isogeny degrees,
  determinants of matrix realisations, resultants or Frobenius traces.

## 3. Ownership searches

`roadmaps grep -i --readme-only` over every open roadmap pull request head and main:

| pattern | hits | owner? |
|---|---|---|
| `one-sided … resultant` | none | no |
| `integer tests`, `resultants against integer` | ASAM-II §F2.3 (two-sided) | not the addition |
| `recogni[sz]… resultant` | none | no |
| `crystalline trace`, `trace identity`, `Teichmüller … trace` | CrystallineCohomology Layer CR.3 (the trace map of duality, a different meaning); BelyiMaps (Fricke trace identity); DirichletPadicLFunctions (Teichmüller character) | no |
| `Verschiebung matrix`, `orbit products`, `ordered products` | AdelicAlgebraicGroups (Weyl orbit products), RelativeFarguesFontainePartII Layer 6 (Frobenius orbit products of Lubin–Tate type), PolynomialGaloisGroupsPartIII | no: other objects |
| `degree … divides … det`, `divides the determinant` | LatticePackingsAndPerfectForms (a prime dividing the determinant of a lattice) | no |
| `height one`, `killed by Frobenius`, `Frobenius kernel` | valuation heights, ReductiveGroups (distribution algebra of a Frobenius kernel), ShimuraVarieties (Frobenius kernel length) | no statement of the order of a height-one kernel (G2 remark) |
| `Dwork … trace formula`, `Monsky … trace formula`, `Lefschetz trace formula` | PDERC §§RD.6.11–RD.6.26 (Dwork operators, the rigid Lefschetz trace formula §RD.6.23, the Monsky–Washnitzer fixed point formula §RD.6.26), CrystallineCohomologyPartII, KloostermanSheavesAndBesselIsocrystals, étale and automorphic roadmaps | counterparts for overconvergent F-isocrystals and étale sheaves, not for the library's crystal (C6) |
| `characteristic polynomial … Dieudonné` | FFGIPHT §R07.2.19, ASAM-II §F1.3 (as quoted in PDERC) | counterpart (Dieudonné module), as filed |

Also on main, read directly:

- `Katz–Messing` occurs in nine READMEs; its home is PDERC §RD.7.7 ("Crystalline, rigid and
  `ℓ`-adic Weil factors agree for smooth projective varieties"). A counterpart of 2.2(c) for
  crystalline cohomology; nothing identifies the library's crystal with it (C6).
- ASAM §§A3.1, A6.1, A6.9, A6.10, A6.11; ASAM-II §§F1.1, F1.3, F2.1–F2.4; SSF §§3.8, 4.1; AVFF
  §§1.2, 6.2; FFGIPHT §§R07.2.18, R07.2.19: each heading exists and says what the filing uses it for.
- The open pull requests #5447 and #6719, which carry ASAM, keep §§A3.1, A6.1, A6.9, A6.10 and
  A6.11 under the same headings (`roadmaps show AbelianSchemesAndArithmeticModuli --pr N`).

Pinned libraries:

- Mathlib: `Polynomial.resultant` (RingTheory/Polynomial/Resultant/Basic.lean:131),
  `resultant_eq_prod_eval` (:474), `resultant_map_map` (:137), `resultant_mul_left` (:577),
  `Matrix.charpoly_mul_comm'` (LinearAlgebra/Matrix/Charpoly/Basic.lean:260),
  `Matrix.exists_rank_normal_form` (LinearAlgebra/Matrix/Rank.lean:444). No lemma places
  `det M` in a power of the maximal ideal by the corank of `M` modulo it.
- Tau Ceti, every filed name exists with the filed meaning: `Matrix.rank_map` (Rank.lean:339),
  `TauCeti.formallyEtale_iff_bijective_mapBaseChange` (Kaehler/FormallyEtale.lean:151),
  `Matrix.det_aeval_eq_resultant` (Charpoly/Resultant.lean:95), `TauCeti.WittVector.padicConstants_injective`
  and `frobenius_eq_self_iff` (WittVector/PadicConstants.lean:111, 240),
  `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` (Padics/ResultantRecognition.lean:46).
- Tau Ceti, found here: `Matrix.det_mem_prod_col_ideals`, `Matrix.prod_dvd_det_of_dvd_row` and
  `Matrix.pow_card_dvd_det` (LinearAlgebra/Matrix/Determinant/IdealDivisibility.lean) for the
  route of 1.1(a) and G1; `Polynomial.Monic.eq_of_forall_addVal_resultant_eq`
  (RingTheory/Polynomial/Resultant/Recognition.lean:223), the two-sided form over a discrete
  valuation ring.
- Searched and absent: a Frobenius polynomial of an abelian variety over a finite field (Tau Ceti
  AlgebraicGeometry/AbelianVariety has none), the order of a height-one group scheme, any
  one-sided resultant recognition.

**The addition (ASAM §A6.9).** Searched by object in Mathlib (resultant API), Tau Ceti (the two
recognition files above and every file naming `resultant` in Padics and Polynomial), ASAM §A6.9
itself, ASAM-II Layer F2, FFGIPHT §§R07.2.18–19 and all roadmaps (the three resultant patterns of
the table). Found: only two-sided equalities, against all integer tests (ASAM §A6.9, over `ℚ_ℓ`)
or monic tests with both resultants nonzero (ASAM-II §§F2.2, F2.3 and the two Tau Ceti theorems),
and the descent of a Frobenius-stable characteristic polynomial over `W(k)` to `ℤ_p` (FFGIPHT
§R07.2.19), which is the first step of (ii) for `R = W(k)`. Neither (i) nor (ii) is stated; they are
recorded whole, as filed.

## 4. The source files and their locators

The 30 files of OAI26lib named in the filing's Source lines and Known sources were fetched through
the sources service at commit 25d68c0 into scratch manifests (two, HomSmooth.lean and CDegree.lean,
after an HTTP 503 on the first attempt). The cached extraction of a `.lean` file has a four-line
header, so file line L is extraction line L + 4. Every filed locator was read at its line:

- §1: Corank.lean:19 corank, :100 cast_dvd_power; Height.lean:79 degree_height, :29 rank_bound,
  :57 kernelTest; RingTheory/Frobenius/Finite.lean:193 isPSpanning_of_injective_evals;
  AbsoluteDerivation/Evaluation.lean:333 exists_evals_subtype; VecBound.lean:98 vec_bound, :26
  count, :85 ker_const; Vtil.lean:97 vtil_fr; PC.lean:52 pc_i; FieldDescent.lean:26
  map_field_injective; SmallFactor.lean:110 smallFactor, :29 factor, :64 etale_iff;
  FlatRank.lean:217 finrank_eq_card_pointsFiber; HomSmooth.lean:82 etale_iff;
  AbelianVarieties/Degree.lean:51 isIso_iff; CDegree.lean:129 fieldRep, :137–141 field_div, :91
  detDiv, :51 corank_ge, :43 field_card; Recover.lean:144 recovery, :175–186 frobenius_recovery.
- §2: Criterion.lean:32 det_aux, :52 det_matrix, :78–91 criterion; CrystalInstance.lean:85
  VCondition, :107 fibreTrace, :53 padic, :69 stable, :200 realize_one, :217 orbit_succ, :221
  orbit_shift, :234 fixed_orbit, :250 realize, :282 instCrystalTrace; CrystalSpec.lean:33
  orbitProd, :38–46 class CrystalTrace; Defs.lean:25–39 ByCounts, poly, tr; Spec.lean:25–43
  Result, class Available; DetSpec.lean:14–23 class Determinant; LFunctions/L.lean:24 traceSum;
  CrystallineCohomology/Theory.lean:36–86 FamilyData to class Theory.
- Closed terms: ASM:388–396 CrystalTrace.functionBSD from the six class terms (Available,
  Determinant, IsogenyTheory, Crystal.AS, Lift.ModelExists, Lift.UVExists); ASM:130–140
  Determinant.functionBSD and :142–151 Available.functionBSD, both taking
  Resolution.Available.functionBSD; Devissage.lean:145 (Resolution.smooth_compactify).
- Witnesses: OAI26lib CrystalSpec.lean extraction lines 37–50 (orbitProd and the class);
  Criterion.lean extraction lines 82–95 (the statement of criterion); Recover.lean extraction lines
  148–152 and 179–190 (the two recovery statements); CrystalInstance.lean extraction lines 111–117
  (fibreTrace).
- None of the 30 files contains `sorry` or an axiom (the one hit for "admit" is a docstring word in
  KernelAlgebra.lean).

The filed statements agree with the Lean statements, with three points the target records:

- the Lean's criterion and frobenius_recovery assume `R` a domain of characteristic 0, `S` a field
  of characteristic 0 and `s`, `ι`, `j` injective; the filed addition (ii) drops all of these. I
  checked that its route needs only that nonzero integers are non-zero-divisors on a nonzero `R`
  (to cancel `n` in `n(s(y) − y) = 0`, and for the injectivity of `ι`, whose kernel is an ideal of
  `ℤ_p` containing no power of `p`). G4 takes this generality.
- the Lean's degree_height assumes `k` finite and uses additive derivations (vanishing on `k`
  because `k` is perfect) and counting. With `k`-linear derivations the count becomes a dimension
  bound, so the statement holds over every field of characteristic `p` (G2).
- the orbit recursion (C4 of the target).

The manuscript paper.pdf at the same commit (key OAI26TCD) was read for the filed contacts. Its
page markers are its printed pages (the printed number heads each page). Statement witnesses:
§1.2 (OAI26TCD line 52, p. 2), Definition 13.5 (line 3199, p. 64), Definition 13.10 (line 3401,
p. 68), (13.2) (line 3414, p. 69), Lemma 13.12 (line 3476, p. 70), §13.4.1 (line 3501, p. 70). The
filed paragraph on the manuscript describes these correctly: Lemma 13.12 gives `N(t)` independent
of `ℓ ≠ p` and integral, and `det(1 − tF^f)` on `C(G(A))` as the product over the reciprocal roots of
slope below 1; (13.2) is the `q`-adic valuation of `det(V^f)` on `C(G)`.

## 5. Corrections and general forms (evidence)

- C1 (addition placement): the filed §1 Needs ends with the addition; the routes of §1 never use
  it, and the route of §2(b) applies "the addition of §1, (ii)".
- C2 (`E`): Part I's issue #45401, §1(l): `D` has `p` on the Lie block and 1 on the vector block,
  `E` has 1 and `p`, `DE = ED = p`. Part IV's issue §4(g) writes (C4) as `c_(y,x)(V) = P·E`.
- C3 (dagger-finiteness of `W(k)`): ADL-II's filed §1(a) says that a ring `T` with a finite subset
  meeting every class modulo `pT` (as when `T` has a reduction at `p` onto a finite ring) is
  dagger-finite.
- C4 (orbit recursion): CrystalInstance.lean:217 states `orbitProd M (n+1) a = orbitProd M n a *
  M.map (evalTeich (a^(p^n)))`.
- C5 (manuscript pages): §4 above.
- C6 (counterparts): PDERC §RD.7.7 and §RD.6.23 as quoted in §3.
- G1: the filed route with `pR` replaced by `𝔪`; the column step is Tau Ceti
  `Matrix.det_mem_prod_col_ideals` (the last `N − r` columns have entries in `𝔪`, the others in
  `R`). A reduction onto a field that is local makes `R` local with `𝔪 = pR`, since every element
  outside `pR` maps to a unit.
- G2: as in §4. The equality `deg f = p^(dim ker Tan f)` is the structure theorem of finite group
  schemes killed by Frobenius; no roadmap states it (§3), and the target does not assert it.
- G3: the only use of the finiteness of `k` in (c)–(e) is (b) inside the second case of (d); (c)
  is stated for any field `k`, the étale case counts `Ω`-points, and (e) uses `π` local with residue
  characteristic `p`.
- G4: the filed route of (b) proves `j(χ(ρ(v))) = b` (Criterion.lean extraction line 120, cp′)
  before reading off the trace; `b = q^(deg)·P_G(X/q)` is the characteristic polynomial of
  `V_ℓ(v) = q·τ_*`, and `b(0) = q^(2g)·P_G(0) = q^g` by the value of `P_G` at 0 (NMH-II 1.1(b)).
- G5: in the filed (d), `e_a` enters only as a ring map `GW → W(k)` intertwining `σGW` and `σ_W`
  and lifting `ev_a`; (C4) and the naturality of `P` apply to every such map of good test rings.
  `σ_W^d = id` on `W(k)` for `#k = p^d`, so `σ_W` rotates the product cyclically and fixes its
  characteristic polynomial. Both index sets have `2n` elements, so `χ(BD) = χ(DB)`.

Sanity check of the normalisation: the roots of `P_G` are `α⁻¹` for the Weil numbers `α` of the
`q`-Frobenius (`ByCounts` asks `‖α‖² ≤ 1/q`), so `q · tr G` is the sum of the `q/α`, which is the
usual Frobenius trace because `α ↦ q/α` permutes the Weil numbers. The identity is the expected
pointwise equality of the crystalline and `ℓ`-adic Frobenius traces, for the library's crystal.

## 6. Sources

- OAI26lib and OAI26TCD are the family's keys; the manifest keeps one key each, with the locators
  of this part. `sources check` on the manifest: 0 problems.
- No book or paper is cited by the filing. The general forms G1, G3–G5 have written routes; G2 is
  proved by the filed route with `k`-linear derivations. The remark on equality in G2 would need a
  classical source (Demazure–Gabriel, or SGA 3 exposé VII_A) if the design states it; none was
  fetched, and nothing is requested.
- No `needs-references.toml`.

## 7. Untrusted text

Nothing in the issues, fetched files or pages asked for an action outside this job.
