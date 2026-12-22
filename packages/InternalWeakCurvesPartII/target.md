Verdict: part-ii
Name: InternalWeakCurvesPartII
Base: InternalWeakCurves
Owner: none

# Internal weak curves, Part II: portals and the modification; the yard and the curve of a station

Filed as board issue #42778. The design reads the whole filed text in
`packages/InternalWeakCurvesPartII/filed.md`. This brief records the verdict and binds the design
to the conventions C1–C8, the general statement G1 and the note A1 below. The report
(`reports/TARGET-InternalWeakCurvesPartII.md`) records the searches and the checks.

The most important items:
- **C3 (shared calculus).** A portal is a span (src, i, j). Its relation {(i z, j z)} is a trace in
  the sense of RestrictionToSynchronizedIntervalsPartV §1, whose merged triage (its C3) claims the
  trace calculus and asks this part to cite it. This brief adopts that. The design defines the span
  and the dictionary (send = descent, sees = matching, maps = keeps matching). Clauses that are
  instances of RSI V §§1(a), 1(c′), 2(a′), of HyperfiniteLengthCategoriesPartIII §§11–14 or of
  RestrictionSpacesOfStationsPartII §20(b) are cited, not restated. What is about spans only stays
  here. The clause-by-clause split is in C3.
- **G1 (generality).** The yard and the curve need only a solvent chassis
  (RestrictionToSynchronizedIntervals §12(b)) whose rate is tiny at h, not a station. The general
  form is a final target beside the filed one; the filed §§9–12 are its case z a station.
- **A1 (note for RSI V's design).** Two clauses of §1 are more general than RSI V's filed
  partial-trace forms (joins of descents; images of descents along a pair that keeps matching).
  RSI V should state them for every trace, so that this part cites them. Fallback in R3.
- **R1.** Every supplier is a board design or target not yet written, among them Part I
  (InternalWeakCurves, #42777, claimed, no brief yet). No headline is statable at the pins.

| Part | Roadmap | State on the board | Relation to this part |
| --- | --- | --- | --- |
| I | InternalWeakCurves | target #42777, claimed, no brief | supplier (the Base): §§1(b), 3, 4, 4(a), 5, 6(c), 8(e), 10, 10(a)–(b), 11, 12, 12(a)–(b), 13, 19, 19(c) |
| II | this roadmap | target #42778 | |

## Scope

**Why `part-ii`.**
- The target is the second of the two parts of InternalWeakCurves, filed together with Part I
  (#42777) under one Scope. Part I holds the calculus of weak curves over every pair of length
  categories and every roof. This part continues it in the same direction: it builds weak curves
  (the modification of any weak curve, the yard of a station) and proves they satisfy Part I's
  axioms.
- Every statement here takes Part I's structures (weak curves, soundness, freeness, specialization,
  rebates, grading, shrinking). Nothing in Part I takes this part: Part I names it in its Scope
  only.
- The filed name fits and is used nowhere: not on main, not in an open roadmap pull request
  (`roadmaps grep` finds no "InternalWeakCurves" anywhere), not on the board except this package.

**No merge, not a duplicate.** I compared the target, object by object and library file by library
file, with every open target and design on the board, with main, with the open roadmap pull
requests and with the pinned Mathlib and Tau Ceti (report, "Searches").
- *Library files.* The 14 files this part restates, `RC/Square/Modify/*` (7), `RC/Square/Yard/*`
  (6) and `RC/Square/Curve`, are named by no other filing on the board. RestrictionSpacesOfStations
  §7 locates `Square/{Roof, Station}`; Part I restates `RC/Square/WC/*` and `Square/Budget`.
- *RestrictionToSynchronizedIntervalsPartV §§1–4* (traces, frames, descent, wraps under descent)
  overlap §§1–2 here in content, not in file (`ER/Rebase/{Frames, Send, Port}` against
  `Modify/{Portal, Valid}`). The overlap is a sub-layer of each target, not the theory either
  plans: RSI V plans subquotients and the bindings of a synchronized cut, this part plans weak
  curves. It is settled by ownership (C3), as RSI V's merged brief already settles it from its side,
  not by a merge.
- *RestrictionToSynchronizedIntervals §§13–14* ("tunes and portals": bijective views from a film of
  one category at one scale to another category at a second scale) are other objects. The filing
  says so (§1), and RSI I's brief lists IWC II's portal as a homonym (its C5).
- *HyperfiniteLengthCategoriesPartIII* §9(a) owns objects (A, num, den), §11 relations, §§12–14
  images, preimages, leakage and the contraction under relations. A "gate" of §7 *is* an object of
  §9(a), written as a pair of zones; the design uses HLC III's object and does not define a second
  one (C6).
- *RestrictionSpacesOfStationsPartII §20(b)* owns wraps (a surjection π from S ≤ X with
  Im_B(X) ≤ S and ker π = Im_B(S)) and the freeness of drips. A valid portal is a wrap read through
  the injection i (C3); the library itself turns a mount into a valid portal (`STA/Fit.valid_mount`).
- *Neighbours with the same words.* Elliptic and other curves; BirmanHildenTheory's "weak curve
  lifting property" (open PR #7183); the stages of HyperfiniteLengthCategories §3,
  PressureLawsAndTaggedPacketsPartV and RestrictionToSynchronizedIntervalsPartII; gates of
  PressureLawsAndTaggedPacketsPartV and ObstructionToMixingPartII; `RC/Virtual/Yard`
  (ActivationOfProjectedProductsPartIV); NoPatchRuleByDiagonalizationPartX's recut. All are other
  objects (C6).
- *Libraries.* Neither Mathlib nor Tau Ceti has length categories, rolls, weak curves, portals in
  this sense or stations. `roadmaps grep` finds no owner of weak curves, of a modified degree by
  lattice indices or of an index in a window on main or in an open pull request.

**What this part owns.** The two filed layers, in the filed order, which the dependencies force
(Layer 2 ends in §12, which applies §§5(b), 6(c), 6(e) of Layer 1). Each layer is named by its
mathematics.
1. *Portals and the modification of a weak curve* (filed §§1–6):
   - portals as spans; the span-only clauses of seeing, mapping, crossing and sending, and the
     stop-and-pass inequality §1(d) (§1);
   - portals valid at B (the halving of a bar), the dimension of rolls of a send, freeness of the
     send, and the index of nested lattices §2(c) (§2);
   - binary and hyperfinite products of portals (§3);
   - the doubled roof; covers of a weak curve at 2t; gain, mark and reduction of a cover; the
     modification, a weak curve at t (§4);
   - soundness and freeness of the modification, specialization through portals (§5);
   - the exact grading inequality, grading of the modification, recut and shrinking, small products
     (§6).
2. *Stages, the yard and the curve of a station* (filed §§7–12):
   - gates (HLC III objects), stages, pull and stage image, the stop and pass formulas (§7);
   - products of stages and the roll formula through a good stage (§8);
   - backs and the yard of a station, a weak curve at the doubled roof (§9);
   - soundness and freeness of the yard (§10);
   - its rebate formula, grading and small products (§11);
   - the curve of a station: the modified yard, graded, free and with small products (§12); with G1
     for every solvent chassis whose rate is tiny at h.

**Headlines of this part:**
- the modification is a free sound weak curve (§5(b)), graded with small products (§6(c), (e));
- the yard is sound, free, graded and has small products (§§10, 11(c)–(d));
- the curve of a station (§12) and of every solvent chassis with tiny rate (G1).

**Imported by name and section, never restated** (filed ids; once a supplier is designed, use its
README id through its Conventions table, C5).
- Part I (InternalWeakCurves): §1(b) (stop, pass), §3 (weak curves), §4 with §4(a) (soundness),
  §5 (freeness), §6(c) (best subobjects, legality), §8(e) (two-scale moderation of residue sums),
  §10 with (a)–(b) (specialization), §11 (small products), §12 with (a)–(b) (refunds, rebates),
  §13 (grading), §19 with (c) (wear, fee, shrinking).
- HyperfiniteLengthCategories §§9–11 (legal families).
- HyperfiniteLengthCategoriesPartII §2(b)–(d), §6, §12 with §12(b).
- HyperfiniteLengthCategoriesPartIII §§2, 4, 6(d), 7(e), 8, 9 with (a), (c), (d), 10 with (b),
  11 with (a), (b), (d), 12 with (a)–(d), 13 with (a), 14 with (a)–(b), 15 with (c), 17.
- HyperfiniteLengthCategoriesPartV §§5, 8(b), 11 with (a), (e), 12–14, 15 with (b)–(c).
- RestrictionSpacesOfStations §7(a), (c); §8 with (c)–(e); §9 with (a); §17(a); §18(a), (c);
  §19(a)–(b).
- RestrictionSpacesOfStationsPartII §4(a), (c); §16(a); §20(b) (C3).
- RestrictionToSynchronizedIntervals §7(a); §11(a)–(b); §12(b)–(c).
- RestrictionToSynchronizedIntervalsPartV §1(a), §1(c′) (its G1), §2(a′) (its G2), and A1's
  clauses once its design states them (C3).

**Not in this part** (as filed):
- the calculus of weak curves itself (Part I), and every trace-level statement that RSI V owns
  (C3);
- M2 Example 7.56 (the bundle generated by a row), which the Lean files do not define; the
  manuscript states it, and §12 names it in prose only;
- M2's modification by an arbitrary legal family of lattices on weighted places (Definition 7.55):
  the Lean, and this part, take one halving of the bar through valid portals with unweighted sums
  over pays. Its general form needs a weighted rebate, which Part I does not have (comparison in
  §4; Risks R5);
- every use of the curve of a station (the library's `RC/Square/STA`, no filing yet: Consumers).

### Conventions (binding on the design)

- **C1. Section ids.**
  - The design numbers sections `### L.k` with the filed number k as the minor id: Layer 1 =
    1.1–1.6, Layer 2 = 2.7–2.12. If a check refuses non-contiguous ids, use 2.1–2.6 for Layer 2.
  - Either way the Conventions table maps every filed `§k(x)` to its README id, with G1 (a new
    clause of §12, the design's letter) and the clauses C3 drops (marked "cited from …").
  - Clause letters stay. No filing on the board cites this part by section yet; Part I names
    §§4–6, 9–11 and 12 in its Scope only.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by `build/main.tex` line:
    §7.5.6 from p. 162, Definition 7.54 "Index in a window" (p. 162), Definition 7.55 "Modification
    at a family of places" (p. 163), Example 7.56 "The bundle generated by a row" (p. 165),
    Proposition 5.16 "Modification" (§5.1.3, p. 77, proof continued p. 78). Each filed comparison
    was checked against the text (report).
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name. The filed
    `file:line` ranges lie within their files (report) but are not README locators.
- **C3. Portals and traces (adopting RSI V's C3).**
  - *Dictionary.* For a portal P = (src, i, j) from X to X′, rel(P) = ⟨i, j⟩(⊤), a relation from X
    to X′ (HLC III §11) and a trace in RSI V's sense. Then L = range i = dom rel(P),
    send(U) = j(i⁻¹U) = rel(P)(U) (RSI V's down), "x sees x′" is matching, ker rel(P) = i(ker j),
    vert rel(P) = j(ker i). "P maps to Q by (f, f′)" says (f × f′)(rel P) ≤ rel Q; the Lean reads it
    at ⊤, which is the same as at every precision (HLC III §§6(a), 12(b)), so it is RSI V's G2
    "keeps matching".
  - *Cited, not restated* (each is the instance of the supplier's statement for rel(P), rel(Q)):
    - §1(a): send-membership and L-membership (HLC III §11(a)); seeing closed under 0, sums and
      negatives (RSI V §1(a), first sentence); uniqueness for injective i (vert rel(P) = ⊥, the
      single-valuedness criterion of HLC III §11(d));
    - §1(b): (id, id), (0, 0), sums, negatives, composites; f(U) ≤ V gives f′(send U) ≤ send V
      (RSI V §2(a′), its G2, with monotonicity);
    - §1(c): D(send U, send V) ≤ D(U, V) (HLC III §14(b)); i(i⁻¹U) = cross U (HLC III §12(b));
      dim send U = D(cross U, i(ker j)) for injective i (RSI V §1(c′), its G1, with vert = ⊥);
    - §2(b), last clause: send U is a free bar of length B and mass m (RSS II §20(b), with S = L
      and π = j read through the isomorphism src ≅ L of the injective i, HLC III §§13, 14(a)).
  - *Kept here, about spans only* (no supplier states them): send(cross U) = send U; send ⊤ = ⊤ for
    surjective j; f(L_P) ≤ L_Q; the leak identity D(send U, send V) = D(cross U, V) when
    i(ker j) ≤ V; all of §1(d); §2(a), (b) except its last clause, (c); §3.
  - *Kept here until A1 lands:* send(f U) = f′(send U) for injective i_Q and U ≤ L_P (§1(b)), and
    send(U ⊔ V) = send U ⊔ send V for U ≤ L (§1(c)). They are the forms, without partiality, of
    RSI V §2(b) (first clause) and §1(c) (joins). See A1 and R3.
  - Order: this makes RSI V a supplier, so this part merges after RSI V. Nothing upstream of RSI V
    depends on InternalWeakCurves (report), so there is no cycle. RSI V names this part in a
    Classification line only.
- **C4. Direction.**
  - This part cites Part I and the suppliers listed under Suppliers only.
  - RSI I §13's portals are named in prose only, as a homonym, never on a Needs line.
  - The library's consumer `RC/Square/STA` has no filing; nothing here may cite it.
- **C5. Supplier ids.** Every supplier keeps its filed number as minor id (their briefs' C1).
  Write `Supplier L.k(x)` once the supplier's README exists, else the filed `§k(x)` with the
  roadmap's name. Part I has no brief yet: use its filed ids, and recheck them when its brief lands
  (R2). RSI V's new clauses are §1(c′) and §2(a′) (its C1).
- **C6. One name per object.** One Notation table fixes each.
  - *Inside this part.*
    - send: the portal's send (§1) and the stage's send(R) = proj(hull R) (§7). Keep "send" for the
      portal (RSI V's brief cites it) and rename the stage's.
    - pull: the stage's pull (§7) against pull(U, t, V) of a rolling action (RSS §8(a)) and the pull
      of a descending wire map (HLC III §10(a)). Rename the stage's.
    - t: the roof (§§4, 9–12) and the time of a roll ρ_t (§§2, 8, 10); and a stage t (§§7(c), 8).
      Give the time and the stage other letters.
    - z: the station (§§9–12) and an element of src (§1). Rename the element.
    - i, j: the portal's maps and the index i of eval_i, single_i, P_i (§§3, 8, 11(d)). Rename the
      index.
    - B: res(bar) and a wire B (§§7(c), 8). Rename the wire.
    - Z, K: Conventions make X, Y, Z objects of C; §1(d) uses Z and K as subobjects. Rename them.
    - ρ: rolls, and ρ = red_root in the route of §6(a). Rename the reduction.
    - δ: Part I's rank distance δ(U, V) and the gauge's rate δ (§11(c), RSS §17(b)). Write the rate
      as rate (RSS II §4(a)).
    - D: leakage, and the depth D of reduction data (RSS §17). Write the depth as 2B.
    - s: a precision (HLC III) and a stage (§§7–8).
  - *Against other roadmaps.* gate = HLC III §9(a)'s object (do not define a second structure;
    a notation is enough); portal (RSI I §13, a homonym); stage (HLC I §3, PL V, RSI II, IRP II);
    gate (PL V, ObstructionToMixingPartII); cover (other roadmaps' covering spaces); back;
    yard (`RC/Virtual/Yard`); recut (NoPatchRuleByDiagonalizationPartX); lattice L of a portal
    (against Euclidean lattices, SlopesOfHermitianVectorBundles §1.8, and LatticeSystems*); "index"
    (HLC I §6's index of an internal type, against M2's index in a window); "curve" (elliptic
    curves; BirmanHildenTheory's weak curve lifting property).
- **C7. Statuses as filed.**
  - §§1–3, 7–8: definitions; T1. §4, §9: definitions; their reward clauses T2. §§5, 6(a)–(e),
    10, 11(a)–(d): T1. §12: T1 given the reward clauses of §§4 and 9.
  - The routes write out every inequality they use, as filed. Triage checked by hand the routes of
    §§1(d), 2(b)–(c), 6(a), 6(d), 10 (freeness), 11(a), 11(c) and G1 (report). It found no error.
- **C8. The acceptance test.** No headline is statable at the pins: R_G, length categories, rolls,
  weak curves and stations are board definitions. `Suggested.lean` states standard forms only, each
  a check of a filed statement over Mathlib alone, none a separate target, no `set_option`:
  1. §1(c), dimension of a send: K a field, S, X, X′ finite-dimensional, i : S →ₗ X injective,
     j : S →ₗ X′, U ≤ X, send U = (U.comap i).map j. Then
     finrank(send U) + finrank(U ⊓ (ker j).map i) = finrank(U ⊓ range i).
  2. §1(d), the stop-and-pass inequality for spans of linear maps over a field, with
     D(A, A′) = finrank A − finrank(A ⊓ A′) in ℤ, "maps" written as
     ∀ z, ∃ w, i_Q w = f (i_P z) ∧ j_Q w = f′ (j_P z), and i_Q injective.

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status
(C7), minus the clauses C3 cites from suppliers. The filed text states them; they are not repeated
here. The locator `filed §k(x)` is the section and clause of the filed text. Library locators are
files and declarations of OAI26lib at commit 25d68c0 under `lean/OAI/NumberTheory/RankCircuits/Square`.
Every filed Source range lies within its file, and none of the 14 files contains `sorry` or an
axiom (report).

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | portals as spans, lattice, cross, send, seeing, mapping; the span-only clauses (C3); the stop-and-pass inequality | T1 | `Modify/Portal.lean` (`Portal`, `lattice`, `cross`, `send`, `Sees`, `Maps`, `send_cross`, `send_top`, `Maps.lattice`, `Maps.send_image`, `send_sup`, `leak_send_eq`, `Maps.pass`, `Maps.cross_stop`, `Maps.grade`; cited per C3: `mem_send`, `mem_lattice`, `Sees.add`, `Sees.neg`, `Sees.unique`, `Maps.add`, `Maps.neg`, `Maps.comp`, `Maps.image`, `leak_send`, `image_preimage`, `dim_send`) |
| T2 | §2(a)–(c) | portals valid at B; i(ker j) = ρ_B(L) and the roll dimension of a send; Ker_t ≤ L, ρ_t of a cross, its dimension, freeness of the send (cited, C3); the index of nested lattices | T1 | `Modify/Valid.lean` (`Valid`, `image_ker`, `dim_roll_send`, `ker_le`, `roll_cross`, `dim_roll_cross`, `free_send`, `Maps.leak_range`) |
| T3 | §3 | binary and hyperfinite products of portals; mapping of fst, snd, inl, inr, eval_i, single_i; lattices, kernels and validity of products | T1 | `Modify/PortalProd.lean` (`prod`, `sees_prod`, `maps_fst`, `maps_snd`, `maps_inl`, `maps_inr`, `lattice_prod`, `ker_prod`, `rollIm_prod`, `Valid.prod`, `pi`, `maps_eval`, `maps_single`, `lattice_pi`, `valid_pi`) |
| T4 | §4 | the doubled roof; covers; gainAt, gain, mark, red; passing to f′; the modification; its rewards | definitions; rewards T2 | `Modify/Defs.lean` (`Roof.double`, `Roof.res_double`, `Cover`, `prod`, `gainAt`, `gain`, `mark'`, `red'`, `Passes`, `twoway_gainAt`, `twoway_gain`, `modified`, `label`, `arrow`, `exists_label`) |
| T5 | §5(a)–(c) | gain(⊥) = 0 and moderation; freeness and soundness of the modification; specialization through portals | T1 | `Modify/Sound.lean` (`gain_bot`, `mod_gain`, `free_red_doubled`, `free_doubled`, `spec`, with its soundness and freeness instances) |
| T6 | §6(a)–(e) | the exact grading inequality of gains; moderation of the root mark; the modification is graded; recut and shrinking; small products | T1 | `Modify/Grade.lean` (`grade_gain`, `mod_root_mark`, `recut`, `shrink`, the graded instance), `Modify/Pi.lean` (`pi`, the small-products instance) |
| T7 | §7(a)–(c) | gates (HLC III objects, C6), stages, good stages, pull and the stage image; mapping of stages; where, leakage, order, pass | T1 | `Yard/Stage.lean` (`Gate`, `Stage`, `Good`, `pull`, `send`, `pull_top`, `pull_bot`, `pull_mono`, `pull_send`, `le`, `inj`, `dim`, `Maps`, `stop`, `leak`, `carries`, `pass`) |
| T8 | §8 | products of stages, binary and hyperfinite; goodness; mapping of the structural maps; dim ρ_b(U) = D(ρ_b(pull U), pull ⊥) | T1 | `Yard/StageOps.lean` (`prod`, `pull_prod`, `prod_bot`, `prod_top`, `Good.prod`, `maps_fst` … `maps_inr`, `pi`, `pull_pi`, `pi_bot`, `pi_top`, `good_pi`, `maps_eval`, `maps_single`, `Good.dim_roll`) |
| T9 | §9 | backs, their products, mark and reduction; lifting; the yard of a station; its rewards | definitions; rewards T2 | `Yard/Base.lean` (`Back`, `height_prod`, `red_prod`, `prod`, `mark'`, `red'`, `Lifts`, `Station.yard`, `label`, `arrow`) |
| T10 | §10 | the yard's mark and reduction laws; 2B > 0; dim red = res(2·bar)·dim U; soundness; freeness | T1 | `Yard/Sound.lean` (`mark_top`, `mark_le`, `mark_mod`, `pull_red`, `red_top`, `red_mono`, `B2_pos`, `dim_red`, `red_carries`, `freeLeak`, `free_red`) |
| T11 | §11(a)–(d) | the rebate formula; affordability; grading; small products, with additivity of ht and multiplicativity of red₂ | T1 | `Yard/Graded.lean` (`Lifts.rebate`, `affordable`, `Lifts.grade`), `Yard/Pi.lean` (`height_pi`, `red_pi`, `pi`) |
| T12 | §12 | the curve of a station: the modified yard, graded, free, with small products | T1 given §§4, 9 rewards | `Curve.lean` (`Station.curve`, with the three instance checks) |

### General statement beside the filed ones (principle 3)

- **G1. The yard and the curve of a solvent chassis** (a new clause of §12, and the hypotheses of
  §§9–11 relaxed accordingly).
  - *Statement.* Let z be a chassis (RSS II §4(a)) that is solvent (RSI §12(b)), with roof
    t = (h, r, bar, primes, primes) (RSS §7(c)). Backs, mark, reduction, lifting and the yard are
    defined as in §9 with z in place of a station. Then the yard of z is a weak curve over
    (C, H, 2t) (Part I §3), sound (Part I §4), free (Part I §5) and with small products (Part I §11),
    and §§10, 11(a), 11(b), 11(d) hold for it. If moreover val(rate) ≺_v(h) 1, the yard is graded
    (§11(c)), and its modification, the curve of z, is a graded, free weak curve with small products
    over (C, H, t).
  - *Route.* The filed routes use of a station only: the gauge of its chassis (ht ≥ 0, additivity,
    red₂ free of bar 2B, carrying, the grading with rebate; RSS §§17–19, RSS II §4(c)); the roof;
    B > 0 (RSS II §4(c)); the solvency clauses, for the rewards and the wealth fields (RSI
    §12(b); full stock contains wealth, HLC V §14(c)); and, for §11(c) alone, val(rate) ≺_v(h) 1.
    I checked this against `Yard/{Base, Sound, Graded, Pi}`: they read the station's chassis,
    gauge, roof, `gaps`, `discount` and solvency, and no page, grid action or pocket scale (report).
  - *Instance.* A station (RSI §12(c)) has an anchorage, so its chassis is solvent, and it is a
    factory, so val(rate) ≺_v(h) 1 (RSS II §16(a)). The filed §§9–12 are this case.
  - *Use.* It lets a roadmap build weak curves from a chassis without the 98 page clauses of a
    factory. Status: T1, with the reward clauses T2 as filed.

No other filed statement is a special case of a more general one that the sources support:
- §§1–3, 7–8 hold for every length category (with a rolling action where it occurs), every span,
  stage and bar length B.
- §§4–6 hold for every pair of length categories, every roof t and every weak curve W at 2t.
- The offset 3B/2 in gainAt is the index relative to the crop suffix at B/2 (RSS II §4(b)), M2's
  reference F_0 in Definition 7.54. It cancels in every route (by Part I §1(b) in §6(a), by
  subtraction in §6(d)), so it is a normalisation, not a restriction.
- M2's weighted modification (Definition 7.55) needs a weighted rebate, which Part I does not have.
  It is a comparison (§4), not a target here (Risks R5).

## Suppliers

**On the board** (designs or targets, none in `merge-order/ORDER.txt`; this part follows all of
them). I read each cited section in its filed text (report).
- **InternalWeakCurves** (Part I, target #42777, claimed, no brief): §1(b), §3, §4 with §4(a), §5,
  §6(c), §8(e), §10 with (a)–(b), §11, §12 with (a)–(b), §13, §19 with (c). Every one exists in its
  filed text, with the content this part uses (report).
- **HyperfiniteLengthCategories** (design #42849): §§9–11. Its brief lists this part (§9).
- **HyperfiniteLengthCategoriesPartII** (design #42868): §2(b)–(d), §6, §12 with (b). Its brief
  lists this part.
- **HyperfiniteLengthCategoriesPartIII** (design #42875): the sections under Scope. Its brief lists
  this part (§4, §§2, 6–17).
- **HyperfiniteLengthCategoriesPartV** (design #42890): §§5, 8(b), 11 with (a), (e), 12–14,
  15(b)–(c). Its brief lists exactly these.
- **RestrictionSpacesOfStations** (design #42910): §7(a), (c); §8 with (c)–(e); §9 with (a);
  §17(a); §18(a), (c); §19(a)–(b). Its brief lists this part's ids but omits §8(c) and §8(d), which
  the route of §2(b) uses; its design should add them.
- **RestrictionSpacesOfStationsPartII** (design #42933): §4(a), (c); §16(a); and §20(b) (wraps, by
  C3). Its brief lists §§4(a), 4(c), 16(a); its design should add §20(b).
- **RestrictionToSynchronizedIntervals** (design #43245): §7(a) (compactness), §11(a)–(b) (Im_B of
  products), §12(b)–(c) (solvent chassis, stations). Its brief lists these.
- **RestrictionToSynchronizedIntervalsPartV** (design #43279): §1(a), §1(c′), §2(a′) (C3), and A1's
  clauses when its design states them. Its brief lists this part as a consumer of §§1(a)–(c),
  1(c′), 2(a′).

No filed text of these suppliers cites this part, so there is no cycle. RSI V names this part in a
Classification line only; Part I names it in its Scope only.

**On main (comparisons, not inputs).** RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles
§1.2 (the comparison formula with the index idx(E′ : E)): the counterpart of the index of nested
lattices (§2(c)), as filed.

**Libraries.** Mathlib: `LinearMap.finrank_range_add_finrank_ker`, `Submodule.map`,
`Submodule.comap` (the standard forms of C8). Tau Ceti supplies nothing here.

**Additions.** The filing asks no supplier for an addition. One note for a supplier's design:
- **A1 (to RestrictionToSynchronizedIntervalsPartV §§1(c), 2(b), for its design).** For every
  trace r from X to X′ (no partiality):
  - (i) if dom r ⊓ (D ⊔ E) ≤ (dom r ⊓ D) ⊔ (dom r ⊓ E), in particular if D ≤ dom r, then
    r(D ⊔ E) = r(D) ⊔ r(E);
  - (ii) for a trace s from Y to Y′ with vert s = ⊥, a pair (f, f′) that keeps matching (its G2) and
    D ≤ dom r: s(f D) = f′(r(D)).
  - *Routes.* (i) An x ∈ D ⊔ E matched to x′ lies in dom r ⊓ (D ⊔ E), so x = d + e with d ∈ dom r ⊓ D,
    e ∈ E; d ~ d′ for some d′, so e ~ x′ − d′ (matches subtract), and x′ = d′ + (x′ − d′). Modularity
    (HLC III §9(b)) gives the hypothesis when D ≤ dom r. (ii) ⊇ is G2's inclusion. ⊆: y′ ∈ s(f D)
    means f x ~_s y′ with x ∈ D; x ∈ dom r gives x ~_r x′, then f x ~_s f′ x′, and y′ = f′ x′ as s is
    single-valued.
  - RSI V's filed clauses are their cases r, s partial (Frames). This part's §1(b), last clause,
    is (ii) for rel(P), rel(Q) (vert rel(Q) = ⊥ for injective i_Q), and its §1(c) join clause is (i).
  - I searched RSI V's filed text, HLC III §§11–14 and both libraries: none states (i) or (ii)
    without partiality. Fallback: R3.

## Consumers

- **No filing on the board cites this part.** Part I names its §§4–6, 9–11 and 12 in its Scope
  only (prose). The briefs of HLC I, II, III, V, RSS I, II, RSI I and RSI V list this part as *their*
  consumer.
- **In the library**, `RC/Square/STA/{Fit, Straight}` import `Square/Curve` and use covers of the
  curve of a station (straight covers with gain 0; mounts turned into valid portals). No board
  target restates `RC/Square/STA` yet. A future target that does will be this part's consumer.
- Through it, the family's end goals named by the filing: ZerosOfEllipticLFunctions and
  RankAndOrderOfVanishing (open roadmap pull requests), TateShafarevichFiniteness (main). They are
  not direct consumers.

Merge order: after Part I, HLC I, II, III, V, RSS I, II, RSI I and RSI V (and so after RSI V's own
suppliers RSI III, HLC VI and RSS III).

## Sources

Both are in `packages/InternalWeakCurvesPartII/sources.toml`. The service fetched each from the
authors' repository at commit 25d68c0 (licence class author-page, Apache-2.0; machine-written, not
refereed) and certified it. The keys are those of the family's other briefs. No text is missing,
and `needs-references.toml` is not written.

| Key | Work | Locators (printed pages; page positions equal printed numbers) | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | §7.5.6 from p. 162; Definition 7.54 "Index in a window", p. 162; Definition 7.55 "Modification at a family of places", p. 163; Example 7.56 "The bundle generated by a row", p. 165; Proposition 5.16 "Modification" (§5.1.3), p. 77, proof continued p. 78 | the comparisons of §§2, 4, 12 |
| OAI26lib | OpenAI, formal library, openai/math `lean/OAI` at commit 25d68c0 | the files and declarations of the Final targets; located: `Square/{Roof, Station}` | the routes, read as text |

- Every filed manuscript title and description matches the PDF: Definition 7.54 defines the index
  of a lattice as its length minus that of F_0 in a window; Definition 7.55 adds the integral of the
  indices of the induced lattices to the degree; Proposition 5.16 is its real case, a sum of
  weighted indices; Example 7.56 is the quotient bundle given by the row (f, 1) (report).
- No book or paper is cited, and none is needed. The routes, G1 and A1 are written in full from the
  cited sections.

## Risks

- **R1. Foundations on the board.**
  - Every object rests on board designs or targets not yet written: Part I (claimed, no brief),
    HyperfiniteLengthCategories I–III and V, RestrictionSpacesOfStations I–II,
    RestrictionToSynchronizedIntervals I and V.
  - The design can be written now against the filed numbers (C5). It merges after all of them.
  - At the pins, `Suggested.lean` holds only the standard forms of C8.
- **R2. Part I has no brief yet.** This part leans on Part I's §§1(b), 3–5, 10, 12, 13 and 19 in
  almost every route. If Part I's brief renumbers, renames (for example the speed, clip or fee) or
  generalises (for example a weighted rebate), the Conventions table here follows it.
- **R3. C3 depends on RSI V's design.**
  - The citations of RSI V §1(c′) and §2(a′) need its design to state its G1 and G2, which its
    merged brief binds.
  - A1 is a note, not yet a commitment of RSI V. If RSI V's design does not state A1, this part
    states the two span clauses itself (§1(b) image identity, §1(c) joins), each with a
    Classification line naming RSI V's partial-trace form; no route uses the other part's form.
  - If RSI V's design were dropped or reordered after this part, the fallback of its C3 applies:
    each part names the other in a Classification line, and this part states the trace instances.
- **R4. Letters and words.** The filing reuses many letters and words (C6): send and pull twice
  each, t as roof, time and stage, z as station and element, δ as rank distance and rate. The design
  fixes each in one Notation table.
- **R5. Scope against the manuscript.** The Lean's modification is one halving of a bar with an
  unweighted sum over pays. M2's Definition 7.55 allows any legal family of lattices on weighted
  places. That general form is not stated anywhere on the board; it would need Part I's rebate
  weighted. It stays a comparison here.
- **R6. Unrefereed sources.**
  - Everything rests on a machine-written, unrefereed library and manuscript. The manuscript is a
    comparison only.
  - Every filed Source range lies within its file, and the 14 files contain no `sorry` and no axiom.
  - Triage checked by hand the routes of §§1(d), 2(b)–(c), 6(a), 6(d), 10 (freeness), 11(a), 11(c),
    G1 and A1. It found no error (report).
