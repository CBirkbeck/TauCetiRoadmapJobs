# PORT-ActivationOfProjectedProducts

Branch `roadmap/activation-of-projected-products`, head commit `e040032` (`ActivationOfProjectedProducts: roadmap (README, Suggested.lean, metadata)`), one commit on main at `333c0ed`. It adds only `TauCetiRoadmap/ActivationOfProjectedProducts/{README.md,Suggested.lean,metadata.toml}`.

- Build: `lake build TauCetiRoadmap.ActivationOfProjectedProducts.Suggested` printed `Build completed successfully (4320 jobs).` with **0 warnings**. The file has no declaration, so there is no `sorry` warning either.
- Gate: `gate ActivationOfProjectedProducts: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This roadmap is the first part of a family that serves three results the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). The chain runs through the *activation inequality*. ActivationOfProjectedProductsPartII states it, and ActivationOfProjectedProductsPartIII to ActivationOfProjectedProductsPartV prove it for every studio whose costs carry a bank arena at an embedding into ℂ_2. All of them read their signals in the calculus this roadmap builds, the *letter supply*. Over an arbitrary environment (any number field K, a scene, costs C with a kit of C, units of depth and price), the roadmap builds:
- a symbol space carrying roots and declarations defined by recursion on a level, with charts, legal declarations and sound charts;
- the mixing convexity of the cost of every kit and the stitch inequality;
- raw chart prices and the extended increment, with its neutrality under enlarging a sound chart;
- traces, bills and test values as iterated limits;
- the order calculus of bids, discounts, knowledge and liveness;
- savings and steps, with the secant bound;
- entropy at a foot, with its calculus, its invariance in disjoint sums of traces and its value at a roster of any context of the kit.

Its suppliers are PressureLawsAndTaggedPackets (tests, flows, flow laws), PressureLawsAndTaggedPacketsPartII (configurations, costs over a scene) and PressureLawsAndTaggedPacketsPartIV (clocks, reels, stations, labs, kits). Mathlib and Tau Ceti have none of these carriers at the pins, so `Suggested.lean` states no headline, and its docstring says which carriers each headline lacks.

## Roadmaps this one depends on that are still pull requests

- PressureLawsAndTaggedPackets
- PressureLawsAndTaggedPacketsPartII
- PressureLawsAndTaggedPacketsPartIV

All three are earlier than ActivationOfProjectedProducts in the merge order. Every cited section exists at their heads: PressureLawsAndTaggedPackets at 4300cfd, PartII at b8bf580, PartIV at 9924448, the same heads the package and the red-team repairs checked. The README also cites two roadmaps on main, as comparisons and not needs: ConvexAnalysisAndDuality §2.4 and EntropyAndSourceCoding §1.1. No id this README cites is dropped by an open pull request (`scratch/overlaps.md`: none).

## What changed in the port

- **README.md.** The package README was already in the upstream shape:
  - title, then the `**Summary.**` overview: end goal and chain in the first two sentences, objects, the four headline groups with their hypotheses, neighbours, guide to the layers;
  - Conventions;
  - Layers 1–5 with `### Examples` and `### Dependencies`;
  - Downstream consumers;
  - Scope and ownership;
  - Exact supplier contracts;
  - References.

  So no section moved. One edit, from the accepting review's note N02 (the only one of its three notes not yet applied). It is in 1.2(b), the capacity clause: "≤ e(pad_k)" now reads "≤ e(pad_k), the slope of the station pad_k (not the rate e(a) = e(pad_k)·D/Z of the spot a)". The review's C01 and N01 had already been applied by the red-team repairs (FIX-RT~2 N04 and FIX-RT~1 C01).
- **Suggested.lean.** Unchanged from the package. No headline is statable at the pins: every headline is about prices of a kit, and neither pinned library has scenes, costs over a scene, reels, stations, labs, kits or tests as multisets of exact and probe reads. The file:
  - states nothing and has no `set_option`, no sorry'd data and no padding;
  - imports two existing Mathlib modules (`Mathlib.NumberTheory.NumberField.Basic`, `Mathlib.Order.Filter.AtTopBot.Basic`) and no `TauCeti.*` module;
  - has a module docstring naming each headline (2.5(b); 3.7(b); 4.10(b), (d); 4.11(a)–(c), 4.15(e), 5.13(b)), the further deep results (2.3(a), (c), (d), 4.10(a), 5.12(c), 5.13, 4.15(d)) and the carriers each lacks.

  The `#check @name` comparison has nothing to compare, because there is no declaration.
- **metadata.toml.** `topic = "math.NT"` and `core = true`, the same as the family's other parts and TateShafarevichFiniteness on main. The roadmap builds number-theoretic infrastructure, so it is core.
- **What moved from the Lean to the README:** nothing. The package file already stated nothing.

## Supplier replacements and duplication removals

**None.** The sweep was by object, on main and at the heads of the open roadmap pull requests (`roadmaps grep`): extended increment, entropy at a foot, stitched tests, disjoint sums of traces, mixing convexity / s-mixtures, test values, split pads, cold scaling, rosters. Every hit outside this roadmap is a consumer that cites it:
- SimultaneousFeasibilityOfPricesPartIII cites §§2.5, 5.12 and names §4.15 as the owner of disjoint sums;
- SimultaneousFeasibilityOfPricesPartIV cites §2.3(d);
- ActivationOfProjectedProductsPartII and PartV, and SimultaneousArithmeticRealizationPartII, PartIII and PartIV cite this roadmap's sections.

Mathlib and Tau Ceti at the pins have none of the kit objects. The Mathlib names the README uses all exist at the pin, as the package's `#check` file established. `roadmaps resolve` on the ported README found no cross-roadmap citation and no Lean name missing anywhere.

One object is stated again later in the merge order: the stitching of tests. It appears in SimultaneousFeasibilityOfPrices §1.21 (head of its open pull request) and in SimultaneousFeasibilityOfPricesPartII §0.21.
- At its head, SimultaneousFeasibilityOfPrices §1.21 now says that stitching "belongs in ActivationOfProjectedProducts Layer 2", which states it in 2.3(d) for an exact second test. It then states the more general form with any second test at any ports.
- This roadmap is earlier in the order. It keeps 2.3(d), which it uses, and claims only that statement (exact second test, any type, with the stitch inequality). The more general form belongs to the later roadmaps, which cite 2.3(d) for the special case.
- Nothing here changes for it. This is for the maintainers, as the accepting review already said.

## Unresolved

- The `**Summary.**` is about 595 words, against the guide of about 500 for a long roadmap. I kept it as accepted, because every sentence carries a hypothesis or a link of the chain. A reviewer may ask for it to be shortened.
- Nothing else. The accepting review's three questions for the human reviewers stand: the scope of 4.15, which has no library counterpart; the stitching overlap above; and the licence of the machine-written sources.

## Checks run

Dependency check:

    depcheck: 134 roadmaps, 646 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
    sections: 0 finding(s) against 333c0edb2835 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Supplier citations, read at the heads named above (no section changed since the package; the table repeats the check for the needs lines):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs over (S, K) |
| 1.1, 1.2, 2.3, 3.6, 4.10, 5.12, 5.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | clocks, horizon, reels, rolls (cold price under 0 is 0), ready reels, stations, labs (law convex), kits; "the desk of a ready reel" (identity of slopes) |
| 1.2, 2.3 | PressureLawsAndTaggedPackets §§1.6, 1.7 | yes | yes | reads, tests, Can, ≤; flows, Q_c, ent_c, reveals, e |
| 2.3, 2.4, 5.12 | PressureLawsAndTaggedPackets §1.8 | yes | yes | empty, mono (t ≤ u + reveals(s)), prod, reindex, ready |
| 2.3 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Probing |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a) flow laws for every kit; (b) Probing for a kit with an estate |
| 2.3, 4.10, 5.12 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 | yes | yes | sites, core; configurations, record, goodness |
| 2.4, 3.8, 4.10, 5.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (o) order, exact(d, f) ≤ exact(e, f) for d ≤ e; (a) t ≤ reveals(s) gives 0; (c) shift invariance; (d) second and third clauses |

Ownership against open pull requests: checked by object at the heads of the open roadmap pull requests (sweep above). No notion moved down from a later roadmap.

## Adversarial pass (port)

The pass repeats the package's and the reviews' passes on the changed clause and on a sample of every layer. Values were computed with Python (`math.log`) or by hand.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2(b) capacity (edited wording) | D = 2, Z = 4, pad station of slope log 2 | bound read as the slope: ent ≤ 0.693147; read as the rate e(a): ent ≤ 0.346574, off by D/Z = ½; route of 2.5(b): e_d(res_a) = ent·D/Z ≤ 0.693147·½ = 0.346574 = e(a) | the slope reading makes the route of 2.5(b) correct | clarifying clause added |
| 1.1(ii) at c = ∅ | f constant | Ω nonempty (alphabets {0, …, n} and Pad_k nonempty), so f uses ∅ iff constant; level max ∅ = 0, the constant name | true | none |
| 1.2(ii) proper filters, s = ∅ | sound charts with roots in ∅ | a nonempty sound chart has a root (1.2(i)), so the only one is ∅; the filter is principal at {∅} | proper | none |
| 1.2(ii) finite range | f supported via sound c | f factors through read_c into a finite product of finite alphabets | finite | none |
| 2.3(c) cold scaling at w = 0 | exact Y, starts b | Q(cold, 0, 0∗Y): every read at depth 0 ≤ reveals(0), so 0 = 0·Q(cold, b, Y) | true | none |
| 2.3(d) route | w = 4, p = 3/4, d = 1.5, e = 2, starts g = 0.7, h = −1.3 | depth (3/4)(1.5/(3/4)) + (1/4)(4·2) = 3.5 = d + e; start (3/4)(0.7/(3/4)) + (1/4)(4·(−1.3)) = −0.6 = g + h | the mixture has the right depth and start | none |
| 2.4(f) | one desk, slope log 2, u = 0, d = 1, z = 3, r = e | φ(3) = 2.079442 = 0 + 3r | equality | none |
| 2.4 Check, units | D = 2, Z = 4, slope log 2 | rate 0.346574; the variant e·Z/D gives 1.386294 | true | none |
| 2.5(b) at z = −w | one declaration, w > 0 | tax (z + 2w)e(a) = w·e(a); 2.4(f) with u = −2w < d = −w = z uses its hypothesis case | true | none |
| 2.5 Check | {r}, w = 1, e = log 2 | inc = 0.693147 − 0.693147 = 0 = inc_∅; a tax of 2w·e gives −0.693147 | true | none |
| 3.6 Check, order of scales | fast(2), w = 3 | every z ≥ 9 satisfies z ≥ w²; {κ(1) ≤ κ(0)} would need κ(1) ≤ κ(0) for all large κ(1) | true | none |
| 3.6(a), dilation | r = 0 | 0κ is constant, so κ(i) → ∞ fails; the statement asks r > 0 | hypothesis needed and present | none |
| 3.7(d) homogeneity, r = 0, Check | start(s), rates log 2, log 3, d = 3 | p(0∗X) = p(X@0) = 0 = 0·p(X); p(roots(s, 3)) = 5.375278 = 3·1.791759 | true | none |
| 4.9 Check | start(s), Σe = log 2, w = 10 | bill of 0: −6.931472, which tends to −∞ | 0 is no foot | none |
| 4.9(b), s = ∅ | start(∅) | roots(∅, d) = 0; q = 0 = d·0; bill of 0 on ∅ is inc_∅ = 0, constant | 0 is a foot of start(∅), consistent with the Check (Σe > 0 there) | none |
| 4.11 Check | rates log 2, log 3 | H(sym_r) = e(r); tuple log 6 = 1.791759 = 0.693147 + 1.098612 | subadditivity sharp | none |
| 4.15(f) | τ + s versus τ ⊕ pad^m(start(s)) | rows (A_j + 0, fee_j + 0) = (A_j, fee_j); roots union; earnings earned_τ + 0 | equal | none |
| 4.15(d) | charges and savings | charge = p_(τ⊕σ)(order(A, B) + order(C, D)) = charge_τ + charge_σ by (c); new row (A + C, charge_τ + charge_σ); gains add | true | none |
| 4.15 Check, charts sharing a root | τ = start({r}), σ = start({r′}), c = d = {r, r′}, w = 1 | left −1.098612; right −0.405465 | the hypothesis on the roots of c, d is needed and present | none |
| 5.12 Check | π = (0 1), ρ = (1 2), ω(c, i) = i | act_(πρ)ω(c, 1) = 2 = act_ρ(act_π ω)(c, 1); act_π(act_ρ ω)(c, 1) = 0 | right action | none |
| 5.12(d), I = ∅ | empty family | the empty batch avoids every s; π = 1 | true | none |
| 5.13(b), empty context | c with no desk | the roster is the empty batch, vec_x constant, exact(d, vec_x) ≡ 0 is a foot of start(∅) (row above); H = 0 = ent_c(f)·D/Z, since c.Ω is a point | true | none |
| 5.13 Check | one desk, f = id, D = 2, Z = 4, e = log 2 | H = rate(d) = 0.346574 | agrees with 2.4 and 4.11 | none |

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere", notation (in "Statement or topic") | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded. The filed citations follow the suppliers' ids at their heads: PL Part I §§1(a), 2, 5(a) → PressureLawsAndTaggedPackets §§1.1, 1.6–1.8, 2.2; PL-II §§2–3 → PressureLawsAndTaggedPacketsPartII §§1.1–1.3; PL-IV §§1, 2, 3(a) → PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2, 2.3(a); ArithmeticTensorProductFormulaPartX §5 → §2.5. The family's §1–§14 are mapped to 1.1–5.14 in the numbering table |
| §1 | 1.1 | reworded (same statement) |
| §2 | 1.2 | reworded. The identity of slopes in (a) is cited from PressureLawsAndTaggedPacketsPartIV §2.2 ("the desk of a ready reel"), which states both of its clauses. The capacity clause of (b) now says that e(pad_k) is the slope of the station (wording only) |
| §3 | 2.3 | reworded, same statements. Stitching is stated on any type; the starts are named g, h; statuses as filed |
| §4 | 2.4 | same; the filed Check kept |
| §5 | 2.5 | same |
| §6 | 3.6 | same; fast(0) is said to be ⊤ |
| §7 | 3.7 | same |
| §8 | 3.8 | same |
| §9 | 4.9 | same |
| §10 | 4.10 | corrected: F02. Filed (d): "if exact(d, f) ≤ A and d > 0, f is live at 0 after the step (it becomes public)". Now: "If τ is ready for (A, B), exact(d, f) ≤ A and d > 0, then f is live at 0 after the step (it becomes public)" |
| §11 | 4.11 | same; the filed Check kept; EntropyAndSourceCoding §1.1 is a comparison |
| §12 | 5.12 | same; T2 status of (c) as filed |
| §13 | 5.13 | same; identity of rig prices T2, the rest T1 given it, as filed |
| §14 | 5.14 | reworded; item 9 also names 4.15 |
| Why it matters (end goal) | Summary, first two sentences; pull request body | carried in the README's own words: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, through ActivationOfProjectedProductsPartII–PartV |

## Beyond the filed text

All of this was already in the accepted package:
- Section 4.15 (padding and disjoint sums of traces), derived from earlier sections; OAI26TSF Theorem 8.40(3) states the simultaneous form;
- the Checks other than the two filed ones;
- the numbering table and the conventions with witnesses;
- the definition of a run in the route of 5.12(c);
- the consumer list;
- the Scope sentences owning the four facts about every kit and stitching on any type.

The port adds one thing: the clarifying clause on the slope e(pad_k) in 1.2(b), from the review's N02.

## Doubts about the filed text

- Kept from the package: the filed statuses of 2.3(b) ("T1 given (a) and (c)") and 4.10(b) ("T1") stay. The route of 2.3(b) uses only (a). The bound in the route of 4.10(b) uses the T2 clause (a). Each status line says so, and the convention on "T1 given X" keeps both statements true.
- No doubt on the mathematics: every Check recomputed above agrees with the filed statements.


Pull request: #9034 (roadmap/activation-of-projected-products at e040032)
