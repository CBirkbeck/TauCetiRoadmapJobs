Verdict: design
Name: ObstructionToMixing
Base: none
Owner: none

# Obstruction to mixing, Part I: stages, shapes and prices; boards, cubes in a length category and the cube obstruction; the one-bit step as a convolution of boxes; retention, regular suites, the decoding automaton and scores; idempotent splittings, tapes, lanes and steps

Filed as board issue #41706. The design reads the whole filed text in
`packages/ObstructionToMixing/filed.md`, which is the specification. This brief records the verdict.
It binds the design to the corrections and conventions C1–C8 and to the general targets G1–G2
below. The report (`reports/TARGET-ObstructionToMixing.md`) records the searches, the library and
manuscript checks, and the clause checks.

## Scope

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | this roadmap, ObstructionToMixing | target #41706 |
| II | ObstructionToMixingPartII | target #41707, available, no file yet |
| III | ObstructionToMixingPartIII | target #41708, available, no file yet |

**Why `design`.** This is Part I of a new three-part family. It continues no roadmap on main, in
an open pull request or on the board, so there is no Base. The family's headline (Part III §21:
the veto, which derives the goal, Part III §21(d), from the sampling property, Part III §21(e)) is
Part III's. Part I owns the finite design and the obstruction the veto ends in. Its own headline is
the cube obstruction, filed §12(c).

**No merge.** I compared the target by mathematical object with every open target and design on
the board (report, "Consolidation"):

- *Parts II and III* are later parts of the same family, filed separately, with disjoint content:
  - Part II: actions of a stock, panel activation, the finite stock of a stage, cables, bridges,
    parades and stakes.
  - Part III: recipes, tables, the rotor, amplifiers, consoles, the rig and laser of a step, the
    cube of a running recipe and the veto.

  Both cite Part I by its filed section numbers (C1), and neither restates a Part I section.
- *No other board package restates a Part I object.* None of the 45 library files behind the
  filed Source lines appears in another package's filed text or brief. Every other mention of
  ObstructionToMixing on the board is a homonym note: SimultaneousFeasibilityOfPrices' shapes,
  ActivationOfProjectedProducts III–V, ArithmeticTensorProductFormula V–VII and X,
  PressureLawsAndTaggedPackets VIII, X and XII, ControlledPermutationNetworks and
  RestrictionSpacesOfStationsPartV. The rest are supplier-side citation tables (HLC I–III,
  SimultaneousArithmeticRealization, ActivationOfProjectedProductsPartII,
  SamplingFromExpandingNets I–II).
- *Different objects with similar names:*
  - ExtractionOfGaussianFlags III–VI work with raw and located cubes of flags, indexed by sets of
    columns. EGF IV has a lattice form of Fano's theorem, not a packing by leakage.
  - VerticalFluxReductionPartIII's "mixing" mixes slips over menus by an approachability strategy.
  - PerfectSamplingAndMixingTimes (main) treats Markov-chain mixing.

  None plans boards of glyphs, cubes of scenes in a length category or the 49-slot code.

**Not a duplicate.** Nothing on main, at the heads of the open roadmap pull requests, on the
board, in the pinned Mathlib or in the pinned Tau Ceti states any of the following:

- the cube obstruction, the 49-slot code or tagged binary idempotents;
- a finite packing by leakage or relative rank;
- shapes with exact price reciprocity, or the two-register coder;
- the tile and score selection, or media of tapes with idempotent lights.

The searches are in the report. TateShafarevichFiniteness (main) names Ш-finiteness as a predicate
and plans none of this.

**What this part owns.** The five filed layers, in the filed order, which is the order the
dependencies force:

- **Layer 1 (filed §§1–7): stages, shapes and prices.**
  - Stages, their envelope and its validity (§1).
  - Hues, shapes and moves (§2).
  - Chips and the two dials P, B with the defect (§3).
  - The leading interaction (§4).
  - Prices, tolls and taxes (§5).
  - Unit, signal and count (§6).
  - Frequencies, grid counts and coarse comparisons (§7).
- **Layer 2 (filed §§8–12): boards, cubes and the cube obstruction.** Every statement holds in
  every length category at every scale.
  - Glyphs and boards (§8).
  - Cubes, a definition (§9).
  - Completions, drops and the joint kernel (§10).
  - Faces and inks (§11).
  - The packing by leakage, the 49-slot code and the cube obstruction (§12).
- **Layer 3 (filed §§13–18): the one-bit step.**
  - Rises (§13).
  - The boxes of a step (§14).
  - Head and tail of the palette (§15).
  - The two-register coder (§16).
  - The assignment of fuel tiles (§17).
  - Tiles (§18).
- **Layer 4 (filed §§19–22): retention, suites, the automaton and scores.**
  - Retention (§19).
  - Regular suites (§20).
  - Clearance and the decoding automaton (§21).
  - Tones and scores (§22).
- **Layer 5 (filed §§23–27): idempotent splittings, tapes, lanes and steps.**
  - Idempotent splittings of abelian groups (§23).
  - Blocks and steps (§24).
  - The tape space (§25).
  - Media and lanes (§26).
  - Diamonds and fibres (§27).

**Boundaries.**

- *Imported, never restated:*
  - HyperfiniteLengthCategories (HLC-I) §§5–7, 9–11;
  - HyperfiniteLengthCategoriesPartII (HLC-II) §§1, 2, 6, 7(d), 12;
  - HyperfiniteLengthCategoriesPartIII (HLC-III) §§7–9, 12–15, 17(b)–(c), 19(b), 20;
  - SimultaneousArithmeticRealization (SAR-I) §§1(a), 3;
  - ActivationOfProjectedProductsPartII (APP-II) §14(e);
  - ApproximateNashEquilibria 3.1;
  - ContinuousRankLatticesAndFiltrationsPartIII 2.1 and 2.3, in the reading of C4;
  - Mathlib.

  The ids are the filed ones, mapped by C3.
- *No length category is constructed* and no statement of the collection's top-level proofs on ranks
  is made. The goal, the veto and NeedsSampling are Part III §21's. SamplingFromExpandingNetsPartII
  §19(b) and HyperfiniteLengthCategoriesPartII §14(e) appear only in the Scope paragraph.
- *The manuscript is a comparison only.* M2's Theorem 12.9 and Lemma 12.12 are statements the
  manuscript makes. The collection's Lean proves a different statement on the same subject, and
  that statement is what this part restates.

## Corrections and generality (binding on the design)

- **C1, section ids.** Parts II and III cite Part I by its filed numbers and clause letters (read in
  their board issues):

  | Citer | Filed sections of Part I cited |
  | --- | --- |
  | ObstructionToMixingPartII (#41707) | §§1–3, 5–8, 13–15, 17–21, 24, 26–27, among them 1(a), 1(c), 3(c), 6(a), 6(c), 7(a), 7(b), 8(a), 13(a), 13(c), 18(a), 19(a), 20(a), 21(a), 26(c), 26(d), 27(c) |
  | ObstructionToMixingPartIII (#41708) | §§1, 6, 8–9, 12(c), 13–15, 17–22, 24, 26–27, among them 8(a), 12(c), 17(c), 19(a), 21(a)–(c), 22(c), 26(c), 27(b)–(c) |

  The family's scheme (the briefs of SimultaneousArithmeticRealization, ActivationOfProjectedProducts
  and PressureLawsAndTaggedPackets) keeps the filed number as the minor id:

  - §§1–7 become 1.1–1.7;
  - §§8–12 become 2.8–2.12;
  - §§13–18 become 3.13–3.18;
  - §§19–22 become 4.19–4.22;
  - §§23–27 become 5.23–5.27.

  The filed clause letters are kept, and a new clause takes the next free letter. Conventions
  carries a table from every filed `§k(x)` to its README id. If a check refuses ids that are not
  contiguous, number contiguously and keep the table. Every target heading has the form
  `### k.n` (worker id rule).
- **C2, citations.**
  - The manuscript (OAI26TSF) is cited by printed number and page, never by lines of
    `build/main.tex`, which the filing gives throughout. I checked every printed number against
    the PDF:
    - Theorem 11.23 "Design for reverse convolution", p. 315;
    - Theorem 12.9 "Obstruction to mixing", p. 338;
    - Definition 12.10, p. 339;
    - Lemma 12.12 and Definition 12.13, p. 340;
    - §12.4.2 "Realizing the kernel diagram by boxes", pp. 341–343, with Definition 12.14 and the
      paragraphs "Widths and volumes of the boxes" and "The volume lost on completing the spectator
      block" (p. 342) and "The convolution for a single bit" (p. 343).
  - The filed comparisons in §§3, 5, 6, 8, 12, 13, 15, 16 and 25 describe these places correctly
    (report). They stay comparisons, introduced as what the manuscript states.
  - The formal library (OAI26lib) is cited by file path and declaration name at commit 25d68c0,
    never by line numbers. The filed Source line ranges become the declaration names listed under
    Final targets. The headline locators of the Scope are `Geo/Relative.lean` `relative` and
    `Production.lean` `production`, where `Geo.relative` is applied.
- **C3, direction of supply and supplier ids.**
  - Needs lines cite only:
    - earlier sections;
    - HLC-I, HLC-II, HLC-III, SAR-I and APP-II;
    - ApproximateNashEquilibria 3.1 and ContinuousRankLatticesAndFiltrationsPartIII 2.1 and 2.3
      (with C4);
    - SieveMethodsAndPrimePatterns §0.11a, or Mathlib instead (C5);
    - Mathlib.

    They never cite Parts II or III, SamplingFromExpandingNetsPartII, HyperfiniteLengthCategoriesPartII
    §14(e) or the manuscript.
  - Suppliers with a README are cited by README id:
    - ApproximateNashEquilibria 3.1 (`exists_isKUniform_ge`) and SieveMethodsAndPrimePatterns §0.11a
      (main);
    - ContinuousRankLatticesAndFiltrationsPartIII 2.1 and 2.3 (pull request #7443).
  - The board suppliers are cited by the ids their briefs fix:
    - SAR-I §1(a) → 1.1(a), §3 → 1.3 (its G1);
    - APP-II §14(e) → 4.14(e) (its recommended scheme);
    - HLC-I, II and III keep their filed `§k(x)` (their C1).

    The design re-checks these when the supplier designs exist.
  - The relations ≼ and ≺ that the filing takes from HLC-II §1 are, by HLC-II's brief (G2),
    ValuationsOfOrderedFields' relations, with their laws in HLC-II §1(b). Cite HLC-II §1(b) for the
    laws used in §§9–10.
  - For dim Π_I U = Σ dim U_i the filing writes "HLC-III §17(c)". This is HLC-III §17(b) with (c),
    since dim is a weight.
- **C4, the Γ-reading of ContinuousRankLatticesAndFiltrationsPartIII, and addition A1.**
  - *The Γ-reading.* §12 needs the relative-rank laws for a valuation with values in a linearly
    ordered abelian group Γ. HLC-III's brief (C4) already files that reading: CRLF-III §§2.1,
    2.2(a)–(f), (h), (i), 2.3, 3.1(a)–(b) and 3.2 for val : L → Γ. Its C9 asks this design to cite
    C4 and not file a second Γ-reading. The design follows C9.
  - *The packing inequality is not in that reading.* Neither CRLF-III (2.1 and 2.3 at the head of
    #7443 and on the board) nor HLC-III states it; the report lists what I searched. HLC-III §19(b),
    peeling, assumes exact kernels ordered by weights, not a bounded off-diagonal leakage. So the
    packing inequality is this target's one supplier addition, **A1** (Suppliers).
  - *Fallback.* If CRLF-III takes neither C4 nor A1, §12(a) states the general form itself with the
    filed route. It then cites HLC-III §8, or HLC-III's own fallback statement of §8(a)–(b), for the
    length-category case. The filing says the addition is "written here", so the text is the same
    either way.
- **C5, Mathlib first for §7.**
  - *freq.* The filing's freq P is the uniform average of an indicator. On a finite type this is
    Mathlib `Finset.dens` (`Mathlib/Data/Finset/Density.lean`: `dens_le_one`, `dens_union_le`,
    `dens_sdiff`), which BooleanFunctionAnalysis on main also uses. Cite those laws, and
    state only what Mathlib lacks, such as the product formula over function spaces (from
    `Fintype.card_pi`).
  - *Grid counts.* The filed route of §7(c) cites SieveMethodsAndPrimePatterns §0.11a (Davenport's
    estimate, n = 1, H = 1). That is correct, but a heavy induction for a one-dimensional count. The
    integers of [l, u] are ⌈l⌉, …, ⌊u⌋, so Mathlib `Int.card_Icc` with `Int.ceil` and `Int.floor`
    gives the bounds directly. Prefer Mathlib; §0.11a may be named as a comparison.
- **C6, statability of `Suggested.lean`.**
  - No definition may rest on a sorried proof. The filed "choices" (the medium of §26 and the
    separators zsep of §22) are therefore not defined by `Classical.choice` from a sorried existence:
    - statements about them are quantified over every medium and every admissible separator (G2);
    - §26(a) states the existence.
  - The cube (§9) needs the internal types, transfer, legality, scales, R_G and length categories of
    HLC I–III. So `Suggested.lean` imports the `Suggested` modules of HLC I–III; 31 roadmaps on main
    import another roadmap's `Suggested`.
  - The library's FW files use `set_option synthInstance.maxSize 4096`. `Suggested.lean` may not, so
    the design checks that its statements elaborate without it.
  - Recommended acceptance test:
    - the headline §12(c), together with G1 and the general packing (if C4's fallback applies);
    - §3(d) reciprocity, §5(a), §6(c), §16(d), §17(c), §20(a), §22(c), §23, §26(d) for every medium,
      and §27(c);
    - only the definitions these need: Stage, shapes, prices, boards, the cube, the coder and the
      medium structure.
- **C7, terminology.** The README names each homonym once in Conventions:
  - *prism* (§23, an additive idempotent of an abelian group) collides with the prisms of
    PressureLawsAndTaggedPacketsPartIII (PrismAPI, Witt prisms), with the prisms of
    ActivationOfProjectedProductsPartIV and with Bhatt–Scholze prisms. Prefer Mathlib's word,
    *idempotent* (`IsIdempotentElem`), and keep "prism" only as the library's name.
  - *mixing* is not Markov-chain mixing (PerfectSamplingAndMixingTimes).
  - *cube* is not ExtractionOfGaussianFlags' cube of flags.
  - *stage* (§1) is not SimultaneousArithmeticRealization's stage or PressureLawsAndTaggedPacketsPartV's.
  - *shape* is not SimultaneousFeasibilityOfPrices' shape.
  - *lanes* has two meanings here: the count 2^(bits + 4cat) of §5 and the tapes of a board in §26.
    The README keeps them apart, as the filing does through §26(d).
  - *pack* (§9) is not Part II's packed piece.
  - *folio* (`Geo/Folio.lean`) is not PressureLawsAndTaggedPacketsPartVIII's folio.
  - *decoder* is not ControlledPermutationNetworks §7's decoder.
  - *length category* is the collection's term, not Gabriel's (HLC-III C7).
- **C8, statuses.**
  - As filed: §9 is a definition; every other section is T1, with §23 "T1 (algebra)".
  - §12's general addition (A1, or its fallback) is justified by its own route.
  - §20(a) cites the sampling theorem at its home, ApproximateNashEquilibria 3.1. The library's route
    goes through `XTR/Empirical.lean` `empirical` instead, an exponential-potential proof of the same
    statement. The design names the difference once.

### General statements beside the filed ones (principle 3)

The filing is already general where it claims to be. Layer 2 holds in every length category at every
scale, and §§7, 10(d), 12(a)–(b) and 23 are stated for arbitrary finite types, objects and abelian
groups. Two further generalisations cost nothing and become final targets beside the filed ones:

- **G1, the stencil inequality (beside filed §12(c)).**
  - *Hypotheses.* G is a scale and C a length category at G with any signature. V is an object
    with ker(id + id) = ⊥, and σ, δ ∈ R_G with σ > 0 and δ ≥ 0. S is a subobject of V, and P_x ≤ S
    and Q_x are subobjects of V for each glyph x ∈ (Fin 16)³. They satisfy:
    - dim S ≤ 48σ + 3δ;
    - D(P_x, Q_x) ≥ σ − 20δ for every x;
    - D(P_y, Q_x) ≤ 11δ for distinct orthogonal x, y.
  - *Conclusion.* 1744·σ ≤ 184631443·δ.
  - *Route.* The filed route of §12(c), word for word, with D = pages(S), X_x = encode(x)(P_x) and
    Y_x = decode(x)⁻¹(Q_x): §12(a), (b) and HLC-III §12(d).
  - *Relation to §12(c).* No stage, scene, ride or hyperfinite iteration occurs. The filed §12(c) is
    G1 applied to sheet, point and ink(red, ·) of §11(e), with δ = signal/pop, which contradicts
    pop > 10⁶.
  - *Library.* The library proves exactly this inside `FW/Stencil.lean` `Cube.absurd`, after the
    cube has supplied the hypotheses. Part III builds a cube and then applies §12(c). G1 is the form
    a later roadmap can use without a cube.
- **G2, every medium and every separator (beside filed §§22 and 26–27).**
  - *Media.* The library defines `Medium` as a structure, proves `hasMedium` and then picks
    `medium := (hasMedium p).some`. Every route of §26(b)–(d) and §27 uses only the axioms of a
    medium and its cardinality lanes(blank). So they hold for every medium of p, and the chosen one
    is an instance. §26(a) stays the existence statement.
  - *Separators.* §22(a)'s decomposition and continuity, and §22(b)–(c), hold for every function
    zsep with abs(zsep) ≤ 1 and the two filed inequalities. The chosen zsep is again an instance.
  - *Consequence.* The family needs no choice for these two, and C6 is met.

## Final targets

Each filed section is a final target at the filed generality, with the filed status. `filed §k(x)`
is the section and clause of the filed text, which states each one in full. The Lean locators are
files and declarations under `lean/OAI/NumberTheory/EllipticRank` at commit 25d68c0. Every file has
no sorry and no axiom, and every filed line range lies inside its file (report). Notation is as
filed: N ≥ 2^40 a power of two, A = N^500, d = N^200, s = exp(−N^40), w = N^100, marker = N^120,
spec = N^140, cat = N^90.

**Layer 1.**

1. **Stages and their envelope** (filed §1; `Geo/Envelope.lean` `envelope`; `Geo/Stage.lean`
   `Stage` and its constants; `Geo/Hierarchy.lean` `s_rule`, `zmin_rule`, `M_rule`, `eps_rule`,
   `valid`, `grid_budget`, `cat_reserve`, `lane_budget`). (a) the four comparisons; (b) e(p) is
   valid in SAR-I's sense; (c) the three lane budgets. T1.
2. **Hues, shapes, moves** (filed §2; `Geo/Shape.lean` `Shape`, `bits`, `finish`, `erase`, `Move`,
   `finish_move`, `fog_move`, `erase_move`). The move laws, and finish and erase as moves. T1.
3. **Chips and the two dials** (filed §3; `Geo/Chip.lean`, `Geo/Pitch.lean` `P`, `B`, `defect`,
   `Move.P_eq`, `Move.B_eq`, `Move.defect_eq`, `Move.reciprocity`). (a) the exponential identities;
   (b) the bounds near path; (c) P, B ∈ [3/2, 5/2], with 2 + 20·path(cat) ≤ P and B ≤ 2; (d) the
   move formulas and exact reciprocity P(t)B(s) − q(k)P(s)B(t) = x(k)·defect(erase_i s). T1.
4. **The leading interaction** (filed §4; `Geo/Defect.lean` `pair_nonneg`, `pair_hi`, `estimate`,
   `nonneg`, `defect_rule`). (a)–(c), ending with 0 ≤ defect ≤ N^(−139) for every shape. T1.
5. **Prices** (filed §5; `Geo/Price.lean` `lanes`, `price`, `toll`, `tax`, `ratio_toll`,
   `price_le`, `loss`, `clear_loss`, `fog_loss`, `fog_lead`). (a) the ratio identity
   (1 − toll)^d(1 − tax)^8; (b) the two-sided loss bounds; (c) the three loss regimes and the fog
   lead. T1.
6. **Unit, signal, count** (filed §6; `Geo/Tuning.lean` `unit`, `signal`, `count`, `near_clear`,
   `near_unit`, `price_le`, `lanes_load`, `signal_eq`, `count_erase`, `lead_fog`). (a) Close to
   unit; (b) d·path(spec)·pair/4 = signal·count; (c) the fog-full drop:
   abs(1 − price/unit − signal·count) ≤ N^(−43). T1.
7. **Frequencies, grid counts, coarse comparisons** (filed §7; `Geo/Freq.lean` `freq` and its
   laws, `freq_pi`; `Housing/Rate.lean` `floor`, `ceil`; `Geo/Occupancy.lean` `knotOccUp`,
   `knotOccClose`). (a)–(c) as filed, with C5. T1.

**Layer 2** (every scale G, signature, length category C at G, object V, internal stage p).

8. **Glyphs and boards** (filed §8; `FW/Board.lean` `Glyph`, `Glyph.cross`, `Glyph.Orthogonal`,
   `Compat`, `Board`, `push`, `push_zero`, `push_add`, `push_comm`, `push_move`; `FW/Vertex.lean`
   `terminal`, `one`, `pair`, `one_push`, `pair_push`, `count_terminal`, `count_mark`, `count_rb`).
   (a) the push laws; (b) terminal, one and pair, and their completions; (c) count(terminal) = 48,
   with the other two counts. T1.
9. **Cubes** (filed §9; `FW/Cube.lean` `Scene`, `Scene.push`, `Scene.Pending`, `pop`, `Skeleton`,
   `Pack`, `Cube`). Skeletons, packs and cubes exactly as filed. Definition.
10. **Completions, drops, the joint kernel** (filed §10; `FW/Ride.lean` `ride`, `legal_ride`,
    `ride_in`, `ride_short`, `ride_natural`, `ride_comm`, `drop`, `drop_bill`, `drop_bound`,
    `ride_drop`; `FW/Joint.lean` `joint_paid`, `joint`). (a)–(e) as filed. (d) is the
    length-category bound res(I)·dim clip(H) ≤ dim D for any G-small I. T1.
11. **Faces and inks** (filed §11; `FW/Face.lean` `fog_bill`, `arm_bill`, `common_lower`,
    `common_upper`; `FW/Ink.lean` `sheet`, `ink`, `point`, `sheet_bound`, `mark_bound`,
    `mark_incident`, `contrast`, `diagonal`, `off`). (a)–(e) as filed. T1.
12. **The cube obstruction** (filed §12; `FW/Stencil.lean` `finite_peel`, `Pattern.encode`,
    `Pattern.decode`, `Pattern.pages_dim`, `Pattern.fits`, `Pattern.read`, `Pattern.closed`,
    `Pattern.diagonal`, `Pattern.away`, `Cube.absurd`).
    - (a) Packing by leakage: #ι·(r − #ι·e) ≤ dim D. This is the specialisation of A1, or of C4's
      fallback.
    - (b) The 49-slot code: dim pages(X) = 49·dim X; decode(x)∘encode(y) = (cross(x, y) − 1)·id;
      the diagonal and off-diagonal clauses.
    - **(c) Headline of Part I.** For every scale G, signature, length category C at G, object V
      and internal stage p, there is no cube.

    T1.

**Layer 3** (for a rise r: src → dst along a hue by one).

13. **Rises** (filed §13; `Geo/Rise.lean` `Rise`, `t`, `u`, `h`, `I`, `alpha`, `price_ratio`,
    `alpha_rule`, `aspect_lo`, `aspect_hi`, `I_bound`, `lanes_bound`, `reserve`). (a)–(c). T1.
14. **The boxes of a step** (filed §14; `Geo/Laser.lean` `band_rule`, `band_close`,
    `retained_close`, `retained_ge`, `row_split`, `side_K`, `side_volume`, `T_rule`,
    `field_width`, `joint_width`, `rate_rule`, `bypass_rule`). (a)–(b). T1.
15. **Head and tail of the palette** (filed §15; `Geo/Fraction.lean` `beta_rule`, `cols_close`,
    `R_close`, `C_close`, `rows_fit`, `good_close`, `good_fit`, `good_price`, `pack`). All the filed
    bounds. T1.
16. **The two-register coder** (filed §16; `Geo/Funnels.lean` `width_range`, `buckets_le`,
    `no_emit`, `no_take`, `capacity_bound`; `Geo/Engine.lean` `pair_inj`, `pair_ok`, `step_live`,
    `send_stamp`, `send_mono`, `send_range`, `track`, `step_inj`). (a)–(d). (d) is the injectivity
    of (send, step) on live states, via Mathlib `Nat.ModEq.eq_of_abs_lt`. T1.
17. **Assignment of fuel tiles** (filed §17; `Geo/Assign.lean` `reg_live`, `state_succ`,
    `state_prefix`, `assign_mono`, `assign_inj`, `tail_inj`, `card_tail`). (a)–(c). (c): the pair
    (assign, tail) is injective, and there are at most s^80000·I tails. T1.
18. **Tiles** (filed §18; `Geo/Tiles.lean` `cx_eq`, the `_bound` lemmas, `xmid_gap`,
    `cx_unique`, `keepZ_iff`, `ymid_track`, `cx_shift`). (a)–(d). T1.

**Layer 4.**

19. **Retention** (filed §19; `Geo/Retention.lean` `z_retention`, `tile_retention`,
    `x_retention`, `x_retention_ge`, `shift_retention_le`). (a)–(b) for fine n. T1.
20. **Regular suites** (filed §20; `Geo/Sample.lean` `Regular`, `regular`, `Covered`,
    `uncovered`). (a) a regular suite exists for fine n ≤ s^(−10000), by ApproximateNashEquilibria
    3.1 applied to f and 1 − f. (b) the uncovered frequency is ≤ A^(−130). T1.
21. **Clearance and the decoding automaton** (filed §21; `Geo/Clarity.lean` `stamp_bound`,
    `face_bound`, `unclear`, `loss`, `boosted_bound`, `boosted_probe`, `robust`;
    `Geo/Decoder.lean` `scan`, `scan_start`, `scan_final`, `scan_next`). (a)–(c). T1.
22. **Tones and scores** (filed §22; `Geo/Tone.lean` `zsep_exists`, `zTone_dom`, `yTone_gap`;
    `Geo/Score.lean` `xScore_add`, the `_cont` lemmas, `zScore_dom`, `yScore_gap`, `select`).
    (a)–(c). (c) is the selection: the scores recover j and assign(a, j). With G2. T1.

**Layer 5.**

23. **Idempotent splittings** (filed §23; `Geo/Prism.lean` `Prism`, `mass`, `write`, `Apart`,
    `write_comm`, `mass_black`, `mass_full`, `mass_prod`, `mass_repeatOn`, `mass_other`,
    `mass_of`). The write identities, commutation of writes under apartness, and the mass formulas
    with Nat.card. Needs Mathlib `IsIdempotentElem.isCompl` and `Submodule.prodEquivOfIsCompl`
    (`LinearAlgebra/Projection.lean`) over ℤ. Terminology per C7. T1.
24. **Blocks and steps** (filed §24; `Geo/Folio.lean` `Block`, `Block.Compat`, `card_board`,
    `card_step`, `slide_id`, `slide_t`, `push_pending`, `push_block`). 1 ≤ #boards ≤ A²,
    #steps ≤ A³, and the slide laws. T1.
25. **The tape space** (filed §25; `Geo/Frames.lean` `spread`, `detect`, `detect_self`,
    `mass_redLight`, `mass_other`, `tape_apart`, `lights_apart`, `lights_mass`, `space_card`).
    detect∘spread = cross; masses 2 and 2^47; apart lights; mass(lights a) = rank(a);
    #Space = lanes(blank). T1.
26. **Media and lanes** (filed §26; `Geo/Medium.lean` `Medium`, `hasMedium`; `Geo/Lanes.lean`
    `On`, `Cylinder`, `split`, `source`, `target`, `card_dbl`, `lanes_dbl`, `card_lane`).
    (a) a medium exists; (b)–(d) for every medium (G2), among them #lanes(s) = lanes(s) for every
    board. T1.
27. **Diamonds and fibres** (filed §27; `Geo/Swap.lean` `mix`, `Link`, `Compat.link`,
    `Compat.bridge`, `Diamond`, `make`, `flip`, `on_mix`; `Geo/Fibers.lean` `card_rest`,
    `bypass_src`, `bypass_dst`, `chart`, `pass_eq`). (a)–(c) for every medium (G2). T1.

**General targets.**

28. **G1, the stencil inequality** (above). T1.
29. **G2, every medium and every separator** (above). T1.

## Suppliers

Ids are the filed ones, mapped by C3. "Board design" means a design job on the board with no
README yet; none of these is in the merge order yet.

- **HyperfiniteLengthCategories** (board design #42849): internal types, ★ and transfer (§5);
  internal maps, [n] = ★(Fin n) and the hyperfinite cardinality (§6); ℕˢ and ℝˢ (§7); legal
  families (§§9–11).
- **HyperfiniteLengthCategoriesPartII** (board design #42868):
  - the laws of ≼ and ≺ (§1(b); the relations themselves are ValuationsOfOrderedFields', by its G2);
  - scales and G-moderate elements (§2);
  - R_G and res (§6);
  - G-small types (§7(d));
  - residue sums (§12).
- **HyperfiniteLengthCategoriesPartIII** (board design #42875):
  - leakage and modularity (§§7–8);
  - objects and subobjects (§9);
  - maps, images, preimages, kernels, rank–nullity and D(f(U), V) = D(U, f⁻¹V) (§12);
  - injectivity criteria (§13);
  - leakage of subobjects (§14);
  - products with single and eval (§15);
  - the dimension of a product (§17(b)–(c));
  - peeling (§19(b));
  - iterated composites with their costs (§20).
- **SimultaneousArithmeticRealization** (board design #42823): environments and validity, §1(a)
  → 1.1(a); Up and Close with their laws, §3 → 1.3 (`Housing/Ratio.lean`).
- **ActivationOfProjectedProductsPartII** (board design #42698): knots, with the bound, cover,
  gap and uniqueness, §14(e) → 4.14(e) (`Apex/ACT/Knot.lean`).
- **ApproximateNashEquilibria** (main), **3.1**, the sampling theorem `exists_isKUniform_ge`.
  - *Statement there.* A finite family J of [0, 1]-valued functions, a mixed strategy x, ε > 0 and
    log #J < 2kε² give a k-uniform x′, inside the support of x, with x·f − ε ≤ x′·f for every f ∈ J.
  - *Use here.* §20(a) applies it to the 2·#(Pass × [0, n)^d) functions f and 1 − f, with x
    uniform on designs, k = tests and ε = A^(−47). I checked that the hypothesis holds
    (log #J ≤ log 2 + A^47 < 2·A^306). This is a citation, not an addition.
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443; position 7 of the merge
  order): relative ranks 2.1(b), (d), (e) and 2.3, in the Γ-reading filed by HLC-III's brief (C4).
  This design cites that reading and files no second one (C4 here; HLC-III C9).
  - **Addition A1** (new clause of 2.3, e.g. 2.3(d); the next free letter):
    - *Hypotheses.* L is a lattice with least element ⊥, Γ a linearly ordered abelian group, and
      v : L → Γ an isotone valuation, that is, modular and increasing. Put
      rel(x, y) = v(x) − v(x ⊓ y). ι is a finite index set of size n, and D, X_i, Y_i ∈ L with
      X_i ≤ D, e ≥ 0, rel(X_i, Y_i) ≥ r for every i, and rel(X_j, Y_i) ≤ e for i ≠ j.
    - *Conclusion.* n·r − C(n, 2)·e ≤ v(D) − v(⊥), hence n·(r − n·e) ≤ v(D) − v(⊥). Natural
      multiples are repeated addition in Γ.
    - *Route,* as filed. Order the indices and let U_j be the join of the first j of them. Then:
      - rel(U_j, Y_i) ≤ j·e, by rel(a ⊔ b, c) = rel(a, b ⊔ c) + rel(b, c) and 2.1(b), (e);
      - v(U_j ⊔ X_i) − v(U_j) = rel(X_i, U_j) ≥ r − j·e, by 2.1(b), (d);
      - summing over j and using U_n ≤ D gives the claim.

      Only (V1) and (V2) are used: no modularity of L and no val(⊥) = 0. The clause therefore
      states the conclusion with v(D) − v(⊥), and in 2.3, where val(⊥) = 0, it reads
      n·r − C(n, 2)·e ≤ val(D).
    - *Searched.* CRLF-III 2.1–2.3 and 3.1–3.3 (head of #7443 and the board copy, whose
      `additions.json` is empty); HLC-III's brief and filed §§8, 17, 19; Mathlib (modular lattices,
      `Module.length`, `Finset.sup` lemmas); Tau Ceti (`TauCeti.IsSubmodular` and its users, whose
      only "packing" hits are coding-theory packings). `roadmaps grep` found no packing lemma, and
      EGF IV's lattice Fano theorem is another statement. The packing inequality is stated nowhere.
  - **Fallback** (C4): if CRLF-III does not take A1, §12(a) states it in the general form with this
    route.
- **SieveMethodsAndPrimePatterns** (main) §0.11a, Davenport's estimate at n = 1, H = 1, as filed
  for §7(c). C5 prefers Mathlib `Int.card_Icc`.
- **Mathlib** (pinned):
  - analysis and order: `Real.exp`, `Real.log`, `Real.add_one_le_exp`,
    `Real.abs_exp_sub_one_sub_id_le`, `one_add_mul_le_pow` (Bernoulli), `Nat.floor`, `Nat.ceil`,
    `Int.floor`, `Int.ceil`, `Int.card_Icc`;
  - finite types and counting: `Finset.expect`, `Finset.dens` and its laws, `Fintype.card_pi`,
    `Nat.card`, `Nat.card_fun`, `ZMod 2`;
  - arithmetic and linear algebra: `Nat.ModEq.eq_of_abs_lt` (`Data/Nat/ModEq.lean`),
    `IsIdempotentElem.isCompl` and `Submodule.prodEquivOfIsCompl` (`LinearAlgebra/Projection.lean`).

  Each was found in the pin.
- **Tau Ceti** (pinned): nothing specific is needed.

## Consumers

- **ObstructionToMixingPartII** (#41707) and **ObstructionToMixingPartIII** (#41708): the sections
  of C1. Part III's cube of a running recipe is a cube of §9, and Part III applies §12(c) to it.
- **Through Part III §21** (the goal and the veto), which needs the Part I obstruction:
  - InterpolationAtRetainedPlaces III and V (#41810, #41812);
  - VerticalFluxReductionPartIII (#42193);
  - RestrictionToSynchronizedIntervalsPartVIII (#42334), in its production chain.

  Each cites Part II or Part III, not Part I.
- **Named only (why).** ZerosOfEllipticLFunctions (open pull request), RankAndOrderOfVanishing
  (open pull request) and TateShafarevichFiniteness (main) take the goal as a hypothesis, as their
  filings say.
- **Possible later users of G1 and A1.** Any roadmap with configurations of subobjects of bounded
  leakage, such as the length-category families above, or with packings by relative rank.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, 2026. Preprint, `paper.pdf` in the authors' repository openai/math at commit 25d68c0,
  Apache-2.0, `author-page`, certified; machine-written, not refereed. Comparison only, at the
  places listed in C2. Its printed pages equal the page positions (checked against the running
  heads). Same key and file as the HLC, ActivationOfProjectedProducts and
  SimultaneousArithmeticRealization manifests.
- **OAI26lib.** OpenAI, the formal library in the same repository (`lean/OAI`), commit 25d68c0,
  Apache-2.0, `author-page`, certified; machine-written, not refereed.
  - Keyed by `EllipticRank/FW/Stencil.lean`.
  - The other 44 files of the filed Source and Notation lines were read through the same service:
    the Geo, FW and Housing files listed under Final targets, `XTR/Empirical.lean`,
    `Geo/Relative.lean` and `Production.lean`.
  - Cited by file and declaration.
- No other text is cited. ApproximateNashEquilibria, SieveMethodsAndPrimePatterns and CRLF-III
  carry their own sources (Lipton–Young, Davenport, LSABC26). No reference request is needed.

## Risks

- **R1, sequencing.** HLC I–III, SAR-I and APP-II are board designs, not yet in the merge order,
  and CRLF-III is an open pull request. The design can be written now. It cannot be ordered before
  them, and it re-checks every supplier id (C3) when their READMEs exist. Layers 1 and 3–5 need
  only SAR-I, APP-II, ApproximateNashEquilibria and Mathlib; Layer 2 needs HLC I–III.
- **R2, the CRLF-III additions.** C4 (HLC-III's) and A1 (this one's) are both pending. If CRLF-III
  takes neither, the fallbacks apply: HLC-III states §8 itself, and §12(a) here states the packing
  with its own route. The mathematics is unchanged.
- **R3, `Suggested.lean`.** The cube needs HLC's internal types of structures with proof fields, the
  transfer of push, Pending and count, legality and length categories. So the file depends on the
  HLC `Suggested` modules existing and elaborating. It also cannot use `set_option`, which the
  library's FW files use for instance synthesis. G2 removes the only data choices.
- **R4, numerical bulk.** About forty routes are explicit inequalities with exponents up to
  N^500400. Triage checked §§1(a), (c), 3(b)–(c), 8(c), 12(c) (the constant 184631443), 21(a)
  (#faces), 24 (#boards) and 25 (#Space and the masses) by hand (report). The design re-checks the
  rest; the library proves all of them, with no sorry.
- **R5, sources.** Both sources are machine-written and not refereed. The manuscript is a
  comparison only, and its Theorem 12.9 and Lemma 12.12 are not the statements restated here (C2).
- **R6, homonyms** (C7), above all "prism" and "mixing".
