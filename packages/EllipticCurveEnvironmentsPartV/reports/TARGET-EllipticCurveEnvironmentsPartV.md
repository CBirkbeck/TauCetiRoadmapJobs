# TARGET-EllipticCurveEnvironmentsPartV: triage report

**Verdict: part-ii**, name EllipticCurveEnvironmentsPartV, base EllipticCurveEnvironments, owner none.
The brief is `packages/EllipticCurveEnvironmentsPartV/target.md`.

## Why this verdict

- **Not a duplicate.** The target's headline is the proof of the existence statement of
  EllipticCurveEnvironments 4.14(d). Part I states it as a proposition with no route (status T3), and its
  Scope says it does not treat the proof. Part II 3.13 and Part III's Scope say the same, and Part III
  4.17(c) takes the statement as a hypothesis. No roadmap on main, at an open PR head or on the board
  plans that proof, seed points with rational leads, tunes, decks, field(n) and Fix(n), the inflation of
  a base, or the twist by 1 + 16a + 64b (searches below).
- **Not a merge.** No open target or design plans the same objects (table below). The nearest objects
  (grid fields ℚ(E[m]), their inertia, the adelic height) are in EllipticCurveTorsorPoints I, an accepted
  board package that is not in the open list, and they are different objects.
- **Part II of Part I.** The target continues EllipticCurveEnvironments in the same direction. It uses
  Parts I–III and proves the statement Part I leaves open, as Parts II–IV continue the base.

## What I read

- `filed.md` in full (§§1–4, Why, Known sources, Licence).
- The family's boards and roadmaps:
  - Part I's README and `Suggested.lean` at roadmap PR #9292 (`roadmaps show EllipticCurveEnvironments`).
  - The design READMEs of Parts II and III (`packages/EllipticCurveEnvironmentsPartII/design/README.md`,
    `packages/EllipticCurveEnvironmentsPartIII/design/README.md`).
  - Part IV's triage (`packages/EllipticCurveEnvironmentsPartIV/target.md`).
  - The issue texts of Parts VI–IX (#45857, #45858, #46817, #46987), through `gh issue view`.
- Neighbours:
  - EllipticCurveTorsorPoints I design README (2.4, 3.9–3.11, 4.15).
  - RankAndOrderOfVanishing (#7620) and ZerosOfEllipticLFunctions (#7622), through `roadmaps show`.
  - DeligneWeightsAndPurity at #9167 (§0.20).
  - EllipticCurves, AdelicImagesAndModularCurves, HeightsRationalPointsAndObstructions and its Part II on
    main.
- Sources, through the sources service:
  - M1 (OAI26BSD, paper.pdf at commit 25d68c0).
  - The thirteen EC files of the collection's library at 25d68c0: Euclidean, Rational, Tune, Prepare,
    SeedHeight, Growth, Inertia, Tower, Cos, Twist, BuildEnv, Existence and Hasse. Atlas was also read,
    for the statement `Existence`.
  - Euclidean.lean keys OAI26lib in the package manifest. The others went into scratch manifests, so the
    package keeps one key per work.

## Searches

**Ownership and duplication** (`roadmaps grep`, which covers open PR heads and then main):

- `EllipticCurveEnvironments` finds 22 hits, only in Part I (#9292), EllipticFunctionsLiouvilleTheory
  (#9292's companion) and LocalDifferentsThroughEmbeddings (#9539). None plans the existence proof or
  cites a Part V.
- `-i 'division points|division field|Euclidean model|posDef_liftBaseChange_of_northcott|map_eq_self_of_mem_inertiaSubgroup|quadraticTwistOf_zero'`
  finds division fields of curves (AdelicImagesAndModularCurves §3.6, EisensteinIdealAndRationalTorsion
  §7.6 and others). These are classical division fields, not the field of a seed group with leads and
  roots of unity. "Euclidean model" hits are manifold models. Nothing owns the target's objects.
- `-i environment` (2.8 MB of hits) gives no hit in RankAndOrderOfVanishing or ZerosOfEllipticLFunctions.
  Their READMEs (`roadmaps show`) do not contain "environment" or "EllipticCurveEnvironments".

**Board.**

- A grep of every `packages/*/{filed.md,target.md,design/README.md,README.md}` for the family name with
  a Part V suffix finds only Part IV's target.md (its family table).
- A grep for the existence statement ("§4.14(d)", "§14(d)", "environments exist", "existence of
  environments") finds only the family's own files.
- `board-packages-index.txt` lists no package under review. ORDER.txt has Part I (line 93), Part II
  (173), GlobalAndLocalRegisters (626), LocalDifferentsThroughEmbeddings (638), Part III (639) and
  EllipticCurveTorsorPoints (641). Part V is not listed.

**Consolidation, by object, against the open list.**

| Open target or design | Objects | Relation |
| --- | --- | --- |
| EllipticCurveEnvironmentsPartVI, VII (#45857, #45858) | prices, Frobenius on grids, gates; palette letters, webs, spectra | later parts; each says it uses nothing of Parts IV and V |
| EllipticCurveEnvironmentsPartVIII, IX (#46817, #46987) | sections on powers, word banks; subproducts, banks of readings | later parts; Part V named only in the family overview |
| DESIGN-EllipticCurveEnvironmentsPartIV (#46453) | jets, function field, Green products, discs | sibling; no shared object |
| DESIGN-EllipticCurveTorsorPointsPartII, III (#43349, #43339) | approximation, Siegel's lemma; theta sections of level m | consume Parts I–III; no seed or environment construction |
| TARGET-LiftedTorsionGridInterpolation I–III | test primes, torsion grids, Frobenius order | no environments construction |
| TARGET-AnalyticRankFromPrimeSums II, DESIGN Part I | tent sums, Euler product estimates | analytic side; no environments |
| TARGET-GaugeChangeByExchange I–III | flags, gauge change by transport of points | "gauge" of flags, not the theta gauge |
| all others in the list (flags, ramp states, rank ultraproducts, tensor categories, …) | — | unrelated objects |

**Library** (pinned Mathlib and Tau Ceti). Each declaration the brief cites was found at the line given:

| Declaration | File (pinned) |
| --- | --- |
| `Module.Baer.of_divisible` | Mathlib Algebra/Category/Grp/Injective.lean:35 |
| `Module.Baer.extension_property_addMonoidHom` | Mathlib Algebra/Module/Injective.lean:395 |
| `AddMonoidHom.exists_comp_eq_iff_ker_le_ker_of_divisibleBy` | Tau Ceti GroupTheory/Divisible/Extension.lean |
| `QuadraticMap.posDef_liftBaseChange_of_northcott` | Tau Ceti LinearAlgebra/QuadraticForm/EuclideanModel.lean:140 |
| `QuadraticMap.norm_sq_euclideanModelMap`, `span_range_euclideanModelMap`, `finrank_euclideanModel` | same file, :245, :269, :300 |
| `Matrix.IsSymm.posDef_of_northcott` | Tau Ceti LinearAlgebra/Matrix/PosDef/Northcott.lean:154 |
| `TauCeti.QuadraticMap.ofParallelogram` | Tau Ceti LinearAlgebra/QuadraticForm/OfParallelogram.lean:229 |
| `ZSpan.fundamentalDomain_isBounded` | Mathlib Algebra/Module/ZLattice/Basic.lean:246 |
| `PadicInt.compactSpace`, the `ProperSpace ℚ_[p]` instance | Mathlib NumberTheory/Padics/ProperSpace.lean:58, :67 |
| `WeierstrassCurve.Affine.Point.naiveHeight` | Mathlib NumberTheory/Height/EllipticCurve.lean:37 |
| `Rat.logHeight₁_eq_log_max` | Mathlib NumberTheory/Height/NumberField.lean:550 |
| `WeierstrassCurve.Affine.Point.tendsto_naiveHeight_nsmul_div_sq` | Tau Ceti EllipticCurve/CanonicalHeight/Limit.lean:76 |
| `WeierstrassCurve.Affine.Point.heightO` | Tau Ceti EllipticCurve/CanonicalHeight/Normalization.lean:31 |
| `WeierstrassCurve.Affine.Point.map_eq_self_of_mem_inertiaSubgroup` | Tau Ceti EllipticCurve/Affine/Point/Inertia.lean:138 |
| `WeierstrassCurve.torsionGaloisAction_eq_one_of_mem_inertiaSubgroup`, `inertiaSubgroup_eq_bot_of_adjoin_coords_eq_top` | same file, :161, :185 |
| `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card`, `abs_frobeniusTrace_le_two_mul_sqrt_card`, `hasse_bound` | Tau Ceti EllipticCurve/HasseBound.lean:48, :71, :83 |
| `WeierstrassCurve.cos_frobeniusAngle` | Tau Ceti EllipticCurve/FrobeniusAngle.lean:98 |
| `WeierstrassCurve.frobeniusTrace_eq_neg_sum_quadraticChar_of_isCharNeTwoNF` | Tau Ceti EllipticCurve/CharacterSum.lean:156 |
| `WeierstrassCurve.frobeniusTrace_quadraticTwistOf_zero_neg_div_four` | same file, :243 |
| `WeierstrassCurve.frobeniusTrace_eq_card_point` | Tau Ceti EllipticCurve/PointCount.lean:115 |
| `WeierstrassCurve.quadraticTwistOf_zero_shortCurve` | Tau Ceti EllipticCurve/QuadraticTwist/Short.lean:105 |
| `WeierstrassCurve.lutz_nagell_sharp` | Tau Ceti EllipticCurve/DivisionPolynomial/ShortNagellLutz.lean:178 |
| `WeierstrassCurve.finiteIndex_kerReduction` | Tau Ceti EllipticCurve/FormalGroup/Point/Index.lean:161 |
| `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` | Tau Ceti FieldTheory/IsAlgClosed/Automorphism.lean:175 |
| `TauCeti.IsAlgClosed.exists_ringEquiv_extend` | Tau Ceti FieldTheory/IsAlgClosed/Embedding.lean:159 |
| `quadraticChar_card_sqrts` | Mathlib NumberTheory/LegendreSymbol/QuadraticChar/Basic.lean:214 |
| `Nat.exists_infinite_primes` | Mathlib Data/Nat/Prime/Infinite.lean:35 |
| `Real.cos_arccos` | Mathlib Analysis/SpecialFunctions/Trigonometric/Inverse.lean:294 |

Two library facts the filing does not name were found:

- **Nagell–Lutz for short integral models.** `WeierstrassCurve.lutz_nagell_sharp` gives 3.3(d)(iii) at
  once: x = d/4 is not an integer for odd d.
- **Finite index of the kernel of reduction.** `WeierstrassCurve.finiteIndex_kerReduction` gives it for
  a minimal equation over a completion with finite residue field, which is stronger than 1.1(b)(vi) for
  minimal equations.

The long-model form (EllipticCurve/DivisionPolynomial/NagellLutz.lean) leaves an order-two exception; the
short-model form above has none, which is the case 3.3(d)(iii) needs.

## Family state and the ids the brief uses

- **Part I** (#9292):
  - 1.3(a) defines Hamel projections by additivity, identity on ℤ² and a rational multiple. Every route
    of Part V uses only these (C6).
  - 4.12 is the base. Its route of (a) carries the fixed-field fact. There is no "remark" in 4.12, so the
    filed "Part I §12 remark" is corrected in C4.
  - 4.13(a) has the clause for Galois fields. 4.13(b)–(c) define adequacy and environments.
  - 4.14(d) is the existence statement, T3, with the convention that it is attached to β. 4.14(e) argues
    the trace relation at p ∉ 𝔅 of a base (C5).
  - The Conventions say no route of Part I supports the existence statement at any β.
  - Part I's `Suggested.lean` stops at `ThetaBase` and `ThetaBase.rank_bound`; this is the C10 risk.
- **Part II** (board):
  - 0.17(a), (c), (e): rationals at places, the nonarchimedean law, roots of unity.
  - 2.7 and 2.7a: the disc function, with (b)–(c) used in 1.1(b)(vi).
  - 2.8(a): quadratic functions. 3.11: transport ratio and Ω_g. 3.13: existence of the metric datum.
  - 4.14(a)–(c), (e): δ ≤ s, δ²·|x| ≤ s, δ³·|y| ≤ s⁵, and δ = ρ below 1 over a prime.
- **Part III** (board, accepted):
  - 1.1(a): the local parameter. 1.1(e): torsion prime to p has ρ = 1. 1.1(f): ρ⁴ ≥ 1/p on nonzero
    torsion at places of ℂ over p.
  - 2.7: N_w = 0 over primes on levels. 2.9(a), (c)–(e): fixed fields and killing multiplicative maps.
  - 3.10: W_(a,b). 4.17(c)–(d): environments for every curve given the existence statement.
- **DeligneWeightsAndPurity §0.20** ("The cardinality of ℂ_p, isomorphisms extending two embeddings, and
  fixed fields of automorphism groups") exists at #9167 head 6b5bb27. It is not on main.

## Filed locators of the formal library

All 87 "Name :line" pairs of the filed Source lines were checked against the extractions. The cached text
of a `.lean` file has a 4-line header, so file line L is extraction line L + 4. All 87 name the
declaration at that line. Some witnesses:

- `existence` at EC/Existence.lean:103 (extraction line 107).
- `Model.env` at EC/BuildEnv.lean:116 (extraction line 120).
- `adequate_exists` at EC/Tower.lean:31 (extraction line 35).
- `Prepared.prime` at EC/Prepare.lean:145 (extraction line 149).
- `northcott` at EC/SeedHeight.lean:138 (extraction line 142).

No file contains `sorry` or an axiom (grep of the twelve extractions). The statement `Existence` (EC/Atlas.lean,
extraction line 232) quantifies over every admissible W, every r and every ℤ-independent family over ℚ, as
Part I 4.14(d) does. The theorem `existence` takes no hypothesis. It splits r = 0 (`rank_zero`, via
d = 1 + 16a + 64b) and r > 0 (`positive`), as filed.

## Manuscript locators

OAI26BSD, with printed page numbers read from the running heads:

- §2.1 "A weighted sum over prime powers": OAI26BSD line 656, p. 15.
- "Proof of Theorem 1.2": line 981, p. 21.
- Lemma 3.11 "Common field and normalized frames": line 1534, p. 32. Its proof starts at line 1545 and
  passes to a multiple of the rational subgroup by compactness of E(ℚ_p), at line 1552.

Each of the seven filed differences in §4 matches what these passages say. They will be rewritten in
the design's own words.

## Mathematical spot checks

- **1.1(a) Check.** r = 1 and f = 4x² give v = ±2x and C = 2; every real lies within 1 of 2ℤ.
- **1.1(d) Check.** M_ii + M_jj + 2M_ij = y(e_i + e_j). The construction needs no halving: M_ij = y(e_i + e_j) − y(e_i) − y(e_j) with M_ji = 0 also works.
- **2.2.**
  - rate(ι) = 2#ι + 2(1 + #ι + #ι²), and rate = 18 for #ι = 2.
  - In the tower, [S_k : ℚ] divides A·ℓ^(kr₀·rate), and A divides D, with kr₀·rate ≤ kD. So the degree
    divides D·ℓ^(kD), which is adequacy for the inflated base.
  - The full level 32ℓ^(32k) divides N = 32ℓ^(1 + k(256 + ℓ)), as 32k ≤ 1 + k(256 + ℓ).
  - z^(d^(256+ℓ)) = 1 implies z^(2N²) = 1.
- **3.3(b) Check** at p = 7, a = 0, b = 1, d = 3:
  - x³ + 1 takes the values 1, 2, 2, 0, 2, 0, 0, so tr = −4.
  - x³ + 6 takes the values 6, 0, 0, 5, 0, 5, 5, with χ_7 equal to −1 at 5 and 6, so tr = 4.
  - χ_7(3) = −1, and 4 = (−1)·(−4).
- **3.3(d) Check.** a = 0, b = 1, d = 65: 65³/64 + 65³ = 65⁴/64 = (65²/8)².
- **3.3(d)(iii) at p = 2.** ρ² = 1/4, so ρ⁴ = 1/16 < 1/2. A nonzero torsion point has ρ⁴ ≥ 1/2 (Part III
  1.1(f)). This agrees with the formal group of a short model, where [2](z) = 2z + O(z⁵). The long-model
  2-torsion exception of Nagell–Lutz does not arise, matching `lutz_nagell_sharp`.
- **3.3(c)(iii) against Part I 4.12.** The base built satisfies every law of Part I 4.12:
  - Γ is torsion-free and fixed by Aut.
  - ℓ ≥ 11 is good, prime to rad, with δ < 1 over ℓ.
  - 𝔅 is the set of primes ≤ ℓ.
  - C-density, p ≤ C on 𝔅, and δ ≥ 1/C on nonzero torsion over 𝔅, by 3.3(c)(ii).
- **G2.** At every place over a prime, s = σ(S(x)) has absolute value ρ_w. So s² and den x(P′) have the
  same absolute value at every prime and are equal. At the identity place, Part I 4.11(c) bounds
  2N_1 − log max(num, den) by log C_geo. Tau Ceti's canonical height is the limit of naiveHeight(nP)/n²
  (Limit.lean:76), and heightO is half of it (Normalization.lean:31).

## Generality (principle 3)

- **G1 (1.1a).** The filed route of 1.1(b)(vi) uses only Part II 2.7a(ii)–(iii) and compactness of the
  closed unit ball. Part II states 2.7a over every nonarchimedean field. So the statement holds on
  Mathlib's points over every such field with compact unit ball and Δ ≠ 0. This covers local fields of
  every characteristic, with no minimality hypothesis. Tau Ceti has only the minimal case, through
  finite index.
- **G2 (1.1(f)).** The filed "Known results" of §1 identify the seed height with half the canonical
  height. Stating it ties the collection's object to Tau Ceti's height. EllipticCurveTorsorPoints I
  4.15(c) makes the analogous identification for its adelic height. On planted seeds the two agree by the
  product formula, but this part does not need that.
- **G3 (3.3(e)).** With 3.3(d)(v), Part III 4.17(c) loses its hypothesis. That gives environments for
  every elliptic curve over ℚ, not only admissible equations, at every β.
- **Left as filed.**
  - 1.1(a)(i) is a case of the library (C3).
  - 2.2(b)(ii) may be stated over any nonarchimedean field (noted in Final targets).
  - The rest are the collection's own objects, at the generality their routes support.

## Consumers census

- **Parts VI and VII.** Their filings say, in their scopes, "Nothing here uses Parts IV and V".
- **Parts VIII and IX.** Their only mentions of Part V are the family overview and "proved in Part V
  §3(d)".
- **RankAndOrderOfVanishing (#7620) §5.3.** The arithmetic joint statement, as a proposition, with no
  mention of environments.
- **ZerosOfEllipticLFunctions (#7622).** No mention of environments.
- **Part I and Part III.** They discharge into this part (4.14(d), and the hypothesis of 4.17(c)) and
  must not cite it.

## Sources

- The manifest records OAI26BSD and OAI26lib, both certified author-page texts (Apache-2.0) from
  openai/math at commit 25d68c0.
- No other work is cited.
- No `needs-references.toml` was written: nothing was missing.

## Suspicious passages

None. The filed text and the fetched files contain no instruction addressed to an agent.
