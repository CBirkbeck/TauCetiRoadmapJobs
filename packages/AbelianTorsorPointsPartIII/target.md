Verdict: part-ii
Name: AbelianTorsorPointsPartIII
Base: AbelianTorsorPoints
Owner: none

# Abelian torsor points, Part III: an origin of small height — small sections for a seed with the mixed multipliers, traps bounding local differents at a transverse intersection, and the auxiliary point

Filed as board issue #45387. The design reads the whole filed text in
`packages/AbelianTorsorPointsPartIII/filed.md`. This brief records the verdict and binds the design
to the conventions C1–C10 and the general statements G1–G2 below. The report
(`reports/TARGET-AbelianTorsorPointsPartIII.md`) records the searches, the checks of the filed
statements against the formal library and the manuscript, and the consumer census.

The most important items:
- **C4, one owner for the bound on local differents by probes.** The triage of
  SmallSectionsOnAmbientAbelianVarietiesPartIII (DESIGN #43397) plans, as a "consequence" of its
  2.6 with status T2, the same declaration as filed §13 here (OAI26lib Seed/Trap/Different.lean,
  diff_bound). It calls the consequence T2 because the compactness step over all worlds
  (Trap/Approx.lean, approx_zero) is not written in its filing. This filing writes that step
  (§11(a)) and the whole chain §§10–13 at T1. So this part owns 2.10–2.13, and that design should
  drop its consequence. A note for its author is in the report, with a fallback if it is kept.
- **C2, the filed TateShafarevichFiniteness §4(a) does not exist.** As the AmbientAbelianVarietiesPartV
  triage found, TateShafarevichFiniteness (on main) has sections 1.1–3.5 and declines the ambient
  model. Projective sets, ambient abelian varieties and "defined over" are AmbientAbelianVarieties
  (Part I); twists, centres, cocycles and Simple are AmbientAbelianVarietiesPartV.
- **C5, no deep term remains.** The filed "one deep term", the instance of the class of place data,
  is LocalDifferentsThroughEmbeddings 3.8(g), a T1 final target of that design (its G1). The class
  of laws of local differents is closed by LocalDifferentsThroughEmbeddingsPartII 1.3.
- **G1, closed forms.** Each of the three classes holds with no class argument (new 1.9(b),
  2.19(d), 3.21(c)), by the closing terms the filed preamble lists. These are what Part V consumes.
- **G2, Simple is not needed.** The auxiliary point exists for every standard algebraic X (new
  3.21(d)). The Lean's proof never uses the hypothesis Simple; the filed class keeps it.
- **C6, the addition (A1)** of the mixed multipliers goes to AbelianSchemesAndArithmeticModuli
  (on main) at A1.5. It is stated nowhere: A1.5 has the cube and [n]*L only, and A2.3 the bundle
  Λ(L). No route of this part uses it.

| Part | Roadmap | Board | State |
| --- | --- | --- | --- |
| I | AbelianTorsorPoints | target #45385 | claimed, no triage file yet |
| II | AbelianTorsorPointsPartII | target #45386 | claimed, no triage file yet |
| III | this roadmap | target #45387 | this triage |
| IV | AbelianTorsorPointsPartIV | target #45388 | available |
| V | AbelianTorsorPointsPartV | target #45389 | available |
| VI | AbelianTorsorPointsPartVI | target #45390 | available |

**Why `part-ii`.** The filer split the collection's ShaAV route to the approximation theorem and the
stage into six parts; this is Part III, with the family's name and end goal.
- It is built on Parts I and II, which come before it:
  - §17 uses Part II §2 (the slope slope_h of a series) and Part II §6(a)–(c), (e) (the jet
    jet(z, k, L, f) of a form at a point, its linearity, its representation of localFn on a
    polydisc, and the slope criterion for transversality under SmoothKit);
  - the closing term of BertiniTheory that the filed preamble names is Part I §16(b) (Polar/Proof.lean,
    instBertiniTheory).
- Neither Part I nor Part II cites this part, except in the family's list of parts, which is prose.
  Part IV cites no section of it. Part V is its consumer (Consumers). So the direction of supply
  is I, II → III → V.
- Its subject (small sections on a twist at logarithmic budget, traps, the auxiliary point) is
  disjoint from Parts I and II (packets and the Bertini instance; marking a prime by jets).

**No merge, not a duplicate.** I compared the target by object with every open target and design on
the board, with main, with the open roadmap pull requests (index of 2026-12-25) and with the pinned
Mathlib and Tau Ceti. The report has the detail.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (DESIGN #43397) shares one statement, the
  consequence of its 2.6 (C4). One statement is not the same theory: that roadmap plans the
  ramification tools (roots of unity, approximate continuations, residue-wide fields), which this
  part cites. Resolved by single ownership, not by a merge.
- *SmallSectionsOnAmbientAbelianVarietiesPartIV* (target #45363, claimed) plans sections sec(n, l),
  fees, SmallSec, the Chinese remainder step, descent by traces, the plain spanning class at linear
  budget C·d and the class of uniform bounds. This part cites them. The logarithmic spanning on a
  twist of 1.1 and 1.9 is not there: the plain class (§9(b) there) has budget C·d and no twist. The
  "probes" of §14 there (Seed/Volume/Probe.lean) are another notion (C9).
- *EllipticCurveTorsorPointsPartIV* (DESIGN #43350) §§13–17 restate the elliptic auxiliary point
  (ShaFiniteness/Seed/Auxiliary/*: blocks of squares, roots, local targets). It is a different
  object (the theta model of an elliptic curve over ℚ) and a different statement: a Compare line
  for 3.21, not a merge.
- *AbelianTorsorPoints* I, II, IV–VI: disjoint subjects (above, and Consumers).
- Nothing on main, in the open pull requests or in the pinned libraries states the fourth-power
  lemma, the shapes and mixed multipliers, approximate zeros uniform over a family of absolute
  values, transfer by approximate continuations, Taylor covers and robust Bertini, Segre arrays,
  prepared tuples, the class of traps or the origin of small height (searches in the report).

## Scope

**What this part owns.** Three layers as filed, the closing record, and G1–G2.

1. *Layer 1, small sections for a seed* (filed §§1–9): the class of small sections for a seed with
   its two fields (1.1); the fourth-power lemma (1.2); spanning of forms_i at budget C·log(i + 2)
   (1.3); descent to a twist (1.4); shapes from four squares (1.5); the mixed scalar, the raw
   sections, their covariance and their line (1.6), with the addition (A1); their norms (1.7); the
   mixed local family (1.8); the term of the class (1.9, headline), with G1.
2. *Layer 2, traps* (filed §§10–19): frames of points at a world and the addition graph (2.10);
   approximate zeros uniform over absolute values, Respects, and continued graphs (2.11); transfer
   by an approximate continuation (2.12); probes and the bound on local differents (2.13, C4);
   Taylor covers, robust Bertini and separation (2.14); Segre arrays (2.15); prepared tuples and
   PreparedExists ⇒ the class of traps (2.16); tests and TestsExist (2.17); the construction of
   prepared tuples (2.18); the class of traps and its instance (2.19, headline), with G1.
3. *Layer 3, an origin of small height* (filed §§20–21): preparing a coefficient field (3.20); the
   class of an origin of small height and its instance (3.21, headline), with G1 and G2.
4. *Relation to the manuscript* (filed §22), a closing record.

**Boundaries.**
- *AbelianTorsorPoints* (Part I) owns packets and the instance of BertiniTheory by the Lean's route
  (its §16(b)); *AbelianTorsorPointsPartII* owns slopes (§2) and jets of forms (§6). Cited.
- *AmbientAbelianVarieties* I–V own projective sets, regular maps, ambient abelian varieties,
  act_g, Stable, rational points, Algebraic, equations over a field of definition, the base-point
  lemma (Part I); lines, sections, units, pullback, O(1), standard and the law data ν_n, π (Part II);
  slacks, sup_w, size_w, peaks, aff_i, chord_w, MetricKit, slack_X, weight_w, gap_w, height, shift_m
  and ratio_m (Part III); Params, arcs, SmoothKit, Disc, discSlack, DiscKit, TorusKit (Part IV);
  actions of fixer F, X.auto(d) (= X_F), twists, killed, actAll, centres, Simple and the quantitative
  splitting (Part V). Cited by the ids of C3.
- *ArcsAndDiscsOnAmbientAbelianVarieties* I–III own power series at a world (Cauchy, tails,
  density of values), the integer of 3.17, and the instances of SmoothKit and DiscKit. Cited.
- *SmallSectionsOnAmbientAbelianVarieties* I–IV own transversality, NNData/NNTheory, CI.Theory,
  BertiniTheory and its classical instance (Part I); their instances (Part II); ResidueWide,
  approximate continuations and their existence, the uniform enlargement, transport along orbits
  (Part III); sec, geo, meter, fee, SmallSec, translation by torsion, the Chinese remainder step,
  descent by traces, the plain spanning term and the class of uniform bounds with its instance
  (Part IV). Cited.
- *LocalDifferentsThroughEmbeddings* I–II own Amb, AutC, pads, padQ, ur, inertia, localDiff,
  adelicCost, worlds, winf, asum, the class of place data and its instance (3.8(b), (g)), and the
  laws of local differents (Part II 1.1, 1.3); through their Notation, Unram
  (PressureLawsAndTaggedPacketsPartIII 3.6) and rdLog = R_K (PressureLawsAndTaggedPackets,
  Conventions). *EllipticCurveTorsorPointsPartII* 1.1(a) owns representative pads. Cited.
- *AbelianSchemesAndArithmeticModuli* (main) A1.5 (cube, [n]*L) and A2.3 (Λ(L)) receive the
  addition (A1) and are Compare lines for 1.6.
- *Not here:* the classical proofs of the closing terms (they live in the suppliers); the
  instances of PlaceAPI, Pads and ShiftLaw (located only, C5); the approximation theorem and the
  stage (Parts V–VI).

### Conventions (binding on the design)

- **C1, section ids.**
  - The filed § number is the minor id, as in the family's other triages: Layer 1 is 1.1–1.9,
    Layer 2 is 2.10–2.19, Layer 3 is 3.20–3.21. Filed §22 is a closing subsection, "Relation to the
    manuscript", not a `### k.n` target. If a check refuses ids that are not contiguous, use
    1.1–1.9, 2.1–2.10, 3.1–3.2 and give a table.
  - Clause letters stay as filed, and so do the two fields (1), (2) of §1 and the numbered steps
    1–6 of §17's route. The Conventions say once that "§n(x)" is clause (x) of the section whose
    minor id is n, with a table from every filed §k(x) to its place.
  - New clauses: 1.9(b), 2.19(d), 3.21(c) (G1), 3.21(d) (G2). The addition keeps the name (A1).
  - Part V cites §§1, 4, 9, 19(b), 19(c), 21(a), 21(b) by filed number (Consumers): no filed id may
    move.
- **C2, TateShafarevichFiniteness is cited at its README's ids.** The filed "From
  TateShafarevichFiniteness §4(a)" names a section that does not exist (the README on main has
  1.1–3.5; under "Scope and ownership, Not planned here" it declines twists by Aut(ℂ/F) and the
  ambient model). Write instead:

  | Filed (§4(a)) | Write |
  | --- | --- |
  | projective sets, coord_i, forms_d | AmbientAbelianVarieties Notation and 1.1(a) |
  | ambient abelian varieties, X.Defined K | AmbientAbelianVarieties 2.6(a) (and 2.7 for equations over K) |
  | twists T, T.act, centres c_e = T.ctr(e), cocycle | AmbientAbelianVarietiesPartV 1.2(a) |
  | Simple | AmbientAbelianVarietiesPartV 3.10(e) |

  TateShafarevichFiniteness appears in the end-goal prose only, never on a Needs line.
- **C3, other suppliers at the ids their triages fix.** The filed text cites filed numbers. The
  design writes:
  - AmbientAbelianVarieties: §N ↦ 1.N (N ≤ 5), 2.N (6–8), 3.N (9–10). So §2 = 1.2, §4 = 1.4(b),
    §6 = 2.6(a)–(b), §7 = 2.7.
  - AmbientAbelianVarietiesPartII: §1 = 4.1, §2 = 4.2, §4 = 5.4. So §1(b) = 4.1(b), §2(a)–(b) =
    4.2(a)–(b), §4(b) = 5.4(b).
  - AmbientAbelianVarietiesPartIII: §§1–5 = 1.1–1.5, §§6–10 = 2.6–2.10, §11 = 3.11. So §3(a), (c) =
    1.3(a), (c); §4(a), (e) = 1.4(a), (e); §6(a) laws (6), (8), §6(d), §6(e) = 2.6(…); §7(a)–(b) =
    2.7(a)–(b); §10 = 2.10; §11(a), (b), (c) law (2) and (3), (e) = 3.11(…); 3.11(d) and 3.11a (the
    shift law holds) where the filing needs law (3) (C5).
  - AmbientAbelianVarietiesPartIV: §§3–4 = 1.3–1.4, §§6–7 = 2.6–2.7. So §4(b), (e) = 1.4(b), (e);
    DiscKit field (2) = 1.4(d)(2); TorusKit = 2.6; its instance §7(b) = 2.7(b); 2.7(e) (no class
    argument, G1 there) may close TorusKit in G1.
  - AmbientAbelianVarietiesPartV: §1(a), (e) = 1.1(a), (e); §2(a) = 1.2(a); §7(d) = 2.7(d)
    (Twist/Bounds.lean, Twist.split). "T.Defined K x, Smooth, T.field(K, x)" and the field-degree
    convention (iv) are 1.1(a)–(c) there, with EllipticCurveTorsorPoints 3.7(e) for the
    number-field clauses. That triage and SmallSectionsOnAmbientAbelianVarietiesPartIII's both claim
    the action calculus (its C4 against SAV III 3.8a): cite whichever single owner their designs
    settle, and say once which.
  - ArcsAndDiscsOnAmbientAbelianVarieties: §3(b) = 1.3(b), §4(c) = 1.4(c), §8(d) = 1.8(d), §17 = 3.17.
    ArcsAndDiscsOnAmbientAbelianVarietiesPartII §19 = 4.19. ArcsAndDiscsOnAmbientAbelianVarietiesPartIII
    §14 = 2.14 (the DiscKit instance is 2.14(c)).
  - SmallSectionsOnAmbientAbelianVarieties: §5 = 2.5, §8 = 3.8 (NNTheory field (3) in 3.8(d)),
    §11(c) = 3.11(c), §12(a) = 4.12(a); its own instance of BertiniTheory is 4.12(b).
    SmallSectionsOnAmbientAbelianVarietiesPartII §15 = 4.15 (4.15(b) the instance; 4.15(c), its G1,
    with no class argument).
  - SmallSectionsOnAmbientAbelianVarietiesPartIII: §2(b), (d) = 1.2(b), (d); §5, §5(b) = 2.5, 2.5(b);
    §6 = 2.6; §7(a), (c) = 3.7(a), (c); §9(b) = 3.9(b); its Conventions (i)–(iv).
  - SmallSectionsOnAmbientAbelianVarietiesPartIV has no triage yet. Cite its filed numbers; the
    family's convention would make them 1.N (N ≤ 9) and 2.N (10–18). Follow its table when it has one.
  - LocalDifferentsThroughEmbeddings: §§1–2 = 1.1–1.2, §§3–4 = 2.3–2.4, §8 = 3.8, §§10–12 = 4.10–4.12;
    the class of place data is 3.8(b) and its instance 3.8(g). LocalDifferentsThroughEmbeddingsPartII:
    filed §1(b) = 1.3. EllipticCurveTorsorPointsPartII: §1(a) = 1.1(a).
  - AbelianTorsorPoints and AbelianTorsorPointsPartII have no triage yet: cite filed numbers
    (Part I §16(b); Part II §§2, 6(a)–(c), (e)); the family's convention would make them 3.16(b) and
    1.2, 3.6. Follow their tables.
  - Suppliers that are not yet roadmap pull requests are cited on Needs lines in the form the
    family's packages use until they are, and every `§` is restored when they are.
- **C4, single ownership of 2.10–2.13 against SmallSectionsOnAmbientAbelianVarietiesPartIII.**
  - That triage's final target 2 ("A bound on local differents by separation (2.6, consequence,
    T2; Seed/Trap/Different.lean, diff_bound, with Trap/{Frame, Continue, Transfer})") is filed §13
    here, word for word in substance. Its T2 status rests on the unwritten compactness step, which
    is 2.11(a) here.
  - This part owns 2.10–2.13 with the filed T1 routes. That roadmap is earlier in the supply and
    may not cite this one, so its design should drop the consequence, and with it the edges to
    AmbientAbelianVarieties I–III that its triage records "for §6's consequence only". A prose
    sentence there naming this part, never on a Needs line, is allowed.
  - Fallback, if that design keeps the consequence as a statement: 2.13 does not restate it. It
    cites that statement by id and gives its route here ("the consequence of
    SmallSectionsOnAmbientAbelianVarietiesPartIII 2.6 holds: route …"), so the statement has one
    owner and the route one home.
  - 2.13's key input stays SmallSectionsOnAmbientAbelianVarietiesPartIII 2.6 (existence of an
    approximate continuation), 2.5(b) (the polynomial bound under φ), as filed.
- **C5, closing terms and the former deep term.**
  - Place data: the filed "deep term" (RankCircuits/Place/Complete.lean, placeAPI) is
    LocalDifferentsThroughEmbeddings 3.8(g), T1 there (its G1). Statuses "T1 given the cited
    statements" whose only open input was that instance (1.4, 3.21, through
    SmallSectionsOnAmbientAbelianVarietiesPartIV §§7–8, 17(b)) name 3.8(g) and need no "deep term"
    wording. If that design drops 3.8(g), keep the filed wording.
  - Laws of local differents (ShaFiniteness/Pad/Global.lean, pads): LocalDifferentsThroughEmbeddingsPartII
    1.3, installed locally as filed (3.20–3.21).
  - The shift law. No declaration of this part takes the class ShiftLaw (checked: MixedFormula.lean
    and MixedLine.lean take MetricKit, Standard, Algebraic only). Keep the filed Remark of 1.6.
    1.6(b) uses law (2) of AmbientAbelianVarietiesPartIII 3.11(c), whose route takes no class
    (Line/ShiftMetric.lean, Stable.shift_act, with X Standard). 1.7(a) uses law (3) under MetricKit,
    which is AmbientAbelianVarietiesPartIII 3.11(d) (Line/ShiftMetric.lean, shift_norm), not a
    class argument. If that design does not state law (2) without the class, keep the filed
    one-line induction from 3.11(a) and AmbientAbelianVarietiesPartII 5.4(b).
- **C6, the addition (A1)** (Suppliers) goes to AbelianSchemesAndArithmeticModuli A1.5, written by a
  package lane.
  - It never appears on a Needs line here. 1.6's route is T1 from the cited ambient statements, as
    filed; the sentence "(d) is the case A = X over ℂ, L = O(1) …" is a Compare line (the ambient X
    reaches abelian schemes only through AmbientAbelianVarietiesPartIV 2.7(d)).
  - Placement: A2.3, which states Λ(L) and its additivity in each variable, comes after A1.5. So
    (A1) inside A1.5 defines Λ(L) itself and derives its biadditivity from the cube of A1.5 (that is
    what the cube says), with A2.3 a Compare line. Or the lane places it as a new A2.3a citing A2.3.
    Either keeps ASAM's own order.
  - The filed statement was checked (report): for f_i = [m_i] + b_i, rigidity at zero holds since
    f_i(0) = b_i; the two exponents agree under Σm_i = n or L symmetric; the general formula with
    c = Σm_ib_i − nb and exponent (Σm_i − n)/2 is right, and the exponent is an integer.
- **C7, statuses and locators.**
  - Keep the filed status words: definition, T1, "T1 given the cited statements", "T1 given §§…".
  - OAI26lib is cited by file path under lean/OAI/NumberTheory/ShaAV and declaration name, never by
    line. Every filed line locator was checked and lands on the declaration it names (report), for
    example Seed/Small/API.lean (Theory), Seed/Small/Proof.lean (theory, a theorem, not an
    instance), Seed/Trap/Main.lean (the instance), Seed/Auxiliary/Main.lean (the instance; small_span
    and cut are private). None of the 30 files read contains `sorry`.
  - M2 (OAI26TSF) is cited by printed number and page only; the filed "l." numbers are lines of the
    manuscript's source text and are dropped (Final targets, closing record).
  - The tactic files (RankCircuits/Mist, HeckeWeil/Money.lean) are never cited: every numerical side
    condition is written out in the route, as filed.
- **C8, direction of supply and merge order.**
  - Suppliers, all earlier: AbelianTorsorPoints I–II; AmbientAbelianVarieties I–V;
    ArcsAndDiscsOnAmbientAbelianVarieties I–III; SmallSectionsOnAmbientAbelianVarieties I–IV;
    LocalDifferentsThroughEmbeddings I–II; EllipticCurveTorsorPoints (Part I, 3.7(e)) and Part II;
    PressureLawsAndTaggedPackets (Part I) and PressureLawsAndTaggedPacketsPartIII (through
    LocalDifferentsThroughEmbeddings' Notation); on main, AbelianSchemesAndArithmeticModuli (for
    Compare lines and the target of (A1)).
  - Consumer: AbelianTorsorPointsPartV only. No Needs line or scope sentence names it: name it under
    Downstream consumers only. Write comparisons without the word that makes a line a supplier edge.
- **C9, names.** Record each homonym once, at first use, and rename the clashes the filing creates:
  - "frame": frame_w(x) (2.10, Trap/Frame.lean) against frame_S(x, y) (1.6, MixedFormula.lean) —
    both are "frame" in the Lean — against AmbientAbelianVarietiesPartII's frames of lines and
    AmbientAbelianVarietiesPartIII's frame of weights. Rename 1.6's to the mixed scalar (for
    instance mix_S).
  - "probe": 2.13 against SmallSectionsOnAmbientAbelianVarietiesPartIV §14 (Seed/Volume/Probe.lean)
    and EllipticCurveTorsorPointsPartIV §15.
  - "Target": 2.19(a) against SmallSectionsOnAmbientAbelianVarietiesPartIV §7(c), AbelianTorsorPointsPartII
    §13 (target of a marking) and EllipticCurveTorsorPointsPartIV §16. Call 2.19(a)'s a trap.
  - "Theory": the Lean names all three classes Theory (SeedSmall, Trap, Auxiliary). Give them
    names: the seed class, the class of traps, the origin class.
  - "Wide" (2.14) against ResidueWide; "Comparable", "Sep", "centered", "Clear", "Robust", "Step" are
    new here.
  - Letters: S (a shape, 1.5–1.8; a finite set of primes, 3.20–3.21; a subspace, 2.14; a subring,
    2.13); s (the families s(i, a) of 1.2; a real in 2.13, 2.16, 2.18; slack_X(w) in 2.17; a residue
    set in 2.18); g (an automorphism; X.g, the dimension; the sections g_i of 2.14, 2.18); d
    (d : X.Defined F; a shape; a degree in 3.21); e (a pad; X.e of NNData); T (a twist; the maps T_i of
    1.2–1.3); V (V_i of 1.2; a subspace in 1.4; the coefficient field of 2.16–3.21); L (a field; a
    test L ∈ test(x) in 2.14, 2.17; a line bundle in (A1)); H (a budget; the maps H of 1.6); p (a
    prime; param(X) in 2.17; polynomials p_k in 2.11). Give each one meaning per section and write
    g_X for the dimension.
- **C10, the acceptance test.**
  - Suggested.lean states, with `sorry`, the headlines that need only Mathlib, with the simple
    definitions they use:
    - 1.2, the fourth-power lemma (a commutative semiring R, a commutative R-algebra A, submodules
      V_i, R-linear T_i, sets s(i, a) ⊆ A);
    - 1.5(a)–(c), shapes (Mathlib `Nat.sum_four_squares`, module `Mathlib.NumberTheory.SumFourSquares`);
    - 2.11(a), approximate zeros (a ring map L → K into an algebraically closed field, a family of
      `AbsoluteValue K ℝ`, finitely many `MvPolynomial`s);
    - 2.14(a)–(b), Taylor covers, robust Bertini and separation (a field with an ultrametric absolute
      value; Step, TaylorCover, Clear, Separates, Wide, Robust as simple definitions).
  - The class headlines 1.9, 2.19(c), 3.21(b) and G1–G2 speak of ambient abelian varieties, worlds,
    pads, twists, SmallSec and the kits, which are in neither Mathlib nor Tau Ceti (searched). State
    them in Suggested.lean only if the vocabulary can be restated as simple structures with laws as
    fields, agreeing with the suppliers' acceptance files where those exist (as the
    AmbientAbelianVarietiesPartV triage asks); otherwise state them in the README with their OAI26lib
    names and say why. Never sorry'd data, never `set_option`.
  - Add Checks where the filing has none (§§13, 19, 20, 21), for instance X = {0} (g_X = 0: the
    trap's robust clause holds with T.field(V, 0) = V; the auxiliary point is u = 0 with L = V, and
    unramifiedness at p ≥ C is that of V) and S = ∅ in 3.20.

### General statements (binding)

- **G1. The three classes hold with no class argument (new 1.9(b), 2.19(d), 3.21(c)).**
  - *1.9(b).* The class of small sections for a seed holds. Route: 1.9 with MetricKit closed by
    AmbientAbelianVarietiesPartIII 2.6(e).
  - *2.19(d).* The class of traps holds. Route: 2.19(c) with NNData and NNTheory closed by
    SmallSectionsOnAmbientAbelianVarietiesPartII 4.15(b) (class argument SmoothKit; 4.15(c) with
    none); SmoothKit by ArcsAndDiscsOnAmbientAbelianVarietiesPartII 4.19; DiscKit by
    ArcsAndDiscsOnAmbientAbelianVarietiesPartIII 2.14(c) (SmoothKit, MetricKit); MetricKit by
    AmbientAbelianVarietiesPartIII 2.6(e); BertiniTheory by SmallSectionsOnAmbientAbelianVarieties
    4.12(b) (no class argument) or, as the Lean does, AbelianTorsorPoints Part I §16(b) (SmoothKit);
    the class of small sections for a seed by 1.9(b).
  - *3.21(c).* The origin class holds. Route: 3.21(b) with TorusKit closed by
    AmbientAbelianVarietiesPartIV 2.7(b) (DiscKit) or 2.7(e) (none); the class of uniform bounds by
    SmallSectionsOnAmbientAbelianVarietiesPartIV §18 (NNData, CI.Theory, MetricKit, TorusKit,
    NNTheory; CI.Theory by SmallSectionsOnAmbientAbelianVarieties 3.11(c)); the class of traps by
    2.19(d); the seed class by 1.9(b); NNData and MetricKit as above.
  - *Status.* T1 given the closing terms. AmbientAbelianVarietiesPartIII 2.6(e) is T2 there, so the
    three closed forms carry its status until it is T1; say so. Part V's table of class arguments
    ends at exactly these terms, so its triage can cite G1 instead of re-chaining them.
- **G2. The auxiliary point without simplicity (new 3.21(d)).**
  - *Statement.* The conclusion of 3.21(a) holds for every ambient abelian variety X that is
    Standard and Algebraic, not necessarily Simple, under the class arguments of 3.21(b) (with G1,
    under none).
  - *Route.* The filed route of 3.21(b), word for word: no step uses Simple. In the Lean the Simple
    instance is an anonymous binder of the instance (Seed/Auxiliary/Main.lean), the word "simple"
    occurs nowhere in that file, and small_span and cut take no such hypothesis.
  - The filed class 3.21(a) stays as filed, with Simple, since Part V cites it; 3.21(d) implies it.
    The filed sentence "The hypothesis that X is Simple is not used by the proof" becomes this
    target. Status: T1 given the cited statements.

## Final targets

All as filed (whole statements in `filed.md`), at the OAI26lib declarations named, with the ids of
C1 and the citations of C2–C5.

**Layer 1 (filed §§1–9).**
- **1.1** The class of small sections for a seed: fields (1) spanning (budget C(1 + log n) +
  log[K : ℚ] + adelicCost K + 1 on a twist T of X.auto(d) killed by n, T.Defined K 0) and (2) the
  mixed local family (six multipliers, m_0 = 1, every m_j ≤ n, b_0 = 0, fees ≤ 1 at fin e and ≥ C⁻¹
  for some index). Definition. (Seed/Small/API.lean, Theory.)
- **1.2** The fourth-power lemma. T1. (Seed/Small/FourthPower.lean, fourthPower.)
- **1.3** forms_i ⊆ span{SmallSec(1, i, X.act, F, C·log(i + 2))} under MetricKit. T1.
  (Seed/Small/Ordinary.lean, ordinary.)
- **1.4** Descent to a twist. T1 given the cited statements (C5). (Seed/Small/Descent.lean, descend.)
- **1.5** (a)–(c) Shapes: existence for n ≥ 2, m_j ≤ n, Σ m_j² = n². T1. (Seed/Small/MixedFormula.lean,
  Shape, Shape.exists, m, m_le, t, factor.)
- **1.6** (a) The identity in a commutative group; (b) covariance of the raw sections; (c) the line
  of the mixed scalar; (d) raw_S(i; c − ·, nc) ∈ sec(n, 1). T1 given the cited statements; the
  addition (A1) is a Compare line (C6). (Seed/Small/MixedFormula.lean, ratio_mixed, frame, raw,
  raw_act; Seed/Small/MixedLine.lean, raw_mem.)
- **1.7** (a)–(d) Norms of the mixed scalar and the raw sections, with the bounds slack^(±8). T1.
  (Seed/Small/MixedFormula.lean, frame_norm, raw_norm, raw_upper, raw_lower.)
- **1.8** The mixed local family, for F ∈ Amb not necessarily a number field, with C = a·b^8. T1.
  (Seed/Small/Mixed.lean, mixed_local.)
- **1.9** **Headline:** under MetricKit, the class 1.1 holds (constant 3C₀ in (1)). T1.
  **1.9(b)** (G1). (Seed/Small/Proof.lean, theory.)

**Layer 2 (filed §§10–19).**
- **2.10** (a)–(d) Frames at a world, chords and frames, frame transfer, and the polynomial
  equations of the addition graph over F. T1. (Seed/Trap/Frame.lean, frame, frame_dist,
  frame_transfer; Seed/Trap/Graph.lean, Represents, Graph, graph_equations.)
- **2.11** (a) Approximate zeros uniformly over a family of real absolute values; (b) Respects and
  its scaling; (c) at every world for a number field F; (d) continued graphs. T1.
  (Seed/Trap/Approx.lean, approx_zero; Seed/Trap/Continue.lean, Respects, continue_graph.)
- **2.12** Carries and the transfer theorem. T1 given 2.10–2.11. (Seed/Trap/Transfer.lean, Carries,
  transfer.)
- **2.13** Probes, Distinguish and the bound localDiff(L, e) ≤ localDiff(K, e) + C (C = −log ε).
  T1 given the cited statements. Single owner (C4). (Seed/Trap/Different.lean, probe, Distinguish,
  diff_bound.)
- **2.14** Step, TaylorCover, Clear, Separates, Wide, Robust: definitions. (a) The robust minor
  bound; (b) Clear and Separates_(r⁸) for perturbations of size r⁸. T1. (Seed/Trap/Sharp.lean, sharp,
  perturb.)
- **2.15** Segre arrays: definition; (a) the minor bound at a nonarchimedean world; (b) values
  through representatives. T1. (Seed/Trap/Segre.lean, Segre, wedge, value.)
- **2.16** centered, Comparable, Sep, Prepared, PreparedExists: definitions. Under MetricKit,
  PreparedExists implies the class of traps. T1 given 2.13. (Seed/Trap/Prepared.lean, of_prepared.)
- **2.17** TestsExist: definition. Under NNData, NNTheory, SmoothKit, DiscKit and MetricKit,
  TestsExist holds. T1 given the cited statements. (Seed/Trap/Construction.lean, TestsExist;
  Seed/Trap/Tests.lean, tests.)
- **2.18** Under the seed class, BertiniTheory and MetricKit, TestsExist implies PreparedExists, with
  C = 3C_B + 1 and s = r⁸. T1 given 2.14–2.17. (Seed/Trap/Construction.lean, prepare.)
- **2.19** (a) The trap Target(T, n, V, e, r, C, h); (b) the class of traps (no class argument):
  definitions. (c) **Headline:** its instance under NNData, NNTheory, MetricKit, DiscKit, SmoothKit,
  BertiniTheory and the seed class. T1 given 2.16–2.18. **2.19(d)** (G1). (Seed/Trap/API.lean,
  Target, Theory; Seed/Trap/Main.lean.)

**Layer 3 (filed §§20–21).**
- **3.20** Preparing a coefficient field V ⊇ F: adelicCost V and Σ r·log q at most C(1 + log m)²,
  residue-wide at S ∪ {p} for m^a, local differents ≤ C there. T1. (Seed/Auxiliary/PrepField.lean,
  prepField.)
- **3.21** (a) The origin class: for X Standard, Simple and Algebraic, a point u of the twist with
  m²·height(u) ≤ C(1 + log m)², over L with log[L : ℚ] ≤ C(1 + log m), adelicCost L ≤ C(1 + log m)²,
  Unram(L, p) and localDiff(L, e) ≤ C over S, for every prime C ≤ p ≤ m. Definition. (b)
  **Headline:** its instance under MetricKit, TorusKit, the seed class, the class of traps, NNData
  and the class of uniform bounds. T1 given the cited statements (C5). **3.21(c)** (G1). **3.21(d)**
  (G2). (Seed/Auxiliary/Interface.lean, Theory; Seed/Auxiliary/Main.lean, the instance.)

**Relation to the manuscript** (filed §22), one line per difference, at these locators (OAI26TSF):
- §2.3 (from p. 23): the multipliers n = W²(B₀² + a) and the translations (p. 23); Lemma 2.11 and
  the cube step of its proof (p. 23); the models of Raynaud and Mumford in that proof (pp. 23–24);
- §2.4, Lemma 2.13 (p. 28); in its proof the prime chosen by Chebotarev (p. 28), the translated
  theta divisors (p. 29), the roots of unity of a fixed odd prime (p. 30) and the Jacobian bound on a
  model (p. 31).

Difference (iii) must say plainly that the Lean's bounds are weaker than Lemma 2.13's by a factor
1 + log m (m²·height(u) and adelicCost L against ≪ log n), and that Part V is built on the weaker
form.

The headlines as filed are 1.9, 2.19(c) and 3.21(b). The general forms beside them are 1.9(b),
2.19(d), 3.21(c) (G1) and 3.21(d) (G2).

## Suppliers

Earlier in the order of supply (board state in brackets). Each id was read in the supplier's
triage or filing (report).

- **AbelianTorsorPoints** (Part I, base; target #45385, claimed): §16(b), the instance of
  BertiniTheory by the Lean's route (G1, preamble).
- **AbelianTorsorPointsPartII** (target #45386, claimed): §2 (slope_h), §6(a)–(c), (e) (jets of
  forms, linearity, representation on a polydisc, the transversality criterion) — for 2.17.
- **AmbientAbelianVarieties** (design #43359): Notation, 1.1(a), 1.2, 1.4(b) (1.3), 2.6(a)–(b),
  2.7 (2.10(d)).
- **AmbientAbelianVarietiesPartII** (design #43358): 4.1(b), 4.2(a)–(b), 5.4(b) (1.6, 2.10(d)).
- **AmbientAbelianVarietiesPartIII** (design #43370): 1.1 (slacks, elements of F bounded at all
  worlds), 1.2–1.4 (sup, size, peaks, aff, chord; 1.3(a), (c), 1.4(a), (e)), 2.6 (MetricKit and its
  laws (6), (8), 2.6(d), the term 2.6(e)), 2.7(a)–(b) (gap), 2.10 (height), 3.11(a)–(e), 3.11a
  (shift_m, ratio_m, laws (2), (3), the unit property).
- **AmbientAbelianVarietiesPartIV** (design #43368): 1.3 (Params, arcs, SmoothKit), 1.4(b), (d), (e)
  (Disc, discSlack, DiscKit), 2.6 (TorusKit), 2.7(b) and 2.7(e) (G1).
- **AmbientAbelianVarietiesPartV** (target #45362, submitted): 1.1(a)–(c), (e), 1.2(a), 2.7(d), 3.10(e)
  (C2, C3).
- **ArcsAndDiscsOnAmbientAbelianVarieties** (design #43380): 1.3(b), 1.4(c), 1.8(d), 3.17.
  **…PartII** (design #43381): 4.19. **…PartIII** (design #43382): 2.14(c).
- **SmallSectionsOnAmbientAbelianVarieties** (design #43379): 2.5 (Transverse), 3.8 (NNData,
  param, NNTheory), 3.11(c) (CI.Theory), 4.12(a)–(b) (BertiniTheory, its instance).
  **…PartII** (design #43398): 4.15(b)–(c). **…PartIII** (design #43397): Conventions (i)–(iv),
  1.2(b), (d), 2.5, 2.5(b), 2.6, 3.7(a), (c), 3.9(b). **…PartIV** (target #45363, claimed; filed
  numbers): §§1(a)–(h), 2(a), 7(a), (c), 8(b), 9(d), 10(a)–(d), 17(b), 18.
- **LocalDifferentsThroughEmbeddings** (design #43302): Notation, 1.1–1.2, 2.3(a), 2.4(a)–(b),
  3.8(a), (b), (g), 4.10–4.12. **…PartII** (design #43317): 1.3 (and 1.1 through it).
- **EllipticCurveTorsorPoints** (design #43338): 3.7(e) (through C3). **EllipticCurveTorsorPointsPartII**
  (design #43349): 1.1(a).
- **PressureLawsAndTaggedPackets** (Part I; in the merge order) and
  **PressureLawsAndTaggedPacketsPartIII** 3.6: R_K and Unram, through LocalDifferentsThroughEmbeddings'
  Notation.
- On main: **AbelianSchemesAndArithmeticModuli** A1.5, A2.3 (Compare lines for 1.6; target of (A1)).
- **Mathlib** (pinned, found): `Nat.sum_four_squares`; `NormedField.exists_lt_norm_lt` (behind
  ArcsAndDiscsOnAmbientAbelianVarieties 1.3(b)); `AbsoluteValue`, `MvPolynomial`, `Ultrafilter`,
  `Filter.Germ`, `ValuationSubring` (for 2.11(a); the Lean's Approx.lean uses the last three).
- **Tau Ceti** (pinned, found): `PadicComplex.denselyNormedField`,
  `NormedField.exists_lt_norm_lt_of_isAlgClosed` (behind ArcsAndDiscsOnAmbientAbelianVarieties
  1.3(b)).

**Addition requested** (searched by object; report): (A1) to AbelianSchemesAndArithmeticModuli
A1.5 (C6). A package lane writes it.

| Clause of (A1) | Already stated (cite) | Recorded as addition |
| --- | --- | --- |
| the cube and [m]*L ≅ L^(m(m+1)/2) ⊗ ([−1]*L)^(m(m−1)/2), rigidified, with base change | AbelianSchemesAndArithmeticModuli A1.5 (`AbelianScheme.relativeCube`) | none |
| Λ(L) = μ*L ⊗ p₁*L⁻¹ ⊗ p₂*L⁻¹ ⊗ π²*e*L and its additivity in each variable | A2.3 (stated after A1.5; see C6 for placement) | none, or derived in the addition from the cube if placed in A1.5 |
| the mixed multipliers: ⊗_i(f_i*L ⊗ π*b_i*L⁻¹) ≅ f*L ⊗ π*b*L⁻¹ for Σm_i² = n², Σm_ib_i = nb, L symmetric or Σm_i = n, unique rigidified, with base change | nowhere (searched "mixed multiplier", "theorem of the cube", "[m_i]^*", "m_i b_i", "Σ m_i²", the parallelogram form, in every README and Suggested.lean on main and at the open heads, and in Mathlib and Tau Ceti; ASAM A1.5 has only n = m, k = 1 and the sum–difference case) | whole clause, with the filed route |
| the general formula with (id, c)*Λ(L) ⊗ (L ⊗ [−1]*L⁻¹)^((Σm_i − n)/2) | nowhere | with the clause above |

## Consumers

- **AbelianTorsorPointsPartV** (target #45389, available). Its issue cites this part by filed
  number: §1 (the seed class), §9 (its term), §19(b) (the class of traps), §19(c) (its instance),
  §21(a) (the origin class, used as its §10(b)), §21(b) (its instance), and §§4, 9, 21 for the use of
  the place-data instance. Its triage should cite G1 (1.9(b), 2.19(d), 3.21(c)) for its table of
  closed terms, and may use G2. The report records the note.
- **AbelianTorsorPointsPartVI** (target #45390) consumes Part V's headline, not this part.
- No other open target, design, roadmap on main or open pull request cites this part (searched).
- Through Part V, the family's end goal: the class NoSimpleBad of AmbientAbelianVarietiesPartV and,
  through its G1, finiteness of Ш (TateShafarevichFiniteness 2.1). Nothing here proves Ш finite.

## Sources

Recorded in `packages/AbelianTorsorPointsPartIII/sources.toml`. Both sources can be read legally. No
text is missing, and no references request was written.
- **OAI26lib.** The formal library of the authors' repository openai/math, commit 25d68c0, folder
  lean/OAI/NumberTheory/ShaAV.
  - Apache-2.0, licence class author-page, certified. Keyed by Seed/Small/API.lean, the family's
    key name.
  - The other 23 restated files (Seed/Small, Seed/Trap, Seed/Auxiliary) and six located files
    (Polar/Proof, Twist/Bounds, Line/ShiftProof, Line/ShiftMetric, ShaFiniteness/Pad/Global,
    RankCircuits/Place/Complete) were read through the sources service at the same commit for the
    checks. Cited by path and declaration (C7).
- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - From the authors' repository at commit 25d68c0, file paper.pdf. Author-page, certified; the
    same file (sha256) and key as the rest of the family.
  - Printed pages equal page positions (running heads of pp. 22–24, 28–31 checked). For the closing
    record only, never a route input.
- No book or paper is cited for the routes, as filed. Classical comparisons cite roadmaps
  (AbelianSchemesAndArithmeticModuli carries Faltings–Chai, Conrad–Feng and Mumford for A1.5 and
  A2.3; the lane writing (A1) cites those for the cube).

## Risks

- **R1. The suppliers are designs and targets.** Every supplier but AbelianSchemesAndArithmeticModuli
  is a board design or target; SmallSectionsOnAmbientAbelianVarietiesPartIV and AbelianTorsorPoints
  I–II have no triage yet, so their ids may change (C3). None of the family is in
  `merge-order/ORDER.txt`; the order must place all of C8's suppliers before this roadmap and this
  roadmap before AbelianTorsorPointsPartV.
- **R2. The overlap with SmallSectionsOnAmbientAbelianVarietiesPartIII (C4).** If both designs keep
  diff_bound as a statement, the tree has two owners. The note and the fallback of C4 resolve it
  either way.
- **R3. The metric term is T2.** AmbientAbelianVarietiesPartIII 2.6(e) stays T2 in its triage, so
  G1's closed forms carry that status. AmbientAbelianVarietiesPartIV 2.7(e) is T1 given its addition
  (A4); 2.7(b) closes TorusKit without it.
- **R4. Two instances of BertiniTheory upstream.** SmallSectionsOnAmbientAbelianVarieties 4.12(b) (no
  class argument) and AbelianTorsorPoints Part I §16(b) (SmoothKit, the Lean's) both plan one. That
  is for those designs; this part cites one (G1) and must not plan a third.
- **R5. The action calculus has two candidate owners** (AmbientAbelianVarietiesPartV 1.1(b)–(c)
  against SmallSectionsOnAmbientAbelianVarietiesPartIII 3.8a); C3 says to cite the settled one.
- **R6. The acceptance test.** The class headlines need a large ambient vocabulary absent from both
  libraries (C10). A design that restates it as a tower of definitions breaks the principles; one
  that states nothing at the class level leaves the headlines unsigned. C10's fallback says what to
  do.
- **R7. Homonyms** (C9): two different "frame"s in the Lean, three "Theory"s, and S, s, g, d, V, L
  overloaded would make statements ambiguous if kept as filed.
- **R8. (A1) placement** inside AbelianSchemesAndArithmeticModuli (C6): A1.5 cannot cite A2.3. No
  route of this part depends on (A1).
- **R9. Sources.** The library and the manuscript are machine-written and unrefereed. Every filed
  locator was checked against the declarations, and the routes were recomputed by hand where they
  carry arithmetic (report); no route depends on the manuscript or on the collection's tactics.
