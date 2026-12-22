# TARGET-InternalWeakCurves: triage report

Verdict: **design**, roadmap **InternalWeakCurves** (Part I of a two-part family; Part II is
board target #42778). The brief is `packages/InternalWeakCurves/target.md`, and this report records
what I searched, what I found and why.

## Inputs read

- **The filing.** `packages/InternalWeakCurves/filed.md`, read whole: §§1–22, "Why it matters",
  "Known sources", the licence field.
- **The family's filed texts and briefs on the board**, for the supplier sections the filing cites:
  - HyperfiniteLengthCategories (HLC) I, II, III, V;
  - RestrictionSpacesOfStations (RSS) I;
  - RestrictionToSynchronizedIntervals (RSI) I;
  - VerticalFluxReduction (VFR) I.
- **The briefs of the targets that name this roadmap:**
  - HLC I, II, III, V;
  - RSS I, II, V;
  - RSI I, II, V;
  - GlobalAndLocalRegisters (GLR) I, V;
  - ExtractionOfGaussianFlagsPartV.
- **The issue text of InternalWeakCurvesPartII (#42778)**, read as data for the Part I ids it
  cites.
- **Open roadmap pull requests, at their heads (`roadmaps show`):**
  - ContinuousRankLatticesAndFiltrationsPartIII (CRLF-III, #7443): Conventions and §§2.1–2.3, 6.1;
  - ContinuousRankLatticesAndFiltrationsPartII (CRLF-II, #7002): §8.2.
- **Main:**
  - ConvexAnalysisAndDuality: Conventions and §2.3;
  - OptimalTransport: the README's c-transform entries;
  - SlopesOfHermitianVectorBundles §§1.2, 1.4, 1.5 (headings);
  - GraphConnectivityAndFlows §4.1 (heading).
- **The pinned libraries.** Mathlib and Tau Ceti, for every declaration the filing names and for the
  searches below.
- **The sources.** OAI26TSF (M2), OAI26BSD (M1), and six files of OAI26lib at commit 25d68c0,
  fetched through the sources service (see "Sources").

No text read contained an instruction addressed to me. The filing and the Part II issue are
mathematics and locators only.

## Searches

### Is it planned already? (duplicate check)

- **`roadmaps grep`** on main and the 435 open pull request heads, for:
  - `weak curve|InternalWeakCurves|clipped degree|grading axiom`. The only hits are
    BirmanHildenTheory's "weak curve lifting property", another notion;
  - `McShane|Pasch|Lipschitz (extension|envelope|regulari[sz]ation|majorant|minorant)|largest
    .{0,20}Lipschitz|least .{0,20}Lipschitz|Hopf.Lax|extend_real|lipschitzWith_sInf_image`, with
    a second, narrower pattern for extremal Lipschitz envelopes. The hits are uses of Mathlib's
    `LipschitzOnWith.extend_real` (FunctionSpacesOnDomainsAndBoundaries, NilmanifoldsAndNilsequences,
    InjectiveMetricSpacesAndTightSpans) and the Hopf–Lax formula of HamiltonJacobiAndConservationLaws
    on finite-dimensional spaces. None states an envelope of offers on a pseudometric set or its
    extremal property;
  - `Arens|Lipschitz.free|c-transform|d-transform|infimal convolution` (READMEs on main). Only
    ConvexAnalysisAndDuality §2.3 and unrelated "Arens products";
  - `product (lattice|of (the )?lattices)|val_1 \+|sum of (the )?valuations|relative rank`. This
    found CRLF-II §8.2 (see A1) and nothing on product valuations.
- **Board packages.**
  - I grepped every `filed.md` and `target.md` for "weak curve", "clipped degree", "clip(",
    "pole(f)", "pole of a map", "specializ", "reduced graph", "D(U, V) + D(V, U)" and
    "InternalWeakCurves". I read each family hit in context with a regex helper.
  - **Results:**
    - clip(X, b) in HLC IV and HLC VI is the clamping of flags and points, another object;
    - ObstructionToMixing's and SimultaneousNearMinimizers' clip are other objects;
    - RSI I's "proximal point" is a squared-distance minimiser on the flag arena, not a mark
      clipped along δ;
    - RSS II, V and VI mention M2 Theorem 16.10 ("degree and specialization rules") as a
      comparison only;
    - "D(U, V) + D(V, U)" occurs in VFR §4(a) (travel), GLR V (a Lipschitz bound in its amounts,
      a gauge clause) and RSI I §7(a) (detectability). Only VFR defines it as an object; see C4.
- **Pinned libraries.**
  - Mathlib has no length categories, internal types or weak curves.
  - Tau Ceti has none either. Its "gauge" files are gauge equivalences in topology, as GLR V's
    brief notes.

Result: no owner. The verdict is not `duplicate`.

### Consolidation with open targets and designs

I compared the filing by mathematical object with every open target and design on the board list.
Only these touch it:

- **InternalWeakCurvesPartII (#42778).** This is the family's Part II: portals, the modification,
  the yard and the curve of a station. It cites Part I §§1(b), 3, 4, 4(a), 5, 6(c), 8(e), 10,
  10(a), 10(b), 11, 12, 12(a), 12(b), 13, 19 and 19(c), read from its issue text. Each of these
  ids exists in the filed text. It is a consumer, not an overlap.
- **RSS I §§17–19, the gauges** (`ER/QBar/{Base, Reduction, Rebate, Flat}`).
  - The parallel is real: reduction data at labels with dim red = D·dim U, monotone red, the
    leakage bound, red of products, and a grading with a rebate sum over labels.
  - The objects differ:
    - a gauge's height is a weight of HLC III §17, with a 1 + δ factor and a Lipschitz bound
      assumed;
    - the reductions belong to one cold category for all arrows of C;
    - a weak curve has a primitive mark, an abstract arrow predicate on pairs (f, f′) with hot
      maps, a degree defined by clipping, and a grading axiom up to ≤ₐ_h.
  - No statement of one is a statement of the other.
  - RSS I's brief records the same ("InternalWeakCurves I–II restate the library's `RC/Square/WC`
    … other objects") and lists this part as a consumer of §§7(a), 8, 9 only.
  - RSS I §18(b) and filed §4(a) here are both instances of A1 (brief C3).
- **VFR I §4(a)–(b)** (design #43217, filed as #42191).
  - travel(U, V) = D(U, V) + D(V, U) for zones and cuts. Each clause of filed §1(a) is there:
    nonnegativity, symmetry, zero iff equal, value at ⊥, the two formulas, the triangle
    inequality, sorting, products, maps with equality for injective maps.
  - The splice identity dim(U ⊓ f⁻¹V) + dim(f(U) ⊔ V) = dim U + dim V is the first claim of §1(b).
  - Both come from other library files (`ER/HX/Travel`, `ER/HX/Splice`), on the same objects at the
    same generality (subobjects of an object of a length category at G).
  - This shares one section's calculus, not a theory, so it is no merge. The brief's C4 makes VFR
    the owner, because it was filed first and is broader. It follows the precedent of RSI V's C3,
    which settles the portal calculus that Part II shares with RSI V.
  - VFR's brief, its filed text, and the files of its suppliers (ExtractionOfGaussianFlags I,
    GlobalAndLocalRegistersPartII, HLC VI, CRLF-III) contain the string "InternalWeakCurves" zero
    times, so VFR → IWC is not a cycle.
- **RSI I §7(a), the compact class** (one field: full stock, HLC V §14(c)). IWC needs only that
  predicate, and the filed route of §6(c) cites HLC V §14(c) itself. Brief C5 keeps RSI I off the
  Needs lines, which spares Part I the RSI I chain (RSS II–III, GLR I, HLC VI). The design may
  still cite RSI I.
- **RSI V's C3** concerns Part II (portals) only.
- **GLR V's brief** says that this roadmap "works with an arbitrary pair of length categories and a
  gauge as hypotheses". Part I has no gauge, so the sentence describes Part II at most. It is
  harmless and needs no change here.

No open target or design plans the same theory, so the verdict is not `merge-into`.

### New roadmap or Part II?

This is the first part of its own family. Part II (#42778) builds on it. No existing roadmap is
continued in the same direction, so the verdict is `design`, with Base none.

### The two requested additions

#### A1, to CRLF-III §2.2: the one-sided contraction and product valuations

- **What CRLF-III states.** I read CRLF-III at the head of #7443.
  - It states (h): for monotone f with val′(f(a ⊔ b)) − val′(f(a ⊓ b)) ≤ rd(a, b) for all a, b,
    rd′(f(a), f(b)) ≤ rd(a, b).
  - The filed hypothesis (val′(f(a)) − val′(f(b)) ≤ val(a) − val(b) for b ≤ a) is equivalent to
    it:
    - one direction is the hypothesis at a ⊓ b ≤ a ⊔ b, since rd(a, b) = val(a ⊔ b) − val(a ⊓ b)
      by §2.2(a);
    - the other is (h)'s hypothesis on a comparable pair, where rd(a, b) = val(a) − val(b).
  - So the rd-clause of the addition is (h), a citation. HLC III's C4 reads (h) with values in Γ.
- **What CRLF-III lacks.** It has no one-sided (rel) clause for maps and no product of lattices with
  summed valuations. Its §6.1(b) applies (h) to val-preserving maps only.
- **Special cases elsewhere.** CRLF-II §8.2(a), read at the head of #7002, states rel′(f(u), f(v))
  ≤ rel(u, v) for monotone f between real continuous rank lattices with val′∘f = val and
  f(⊤) = ⊤. Its §8.2(e) has controlled maps with a constant C. The bound rel′ ≤ C·rel appears there
  only inside the route, and the statement is about filtrations.
- **The rest of the board and the libraries.** DimensionModulesAndDefinableSubspaces applies
  CRLF-III §2.1 to strict calculi and has no map clause. Mathlib has no lattice valuations
  (`Order/ModularLattice.lean`). Tau Ceti has only `TauCeti.IsSubmodular`, as HLC III's brief
  records.
- **The route of the addition is correct.** f(a ⊓ b) ≤ f(a) ⊓ f(b) by monotonicity. Isotony then
  gives val′(f(a) ⊓ f(b)) ≥ val′(f(a ⊓ b)). The hypothesis at a ⊓ b ≤ a closes the chain, and the
  reverse pair with §2.2(a) gives rd.
- **The product clause.** (V1) and isotony hold coordinatewise, and Mathlib's `Prod.instLattice`
  gives the lattice.
- **Instances.**
  - §1(c): stop and pass preserve val = dim + dim by §1(b).
  - §4(a): red(p, ·) with val = B·dim, an isotone valuation since B = res(bar) ≥ 0.

#### A2, after ConvexAnalysisAndDuality §2.3: the Lipschitz envelope of a set of offers

I checked each declaration the filing names at the pin, reading the statements:

- **Tau Ceti.**
  - `TauCeti.lipschitzWith_sInf_image` (`Topology/MetricSpace/Lipschitz/Basic.lean`): on a
    pseudometric space, the pointwise sInf over S of uniformly K-Lipschitz real functions, bounded
    below at each point, is K-Lipschitz. This is clause (2) over ℝ.
  - `TauCeti.lscApproxAux`, `TauCeti.lscApproxAux_le_toReal_inf` and
    `TauCeti.lipschitzWith_lscApproxAux` (`Topology/Semicontinuity/Approximation.lean`): the
    infimum of (f y ⊓ n).toReal + n·dist x y. This is (1) as h ≤ min(f, n), and (2) with constant
    n.
  - `TauCeti.infConv` (`Analysis/Convex/InfimalConvolution.lean`): the definition on an additive
    commutative group, EReal-valued.
  - `TauCeti.infConv_mul_norm_ne_top`: stated on a normed group, the inner product hypothesis
    omitted.
  - `TauCeti.infConv_mul_norm_eq_of_mem_subdifferential` (`Analysis/Convex/Subgradient/Lipschitz.lean`):
    on a real inner product space.
  - `TauCeti.cTransform` (`MeasureTheory/OptimalTransport/CTransform/Basic.lean`; OptimalTransport
    Layer 2.1 on main). The c-transform for cost M·d is h for the offers (x, −φ(x)). Tau Ceti proves
    its Galois connection, monotonicity, semicontinuity and continuity for uniformly continuous
    costs (`Regularity.lean` has only local Lipschitz bounds for convex costs on normed spaces). It
    has no Lipschitz bound for metric costs and no extremal property.
- **Mathlib.**
  - `LipschitzOnWith.extend_real` (`Topology/MetricSpace/Lipschitz.lean`) states only the existence
    of an extension. The infimum formula is inside its proof.
  - `Metric.infDist_eq_iInf`, `Metric.infDist_zero_of_mem` and `Metric.lipschitz_infDist_pt`
    (`Topology/MetricSpace/HausdorffDistance.lean`) are the offers (y, 0) with M = 1.
- **ConvexAnalysisAndDuality §2.3** (main): `infConv` on vector spaces, with convexity and the
  conjugate. Its Conventions fix EReal functions on real vector spaces, and say that a departing
  statement "is a different target". The brief therefore files A2 as an explicitly scoped
  subsection, with an IWC fallback.

So the addition is recorded whole.

**The route of the addition** is correct, clause by clause:

- (1): the offer at x = y, as d(y, y) = 0.
- (2): the triangle inequality with M ≥ 0 makes h(x) − M·d(x, z) a lower bound at z; then exchange
  x and z.
- (3): h′(x) ≤ h′(y) + M·d(x, y) ≤ c + M·d(x, y) for each offer (y, c).
- (4): ⇒ by (2) at two offers; ⇐ since c is then a lower bound at y, and (1).
- (5): the shifted lower bound, and the completeness of ℝ.
- The sign change is immediate.
- infConv: h(x) = inf_y f(y) + M‖x − y‖. This is the EReal infimum of `TauCeti.infConv`
  whenever the real infimum exists.

### Generality (principle 3)

- **G1.** The filed §7 route notes that, by A2 (3), clip is the least k-Lipschitz function above
  the mark, and that the Lean does not state this. The brief makes it the final target G1, beside
  §7.
- **Nothing else.** The filed statements are already general: every pair (C, H), every roof and
  every speed, every map for §§1–2, and every pair of scales for §8(e).
- **No restrictions to drop.** There is no "good primes only" restriction: specialization is at
  any p ∈ primes, and rebates sum over pays ⊆ primes. These are the roof's own data (RSS I §7(a)).

## Checks of the filed mathematics

I checked every filed route by hand. Where a step is one line I give it. The design keeps the
filed inequalities written out (C10).

- **§1.**
  - (a) D(U, V) = dim U − dim(U ⊓ V) and the modular law give δ = dim(U ⊔ V) − dim(U ⊓ V) ≤ dim X.
    D = 0 iff U ≤ V (HLC III §9(c)) gives δ = 0 iff U = V.
  - (b) dim stop = dim U − D(f(U), V) by HLC III §12(d), and dim pass = dim V + D(f(U), V), which
    sum to the identity. The other clauses are membership.
  - (c) Through A1, as above. The "written out" form is the same chain.
  - (d) HLC III §14(b).
- **§2.** ⟨id, f⟩ is injective and its image of U is graphOver(f, U). The composite identity is
  membership.
- **§4.**
  - (a) dim red(⊥) = B·0 forces red(⊥) = ⊥. red(U ⊓ V) ≤ red U ⊓ red V gives D(red U, red V) ≤
    B·D(U, V).
  - (b) The filed identities ⟨f, g⟩ = inl∘f + inr∘g, etc.
  - (c) fst(U × V) = U and snd(U × V) = V give ≤, and the dimensions B(dim U + dim V) agree.
- **§5.** U = ⊤ with red(⊤) = ⊤. This is consistent with dim red U = B·dim U at t = 0 of RSS I §9.
- **§6.**
  - (a) h < G makes v(h) moderate at G (HLC II §2(c)), so res(v(h)) ∈ R_G.
  - (b) Every best V gives the same maximum.
  - (c) T2, through HLC V §§8(b), 11(a), 13(a), (c), (d), 14(c), 15(b), each read at the filed
    clause.
- **§7.** clip V ≥ mark W − kδ(V, W) ≥ clip U − kδ(U, V) for W best for U. V = ⊥ gives abs(d U) ≤
  k·dim U.
- **§8.**
  - (a) Use clip ⊥ ≥ mark ⊥ = 0, clip U ≤ max(mark V, 0) and abs(d U) ≤ res(v(h))·dim X. v(h) is
    moderate at h, and dim X is moderate at r, hence at h.
  - (d) res(v(h))·δ ≤ max(mark V, 0) − d U is moderate at r, and 1 ≺_v(r) v(h) (RSS I §7(a)) makes
    δ tiny at r.
  - (b), (c), (e) As filed.
- **§9.** The clip gap lies between the mark gaps at the two best subobjects, at equal fast rates.
  At fast, §8(d) makes both δ's tiny at r. The volume clause needs vol_a moderate at r (§8(a)).
- **§10.**
  - (a) Equal dimensions B·dim X.
  - (b) ⟨id, f⟩ with ⟨id, f′⟩ is an arrow, and red(⊤) = ⊤.
  - (c) red(graphOver(f, U)) ≤ graph f′ ⊓ (red U × ⊤) by §4(c), with equal dimensions B·dim U. The
    composite clause uses (id × g′)(graph f′) = graph(g′∘f′).
  - (d) The surjective case needs ⟨g′, f′∘g′⟩(X′_p) = graph f′.
- **§11.** As filed: x = Σ single_i(eval_i x) (HLC III §16(b)).
- **§12.**
  - (b) refund = D(red(pass), f′(red U) ⊔ red V), a smaller subobject, which gives the dimension
    forms. The last form uses dim red(pass) = B(dim V + D(f(U), V)).
  - (c) dim A − dim A′ ≤ D(A, A′), §1(c) for f and for f′, and §4(a).
  - (e) snd specializes snd (§10(b)), and §10(c).
- **§13.**
  - (a) The four clip identities and inequalities, plus §1(c) in δ form, give the bracket bound.
    mark U′ and mark V′ are moderate at h (§8(c)).
  - (c) The rebate difference is res(card pays)·B·(tiny at r), which is tiny at r. ≤ₐ_h implies
    ≤ₐ_r since r ≤ h.
- **§14.**
  - (a) stop = ⊥. dim pass = dim U + dim V gives pass ⊓ ker g = V. g(pass) = U.
  - (b) U × V = inl(U) ⊔ inr(V), with retractions fst and snd.
- **§15.**
  - (a) fst-stop at (graph f, U) is graphOver(f, U), and fst-pass is ⊤. graphOver ⊓ ker fst = ⊥.
  - (b) snd-stop at (graphOver(f, U), V) is graphOver(f, stop), and snd-pass is pass.
  - (c) d(graphOver) is moderate at r, from (a).
- **§16.**
  - (a) §14(a) for ⟨id, f⟩ with retraction fst and V = ⊥.
  - (d) §15(b) for id × g on graph f, with (id × g)(graph f) = graph(g∘f) and pole(id × g) =ₐ
    pole(g) by (c) and (a).
  - (e) Composites.
- **§17.**
  - (a) clip_l V ≤ clip_k V ≤ clip_k U + kδ(U, V). At a best V: clip_k U = mark V − kδ ≤
    clip_l V − kδ.
  - (b) The bracket comparison through §1(c). The pole clause is the first claim for ⟨id, f⟩ at
    (⊤, ⊥), with stop = ⊥ and pass = graph f, then §16(e) and §16(a).
- **§18.** Telescoping by HLC II §13(d). Partial predicates s + i with P(s) ≤ ker g.
- **§19.**
  - (b) refund(U, ⊥) = D(red U, i_p(red₀ U)) ≥ wear, since i_p(red₀ U) ≤ range i_p.
    refund(⊤, U) = dim X′_p − dim(range i_p ⊔ red U) = wear(⊤) − wear(U).
  - (c) I rederived vol − vol₀ ≤ (mark U − mark₀ U) − (mark V − mark₀ V) and the two axiom
    instances, at (⊤, U) with stop = U and pass = ⊤, and at (V, ⊥) with stop = ⊥ and pass = V.
- **§§20–21.** As filed: (a) graph f′ ⊓ (range i × range j) is a graphOver, then HLC III §12(d).
  The budget clauses follow from §§15–16, 19–20.

No error was found. Two filed comparisons were imprecise (brief C2):

- M2 Definition 5.12 also uses the reduced graph (OAI26TSF lines 3770–3772).
- M2's d(A) in Definition 7.47 is the volume of the source (OAI26TSF lines 7768–7770).

## Library check (OAI26lib, commit 25d68c0)

I read six restated files through the sources service. None contains `sorry` or `axiom`.

| File | Witness lines | Matches filed |
| --- | --- | --- |
| `WC/Base.lean` | `structure Curve` line 26; mark, red, prod, Arrow, legality, `fertile`/`warm` (wealth), `reward_mark'`, `rich_red'` lines 27–51; `class Sound` line 98, fields lines 99–130 | §§3, 4 |
| `WC/Clip.lean` | `Speed` line 26; `fast` line 31; `score` line 64; `clip`, with 0 when no maximiser exists, line 71; `d` line 76; `vol` line 80; `pole` line 83; `Best` line 91; `variable [C.Compact]` line 118; `exists_best_family` line 120; `le_clip` line 144; `clip_lip` line 177; `abs_d_le` line 192; `cap` line 228 | §§6–8 |
| `WC/Grade.lean` | `class Graded … extends W.Sound`, field `grade_mark`, lines 22–26 | §13 |
| `WC/Delta.lean` | `delta` line 35; `stop` line 79; `pass` line 81; `dim_stop_pass` line 86; `leak_stop_pass` line 99; `delta_stop_pass` line 109 | §1 |
| `WC/Spec.lean` | `structure Spec` (fields `mem`, `graph`) lines 26–29; `Spec.unique` line 31; `of_le`, `of_ge` lines 41, 45 | §10 |
| `WC/Shrink.lean` | `wear` line 34; `fee` line 37; `structure Shrink` (fields `le`, `legal_i`, `spec`, `pole_zero`, `volume`) lines 45–51 | §19 |

The library has `set_option synthInstance.maxSize 4096` (`WC/Base.lean` line 20, `WC/Grade.lean`).
`Suggested.lean` must not copy it (C11).

## Sources

All three were fetched through the sources service from the authors' repository openai/math at
commit 25d68c0. The licence is Apache-2.0 and the class author-page. All three are certified and
recorded in `packages/InternalWeakCurves/sources.toml`, and `sources check` reports 0 problems.

**OAI26TSF (M2), `paper.pdf`.** Printed pages equal page positions; the running heads were read at
lines 3705, 3756, 3804, 7657, 7705, 7754, 7801, 7848, 7898, 7946 and 7993.

| Locator | Printed page | Witness |
| --- | --- | --- |
| Definition 5.7 | p. 75 | OAI26TSF line 3709 |
| Definition 5.12 | p. 76 | line 3770 |
| Lemma 5.13 | p. 76 | line 3773 |
| Lemma 5.14 | p. 77 | line 3808 |
| §7.5.2 | p. 155 | line 7728 |
| Definition 7.45 | p. 155 | line 7729 |
| §7.5.3 | p. 156 | line 7755 |
| Definition 7.46 | p. 156 | line 7756 |
| Definition 7.47 | p. 156 | line 7768 |
| Definition 7.49 | p. 157 | line 7824 |
| §7.5.4 | p. 158 | line 7882 |
| Definition 7.50 | p. 159 | line 7901 |
| Definition 7.51 | p. 159 | line 7923 |
| §7.5.5 | p. 160 | line 7951 |
| Definition 7.52 | p. 160 | line 7955 |
| Definition 7.53 | p. 161 | line 8007 |

The filed comparisons were checked against these places:

- 7.45 axiomatises the degree, with separation d(X) ≤ d(X ∩ A) + d(pr_B X) and invariance under
  permutations and shears.
- 7.50 clips with a fixed M > 0, assuming legal maximisers.
- 7.52 adds separation with rebate.

**OAI26BSD (M1), `paper.pdf`.** Running heads at lines 4418 and 4469.

| Locator | Printed page | Witness |
| --- | --- | --- |
| §3.7.3 | p. 90 | OAI26BSD line 4436 |
| Definition 3.67 (projection deficit, and the rebate) | p. 91 | line 4484 |
| Definition 3.68 (pole: deg A − deg Γ_f) | p. 91 | line 4501 |
| Definition 3.69 (rewards) | p. 91, continuing on p. 92 | line 4510 |

**OAI26lib.** Keyed by `WC/Base.lean`; the other five files are in the table above. One key per
work: the keys and files are those of the family's other manifests (RSS I, HLC).

There are no missing texts, so I wrote no `needs-references.toml`.

## Why the verdict

- Nothing on main, in the open pull requests, on the board or in the pinned libraries states weak
  curves, clipped degrees, poles of maps between bundles, specialization by reduced graphs, or the
  grading axiom with rebates at internal primes. So the verdict is neither `duplicate` nor
  `merge-into`.
- Two pieces of the filing are owned elsewhere, and the brief routes them there:
  - the rank distance and the stop/pass dimension identity (VFR §4(a)–(b), C4);
  - the rd-clause of A1 (CRLF-III §2.2(h)).
- The two requested additions were searched and are recorded with their exact parts:
  - A1: the rel clause and the product clause;
  - A2: the whole statement.

  Each has a fallback with a single owner.
- The target is Part I of its own two-part family, so the verdict is `design`, with name
  InternalWeakCurves and Base none.
