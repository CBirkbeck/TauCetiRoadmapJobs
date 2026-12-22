Verdict: design
Name: InternalWeakCurves
Base: none
Owner: none

# Internal weak curves, Part I: the rank distance and graphs over subobjects; weak curves over two length categories and a roof, with soundness and freeness; clipped degrees, sizes, tilts, specialization and small products; rebates, the grading axiom and the calculus of poles; change of label

Filed as board issue #42777. The filed text (`packages/InternalWeakCurves/filed.md`) is the
specification, and the design reads all of it. This brief gives the verdict. It binds the design
to the conventions C1–C11, the additions A1–A2 and the general target G1 below. The report
(`reports/TARGET-InternalWeakCurves.md`) records the searches and the clause-by-clause checks of
the filed mathematics.

## Scope

This is a new roadmap, Part I of a two-part family:

| Part | Roadmap | Subject (filed) | Board |
| --- | --- | --- | --- |
| I | this roadmap | the calculus of weak curves for every pair of length categories at one scale and every roof | #42777 |
| II | InternalWeakCurvesPartII | portals, the modification, the yard of a station and the curve of a station (the family's three headline terms) | #42778, available, no triage file yet |

**Why `design`.** No roadmap on main, no open roadmap pull request, no board package and neither
pinned library states weak curves. I searched for bundles with marks, reductions at internal
primes, clipped degrees, poles, specialization by reduced graphs, rebates and the grading axiom.
The searches were by mathematical object and by library file (report, "Searches"). No other open
target or design restates `RC/Square/WC`. The family's Part I goes first, so this is a design, not
a Part II. Nothing here is a merge or a duplicate:

- Every board target that names this roadmap is a supplier that lists it as a consumer, or a
  triage that records a homonym (Consumers, C9). The suppliers are HLC I–III and V, RSS I and
  RSI I. The homonyms are recorded by GLR I, GLR V and RSS V.
- *RestrictionSpacesOfStations* §§17–19 (RSS I; design #42910) states reduction data at labels and
  gauges, from another library file (`ER/QBar`). Those are a parallel structure, not these objects:
  - a gauge has a height that is a weight of HLC III §17, graded with a factor 1 + δ along every
    arrow of C;
  - a weak curve has a primitive mark, a degree obtained by clipping, an abstract arrow predicate
    on pairs (f, f′) and a grading axiom up to ≤ₐ_h.

  RSS I's triage records the same reading. The two are compared, never merged (C3).
- *VerticalFluxReduction* §4(a)–(b) (design #43217) states the same rank distance (its "travel")
  and the same dimension identity for stop and pass, from `ER/HX/Travel` and `ER/HX/Splice`. That
  is a shared calculus of one section, not a shared theory, and C4 gives it one owner.
- *RestrictionToSynchronizedIntervalsPartV* §§1–2 overlaps InternalWeakCurvesPartII (portals). Its
  C3 settles that for Part II. Nothing of it touches this part.

**What this part owns.** The four filed layers and the closing comparison section, in the filed
order. The dependencies force that order. Each layer is named by its mathematics:

- **Layer 1, rank distance, graphs and weak curves (filed §§1–5).**
  - The rank distance δ on subobjects, and stop and pass along a map (§1).
  - Graphs over a subobject (§2).
  - Weak curves over (C, H, t): bundles, marks, reductions at internal primes, products, arrows,
    legality, wealth and rewards (§3).
  - Soundness and its consequences (§4).
  - Freeness, for H with a rolling action (§5).
- **Layer 2, clipped degrees, specialization and small products (filed §§6–11).**
  - Speeds, the clipped score, the degree, the volume and the pole (§6).
  - The clip as a least Lipschitz majorant (§7, with G1).
  - Sizes (§8).
  - Tilts (§9).
  - Specialization of maps at a prime (§10).
  - Small products (§11).
- **Layer 3, rebates, grading and poles (filed §§12–18).**
  - Refunds and rebates (§12).
  - The grading axiom and its consequences (§13).
  - Splitting and additivity of degrees (§14).
  - Graphs, poles and the grading of general maps (§15).
  - The calculus of poles (§16).
  - Change of speed (§17).
  - Degrees and poles over small products (§18).
- **Layer 4, change of label (filed §§19–21).**
  - Wear, fee and shrinking (§19).
  - Damage and the change of poles (§20).
  - Pole budgets (§21).
- **Comparisons (filed §22).** The definitions of M2 that are not restated (Definitions 7.49, 7.51
  and 7.53), as filed.

**Boundaries.**

- *Imported by name and section, never restated* (Suppliers):
  - HLC I §§9–11;
  - HLC II §§1, 2(b)–(d), 6, 11, 12, 13(d);
  - HLC III §§4, 8–10, 12–17;
  - HLC V §§5, 8, 11–15;
  - RSS I §§7(a), 8, 9;
  - VFR §4(a)–(b) (C4);
  - CRLF-III §§2.1–2.2, in the Γ-reading that HLC III's brief files (its C4), with A1;
  - ConvexAnalysisAndDuality §2.3, with A2.
- *Not in this part* (as filed):
  - portals, the modification, the yard and the curve of a station (Part II);
  - any construction of a weak curve. Every statement here holds for every weak curve over every
    pair (C, H) and every roof t, with compactness, soundness, grading and freeness as hypotheses
    only.
- *Located, not restated:* `Square/Roof.lean` (RSS I's roofs) and `HX/Compact.lean` (RSI I's
  class, C5).

### Corrections and conventions (binding on the design)

- **C1, section ids.**
  - Part II cites this part by the filed numbers, with these ids, read from its issue text: §§1(b),
    3, 4, 4(a), 5, 6(c), 8(e), 10, 10(a), 10(b), 11, 12, 12(a), 12(b), 13, 19 and 19(c).
  - The design keeps §§1–22 and every filed clause letter. Recommended README ids, with the minor id
    equal to the filed number:
    - Layer 1: 1.1–1.5;
    - Layer 2: 2.6–2.11;
    - Layer 3: 3.12–3.18;
    - Layer 4: 4.19–4.21;
    - the comparisons: 5.22.
  - The Conventions say once that `§n(x)` is clause (x) of section k.n. This is the scheme of the
    family's other triages (RSS I C1, VFR C1). New clauses take the next free letter.
- **C2, citations of the sources.**
  - *The manuscripts.* Cite them by printed number and page, never by the `build/main.tex` lines
    that the filing gives. Printed pages equal page positions in both PDFs (running heads checked):
    - OAI26TSF (M2):
      - Definition 5.7, p. 75;
      - Definition 5.12 and Lemma 5.13, p. 76;
      - Lemma 5.14, p. 77;
      - §7.5.2 and Definition 7.45, p. 155;
      - §7.5.3 and Definitions 7.46–7.47, p. 156;
      - Definition 7.49, p. 157;
      - §7.5.4, p. 158;
      - Definitions 7.50–7.51, p. 159;
      - §7.5.5 and Definition 7.52, p. 160;
      - Definition 7.53, p. 161.
    - OAI26BSD (M1): §3.7.3, p. 90; Definitions 3.67–3.69, p. 91 (3.69 continues on p. 92).
  - *The formal library* (OAI26lib, commit 25d68c0). Cite it by file and declaration name, never
    by line.
    - The filed Source ranges become declaration names. Examples: `Square.Curve`,
      `Curve.Sound`, `Curve.Bundle.clip`, `Curve.Bundle.Best`, `Curve.Bundle.pole`,
      `Curve.Graded` (field `grade_mark`), `Roof.Speed`, `Roof.fast`.
    - Abbreviation as filed: RC = `lean/OAI/NumberTheory/RankCircuits`.
    - Write library names in plain type, so that the gate does not read them as pinned-library
      names.
  - *Two filed comparisons need correcting:*
    - **§10.** M2 Definition 5.12 also defines specialization by the reduced graph: on every bar of
      the reduction tower, the reduced graph is the graph of a map on the whole reduced source.
      The difference from the Lean is the following. The Lean fixes the one length B = res(bar),
      names the hot map f′ and asks red(graph f) = graph f′. M2 Lemma 5.14 derives specialization
      from integrality, as filed.
    - **§15.** The d(A) of M2 Definition 7.47 and of M1 Definition 3.68 is the degree of the whole
      source bundle, which is vol_a = d_a(⊤). So the Lean's pole is the manuscripts' formula. The
      filed sentence "the Lean uses the volume of the source" is not a difference. The difference
      is in the degree: here it is the clip of a mark, not an axiomatised degree.
  - *An optional comparison.* M2 Lemma 5.13 (p. 76; nonnegativity and subadditivity of poles) is
    the manuscript's counterpart of §§15(a) and 16(d)–(e). The design may add it to their
    comparisons.
  - Both manuscripts and the library are machine-written and unrefereed. They are comparisons and
    locators, never route inputs.
- **C3, direction of supply.**
  - *Needs lines cite only:*
    - earlier sections;
    - the supplier sections listed under Boundaries;
    - Mathlib and Tau Ceti.
  - *Never on a Needs line:*
    - Part II, or any consumer;
    - RestrictionToSynchronizedIntervals, except as C5 allows.
  - *Comparisons only:*
    - SlopesOfHermitianVectorBundles §§1.2, 1.4, 1.5 and GraphConnectivityAndFlows §4.1 (as filed;
      both on main, sections checked);
    - RSS I §§17–19, the gauges. RSS I §18(b), leak(red_p U, red_p V) ≤ active(p)·leak(U, V), is
      another instance of A1, beside §4(a) here;
    - CRLF-II §8.2 (A1);
    - the manuscripts.
  - The filed Scope sentence on Part II's §§4–6, 9–11 and 12 stays a prose pointer.
- **C4, the rank distance and the dimension identity: one owner, VerticalFluxReduction §4.**
  - *The overlap.* VFR §4(a) (design #43217, filed as #42191) defines travel(U, V) = D(U, V) +
    D(V, U) for zones and for subobjects. It states every clause of filed §1(a), and the map clause
    of §1(d). VFR §4(b) states dim(U ⊓ f⁻¹V) + dim(f(U) ⊔ V) = dim U + dim V, the first claim of
    §1(b).
  - *The owner.* VFR was filed first and is broader: it covers zones of a wire, products, sorting
    and powers. So it owns these clauses, as RestrictionToSynchronizedIntervalsPartV's C3 settles
    the portal calculus that it shares with Part II.
  - *What the design writes:*
    - δ is the name of VFR's travel on the subobjects of X;
    - §1(a) and the inequality and injective clause of §1(d) cite VFR §4(a);
    - the dimension identity of §1(b) cites VFR §4(b);
    - this part keeps the definitions of stop and pass, the remaining clauses of §1(b) (the
      inclusions, membership, the cases V = ⊥ and f = id) and §1(c), which is new and uses A1.
  - Part II cites §1(b) for stop and pass, and that id stays valid.
  - *Merge order.* VFR comes before this part. VFR and its suppliers (HLC I–III and VI,
    ExtractionOfGaussianFlags I, GlobalAndLocalRegistersPartII, CRLF-III) name InternalWeakCurves
    nowhere, so there is no cycle (report).
  - *Fallback.* Suppose VFR's README, when this design writes, does not state these clauses for
    subobjects with values in R_G. Then this part states §1(a), (b) and (d) as filed, from CRLF-III
    §2.2 and HLC III §§9(c), 12(c)–(d), 14(b). Each roadmap then names the other in a Classification
    line, and no route uses the other.
- **C5, compactness.**
  - RSI I §7(a) (design #43245) defines "C is compact" as a class with one field: full stock (HLC V
    §14(c)). The filed routes of §6(c) already use HLC V §14(c) itself.
  - Needs lines cite HLC V §14(c) for the hypothesis. The Conventions record once that "compact" is
    RSI I §7(a)'s name for exactly this class.
  - This keeps Part I off RSI I's supplier chain: RSS II–III, GlobalAndLocalRegisters I and HLC VI.
  - If the design prefers RSI I's class in its Lean statements, it may cite RSI I §7(a). RSI I then
    precedes this part, which is allowed: RSI names this roadmap only as a consumer. The design
    records the choice.
- **C6, the two additions (A1, A2).** Each was searched for by mathematical object (report).
  Clauses already stated are citations, and the rest is the addition.
  - **A1, to ContinuousRankLatticesAndFiltrationsPartIII §2.2** (filed §1, Needs).
    - *Already stated: the rank-distance clause.* It is CRLF-III §2.2(h), with values in Γ by the
      reading that HLC III's C4 files (that reading covers (h)). The hypotheses agree:
      - the filed hypothesis, val′(f(a)) − val′(f(b)) ≤ val(a) − val(b) whenever b ≤ a, applied
        to a ⊓ b ≤ a ⊔ b, gives 2.2(h)'s hypothesis val′(f(a ⊔ b)) − val′(f(a ⊓ b)) ≤ rd(a, b);
      - conversely, 2.2(h)'s hypothesis on a comparable pair is the filed one.

      So the design cites 2.2(h) for rd′(f(a), f(b)) ≤ rd(a, b).
    - *Stated only as special cases: the one-sided clause.* CRLF-II §8.2(a) states rel′(f(u), f(v))
      ≤ rel(u, v) for val-preserving maps of real continuous rank lattices. The route of
      CRLF-II §8.2(e) has the controlled form with a constant C, but only inside a route.
    - *Not stated anywhere: the product lattice.*
    - *The addition* is therefore:
      - (i) rel′(f(a), f(b)) ≤ rel(a, b) under the filed hypothesis, for isotone valuations with
        values in one linearly ordered abelian group;
      - (ii) a finite product of lattices with the sum of isotone valuations is a lattice with an
        isotone valuation, so (i) holds for several maps at once.

      The filed route is correct as written (report).
    - *Instances here:*
      - §1(c): L = L′ = Sub X × Sub Y with val = dim + dim, and (U, V) ↦ (stop, pass), which
        preserves val by §1(b);
      - the leakage bound of §4(a): val = B·dim, val′ = dim and f = red(p, ·), with B ≥ 0. The
        design may write this instance in §4(a)'s route.
    - *Fallback.* If CRLF-III does not take A1, this part states (i)–(ii) in §1 as a labelled
      general statement with its filed route. It is never stated twice.
  - **A2, after ConvexAnalysisAndDuality §2.3: the Lipschitz envelope of a set of offers on a
    pseudometric set** (filed §7, Needs).
    - *The whole statement is the addition.* It consists of clauses (1)–(5), the sign-changed form
      and the clause identifying h with infConv(f, M‖·‖). It is stated nowhere: only special cases
      or other generalities are.
      - Mathlib:
        - `LipschitzOnWith.extend_real` states existence of an extension; the formula for h is
          only in its proof;
        - `Metric.infDist`, `Metric.infDist_eq_iInf`, `Metric.infDist_zero_of_mem` and
          `Metric.lipschitz_infDist_pt` cover the offers (y, 0) on a set, with M = 1.
      - Tau Ceti:
        - `TauCeti.lipschitzWith_sInf_image` is clause (2) over ℝ;
        - `TauCeti.lscApproxAux`, `TauCeti.lscApproxAux_le_toReal_inf` and
          `TauCeti.lipschitzWith_lscApproxAux` cover the offers (y, min(f y, n)) with M = n;
        - `TauCeti.infConv`, `TauCeti.infConv_mul_norm_ne_top` and
          `TauCeti.infConv_mul_norm_eq_of_mem_subdifferential` are on normed groups and inner
          product spaces;
        - `TauCeti.cTransform` (OptimalTransport, Layer 2.1) is, for the cost M·d, the h of the
          offers (x, −φ(x)). Tau Ceti proves its Galois connection and semicontinuity, but no
          Lipschitz bound and no extremal property.
      - ConvexAnalysisAndDuality §2.3 defines infConv on vector spaces, with convexity and the
        conjugate.
    - *Host.* The host is as filed. ConvexAnalysisAndDuality's Conventions fix extended-real
      functions on real vector spaces, and say that a statement departing from them is a different
      target. So A2 is filed as a subsection after §2.3, scoped explicitly to sets with a pseudometric
      valued in a linearly ordered field. Its normed-space clause is the link to §2.3's infConv.
    - *Fallback.* If ConvexAnalysisAndDuality does not take A2, this part states it in §7 as a
      labelled general statement with the filed route. Its K = ℝ comparisons cite the declarations
      above. It is never stated twice.
  - **Consumers of the additions.** Part II cites §§1(b) and 4(a), not the additions themselves,
    so neither fallback changes an id that a consumer cites.
- **C7, the general target G1** (principle 3; see Final targets).
- **C8, two-scale residue sums (§8(e)).**
  - §8(e) speaks of HLC II's residue sums only: light sets and small types at two scales, and slim
    measures. HLC II states the one-scale facts (§§11(b), 11(d), 12(b)) and a two-scale ≤ₐ form
    of telescoping (§13(b)). Its triage records no addition request.
  - The design states §8(e) as filed, at its full generality, and labels it a statement on residue
    sums. If HLC II's README states it when the design writes, it cites HLC II instead.
  - Part II cites §8(e), so the id stays either way.
- **C9, names.**
  - The filed words are the library's: Curve, bundle, mark, clip, fast, cap, tilt, wear, fee,
    shrink, damage, budget, bump. The design may keep them. The README must not cite a library
    name as if it were a Tau Ceti or Mathlib declaration.
  - The Conventions record these homonyms once:
    - clip(X, b), the clamping of HLC IV and HLC VI, is another object;
    - mark, a rich law of HLC V §12(a), is another object;
    - rebate: the rebate of RSS I §17(b) and the rebates of PressureLawsAndTaggedPackets;
    - fee: in SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization and
      GlobalAndLocalRegisters;
    - budget: in SimultaneousArithmeticRealizationPartII, VFR §8 and RestrictionToSynchronizedIntervals;
    - bundle: SimultaneousFeasibilityOfPrices' bundles, used in GlobalAndLocalRegisters I §9;
    - volume: in RestrictionSpacesOfStationsPartV;
    - tilt: in PressureLawsAndTaggedPackets.
  - "Weak curve" here is the Lean's notion, with a primitive mark and a derived degree. M2's
    internal weak curve (Definition 7.45) axiomatises the degree instead. The README says so in
    §3, as filed.
  - Declarations of `Suggested.lean` take names that collide with no supplier name.
- **C10, statuses.**
  - §6(c) is T2. Every other section is T1, or a definition with T1 clauses, as filed.
  - T1 means the route is complete from Mathlib, the cited sections and the earlier sections. The
    filed inequalities that the Lean's tactics close are written out.
  - Triage checked every T1 route (report). The design keeps the filed routes and their written
    inequalities.
- **C11, the acceptance test.**
  - *Not statable from Mathlib alone:* every section here needs length categories, legal families,
    scales, R_G, rewards, roofs and free bars. Those come from HLC I–III, HLC V and RSS I, all
    designs not yet on main.
  - *Rule.* `Suggested.lean` imports those roadmaps' `Suggested` modules if they are on main when
    the design writes. Otherwise it records the sections as not yet statable, as RSS I's C9 does.
  - *Statable from Mathlib alone:* A1 and A2, but only if this part carries them under C6's
    fallbacks.
  - *Headline candidates*, once statable: §7 with G1, §13(b)–(e), §14, §15(a)–(b), §16(a)–(e) and
    §19(b).
  - No sorried data and no `set_option`. The library's `set_option synthInstance.maxSize` is not
    copied.

## Final targets

Each filed section is a final target at the filed generality, with its filed status, and the filed
statements are not repeated here. Locators:

- `filed §k(x)` is a section and clause of the filed text;
- library locators are files of OAI26lib at commit 25d68c0, under `RC/Square`.

Triage checked the mathematics of every clause (report, "Checks of the filed mathematics").

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | δ (C4), stop and pass, the dimension identity, the one-sided sorting for (stop, pass) (via A1), contraction under maps | definitions; T1 | `WC/Delta` |
| T2 | §2 | graphOver(f, U) and its laws | definition; T1 | `WC/GraphOver` |
| T3 | §3 | weak curves over (C, H, t): bundles, mark, red, products, arrows, legality, wealth, rewards | definitions | `WC/Base` (`Curve`) |
| T4 | §4, (a)–(c) | soundness (fifteen fields); moderation, red(⊥) = ⊥, leakage bound, closure of arrows, red of products | definition; T1 | `WC/Base` (`Curve.Sound`), `WC/Red` |
| T5 | §5 | freeness: red(p, U) a free bar of length B and mass dim U; X′_p free | definition; T1 | `WC/Free` |
| T6 | §6(a)–(c) | speeds, score, best, clip, d, vol, pole; existence of legal best families and the reward properties under compactness | definitions; (b) T1; (c) T2 | `WC/Clip` |
| T7 | §7 | the clip bounds: le_clip, mark ≤ clip, k-Lipschitz in δ, the same for d, abs(d U) ≤ k·dim U (via A2) | T1 | `WC/Clip` |
| T8 | §8(a)–(e) | sizes of clip, d, vol, pole and cap; closeness of best subobjects at fast; two-scale residue sums (C8) | T1 | `WC/Clip`, `Budget` |
| T9 | §9 | tilts and the comparison of clips, degrees and volumes | definition; T1 | `WC/Tilt` |
| T10 | §10(a)–(d) | specialization by the reduced graph; criteria; closure; surjective, injective and inverse cases | definition; T1 | `WC/Spec` |
| T11 | §11 | small products; specialization of eval, single, pi, copi, block, diag, codiag and hyperfinite sums | definitions; T1 | `WC/Pi` |
| T12 | §12(a)–(e) | refund and rebate; the four forms of the refund; Lipschitz bounds; rebate along snd | definitions; T1 | `WC/Rebate` |
| T13 | §13(a)–(e) | the grading axiom; grading of d along arrows, with rebate at fast; supermodularity; image bound | definition; T1 | `WC/Grade` |
| T14 | §14(a)–(b) | splitting along a retraction; additivity of d and vol on products | T1 | `WC/Grade` |
| T15 | §15(a)–(c) | degrees of graphs over subobjects; grading of general maps with the pole | T1 | `WC/Grade` |
| T16 | §16(a)–(e) | the calculus of poles: arrows, inverses, products, composites, pairs, copairs, sums | T1 | `WC/Pole` |
| T17 | §17(a)–(b) | change of speed: bump, comparison of degrees and poles at two speeds | definition; T1 | `WC/Reclip` |
| T18 | §18(a)–(d) | degrees and poles over small products, sums and blocks | T1 | `WC/DegreePi`, `WC/PolePi` |
| T19 | §19(a)–(c) | wear, fee, shrinking; fee as rebate; degrees under shrinking; criteria | definitions; T1 | `WC/Shrink` |
| T20 | §20(a)–(c) | damage; poles under shrinking | definition; T1 | `WC/Damage` |
| T21 | §21 | pole budgets and their calculus, with shrinkings | definition; T1 | `WC/Budget`, `WC/BudgetShrink` |
| — | §22 | comparisons: M2 Definitions 7.49, 7.51, 7.53 not restated | comparison | none |

### The general statement beside the filed ones (principle 3)

- **G1, the clip is the least Lipschitz majorant of the mark.**
  - *Statement.* Let C be compact, a a bundle on (X, X′) and k a speed. Then clip(·) at speed k is
    the least function h on Sub X with these two properties:
    - h(U) ≥ mark(U) for all U;
    - abs(h(U) − h(V)) ≤ k·δ(U, V) for all U, V.

    That is, clip has both properties (§7), and every such h has clip ≤ h.
  - *Route* (T1). A2, clause (3) in its sign-changed form, for S = Sub X, d = δ (a pseudometric by
    §1(a)), K = R_G, M = k and B the graph of mark. The suprema exist and are attained at best
    subobjects (§6(c)).
  - *Status.* The filing writes this in §7's route and notes that the Lean does not state it. It is
    a final target beside §7, which stays as filed.
  - With A2 (4) it also gives this: clip = mark exactly when mark is k-Lipschitz for δ. The design
    may add that clause.

No other filed statement is a special case of a more general one that the sources support:

- §§1–2 hold for every map of a length category;
- §§3–21 hold for every pair (C, H) at G, every roof and every speed. Compactness, soundness,
  grading and freeness are hypotheses only where the routes use them;
- §8(e) is already stated for all pairs of scales (C8).

## Suppliers

**On the board, earlier in the merge order than this roadmap.**

- **HyperfiniteLengthCategories** (design #42849): §§9–11 (legal families).
- **HyperfiniteLengthCategoriesPartII** (design #42868):
  - §1: ≺_g, ≤ₐ_g, =ₐ_g;
  - §2(b)–(d): scales, moderate, tiny;
  - §6: R_G, val, res;
  - §11(b), (d): residue integrals;
  - §12, §12(b): light sets, small types, residue sums;
  - §13(d): telescoping.
- **HyperfiniteLengthCategoriesPartIII** (design #42875):
  - §4: length categories at G;
  - §8: leakage;
  - §9(c): dim, D, the modular law;
  - §10(b): binary products;
  - §12(a)–(d): maps, images, preimages, rank–nullity, D(f(U), V) = D(U, f⁻¹V);
  - §13: injective and surjective maps;
  - §14(b): leakage of subobjects and its contraction;
  - §§15–17: hyperfinite products, sums, joins and weights;
  - its C4, the Γ-reading of CRLF-III.
- **HyperfiniteLengthCategoriesPartV** (design #42890):
  - §5: rewards, two-way, global;
  - §8(b): the arithmetic of rewards;
  - §11(a): petit families, kernels;
  - §12: rich families;
  - §13(a), (c), (d): minted families, legal maximisers, the maximum is a reward;
  - §14, §14(c): wealth, full stock;
  - §15(b): two-way dim and leakage.

  Its triage lists this roadmap with exactly these ids.
- **RestrictionSpacesOfStations** (RSS I, design #42910): §7(a) (roofs), §8 (rolling actions), §9
  (free bars). Its triage lists this roadmap as a consumer.
- **VerticalFluxReduction** (design #43217): §4(a)–(b) (C4).
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443; `merge-order/ORDER.txt`
  line 7): §§2.1, 2.2(a), (b), (h), in the Γ-reading. A1 is filed there (C6).
- Transitively, before all of these: NonstandardExtensionsAndTransfer and ValuationsOfOrderedFields
  (HLC I–II); PressureLawsAndTaggedPackets (open pull request #7656, line 62),
  PressureLawsAndTaggedPacketsPartV and SimultaneousArithmeticRealizationPartII (RSS I); and
  ExtractionOfGaussianFlags I and GlobalAndLocalRegistersPartII (VFR I).

**On main.**

- **ConvexAnalysisAndDuality** §2.3. A2 is filed after it (C6).
- Comparisons only: SlopesOfHermitianVectorBundles (under RiemannHypothesisForDirichletLFunctions)
  §§1.2, 1.4, 1.5, and GraphConnectivityAndFlows §4.1.

**Pinned libraries** (each name checked at the pin):

- Mathlib:
  - `LipschitzOnWith.extend_real`;
  - `Metric.infDist`, `Metric.infDist_eq_iInf`, `Metric.infDist_zero_of_mem`,
    `Metric.lipschitz_infDist_pt`;
  - `Prod.instLattice`, `IsOrderedAddMonoid`, `IsStrictOrderedRing`;
  - the conditionally complete order on ℝ, for A2 (5).
- Tau Ceti:
  - `TauCeti.lipschitzWith_sInf_image`;
  - `TauCeti.lscApproxAux`, `TauCeti.lscApproxAux_le_toReal_inf`, `TauCeti.lipschitzWith_lscApproxAux`;
  - `TauCeti.infConv`, `TauCeti.infConv_mul_norm_ne_top`,
    `TauCeti.infConv_mul_norm_eq_of_mem_subdifferential`;
  - `TauCeti.cTransform`.

  All of these are comparisons for A2, or its K = ℝ clauses. Neither library has length categories,
  internal types or weak curves.

**Not suppliers.**

- RestrictionToSynchronizedIntervals I §7(a): a name only, unless the design takes C5's option.
- RSS I §§17–19 (C3).

**No cycle.**

- No board target names this roadmap except as a consumer, a homonym or a searched name: HLC I–III
  and V, RSS I, II and V, GLR I and V, RSI I, II and V, and ExtractionOfGaussianFlagsPartV
  (report). None of VFR, ExtractionOfGaussianFlags I, GlobalAndLocalRegistersPartII, HLC VI,
  NonstandardExtensionsAndTransfer, ValuationsOfOrderedFields, PL-V, SAR-II or CRLF-III names it
  at all.
- `merge-order/ORDER.txt` does not list the designs yet.
- This roadmap goes after all of the suppliers above, and before Part II.

## Consumers

- **InternalWeakCurvesPartII** (#42778, available). It cites §§1(b), 3, 4, 4(a), 5, 6(c), 8(e), 10,
  10(a), 10(b), 11, 12, 12(a), 12(b), 13, 19 and 19(c). Every id it cites exists in the filed text.
- No other board target or open roadmap pull request cites this part by section. The filing's "other
  roadmaps of the family" are not yet filed.
- **Through Part II**, the family's end goals that the filing names:
  - TateShafarevichFiniteness (on main);
  - RankAndOrderOfVanishing (open pull request, `merge-order/ORDER.txt` line 61);
  - ZerosOfEllipticLFunctions (open pull request, line 560).

  None of these cites this part directly.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (M2) | Definition 5.7 (p. 75); Definition 5.12, Lemma 5.13 (p. 76); Lemma 5.14 (p. 77); §7.5.2, Definition 7.45 (p. 155); §7.5.3, Definitions 7.46–7.47 (p. 156); Definition 7.49 (p. 157); §7.5.4 (p. 158); Definitions 7.50–7.51 (p. 159); §7.5.5, Definition 7.52 (p. 160); Definition 7.53 (p. 161) | `paper.pdf` in the authors' repository openai/math at commit 25d68c0; Apache-2.0; author-page, certified |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, same release (M1) | §3.7.3 (p. 90); Definitions 3.67–3.69 (p. 91) | same repository and commit; author-page, certified |
| OAI26lib | OpenAI, the formal library of the same repository, `lean/OAI` | `RC/Square/WC/{Delta, GraphOver, Base, Red, Free, Clip, Tilt, Spec, Pi, Rebate, Grade, Pole, Reclip, DegreePi, PolePi, Shrink, Damage, Budget, BudgetShrink}`, `RC/Square/Budget`; located: `RC/Square/Roof`, `RC/HX/Compact` | same repository and commit; Apache-2.0; author-page, certified; read as text, nothing built |

- The keys and files are those of the family's other manifests. All three are recorded in
  `packages/InternalWeakCurves/sources.toml`, which checks with no problems.
- No book or paper is cited, as filed. The additions and routes are written here.
- No text is missing, so there is no `needs-references.toml`.

## Risks

- **R1, suppliers not yet on main.** Every section needs HLC I–III, HLC V and RSS I. These are open
  designs, and RSS I waits on PressureLawsAndTaggedPackets (open pull request), PL-V and SAR-II.
  Until they merge, `Suggested.lean` cannot state any length-category statement (C11), and the
  design cites their ids from their filed texts and briefs. It rechecks every id at the supplier's
  README when it writes.
- **R2, the additions.** CRLF-III or ConvexAnalysisAndDuality may decline A1 or A2. CAD's
  Conventions make A2 a departure there. The fallbacks of C6 put the statements in §§1 and 7 here,
  once each. The Γ-reading of CRLF-III that §1 relies on is HLC III's C4. If that reading is not
  taken, HLC III's fallback states the clauses, and §1 cites them there.
- **R3, the VFR overlap.** If VFR's design drops or narrows §4, or VFR is ordered after this part,
  C4's fallback applies. That needs one Classification line in each roadmap, and no route changes.
- **R4, a machine-written, unrefereed source.** The filing says that every Lean statement here has
  a closed term. Triage read six of the restated files at the commit, and they contain no `sorry`
  and no axiom. Nothing was built. The roadmap's routes are written here, and triage checked them
  by hand (report). §6(c) is T2: its route names the Lean's steps through HLC V §§8, 11, 13–15
  rather than writing every inequality.
- **R5, names.** Many filed words collide with other roadmaps of the family (C9). A careless README
  or `Suggested.lean` could cite the wrong object.
- No foundation lies far above the library beyond the family's own framework (HLC, RSS), and every
  source is legally readable.
