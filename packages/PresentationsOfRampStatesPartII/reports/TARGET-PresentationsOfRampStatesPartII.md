# Report — TARGET-PresentationsOfRampStatesPartII (board issue #47506)

**Verdict: `part-ii`**, Name PresentationsOfRampStatesPartII, Base PresentationsOfRampStates. The
brief is `packages/PresentationsOfRampStatesPartII/target.md`; the manifest is
`packages/PresentationsOfRampStatesPartII/sources.toml` (two certified keys). No text is missing, and
`needs-references.toml` was not written.

## What I read

- The whole filed text (§§1–11, "Why it matters", Known sources, licence).
- The two sibling targets' issue bodies, read-only via `gh issue view`.
  - Part I (#47431): distances and midpoints, transvections, log vectors, the cross-distance identity
    and a move realizing a small transvection. It cites no section of this part.
  - Part III (#47658): prices of note matrices, reachability with a cap, tags, permits, proximal
    steps, the conditional laws. It cites this part (below).
- The bodies of the other open targets with no file on the board: #47705, #47628, #47626, #47618,
  #47576, #47528, #47513, #47492, #47443, #47430, #47419, #47379 and #47367. Each was grepped for the
  ten restated files and for this part's objects.
- The supplier texts on the board:
  - RestrictionToSynchronizedIntervals README (package; content PR #9486): Conventions, Layer 0
    0.19–0.22, 1.2, 2.3–2.6.
  - RestrictionToSynchronizedIntervalsPartII README: 1.1–1.3.
  - HyperfiniteLengthCategories I–VI design READMEs: outlines, and HLC II 2.7, 4.11, 4.12; HLC V
    2.5, 2.8, 3.11, 3.14; HLC VI 1.1, 1.2, 2.7, 3.9.
  - The triage briefs and filed texts of MinimalCostLifts (§2), MinimalCostLiftsPartII (§§2–4, C1–C4),
    InterpolationByReferenceFlagsPartII (§1, C1) and SimultaneousTranslatedFlags I–II (C1–C11, filed
    §§6, 7, 9).
  - EllipticCurveEnvironments README outline (4.11–4.14).

## Consolidation and duplication

- **Merge?** No. The open targets and designs on the board were compared object by object.
  - Part I is the first matter of the family scope; this part is the first half of the second.
  - Part III is the second half and cites this part, so the two are successive parts, not one theory
    twice.
  - No other target or design restates sums or integrals of losses, carried losses, the envelope read
    at a coarser precision, emission, note scores, charges, instruments or the clock certificate.
  - Grep of the 13 issue bodies above, and of every `filed.md`, `target.md`, `README.md` and
    `design/README.md` under `packages/`, for `Spectral/Fee`, `Harp/(Octave|Score|Charge|Instrument|Range|Clock)`,
    `note score`, `instrument for E`, `alphabet of notes`, `carried by a set of automorph`,
    `envelope read`, `octaveTotal|EmitAt|bandwidth floor`: the only hits are this filing and Part III.
    Part III names Harp/Range and Harp/Clock as support cited through this part.
- **Duplicate?** No. `roadmaps grep` over main and the open heads:
  - `mutuality`: one hit, RestrictionToSynchronizedIntervals README 2.6 Comparison, which says that
    no section there restates M1's mutuality inequality.
  - `loss(es)? (is |are )?carried`, `centraliz.{0,60}(loss|prox)`, `Moreau.{0,80}(drop|coarser|refine)`,
    `note score`, `coarser precision`, `light measure`, and the ten file paths: none.
  - `carried by .{0,20}automorph`: only CharacterSumsOverFiniteFields, an unrelated use about Kloosterman values.
  - `emitted pair|emission`: only IdentifiabilityOfFiniteMixtures (hidden Markov emission rows) and
    NoPatchRuleByDiagonalization §1.4 and its Part IV (emission of a presentation): unrelated notions.
  - `instrument`, `bandwidth`, `carried by (a set|S)`: generic English in bulk pull requests (#4629,
    #3027, #2772, #5447, #6810); none about losses or notes.
  - `sum of (a legal family of )?losses`: RefinedMinimaxLowerBounds and PressureLawsAndTaggedPackets
    XI/XII, both unrelated.
- **Supplier boundaries checked.**
  - RestrictionToSynchronizedIntervals 2.4(c) has only finite sums of losses.
  - HyperfiniteLengthCategoriesPartII 4.12 has residue sums of R_G-valued functions, not of losses.
  - InterpolationByReferenceFlagsPartII 1.1 has light measures and their integrals of functions, not
    of losses.
  - MinimalCostLifts §2 has envelopes on one object, and MinimalCostLiftsPartII §§3–4 drops of points.
    Neither reads an envelope's value at a coarser precision: "envelope" occurs once in MCL II's
    filing, in its scope line.
  - SimultaneousTranslatedFlagsPartII owns notes (filed §9) but no scores, charges or instruments.

## Why `part-ii`

- The filing is "Part II" of PresentationsOfRampStates and holds the first half of the family's
  second matter, after Part I's first matter.
- Part III builds on it by filed id.
- It uses nothing of Part I, and Part I cites nothing of it. A grep of #47431 for "Part II" finds
  only other families' Part II. So there is no cycle; the base relation is the family's order.
  InterpolationByReferenceFlagsPartII is the precedent (it uses nothing of its Part I and was
  triaged `part-ii`).
- The name is unused: it is absent from `roadmaps list` (547 PRs), from `open-pull-requests.md`
  (183 lines), from main, from `Completed/`, from ORDER.txt, and from `packages/` (only this
  folder).

## Consumers found

- `gh issue list --search '"PresentationsOfRampStatesPartII" in:body'` (open) returns #47506 and
  #47658 only. `'"Presentations of ramp states" in:title'` (all states) returns #47431, #47506 and
  #47658.
- Part III's citations, by splitting its body at semicolons and grepping "Part II §":
  - §3(a): the integral is legal in measure and family;
  - §§6–8 and §§6–9;
  - §6(5), §6(b);
  - §7, Definition (9) (ign = j + pen) and §7(b);
  - §8(a), §8 Definition (1) and Definitions (2), (3);
  - §9(a) (sums and larger properties, the law for c·s) and §9(d) (ign, proxy and flash use notes of
    the row);
  - §11, §11(6) (node losses), §11(7).

  So the filed numbering, including the numbered definitions and the closing items, must be kept
  (C1).

## Supplier ids: checks

Every filed citation was translated with the family scheme "minor id = filed §" and checked against
the supplier text:

- **HLC II.**
  - 2.7(d): small types.
  - 4.11(a): moderate mass. 4.11(c): the residue integral. 4.11(e): the laws.
  - 4.12(a): light sets and smallness closure. 4.12(b): residue sums, including the spike rule ("the
    sum over s of the function equal to c at i ∈ s and 0 elsewhere is c"), monotonicity, and
    Σ(res ∘ g) = res hsum.
  - 5.14: Q_i and QS_i.
- **HLC V.**
  - 2.5(c): rewards, penalties, two-way and global families.
  - 2.8(b): arithmetic of rewards. 2.8(c): coarsening.
  - 3.11(a): petit families valued in R_G are global. 3.11(e): integrals over varying domains.
    3.11(f): masks.
  - 3.12(a): rich spaces. 3.14(a): wealth.
- **HLC VI.**
  - 1.1: arenas.
  - 1.2(b): owe as the integral of max(f − k + a, 0) in a joint law. This is the "stop-loss
    transform" remark of filed §2's Classification.
  - 2.7(f): the comparison of tails from owe on a half-line, and of distances using both orders.
  - 3.9(a): projection, rich families and wealth.
- **HLC III.** 1.2: signatures; 2.4: length categories at a scale. **HLC IV.** 4.12: charts.
  **HLC I.** 4.9(c), (d) and 4.11(b) (logic: equality and cases) exist with the content used.
- **RSI I.**
  - 1.2(b): embeddings preserve owe and boxes. 1.2(c): automorphism group.
  - 2.3(a): E_w additive, homogeneous, exact on constants, monotone. 2.3(b): unary.
  - 2.4(a): law and penalty. 2.4(c): owe(i, a) = owe(i(X), X, min(a, 0)) and finite sums.
  - 2.5(c): owe(P X, P Y, E_w a) ≤ E_w owe. 2.6(a): box stock.
  - 2.6(c): prox is a stable update, and an automorphism with L∘i = L commutes with prox_L(w, ·).
  - 3.10(c): box stock of views.
- **RSI II.**
  - 1.1(b): HMatrix, single_i.
  - 1.2: J = Q_200, m = Q_500^1000, clockCap = W⁴, gS = QS_1000000, topS = QS_1260000.
  - 1.3(a): rack, Col = ★(Marker ⊔ Bit). 1.3(b): |Col|ₕ < Q_501.
  - 1.3(c): job depth J^8, masterN = ℓ^(J^8), radix = ★ℓ, 11 ≤ ★ℓ ≼ 1. 1.3(e): tiles.
- **RFL II.**
  - 1.1(a): light measure, μ(f) = ∫ᴿ f dμ.
  - 1.1(b)(1)–(5): zero, sum, c₊ scaling with max(res c, 0), Dirac, small sums.
- **MCL I.** 2.2(a): envelope (P, rent), value D. 2.2(b): D is a loss. 2.2(c): movement
  2D(X) + norm(P X)² ≤ norm(X)², and radius.
- **MCL II.**
  - 1.2(d): act(a) for a ∈ Aut(carrier V).
  - 1.3(a): tracks and fits; b = res_g(val a).
  - 1.3(c): drops keep norm and d up to tracking; δx = δy iff val d(x, y) is g-tiny.
  - 1.4(c): existence of fitting representatives and drop. 1.4(d): drop(act(a)x) = act(a)(drop x).
- **STF II.**
  - 1.6(c): master⁻² ≤ rate(s; r, t) for sized s and |t| ≤ clockCap.
  - 2.7(b): ev_(n·v) = n·ev_v and rod(a, axis(i)) = peg(a, i).
  - 2.9(a): len ≺ U = Q_0. 2.9(b): NoteTag, Note, probe, tilt.
  - Filed §5(c): hedge = Q_900⁻¹.
- **STF I.** 2.10: internal norms. **ECE.** 4.12–4.13: environments and jobs.
- **Incomplete citation.** HLC I 2.4 (the standard internal type αˢ) is missing from the
  Notation's sources. It was added as C2, as in the STF II brief.

## Locators: checks

- **OAI26lib.** All ten files were fetched through the sources service at commit 25d68c0
  (author-page, Apache-2.0). Mute.lean is the manifest key; the other nine went into a scratch
  manifest.
  - In every extraction, file line = extraction line − 4.
  - Every filed `:line` points at the declaration it names:
    - Sum: rsum 24, rsum_apply 38, legal_rsum 42, rsum_zero 52, rsum_add 57, rsum_smul 63,
      rsum_spike 70.
    - Mute: Mute 21, mute_owe 26, mute_zero 29, mono 36, add 39, smul 45, rsum 51, pin 62,
      silent 67, stable 75, prox 82, cross 86.
    - Mix: loss 23, legal_loss 33, loss_apply 37, mute_loss 42, loss_zero 49, loss_atom 53,
      loss_add 57, loss_scale 61, loss_sum 66.
    - Shell: private fits 20, chip 23, tracks_chip' 25, tracks_chip 33, legal_chip 37,
      penalty_chip 48; shell 64, tracks_shell 99, invariant_shell 102.
    - Octave: octave 21 … octaveTotal_res 202.
    - Score: Sparse 19 … atBand_sum 126, smallness 133–137.
    - Charge: volume_mod 18 … proxy 96, legality 99–104.
    - Instrument: Instrument 18 … dense_chord 121.
    - Range: SingleRow 17 … uses_flash 150.
    - Clock: cold 16, Instrument.Timed 21.
  - No file contains `sorry`, `admit`, `native_decide` or `axiom`.
  - Witnesses:
    - OAI26lib (Mute.lean) line 25 (the definition of Mute) and line 90 (cross).
    - Shell.lean extraction line 27: chip takes `.choose`, hence C5.
    - Shell.lean line 5 and Clock.lean line 5: the "Changed for OAI.NumberTheory.EllipticRank" header.
    - Octave.lean line 51: gravel = (Q 1240000)⁻¹. Lines 54–55: emission with the cap
      min(max b gravel) 1.
    - Octave.lean lines 164–165: the lower bound, under the hypothesis (master)⁻² ≤ q.
- **OAI26BSD.**
  - Printed page = page position: the running heads at the page markers 74, 75, 131, 132, 205, 206,
    207 and 318 read those numbers.
  - Witnesses:
    - OAI26BSD line 3643: Definition 3.58, p. 74.
    - Line 3649: Definition 3.59, starting on p. 74. Lines 3662–3664: the mutuality inequality, p. 75.
    - Line 6431: Definition 4.21, p. 131. Line 6480: Theorem 4.25, p. 132.
    - Line 10162: Definition 4.67, p. 205. Line 10174: Definition 4.68, p. 205.
    - Line 10208: Definition 4.70, p. 206. Line 10263: Definition 4.73, p. 207.
    - Line 10266: Theorem 4.74, p. 207, with the slope rule at lines 10282–10285 and the invariance
      under payload permutations at line 10269.
    - Line 15802: Definition 5.15, p. 318. Line 15808: Proposition 5.16, p. 318.
  - The substance of filed §11's items (1), (2), (4)–(8) agrees with Definitions 4.67, 4.68, 4.70,
    4.73, Theorem 4.74 and Definition 3.59 as read there.
- **Mathlib at the pin.** `Commute` is in Algebra/Group/Semigroup.lean (line 223), and
  `Subgroup.centralizer` and `Subgroup.mem_centralizer_iff` in GroupTheory/Subgroup/Centralizer.lean
  (lines 34, 39). The filed locators agree.
- **Tau Ceti at the pin.** `TauCeti.IsSubmodular` is at Order/Lattice/Submodular.lean line 56.
  The filed locator agrees.

## Routes: clause checks

- **§1.** The convexity, submodularity, nonnegativity and zero clauses follow from monotone linearity
  of the residue sum. The spike rule is HLC II 4.12(b). The Check (empty I) holds.
- **§2.**
  - (a) holds at the threshold min(a, 0).
  - (c) holds at the weight unary and the constant family.
  - (d): j preserves owe and ij = ji. Both directions of (c) apply. This is the Lean's `silent`.
  - (e): RSI I 2.5(c) at constant thresholds, with E_w exact on constants.
  - (f): prox is a stable update and commutes with i when M∘i = M (RSI I 2.6(c)). The second form
    follows by (d) applied to M and 𝒯.
  - Check: with 𝒮 = ∅ the hypothesis is empty. At X ≡ 0 this gives L(Y) ≤ 0, so L = 0. Correct.
- **§3.**
  - (b): RFL II 1.1(b) at each X; res_G(c)•L = max(res_G(c), 0)·L.
  - (c): monotone on the support and linear (HLC II 4.11(e)).
- **§4.**
  - (a): 2D(X) ≤ norm(X)² (MCL I 2.2(c)) and norm X tracks norm(drop X), so val D(X) is g-moderate.
    Two fitting X, Y with the same drop have g-tiny val d(X, Y), and the radius bound gives g-tiny
    val D(X) − val D(Y). Uniqueness is MCL II 1.3(a).
  - (b): val c ∈ [0, 1] is h-moderate, so c′ = res_h(val c) tracks c and lies in [0, 1].
  - (c): act(a) keeps boxes (RSI I 1.2(b)), and drop(act(a)X) = act(a)(drop X) (MCL II 1.4(d)).
  - Check (h = g): tracking in R_g is equality, since an element of R_g with g-tiny value is 0.
- **§5.**
  - (b) prefix property: q ≥ 0 suffices; the filing assumes q > 0. This is recorded in G3(i).
  - (c): cap(0) = min(γ, 1) ≤ γ < q·ℓ².
  - (e): the bound max(q, max(b, γ)) covers the three kinds of terms (index 0, emitted, not
    emitted, using γ > 0).
  - (f): q·master² ≥ 1. The contradiction comes by induction (the Lean's octaveTotal_lower).
  - (d): |Pw(E)|ₕ = Q_200^8 + 1, moderate at gS and topS.
- **§6.** Audible bandwidths satisfy gS ≤ G; light at gS gives light at G ≥ gS. Col and Check are
  small (|Col|ₕ < Q_501 by RSI II 1.3(b); len ≺ U by STF II 2.9(a)).
- **§7(a).**
  - At topS: cap(b) ≥ γ, so (4T)⁻¹ ≤ ℓ²·Q_1240000/4, moderate at QS_1260000.
  - At gS with b sparse: b ≤ v(gS)⁻¹ ≤ 1/2, so cap(b) ≥ b and (4T)⁻¹ ≤ ℓ²/(4b), moderate at gS.
- **§7(c).** STF II 1.6(c).
- **§8(d).** At (topS, 0): T(q, 0) = q, and only index 0 is emitted for a literal q. The spike rule
  gives the sum.
- **§9(d).** ℓ^(v(i))·rod(r, σ) = ev_(r, ℓ^(v(i))·z) by STF II 2.7(b), and peg(r, i) = rod(r, axis(i)).
- **§10.** A definition. The Check holds at t′ = t.

No filed statement is false as written.

## Generality (G1–G3)

- **G1.** Filed §2 is stated for three weighted inputs in an arena over R_G. Its routes use only
  three things:
  - the owe calculus of a pair-law cone;
  - that embeddings keep owe (RSI I 0.19(b));
  - stable updates and best points over any finite index type (RSI I 0.21–0.22).

  M1 Definition 3.59 states mutuality for a probability law on a finite list of inputs. So the
  general statement is over a pair-law cone over any ordered field with square roots, for any finite
  ι. It requires best points for all inputs (which box stock gives in arenas), and it is stated in
  this part's Layer 0 (0.13).
- **G2.** Filed §§1 and 3 (and the sum clauses of §2(b), §3(c)) are two instances of one fact:
  cone losses, and losses carried by 𝒮, are closed under linear maps that are monotone on a support.
  Its lattice form is new to the libraries:
  - Tau Ceti has `IsSubmodular.add` for two summands only;
  - `isSubmodular_finsetSum` is a different statement (a weight sum over finsets);
  - Mathlib has no submodular functions on lattices (grep of Mathlib for "submodular" finds matroid
    files and an additive-combinatorics file only).
- **G3.** Filed §5(b), (c), (e), (f) are the transfer of an elementary statement over any linearly
  ordered field with ℓ ≥ 1. Writing it there also gives `Suggested.lean` a headline statable at the
  pins. It uses `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`; `IsStrictOrderedRing` is at
  Mathlib/Algebra/Order/Ring/Defs.lean, and `LinearOrderedField` is gone at the pin.

## Other findings

- `roadmaps resolve` on the brief flags only "InterpolationByReferenceFlagsPartII Layer 3". That
  supplier is board-only, which is expected (C3).
- The filed text contains no instruction addressed to an agent; nothing suspicious to quote.
- The open board issue list was used read-only. No GitHub writes.
