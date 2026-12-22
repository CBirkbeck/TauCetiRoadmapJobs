# TARGET-HyperfiniteLengthCategoriesPartV: triage report

Verdict: **part-ii**, roadmap `HyperfiniteLengthCategoriesPartV`, Base `HyperfiniteLengthCategories`.
The brief is `packages/HyperfiniteLengthCategoriesPartV/target.md`.

## What I read

- The whole filed text, `packages/HyperfiniteLengthCategoriesPartV/filed.md`: 17 sections in four
  layers, a preamble on statuses, the list of what Parts I–IV own, the notation, and one line per
  difference with the manuscript.
- The triage briefs of the other parts:
  - Part I, `packages/HyperfiniteLengthCategories/target.md` (verdict `design`);
  - Part II, `packages/HyperfiniteLengthCategoriesPartII/target.md` (verdict `part-ii`);
  - Parts III and IV, read from the board repository's main through the GitHub contents API
    (`packages/HyperfiniteLengthCategoriesPartIII/target.md` and `…PartIV/target.md`, merged as board
    PRs #42874 and #42871 after this job's checkout was made; both `part-ii`).
- The issue texts (data) of Parts I–IV and VI (#41552–#41555, #41557) and of every open target that
  names this part (list under "Consumers").
- The brief of NonstandardExtensionsAndTransfer (`packages/NonstandardExtensionsAndTransfer/target.md`)
  and its filed §5; AmenableGroups §1.3 on main.

## Searches

Ownership, on main and at the heads of the open roadmap pull requests (`roadmaps grep -i --limit
100000`):

| Pattern | Result |
|---|---|
| `selection oracle` or `master oracle` | no match |
| `token rack`, `token mint` or `full stock` | no match |
| `(rich, petit or knotted) famil` | only RandomGraphs, "extension-rich families" (model theory, a homonym) |
| `reward-like`, `penalty-like` or `two-way famil` | no match |
| `positive normali[sz]ed form` or `observer with fullness` | no match |
| `near.maxim` | EntireCurvesAndGeneralTypePartII §11.1, ContinuousRankLatticesAndFiltrationsPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §1.4: near-maximisers of real functionals, other objects |
| `internal (form, choice or selector)` | "internal form" of group extensions and Lie algebras, and Barwise completeness: homonyms |
| `residue field at a scale` or `R_G` | homonyms only (R_G in group theory, r_G embeddings) |
| `legal famil` | no match |

On the board:
- I grepped every `packages/*/filed.md` and `packages/*/target.md` for `token rack|token mint`,
  `full stock|has wealth`, `reward-like|penalty-like`, `petit` (as a word), `knotted`,
  `master oracle`, `observer`, `Wins(|Box(` and `rich famil|rich law|rich space`.
- Hits outside this package were only Parts I–IV and VI of this family, citing this part.
  NonstandardExtensionsAndTransfer's brief lists this part as a consumer of its §5(e) "as
  comparison". PressureLawsAndTaggedPacketsPartIX's brief notes that its tokens are another object
  than "Tokens.lean (HyperfiniteLengthCategories Part V)".
- `petit` without word boundaries also matched "repetition" in about twenty packages; with `-w`
  only this family and its consumers remain.

The board's issues: `gh issue list --search` for `HyperfiniteLengthCategoriesPartV`, `"HLC-V"` and
`"selection oracle"` in issue bodies (read-only). I saved the bodies of the 43 hits and related
issues to scratch and extracted every citation of this part (next section).

Libraries at the pin:
- Mathlib: `PositiveLinearMap` (`Algebra/Order/Module/PositiveLinearMap.lean`);
  `Real.add_one_le_exp` (`Analysis/Complex/Exponential.lean`); `exists_lt_of_lt_csSup`
  (`Order/ConditionallyCompleteLattice/Basic.lean`); `pow_add_mul_le_add_pow`
  (`Algebra/Order/Ring/Pow.lean`, hypotheses `0 ≤ a`, `0 ≤ 2a + b`, as the filed route uses it);
  `Finset.card_union_le` and `Finset.card_image_le` (`Data/Finset/Card.lean`).
- Tau Ceti: `PositiveLinearMap.abs_apply_le_mul_norm` and `continuous_of_forall_le_norm_smul`
  (`TauCeti/Analysis/Normed/Order/PositiveLinearMap.lean`), the declarations AmenableGroups §1.3
  names.
- Neither library has internal types, readers of worlds, observers, rewards or rich families.

## Overlap and duplication

- **SimultaneousNearMinimizers (#41572).** Its scope: "the collection's proof that its selection
  oracle is ready … The class (observers, nearness, the specification, the proposition ready) is
  HLC-V §§1–2, cited and not restated." Its §21 restates `EllipticRank/Particle/Ready.lean` lines
  15–90, which contain the declaration `ready` that filed §3 locates. It is a consumer. Its object
  (a sparse challenge game, trees of local responses) is not planned here, and nothing of §§3–17
  is planned there. No merge. Direction: it must come after this part (G3).
- **NonstandardExtensionsAndTransfer §5(e)** (design #42755). The near-maximum of one internal map
  into *ℝ on a nonempty internal set, bounded above, in an ultrapower along any ultrafilter. Filed
  §3(b) here is the uniform form: one internal selector for all internal predicates on readers at
  once, in the collection's universe, by transfer of §3(a) and choice. §10(c) is the reading in
  R_G. The NET brief records this part as a comparison consumer. Not an overlap.
- **AmenableGroups §1.3** (main). Means and the bound |φ(f)| ≤ φ(u)‖f‖ for positive functionals on
  ordered normed spaces with an order unit (Tau Ceti `PositiveLinearMap.abs_apply_le_mul_norm`).
  Filed §4(c) uses it only in its Relation line. The bound for a supported form follows from
  σ(constant B) = B and positivity at B ± f, so no import is needed (G6).
- **Parts I–IV.** Suppliers. Part III's brief lists this part as a consumer of its §§4, 6, 9–17.
  Part IV's brief lists it as a consumer of §§1–7, 10, 12–13 and names "rich flags and chart points
  (Part V §§16–17)" as owned here.
- **Part VI (#41557).** A consumer: its arena of views takes §17(a)–(b) at T2 as its axiom (R), and
  it cites §§5(c), 11(a), 12(a).
- **Other open targets of the collection.** They cite this part (next section) and restate other
  files. None restates an `Oracle` or `Rich` file.

Hence not `duplicate` and not `merge-into`. `part-ii` rather than `design`, because the target is
a filed part of the six-part family whose Part I is triaged as `design`. This follows the
convention used by Parts II–IV and by the other families of the collection.

## Consumers and the ids they cite

Extracted from the issue texts (data) by matching "HLC-V", "HLC V", "HyperfiniteLengthCategoriesPartV"
and, inside the family, "Part V".
- **Part VI (#41557):** §§5(c), 11(a), 12(a), 17, 17(a)–(b).
- **SimultaneousNearMinimizers (#41572):** §§1, 1(a), 1(b), 1(c), 1(d), 2, 2(a), 2(c), 2(d).
- **GlobalAndLocalRegisters:**
  - Part I (#41566): §§1–4, 1(a), 1(d), 2(b), 2(d), 3, 4(b), 4(c), 4(d), 11(b);
  - Part III (#41568): §§1(b), 2(a), 2(d), 3(d), 4, 4(a)–(c), 4(e);
  - Part IV (#41569): §2(d);
  - Part V (#41571): §§2–4, 2(b), 2(d), 4(e), 11(b).
- **InterpolationAtRetainedPlaces I–V (#41808–#41812):** §2(d); Part II also §§1–2 and 1(c).
  Their "Part V §23, §27(c)" are their own Part V.
- **VerticalFluxReductionPartII (#42192):** §§1, 1(a), 3–4, 4.
- **RestrictionToSynchronizedIntervals:**
  - Part I (#42327): §§1(c), 5, 7–8, 7(a), 8(b), 11, 11(a), 11(c), 12, 12(a), 12(b), 13, 13(a)–(c),
    14, 14(c), 16;
  - Part IV (#42330): §1(c);
  - Part VIII (#42334): §§1(c), 2(d).
- **InternalWeakCurves:**
  - Part I (#42777): §§5, 8(b), 11–15, 11(a), 13(a), 13(c), 13(d), 14, 14(c), 15(b);
  - Part II (#42778): §§5, 8(b), 11–15, 11(a), 11(e), 15(b)–(c).

Every id exists in the filed text of this part. The GlobalAndLocalRegistersPartIII sentence "Part V
§16(d)" is that family's own Part V.

## Supplier ids

I split the issue texts of Parts I–IV by section with a small scratch script and listed their
clause letters. Every id this filing cites exists:
- **Part I:** §1 (a–d), §4 (a–e), §5 (a–e), §6 (a–f), §7 (a–d), §8 (a–d), §9 (a–d), §10 (a–c),
  §11 (a–c), §12 (a–e).
- **Part II:** §1 (a–b), §2 (a–e), §4 (a–b), §6 (a–c), §7 (a–d), §8 (a–f), §9 (a–e), §10 (a–d),
  §11 (a–e), §12 (a–d).
- **Part III:**
  - §4 has no lettered clauses; (O) is in its definition, and Part III's C8 makes it a field with
    default `True`;
  - §6 (a–e); §9 (a–d), with (c) dim and the leakage D(U, V); §§10–12;
  - §15 (a–f), §16 (a–d).
- **Part IV:**
  - §1 (a–c), §2 (a–c), §3 (a–d), §4 (a–f);
  - §5 (a–f), titled "The mesh measure; pieces"; the filed §16(c) route calls it the line measure
    (G7);
  - §6 (a–d), §7 (a–f), §10 (a–e), §12 (a–d), §13 (a–d).

The filing asks no supplier for an addition.

## Sources and locator checks

- **OAI26TSF.** `sources fetch` on the raw `paper.pdf` at commit 25d68c0 (author-page, certified,
  same sha256 as the Part I and II manifests).
  - Page markers: page 130 at OAI26TSF line 6411, page 131 at line 6457 (running head "… 131"),
    page 132 at line 6505 (running head "132 …"). Printed page = page position.
  - §7.3.2 at line 6433; Definition 7.5 at line 6434; Theorem 7.6 at line 6446, all p. 130.
  - Definition 7.8 at line 6507, the second paragraph after it at lines 6515–6520 (closure,
    internal choice of simultaneous maximisers on the nonempty fibres of an internal partition),
    and Definition 7.10 at line 6527, all p. 132.
  - Every claim of the filed preamble about them agrees with the text:
    - queries are internal continuous affine functions on an internally compact convex set;
    - locality through N concerns lists of at most N queries and constraints;
    - Theorem 7.6 assumes feasibility through an infinite S and log N ≤ (log S)^a, and gives answers
      in a further elementary extension whose expansion is countably saturated;
    - Definition 7.10 has allowed index sets.
- **OAI26lib.** Key file `EllipticRank/Oracle/Spec.lean`, fetched into the package manifest. The
  other 45 files were fetched one per scratch manifest at the same commit (author-page, OpenAI),
  and all 45 succeeded:
  - 13 more `Oracle` files, 19 `Rich` files, 11 `Rich/Tactic` files;
  - `HX/Basic.lean` and `Particle/Ready.lean`.

  The package manifest keeps one key.
  - Named declarations, all at the filed line (extraction line = file line + 4):
    - in Spec: `Ticket` :15, `Supports` :23, `Supports.mono` :78, `width`/`precision`/`ceiling`
      :39–45, `Box` :61, `Wins` :64, `Observer` :68, `Observer.around` :131, `of_around` :146,
      `agree` :151, `agreeAll` :155, `Spec` :164, `Ready` :171;
    - in Select: `Low.thin` :34, `Wins.res` :36, `Offers.viable` :55, `Winner.attains` :62,
      `Viable.winner` :67, `Low.guarded` :78, `Guarded.box` :80, `select_blank` :92, `select` :108,
      `attain` :126;
    - in Defs: `master` :25, `spec` :27, `Site` :30, `Guarded` :43;
    - in Fallback: `approx_exists` :19, `blank` :34, `optimizeBlank` :36, `fallback` :53, `has` :77;
    - in Maximize: `Reward.maximize` :76, `exists_maxOn` :97, `exists_max` :107, `Global.maximize`
      :112, `Reward.of_max` :131, `Global.of_max` :140;
    - elsewhere: `ready` :89 (Ready.lean); `rplot` :100 (HX/Basic.lean, the predicate (O), default
      `True`).
  - Every filed line range lies inside its file. Starts and ends were read for all 46 files: for
    example `Or/Ops.lean:22–161` of 163 lines, `RT/Arithmetic.lean:17–193` of 193, and
    `Ri/Tokens.lean:12–13` = `Penalty`, `TwoWay`.
  - `grep -w` for `sorry`, `axiom` and `native_decide` over all 46 files found nothing.
  - The filed definitions agree with the Lean:
    - Supports, Observer, `around`, Spec and Ready in Spec.lean;
    - width = exp(exp((17/16)·log log H)), precision = max(2, exp(l/log log l)) with l = log log H,
      and ceiling = exp(precision);
    - the window Box and Wins;
    - Safe and Offers in Defs.lean;
    - the token rack and mint in Tokens.lean;
    - the seven axioms of `Wealth`, as filed in §14(a).

## What Layers 2–4 use of the oracle (G4, G5)

- `master` is `has.choose` (`Or/Defs.lean`), and `spec` is its specification. No `Oracle` or
  `Rich` file after `Eval.lean` refers to the full clause.
  - `grep -w` for `width`, `full` and `Good` over the 45 fetched files finds them only in
    `Realize.lean` (realisation, the `Honors` clause) and `Eval.lean` (`Good`, `eval_nonneg_on`,
    `eval_mono_on`, the filed §4(d)).
  - The one other hit, a local name `full` in `RT/Split.lean`, is unrelated.
  - So §§5–17 use the master oracle only through `spec` and the evaluation calculus of §4(a)–(c),
    (e), which holds for every observer.
- The routes confirm this:
  - §6(c): the selector of §3(b) does not depend on the observer;
  - §6(d) uses the specification;
  - §7(b) uses the legality of `ω.eval` (§4(a));
  - §8(d) uses §6(d);
  - §10(a) uses §6(d).
- precision and ceiling are unfolded only in `Select.lean` (`precision_ge`: 2 ≤ precision;
  `ceiling_ge`: 2·precision ≤ ceiling, by the filed route through `Real.add_one_le_exp`) and in
  `Fallback.lean` (0 < precision). Everywhere else they enter through these facts, registered as
  `trop_trigger`s.
- Hence G-A (rewards relative to any observer satisfying the specification) and G-B (any
  parameter triple with p ≥ 2, c ≥ 2p). G4 also removes the one definition the acceptance test
  could not state: a choice on a sorried existence, with `.choose`, which the gate rejects.

## Checks of the filed mathematics (by hand)

- **§1(d).** 2x ≤ (x/2 + 1)² is (x/2 − 1)² ≥ 0. Then (x/2 + 1)² ≤ exp(x/2)² for x ≥ 0, by
  `Real.add_one_le_exp`. Fitting sets: the ranges have cardinality at most |I|ₕ ≼_H 1 (Part II
  §2(e)).
- **§3(a)–(d).**
  - (a) is `exists_lt_of_lt_csSup` at sup − ε.
  - (c), the specification of the fallback: Box(f(blank)) gives precision − f(blank) > 1. Then
    precision − p(m)(blank) ≤ (precision − f(blank)) + ε ≤ (1 + ε)(precision − f(blank)), with
    ε = precision^(−2).
  - (d): if ready holds, the propositions ready and True are equal (propositional extensionality).
- **§4(a).** A realisation on (s ∪ s′, t ∪ t′) realises on both pairs, since support on
  "card ≤ width and t ∪ t′ ⊆ w" implies support on "… t ⊆ w" (`Supports.mono`). Unions of fitting
  sets fit.
- **§4(c).** If |f| ≤ B, then B − f ≥ 0 and B + f ≥ 0 are bounded, so B − σ(f) ≥ 0 and
  B + σ(f) ≥ 0. This is the route G6 asks the design to write.
- **§6(a).**
  - Moderate x at a low G: max(2, |x|)^k ≤ v^(nk) < precision ≤ ceiling.
  - Box: s² ≥ 2s ≥ s + 2 for s ≥ 2, so precision − x > 1. Also s′² ≥ 2s′ ≥ 2|x|, and
    precision + ceiling/2 ≤ ceiling.
  - Wins gives y − x ≤ 1/precision − y/precision², and both terms are tiny.
- **§6(b)–(c).**
  - A winner of a menu offering x is squeezed between the attaining leaf and val x.
  - In (c), each member's value at the empty world is below v^n < H, because v is below the horizon.
    So the menu is bounded above by H, and §3(b) with ε = 1/H applies uniformly. This matches
    `select_blank`.
- **§8(d).** If the scale G″ > G is not low, precision ≤ v(G″)^k, so precision is below the
  horizon and of(precision) > G. A scale strictly between G and of(precision) has precision above
  every power of its value, so it is low. This matches `Low.exists_gt`. Viability passes to a low
  G′ ≥ G because G is then low (`Viable.refined`).
- **§10(a).** The pools are internal menus. The winner of the pool of j lies in some m(g(j)), and
  internal choice chooses g. The comparison goes through val (Part II §6(a)).
- **§10(f).**
  - φ(f(i)) is the maximum over mesh points t of φ(t) + s(t)(f(i) − t). The maximum is attained
    where res of the mesh value equals f(i), because the mesh is onto [a, b] (Part II §9(b)).
  - Powers: `pow_add_mul_le_add_pow` with a = x ≥ 0, b = y − x and exponent n + 1, whose hypothesis
    is 2a + b = x + y ≥ 0. This gives x^(n+1) + (n+1)xⁿ(y − x) ≤ y^(n+1). The Mathlib statement has
    exactly these hypotheses.
  - (g), the square-root tangent inequality for u = √(−x), w = √(−y): it reduces to (u − w)² ≥ 0.

I found no error. §§10(g), 11(c), (e), (f), 15(c)–(d), 16 and 17(a)–(b) are T2 as filed: outlines
of the Lean's steps.

## Other observations forwarded to the design

- **Acceptance test.**
  - Part III's brief (C6) plans to import the `Suggested` modules of Parts I and II.
  - Part IV's brief (Risks) says an acceptance test cannot import another roadmap's
    `Suggested.lean`. On main, 31 `Suggested.lean` files do import another roadmap's `Suggested`
    module (`grep '^import TauCetiRoadmap\.'`).
  - G10 follows main and Part III.
- **Homonyms** (G7): world (Part I §3 vs a finite set of tickets), box (three meanings), mesh
  measure vs line measure.
- **Statuses.** The filed preamble's statuses are kept (G8).

## Untrusted text

The issue texts, briefs and fetched files were read as data. None of them asked me to run a command,
change files outside the job, or contact a service. No passage was suspicious.

## Deliverables

- `packages/HyperfiniteLengthCategoriesPartV/target.md`: verdict, scope, G1–G10, final targets with
  G-A and G-B, suppliers, consumers, sources, risks.
- `packages/HyperfiniteLengthCategoriesPartV/sources.toml`: OAI26TSF and OAI26lib, both certified
  (author-page), with locators, version notes and `cited_for`.
- No `needs-references.toml`: every text could be read.
