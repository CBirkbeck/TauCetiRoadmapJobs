Verdict: part-ii
Name: AbelianTorsorPointsPartV
Base: AbelianTorsorPoints
Owner: none

# Abelian torsor points, Part V: the parameters of the abelian case, requests on a twist with two prescribed reductions, budgets and stages of one request, and the approximation theorem

Filed as board issue #45389. The design reads the whole filed text in
`packages/AbelianTorsorPointsPartV/filed.md`. This brief records the verdict and binds the design
to the conventions C1–C9 and the general statement G1 below. The report
(`packages/AbelianTorsorPointsPartV/reports/TARGET-AbelianTorsorPointsPartV.md`) records the
searches, the checks of every cited section and of the filed Lean locators, and the consumer census.

The most important items:
- **C2, the filed TateShafarevichFiniteness citations do not exist.** The filing cites
  TateShafarevichFiniteness §4(a), §4(b) and §6(iv). The README on main has sections 1.1–3.5 only,
  and it declines the collection's ambient formulation. The notions placed there belong to
  AmbientAbelianVarieties (Part I 2.6), AmbientAbelianVarietiesPartII (5.4(b)) and
  AmbientAbelianVarietiesPartV (1.2(a), 3.10(e), 3.11(a)), as that part's triage already fixed. The
  edges and tags of "§6(iv)" are the formulas of EllipticCurveTorsorPoints 1.1(c). C2 has the table.
- **C3, two closures are owned elsewhere and are not "Part I" or "deep".**
  - The instance of BertiniTheory is SmallSectionsOnAmbientAbelianVarieties 4.12(b), not "Part I
    §16(b)". The family's Part I triage moved the Bertini layer out of Part I (its C3).
  - The class of place data is LocalDifferentsThroughEmbeddings 3.8(b). That design proves it, T1,
    as its new 3.8(g) (its G1). The filed preamble calls the collection's term "the one deep term on
    the routes". The design cites 3.8(b), closed by 3.8(g), instead.
- **G1 (new 6.15(d)), every finite set of primes.** The exceptional set S₀ of the headline can be
  taken empty: for every finite S, for all large u, Input implies Output. The route is the filed
  headline together with the growth of P (1.1(d)), since Input forces log p ≥ P.
- **C4, the action calculus is cited.** The filed "SmallSectionsOnAmbientAbelianVarieties Part III,
  conventions (i)–(iv)" are restated by no roadmap. Cite AmbientAbelianVarietiesPartV 1.1(a)–(c) and
  EllipticCurveTorsorPoints 3.7(e), as the SmallSections Part III and AmbientAbelianVarietiesPartV
  triages require.

| Part | Roadmap | Board issue | State on the board |
| --- | --- | --- | --- |
| I | AbelianTorsorPoints | DESIGN #45433 | triaged (design), available |
| II | AbelianTorsorPointsPartII | #45386 | target, submitted; no triage file on this board |
| III | AbelianTorsorPointsPartIII | #45387 | target, claimed; no triage file |
| IV | AbelianTorsorPointsPartIV | #45388 | target, claimed; no triage file |
| V | AbelianTorsorPointsPartV | #45389 | this triage |
| VI | AbelianTorsorPointsPartVI | #45390 | target, available; no triage file |

**Why `part-ii`.**
- The filing makes AbelianTorsorPoints a six-part family, and this is Part V. Part I was triaged as
  the family's base (`design`). The family keeps the filed § numbers as minor ids.
- This part assembles what Parts I–IV build. Its §13 takes the classes of Part II (the target of a
  marking, the majority kit), its §10 the class of Part III (an origin of small height), and its
  §15 closes every class of Parts I–IV by citation. Part I's packet class and its instance enter
  only through the table of §15, as class arguments of Part II's instance. The edge still runs from
  the base to this part, never back: none of Parts I–IV uses this part.
- The direction is the base's: the family exists to prove this part's headline and Part VI's.
  So this part continues the base in its own direction of supply. It is not a merge: no other part
  states parameters, requests, budgets or the approximation theorem.

**No merge, not a duplicate.** I compared the target by object with every open target and design
on the board, with main, with the open roadmap pull requests (index of 2026-12-25) and with the
pinned Mathlib and Tau Ceti. The report has the details.
- *AbelianTorsorPointsPartVI* (#45390) is the consumer. It cites this part's §1 (with (a), (b),
  (d), (e)), §3 (with (b), (c)) and §15, and it restates none of them. Its objects (arenas,
  catalogs, one Galois field for all switches) are not here.
- *EllipticCurveTorsorPointsPartIV* (design #43350) proves the elliptic approximation property of
  EllipticCurveTorsorPoints 3.13(d), for theta models over ℚ. It is the analogue, not the same
  theorem:
  - the objects differ (theta models over ℚ against ambient abelian varieties over number fields);
  - the constants differ (P = X^100 against X^(100(1+g)), frequency X^(−40) against X^60/P, switch
    height X^20·√X against X^20, hardness P^(10B) against exp(P^101));
  - neither statement implies the other.

  This part cites only EllipticCurveTorsorPoints's base parameter, `Often` and its monotonicity.
  The rest is a Compare line.
- *SmallSectionsOnAmbientAbelianVarietiesPartIV* (target #45363, no triage on this board) owns the
  sections, fees, rounding, the class of uniform bounds and the spanning interface API. This part
  takes them as stated there and restates none.
- *AmbientAbelianVarietiesPartV* (triage on the board) owns twists, killed, hard, good inertia,
  and division and grid fields. This part cites them.
- *TateShafarevichFiniteness* (main) and *TorsorPointsAndPairingIncrementsForTateShafarevichClasses*
  (board package) state the native predicates and the reduction. Neither states a request, an
  approximation class or points with prescribed reductions.
- Searches on main and at the open heads for "prescribed reductions", "ordinary request", "class of
  approximation", "approximation property", "fine field", "majority orbit", "Points and their
  fields", "points on twists/torsors" and `ordSw` find no owner. The hits are other objects:
  polynomial Galois groups, hyperelliptic twists, and substrings of other words.

## Scope

**What this part owns.** Six layers as filed, the closing comparison, and G1. It restates the
collection's Lean development, lean/OAI/NumberTheory/ShaAV (OAI26lib): SF/Base.lean and the files
Seed/{Schedule, Request, FieldBudget, Prelim, Stages, Extract, Center, Pay, Origins, GlobalTuple,
Harvest, Roots, End, Proof, Assembly}.lean.

1. *Layer 1, parameters and schedule* (filed §§1–2).
   - 1.1: the parameter u of the abelian case, the filter large(g), the derived scales (stride,
     steps, R, the big parameter, P, f, D, d, W, Γ, Box, g_u), edges, tags and horiz on this Γ, the
     bounds, the limits and the realisation.
   - 1.2: the packet order ordSw, the degree ℓ = P^300, the identities, loss = P^(−210), the three
     fraction inequalities and the intersection count.
2. *Layer 2, the request* (filed §3). 2.3: Input, Fine, Output, Requests(X) and the class
   Approximation. This is the first half of the headline.
3. *Layer 3, budgets and side conditions* (filed §§4–5).
   - 3.4: budgets of fields, Extend and Cheap under Pads, the start, root and end budgets, and small
     primes.
   - 3.5: safe sets and the asymptotic side conditions.
4. *Layer 4, the stages of one request* (filed §§6–10).
   - 4.6: Origin and Origins, Marks, family, Roots, CanDivide.
   - 4.7: centring at an origin.
   - 4.8: paying for precision.
   - 4.9: extraction of the two requests.
   - 4.10: origins and division fields.
5. *Layer 5, the global tuple, the harvest and the roots* (filed §§11–13): 5.11, 5.12 and 5.13.
6. *Layer 6, the end and the theorem* (filed §§14–15).
   - 6.14: the end.
   - 6.15: the approximation theorem, (a) inner, (b) assembled, (c) closed, with the table of class
     arguments, and **(d)** (G1).
7. *What the manuscript states* (filed §16), a closing subsection.

**Boundaries. Owned elsewhere and cited, never restated** (ids per C3):
- the base parameter, horiz/edges/tags on (ℤ/D)², `Often` and its monotonicity, representative pads
  and PadIso (EllipticCurveTorsorPoints 1.1, 3.13(c); Part II 1.1(a); Part III 3.11(e); Part IV
  1.8(a));
- the orbit–degree formula (EllipticCurveTorsorPoints 3.7(e)) and the action calculus
  (AmbientAbelianVarietiesPartV 1.1);
- ambient abelian varieties, conjugation and rationality (AmbientAbelianVarieties 2.6, 2.8(b));
  standard (AmbientAbelianVarietiesPartII 5.4(b));
- slacks, chord, weights, MetricKit and its term, the chordal laws at slack 1, X(K), transport and
  heights (AmbientAbelianVarietiesPartIII);
- SmoothKit, DiscKit, TorusKit, the laws of #X[n] and their instances (AmbientAbelianVarietiesPartIV;
  ArcsAndDiscsOnAmbientAbelianVarietiesPartII §19, PartIII 2.14(c));
- twists, killed, hard, good inertia, division and grid fields, simplicity, NoSimpleBad
  (AmbientAbelianVarietiesPartV);
- Amb, pads, localDiff, inertia, adelicCost, the class of place data, worlds and adelic sums
  (LocalDifferentsThroughEmbeddings); the class Pads and its theorem
  (LocalDifferentsThroughEmbeddingsPartII);
- R_K and Unram(K, p) (PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII,
  Conventions);
- transversality, Hilbert data, the class of transverse intersections, BertiniTheory and its
  instance (SmallSectionsOnAmbientAbelianVarieties); the instances of the Hilbert classes (its Part
  II 4.15(b)); unramifiedness and frequencies along orbits (its Part III 3.9(c)–(d));
- sec, fee, SmallSec, Target, Near, rounding, the dimension bound, TubeBound, PlainAPI, API, Report,
  Bound, Theory, the plain bound and the instance of Theory (SmallSectionsOnAmbientAbelianVarietiesPartIV);
- the classes and terms of Parts I–IV of this family, at the sections of C5.

**Not here.**
- The proofs of the classes of Parts I–IV and of SmallSectionsOnAmbientAbelianVarietiesPartIV.
  They are cited, and 6.15(a)–(b) keep them as class arguments.
- The instance of NoSimpleBad, which takes Approximation as a class argument. OAI26lib Bridge.lean
  has it as `SAV.Bridge.noSimpleBad`. AmbientAbelianVarietiesPartV locates it only; this part
  names it in prose, under its Use paragraph.
- One field and one arena for all switches: Part VI.
- The manuscript's form with every integer 1 ≤ D ≤ P^B (Proposition 2.4). The Lean fixes D = P^B,
  a power of 2, and the route needs that: the safe set must contain every prime dividing D. No
  consumer asks for the other form. It stays a line of the closing comparison, not a target.

### Conventions (binding on the design)

- **C1, section ids.**
  - Minor id = filed § number, as the family does: Layer 1 is 1.1–1.2, Layer 2 is 2.3, Layer 3 is
    3.4–3.5, Layer 4 is 4.6–4.10, Layer 5 is 5.11–5.13, Layer 6 is 6.14–6.15. If a check refuses ids
    that are not contiguous, use 1.1–1.2, 2.1, 3.1–3.2, 4.1–4.5, 5.1–5.3, 6.1–6.2 and give a table.
  - Part VI cites §1, §1(a), (b), (d), (e), §3, §3(b), (c) and §15. The ids 1.1, 2.3 and 6.15 must not
    move.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the
    section whose minor id is n, and carry a table from every filed §k(x) to its place.
  - New clause: 6.15(d) (G1). Filed §16 is a closing subsection, "What the manuscript states", not
    a `### k.n` target.
  - Collection names stay: request, input, fine field, output, origin, anchor, marks, family,
    majority, budget, start/root/end budget, small primes, safe.
- **C2, TateShafarevichFiniteness is cited at its README's ids, or not at all.** Every filed
  citation of it is replaced:

  | Filed | What it is | Write instead |
  | --- | --- | --- |
  | Owned elsewhere, "§4(a): ambient abelian varieties, defined over F" | ambient abelian varieties, act_g, Defined, Algebraic | AmbientAbelianVarieties Notation, 2.6(a)–(b) |
  | the same, "twists with centres c_e and their cocycle" | twists, centres, cocycle | AmbientAbelianVarietiesPartV 1.2(a) |
  | the same, "simple" | X ≠ 0 and every closed subgroup ≠ X finite | AmbientAbelianVarietiesPartV 3.10(e) |
  | the same, "standard with law data" | law data, Standard | AmbientAbelianVarietiesPartII 5.4(b) |
  | §1(b), "edges and tags as in §6(iv)" | IsEdgeV, tagV | state them in 1.1(b) on this Γ (definitions), with a Compare line to EllipticCurveTorsorPoints 1.1(c), the same formulas on (ℤ/D)² |
  | §7 route, "T.ctr(e) is T-defined over padQ e (§4(a))" | the centre clause of a twist | AmbientAbelianVarietiesPartV 1.2(a) |
  | §15 route, "X simple has a nonzero point (§4(a))" | simplicity | AmbientAbelianVarietiesPartV 3.10(e); then g > 0 by AmbientAbelianVarietiesPartIV 2.6(b) |
  | §15 Use, "(J) ... §4(b); Bridge.lean:45" | the period bound for simple standard X | AmbientAbelianVarietiesPartV 3.11(a) (NoSimpleBad), its instance located only; Compare TateShafarevichFiniteness 2.1(iii) |

  TateShafarevichFiniteness appears on no Needs line of this part.
- **C3, other suppliers at the ids their triages fix.** The filed text cites filed numbers. The
  family's designs keep them as minor ids, so most citations stand once written in `layer.section`
  form:
  - *LocalDifferentsThroughEmbeddings*: its Notation (Amb, AutC, g fixes K, alg, pads); 1.1(d);
    1.2(b); 2.3(a); 2.4(a)–(b); 3.8(a); 3.8(b), the class of place data, **closed by 3.8(g)** (its
    G1, T1); 4.10–4.12.
  - *LocalDifferentsThroughEmbeddingsPartII* (its G1): filed §1(a) and §1(c) are 1.1; §1(b), the
    theorem that Pads holds, is 1.3. "Law 7", "law 12" and "law 4" keep their numbers.
  - *PressureLawsAndTaggedPackets* (Part I, open pull request #7656) and
    *PressureLawsAndTaggedPacketsPartIII* (#8415): the filed "Notation" is the README's
    **Conventions** (R_K = log|d_K|/n_K; Unram(K, p) means p ∤ disc K).
  - *AmbientAbelianVarieties*: 2.6(a)–(b), 2.8(b). *AmbientAbelianVarietiesPartII*: 5.4(b).
  - *AmbientAbelianVarietiesPartIII*: 1.1(a), 1.3, 2.6(b), (c), (e), 2.7(c), 2.8(a)–(c), 2.10(c)–(d).
  - *AmbientAbelianVarietiesPartIV*: 1.3(d), 1.4(d), 2.6(a)–(b), 2.7(b); 2.7(e) closes TorusKit with
    no class argument (its G1, T1 given its addition (A4)).
  - *AmbientAbelianVarietiesPartV*: 1.1(a), (e), 1.2(a), 1.4(a), (d), 2.7(d), 3.10(e), 3.11(a).
  - *EllipticCurveTorsorPoints*: 1.1(a), (c); 3.7(e); 3.13(a), (c), (d). Its Part II: 1.1(a). Its
    Part III: 3.11(e). Its Part IV: 1.8(a).
  - *SmallSectionsOnAmbientAbelianVarieties*: 2.5(a); 3.8(a), (d); 3.11(b)–(c); 4.12(a)–(b). Its
    Part II: 4.15(b). Its Part III: 3.9(c)–(d) (and C4 for its conventions).
  - *SmallSectionsOnAmbientAbelianVarietiesPartIV* (no triage yet): filed §§1(a)–(c), (h), 6(b)–(c),
    7(a), 9(a)–(c), 10(a)–(c), (e), 17(b), 18, written as the ids its triage fixes. All of them were
    checked in its filing.
  - *ArcsAndDiscsOnAmbientAbelianVarietiesPartII* §19; *ArcsAndDiscsOnAmbientAbelianVarietiesPartIII*
    2.14(c).
  - *This family*: Part I 2.3(b), 2.8; Part II §§11(a), (c), 12(b)–(c), 13(a)–(b), (d), 14(a)–(b);
    Part III §§1, 4, 9, 19(b)–(c), 21(a)–(b); Part IV §§1, 7(b), 13, 15, 17(b). Write them as
    `layer.section` once those triages fix their layers. Each was checked in its filing (report).
  - Cite Part I of this family as "AbelianTorsorPoints" and the others by their roadmap names.
- **C4, citations instead of restatements.**
  - *The action calculus.* "Actions A of fixer F, A-defined, smooth, orbits O(K, x), fields of
    definition A.field(K, x)" are AmbientAbelianVarietiesPartV 1.1(a)–(c). The degree formula
    [A.field(K, x) : ℚ] = #O(K, x)·[K : ℚ] for F ⊆ K number fields is EllipticCurveTorsorPoints
    3.7(e). Cite them where 5.12(a), (d) and 5.13 use them, not "SmallSections Part III conventions".
  - *The class of place data* (C3): LocalDifferentsThroughEmbeddings 3.8(b), closed by 3.8(g). The
    preamble paragraph "Class arguments and deep terms" becomes "the class of place data lies on
    the routes of SmallSectionsOnAmbientAbelianVarietiesPartIV §§6(c), 17(b) and of Parts III–IV
    named there; it is closed by LocalDifferentsThroughEmbeddings 3.8(g)". The collection's term
    (RankCircuits Place/Complete.lean `placeAPI`) is a locator only.
  - *Pads*: LocalDifferentsThroughEmbeddingsPartII 1.1, closed by 1.3 (T1 there by classical
    routes). The Lean's term (ShaFiniteness Pad/Global.lean `pads`) is a locator.
  - *Mathlib*: `one_add_mul_le_pow` for 1.2(b) and `Set.ncard_union_add_ncard_inter` for 1.2(c),
    both found at the pin; `Nat.Primes`, `NumberField`, `Module.finrank`, `Filter.atTop`,
    `Filter.comap`, `Filter.principal`, `Filter.Eventually`.
  - *Compare lines, not Needs*: EllipticCurveTorsorPoints 3.13(a), (d) and its Part IV (the elliptic
    property and its proof; the Remarks of 2.3); EllipticCurveTorsorPoints 1.1(c) (edges and tags,
    C2).
- **C5, statuses and the table of class arguments.**
  - Keep the filed status words. Definitions: 1.1(a)–(b), 1.2(a) (ordSw, ℓ, loss), 2.3, 3.4(a),
    3.5(b) (Safe), 4.6. T1 everywhere else, as filed: "T1 given the cited statements" for 4.10,
    "T1 given SmallSectionsOnAmbientAbelianVarietiesPartIV §6(c)" for 5.11, "T1 given the cited
    classes" for 5.13(d) and 6.14. 6.15(a)–(b) are T1 given their class arguments; 6.15(c) is T1 by
    the table and is not a declaration of the Lean; 6.15(d) as in G1. T2 is used nowhere.
  - The table of 6.15 is rewritten at the owners' ids. Each class is given with its owner, then the
    term that closes it:
    - NNData: SmallSections 3.8(a); instance SmallSections II 4.15(b), with SmoothKit.
    - NNTheory: SmallSections 3.8(d); instance SmallSections II 4.15(b).
    - Pads: LocalDifferents II 1.1; closed by 1.3, with no argument.
    - MetricKit: AmbientAbelianVarietiesPartIII 2.6(c); term 2.6(e), with no argument (T2 there).
    - TorusKit: AmbientAbelianVarietiesPartIV 2.6(a); instance 2.7(b) under DiscKit, or 2.7(e) with
      no argument.
    - SmoothKit: AmbientAbelianVarietiesPartIV 1.3(d); instance ArcsAndDiscs II §19, with no argument.
    - DiscKit: AmbientAbelianVarietiesPartIV 1.4(d); instance ArcsAndDiscs III 2.14(c), with SmoothKit
      and MetricKit.
    - The class of transverse intersections: SmallSections 3.11(b); instance 3.11(c).
    - BertiniTheory: SmallSections 4.12(a); instance 4.12(b), with SmoothKit.
    - The packet class: AbelianTorsorPoints 2.3(b); instance 2.8, with NNData and MetricKit.
    - Lifting: Part II §11(a); instance §11(c). Inner patch: Part II §12(b); term §12(c).
    - The target of a marking: Part II §13(b); instance §13(d). The majority kit: Part II §14(a);
      term §14(b).
    - The index class: Part IV §1; term §7(b), with no argument. API: SmallSections IV §9(c); term
      Part IV §17(b).
    - Small sections for a seed: Part III §1; term §9. Traps: Part III §19(b); instance §19(c).
    - An origin of small height: Part III §21(a); instance §21(b).
    - Theory of uniform bounds: SmallSections IV §10(c); instance SmallSections IV §18.
    - The class of place data: LocalDifferents 3.8(b); closed by 3.8(g).

    The class-argument lists of the filed table were checked against the library (report).
- **C6, locators.**
  - OAI26lib is cited by file path and declaration name, never by line. Every filed line locator
    lands on the declaration it names. The service's text has a four-line header, so file line =
    text line − 4. The declarations, section by section:
    - 1.1: SF/Base.lean `ParamV`, `largeV`, `stride`, `steps`, `R`, `big`, `P`, `f`, `D`, `d`, `W`,
      `Γ`, `Box`, `g`, `height_factor`, `g_eq`, `IsEdgeV`, `tagV`, `horizV`, the `tendsto_*` lemmas,
      `eventually_dim`, `realize`.
    - 1.2: Seed/Schedule.lean `ordSw`, `ell`, `ell_ordSw`, `cost_identity`, `freq_identity`, `loss`,
      `major_fraction`, `ordinary_fraction`, `switch_fraction`, `fraction_inter`.
    - 2.3: Seed/Request.lean `SAV.Approx.Input`, `Approx.Fine`, `Approx.Output`, `Approx.Requests`,
      `SAV.Approximation`.
    - 3.4: Seed/FieldBudget.lean `Budget`, `Budget.mono`, `rd_le_ad`, `Budget.cost`, `SmallPrimes`,
      `Budget.extend`, `Budget.cheap`, `StartBudget`, `RootBudget`, `EndBudget`, `start_cost`,
      `start`, `to_root`, `after_division`, `after_root`, `eventually_small_primes`.
    - 3.5: Seed/Prelim.lean `eventual_nat`, `eventual_real`, `Safe`, `safe`, `p_large`,
      `Input.money`, `Input.height`, `log_grid`, `log_division`, `log_size`, `p_larger`,
      `Input.for_span`, `cost_bound`.
    - 4.6: Seed/Stages.lean `Origin`, `Origins`, `Marks`, `family`, `Roots`; Seed/Extract.lean
      `CanDivide`.
    - 4.7: Seed/Center.lean `anchor`, `Origin.rat_anchor`, `Origin.cov_anchor`, `Origin.marks_one`,
      `pair`, `Origin.marks_pair`.
    - 4.8: Seed/Pay.lean `span_paid`.
    - 4.9: Seed/Extract.lean `Origin.fine`, `Origin.output`; the private steps `ordinary_offset` and
      `ordinary_height` are named in prose.
    - 4.10: Seed/Origins.lean `divide`, `origins`.
    - 5.11: Seed/GlobalTuple.lean `global_tuple`, `to_report`; `round_bound` is private; `limit` is
      in Seed/Harvest.lean.
    - 5.12: Seed/Harvest.lean `Report`, `Majority`, `majority_of_degree`, `Majority.height`,
      `log_ell`, `root_budget`, `Majority.mark`.
    - 5.13: Seed/Roots.lean `Marks.size'`, `unram`, `Majority.often`, `roots`.
    - 6.14: Seed/End.lean `make`.
    - 6.15: Seed/Proof.lean `SAV.approximation` (nine class arguments); Seed/Assembly.lean
      `SAV.stageTwo` (six). Located only: Finiteness.lean `SAV.afterBaseChange` (the term of (b)
      installed with no class argument) and Bridge.lean `SAV.Bridge.noSimpleBad` (the use).
  - M2 (OAI26TSF) is cited by printed number and page: Definition 2.2 (p. 17); Proposition 2.4
    "Points and their fields" (p. 18); Proposition 2.6 (p. 19); §2.4 with Lemma 2.13 (p. 28);
    Lemma 2.14 in §2.5 (p. 32); Lemma 2.16 in §2.6 (p. 34); §2.7 (pp. 35–36); §2.8 (p. 36) with
    Definition 2.17 (p. 37). The filed "l.820" and so on are lines of the manuscript's source text.
    Drop them.
- **C7, direction of supply.**
  - Suppliers are all earlier (Suppliers). No Needs line names Part VI, the instance of NoSimpleBad
    or any later roadmap.
  - The Use paragraph of 6.15 and the family's opening scope paragraph are prose. A scope sentence
    that names a consumer is read as a supplier edge. So name Part VI only in a "Downstream"
    paragraph.
  - Family wording (AbelianTorsorPoints C3): the opening paragraph that each part repeats says
    "Part I, packets of truncated power series at a good prime, with the instance of the packet
    class". The Bertini statement is not Part I's.
- **C8, names.** Record each homonym once, at first use. The filing records four (X, L, R, M). Add:
  - d: the witness d : X defined over F, against the box length d = P^100 of 1.1(b). Rename the box
    length (for instance d_u).
  - g: an automorphism of ℂ, against g = g(X) (write g(X) or n = dim u), against g_u = log #Γ.
  - e: a pad, against the degree e(X) of NNData.
  - f: the frequency X^60/P, against sections f and the tuple f of 5.11–5.13.
  - r: 2^t, against the fraction r of 4.6(d), 5.12(e) and 5.13(c). T: a twist, against the finite set
    T of 1.2(c). u: the parameter, against the point u₀ of Part III §21(a).
  - Input and Fine: this part's (2.3), against EllipticCurveTorsorPoints 3.13(a)–(b) of the elliptic
    case. Write "Input" and "Fine" with this part's id at first use in each section.
  - "Target": SmallSections IV §6(b), against the class "target of a marking" (Part II §13(b)).
    "Theory": the class of uniform bounds, against SmallSections 3.11(b) and Part III's classes.
    Use the descriptive names.
- **C9, the acceptance test.**
  - Suggested.lean states, with `sorry`:
    - against Mathlib alone: 1.1(c)–(e) and 1.2(a)–(c). The base parameter is restated as a simple
      structure (t : ℕ with exp(10^100) ≤ t, and the scales as definitions), following
      EllipticCurveTorsorPoints's Suggested.lean where it exists, so that definitions agree;
    - with the suppliers' carriers: the definitions of 2.3 (Input, Fine and Output as `structure`s or
      `def … : Prop`, Requests, and Approximation as a `class … : Prop`), and 6.15(a), (b) and (d).
  - 6.15(c) is stated only if every closure of the table is available as a declaration of the
    suppliers' Suggested.lean. Otherwise the README carries it as T1 by the table.
  - The carriers (ambient abelian varieties, twists, pads, chord, height, Often, adelicCost, rdLog,
    localDiff, Unram and the classes) are in neither Mathlib nor Tau Ceti. Restate the ones these
    statements need as simple structures, with laws as fields, as the suppliers' Suggested.lean do.
  - No sorry'd data and no `set_option`.
  - Add a Check the filing lacks: for G1, S = ∅ gives the form with no exceptional set at all.

### General statement (binding)

- **G1. Every finite set of primes (new 6.15(d)).**
  - *Statement.*
    - (i) No class. Let X be an ambient abelian variety, F ∈ Amb a number field and d : X defined
      over F. Suppose there is a finite set S₀ of primes such that, for every finite S ⊇ S₀, for
      all large u of dimension g(X), Input(S, u, p, M, T) implies Output(S, u, p, T) for all p, M
      and twists T of auto(d). Then the same holds for **every** finite S.
    - (ii) Under the nine classes of 6.15(a), or the six of (b), or none by (c): for every ambient
      abelian variety X that is algebraic, standard and simple, every number field F, every
      d : X defined over F and every finite set S of primes, for all large u of dimension g(X),
      Input(S, u, p, M, T) implies Output(S, u, p, T) for all p, M and T.
  - *Route of (i).*
    - Put S′ = S ∪ S₀. It is finite and contains S₀, so the hypothesis holds for S′ on an eventual
      set of u.
    - P → +∞ along large(g(X)) (1.1(d)). So, eventually, P > log q for every q ∈ S₀.
    - On the intersection of the two eventual sets, let Input(S, u, p, M, T) hold. Then
      log p ≥ P > log q for every q ∈ S₀, so p ∉ S′. The other six clauses of Input do not involve
      S. So Input(S′, u, p, M, T) holds, and with it Output(S′, u, p, T).
    - Fine(S′, …) implies Fine(S, …): only its last clause involves the set, and it bounds
      localDiff over the primes of S′ ⊇ S. So Output(S′) implies Output(S).
  - *Route of (ii).* 6.15(a) gives F₀ = ℚ and S₀ from 3.5(b); apply (i).
  - *Status.* (i) T1 from 1.1(d) and the definitions of 2.3. (ii) T1 given the class arguments of
    6.15(a), and with none by 6.15(c).
  - *Why it is the right form.* In the Lean, S₀ (`safe X`) depends on X only, and the S-dependence
    enters only through the large-u threshold. A consumer that fixes its own finite set (Part VI
    takes S from its dynamical data) needs no enlargement step.
  - *Check.* S = ∅: the last clause of Fine is empty, and the statement still bounds log[K : ℚ],
    R_K and Unram(K, p).

## Final targets

All as filed (whole statements in `filed.md`). Ids follow C1, citations C2–C4, statuses C5, and
locators C6.

**Layer 1: parameters and schedule** (SF/Base.lean, Seed/Schedule.lean).
- **1.1** (a) The parameter u (a base parameter of EllipticCurveTorsorPoints 1.1(a); dim(u) > 0,
  Y, i with t = i·dim(u), exp(10^100) ≤ Y ≤ t^(10^(−8)), 200·B·(1 + dim u)·dim u ≤ Y) and the
  filter large(g) = comap Y atTop ⊓ principal{dim = g}: definitions.
  - (b) The derived scales, with Γ = (ℤ/D)^(2n), Box, g_u = log #Γ, and IsEdgeV, tagV, horizV
    (C2): definitions.
  - (c) The bounds; (d) the limits along large(g); (e) the realisation for g > 0. T1.
- **1.2** (a) ordSw = r^(29900+30000n), ℓ = ordSw·r^100 = P^300, the two identities
  P·(ordSw/ℓ)^(n+1) = 1 and (X^100/P)·ℓ^n = ordSw^n, loss = P^(−210).
  - (b) The three fraction inequalities for c ≤ Y, by Bernoulli (`one_add_mul_le_pow`).
  - (c) r·#A ≤ #(A ∩ B) from (1 − s)#T ≤ #A and (r + s)#T ≤ #B (`Set.ncard_union_add_ncard_inter`).

  Definitions and T1. Check, n = 1: ordSw = X^59900 and ℓ = X^60000 = P^300.

**Layer 2: the request** (Seed/Request.lean).
- **2.3** (a) Input(S, u, p, M, T): seven clauses. (b) Fine(S, u, p, T, K, z): eight clauses.
  (c) Output(S, u, p, T): the ordinary and the switch statements. (d) Requests(X). (e) The class
  Approximation, for X algebraic, standard and simple. Definitions. The filed Check (a trivial
  cocycle is never 2-hard) and the Remarks stay; the Remarks' elliptic comparison is a Compare line.

**Layer 3: budgets and side conditions** (Seed/FieldBudget.lean, Seed/Prelim.lean).
- **3.4** (a) Budgets (a, b, c), monotonicity, the cost bound, stepCost = L^1.02, small primes, and
  the start, root and end budgets. (b) Extend and Cheap under Pads (laws 7 and 12;
  LocalDifferentsThroughEmbeddingsPartII 1.1). (c) start_cost, start, to_root, after_division,
  after_root. (d) Small primes for all large u. Definitions and T1.
- **3.5** (a) Constants below Y eventually. (b) Safe sets; S₀ = {2} together with the primes where
  some slack_X is not 1 (AmbientAbelianVarietiesPartIII 1.1(a)). (c)–(d) The side conditions on
  p, M, D, ℓ and hardness. Definitions and T1.

**Layer 4: the stages of one request** (Seed/{Stages, Extract, Center, Pay, Origins}.lean).
- **4.6** (a) Origin and Origins. (b) Marks under NNData. (c) family. (d) Roots. (e) CanDivide.
  Definitions.
- **4.7** Anchors: (a) rationality over K ⊔ padQ e and covariance, (b) one mark D·anchor with
  multiplicity ℓ − Y, (c) the pair {0, τ} of marks. T1.
- **4.8** Paying for precision: sec(1, ℓ) lies in the span of family(u, K, m, z, P). T1.
- **4.9** (a) Origin plus a point over an end-budget field is Fine. (b) Under MetricKit and NNData,
  with Roots and CanDivide and the two spans: Output. T1.
- **4.10** (a) Under Pads and TorusKit, for S safe with good inertia off S: CanDivide eventually
  (AmbientAbelianVarietiesPartV 1.4(d), division). (b) With the class of an origin of small height
  (Part III §21(a)): Origins eventually (grid field). T1 given the cited statements.

**Layer 5: the global tuple, the harvest and the roots** (Seed/{GlobalTuple, Harvest, Roots}.lean).
- **5.11** (a) The global tuple by rounding at two primes (SmallSectionsOnAmbientAbelianVarietiesPartIV
  §6(c)), with limit = 2X·R·ℓ. (b) The report, by the plain bound (its §10(e)). T1 given §6(c)
  there.
- **5.12** The harvest: (a) the majority from a degree bound; (b) the height bound X²·R; (c)
  log ℓ ≤ L^1.01; (d) the root budget of the field of the point; (e) frequencies on the majority
  orbit. T1.
- **5.13** (a) The size clause of Marks. (b) Unram(M, p) from Success (SmallSections III 3.9(c)).
  (c) Frequencies (SmallSections III 3.9(d)). (d) **Roots** for all large u, under NNData, Pads, the
  majority kit, the target of a marking, the class of uniform bounds, MetricKit, X algebraic and
  standard, g > 0. T1 given the cited classes.

**Layer 6: the end and the theorem** (Seed/{End, Proof, Assembly}.lean).
- **6.14** The end: under NNData, API and MetricKit, for X algebraic, standard and simple with
  g > 0 and S safe, Origins, CanDivide off S and Roots give Input ⇒ Output for all large u. T1 given
  the class.
- **6.15, the approximation theorem (headline).**
  - (a) Inner theorem: the nine classes give Approximation, with F₀ = ℚ and S₀ of 3.5(b).
  - (b) Assembled theorem: NNData, NNTheory, MetricKit, TorusKit, SmoothKit and DiscKit give
    Approximation.
  - (c) Closed statement: Approximation holds with no class argument, by the table of C5.
  - **(d)** G1.

  The table of class arguments is written as in C5. The Use paragraph is prose (C2, C7).
  Statuses as in C5.

**What the manuscript states** (filed §16), one line per difference (1)–(11), with the pages of C6.
The filed comparison was checked against Proposition 2.4 (p. 18): P = log p ∼ (log M)^(1/102),
l = ⌈P^300⌉, f = P^(−2/5), 1 ≤ D ≤ P^B, the ordinary height P/D² with probability 1 − P^(−200), the
period condition C_per·D^(2g)·l^g, the switch height 1 + P·f^(1+1/g), log[L_z : ℚ] ≪ P^103 and the
bound (2.1). No numbered statement of M2 is proved here.

The headlines as filed are 2.3(e) (the class) and 6.15(a)–(c). The general form beside them is
6.15(d).

## Suppliers

All are earlier in the order of supply. The board states are given in brackets. None of the family's
designs is on main or in the merge order yet; PressureLawsAndTaggedPackets (Part I) and its Part III
are open pull requests in the merge order.
- **AbelianTorsorPoints** (Part I, base; DESIGN #45433): 2.3(b), 2.8 (table only; C3 for the
  Bertini instance).
- **AbelianTorsorPointsPartII** (#45386), **PartIII** (#45387), **PartIV** (#45388): the sections of
  C3, family.
- **SmallSectionsOnAmbientAbelianVarieties** (DESIGN #43379): 2.5(a), 3.8(a), (d), 3.11(b)–(c),
  4.12(a)–(b). **Part II** (#43398): 4.15(b). **Part III** (#43397): 3.9(c)–(d).
  **Part IV** (target #45363): §§1(a)–(c), (h), 6(b)–(c), 7(a), 9(a)–(c), 10(a)–(c), (e), 17(b), 18.
- **AmbientAbelianVarieties** (#43359): Notation, 2.6(a)–(b), 2.8(b). **Part II** (#43358): 5.4(b).
  **Part III** (#43370): 1.1(a), 1.3, 2.6(b), (c), (e), 2.7(c), 2.8(a)–(c), 2.10(c)–(d). **Part IV**
  (#43368): 1.3(d), 1.4(d), 2.6(a)–(b), 2.7(b), (e). **Part V** (#45417): 1.1(a)–(c), (e), 1.2(a),
  1.4(a), (d), 2.7(d), 3.10(e), 3.11(a).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** (#43381) §19; **PartIII** (#43382) 2.14(c).
- **LocalDifferentsThroughEmbeddings** (#43302): Notation, 1.1(d), 1.2(b), 2.3(a), 2.4(a)–(b),
  3.8(a)–(b), (g), 4.10–4.12. **Part II** (#43317): 1.1 (laws 4, 7, 12 and the consequences), 1.3.
- **EllipticCurveTorsorPoints** (#43338): 1.1(a), (c), 3.7(e), 3.13(c) (3.13(a), (d) Compare).
  **Part II** (#43349): 1.1(a). **Part III** (#43339): 3.11(e). **Part IV** (#43350): 1.8(a).
- **PressureLawsAndTaggedPackets** (#7656) and **PressureLawsAndTaggedPacketsPartIII** (#8415):
  Conventions.
- **Mathlib** (pinned, each found): `one_add_mul_le_pow` (Algebra/Order/Ring/Pow.lean),
  `Set.ncard_union_add_ncard_inter` (Data/Set/Card.lean), `Nat.Primes`, `NumberField`,
  `Module.finrank`, and the `Filter` API.
- **Tau Ceti**: nothing beyond what the suppliers bring.

**Additions.** The filing asks no supplier for an addition, and this triage records none. Every
cited statement was found where it is cited (C3), except the TateShafarevichFiniteness ids, which
C2 remaps to statements that exist.

## Consumers

- **AbelianTorsorPointsPartVI** (#45390): 1.1 (the parameters, with (a), (b), (d), (e)), 2.3
  (Input, Fine, Output; (b), (c)) and 6.15. Its triage cites them at these ids. Part VI §6 uses
  1.1(d)–(e) to choose u and p; its §10 uses 2.3(c); its Use paragraph pairs its stage with 6.15.
  G1 lets it keep its own finite set S.
- **The instance of NoSimpleBad** (OAI26lib Bridge.lean `SAV.Bridge.noSimpleBad`, class arguments
  MetricKit, TorusKit, ArchTorusKit, Approximation, MX.Theory, ArenaTheory). AmbientAbelianVarietiesPartV
  3.11(a) owns the class and locates the instance only. No roadmap plans the instance. Through it,
  and AmbientAbelianVarietiesPartV's G1 and G3, the family's end goal reaches
  TateShafarevichFiniteness 2.1 and HeightsRationalPointsAndObstructions §6.5.
- No other open target, design, roadmap on main or open pull request cites this part.

## Sources

Recorded in `packages/AbelianTorsorPointsPartV/sources.toml`. Both sources can be read legally.
No text is missing, and no references request was written.
- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - From the authors' repository openai/math, commit 25d68c0, file paper.pdf (Apache-2.0).
    Author-page, certified. Same file (sha256) and key as the rest of the family.
  - Printed pages equal page positions (running heads checked). For the closing comparison only,
    never a route input. Locators in C6.
- **OAI26lib.** The formal library in the same repository and commit, lean/ (Apache-2.0).
  Author-page, certified, keyed by ShaAV/Seed/Request.lean.
  - The restated files (C6) and the located ones (Finiteness.lean, Bridge.lean, and the instance and
    term files of the table: Mark/Proof, Seed/Inner/{MajorityProof, PatchProof}, Seed/Span,
    Seed/Auxiliary/Main, Seed/Volume/Theory, Seed/Index, Seed/Index/Interface, Seed/Small/Proof,
    Seed/Trap/Main, NN/Proof, Torus/Instance) were read at the same commit through the sources
    service.
  - Machine-written and not refereed; read as text, nothing built. Cited by path and declaration.
- **No book or paper is needed.** Every route of §§1–15 is written in the filing from Mathlib and the
  cited roadmaps.

## Risks

- **R1. The suppliers are designs and targets.** Every family supplier is on the board as a design
  or target; none is on main and none is in the merge order. Four suppliers have no triage file on
  this board (AbelianTorsorPointsPartII–IV and SmallSectionsOnAmbientAbelianVarietiesPartIV), and
  neither has the consumer, AbelianTorsorPointsPartVI.
  - The design can be written against the filed ids, which the family keeps. It cannot be checked
    against READMEs or `Suggested.lean` until they exist.
  - The order must place all of C3 before this part, and this part before Part VI. If a sibling
    triage renumbers, follow its table.
- **R2. The TateShafarevichFiniteness numbering (C2).** A design that keeps the filed "Owned
  elsewhere: TateShafarevichFiniteness §4(a)" leaves twists, simplicity and standard without a cited
  owner, and "§6(iv)" names nothing. SmallSectionsOnAmbientAbelianVarietiesPartIV's filing repeats the
  error (its §§7(b), 9(c)); its triage must remap the same way.
- **R3. The Bertini owner (C3).** The filing's table closes BertiniTheory by "Part I §16(b)". Part I's
  triage moved it to SmallSectionsOnAmbientAbelianVarieties 4.12(b). If the board reverses that
  decision, only the one row of the table changes.
- **R4. The headline is conditional on its classes.** 6.15(a)–(b) keep their class arguments.
  6.15(c) needs every closure in the table:
  - MetricKit's term (AmbientAbelianVarietiesPartIII 2.6(e)) is T2 there;
  - the instances of SmoothKit and DiscKit are owned by ArcsAndDiscs;
  - the class of place data is closed by LocalDifferentsThroughEmbeddings 3.8(g);
  - Parts II–IV and SmallSections IV carry the long routes.

  A failure in any of them leaves 6.15(a)–(b) intact and 6.15(c) open. The design must not present
  6.15(c) as more than "T1 by the table".
- **R5. Homonyms (C8).** The filing uses d, g, e, f, r, T and u in two senses each, besides the four
  letters it records, and Input/Fine also name the elliptic case's notions. Unrenamed, the
  statements of 1.1(b), 4.6 and 5.11–5.13 are ambiguous.
- **R6. The manuscript's every-D form is not a target** (Scope, Not here). If a later consumer needs
  it, it is a new theorem with a different route: the grid fields at primes dividing D. It is not a
  generalisation of this part's statements.
- **R7. Sources.** The library and the manuscript are machine-written and unrefereed. Every statement
  of §§1–15 restates a declaration that was located, and no route depends on the manuscript.
