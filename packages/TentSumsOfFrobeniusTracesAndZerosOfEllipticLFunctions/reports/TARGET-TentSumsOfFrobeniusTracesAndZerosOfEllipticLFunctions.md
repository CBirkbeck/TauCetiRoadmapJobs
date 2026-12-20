# Triage report: TARGET-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions

## Outcome

**Verdict: design.** The roadmap is new and keeps the filed name
`TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions`.

The triage files eight final targets, T1–T8, in `packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/target.md`.
The filed §§1–6 become T1–T6 and the filed §8 becomes T7. The filed §9(a) (symmetric powers) is
promoted to a target, T8. The filed §3(d), §7 and §9(b) go out of scope: they are the rank side,
which the consumer target #40270 states.

Two findings shape the brief:

- **The joint is equivalent to the conclusion.** Given modularity, the manuscript's bound for tent
  sums (J_E) is equivalent to the statement on zeros P(E). One direction is the filed §§4–6. The
  other is the manuscript's own Lemma 11.13, (11.9): under the statement on zeros, the rectangle
  (tent) sums are bounded. So the joint, of status T3, carries the whole difficulty. T7(d)
  records the equivalence, and the README must say so.
- **The filing's statement numbers are wrong.** The PDF numbers its statements differently from
  the labels in `build/main.tex`, which the filing read. Examples: the symmetric-power theorem is
  Theorem 1.3, not 1.2; the lemma "Two short intervals" is Lemma 11.15; the statement titled
  "Critical line" is Theorem 11.17. All locators were converted to the PDF (table below).

The run made no references request. Five sources are recorded and certified.

## Full text read

The brief truncates the statement. The full issue (board issue #40269 in TauCetiProject/TauCetiRoadmapJobs)
was read through `gh issue view` (read-only). So was the sibling target #40270
(RankAndOrderOfVanishingForRationalEllipticCurves), which the filing names as a consumer.

## Consolidation (step 0)

Every open target and design listed in the brief was compared by mathematical object.

- **#40270, RankAndOrderOfVanishingForRationalEllipticCurves (open, available).** Same source
  collection, but a different theory. It covers the rank identity: the formal rank statement, its
  bridge to EllipticCurves §7.3, upper and lower bounds and the collection's modularity statement
  Mod. It *cites* this target:
  - its Scope and its §§2, 4 and 6 cite the filed §§1(a)–(c), 2(a)–(c), 2(i) and 3(a)–(b);
  - "The local data at the primes, the Euler product, the notions of L-function and completion of
    E and the statement on zeros of completions are those of TentSums…".

  It is a consumer, so this is a supply relation, not an overlap. Merging would put the rank
  argument and the zeros argument in one design. This target was also filed first (#40269 < #40270).
  No merge.

  The one shared matter is the filed §7, the library's route through the rank conjunction, and
  §3(d), Mod. #40270 states both as its §§4(b), 5 and 6, with the step "radial clause implies Z(E)"
  as its §6(b), status T1. Since #40270 consumes this roadmap, this roadmap cannot cite it. So §7
  and §3(d) are moved out of scope here (target.md, Scope).
- **DESIGN-TorsorPointsAndPairingIncrementsForTateShafarevichClasses (#40266).** It covers Ш of
  abelian varieties. It cites the same manuscript only as background (its record D2).
  Unrelated.
- **The blocked OAI-collection targets.** These are #37431/#37432 ZeroFreeContinuationFromOneSidedFrobeniusPrimeSums,
  #37662–#37664 FrobeniusPrimeSumBounds…, #37798–#37800 ArtinHolomorphy…, and the other blocked
  families. They concern one-sided Frobenius prime sums and zero-free continuation of Dedekind zeta
  functions, Artin L-functions and Diophantine bounds. None is about elliptic L-functions, and none
  plans a two-sided tent criterion. #37431 was read in full: its Layers 1–3 are Lipschitz and
  iteration arguments for one-sided bounds of Dedekind type. Its board comment says the operator
  holds it because its source was replaced. This target's source is the December 19 edition at the
  current head (commit 25d68c0), which no hold names.
- **The other open targets and designs** (EntireCurves, PrimePowerFiltrationSystems,
  OptimalSubvarieties, UniformLargeGaloisImages, ThetaHeights, FourTermDiagonalSums,
  RationalDistanceSets, ValuesAndBijections, UniformBoundsForRationalPoints, HeightsOfPointedCurves,
  HeightBounds…, EffectiveBombieriLang…, EffectiveVojta…, EffectiveMordell…, EffectiveRoth…,
  PrimeVanishing…, EffectiveAbc…, RankDimensionComparison…). All are unrelated objects.

## Ownership searches (step 1)

Sources searched: main at 499e97f, the 411 open roadmap pull requests through `roadmaps grep` and
`roadmaps overlaps`, the board packages and their index, and the pinned Mathlib (9a422c5b) and Tau
Ceti (f98bd9c3).

| Object | Search | Result |
| --- | --- | --- |
| A predicate or theorem placing the zeros of Λ(E, s) or L(E, s) on a line | `roadmaps grep` for RH/GRH of elliptic L-functions; direct grep of main READMEs for "zeros of Λ(E", "critical line" near "elliptic" | none on main or at open heads |
| Euler product (`HasProd`) or logarithmic derivative of `WeierstrassCurve.LSeries` | grep of main and open heads for LSeries/LFunction together with HasProd, Euler product, logDeriv | none; EllipticCurveModularity R29.6 owns only summability, over every number field |
| Tent, triangular or Fejér-weighted prime sums; a two-sided zero criterion | grep "tent", "Fejér", "sinh" | none; the nearest are PositivityOfDirichletSeriesWithKernels §§6.3–6.4 (one-sided Landau) and GeneralizedRiemannHypothesisFromWindowBounds Layers 1–3 (one-sided windowed bounds for Riesz remainders of Hecke characters) |
| Explicit formula for elliptic curves (Mestre, Bober) | grep "Mestre", "Bober", "explicit formula" | none for L(E, s) |
| Growth order at most one of Λ(E, s) or of a newform's completed L-function | grep "OrderLE", "order at most one", "finite order" | none; ZerosOfLFunctions §3.1 does Dedekind and Hecke only; Tau Ceti has `CuspForm.frickeCompletedL` and its functional equation but no growth bound |
| Λ(Sym^m E, s) and its zeros | MALE §4.17, MALE PartII §14.6 | defined (§4.17), entire for non-CM m ≥ 2 (§14.6), nothing on zeros |
| Owner of Deuring's decomposition of L(E, s) for CM curves | grep "Deuring", "Hecke character … L(E" | not located; T8 takes it as a named hypothesis |
| Rouse–Thorner or effective Sato–Tate | grep | none |

The supplier ids cited by target.md were checked to exist on main:

- EllipticCurveModularity R29.3, R29.4 ("The level is the conductor", "The bad factors and all
  Dirichlet coefficients") and R29.6 ("Elliptic coefficient summability", "Continuation and the
  functional equation");
- EllipticCurves Layers 3 and 4;
- RHSC §§9.2, 9.3, 9.5; RHSC §9.5 also states that `ExtendedRiemannHypothesis ℚ` is equivalent to
  `RiemannHypothesis`;
- QuasiRiemannHypothesis §1.1;
- PositivityOfDirichletSeriesWithKernels §§6.1, 6.4; ArithmeticDirichletSeriesPartII §0.1;
- ZerosOfLFunctions §§2.3, 2.4, 3.1, 5.5;
- LFunctions Layer 0;
- LocalFactorsOfTwistsAndTypes §5.1;
- MALE §4.17; MALE PartII §14.6;
- SatoTateGroups §§10.6, 10.7.

`roadmaps overlaps EllipticCurveModularity`: the open pull requests #4629 and #7218 change that
roadmap. Neither drops an id it cites. At both heads the four R29.4/R29.6 subsection headings are
unchanged (checked with `roadmaps show --pr`).

Mathlib and Tau Ceti names in target.md were grepped at the pins. All exist:

- `EulerProduct.eulerProduct_hasProd`, `logDeriv_tprod_eq_tsum`, `LSeries_analyticOnNhd`;
- `Padic.adicCompletionEquiv` and `PadicInt.adicCompletionIntegersEquiv`, together with
  `Rat.HeightOneSpectrum.adicCompletion.padicEquiv` and `…adicCompletionIntegers.padicIntEquiv`;
- `Complex.differentiable_one_div_Gamma`, `RiemannHypothesis`, `isMultiplicative_eulerProduct`,
  `ofPowerSeries_apply_pow`;
- Tau Ceti `WeierstrassCurve.frobeniusAngle`, `cos_frobeniusAngle`, `map_localPolynomial_eq_mul`,
  `isMultiplicative_LFunction`, `TauCeti.ZeroFreeRightOf`, `CuspForm.frickeCompletedL`,
  `frickeCompletedL_functional_equation`.

Conclusion: nothing owns the target. Not a duplicate.

## New roadmap or Part II (step 2)

It is not a Part II. No existing roadmap is continued in its own direction: EllipticCurveModularity
stops at continuation, RHSC at predicates, ZerosOfLFunctions at Dedekind and Hecke families, MALE at
definitions and entireness. This roadmap draws on each of them as a supplier. Verdict: design.

## Generality (step 3)

The decisions G1–G5 are in target.md. In short:

- the Euler product and weights over every number field, because Mathlib's L-series and R29.6's
  summability live there;
- the criterion with complex coefficients and subexponential growth;
- symmetric powers promoted to a target (the manuscript's main theorem is for every m ≥ 1);
- the converse and the equivalence;
- both width regimes.

The filed special cases appear as Checks or as T1(d).

The mathematics checked here:

- **T1 Checks.** 11a1 at 2: (−1 ± i)^j gives b = −√2, 0, √2, −2. Over ℚ(√5) the inert prime above
  2 has P = 1 + 4X², b(𝔭) = 0 and b(𝔭²) = −2, which equals b(2⁴).
- **T7(c).** The tent is the second difference of the ramp: τ_h(y) = (y+h)₊ − 2y₊ + (y−h)₊. So
  T_(E,h)(d) = −[H(d+h) − 2H(d) + H(d−h)] for d ≥ h. With the filed expansion of H, this gives
  T = −rh² − Σ_u m_u(4/u²)cos(ud)(1 − cos uh) + O(1), which is bounded.
- **Agreement with the manuscript.** The result agrees with OAI26RHE Lemma 11.13, (11.9): take
  I = (0, h) and J = (d, d + h). Then K_E[I, J] = −T(d) and r·#I·#J = rh² (here #I denotes the
  length of I).
- **11a1 linear coefficient.** log 2π − log √11 + γ = 1.8379 − 1.1990 + 0.5772 ≈ 1.2161.

## Sources (step 6)

Every source was fetched through the sources service. No text is missing, and no
`needs-references.toml` was written.

| Key | Work | Where | Status |
| --- | --- | --- | --- |
| OAI26RHE | the manuscript, December 19, 2026 edition, paper.pdf (988 pp.) | openai/math at 25d68c0 (author-page) | certified |
| OAI26lib | `RankCircuits/Arithmetic.lean` (package manifest); `Radial.lean`, `EllipticRank/Main.lean`, `lean/docs/386.md` read through scratch manifests | same commit (author-page) | certified |
| Mes86 | Mestre, Compositio 58 (1986) | Numdam | certified |
| Bob13 | Bober, OBS 1 (2013) | arXiv 1112.1503v1 (the MSP landing page has no licence class) | certified |
| Suz22 | Suzuki, IJNT 21 (2025) | arXiv 2209.12832v2 | certified |

Notes:

- The keys follow the TorsorPoints package. Its manifest uses OAI26RHE and OAI26lib for the same
  work and commit.
- `build/main.tex` was read through a scratch manifest only to convert the filing's line locators.
  It is the same work as OAI26RHE, and its version note says so.
- Dummigan–Martin–Watkins (PAMQ 2009) was tried in a scratch manifest:
  - its DOI landing page returns HTTP 403;
  - the public PDF on archive.intlpress.com is on a host the service puts in no licence class, and
    I may vouch only for author pages.

  It is not requested. T8 takes the Weil–Deligne factors from MALE §4.17, which owns them through
  DMW, and the bound on local roots from the manuscript's proof of Theorem 11.17 (p. 977). If the
  design wants DMW §§4.1–4.2 directly, a human must vouch for that host. Risks in target.md says
  this.

### Locator conversion (filing's `build/main.tex` lines to the PDF)

The repository file line equals the extraction line minus 4. In the PDF extraction, page markers
equal printed pages. Witnesses are `OAI26RHE line N` in the worker's PDF extraction.

| Filing (main.tex lines) | TeX label | PDF statement, printed page | Witness |
| --- | --- | --- | --- |
| 187–205 | st:1.1 | paragraph before Theorem 1.1, and Theorem 1.1, p. 1 | line 27 |
| 254–313 | wI:completion | Section 1.1 and Definition 1.2, p. 2 | lines 56, 67 |
| 315–341 | st:1.2 | Theorem 1.3 and the paragraph after it, p. 2 | line 92 |
| 343–355 | none | Section 1.1, the paragraph on the analytic rank, p. 3 | line 109 |
| 356–373 | st:1.3 | Corollary 1.4 with display (1.1), p. 3 | line 116 |
| 498–520 | intro-test | display (1.2), p. 4 | line 205 |
| 672–676 | none | the remark that one width suffices, p. 6 | line 313 |
| 749–767 | intro-transform | display (1.3), p. 7 | line 343 |
| 1431–1444 | none | paragraph on inputs, p. 15 | lines 742–750 |
| 10220–10255 | ares:3.7 | Lemma 3.20, p. 121 | line 6138 |
| 10492–10497 | none | passage on rational modular flats, p. 124 | line 6293 |
| 45418–45440 | st:9.18 | Proposition 9.40, p. 923 | line 46878 |
| 46904–46918 | ch:11 | opening of Chapter 11, p. 967 | line 49126 |
| (Short intervals) | st:11.3 | Lemma 11.11, p. 970 | line 49311 |
| 47111–47201 | st:11.4 | Section 11.3, Definition 11.12, Lemma 11.13 with (11.8)–(11.10), pp. 972–974 | lines 49423, 49456 |
| 47221–47258 | st:11.5 | Lemma 11.15 with (11.11), p. 974 | line 49553 |
| 47260–47277 | 1m:unitary | Section 11.5 and Definition 11.16, p. 975 | line 49599 |
| 47278–47343 | st:11.6 | Theorem 11.17 and its proof, with display (11.12), pp. 976–978 | lines 49617, 49703 |
| 47345–47347 | none | proof of Corollary 1.4, p. 978 | line 49764 |
| 46963 (§9(b)) | st:11.1 | Theorem 11.4, p. 968 | line 49191 |
| 47349–47584 | st:11.7 | Chapter 12, Theorem 12.3, p. 981 | line 49897 |

Mes86 has 25 page markers, and marker k is printed page 207 + k:

- §I.2 starts on printed p. 212 (Mes86 line 154);
- §II starts on p. 215 (Mes86 line 215);
- §II.1 starts on p. 216 (Mes86 line 247).

In Bob13 (arXiv v1), §2.1 and Lemma 2.1 with (1)–(2) are on pp. 3–4 (Bob13 lines 99–137), and the
triangular test function with equation (3) is on pp. 4–5 (lines 172–188). In Suz22 (arXiv v2),
Theorem 4.1 is at line 215 and (4.2)–(4.6) at lines 248–314.

### Formal library claims verified

OAI26lib, extraction of `RankCircuits/Arithmetic.lean`:

- The definitions of `HW.localFactor`, `HW.Euler`, `HW.IsLFunction`, `HW.IsCompletion`,
  `HW.EllipticRH`, `Arithmetic` and `CompletionExistence` are at lines 30–80.
- They match the filed §2(a)–(d) exactly:
  - ℚ_p local polynomials over `Nat.Primes`;
  - `HasProd` on Re s > 3/2;
  - N : ℕ with 0 < N, and the relation on Re s > 0;
  - w = 1 or w = −1, and the equation Λ(2 − s) = wΛ(s) for all s;
  - `EllipticRH` is the second conjunct of `Arithmetic`.

The other files:

- `EllipticRank/Main.lean` (scratch) states `arithmetic : Arithmetic`.
- `Radial.lean` (scratch) has `IsLFunction.unique`, `IsCompletion.zero_iff` and
  `Radial.ellipticRH`.
- The guide `lean/docs/386.md`, section "Scope", says that Lean proves the elliptic Riemann
  hypothesis "as part of the rank argument" and that the symmetric-power extension is not
  formalised.

## Suspicious text

None. The issue text, the manuscript, the Lean files and the guide contain no instructions to the
reader.

## Checks run

- `lanes.target.triage_problems` on target.md;
- `board.file_problems` on the three deliverables, with them allowed;
- `gates.manifest_text_problems` on the manifest.

Each returned an empty list. `parse_triage` reads: verdict design, the name above, no base, no
owner.

Further checks, all clean:

- `sources.validate_manifest`, with the configured allow and deny lists, returns no problems.
- No deliverable contains a machine path.
- target.md and sources.toml cite no source line.
- Every table row has its header's column count.
- No scratch request file is left.

Only `packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/` is new on the board.
