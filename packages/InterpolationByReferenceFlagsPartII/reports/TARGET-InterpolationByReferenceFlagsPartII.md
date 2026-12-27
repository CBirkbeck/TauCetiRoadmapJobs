# TARGET-InterpolationByReferenceFlagsPartII (#46158): triage report

**Verdict: `part-ii`**, name InterpolationByReferenceFlagsPartII, base InterpolationByReferenceFlags.
The entry is Part II of the eight-part family that Part I's brief fixes. It continues the family
toward the interpolation theorem and supplies Parts IV–VIII, which cite it by filed ids. It uses
nothing of Part I. No open target or design plans the same objects, and no roadmap, pull request,
package or library owns them. Binding corrections: ids "L.k = filed §k" in six layers (C1), the
suppliers' ids from their briefs and designs, SCQ IV's included (C2), P(1/2) as RankAndOrderOfVanishing
4.1 (C3), and three comparisons cited by title (C4). Three general targets: G1, robust laws and
resettable coordinates at any two scales W ≤ G; G2, grouped random activation without a bank; G3,
bare setups. No source is missing.

## 1. What was read

- The whole filed text (`packages/InterpolationByReferenceFlagsPartII/filed.md`): 18 sections with
  routes, Needs, Source lines, Relations and the Known-mathematics paragraph of §10. I compared its
  Statement field with the issue body as it stands (`gh issue view 46158 --json body`, kept with
  the job's working files): identical, line for line.
- The board's briefs and reports of the family and its suppliers: InterpolationByReferenceFlags
  (Part I), SpecializationToCommonQuotients I–IV (all four now triaged on the board's main),
  InternalWeakCurves; the accepted designs of HyperfiniteLengthCategories I, II, III, V; the packages
  RestrictionSpacesOfStations I–III, RestrictionToSynchronizedIntervals and VerticalFluxReductionPartII
  (READMEs and additions on the board's main).
- The full filed texts (read-only, as data) of the other family parts and their neighbours:
  #46008 (Part I), #46240, #46374, #46375, #46420, #46490, #46622 (Parts III–VIII), #46087, #46088
  (SCQ III, IV), #46287, #46491, #46554 (SVR II–IV), #46092, #46310, #46406 (PIF I, IV, V), #47029,
  #47367, #47419, #47576, #47618.
- NonstandardExtensionsAndTransfer at #8484 (`roadmaps show`), GraphConnectivityAndFlows,
  StandardDistributions and EntropyMethodAndProductConcentration on main.
- The eleven library files of the filed Source lines and the relevant pages of M1 (§§5–6).
- The merge order (the board's main), the package index and the open roadmap pull requests.

## 2. Consolidation (step 0)

- **Same family.** Parts III–VIII are later parts of this roadmap, filed after it. Their citations of
  this part ("Part II §…"): Part IV §§3(a), 6, 8–11, 10(b), 11(a), (b), 14, 14(a), 15, 15(a), (b),
  16(b), 16(c)(5), (6), 17, 17(a), (d), 18, 18(a), (d) and the Notation; Part V §§6(a), (a)(2), (b),
  6(c)(1), (2), 7(a), 16(c)(2), (7), 17(a) and the Notation; Part VI §6(a); Part VII §§1, 2, 4,
  6–8, 6(a), (b), 12; Part VIII §§1, 2, 6. Part III cites none. None restates a clause of this part.
  Consumers.
- **SpecializationToCommonQuotientsPartIV** (#46088): banks, masks, charge, pay, pay⁺, income,
  drifts, quiet masks, entering, matched pairs, maximisers of rewards, slopes, gates, states, runs,
  see, pot and the change of one gate. This part takes all of them as given and adds random draws of
  masks (profiles at draws), expectations and wins. Its Lean restates SQ/Book/Full.lean, which SCQ
  IV's fifteen Book files do not include. The SCQ IV brief (now on the board's main) lists this part
  as its main consumer and puts "the random masks and grouped activation" outside its scope. Not an
  overlap; supplier.
- **SpecializationToCommonQuotients** (#45914): its §1(a) "resampling" (uniform averages along a draw
  map and a write map, avg_refresh) is the uniform-law relative of 2.4's resettable coordinates: for
  g(i) = f(i, draw i), its hypothesis gives g(write(i, j)) = f(i, j), so its conclusion is the
  resettable law 2.4(a)(2) for the uniform laws. A comparison (C10), not an overlap; SCQ I is
  earlier. Its toll, penalty and mask lemma are other objects than pen.
- **PointInsertionForFlagsPartIV** (#46310) compares its choice of minimisers with this part's
  §10(a), (b) ("choose dually, by joins"). Comparison only.
- **SlopeLawsAndMaximisers** (design, finite measures on ℝ), **QuantitativeEquipartition** (finite
  uniform laws, couplings), **ActivationOfProjectedProducts** I–V (letters, charts, certificates),
  **SwitchActivationAndDetection** I–VI (switches on slots of an arithmetic model): standard or
  unrelated objects, judged from their briefs' scopes. No shared statement.
- The remaining targets and designs of the brief's list share no object with this filing, judged
  from their excerpts; no file on the board other than this package names NSA/Mix, SQ/Dice or
  SQ/Book/Full (grep over `packages/*/*.md` and `packages/*/*/*.md`).

So no merge.

## 3. Is it planned already? (step 1)

- **Main** (grep of `content/TauCetiRoadmap/*/README.md`, case-insensitive): "resettable", "robust
  law", "random activation", "light measure", "resampling penalty", "switch formula", "grouped
  random", "activation formula", "forced draw", "internal Bernoulli": no match. "Bernoulli law":
  only standard probability (21 roadmaps). "nested win": two hits, both "nested windows".
- **Open pull requests** (`roadmaps grep -i --fixed`, one phrase per call, every open head and main):
  "resettable", "robust law", "random activation", "light measure", "resampling penalty", "Dice/",
  "NSA/Mix", "free resettable", "activation probability", "sweep weight": no match. "switch
  formula": RationalTwoTorsionTwoConverse §7.1 (Kolyvagin derivatives). "Book/Full": only
  "book/fulltext" (Cremona's book URLs), no "SQ/Book". "joint evaluation": PadicMeasuresIwasawaAlgebras
  §6.1 (group rings at characters) and IntegralIwasawaTheory. "Bernoulli coordinate":
  ArithmeticStatisticsPartVII (constant-fibre laws). All homonyms.
- **Board packages** (grep, excluding this package): no other package names the library files
  restated here; "InterpolationByReferenceFlagsPartII" occurs only in the SCQ I brief and report
  (consumer, comparison), the SCQ III and IV briefs (consumer), the SlopeLawsAndMaximisers report
  (a list of neighbours) and Part I's brief (not a consumer).
- **Libraries.** Mathlib: `ProbabilityTheory.bernoulliMeasure` (`Mathlib/Probability/Distributions/Bernoulli.lean`,
  p·δ_x + (1 − p)·δ_y for p in the unit interval, measurable spaces), `MeasureTheory.Measure.pi`
  (`Mathlib/MeasureTheory/Constructions/Pi.lean`), `ProbabilityTheory.iIndepFun`
  (`Mathlib/Probability/Independence/Basic.lean`), `Finset.prod_range_div` with its additive form
  `Finset.sum_range_sub` (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`). Tau Ceti:
  `TauCeti.IsSubmodular`, `IsSubmodular.isMinOn_sup_inf`, `IsSubmodular.sub_le_sum_insert_sub`
  (`TauCeti/Order/Lattice/Submodular.lean`). All exist at the pins and are comparisons, except
  `TauCeti.IsSubmodular` (the predicate of 5.12(b)(2)) and `Finset.sum_range_sub` (6.16(a)'s route).
  Neither library has ℝˢ, R_G, internal laws, banks or setups.
- **Supplier texts.** HyperfiniteLengthCategoriesPartII 4.10–4.12 has internal measures, slim
  measures, moderate mass, residue integrals with Fubini and light sets, but not the type of light
  measures with its closure under small sums (1.1(c) is a counterpart of 4.10(c) for light sets and
  small types, as the filing says) nor the change of scale 1.2. HyperfiniteLengthCategoriesPartII
  4.13(a) is telescoping over internal subsets of a small internal type; 6.16(a) is the standard-type
  form, for every additive commutative group. NonstandardExtensionsAndTransfer 1.2's check "Finite
  sets are not enlarged" is the ultrapower form of 3.5(a).

Not a duplicate.

## 4. Suppliers: each cited section checked

Ids from the owners' briefs and designs (C2). Each was read where it stands.

| Filed citation | Owner id | Checked content |
| --- | --- | --- |
| HLC I §§6(c,f), 8(c), 9(c,d), 10(b), 13(d) | HyperfiniteLengthCategories 3.6(c), (f), 3.8(c), 4.9(c), (d), 4.10(b), 4.13(d) | internal maps, finiteness; testable; spaces, laws, plots, locality; legality on internal types; k ≤ std(n) is standard |
| HLC II §§1, 2(d), 6, 7, 8(e) | HyperfiniteLengthCategoriesPartII 1.1, 1.2(d), 2.6, 2.7, 3.8(e) | relations; scales, moderate and tiny; R_G, val, res; legal residue families, small types; extrema |
| HLC II §§10–12, 13(c) | 4.10, 4.11, 4.12, 4.13(c) | measures and their constructions (zero, sums, max(a, 0)-scaling, Dirac), slim closure (c); moderate mass (a), bounds (b), ∫ᴿ and E^R (c), approximation (d), laws and Fubini (e); light sets (a), residue sums (b); telescoping (c) |
| HLC III §§1(a), 9, 12, 14, 15, 16(d) | HyperfiniteLengthCategoriesPartIII 1.1(a), 3.9, 3.12, 3.14, 4.15, 4.16(d) | precisions; Sub, dim, modular law; maps and images; subobjects as objects, leak; products; codiagonal |
| HLC V §§8(b), 11–13, 14(c), 15(b) | HyperfiniteLengthCategoriesPartV 2.8(b), 3.11–3.13, 3.14(c), 4.15(b) | arithmetic of rewards; petit, boxed and rich families; optimisation over stocked families; full stock; rich subobjects |
| IWC I §§1(a)–(c), 6(b) | InternalWeakCurves 1.1(a)–(c), 2.6(b) (its brief, C1) | δ; stop and pass and their dimensions; submodularity of leak along a map; vol = d(⊤) |
| RSI I §§7(a), 9(b), 12(c) | RestrictionToSynchronizedIntervals 3.7(a), 3.9(b), 4.12(c) | compact = full stock; minted tuples over testable domains; stations |
| RSS I §6; RSS II §§1(c), 4(b), 7, 8(2), 16(a,b); RSS III §5(e) | RestrictionSpacesOfStations 1.6; PartII 1.1(c), 1.4(b), 2.7, 3.8(2), 3.16(a), (b); PartIII 1.5(e) | slots, μ_s, ν_s, apart; live slots; X(s); evaluations; dim V(x) = unit·res x; pages; Π_i ev(s_i, x) onto when Σ res μ ≤ res x, for G-small I of the lowest universe and pairwise apart live slots |
| SCQ I §2(g) | SpecializationToCommonQuotients 2.2(g) | wheels, still, best |
| SCQ II §§1(a), (b), (f), 2(f), 4(a)–(d), 5(a)(i), (iii), 5(b)(i) | SpecializationToCommonQuotientsPartII 1.1, 1.2, 1.6, 2.6, 4.1–4.4, 5.1(i), (iii), 5.2(i) | setups and scales; Γ; finite index types; body, read; space, sky, fixed, paid, scan, depicts; carriers (clause (8)) and Soundness; source, debt, regular, clean, enter; Tight (not used) |
| SCQ IV §§1(a)–(d), 2, 3(a), (c)(i), 5(a)–(c) | SpecializationToCommonQuotientsPartIV 1.1–1.4, 2.1, 2.2(ii), 3.1, 3.3(i), 5.1–5.3 | read in its filed text: bank laws with the last law of 1.1 (charges of fixed cuts); exchange 1.2(iv), (v); drifts and invariance 1.3; ω, σ, safe, pay⁺, 1.4(i)–(iv); rb at the head of 2.1; matched pairs 2.2(ii); maximisers 3.1; regularity from a slope bound 3.3(i); c = φ(W) 5.1; gates, runs, see, pot with its tilt law 5.2 and (i), (iii); 5.3(ii), (iii), (viii) |
| SCQ III §4(b) | SpecializationToCommonQuotientsPartIII 4.2 | Soundness proved; named only |
| RankAndOrderOfVanishing §5 (P) | 4.1, P(1/2) (C3) | as in Part I's brief C2 and the SCQ briefs; no statement here names it |
| GraphConnectivityAndFlows §4.1 | 4.1 (main) | `TauCeti.IsSubmodular` and the uncrossing of minimisers |
| RSI I §5; VFR II §12; "addition in the Needs line of SCQ I §2" | GCF Layer 4 sections on monotone minimizers (RTSI) and on tilted maximisers and invariant minimisers (VFR II, with VFR II 4.12), and SCQ I's A1, by title (C4) | comparison only; both added sections are numbered 4.5 at their pull requests |
| NonstandardExtensionsAndTransfer §2, Check | 1.2, check "Finite sets are not enlarged" (#8484) | comparison only |

Positions in the board's merge order: HLC II 528, NET 529, HLC I 530, HLC III 531, HLC V 533, RSS I
625, RSS II 636, RSS III 637, RSI I 644, VFR II 653, RankAndOrderOfVanishing 61. InternalWeakCurves
and SCQ I, II, IV are not yet in it (R1). No supplier's filing, brief, design or package cites this
roadmap as a supplier, so there is no cycle. Part I is not a supplier (every Needs line checked: no
"Part I" or "RFL I").

## 5. Lean locators

The eleven files of the filed Source lines were read at commit 25d68c0 through the sources service
(package manifest key OAI26lib on SQ/Dice/Game.lean; the others cached without the manifest).
Extraction label = file line + 4. A small script of this job printed the
declaration at each of the 140 filed `file:line` pairs: every one lands on the declaration the filing
names, for example NSA/Mix.lean:38 `light_sum`, :63 `structure Mix`, :190 `lift`, :196 `lift_approx`;
SQ/Dice/Trial.lean:25 `structure Trial`, :68 `structure Light`, :103 `coin` (robustness constant
p⁻¹ + 3), :118 `half`; SQ/Dice/Dial.lean:24 `structure Dial`, :113 `make [Fintype J]`, :121
`Dial.condition`; SQ/Book/Full.lean:21 `bridge`, :51 `joint_eval`, :70 `joint_enter`, :87
`see_full`; SQ/Dice/Game.lean:24 `structure Game`, :137 `law`, :159 `born`; SQ/Dice/Stage.lean:23
`Profile`, :137 `formula`, :153 `structure Win`, :189 `Win.regular`; SQ/Dice/Path.lean:68 `path`
(`[k.J.Small D] [Testable B]`), :139 `win_bot`, :154 `win_top`; SQ/Dice/Covariance.lean:28 `penalty`,
:113 `hot_best`, :160 `Win.cov`; SQ/Dice/Cash.lean:109 `Win.update`, :173 `initial`;
SQ/Dice/Scene.lean:30 `add` (with `steps` and `telescope` below it), :216 `switch`;
SQ/Dice/Slide.lean:111 `structure Slide`, :147 `gap`, :166 `gain`. No file contains `sorry`, `admit`
or `axiom`. Soundness enters only as a section variable (`variable [Soundness]`, with `omit` where
the filing says "without Soundness"); no file uses the carrier, Passage or the prime estimate
directly (grep for `car`, `cog`, `Passage`, `PNT`, `effective`: none), which supports G3. The roadmap
cites names, not lines (C5).

## 6. M1

M1 (OAI26BSD, certified, author-page; same manifest entry as Part I). Printed page = page position:
the running heads read 438, 439, 443 and 444 (OAI26BSD lines 21807, 21859, 22057, 22105). The filed
"l." numbers are the filer's and are not used. In my own words, the filed Relations match:
- §7.4.2 (p. 438; line 21808): at the anchor the activation probability and radius, the two target
  flags chosen with probabilities λ/(b + λ) and b/(b + λ), independent draws, a whole mask when
  inactive and a uniform shift when active (3.7's Relation); Definition 7.18 (line 21818), the global
  objective degree plus c·length less expected leakages, and responses maximising it at every
  threshold up to a g-negligible error (4.9); Definition 7.19 (line 21846), the pilot option (6.18
  says there is none here).
- p. 439 (lines 21860–21883): supermodularity because hits are disjoint, the perturbation by J⁻¹|·|²
  with piecewise linear interpolation of mesh at most 1/R (4.9), nesting of maximisers (4.10), and
  the cap at ±10M by the whole cut below and the zero cut above (4.11).
- §7.4.5, "The global cut" (p. 442; line 22043): sliding the offset distributions by one step, with
  leakage increments at most ν_i times the length of the quotient (6.18's Relation); the image
  description of U/G₊ and the pole retained as a cost (pp. 442–443; 5.14's Relation).
- "The advantage of choosing a cut after the draw" and Definition 7.21 (p. 443; lines 22063–22077):
  the allowance A(U) with the indicator at the original draw, and the claim E v(U) − A(U) ≤ E v(G₊)
  to precision T, proved for a maximising family by supermodularity of minus the allowance and
  translation invariance (5.12, 5.13).
- "Summing the allowances" (pp. 443–444; line 22098): the total allowance at most Σ p_i μ_i ν_i
  (5.15's Relation, B_a).
- "Tightening one slot" and Definition 7.22 (p. 444; lines 22110–22121): the factor s₀·p_i/(2r_i)
  = s₀α_i from equiprobable offsets (6.18), and the return C = L′ + (D0 ∩ L″) (6.17).

## 7. The filed mathematics

I re-derived the routes of the load-bearing items against the Lean; all hold.
- 2.3(c)(3): with c = 1/p + 3, c·p = 1 + 3p ≥ 1, and c·(1 − p) = 1/p + 2 − 3p ≥ 3/2 + 2 − 2 ≥ 1
  for 0 < p ≤ 2/3; mass val p + (1 − val p) = 1 needs 0 ≤ val p ≤ 1. Matches `coin`.
- 2.4(c): induction over finite subsets, a new factor e_j × u with its first coordinate and the lifts,
  and the three freeness facts `lift_free`, `lift_dial`, `dial_lift`. Matches `makeOn`/`make`.
- 3.7(a): conditioning on flip at side i (factor 1/2), freeness of push from flip, conditioning on
  push (factor 2p_i), then the knob law; the resets compose in the order knob, push, flip, which is
  the forcing. Matches `law`; at f = 1 the activation probability is p_i.
- 4.8(d): the charge at i vanishes off activity, so 3.7(b) turns it into an expectation over forced
  draws; exact. 4.9(b): the T-tiny errors of 4.8(f) are multiplied by p_i ≤ 1/3 and summed over a
  finite I; |dim Z − dim P| ≤ δ(Z, P) and leak(P, Z) ≤ δ(Z, P) give the constant |c| + w_a.
- 5.12(c)(3) and 5.13(a) use robustness of the draw to pass from an expectation bound to every draw
  (F(d) ≤ b·E F with b W-moderate): the only place where the atoms' lower bound is essential.
- 5.15(b): pot(⊤, c, ⊤) = pot(⊤, 0, ⊤) by the tilt law with debt(⊤) = 0, and 0 ≤ₐ_W pot(⊤, 0, ⊤) by
  SCQ IV 5.3(iii) at C = 0; c_k·dim space = res v(W) and val(s)·v(W) f-tiny give the bound. Matches
  `initial`.
- 6.18(d): 5.14(d) for (f, e) with s = ε·sp(v), its hypothesis being 6.18(c); 6.18(b) for
  F = pot(·, c, Z) with 6.17(b); 5.14(e) with c − e = ε·κ; 5.14(a); the c_k·ε·sp(v)·dim Z terms
  cancel. Matches `gain`.

## 8. Generality (step 3)

- **G1.** `Trial`, `Light` and `Dial` take a setup k but read only `k.W.Mod` and `z.G.R`: robust laws,
  admissibility and resettable coordinates are notions at two scales W ≤ G. Stating them so costs
  nothing (the filed routes are unchanged) and makes Layer 2 a statement about internal probability,
  not about stations. The filed clauses become the instance at (W_k, G_z).
- **G2.** `draw`, `force`, `law` and `born` never read the bank: grouped random activation needs only
  groups, sides, offset laws and parameters. The game of 3.6(a) adds a bank with apart groups.
- **G3.** As SCQ II, III and IV's briefs (G1 there): the setup's field P(1/2) has the strength of the
  Riemann hypothesis and no statement of this part uses it; the statements without Soundness hold
  for bare setups. The "given Soundness" statements keep the hypothesis; a form at one sound setup
  depends on SCQ IV's G2 and is left to the design.
- 1.1–1.2 and 6.16(a) are already general (any scale; any finite type and any additive commutative
  group). No filed statement is a special case of something a supplier states.

## 9. Suggested.lean

Nothing about ℝˢ, R_G, internal types, banks or setups is statable at the pins. 6.16(a) is: for a
`Fintype` I, an irreflexive relation prior with the telescoping identity for every additive
commutative group K and every F from the predicates on I to K, which is the Lean's `Flip.steps` at
`Finset.univ` (with `telescope`), stated over Mathlib alone (C8).

## 10. Sources and requests

OAI26BSD and OAI26lib are recorded in `packages/InterpolationByReferenceFlagsPartII/sources.toml`
(certified, author-page; authors, title, year, venue, version note and cited_for added by hand, as
the service does not write them); `sources check` reports 0 problems. No other text is needed and
`needs-references.toml` is not written.

## 11. Untrusted text

Nothing in the filed text, the issues or the fetched files asked for an action outside this job.
