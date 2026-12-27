Verdict: part-ii
Name: SimultaneousVerticalRestrictionPartIV
Base: SimultaneousVerticalRestriction
Owner: none

# Simultaneous vertical restriction, Part IV: invariance of the output cuts under spectator matrices, by a row-height bound, four units and a descent along affine lines, and the proof of vertical restriction

Filed as board issue #46554. The design reads the whole filed text in
`packages/SimultaneousVerticalRestrictionPartIV/filed.md`. This brief records the verdict. It binds the design to the
conventions C1–C10 and the general statements G1–G3 below. The report
(`reports/TARGET-SimultaneousVerticalRestrictionPartIV.md`) records the searches and the checks.

The most important items:
- **Verdict.** This is the last of the four parts of the family SimultaneousVerticalRestriction. Its base is Part I (#46177,
  brief on the board's main). Part II (#46287) states vertical restriction as a definition (its 1.7, Definition (4)). Part
  III (#46491, being triaged in parallel) proves the laws of the output other than (D4). This part proves (D4) and the
  theorem. Nothing on main, at an open head, in a board package or in either pinned library owns these objects.
- **C1. Keep the filed numbering.** The section ids are `L.k`, with the filed number k as minor id: Layer 1 = 1.1–1.3,
  Layer 2 = 2.4–2.7, Layer 3 = 3.8–3.11, Layer 4 = 4.12–4.13. The one outside consumer cites §13(b), which becomes 4.13(b).
- **H1 (2.4, filed §4).** For every number field K, finite S, N ≥ 1 and B ∈ Mat_S(K):
  rowHt(B) ≤ max(0, rowHt(N·B) − log N). It is statable at the pins, and `Suggested.lean` states it.
- **H2 (4.13(b), filed §13(b)).** Simultaneous vertical restriction holds, given four hypotheses: the class of place data,
  Soundness, Tight and the joint optimum.
- **G1.** Removing any nonzero scalar x, on rectangular matrices: rowHt(B) ≤ max(0, rowHt(x·B) + log H(x⁻¹)), with H the
  house. This is new clause 2.4(b); its rectangular companion for the splitting is 2.5(b).
- **G2.** Four units over any ring (new clause 2.6(d)). In any ring, x² = 1 and r·x·r = 0 make r + x a unit with
  two-sided inverse x − x·r·x. So every square matrix of even size over any ring is a sum of four units. The filed "left
  inverse" is in fact two-sided.
- **G3.** Vertical restriction holds outright (new clause 4.13(c)). The four hypotheses are discharged by
  LocalDifferentsThroughEmbeddings §3.8(g), SpecializationToCommonQuotientsPartIII §4.2,
  SpecializationToCommonQuotientsPartIV §6.2 and InterpolationByReferenceFlagsPartVI §5.11(d). The filed Remark of §13
  says this; the collection's Lean keeps the four as instance arguments.
- **R1.** Nine suppliers are board-only and outside the merge order: Parts I–III, SpecializationToCommonQuotients II–IV,
  InterpolationByReferenceFlags I and VI, and InternalWeakCurves. None of them cites this part, so there is no cycle.

| Supplier | Board / PR | Order | Used here (filed form → README id, C3) |
| --- | --- | --- | --- |
| SimultaneousVerticalRestriction (Part I, base) | target #46177, brief on board main | not in ORDER | §§2(2), 3 (C1)–(C3), (C6), (a)(ii), (c)(iii), (c)(iv), (d), 6(b), (e), (1)–(3), 8(4), (b)(ii), (d)(iii), 9(3), (4), 10(1), (3), (c), 13(b), 15(2), (g), (h) |
| SimultaneousVerticalRestrictionPartII | target #46287, brief on board main; design #47947 blocked | not in ORDER | §§1(1), (2), (c), 2–7, 4 ((D1)–(D12)), 5(3), (4), 6(b)–(d), 7(1)–(4), 11(c), 12(c), 15(b), 17(2) |
| SimultaneousVerticalRestrictionPartIII | target #46491, claimed (triage in parallel, no brief yet) | not in ORDER | §§1(a), (b), 4(a), 5, 5(a), 6, 6(f), 7, 7(c), 9, 10, 12, 12(e), 15, 15(b), (d), 16(c), 17, 17(a), (c)–(g), 18(b), 19(c), 20(b), (e) |
| HyperfiniteLengthCategories | accepted design | 530 | §§5, 8(b), 10(a), 11(a)–(c) |
| HyperfiniteLengthCategoriesPartII | accepted design | 528 | §§1(b), 2(d), 6(b), 7(b)–(d), 8(e), 14(b)–(d) |
| HyperfiniteLengthCategoriesPartIII | accepted design | 531 | §§1(a), 4, 7, 9(b), (c), 12(a)–(d), 14, 16(d) |
| HyperfiniteLengthCategoriesPartIV | accepted design | 532 | §§3(a), 4(e), 7(a), (e), 10(e), 12(a) |
| HyperfiniteLengthCategoriesPartVI | accepted design | 534 | §10(b), (c) |
| ExtractionOfGaussianFlags | PR #9330 | 627 | §10(c) |
| RestrictionSpacesOfStations | PR #9131 | 625 | §§1(a), (b), 4, 6(a), (b), 12, 12(a) |
| RestrictionSpacesOfStationsPartII | PR #9230 | 636 | §§1(b), (c), 2(a)–(d), 7, 9 (13), 16(b) |
| RestrictionSpacesOfStationsPartIII | PR #9112 | 637 | §§1(a), (b), 2(a), 4(a) |
| LocalDifferentsThroughEmbeddings | PR #9539 | 638 | §8(b) "and its Remark" (= §3.8(b), (g), C5) |
| RestrictionToSynchronizedIntervalsPartII | board package | 656 | §§8, 9(a), (b), 10(a), (b), 11(c) |
| RestrictionToSynchronizedIntervalsPartIII | PR #9483 | 658 | §7(a), (d) |
| RestrictionToSynchronizedIntervalsPartVI | PR #9546 | 661 | §4(b) |
| InternalWeakCurves | design #43396, held | not in ORDER | §1(b) |
| SpecializationToCommonQuotientsPartII | design #47855, blocked | not in ORDER | §§1(a), 2(h)(vii), 4(a), (b), (d), 5(b)(iv) |
| SpecializationToCommonQuotientsPartIII, PartIV | designs #47884, #47885, blocked | not in ORDER | III §4(b); IV §6(b) (Remark of §13; G3) |
| InterpolationByReferenceFlags | design #47862, blocked | not in ORDER | §§2(e), 8(c)–(e), 9(b), (d), 11(a), (b), 13(2), (4), (5), 16(a)(4), (b)(5), 17(a)(4), (b) |
| InterpolationByReferenceFlagsPartVI | target #46420, claimed (brief written, unsubmitted) | not in ORDER | §§10, 11(d) |

## Scope

**Why `part-ii`.**
- The filing is the fourth and last part of the roadmap SimultaneousVerticalRestriction. Part I's brief
  (`packages/SimultaneousVerticalRestriction/target.md`) assigns "the proof of vertical restriction" to Parts III–IV. Part
  III's filing ends with "The continuation proves spectator invariance (D4) and assembles Part II §7(4)". This part is
  that continuation.
- It starts where Part III stops and supplies in the same direction. It uses Part III's mesh minimisers, runs, rounded
  response cores and the laws of out(Z) other than (D4). It adds (D4) and the theorem. Nothing earlier uses it.
- The base is Part I, the family's convention: every later part's Base is Part I (Part II's brief, header).
- The filed name is free: no roadmap on main, no open roadmap pull request and no board package uses it.

**Not a duplicate.** I searched main, every open head (`roadmaps grep`, 20 phrases), the board packages, the filed texts
of the open targets and both pinned libraries by object (report, §2):
- short units, their pilots and convoys, and the moved team;
- the row-height bound after removing a factor, and splitting modulo N;
- sums of four units, and matrices with integral left inverses;
- affine lines of matrices, pre-stable subobjects, and the descent on bounded matrices;
- the law (D4) and the theorem.

None of these is owned elsewhere. The nearest objects are owned elsewhere, and this part cites or compares them:
- the row height and its laws (RestrictionSpacesOfStations §§1.1, 1.20);
- lifts modulo N with a kit (RestrictionToSynchronizedIntervalsPartVI §1.4(b));
- stop and pass, with dim stop + dim pass = dim U + dim V (InternalWeakCurves §1.1(b));
- scalar-stable subobjects and the reduction of stability to integral scalars (HorizontalLengthAndPrimeStencils §3.3).
  That is the scalar case of 3.11(g). It is a comparison, not a supplier, because the filing does not use it;
- interpolation trees and the tree bound (RestrictionToSynchronizedIntervalsPartVI §1.8), another statement than 3.9;
- the minimisers of a submodular function form a sublattice (Tau Ceti `TauCeti.IsSubmodular.isSublattice_minimizers`),
  a comparison in 1.2(e), as filed.

Neither pinned library has a decomposition of a matrix into a sum of units.

**No merge.** I compared the target with every open target and design on the board by object, reading issue bodies as
data (report, §1):
- **SimultaneousVerticalRestrictionPartIII** (#46491) is the preceding part, not an overlap. It owns ≈_g, g₀, M(z), Ψ,
  exact mesh minimisers, runs, rounded response cores and out(Z). It names this part as "the continuation". Neither
  restates the other.
- **CalibrationOfShiftedHeightPartII** (#47029) cites "SVR IV §13(b)". It restates nothing of this part (its files are
  Pas/Cockpit and Assembly). It is a consumer.
- **SimultaneousTranslatedFlags III–VI** (#46405, #46449, #46648, #46808) handle spectator families, pads and branch
  matrices of board functions. These are other objects: none has short units, four summands or the descent.
- **InterpolationByReferenceFlagsPartVI** (#46420), **SpecializationToCommonQuotients II–IV**, Parts I–II and the other
  suppliers in the table are suppliers. None of them cites this part except as a consumer.

**What this part owns.** It has four layers, as filed. The order inside each layer is the one the dependencies force:
- §2 needs §1, §3 needs §§1–2, §5 needs §4, §7 needs §§1, 5, 6, §10 needs §§1, 7, 8, §11 needs §§7–10, §12 needs
  §§3, 10, 11, and §13 needs §12.
- §§4, 6, 8 and 9 need only suppliers. Layers 2 and 3 use no class.

The four layers:
- **Layer 1, short units (1.1–1.3).**
  - 1.1: short units P, σ_P(s), c_P(s), (a)–(d).
  - 1.2: admissible mesh inputs, pool images, costs and Ψ under a short unit, and exact mesh minimisers near their
    moves, (a)–(e).
  - 1.3: weaves, the height and portraits under a short unit; the moved team of a run and its crossing term; the moved
    cuts of out(Z), (a)–(e).
- **Layer 2, matrices over a number field (2.4–2.7).**
  - 2.4: H1, with G1 as (b).
  - 2.5: splitting modulo N, with G1's rectangular form as (b).
  - 2.6: flat matrices and four summands, (a)–(c), with G2 as (d).
  - 2.7: line_(A,B)(m); four short units; affine lines of smaller height, (a)–(e).
- **Layer 3, the descent (3.8–3.11).**
  - 3.8: U⟨f⟩ and the kernel lemmas, (a)–(d).
  - 3.9: a finite tree from a descent rule.
  - 3.10: 𝒯, 𝓗, pre-stable subobjects (H1)–(H3), and the two-point formula, (a)–(e).
  - 3.11: bounded and low matrices, families of successors, dam, sc, preserving U through pin, (a)–(g).
- **Layer 4, the assembly (4.12–4.13).**
  - 4.12: the cuts of out(Z) are pre-stable, (D4), and the twelve laws.
  - 4.13: produced outputs, (a); **H2**, (b); G3, (c).

**Boundaries.**
- This part states no clause of 1.7, Definition (4) of Part II, and no law of an output other than (D4). It cites them.
- It restates no law of rowHt, kits, lifts modulo N, stop and pass, pilots, convoys, weaves, portraits or responses.
  It cites them.
- M1 Theorem 4.14, Lemma 3.11 and Section 5.1 are comparisons only, never route inputs (C2).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Number the sections `### L.k` with the filed number k as minor id: 1.1–1.3 (filed §§1–3), 2.4–2.7 (§§4–7), 3.8–3.11
    (§§8–11), 4.12–4.13 (§§12–13).
  - Keep every clause letter and every named item: 3.10 (H1)–(H3); the Definitions of 1.1, 2.6, 2.7, 3.8, 3.10 and 3.11;
    the laws (D1)–(D12) as Part II names them. So §13(b) is 4.13(b) and §10(H2) is 3.10 (H2).
  - §§4 and 5 have unlettered statements. Label each filed statement (a), so that G1 is 2.4(b) and 2.5(b). G2 is 2.6(d)
    and G3 is 4.13(c). No consumer cites a clause of §4 or §5.
  - The Conventions of the README carry the table filed §k ↦ L.k once.
- **C2. Locators.**
  - M1 (key OAI26BSD) is cited by printed number and printed page, never by a filed "l." number. The filed "l." numbers
    are lines of the filer's own extraction. The pages were read from the running heads; printed page = page position:
    - Theorem 4.14: its standing hypotheses, with the option of invariance under vertical matrices on the spectators
      (p. 122); its head (p. 123); (R) (pp. 123–124); (G)(3) and (G)(4) (p. 124);
    - Lemma 3.11 (p. 32);
    - Section 5.1 (from p. 299). Within it: the expansion of integral scalars in a base, at the end of Section 5.1.2.4
      (pp. 309–310), with its entrywise form for masks with spectator invariance (p. 310); Section 5.1.2.5 (pp. 310–314),
      with Definitions 5.8 and 5.9 (p. 312); Section 5.1.2.6 (p. 314).
  - The filed "Relation to the manuscript" goes to the README's comparison section and to Comparison paragraphs of 2.5,
    2.7, 3.11, 4.12 and 4.13.
  - The library (key OAI26lib, openai/math at commit 25d68c0, folder lean/OAI/NumberTheory/RankCircuits) is cited by
    file path and declaration name, with names unbackticked. All filed `name :line` pairs land on their declarations
    (report, §4). Line numbers are not README locators.
  - Cite the library by these names:
    - Spin: bit, Spin, price, tiny, cheap, unitAt, ready, onSlot, hom, rad, tether, onPool, rise_move, fall_move.
    - Spun: high, fall_high, low_cost, proxy_move, low.
    - Quench: weave_hazy, card, spinCore, height, portrait, objective_move, team, crossing_mass, rounded_fixed, fixed.
      The filed :28 and :34 are the `omit [PlaceAPI] in` lines that open weave_hazy and card.
    - Lump: row_low, lump.
    - Four: Dot, Dot.neg, dot_one, gate, halves, four.
    - Radiate: pit, price_stem, spin_four, notch, chip, ray, rays, small_log, emit.
    - Scratch: ker, legal_ker, ker_le, image_ker, leak_eq, against, scratch, interpolate.
    - Boughs: boughs. Its hypotheses are named ok, done and packet.
    - Lance: trim, taut, whole and its lemmas, hue_stem, log_rays, hue_nn, hue_inv, hue_weights, combine, lance,
      lance_add, lance_mul, legal_lance, Chilled, live, lance_line.
    - Seek: admissible, packet, done, descend, damage, score, Paths and its instance, seek, seek_ray, cheap_wins, quiet,
      add_quiet, cheap_quiet, budget_quiet, fixed.
    - Solver: Fired.chilled (4.12(a)), the field spectator of Fired.dawn (4.12(b)), Fired.dawn (4.12(c)),
      Fired.produced (4.13(a)), solver (4.13(b)).
    - Dawn: the field spectator, which is (D4). Producer: the class Producer.
  - Private declarations: Four.lean bits (cite halves), Radiate.lean base and digit (cite emit), Scratch.lean step
    (cite scratch).
  - The filed Mathlib names exist at the pin: `norm_smul`, `Equiv.Perm.permMatrix` (with `PEquiv.toMatrix`),
    `Fintype.equivOfCardEq`, `Matrix.diagonal_mul`, `Matrix.mul_diagonal`, `AffineMap.lineMap`,
    `AffineMap.lineMap_apply_module`, `Real.log_le_self` and `Matrix.kronecker`.
- **C3. Supplier ids.** Every family supplier keeps its filed number as minor id: its brief's C1, or its design's or
  open head's headings, all checked (report, §3). Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`:
  - Part I: §2 = 1.2, §3 = 1.3, §6 = 1.6, §8 = 2.8, §9 = 2.9, §10 = 2.10, §13 = 2.13, §15 = 2.15. Numbered definitions
    are kept: §2(2) = 1.2, Definition (2), and §15(2) = 2.15, Definition (2).
  - Part II: §§1–7 = 1.1–1.7, §11 = 2.11, §12 = 2.12, §15 = 2.15, §17(2) = 3.17, Definition (2) (spectator matrices).
    §7(4) is 1.7, Definition (4), and §5(4) is 1.5, Definition (4) with (A1)–(A3).
  - Part III, by the family convention, since its brief is not yet written:
    - §§1–8 = 1.1–1.8, §§9–16 = 2.9–2.16, §§17–20 = 3.17–3.20.
    - So §6(f) = 1.6(f), §12(e) = 2.12(e), §15(b), (d) = 2.15(b), (d), §16(c) = 2.16(c), §17(e) = 3.17(e),
      §19(c) = 3.19(c), §20(e) = 3.20(e).
    - Follow Part III's brief when it lands (R2).
  - HyperfiniteLengthCategories: §5 = 2.5, §8 = 3.8, §10 = 4.10, §11 = 4.11.
  - HyperfiniteLengthCategoriesPartII: §1 = 1.1, §2 = 1.2, §6 = 2.6, §7 = 2.7, §8 = 3.8, §14 = 5.14.
  - HyperfiniteLengthCategoriesPartIII: §1 = 1.1, §4 = 2.4, §7 = 2.7, §9 = 3.9, §12 = 3.12, §14 = 3.14, §16 = 4.16.
    §16(d) is the join criterion: ⋁U ⊆[s] W exactly when every U_i ⊆[s] W.
  - HyperfiniteLengthCategoriesPartIV: §3 = 1.3, §4 = 1.4, §7 = 2.7, §10 = 3.10, §12 = 4.12. §10(e) is the invariance
    of moment and pair under an isomorphism.
  - HyperfiniteLengthCategoriesPartVI: §10 = 3.10.
  - ExtractionOfGaussianFlags: §10(c) = 3.10(c). Rounding commutes with cut maps, hence with moves.
  - RestrictionSpacesOfStations: §1 = 1.1, §4 = 1.4, §6 = 1.6, §12 = 3.12. rowHt = log⁺ of the row-sum size N of
    §1.20, as at #9131.
  - RestrictionSpacesOfStationsPartII: §1 = 1.1, §2 = 1.2 (§2(d) is step), §7 = 2.7, §9 = 3.9 (clause (13) kept: the
    radial maps commute with br), §16 = 3.16 (§16(b): dim X(s) = res μ_s in a factory).
  - RestrictionSpacesOfStationsPartIII: §1 = 1.1, §2 = 1.2, §4 = 1.4.
  - RestrictionToSynchronizedIntervalsPartII: §8 = 3.8, §9 = 3.9, §10 = 3.10, §11 = 3.11.
  - RestrictionToSynchronizedIntervalsPartIII: §7 = 1.7 ((a) the discrete mean value, (d) testable types of internal
    maps).
  - RestrictionToSynchronizedIntervalsPartVI: §4(b) = 1.4(b). A lift b of each class mod N·O_K has
    logHouse(b) ≤ log n_K + C₀ + log N.
  - InternalWeakCurves: §1(b) = 1.1(b).
  - LocalDifferentsThroughEmbeddings: §8(b) = 3.8(b) (C5).
  - SpecializationToCommonQuotientsPartII: §N(x) = N.m, with x the m-th letter. So §1(a) = 1.1, §2(h)(vii) = 2.8(vii),
    §4(a) = 4.1, §4(b) = 4.2, §4(d) = 4.4, §5(b)(iv) = 5.2(iv). SpecializationToCommonQuotientsPartIII §4(b) = 4.2
    (Soundness); SpecializationToCommonQuotientsPartIV §6(b) = 6.2 (Tight from Soundness).
  - InterpolationByReferenceFlags: §2 = 1.2, §8 = 2.8, §9 = 3.9, §11 = 3.11, §13 = 3.13, §16 = 4.16, §17 = 4.17. Clause
    numbers are kept: §16(b)(5) = 4.16(b)(5).
  - InterpolationByReferenceFlagsPartVI: §10 = 5.10, §11(d) = 5.11(d), per its brief's C1.
  - Cite suppliers that are board designs or briefs only in the house form the gate accepts: bare `Name id` on *Needs:*
    lines, signed in Dependencies, as the sibling designs do.
- **C4. P(1/2), never bare P.** The effective prime count is P(1/2) of RankAndOrderOfVanishing §4.1 (PR #7620). An archive
  carries it as data (RestrictionToSynchronizedIntervalsPartII §3.10(a)), so it is never a separate hypothesis here. The
  filed §13(b) says this ("the effective prime count enters only as an archive carries it"). No statement imports
  RankAndOrderOfVanishing 4.1(c).
- **C5. The class of place data.** The filed "LDE I §8(b) and its Remark" corrects to LocalDifferentsThroughEmbeddings
  §3.8(b), and to §3.8(g) for the closed term ("the class holds", T1, at #9539). The Remark of §3.8 compares statements
  and states no closed term. This is Part II's C5.
- **C6. The four hypotheses.**
  - In the filed forms, the class of place data (1.1(c)–(d), 1.2, 1.3(b)–(e), 4.12, 4.13), Soundness (1.2(e), 1.3(c)–(e),
    4.12, 4.13), Tight (1.3(e), 4.12, 4.13) and the joint optimum (4.13) are hypotheses, as in the Lean (`variable
    [PlaceAPI]`, `[SQ.Soundness] [SQ.Tight]`, `[SQ.VFSweep]`).
  - The filed forms stay final targets as filed.
  - G3 discharges all four. The Status lines say so in one sentence each: "the filed form takes X as a hypothesis;
    G3's sources discharge it".
  - The filed Remark of §13 becomes the route of 4.13(c).
  - Filed 1.3(a) holds without the class; the Lean has `omit [PlaceAPI] in`.
- **C7. Statuses as filed.**
  - Definitions: 1.1, 2.6 (flat), 2.7 (line), 3.8 (U⟨f⟩), 3.10 (𝒯, 𝓗, pre-stable) and 3.11 (bounded, low,
    successors, dam, sc, preserves).
  - T1: every filed statement, from the cited sections at their own status. The supplier outlines the filing lists
    (InterpolationByReferenceFlags §§1.2(e), 2.8(c)–(e), 3.9(b), (d), 3.11(b), 3.13, 4.16(b), 4.17(a), (b);
    SpecializationToCommonQuotientsPartII §5.2(iv)) are T2 there. The filed T1/T2 meanings are written once in the
    Conventions.
  - G1 and G2 are T1, with two-line routes. G3 is T1 given its four sources.
- **C8. One word, one object** (Notation, once). The filing reuses letters; the README separates them:
  - D is the relative rank (HyperfiniteLengthCategoriesPartIII §3.14) in 1.3, 3.8 and 3.11. The diagonal matrices of
    2.6 must take other letters (for example Π₁, Π₀). E and X of 2.6 likewise clash with the subobject E of 3.8, the input
    X and X(s).
  - τ = σ_P(Γ) (1.3) and the trio τ_p (1.3(d), Part III §2.9) clash. Rename one of them.
  - σ_P(s) (1.1), the embeddings σ of 2.4–2.5, and σ_r of Part II are three objects.
  - b = 1/Q_38000000 is a size. It is not the endomorphism b of 3.8, the leakage allowances b(s, p) of Part II, or the
    band end b_s (InterpolationByReferenceFlags §2.8).
  - r is the internal natural 2^(Qbits_39000000). It is not the station scale r, a region r (Part II), or the R of 3.9.
  - A is the amplitude Q_1100 in 1.1–1.3. It is a matrix in 2.5 and 2.7; write the matrices otherwise or say so locally.
  - line_(A,B)(m) is a matrix. It is not the grain line(a, r, n) of ExtractionOfGaussianFlags §3.10(d).
  - *flat* (2.6) is a matrix property, not the flat zones of RestrictionSpacesOfStations §5.19.
  - The scale *trim* is not the library's trim, which RestrictionSpacesOfStations notes names two roundings.
  - cost_s (Part II) is not the cost of a kit (RestrictionSpacesOfStations §1.4); write kitCost or cost(k) for the
    latter.
  - height(Z) of a core (InterpolationByReferenceFlags §3.11), ht (station height), rowHt and the height function of 3.9
    are four objects.
  - The *tree* of 3.9 is not RestrictionToSynchronizedIntervalsPartVI §1.8's interpolation tree.
  - The library's packet (Seek) is a family of successors; packet also names other objects in the family. The README uses
    the filed words.
  - Library names: short unit is Spin, flat is Dot, line is ray, 𝒯 is taut, 𝓗 is whole, pre-stable is Chilled, bounded is
    admissible, low is done, dam is damage, sc is score, preserves is quiet.
- **C9. The acceptance test (`Suggested.lean`).**
  - H2 is not statable at the pins. Archives, flags, length categories at a scale, R_G, outputs and legality are board
    objects, in neither Mathlib nor Tau Ceti. The module docstring says so.
  - H1 is statable. Define `rowSumSize` and `rowHt` exactly as RestrictionSpacesOfStations' `Suggested.lean` does (the row
    sums Σ_j ‖σ(A i j)‖ maximised over `σ : K →+* ℂ` and rows, then log max(1, ·)), in this roadmap's namespace, and say
    in the docstring that they restate that roadmap's 1.1. Then state, with `sorry`:
    1. H1 (2.4(a)): `[Field K] [NumberField K] [Fintype S]`, `N : ℕ`, `0 < N`, `B : Matrix S S K`; then
       `rowHt B ≤ max 0 (rowHt ((N : K) • B) - Real.log N)`;
    2. G1 (2.4(b)): `B : Matrix m n K` on finite types, `x ≠ 0`; then
       `rowHt B ≤ max 0 (rowHt (x • B) + Real.log (NumberField.house x⁻¹))`;
    3. G2 (2.6(d)), over `[Ring R]`: (i) `x * x = 1 → r * x * r = 0 → IsUnit (r + x)`; (ii) for `[Fintype S] [DecidableEq S]`
       with `Even (Fintype.card S)` and `P : Matrix S S R`, some `M : Fin 4 → Matrix S S R` has `∀ k, IsUnit (M k)` and
       `∑ k, M k = P`.
  - Optional: the filed 2.6(c) over a number field (integrality `IsIntegral ℤ`, `rowHt (M k) ≤ rowHt P + 1`, an integral
    left inverse), and 3.9 (the finite tree, ordinary types).
  - Imports: the Mathlib modules used (`Mathlib.NumberTheory.NumberField.House` and what elaboration needs for matrices,
    units and `Real.log`), never all of Mathlib. No Tau Ceti module is used. No sorry'd data, no `set_option`.
- **C10. Wording for unmerged suppliers.** For suppliers with only a triage brief or a blocked design, write "plans" or "is
  planned to state", never present-tense ownership (Part II's C10). The accepted HyperfiniteLengthCategories designs, the
  RestrictionToSynchronizedIntervalsPartII package and the open pull requests are cited by name and id.

## Final targets

The notation is the filing's ("Notation" paragraph), with the ids of C1 and C3. z is an archive
(RestrictionToSynchronizedIntervalsPartII §3.11(c)). main(z), n, hi, wick and X(s) are those of main(z), and Spect is
the spectator index. The scales are mist < gS < pin < g₀ < trim < g as filed. Every library locator is a file of OAI26lib
under RankCircuits, and every one was checked (C2).

**Headline H1 — row height after removing a natural factor (2.4(a); filed §4).** Let K be a number field, S a finite type
(possibly empty), N ≥ 1 a natural number and B any matrix over K indexed by S × S. Then
rowHt(B) ≤ max(0, rowHt(N·B) − log N), with rowHt as in RestrictionSpacesOfStations §1.1. Nothing else is assumed: B need
not be integral. Library: VF/Forge/Lump.lean (row_low). Status: T1 (RestrictionSpacesOfStations §1.1(a) and `norm_smul`).

**Headline H2 — simultaneous vertical restriction (4.13(b); filed §13(b)).** Assume the class of place data
(LocalDifferentsThroughEmbeddings §3.8(b)), Soundness and Tight (SpecializationToCommonQuotientsPartII §§4.2, 4.4) and the
joint optimum (InterpolationByReferenceFlagsPartVI §5.10). Then 1.7, Definition (4) of Part II holds. That is: for every
archive z, every testable internal type I of the lowest universe and every legal family (X_i) of flags on X(hi), there
is a legal family (o_i) of outputs over all of I with o_i produced from X_i wherever X_i is an admissible input. For such
i, o_i:
- satisfies the twelve laws (D1)–(D12), with one system of leakage allowances;
- has at each slot of the low palette a near-minimiser on the score grid with (F1)–(F4), asserted slot by slot and index
  by index, with no legal choice of these witnesses claimed;
- has height_x(K_x) ≤ₐ energy(X_i) at mist for every Wide x (P2).

The inputs are not restricted to the setup mesh, and the rails are not used. Library: VF/Forge/Solver.lean (solver),
proving the class VF/Producer.lean (Producer). Status: T1 given the four hypotheses; G3 removes them. Comparison: M1
Theorem 4.14 (pp. 123–124), with spectator invariance an option of its standing data (p. 122) returned in (G)(3), (G)(4)
(p. 124). Here (A3) is always asked and (D4) always returned.

**The other filed items** are final targets at the filed generality and status (C7). The filed text states them; they
are not repeated here.

| Id | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| 1.1 | §1 | b; short units; σ_P(s), c_P(s); (a) price ≤ b, Unit, Full, ready; (b) map of σ_P(s) and rad; (c) tether; (d) pool moves | definitions; T1; (c), (d) given place data | VF/Forge/Spin |
| 1.2 | §2 | (a), (b) inputs and pool images ≈_g₀ their moves; (c), (d) cost_s, Ψ invariant; (e) exact mesh minimisers ≈_g₀ their moves | T1; given place data; (e) given Soundness | VF/Forge/Spun |
| 1.3 | §3 | (a) weaves; (b) height; (c) portraits; (d) the moved team and its crossing term; (e) moved cuts of out(Z) | T1; (a) without the class; (c)–(e) given Soundness, (e) Tight | VF/Forge/Quench |
| 2.4 | §4 | H1; G1 as (b) | T1 | VF/Forge/Lump (row_low) |
| 2.5 | §5 | P = A + N·B with integral A, B and height bounds; G1's rectangular form as (b) | T1 | VF/Forge/Lump (lump) |
| 2.6 | §6 | flat; (a) M = D·P·E + X has an integral left inverse; (b) the halves of an even S; (c) four summands; G2 as (d) | definition; T1 | VF/Forge/Four |
| 2.7 | §7 | line_(A,B)(m); (a) price of P ⊗ 1; (b) four short units; (c) the digit split; (d) logSize below b″; (e) lines of smaller height | definition; T1 | VF/Forge/Radiate |
| 3.8 | §8 | U⟨f⟩; (a) the dimension identity (an instance of InternalWeakCurves §1.1(b)); (b) comparison through a kernel; (c) one of many endomorphisms; (d) the kernel of b | definition; T1 | VF/Forge/Scratch |
| 3.9 | §9 | the finite tree of a descent rule | T1 | VF/Forge/Boughs |
| 3.10 | §10 | 𝒯, 𝓗, pre-stable (H1)–(H3); (a)–(d) closure, scalars, the two-point formula, additivity of ver; (e) the line lemma | definitions; T1 | VF/Forge/Lance |
| 3.11 | §11 | bounded, low, successors, dam, sc, preserves; (a)–(g), ending with invariance under every P of normalised price moderate at pin | definitions; T1 | VF/Forge/Seek |
| 4.12 | §12 | (a) cuts of out(Z) pre-stable; (b) (D4); (c) out(Z) compatible | T1; given place data, Soundness, Tight | VF/Forge/Solver; VF/Dawn (spectator) |
| 4.13 | §13 | (a) out(Z) produced; (b) H2; G3 as (c) | T1; given the four; (c) outright | VF/Forge/Solver; VF/Producer |

### General statements beside the filed ones (principle 3)

- **G1. Removing any nonzero scalar, on rectangular matrices (new clauses 2.4(b), 2.5(b)).**
  - 2.4(b) statement: let K be a number field, I and J finite types, B ∈ Mat_(I×J)(K) and x ∈ K with x ≠ 0. Then
    rowHt(B) ≤ max(0, rowHt(x·B) + log H(x⁻¹)), with H the house (Mathlib `NumberField.house`).
  - At x = N ≥ 1, H(1/N) = 1/N, which gives H1.
  - Route (T1): for every σ and row i, Σ_j |σ(B_ij)| = |σ(x)|⁻¹·Σ_j |σ(xB_ij)| ≤ H(x⁻¹)·N(x·B). So
    N(B) ≤ H(x⁻¹)·N(x·B), and RestrictionSpacesOfStations §1.1(a) turns this into the bound.
  - It sharpens RestrictionSpacesOfStations §1.1(b), rowHt(x⁻¹·(xB)) ≤ logHouse(x⁻¹) + rowHt(xB), whose log⁺ clips the
    gain −log N to 0. Its natural home is beside that clause, as a lower scalar law. It stays an own clause here, since
    the filing asks for no addition, with one sentence saying where it would belong.
  - 2.5(b): the splitting of 2.5 holds for P ∈ Mat_(I×J)(K) integral with J nonempty, with log|J| in place of log|S|.
    The route is the filed one, since a row of σ(A) has |J| entries.
- **G2. Four units over any ring (new clause 2.6(d)).** Let R be a ring (associative, with 1).
  - (i) If x, r ∈ R with x² = 1 and r·x·r = 0, then r + x is a unit with two-sided inverse x − x·r·x. Indeed
    (x − xrx)(r + x) = 1 = (r + x)(x − xrx), using x² = 1 and rxr = 0.
  - (ii) For S finite with |S| even, every P ∈ Mat_S(R) is the sum of the four units D·P·D + X, E·P·E − X, D·P·E + 1 and
    E·P·D − 1. Here D, E, X are the 0/1 matrices of 2.6(b), which exist over every ring.
  - (iii) The left inverses B of 2.6(a) are two-sided: M·B = 1 as well.
  - The filed 2.6(a)–(c) are the case R = K, with integrality and the height bound added. G2 is statable at the pins
    (C9).
  - The Lean takes K a number field (VF/Forge/Four.lean), but its identities use only ring axioms.
- **G3. Simultaneous vertical restriction holds outright (new clause 4.13(c)).** 1.7, Definition (4) of Part II is a
  theorem with no hypothesis beyond the archive's data (C4). Route (T1), discharging the hypotheses of 4.13(b):
  - LocalDifferentsThroughEmbeddings §3.8(g): the class of place data holds;
  - SpecializationToCommonQuotientsPartIII §4.2: Soundness, for every station and setup (the seventh headline of its brief);
  - SpecializationToCommonQuotientsPartIV §6.2: Tight from Soundness;
  - InterpolationByReferenceFlagsPartVI §5.11(d): the joint optimum from Soundness and Tight.

  In the same way, 1.1(c)–(d), 1.2, 1.3(b)–(e), 4.12 and 4.13(a) hold with no hypothesis. This is the filed Remark of
  §13. CalibrationOfShiftedHeightPartII, which cites 4.13(b) "under the four assumptions", may then drop them. If any of
  the four sources is dropped by its design, G3 lapses for that hypothesis and the filed forms stand.

No other filed statement is a special case of a more general one that the sources support:
- 1.1–1.3, 2.7, 3.10–3.11 and 4.12 are about one archive's named sizes; their generality is the archive's.
- 3.8 is already stated for every length category at G of every signature, and 3.8(a) is an instance of InternalWeakCurves
  §1.1(b).
- 3.9 is stated for any type, relation and real δ.

## Suppliers

All suppliers are on the board or in an open pull request; the table gives the state of each, and the ids follow C3.

- **SimultaneousVerticalRestriction** (Part I, base; brief on board main):
  - 1.2, Definition (2), the internal P ⊗ 1;
  - 1.3 clones with (C1)–(C3), (C6), (a)(ii), (c)(iii), (c)(iv), (d) (price under a clone);
  - 1.6(b), (e) and Definitions (1)–(3) (the low palette, Good at QS_20000000);
  - 2.8, Definition (4), (b)(ii), (d)(iii) (Unit(p, A), Full from BA = 1);
  - 2.9 (3), (4) (↓, vert);
  - 2.10 (1), (3), (c) (ready families, pilots, their maps);
  - 2.13(b) (pilots of vert A are tethered);
  - 2.15, Definition (2), (g), (h) (convoys, the low and high sides).
- **SimultaneousVerticalRestrictionPartII** (brief on board main):
  - 1.1 (1), (2), (c) (fixture, vf);
  - 1.2–1.7: outputs, A, mist, pin, the score grid, the twelve laws with (D4) and (D8), costs, admissible inputs with (A1)
    and (A3), Pool(s) with 1.6(b)–(d), Φ, near-minimisers, produced outputs, Definition (4);
  - 2.11(c), 2.12(c), 2.15(b);
  - 3.17, Definition (2) (spectator matrices).
- **SimultaneousVerticalRestrictionPartIII** (claimed, ids by C3):
  - 1.1(a), (b) (≈_g);
  - 1.4(a) (g₀, M(z));
  - 1.5 and 1.5(a) (Ψ, its approximate submodularity);
  - 1.6(f) (reduction to the mesh);
  - 1.7(c) (paid minimisers);
  - 2.9 (pairs, trios, constants), 2.10 (runs), 2.12 and 2.12(e) (lag, cell cost, jump);
  - 2.15(b), (d) (rounded response cores), 2.16(c) (crossing mass);
  - 3.17 with (a), (c)–(g) (out(Z), portraits), 3.18(b) (D7), 3.19(c) (D8), 3.20(b), (e) (D12), (P2).
- **HyperfiniteLengthCategories I–VI** (accepted designs; ORDER 528–534):
  - I: 2.5 transfer, 3.8(b) testable types, 4.10(a), 4.11 legality.
  - II: 1.1(b), 1.2(d), 2.6(b), 2.7(b)–(d) small types, 3.8(e) maxima of legal families, 5.14(b)–(d) the Q and QS
    scales.
  - III: 1.1(a) precisions, 2.4, 2.7, 3.9(b), (c), 3.12(a)–(d), 3.14, 4.16(d) joins.
  - IV: 1.3(a), 1.4(e) moves, 2.7(a), (e) d₁, over, leak, 3.10(e), 4.12(a) fitting.
  - VI: 3.10(b), (c) volume units, nd, nowe.
- **ExtractionOfGaussianFlags** (PR #9330): 3.10(c) picks and rounding.
- **RestrictionSpacesOfStations I–III** (PRs #9131, #9230, #9112):
  - I: 1.1(a), (b) rowHt; 1.4 kits; 1.6(a), (b) slots; 3.12(a) ⊆ₐ.
  - II: 1.1(b), (c); 1.2(a)–(d) price, scalar, natMat, logSize, Cheap, step; 2.7 the printing and ver; 3.9 (13);
    3.16(b).
  - III: 1.1(a), (b) scalars and clearing; 1.2(a) integrality at p; 1.4(a) ver of sums and products.
- **LocalDifferentsThroughEmbeddings** (PR #9539): 3.8(b) the class; 3.8(g) for G3 (C5).
- **RestrictionToSynchronizedIntervals II, III, VI** (package, ORDER 656; PRs #9483, #9546):
  - II: 3.8 the staff and its kit, 3.9(a), (b) the camp, wick, hi; 3.10(a), (b) filings with Spect, paramsAt; 3.11(c)
    archives.
  - III: 1.7(a), (d).
  - VI: 1.4(b) lifts modulo N.
- **InternalWeakCurves** (design held): 1.1(b) stop and pass.
- **SpecializationToCommonQuotients II–IV** (blocked designs):
  - II: 1.1 fixtures, 2.8(vii) budgets of vertical maps, 4.1, 4.2, 4.4 portraits, carriers, Soundness, Tight, 5.2(iv)
    depictions.
  - III: 4.2, for G3.
  - IV: 6.2, for G3.
- **InterpolationByReferenceFlags** (blocked design): 1.2(e), 2.8(c)–(e) weaves, 3.9(b), (d) nd, 3.11(a), (b) paid flags
  and portraits, 3.13 (2), (4), (5) vertical maps, 4.16(a)(4), (b)(5), 4.17(a)(4), (b) pools.
- **InterpolationByReferenceFlagsPartVI** (claimed; brief written): 5.10 trios, teams, responses, the joint optimum;
  5.11(d) for G3.
- **Mathlib** (pinned; checked): `norm_smul`, `NumberField.house`, `Equiv.Perm.permMatrix`, `PEquiv.toMatrix`,
  `Fintype.equivOfCardEq`, `Matrix.diagonal_mul`, `Matrix.mul_diagonal`, `Matrix.kronecker`, `AffineMap.lineMap`,
  `AffineMap.lineMap_apply_module`, `Real.log_le_self`, `IsUnit`, and `Matrix.mul_eq_one_comm` (a comparison for (iii)).
- **Tau Ceti** (pinned; checked): `TauCeti.IsSubmodular.isSublattice_minimizers` (Order/Lattice/Submodular.lean), a
  comparison in 1.2(e). Neither library has a sum-of-units decomposition, rowHt, or any object of this part.
- **Additions.** None. The filing asks no supplier for an addition. G1's natural home is RestrictionSpacesOfStations
  §1.1(b); it stays an own clause.
- **Order and cycles.** This roadmap comes after every supplier above, and after Parts I–III. None of them cites this
  part except as a consumer: the briefs of SpecializationToCommonQuotients and InterpolationByReferenceFlagsPartVI list
  it as a consumer, and the filed texts of SpecializationToCommonQuotients II–IV and InterpolationByReferenceFlags I and
  VI do not name it. So there is no cycle.

## Consumers

- **CalibrationOfShiftedHeightPartII** (#47029) cites §13(b), "the theorem that simultaneous vertical restriction holds,
  under the four assumptions named there". That is 4.13(b), and with G3 it is 4.13(c). It is a filed target only: write
  "is planned to cite" (C10).
- Through the family, the collection's end goals on zeros and ranks are ZerosOfEllipticLFunctions and
  RankAndOrderOfVanishing. They are named only, as filed.

No other open target or design cites this part. I searched the open board issues for its name and short form, and the
board's filed texts and briefs (report, §1).

## Sources

| Key | Work | Locators | Licence, status |
| --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, December 19, 2026 edition (M1); openai/math at commit 25d68c0, `preprints/…/paper.pdf` | Theorem 4.14: standing hypotheses (p. 122), head (p. 123), (R) (pp. 123–124), (G)(3), (G)(4) (p. 124); Lemma 3.11 (p. 32); Section 5.1 (from p. 299), the scalar expansion at the end of Section 5.1.2.4 (pp. 309–310), Section 5.1.2.5 (pp. 310–314) with Definitions 5.8, 5.9 (p. 312), Section 5.1.2.6 (p. 314) | author-page (Apache-2.0 repository of the authors), certified |
| OAI26lib | OpenAI, the formal library in the same repository, lean/OAI/NumberTheory/RankCircuits at commit 25d68c0 | VF/Forge/{Spin, Spun, Quench, Lump, Four, Radiate, Scratch, Boughs, Lance, Seek, Solver}, VF/Dawn, VF/Producer; located only: VF/Cost, VF/Forge/{Fired, Cool, Frost} | author-page, certified |

Both are recorded in `packages/SimultaneousVerticalRestrictionPartIV/sources.toml` (0 problems under `sources check`),
under the keys the sibling manifests use. Every text needed was read legally, and nothing is requested. M1 and the
library are machine-written and unrefereed, and M1 is a comparison only (C2). G1 and G2 need no source: their routes are
two lines. A comparison of G2 with the literature on sums of units in matrix rings was considered and dropped: the work
resolves only to a paywalled page, and the design needs no such citation.

## Risks

- **R1. Merge order.** Nine suppliers are board-only and not in ORDER.txt: Parts I–III, SpecializationToCommonQuotients
  II–IV, InterpolationByReferenceFlags and its PartVI, and InternalWeakCurves (held by the operator).
  - This roadmap can enter the merge order only after them.
  - Until they are roadmap pull requests, the section check reports their citations as UNRESOLVED. That is sequencing,
    not a defect (C3 house form).
  - 2.4–2.6 need only RestrictionSpacesOfStations §§1.1, 1.4, RestrictionToSynchronizedIntervalsPartVI §1.4(b) and
    Mathlib. 2.7 adds 1.1, and through it Parts I–II and SpecializationToCommonQuotientsPartII. 3.8 and 3.9 need only
    the HyperfiniteLengthCategories designs, RestrictionSpacesOfStations §3.12, RestrictionToSynchronizedIntervalsPartIII
    §1.7 and InternalWeakCurves §1.1(b).
- **R2. Part III's ids are not fixed.** Its triage runs in parallel, and no brief exists. C3 uses the family convention
  (1.1–1.8, 2.9–2.16, 3.17–3.20). Every Part III clause this filing cites exists in Part III's filed text (report, §3).
  Recheck at design time.
- **R3. G3 rests on four other roadmaps.**
  - LocalDifferentsThroughEmbeddings §3.8(g) is T1 at #9539.
  - SpecializationToCommonQuotientsPartIII §4.2 and SpecializationToCommonQuotientsPartIV §6.2 are headlines of triage
    briefs; their designs are blocked.
  - InterpolationByReferenceFlagsPartVI §5.11(d) is in a brief not yet submitted.
  - If any of them changes, G3 lapses for that hypothesis and the filed forms remain the final targets.
- **R4. A thin acceptance test.** H2 is not statable at the pins. `Suggested.lean` restates rowHt locally, as
  RestrictionSpacesOfStations' file defines it, to state H1, G1 and G2 (C9). If a gate objects to the local definition,
  the docstring names its source roadmap.
- **R5. Inherited outlines.** The T1 routes rest on the supplier outlines listed in C7 (T2 there), as filed.
- **R6. P(1/2).** Archives carry P(1/2) as data (C4), a hypothesis of the strength of the Riemann hypothesis. This part
  never proves that an archive exists and imports no statement of P(1/2).
- **R7. Source quality.** M1 and the library are machine-written and unrefereed. Every filed library locator lands on its
  declaration at commit 25d68c0, and none of the 17 files read contains `sorry`, `admit` or an axiom. The routes go
  through the cited roadmaps. The size comparisons of 1.1–1.3, 2.7 and 3.11 were checked against the named power gaps
  (report, §5).
- **R8. General lemmas in an archive roadmap.** 2.4 (with G1), 2.6 (with G2), 3.8 and 3.9 are general mathematics: of
  number-field matrices, of rings, of length categories and of combinatorics. They stay here, as filed, because the
  filing asks for no addition. A later move upstream would change no consumer, since the one outside consumer cites
  4.13 only.
