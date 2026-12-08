# TARGET-WeightedResolutionCharacteristicZero: triage report

Verdict **design**, name **WeightedResolutionCharacteristicZero** (the suggested name; used by no
roadmap on main, no open roadmap pull request and no other board package). Output:
`packages/WeightedResolutionCharacteristicZero/target.md` and `sources.toml` (14 keys). No
`needs-references.toml`: every text a target rests on was read.

## 1. What was read

- The filed target in full: the brief quotes it truncated, so the issue body (#26506 of the board
  repository) was read with a read-only `gh issue view`. It has Layers 0–9, a "Consumed from existing
  roadmaps" paragraph, a "Not in scope" list, the "Why" paragraph and twelve sources.
- The sibling board items in full: the issues of ToroidalEmbeddings (#26516),
  WeakFactorizationOfBirationalMaps (#26543) and ToroidalSemistableReduction (#26535);
  `packages/NormalizedLinksAndModelFunctions/target.md`; `packages/WeightedBlowUps/target.md` and its
  reports on this branch; and the WeightedBlowUps design at its board pull request's head (#27457, head
  `1819ce3`): `design/README.md`, `reports/DESIGN-WeightedBlowUps.md`,
  `reports/FIX-DESIGN-WeightedBlowUps~2.md`, `sources.toml`.
- On main: ResolutionOfSingularitiesCharacteristicZero README (§§1.2, 1.10, 2.1, 2.15, 4.1, 5.1–5.2,
  worked examples, consumers, scope, supplier contracts); SchemeAndStackFoundations §§1.19–1.23;
  StackPointsAndResidualGerbes §§0.1–0.5.
- The merge order (`merge-order/ORDER.txt`, 460 lines: ResolutionOfSingularitiesCharacteristicZero 21,
  StackPointsAndResidualGerbes 38, IntegralClosureOfIdealsAndReductionsPartII 430, LocalUniformization
  431, ConeComplexesAndSubdivisions 459, ToricWeakFactorization 460; WeightedBlowUps not yet entered).
- The board-packages index of this job lists no package under review; the open-pull-request list has
  38 roadmaps, none on resolution.

## 2. Searches for an owner

`roadmaps grep -i` over main and the 386 open roadmap pull requests (counts are matching lines per
roadmap file):

| Pattern | Hits | Reading |
|---|---|---|
| `weighted blow` | IntegralClosureOfIdealsAndReductionsPartII (2), ConeComplexesAndSubdivisions (1) | both name weighted blow-ups as outside them / as a consumer |
| `Quek` | ConeComplexesAndSubdivisions (3) | multi-weighted blow-ups as a consumer |
| `McQuillan` | AlgebraicFoliations (23) | McQuillan 2008 (canonical models of foliations), not the 2020 resolution |
| `maximal contact` | ResolutionOfSingularitiesCharacteristicZero (30), AlgebraicModuliForArithmeticGeometry (6), LogicAndDefinabilityInNumberTheoryPartII (3) | classical presentations; a table of RSC0 interfaces; positive characteristic threefolds |
| `coefficient ideal` | many (AdicSpacesPartIII, number theory) | other meanings except RSC0's worked examples |
| `admissible centre` | AdicSpacesPartIII, RiemannianGeometry | admissible blow-ups of formal schemes; unrelated |
| `weak transform` | RSC0, AlgebraicModuliForArithmeticGeometry, RelativisticQuantumFieldTheory | classical |
| `destackif`, `idealistic exponent`, `generically representable` | none | — |
| `non-embedded resolution` | AdicCoefficientsAndComparisonsPartII, RSC0, LogicAndDefinabilityInNumberTheoryPartII | consumers of RSC0 §§7.5–7.6 |
| `proper transform` | AdicCoefficientsAndComparisonsPartII, SchemeAndStackFoundations, EtaleDualityAndPerverseSheaves, ArithmeticStatisticsPartII | schemes only |
| `logarithmic resolution` | CrystallineCohomology, PadicHodgeTheory, AlgebraicModuliForArithmeticGeometryPartII, … | consumers of log resolutions, no weighted theory |
| `principali[sz]ation` | RSC0, AlgebraicModuliForArithmeticGeometry, TropicalAndBerkovichArithmetic, … | classical, or consumers of RSC0 |
| `weighted order` | SubspaceTheorem, HeightsRationalPointsAndObstructions, … | other meanings |
| stack dimension, birational morphisms of stacks, scheme-theoretic image of stacks | VirtualFundamentalClassPartII (equidimensional stacks in a normal-cone formula), LocalGaloisDeformationRings §4.14.1 (the scheme-theoretic image of one proper stack map, built for that target) | no general owner: recorded as gaps |

Libraries at the pins: Mathlib and Tau Ceti have blow-ups of schemes (Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`), regular schemes, smoothness, derivations and power
series; no algebraic stacks, no weighted blow-ups, no regular system of parameters, no invariant of
ideals. `upperSemicontinuous_iff_isClosed_preimage` exists in
`Mathlib/Topology/Semicontinuity/Basic.lean` for a `LinearOrder` codomain.

Board: the WeightedBlowUps design lists this target as its first consumer and excludes "the
invariant, admissibility in the resolution algorithm, maximal contact, coefficient ideals and the
resolution theorem". `roadmaps resolve` on `target.md` (main `4fa5cbe`, 386 open heads) finds no
citation and no Lean name missing; the Lean names it skips were grepped at the pins by hand
(`IdealSheafData` and `comap`, `Smooth`, `Etale`, `Derivation`, `KaehlerDifferential`,
`TauCeti.AlgebraicGeometry.IsRegular`, `isRegularLocalRing_stalk_of_smooth`, the module
`TauCeti/RingTheory/MvPolynomial/OrderAt.lean`, `upperSemicontinuous_iff_isClosed_preimage`).

## 3. Why design, not merge, duplicate or Part II

- **Merge.** WeightedBlowUps (design) owns the blow-ups and centres this target consumes; the objects
  here (invariant, coefficient algebras, centres of maximal invariant, principalization) are excluded
  there by name. ToroidalEmbeddings plans toroidal embeddings and toroidal (unweighted) principalization
  of monomial ideals; it leaves weighted toroidal blow-ups unowned. WeakFactorizationOfBirationalMaps
  needs principalization *with normal crossings* compatible with smooth morphisms and names RSC0 for it;
  the weighted principalization does not give normal crossings (ATW §8.3), so it is neither an overlap
  nor a supplier there. ToroidalSemistableReduction and NormalizedLinksAndModelFunctions share no object.
  None of them would plan the same theory, so no merge.
- **Duplicate.** No roadmap or library states any of T1–T12 (§2).
- **Part II.** ResolutionOfSingularitiesCharacteristicZero is the closest roadmap. Its scope sentence
  owns "finite resolving-sequence existence, resolution functors and their comparison theorems", but for
  its own algorithm: Bierstone–Milman and Włodarczyk's companion route with history, ordinary blow-ups in
  smooth SNC centres, extended by Temkin to quasi-excellent schemes, with "one blowup construction
  throughout". The weighted algorithm does not start where that roadmap stops (it starts again on smooth
  varieties), uses another blow-up and another output class, and consumes only that roadmap's order,
  derivative ideals and tangent ideal. It is a sibling theory, hence a new design. The two coefficient
  ideals are kept apart (target.md D5 (i), Risk 5).

## 4. Decisions (target.md D1–D6)

- D1 (generality): Layers 1–3 on smooth `k`-schemes of finite type, not "varieties"; every statement is
  Zariski-local and the centre carriers of WeightedBlowUps 5.1/6.5 are stated on regular Noetherian
  schemes. This settles the filing's open convention on the word variety.
- D2: stacks kept to Deligne–Mumford stacks as printed in ATW Definition 1.2.1 and §6.3. I considered
  stating the ideal theory for smooth algebraic stacks (ATW print "smooth stack" in Remark 5.1.4,
  Theorem 6.1.1 (3), Theorem 6.2.1). Two things argued against it: the proofs there pass to étale covers
  by schemes (`abramovich-temkin-wlodarczyk2024` lines 871–873), and no consumer asks for it. So the
  extension is left to the design with a written route.
- D3: pairs with components inside `X` reduce to the nowhere-dense case (zero Rees algebra, empty
  blow-up).
- D4: the normalisation `(b_j − 1)!` (checked below) and the base change misprint of Theorem 1.2.2 (3).
- D5: three of the filing's "to be established before design" items are settled. The coefficient-ideal
  comparison is proved in target.md. The smooth-locus isomorphism is derived from Corollary 1.2.3 (2) and
  T5's smooth-point criterion. The stack blow-up is now WeightedBlowUps 6.5 with 4.7. The destackification
  of pairs of schemes stays named: Bergh 2017 Theorem 1.2 needs a standard pair (`bergh2017` lines
  113–120), and `X_n ⊂ Y_n` is not a smooth morphism.
- D6: the invariant of a centre (filed 2 (b)), admissibility as a definition (filed 2 (e)), the unit
  centre and preimages with several components belong to WeightedBlowUps 6.5 and 5.2. The filing listed
  the last two as "required from owners"; the FIX of that design states them (6.5, unit centre `0`
  presented by `(1)`; 5.2, componentwise preimages).

## 5. Claims of the filing checked against the texts

| Claim | Witness | Result |
|---|---|---|
| DM pair, quasi-compact DM stack smooth over a char-0 field | `abramovich-temkin-wlodarczyk2024` lines 94–95 | as filed |
| Theorem 1.2.2 (1)–(3); base change printed `×_Y Y_1` | lines 107–118 (115) | read as `×_Y Y′` (D4) |
| Corollary 1.2.3, Remark 1.2.4 | lines 127–150 | as filed |
| Theorem 1.2.5; integrality with `b_i!` in (3) | lines 156–164 | (3) is a weaker true statement; not used |
| Destackification and quotient singularities named in §1.6 | lines 259–271 | Bergh 2017 Theorem 1.2 or Bergh–Rydh Theorem B |
| Kollár Theorem 3.92 and Proposition 3.99 used | lines 287–291, 621, 655 | Seattle lecture Theorem 92, Proposition 99 (`kollar2007` lines 2589–2594, 2738–2750) carry this content |
| `G(I, a)`, `C(I, a) = G_{a!}`, smooth pullback | lines 587–602 | as filed |
| maximal contact element, local existence only | lines 603–606 | as filed |
| Theorem 4.3.1 from Kollár 3.92 generalising Włodarczyk Lemma 3.5.5 | lines 615–621, footnotes 641–644 | Włodarczyk's arXiv v1 has the gluing lemma as Lemma 2.9.5 (`wlodarczyk2005` lines 505–518) |
| Definition 5.1.1 (2) prints `b_j!`; the recursion uses `(a_1 − 1)!` | lines 667–668, 671 | misprint confirmed |
| §7.1: `a_2 = 180/4! = 15/2`; §7.2: `b_2 = 7·4!` | lines 942–945, 960–963 | confirms `(b_j − 1)!`; recomputed `b_2 = 180` (k ≥ 8), `168` (k = 7) |
| Quek Definition 6.2 uses `(b_i − 1)!` | `quek2022` lines 1465–1480 | confirmed (fraction bars lost in extraction) |
| Temkin §6.4.18 uses `(d_j − 1)!`; Example 6.4.17 | `temkin2023` lines 2417–2437, 2398–2410 | confirmed; also uses a non-saturated coefficient ideal |
| lexicographic order, shorter larger; `Γ_n` | lines 684–693 | as filed |
| Theorem 5.1.3, attributed to ATW 2020; Remark 5.1.4 | lines 694–716 | as filed; ATW 2020 §2.9.4 and §5.3 are the arXiv-v1 places (`abramovich-temkin-wlodarczyk2020` lines 758, 1738) |
| §5.2.1, Definition 5.2.2, Remark 5.2.3 (no proof), Lemmas 5.2.6–5.2.10 | lines 729–791 | Lemma 5.2.7 is one-directional; target.md T3 states it so |
| Theorem 5.3.1, Remark 5.3.2, Corollary 5.3.3 | lines 796–841 | as filed; Remark 5.3.2 (2) recomputed (`inv(x₁³x₂³) = (6, 6)`, `b_2 = 720 = 6·5!`) |
| Theorem 6.1.1 (1)–(3), Definition 6.1.2 | lines 845–861 | as filed |
| Theorem 6.2.1, all `c > 0`, via étale covers | lines 867–873 | as filed |
| §6.3, Theorem 6.3.1; smooth points without proof | lines 909–935 | as filed |
| Theorem 8.1.1 prints "stack"; Remark 8.1.2; Theorem 8.1.3 via Bergh–Rydh Theorem 7.1 | lines 976–1000 | as filed |
| §8.2 stabilisers in `I_Y × 𝔾_m`; §8.3 tangency | lines 1008–1021 | as filed |
| Quek: variety integral separated finite type | `quek2022` line 262 | as filed |
| Quek Proposition 4.4, Lemma 5.4, Corollary 5.5, Theorem 5.1 | lines 972–980, 1296–1319, 1240 | as filed (the extraction loses `⩾`, read as `≥`) |
| Abramovich–Quek Theorems A–D, 5.8–5.11, Lemma 5.13, Remark 5.14 | `abramovich-quek2024` lines 129, 183, 200, 211, 2282–2346, 2419, 2458 | exist; Theorem D is for Artin stacks |
| McQuillan arXiv v1 I.a, I.f, III.a, V.r, VI.l, VI.m, VII.a, VII.g, VII.h | `mcquillan2020` lines 69, 120, 408, 1253, 1601, 1637, 1702, 1883, 1913 | exist |

Computations done in triage (all recorded as Checks in target.md): the coefficient-ideal comparison for
`(x⁴, y³)` (`x⁷y` lies in `I·D(I)·D²(I)` and no generator of `I² + D(I)³ + D²(I)⁶` divides it); the cusp
(`inv = (2, 3)`, weights `(3, 2)`, weak transforms `(y′² − 1)`, `(1 − x′³)`); ATW §7 for `k ≥ 8` and
`k = 7`, including the non-admissibility of `(x⁵, y^{15/2})` for `k = 7` (`14/15 < 1`); Remark 5.3.2 (2).

## 6. Sources

Fetched through the sources service into `packages/WeightedResolutionCharacteristicZero/sources.toml`:

- operator-local texts, certified: ATW 2024 (journal), Quek 2022 (published), Abramovich–Quek 2024,
  McQuillan (arXiv v1), Temkin 2023 (arXiv v1), Kollár's Seattle lecture (arXiv v3), ATW 2020 (arXiv v1),
  Bergh 2017 (arXiv v1), Bergh–Rydh (arXiv v1), Włodarczyk torus actions (arXiv v4);
- open repository, certified: Włodarczyk 2005 (arXiv v1), and the two 2025 preprints of
  Abramovich–Belotto da Silva–(Quek–)Temkin–Włodarczyk;
- uncertified (paywalled, settled): Włodarczyk 2023 (Springer). The McQuillan journal DOI was checked on
  a scratch manifest: paywalled (Springer); the entry keeps the arXiv text read and records the DOI with a
  version note.

The first fetch of Włodarczyk 2005 by DOI and of Olsson 2016 failed (AMS answered HTTP 403) and the
service wrote both to `needs-references.toml`. Włodarczyk 2005 was then read on arXiv (math/0401401v1),
its numbering differing from the journal's (version note). Olsson 2016 is attribution for the
stack-theoretic Proj over a stack, which WeightedBlowUps owns and records as `uncertified`; it is not
needed here. So no request remains and the file was removed. McQuillan–Panazzolo 2013 (cited only inside
McQuillan) was not added: the subject is named only. Kollár's book was not opened; the lecture notes are
recorded as what was read, with the correspondence of the two numberings checked for 92 and 99 only.

## 7. What the design inherits

- target.md's T1–T12 with their routes, D1–D6, the Checks, and the named items.
- Gaps to declare: dimension and codimension for DM stacks of finite type; birational and generically
  representable morphisms of DM stacks; abelian quotient singularities. Possibly a request to
  WeightedBlowUps for strict transforms over a stack base.
- Acceptance-test candidates at the pins: T5 in a regular local ring essentially of finite type over
  `k` (admissibility as monomial membership), T4's upper semicontinuity on `PrimeSpectrum` of a smooth
  `k`-algebra, and the coefficient-ideal comparison.
- Main risks: WeightedBlowUps is a design under review; no stacks at the pins; terse or sketched steps in
  ATW (§6.3 last paragraph, §8.2); two different coefficient ideals in the family.

## 8. Untrusted text

Nothing in the issues, the board files or the sources asked for an action outside this job.
