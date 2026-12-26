# PORT-SamplingFromExpandingNets: port report

Branch `roadmap/sampling-from-expanding-nets`, head commit
`095dbb599c61c9a4935c14540adf51b0cb3d8179`, message
`SamplingFromExpandingNets: roadmap (README, Suggested.lean, metadata)`. It is one commit on
`b553dc4` (the worker's commit applying the package's two supplier additions to
SamplingAndDiscreteFourierAnalysis, §§1.3 and 2.5). It adds
`TauCetiRoadmap/SamplingFromExpandingNets/{README.md,Suggested.lean,metadata.toml}` and changes
nothing outside that folder.

## Build

`lake build TauCetiRoadmap.SamplingFromExpandingNets.Suggested`:

```
✔ [4503/4504] Built TauCetiRoadmap.SamplingFromExpandingNets.Suggested (7.1s)
Build completed successfully (4504 jobs).
```

Warnings: 0. Errors: 0. The file declares nothing, so there is no `sorry` warning either.

## Gate

```
gate SamplingFromExpandingNets: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: LogVolumesOfLabelledMatricesAndTheirModels (#7653 at 384ed7d)
```

The first gate run, before the commit, failed only on `dirty` (the three uncommitted files). The
second failed only on `dirty=1`: `.github/scripts/__pycache__/`. My own run of
`check_fingerprint_changes.py` had created that bytecode cache. I removed it, and the third run
passed.

`python3 .github/scripts/check_fingerprint_changes.py --base origin/main`:
`0 sections of 0 roadmaps change fingerprint against origin/main: 0 editorial, 0 strengthened, 0 unclassified; 0 problems with the record files.`
That is expected for a new folder.

## Draft pull request body

The results this roadmap ultimately serves are arithmetic, and each is stated given named inputs.
For elliptic curves over ℚ, every zero of the completed L-function lies on Re s = 1
(ZerosOfEllipticLFunctions), and the rank equals the order of vanishing at s = 1
(RankAndOrderOfVanishing). Abelian varieties over number fields have finite Tate–Shafarevich groups
(TateShafarevichFiniteness). In the source collection's formal development, each of the three uses
a sampling theorem. SamplingFromExpandingNetsPartII, the second part of this roadmap, proves it from
two things built here: the expanding nets and gossip, and the Fourier bound for short convolutions.
The synchrony theorem proved here serves ObstructionToMixingPartIII, through which the sampling
theorem reaches those results.

This first part works in a length category at a scale (HyperfiniteLengthCategories and its Parts
II, III, IV and VI). It states, in the collection's own form, the objects and the two contracts of
the sampling theorem: clocks, beats, rigs with lasers, solving menus, permutation nets and their
expansion, ports, and the sampling and synchrony properties. Midpoint averaging along permutations
(gossip) carries over to families of flags, together with lazy walks, telescoping at a clock,
the exact execution of midpoint programs as legal flags, and a consensus bound.

It proves three headline theorems, with every constant written out:
- *Supply.* One short-seeded expanding net (a port) yields expanding nets of every slim size,
  through a tower of tiles powered by lazy walks stopped at a uniform time. Each such net has its
  vertices mapped onto any slim type by a balanced map.
- *Synchrony.* dim f_j(U) is bounded, up to a negligible error, by the average over (a, b) ∈ [N]²
  of the dimensions of the phased sums Σ_i v(a·num(i) + b·num(i)²)∘f_i applied to U.
- *The tile inequality.* Its constants are 12 and 4,000,000.

The two classical tools behind synchrony are added to SamplingAndDiscreteFourierAnalysis as new
sections at the end of its Layers 1 and 2:
- §1.3, the discrete Fourier transform with values in an abelian group whose endomorphism is a root
  of the N-th cyclotomic polynomial;
- §2.5, the lower and upper rank bounds for convolutions with linear-map coefficients, over a field
  and over modules of finite length.

Those two classical forms are stated with `sorry` in the supplier's `Suggested.lean`. This
roadmap's own `Suggested.lean` declares nothing: none of the framework's carriers (internal types,
scales and their residue fields, length categories, flags) exists in the pinned Mathlib or Tau
Ceti. Its docstring names each headline and what it lacks.

## Roadmaps this one depends on that are still pull requests

- **LogVolumesOfLabelledMatricesAndTheirModels**, an open pull request earlier in the merge order
  (line 572, against 618 for this roadmap). Section 1.2 needs its §1.1, on balanced maps of types.
  I checked it at its head: §1.1 defines balanced maps by a bijection α ≅ β × γ with first
  coordinate f. Its (a) proves that bijections, projections, composites and products of balanced
  maps are balanced, which is exactly what 1.2(a) cites.
- **HyperfiniteLengthCategories and its Parts II, III, IV and VI** come earlier in the merge order
  (lines 526–532). They are not pull requests: each is neither on main nor in an open pull request,
  and exists only as an accepted design on the board (`packages/<Name>/design/README.md`). They
  must reach at least an open pull request before this one can merge. Every cited id resolves to a
  heading of those designs (below).

Several roadmaps in open pull requests are named but are not dependencies. None of them is on a
*Needs:* line or in a Dependencies list.
- MetricPoincareInequalities is named in the Comparison lines and its supplier subsection, as
  "compared, not applied".
- PressureLawsAndTaggedPacketsPartIV and SimultaneousFeasibilityOfPrices are named in the new
  "clock" homonym clause.
- ActivationOfProjectedProductsPartII is named in the "rig" homonym clause.
- ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are end goals in the Summary.
- SamplingFromExpandingNetsPartII is the consumer named in 1.7 and in Downstream consumers.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the Lean form: one module docstring, the
namespace and no declaration, because no headline is statable at the pins. I kept it byte for
byte. Review note N02 had asked for a 156-character docstring line to be broken; that line was
already broken in the accepted file, whose longest line is under 100 characters.

The headlines are 3.18(e) Supply, 4.21 Synchrony and 3.16(d) the tile inequality. All three need
the same missing carriers: internal types, the horizon, testable types and legal families, scales,
G.R with residue averages and the relations ≼_g and ≤ₐ_g, length categories, flags, and the
distance of flags. The import `Mathlib.Analysis.Real.Hyperreal` is not needed by a file with no
declaration. It stays because the gate refuses a file with no import line, as the
SamplingFromExpandingNetsPartII port found. There is no declaration, so the `#check @name`
comparison of elaborated types had nothing to compare, and nothing changed.

## Supplier replacements and duplication removals

None new in the port. The package had already made both, and they stand:
- **Balanced maps.** 1.2(a) cites LogVolumesOfLabelledMatricesAndTheirModels §1.1 for the
  definition and the closure laws. It keeps only what that section does not state: existence when
  |J| divides |I|, the internal forms, and the averaging laws.
- **The two classical tools.** These are the supplier additions SamplingAndDiscreteFourierAnalysis
  §§1.3 and 2.5. 4.19 and 4.20 compare with them, and their routes do not use them.

I swept main and the 515 open heads again by object, with `roadmaps grep`:

| object | result |
| --- | --- |
| expanding nets, "expands on V" | SamplingFromExpandingNetsPartII (consumer) and MetricPoincareInequalities (names this roadmap as the owner for flags) |
| gossip | the same two |
| lazy walks stopped at a uniform time | MetricPoincareInequalities (compared); IharaZetaFunction and RamanujanGraphs (scalar walks on graphs, another object) |
| tile moves and towers | RefinedTraceMethods (homonym) |
| synchrony | only SamplingFromExpandingNetsPartII |
| balanced maps | LogVolumesOfLabelledMatricesAndTheirModels (cited); LocallyAnalyticRepresentationsOfLocalGroups and AbelianSchemesAndArithmeticModuli (balanced bilinear maps, a homonym) |
| endomorphisms killed by a cyclotomic polynomial | p-adic Hodge theory and modularity roadmaps, other objects |
| operator or linear-map coefficients | MinimalRealizationsOfLinearSystems and PositiveDefiniteSequencesAndToeplitzForms (other objects, as the package found) |

Ownership against open pull requests was checked this way. No declaration of `Suggested.lean`
takes a name from another roadmap, since there is none.

## The accepted review's remarks: what I applied

These are the remarks of REV-PKG-SamplingFromExpandingNets.

| remark | what I did |
| --- | --- |
| C01 (needs that a statement uses directly) | Applied where it was still missing. 1.3 gains HyperfiniteLengthCategories 3.7 (ℤˢ and ℝˢ, used by beats and readers). 2.15 gains 1.6 (2.15(d) assumes a net expanding on V). Both changes are made on the *Needs:* line and in the Layer Dependencies list. 3.17 already had 1.6 and 2.11, which FIX-RT~2 added. |
| C02 (the hypothesis on [N] always holds) | Added after 1.7(c): "The hypothesis of (c) that [N] is small and nonempty holds for every clock: N = 2^(L·g³) ≥ 1 is moderate at G (1.1(a)), and [n] is small for moderate n (HyperfiniteLengthCategoriesPartII §4.12(a)). It is kept as the collection's form of the property." |
| N01 (section signs on the family's ids) | Not applied; a Conventions sentence now describes the form. With signs written, the section check gives 86 `UNRESOLVED: … no roadmap has that name` lines (tested on a scratch copy), and the gate counts them as section-needs failures. The bare form gives 0 findings, because the check reads a bare id after a name it does not know as a source's, not as this roadmap's own. The new sentence, under "The universe": "On the needs lines and in the Dependencies lists each of their ids stands directly after the roadmap's full name, one id per item (HyperfiniteLengthCategoriesPartII 4.12); elsewhere it carries the section sign (HyperfiniteLengthCategoriesPartII §4.12)." This is the form the SamplingFromExpandingNetsPartII port uses. |
| N02 (a long docstring line) | Already resolved in the accepted file (above). |
| N03 ("clock" as a word with other meanings) | Applied. The list opens: "a *clock* (1.1) is neither the clock of PressureLawsAndTaggedPacketsPartIV §2.2, a map ℕ → ℝ of scales, nor that of SimultaneousFeasibilityOfPrices §1.1(d), a finite type of places with weights". I checked both definitions at their open heads. |
| N04 (`sources.toml` version notes) | Not in the port's folder (the roadmap folder has no `sources.toml`); nothing to do. |

The README keeps the package's order: overview, Conventions, Layers 1–4, Downstream consumers, Scope
and ownership, Exact supplier contracts, References. No reordering was needed. No other text
changed.

## Reading as an upstream reviewer

I read the whole README once more and recomputed the Checks and the constants (table below). I
found nothing false, vacuous or unsourced beyond the review's remarks applied above. Two points
remain as notes:

- **Length of the opening overview.** It runs to 575 words, a little above the "about 500"
  suggested for a long roadmap. It states three headlines with all their hypotheses and the
  setting they need, and trimming would drop a hypothesis, so I kept it.
- **Comparison-only subsections.** Exact supplier contracts lists MetricPoincareInequalities,
  ExpanderConstructions and ConvolutionLayersAdjointsAndSpectra under `### From …` headings, each
  marked "Compared, not applied". This is the accepted package's choice, and the dependency check
  reads no UPWARD edge from them. A reviewer may prefer them out of that section; their content is
  also in the Comparison lines of the sections concerned.

## Dependency check

```
depcheck: 141 roadmaps, 708 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The baseline on the unmodified package copy gave
`depcheck: 143 roadmaps, 716 edges, 0 problem(s)`, against a different set of open heads.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LogVolumesOfLabelledMatricesAndTheirModels (#7653 at 384ed7d)
sections: 0 finding(s) against 85cdec696334 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citations

`roadmaps resolve` lists six leads, and none is a defect:
- Five are ids of the HyperfiniteLengthCategories family, at README lines 55, 103, 192, 513 and
  651: "no roadmap … on main or in an open pull request". These are the board-only designs.
- One is "SamplingAndDiscreteFourierAnalysis has no 2.5 (checked main, #6810)". §2.5 is the
  supplier addition in commit `b553dc4` of this branch, together with §1.3. Both are present at
  HEAD (`### 1.3 The transform with values in an abelian group`,
  `### 2.5 Rank bounds for convolutions with linear-map coefficients`).

No Lean name is reported missing.

I checked every family id the README cites against the designs with a script: each one is a heading
of its design, and every cited clause letter occurs in its section. The ids are:
- HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11;
- Part II 1.1, 1.2(d), 1.2(e), 2.6, 2.7, 3.8, 4.10(c), 4.12(a), 4.12(d), 4.13(e), 5.14;
- Part III 3.9, 3.12, 4.15, 4.16, 4.17, 5.18, 5.19;
- Part IV 1.2, 1.4(a), 1.4(d), 2.6, 3.8, 3.9, 3.10, 3.11;
- Part VI 3.10, 4.12, 4.13.

I also read the clauses whose headings differ from their use:
- Part VI §3.10(b) states d(X, Y)² = pair(X, X) + pair(Y, Y) − 2pair(X, Y).
- Part VI §4.12(d) states d² = Σ_i (res x_i − res y_i)²·mass(i), and d² ≤ res(b)²·dim V when the
  codes differ by at most b.
- Part VI §4.13(a) states the pseudometric and the triangle inequality, §4.13(b) mid and the CN
  inequality, and §4.13(e) its menus as finite sets of internal permutations (the homonym note).
- Part II §1.2(e) states that I is testable if and only if |I|ₕ ≼_H 1, and §4.12(a) states that
  [n] is small for moderate n.

Other citations, checked where they live:
- **MetricPoincareInequalities, at its open head.** §1.1(a), §1.3(a), §2.4, §2.5(a)–(c), §2.6(b),
  (c), (f), §2.7(b)–(d), §3.8(c)–(d), §3.9(c)(iii), §4.11(c) (which defines the balanced
  replacement product) and §4.12, and its Conventions on the Cesàro average (𝒜_1(A) = I) and on
  ordered fields.
- **ExpanderConstructions, on main.** §§2.2, 3.1, 3.2 and 4.1.
- **ConvolutionLayersAdjointsAndSpectra, on main.** §2.1.
- **SamplingAndDiscreteFourierAnalysis, at HEAD.** The Conventions (kernel e(−jk/N)), §§1.1, 1.2,
  1.3, 2.1 and 2.5, and Layer 6 (Whittaker–Shannon).
- **Homonym notes, at their open heads.** ActivationOfProjectedProductsPartII (the rig of a
  context); PressureLawsAndTaggedPacketsPartIV §2.2 and SimultaneousFeasibilityOfPrices §1.1(d)
  (clocks).
- **SamplingFromExpandingNetsPartII §4.19(b), at its head `e04776a`.** Its *Needs:* lines cite
  1.1–1.7, 2.8–2.11, 2.14, 2.15, 3.18, 4.19 and 4.20, as Downstream consumers says. Its citations
  of 2.12, 2.11(b) and 3.18(a)–(b) are homonym notes in its Conventions.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | HyperfiniteLengthCategories 3.7 | yes, accepted board design: `### 3.7 Hyper arithmetic and internal arrays` | yes: ℤˢ and ℝˢ, the domains of beats and of momenta and readers | added (review C01) |
| 1.3 | HyperfiniteLengthCategories 3.6, 4.9, 4.10; HyperfiniteLengthCategoriesPartIII 3.9, 3.12 | yes, board designs | yes | unchanged |
| 1.7 (prose) | HyperfiniteLengthCategoriesPartII §4.12(a) | yes, board design | yes: "[n] for moderate n" is small | new sentence (review C02); 1.7 already needs HyperfiniteLengthCategoriesPartII 4.12 |
| 2.15 | 1.6 (own) | — | — | added (review C01) |
| Conventions | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | defines a clock as a map ℕ → ℝ of scales | homonym note, not a need |
| Conventions | SimultaneousFeasibilityOfPrices §1.1(d) | yes, open head | defines a clock as a finite type of places with real weights | homonym note, not a need |

## Adversarial pass

The routes are the accepted package's. REV-PKG and two red-team rounds recomputed them, and I
recomputed the rows below myself.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.7(c), the new sentence on [N] | the clock's N | N = 2^(L·g³) ≥ 1, and N ≤ v(G)^k (moderate, 1.1(a)); [N] small by HyperfiniteLengthCategoriesPartII §4.12(a); nonempty because 0 ∈ [N] | the hypothesis always holds | sentence added (C02) |
| 1.3, the need for HyperfiniteLengthCategories 3.7 | beats w : ℤˢ → End(X), momenta in I →ᵢ ℝˢ | ℤˢ and ℝˢ are hyper arithmetic, §3.7 of that design | the need is direct | need added (C01) |
| 2.15(d), the need for 1.6 | "p a net expanding on V at d" | the notion is 1.6(b); the route uses variance ≤ₐ_d 100·edge ≤ 10⁶·edge | the need is direct | need added (C01) |
| 1.2, Check "Budgets" | [N], [2^q], [2^(q²)] | L·g³ ≤ L⁴ ≤ 2^L = q bits; q bits; q² bits with q² ≼ q false | tiny, tiny, not tiny | none |
| 1.3, Check "sign action" | w(a) = (−1)^a·id | N/2 = 2^(L·g³ − 1) is even, so w(N/2) = id ≠ −id unless X = 0 | excluded by the law w(N/2) = −id | none |
| 1.6, Check "identity nets" | I = Bit, F = (const_0, const_1) | variance = (0 + D + D + 0)/4 = D/2, edge = 0 | expands only if D ≺_d 1 | none |
| 1.6, Check "negligible invariant subset" | I = [M], seeds [M − 1], p(j) fixes 0 and rotates the rest by j | edge = Σ₀/(res M·res(M − 1)) ≥ Σ₀/res(M)²; variance ≤ Σ₀/res(M)² + 2(M − 1)·D/res(M)² ≤ Σ₀/res(M)² + 2D/res M; 2D/res M ≺_d 1 for D ≼_d 1 | expands | none |
| 2.8, first inequality | the route; X, Y, Z = const_0, const_(1/2), const_1 at a = 1 | a·z² ≤ (a·x² + a·z²)/2 + (a²·z² + y²)/2 gives z² ≤ x² + a·z² + y²/a; D ≤ D/4 + D + D/4, while D ≤ D/2 is false | the middle term is needed | none |
| 2.8(a), the shift step | the triangle along B | 2·gap(A, B) + 4·gap(B, B∘σ) + 4·gap(A, B) = 6·gap(A, B) + 4·gap(B, B∘σ) | holds | none |
| 2.10, Check "length must be polynomial" | f(i) = res(min(i, M))/res M, n = M | steps 1/res M ≺_d 1 (1 ≺_d res M); f(M) − f(0) = 1 | the conclusion fails for n not ≼_q 1 | none |
| 2.10(b) | a = 1/2; a ≥ 2^(−k), 1/a ≥ 1 + 2^(−j) | a^(−m) ≤ (2^m)^k; Bernoulli gives (1/a)^(2^j) ≥ 2, so 2^m ≤ (a^(−m))^(2^j); res(a^t) ≤ res(S^(−2^(−j))) ≺_d 1 | holds | none |
| 2.14, Check "sizes at n = L" | e = L·g², n = L | (L·g² + L + 3)·L ≤ 3L²g² = 3t², since L + 3 ≤ 2L·g² | moderate for a fast clock | none |
| 2.15(b), the rate | mild g, η ≺_d 1 | variance − edge/2 ≤ variance − (variance − η)/(2·10⁶) = ρ·variance + η/(2·10⁶), ρ = 1 − 1/2,000,000 | holds | none |
| 2.15, Check "a score" | S(X) = −d(X, Z) | d(mid, Z)² ≤ (x² + y²)/2 − (x − y)²/4 = ((x + y)/2)² | midpoint concave and 1-Lipschitz | none |
| 3.16, Check "computed tile" | U a point, I = Bit, p(u) the swap, x(0, 1) = 1 and x = 0 elsewhere | variance 3D/8; air 0; land D/4; swap (D/2 + D/2)/2 = D/2; turn (D + D + 0 + 0)/4 = D/2; sky 0; edge(move) = (1/2)(D/2) + (1/4)(D/2) + 0 = 3D/8; (b): 3D/2 = D/2 + D; (a): 3D/8 ≤ 35D; (c): D/2 ≤ 2D | holds | none |
| 3.16(d), constants | the route | 12·600 + 2 = 7,202; 7,202·100 = 720,200 ≤ 10⁶; 12·400 = 4,800 ≤ 2·10⁶; 64 ≤ 10⁶; 10⁶·4·edge = 4·10⁶·edge | holds | none |
| Layer 3 example, the tile inequality | the computed tile | slice prices D/2 − 100D and 0, average −49.75D, times 12 gives −597D; 4·10⁶·3D/8 = 1,500,000D | 3D/8 ≤ −597D + 1,500,000D | none |
| 3.17(a), arithmetic | V₀ ≤ 24R̄ + V₀/2 + 16Ē_s | V₀ ≤ 48R̄ + 32Ē_s; V₀ − 100Ē_s ≤ 48R̄ − 68Ē_s ≤ 48R̄; 32·10⁶·Ē ≤ 2V₀ gives 8·10⁶·Ē ≤ V₀/2 | holds | none |
| 3.18, Check "tickets fit" | k = 2^25, h₀ ≥ 2^50, 2^40·s ≤ h₀ | s·2^25 ≤ h₀/2^15; 3·2^25 + 25 = 100,663,321 < 2^27 = 134,217,728 ≤ h₀/2^23 | ≤ h₀ bits | none |
| 3.18(e), the height | h₀ = 2^50, n = 3·2^50; general n ≤ k·q⁴ | h = 2, 3h₀ ≤ 7h₀; minimality gives 2^(h−1) < n/h₀ + 1 ≤ q⁵, so h ≤ 5L, and h₀(2^h − 1) < 2n + h₀ | windows slim | none |
| 4.19(b), negative control | N = 6, u(a) = (−1)^a·id, a = 2 | Σ_(z<6) (−1)^(2z) = 6 | N must be a power of 2 | none |
| 4.19, Check N = 4 | J the right-angle rotation of ℤ² | Σ J^z = 1 + J − 1 − J = 0; Σ J^(2z) = 0; Σ J^(3z) = 1 − J − 1 + J = 0 | holds | none |
| 4.20(c) | res(T)·x ≤ res(N)·y, x ≼_d 1 | res(N)(x − y) ≤ res(M)²·x; res(M)²/res(N) = res(2^(2L·g² − L·g³)) ≺_d 1 | holds | none |
| 4.21, the phase identity | a = b = 0, n = 1, m = 2, z = 1; general | (a − 2nz)m + (b + z)m² + zn² = am + bm² + z(m − n)²; (−2)·2 + 4 + 1 = 1 = 1·(2 − 1)² | holds | none |
| Lean context | no declaration | nothing to elaborate or compare | n/a | none |

## Unresolved

- **Supplier edges invisible to the checks.** The five HyperfiniteLengthCategories suppliers have
  no folder, so the dependency check and the section check see none of their edges. I checked the
  ids by hand and by script against the accepted designs (above).
- **Section signs.** Once those suppliers exist on main or at an open head, add `§` to their ids
  on the *Needs:* lines and in the Dependencies lists, and drop the Conventions sentence that
  describes the bare form.
- **The supplier's own lists.** FIX-RT-SamplingFromExpandingNets~1 deferred two lines in
  SamplingAndDiscreteFourierAnalysis's own lists to the port, noting that `additions.json` has no
  field for them:
  - in Layer 2's Dependencies, that 2.5 uses 1.3;
  - the Mathlib names that the units cite, in the Dependencies of Layers 1–2.

  At `b553dc4` those Dependencies lists are unchanged; the units' own *Needs:* lines are complete,
  and 2.5 cites 1.3. The port brief forbids changes outside this folder, so I left them for the
  worker.

## Untrusted text

Nothing in the package, the board designs, the open heads or the two fetched library files asked
for any action. There is nothing to quote.

## Filed text

The filed text is `packages/SamplingFromExpandingNets/filed.md` (board issue 41558). Its numbering
§n is the README's section L.n, as the Conventions bullet "Numbering" says.

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope paragraph | Summary; Scope and ownership | reworded |
| What the statuses mean | Conventions, "Reading the sources"; Status lines | reworded; T1 and "definitions" carried as filed |
| Owned elsewhere; notation | Conventions ("The universe", "Standing data", "Words with other meanings"); Exact supplier contracts | reworded. The port adds the sentence on the citation form (review N01) and the "clock" homonym clause (review N03). |
| §1 | 1.1 | same |
| §2 | 1.2 | (a): cited: LogVolumesOfLabelledMatricesAndTheirModels §1.1, for the definition of balanced maps of types and their closure under bijections, projections, composites and products. That section has the same definition and laws, stated for types; 1.2(a) takes the internal forms by transfer. The existence for \|J\| dividing \|I\|, the internal forms and the averaging laws: same. (b) and (c): same. |
| §3 | 1.3 | same; the port adds HyperfiniteLengthCategories 3.7 to its needs (review C01) |
| §4 | 1.4 | same |
| §5 | 1.5 | same |
| §6 | 1.6 | same; the filed "MPI §1(a)" need is carried as a comparison with MetricPoincareInequalities §1.1(a), as the filed text says no section of that roadmap is applied |
| §7 | 1.7 | same. The filed "Route: Part II §19(b)" is the prose sentence naming SamplingFromExpandingNetsPartII §4.19(b). The port adds the sentence that the hypothesis on [N] holds for every clock (review C02); the statement is unchanged. |
| §8 | 2.8 | same |
| §9 | 2.9 | same |
| §10 | 2.10 | same |
| §11 | 2.11 | same, at any ω ∈ G.R, as the filed note on Layer 3 says |
| §12 | 2.12 | same |
| §13 | 2.13 | same |
| §14 | 2.14 | same |
| §15 | 2.15 | same; the port adds 1.6 to its needs (review C01) |
| §16 | 3.16 | same; the cloud net is written κ |
| §17 | 3.17 | (b): reworded; it states the testability of the decks and of the trails of length k over the keys, which the standing convention on averages already required. (a): same. |
| §18 | 3.18 | (d): corrected: REV-DESIGN-SamplingFromExpandingNets~2/F01. Filed: "… h ≼ L and every W_i (i ≤ h) is testable, then net_h expands on V at d". Now: "… h ≼ L, every W_i (i ≤ h) is testable and the decks of length h(k + 1) over the dice are testable, then …". (c): reworded; its hypotheses name the testable decks and windows its averages presuppose. (a), (b) and (e): same. |
| §19 | 4.19 | same; its filed SamplingAndDiscreteFourierAnalysis needs are comparisons |
| §19, the addition at SamplingAndDiscreteFourierAnalysis Layer 1 | SamplingAndDiscreteFourierAnalysis §1.3, applied in `b553dc4` | reworded, as in the package |
| §20 | 4.20 | same; its Comparison names SamplingAndDiscreteFourierAnalysis §§2.1 and 2.5 and ConvolutionLayersAdjointsAndSpectra §2.1 |
| §20, the addition at SamplingAndDiscreteFourierAnalysis Layer 2 | SamplingAndDiscreteFourierAnalysis §2.5, applied in `b553dc4` | reworded, as in the package; the filed counts of random trials are not restated |
| §21 | 4.21 | same |
| Why it matters for the library (end goal) | Summary, first two sentences | reworded. The end goals and the chain through SamplingFromExpandingNetsPartII are carried; synchrony is said to serve ObstructionToMixingPartIII. |
| Known sources | References; Locator lines | same works, cited by printed number and page and by file and declaration |

## Beyond the filed text

In the port:
- the Conventions sentence on the citation form of the HyperfiniteLengthCategories family;
- the "clock" clause of "Words with other meanings", which cites PressureLawsAndTaggedPacketsPartIV
  §2.2 and SimultaneousFeasibilityOfPrices §1.1(d);
- the sentence after 1.7(c) on the hypothesis on [N], which cites HyperfiniteLengthCategoriesPartII
  §4.12(a);
- the needs added to 1.3 and 2.15.

Carried from the accepted package:
- the citation of LogVolumesOfLabelledMatricesAndTheirModels §1.1;
- the Checks and Examples of every section;
- the homonym notes;
- the Downstream consumers list;
- the supplier units' Lean declarations and their comparisons;
- `Suggested.lean` and `metadata.toml`. `metadata.toml` has `topic = "math.CO"` and `core = true`,
  since the roadmap builds expanding permutation nets, their tower construction and rank bounds,
  which is combinatorics.

## Doubts about the filed text

None. No plain slip corrected.

On the status "proved in the collection's Lean development" (3.18(e), 4.21 and, through Part II,
1.7(a)), I opened two files of openai/math at commit 25d68c0:
- SAM/Supply.lean declares
  `theorem Port.supply [c.Fast] (port : Port c V) (vol : V.dim ≼ₐ[c.d] 1) : Supply c V`.
- SAM/Sync.lean declares `theorem synchrony (c : Clock G) (C : HX G kx) : Synchrony c C`.

Neither file contains `sorry`, `admit` or `axiom`. I did not reopen the other SAM files that the
Locator lines name. REV-PKG records reading all 29 SAM files and finding no `sorry`. The statuses
stay as filed.


Pull request: #9158 (roadmap/sampling-from-expanding-nets at 095dbb5)
