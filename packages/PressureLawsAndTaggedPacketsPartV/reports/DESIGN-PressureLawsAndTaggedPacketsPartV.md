# DESIGN-PressureLawsAndTaggedPacketsPartV: design report

**Deliverables.** `packages/PressureLawsAndTaggedPacketsPartV/design/README.md` (4 layers, 9 sections 1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.7, 4.8, 4.9), `design/plan.json` (36 plan targets, 28 tests, 1 gap for a supplier), `sources.toml` (3 entries), this report.

The worker's validator on the plan: `validate_plan` returns `[]`; `design_summary`: "design of PressureLawsAndTaggedPacketsPartV: 4 layers, 9 targets, 28 tests, 1 gap (1 for suppliers)". The worker's README scans (latex, tex residue, PR numbers, process residue, private paths, layer ids, target ids, long fences), `readme_identifiers_missing`, `board.file_problems` on the four deliverables, `gates.manifest_text_problems` and `depgraph.sign_problems` all return nothing.

## What the design covers

The roadmap is Part V of the twelve-part family whose Part I is PressureLawsAndTaggedPackets (open pull request #7656). It follows the triage brief (`target.md`, G1–G13); where I depart from the brief, the section on decisions says so.

- **Layer 1, decks of a flow (filed §§1–2, ids 1.1–1.2).** Decks as classes of variables under reindexing and dropping; push, retime, prod, point, support; the independent sum; rank and entropy; data processing; the Ruzsa inequality with a homomorphism; the defect and fusion.
  - Added clause 1.2(g): the Ruzsa inequality for a joint deck p on A × B (the triage's G7, called (e′) there). It is the deck form of the manuscript's inequality for aligned entropies. It is lettered (g) and appended last, so that no filed letter moves.
- **Layer 2, stages, watches and games (filed §§3–5, ids 2.3–2.5).**
  - 2.3: actions over a commutative ring (G6); normals, cuts, ceilings, lines and tilts; stages; ports, rates, points, markers, slopes, roots and hues. The added clause 2.3(f) carries the basic facts (i)–(iv) of G2.
  - 2.4: watches; games with Win and Get; live games; the budget rules.
  - 2.5: the germ stage along any ultrafilter finer than atTop, for any family of partitions (G10). A standard partition (sign patterns of horizontal cuts of one frame) makes the radios' stage choice-free.
- **Layer 3, radios, stations, steps, barriers, cabins and consoles (filed §§6–7, ids 3.6–3.7).**
  - Every definition stays here.
  - The claims kept are those of the triage's list R. Section "Decisions" below says what happened to the ground move.
  - The tuner is given by an explicit formula and shown unique (G10).
  - ConsoleSupply is a named statement (G1(c)).
- **Layer 4, the premises and the gate step (filed §§8–9, ids 4.8–4.9).**
  - Layers and Local are cited from PressureLawsAndTaggedPacketsPartIII §4.10.
  - Modes, Digits and DigitSupply; Supplies, tokens, layouts, Valid and Layouts.
  - GateStep and GateStepAll (G8).
  - The named statements: the gate step from its premises (as filed) and Transmission.
  - The composition 4.9(c), T1.
  - The filed outline (1)–(6) as orientation prose.
- **Also written.** A comparison with the manuscript (the filed "Manuscript and differences" paragraph), Downstream consumers, Scope and ownership, Exact supplier contracts (including the text of the addition to EntropyAndSourceCoding), and References.

## Decisions (beyond and against the brief)

1. **The ground move moves to PressureLawsAndTaggedPacketsPartX with the split move.** The brief left this to its rule. I read `Sharp/Realize/Moves.lean` (`Step.ground` via the private lemma `tame`) and `Sharp/Realize/Barrier.lean` (`Barrier.mark`). The ground move must cost an arbitrary c > 0, so it buys barriers at tilts −t with t large; fee(0) = 1/2 would cost (1/2)·log #α per line. Rootedness at a station then needs Mark(l, 0) on the rate-0 slices from a barrier at tilt −t ≠ 0. That is `Rate.untilt` (`Sharp/Gate/Rates.lean`), which rests on `Ceiling.tilt` and the mixing law `Ceiling.mix` (`Sharp/Gate/Planes.lean`). Both are PressureLawsAndTaggedPacketsPartVI's filed §1(c) and §1(e). By the brief's rule the ground move therefore leaves. PressureLawsAndTaggedPacketsPartX's triage (its G1, M6) already provides for this case.
2. **The compact move stays.** Its route is Angular's flank clause, the identity step (whose frozen clause is trivial) and the arithmetic fee(−e^(32g))·log #Pad(e^g) ≤ e^(−32g)(g + 2) ≤ e^(−g), which I wrote out in 3.7.
3. **The tuner is a formula, not a choice.** tune(x) = Σ_a x(a)·ε(signal δ_a).
   - It is a K-algebra map, agrees with ε ∘ signal on O_K-valued maps, and is the only such map. This is stronger than the filed "a chosen K-algebra map … it exists", and the filed claim follows from it.
   - The library's `tune` is `has_tuner.choose`, and its existence proof `extendEval` builds the same formula.
4. **Choice-free data (G10).**
   - Line apartments are data of the tripods datum. The tilts of two families are equivalent normals, so stages, ports, Mark, Slope and hues do not depend on the family (2.3(f)(iv)); barriers do.
   - The horizontal normal is taken at every frame; by 2.3(f)(ii) one frame suffices.
   - The germ stage takes an ultrafilter finer than atTop and a family of partitions as parameters. The radios use Mathlib `Ultrafilter.of` of `Filter.atTop` (a Mathlib definition; no choice of ours) and the standard partition of the frame of the line apartment of (0, 0, 1).
5. **Monotonicity of "below" in its bound is not owned here.** The germ stage's route needs it once, for the ceiling of a high cut. I wrote that step inline from the intersection law: cut_n(d) ∘ cut_n(e) = cut_n(e) for nonzero e ≤ d. PressureLawsAndTaggedPacketsPartVI's filed §1(b) states this fact as its own, and G2 lists only (i)–(iv), so I did not add a clause (v).
6. **The injectivity of W(A_w) ⊗ O_K → K ⊗ W(A_w)** gets a complete short route by torsion-freeness. The filed route is the library's ghost-component route, and it is named too. The status stays T2, as filed.
7. **4.9(b) carries the filed theorem as a named statement** ("the prism statement, Local, DigitSupply and Layouts give GateStep"; filed status: a named statement proved in the collection's Lean development, its route Part X's). Transmission is its "more precisely" clause, and 4.9(c) is the T1 composition (G1(c)).
8. **Supplier ids.** Suppliers that are not on main are cited at the ids their triages or designs fix:
   - PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10 (its triage G1);
   - PressureLawsAndTaggedPacketsPartIV §1.1 (its triage G1);
   - ArithmeticTensorProductFormulaPartX §4.3. This is its design on the board, commit dc7017df4, where §4.3 "Tripods data" holds the datum on any set J, with clause (b) for seven axes.

   The triage wrote "§12(b)" for ATPF X, which is the filed number; the design numbers it 4.3.
9. **Notation.** The ultrafilter is 𝒰 and the index set 𝒥, so that U can stay a cell. The lines' sign rule is "first ray smaller than second".

## Notions moved down from later roadmaps

- **2.3(f), the basic facts of half-spaces and tilts** (split and idempotence; equal cuts of equivalent normals; commuting cuts; tilts of compatible lines; sites; independence of the line apartment).
  - These are PressureLawsAndTaggedPacketsPartVI's filed §1(a) and §1(d).
  - The germ stage (2.5) needs them, and so does the positivity of tuned signals (3.6(a)).
  - Part VI's triage (its G1) adopts the citation of 2.3(f). The library has them in `Sharp/Gate/Planes.lean`, inside the file range of the filed §3.
- **Actions over a commutative ring (2.3(b)).** The filed "Owned elsewhere" attributes "actions with the laws of a signal model" to Part I. Part I §1.3 defines only normed signal models over ℂ_p, so the algebraic action is defined here (G6), and Part I's signal models and lifted projections are instances.

Nothing else moves down.

## Moved up to a later roadmap (the supply cycle, triage G1)

These claims of the filed §§6–7 are not stated here; PressureLawsAndTaggedPacketsPartX states them, at the ids its triage fixes (§§1.1(d), 2.7(d)–(g)):
- M1: the still functions of a hue form a K-subalgebra;
- M2: frozen ⇔ still, and frozen ⇔ tune lies on the hue;
- M3: the trivial-hue criterion;
- M4: under Probing a step is an upgrade;
- M5: a barrier gives a slope at every station;
- M6: the split move and the ground move;
- M7: the proof of ConsoleSupply.

**Why this is not a cycle.**
- Their routes use PressureLawsAndTaggedPacketsPartVI §§3(e), 4(d), 5(e), PressureLawsAndTaggedPacketsPartX §1(c) and PressureLawsAndTaggedPacketsPartXI §2(d). All of these consume this part.
- The library agrees: `Sharp/Test/Frozen.lean` imports `Sharp/Test/Decoder.lean`, and `Hue.closed` uses `Sharp/Gate/Form.lean`.
- No *Needs:* line or Dependencies paragraph of the README names Parts VI–XII. Scope and ownership and Downstream consumers name them.

## The adversarial pass

Each row gives a statement, the instances tried, the values computed and the result.

| Statement | Instances tried | Values computed | Result, change |
| --- | --- | --- | --- |
| 1.1(a) decks: the equivalence and point | constant signal on a context c with k ≥ 1 desks, versus point(a) on the empty context | reindexing needs a bijection I_c → I_∅, impossible for k ≥ 1; dropping c from (∅, ∅, a) gives (c, s, const a) | Both generators are needed; Check added |
| 1.1(c) commutative monoid | A = ℤ, x with support {0, 1} | support(x + flip x) = {−1, 0, 1}; support(0) = {0} | Not a group; Check added |
| 1.1(b) prod versus diagonal | x with support {0, 1} | #support(prod(x, x)) = 4; #support of the diagonal = 2 | prod is the independent square; Check added |
| 1.1(b) mk_const / point laws | prod(point a, y), push(prod(x, y), pr₁) | equal to push(y, b ↦ (a, b)) and x by dropping the empty factor | Holds |
| 1.2(a) rank well defined | drop of c′ with starts s′ | Q_(c×c′)(v, (s, s′), t ∘ f ∘ pr₁) = Q_c(v, s, t ∘ f) + Q_(c′)(v, s′, 0) = Q_c(v, s, t ∘ f) | Holds under the flow laws only; the definition is made under them |
| 1.2(b) FullAt rank | r = d; r = d + 1 | (d − d)·ent = 0; 1·ent(x) | Agrees with the StartsGE law at the test exact(d, id), bounded by d (rank 0); Check added |
| 1.2(b) ent ≤ log #support | point(a) | ent = 0 = log 1 | Holds |
| 1.2(c) data processing | x = point(0) (StartsGE at every d) | ent(y + 0) − ent(y) = 0, and the bound reads rank(b + map(y)) ≤ rank(b + map(y)) | Holds, as an equality |
| 1.2(c) data processing | w = 0 | the bound is rank(b + map(y) + map(x)) ≤ rank(b + map(y)) for t bounded by d | Consistent: x starts at d and t reads below d |
| 1.2(d) ent(n·x) ≤ n·ent(x) | n = 0, 1 | 0 ≤ 0; ent(x) ≤ ent(x) | Holds |
| 1.2(e) Ruzsa | x = 0 | left ent(map(z, φ) + b); right ent(z) + ent(b) ≥ ent(map(z, φ)) + ent(b) ≥ left | Consistent; Check added |
| 1.2(e) Ruzsa, Shannon analogue | ℤ/2, φ = id, X, Z independent fair bits, B = 0 | left log 2 + log 2; right H(X + Z) + H(−X) = 2 log 2 | Equality, no contradiction |
| 1.2(g) joint deck | p = prod(z, b) | map(p, φ ⊕ id) = map(z, φ) + b; map(p, pr₁) = z; map(p, pr₂) = b | Gives 1.2(e) exactly |
| 1.2(g) shear | (X + U, φ(U) + V) under σ(s, t) = (s, t − φ(s)) | φ(U) + V − φ(X + U) = V − φ(X) | Holds because φ is a homomorphism; for a non-additive φ it fails |
| 1.2(f) defect | x = point(a) | δ = ent(point(2a)) − 0 = 0; excess ent(point(2a, 0)) − ent(point(a, a)) = 0 | Holds; Check added |
| 1.2(f) defect, the sum | ℤ/2, the diagonal sum push(x, a ↦ 2a) = point(0) | "δ" = 0 − ent(x) < 0 if ent(x) > 0 | With that sum, δ ≥ 0 would fail; with the independent sum it holds; Check added |
| 1.2(f) ent(x + flip x) | (e) with z = x, w = flip x | ent(x) + ent(x + flip x) ≤ 2 ent(x + x), so ent(x + flip x) ≤ ent(x) + 2δ | Holds |
| 1.2(f) excess | coordinates of prod(x, x) + map(x, Δ) | (x + x, x + flip x); bound (ent + δ) + (ent + 2δ) − 2 ent = 3δ | Holds |
| addition (i) | ℤ/2, φ = id, X = Z fair bit (dependent), W = 0 | left 2 log 2 = 1.3863; right log 2 = 0.6931 | Independence needed; Check in the unit |
| addition (ii) | ℤ/2, B = Y, X, Y independent fair bits | left 2 log 2; right H(0) + H(Y + X) = log 2 | Independence needed; Check in the unit |
| addition (i), non-abelian relabelling | (X·Z, W·φ(Z)) under (u, v) ↦ (u, v·φ(u)⁻¹) | W·φ(Z)·φ(Z)⁻¹·φ(X)⁻¹ = W·φ(X)⁻¹ | Holds in any group; the order of factors as stated |
| 2.3(f)(i) split | point action, c = 1, −1, 0 | c = ±1: id + 0 = id; c = 0: 0 + 0 = 0 ≠ id | Nonzero bound needed; Check added |
| 2.3(f)(iv) tilt flip | sites, t = 2, l = (0, 0, 1) | tilt_(−l)(2): (2, ray(0, 1)); −tilt_l(−2): (2, ray(0, 1)); −tilt_l(2): (−2, ray(0, 1)) | tilt_(−l)(t) ~ −tilt_l(−t), not −tilt_l(t); Check added |
| 2.3(f)(iii) horizontal normals | h_G, h_G′ | site (1, 0) and (−1, 0) for every frame | All equivalent; one frame suffices |
| 2.3(e) rates in the point action | nonzero x | under (n, c) iff c ≥ 0; Ge(r) iff r ≤ 0, Le(r) iff r ≥ 0 | rate exactly 0; Check added |
| 2.3(e) Mark direction | a = 1, b = 2 | Mark(l, 2) = cap(tilt_l(0), −2) ⊆ cap(tilt_l(0), −1) = Mark(l, 1) | Larger slope is stronger; Check added |
| 2.4(c) pair rule | c = 0 | 2e^(−1) = 0.7358 ≤ 1; without the shift, 2e^0 = 2 > 1 | The +1 is needed; Check added |
| 2.4(c) batch rule | n = 3, a = 2, b = 0.9 and b = 1 | e^(1.1) = 3.0042 ≥ 3, 3e^(−2) = 0.4060 ≤ e^(−0.9) = 0.4066; e^1 = 2.718 < 3 | Get(0.9) yes, Get(1) no; Check added |
| 2.4(c) empty batch | family empty | Win(0, ⊤) by the first rule | Holds |
| 2.4(b) live, sizes | g = 1 | e^32 = 7.9·10^13, budget e^(−1) = 0.368 | Check added |
| 2.5(a) properness | 𝒥 | (∅, 1) ∈ 𝒥; (t, ε), (t′, ε′) ≤ (t ∪ t′, min) | atTop proper; constant germs injective |
| 2.5(a) choice lemma | singletons F_i | trivial; general case by choosing counterexamples | Holds |
| 2.5(b) partitions | t = ∅; t = {c}; t = {1, 2} in the point action | id; (cut_h(c), cut_(−h)(−c)), sum id; (id, 0, 0, 0), sum id | Holds; pieces may vanish; Check added |
| 2.5(c) high split | offsets ±ε versus +ε, +ε, point action | cut_n(ε) + cut_(−n)(−ε) = id + 0; cut_n(ε) + cut_(−n)(ε) = id + id = 2 id | Opposite offsets needed; Check added |
| 2.5(c) ultrafilter | principal at (t₀, ε₀) | the set of indices above (t₀ ∪ {c}, ε₀) misses (t₀, ε₀) for c ∉ t₀ | Finer than atTop needed; Check added |
| 2.5(c) ceiling of a high cut | offset e with 0 < e ≤ d, and offset −e < 0 < d | cut_n(d) ∘ cut_n(±e) = cut_(n)(±e) (intersection law) | Holds at 𝒰-most indices |
| 3.6(a)(ii) injectivity | ℤ/2 in place of W(A_w) | (ℤ/2) ⊗ O_K = (ℤ/2)^(n_K) ≠ 0 maps to K ⊗ ℤ/2 = 0 | Torsion-freeness is the input; W(A_w) is torsion-free (ℂ_p-algebra); Check added |
| 3.6(a)(iii) tuner | x = constant c | Σ_a c·ε(signal δ_a) = c·ε(signal 1) = c | Holds; unique as δ_a span; Check added |
| 3.6(a)(iv) positivity | d > 0 | cut_h(−d) = projection to {q₁ < −d} kills ε(signal δ_a) (forward); split gives cut_(−h)(d) = id there | Ge(0) |
| 3.6(c) steps | refl; c < e_x − e_y | Step(x, x, id, c) for c ≥ 0; no step with c < e_x − e_y | Check added |
| 3.6(c) frozen clause of a composite | stations s of z | clause of step 1 at the station (w, f ∘ sym) of y, then step 2 at s | Holds |
| 3.7(a) fee | t = 0, 1, −1, −10 | 0.5, 0.8536, 0.1464, 0.00248 ≤ 0.1; fee(t) + fee(−t) = 1 | Matches flankFee((t, 1)); Check added |
| 3.7(b) compact cost | g = 1 | fee(−e^32) ≤ e^(−32) = 1.27·10^(−14); log #Pad(e) = log 5 = 1.609 ≤ 3; product ≤ e^(−1) | Holds; arithmetic in the route |
| 3.7(d) one play | N empty | Step(x, x, id, 0), empty scope | The station clause holds only for nonempty N (library `Console.lanes` quantifies over N); statement corrected to say so |
| 3.7(c) machine game | narrowing | a watch seen later is seen earlier: same radio, room′ ⊆ room ∘ prev | Holds |
| 4.8(b) admissibility | 3/4, 1/3 in ℚ | 4·(3/4) = 3 ∈ ℤ; no 2^n·(1/3) is an integer | Check added |
| 4.8(b) Digits, empty S | S = ∅ | sums 0 ≤ 1, 0 ≤ e^(D+w) | Always exist; Check added |
| 4.8(b) Digits over ℚ | wide mode, two's complement, H = 1, 2 | κ₀ = 1.2279, 1.8382; D = Hκ₀ + log 6.8284 = 3.149, 5.598; Σ e^(−κ) = 1 | ℚ digitizes; Check added |
| 4.8(b) Digits, wrong costs | κ_i = log(k + 1) | Σ e^(−κ) = 1; weighted sum ≥ 2^k (k + 1)^H, unbounded against e^(D+w) ≤ 2^k e^D | Equal costs fail; Check added |
| 4.8(c) Supplies | (b, 1, b) at w = 1 | inside asks a_b < a_b | Fails; Check added |
| 4.8(c) tint | L = 4, m = 4 and 2 | (1, 1, 1, 1); (1, 1, ϖ, ϖ) | Check added |
| 4.9(a) GateStep over ℚ | F = ℚ | no Galois totally complex K has a ring map to ℚ, so Engines(P, C) is vacuous | Check added; the statement has content only when F has such a subfield |
| 4.9(a) GateStepAll ⇒ GateStep | restriction to Galois F | immediate | Holds |
| 4.9(c) composition | Laws ⊇ Angular, Grading (Part I §2.5) | ConsoleSupply gives the Games hypothesis; Transmission gives GateStepAll | T1 |

Context and generality checks (pass items 2, 3, 6, 9):
- **Context.** Every claim of 1.2 is made under the flow laws (rank is not well defined without them), and every claim of 2.3(d)–2.5 over a field. The actions and 2.3(f) work over any commutative ring. The germ-stage port claim asks V to be stable under the cell projections, and the radio asks forwardness.
- **Generality.** 2.3–2.5 are for tripods on any set of axes (G9), and 3.6–4.9 on seven. 1.2(g) is the manuscript's generality, with the two coordinates of p dependent.
- **Vacuity.** GateStep over ℚ is vacuous, as recorded in the table. Every named statement mentions the objects of this roadmap.
- **Duplication.**
  - Mathlib has germs, ultrafilters and `Filter.Germ.const_inj`. It has no algebra instance on `Filter.Germ`; I checked `Mathlib/Order/Filter/Germ/Basic.lean` at the pin, and it has CommRing and Module instances only.
  - The pinned Tau Ceti has `TauCeti.labelEntropy` with the chain rule (`labelEntropy_pair_eq_add`), independence additivity (`labelEntropy_pair_of_indepFun`) and the submodularity of subfamilies (`isSubmodular_labelEntropy_restrict`). It has no inequality for entropies of sums or products in a group: a grep of `TauCeti/InformationTheory` for ruzsa, sums and products found none.

## Gaps

One plan gap, a supplier addition.

- **The gap.** `entropy-products-independent-labels`: EntropyAndSourceCoding (on main), "Layer 1: entropy of families of labels".
  - It holds the filed addition's statements (i), with its triangle and additive forms, and (ii), with the filed routes and the two Checks in ℤ/2.
  - The unit text is in plan `gaps[].detail`.
  - It is the next free id of Layer 1 on main, 1.4. Open pull request #7099 also adds an EntropyAndSourceCoding 1.4 ("The equality case of relabelling"), so the package should keep main's next free id and expect the port to renumber.
- **How the README cites it.** On 1.2's *Needs:* line it is cited in the title form, "(its section on …, which this roadmap adds, used for the comparisons of (c) and (e) only)".
  - The filed Needs line carries the addition, and the filed text says that no statement of §2 depends on it.
  - EntropyAndSourceCoding is on main, so the edge is downward.

## Sources

- **OAI26RHE and OAI26lib.** Both were already certified and are unchanged except `cited_for`, which now holds the README ids.
  - I spot-checked the manuscript locators against the extraction: 3.4.26.1 at OAI26RHE line 10987 (p. 214); Definition 3.92 at line 11024; the aligned-entropy inequality at lines 11057–11061 (p. 216); §3.6 at line 12384 (p. 242); 3.6.3 at line 12469 (p. 244); Definitions 3.113, 3.114 and 3.115 at lines 12471, 12482 and 12521; 3.6.4, Definition 3.117 and Lemma 3.118 at lines 12571, 12577 and 12584 (p. 246); 3.6.6 at line 13042; 3.6.8 at line 13123 (p. 257); Lemma 3.130 at line 13464; 3.6.14–3.6.16 at lines 14181, 14304 and 14374.
  - The [ERH] comparison of the cubic cancellation is at line 12573.
- **Library modules.** These were read at commit 25d68c0 through the sources service, into scratch manifests and not into `sources.toml`:
  - the triage's 16 modules, plus Gate/Rates, Gate/Track and Zoom (fetched by Part VI's triage);
  - 14 more fetched for this design: Spectrum/Action, Test/Radio, Test/Widen, Test/Tuner, Test/Station, Test/Console, Realize/Fee, Realize/Pad, Realize/Moves, Realize/Cabins, Realize/Debit, Sharp/Layout, Sharp/Layers and Flow/Test.

  Each statement of the README was checked against its declaration. Examples: `Var.Rel` at Flow/Deck.lean line 23; `ruzsa_map` and `ent_shear` at Flow/Rank.lean lines 296–347; `Stage` at Gate/Stage.lean lines 29–62; `Live` at Gate/Game.lean lines 237–244; `lens` at Gate/Microscope.lean lines 324–367; `Console` and `Console.lanes` at Test/Console.lean lines 41–76; `Layout.Valid` at Layout.lean lines 97–131; `transmission` at Test/Transmission.lean lines 23–28; `gates` at Gates.lean lines 19–25. These are extraction lines.
- **New: Tao10.** T. Tao, *Sumset and inverse sumset theory for Shannon entropy*, arXiv:0906.4387 v5 (published in Combin. Probab. Comput. 19 (2010)), open repository, certified.
  - It is cited for Ruzsa's triangle inequality in entropy form: Theorem 1.10, inequality (16), p. 5 (Tao10 line 218), with its proof in Section 2, pp. 8–9 (lines 374–382).
  - The proof uses only that Y is independent of (X, Z), as the addition's triangle form does.
  - The manuscript gives no citation for its aligned-entropy inequality (p. 216), so the brief's rule on classical facts asked for this one.
- **Not found: Madiman 2008.** The submodularity of the entropy of sums of independent variables (statement (ii) of the addition) is M. Madiman, "On the entropy of sums", Proc. IEEE ITW 2008.
  - The sources service found only the IEEE landing page, which is in no licence class, so there is no legal copy. Following the brief, I did not search further.
  - The fact keeps its filed route and no literature citation.
  - A second attempt with an arXiv id I guessed fetched an unrelated physics paper. That entry was deleted from `sources.toml`.
- **No references request.** No text this design needs is missing, so `scratch/needs-references.toml` was not written.

## Dependency check

`gate --candidate` output:

```
candidate: PressureLawsAndTaggedPacketsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 343 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The check places the roadmap after Part I because its other suppliers are not in the merge order. Its true place is after the last of PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and ArithmeticTensorProductFormulaPartX:
- Parts III and IV are triaged only (claimed targets #40895 and #40900);
- ArithmeticTensorProductFormulaPartX is a board design (dc7017df4) whose triage places it after ArithmeticTensorProductFormulaPartIX.

The gate does not name these three, so they are listed here for the maintainers.

## Section check

`gate --sections` output:

```
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:117: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:174: ArithmeticTensorProductFormulaPartX §4.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:349: PressureLawsAndTaggedPacketsPartIII §4.10: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:382: PressureLawsAndTaggedPacketsPartIII §3.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:382: PressureLawsAndTaggedPacketsPartIII §4.10: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 5 finding(s) against 126e8f7ed6bb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**What the five lines are.** All five are citations of suppliers that are neither on main nor open pull requests: two triaged-only parts of this family and one board design. No README edit can clear them without hiding a prerequisite. Part I resolves against its open head, and the EntropyAndSourceCoding addition passes in the title form.

**Proof that the README is sound.**
1. I made a scratch clone of content main (126e8f7).
2. I wrote into it Part I's README at #7656 head 4300cfd and ArithmeticTensorProductFormulaPartX's design README (board commit dc7017df4).
3. I added stub READMEs for Parts III and IV that carry only the headings their triages fix (3.7, 4.10; 1.1), each section with *Needs:* nothing beyond the libraries.
4. I added this README and ran `check_sections.py --roadmap PressureLawsAndTaggedPacketsPartV`.

The result was `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`.

**Negative control.** Changing one cited id to PressureLawsAndTaggedPacketsPartIII §4.97 gave `UNRESOLVED: … PressureLawsAndTaggedPacketsPartIII §4.97: not in the README` (1 error).

**Reader check.** gen_umbrella's `Tree.refs` on the same tree resolves every citation of the README. The scratch tree was deleted afterwards.

## Ownership against open work

- **Open pull requests.** I checked against the 88 listed in `scratch/open-pull-requests.md`, with `roadmaps grep` (heads and main). Searches:
  - entropic Ruzsa inequalities (`entropy.{0,40}ruzsa|ruzsa.{0,40}entrop`): no match anywhere;
  - `Filter.Germ` and germs along an ultrafilter: other objects only (BanachAlgebras, ContinuousRankLatticesAndFiltrations, MetricUltraproductsOfNormedRings, FoliationCStarAlgebras and others);
  - entropy of sums and doubling: only ClassicalErgodicTheory and DifferentialEntropyAndEntropyPower, which concern other objects.
- **EntropyAndSourceCoding.** Open pull requests #6731 and #7099 touch it.
  - Both keep §1.1 with relabelling, conditioning on more and conditional entropy as an average, which the addition's route uses.
  - Neither drops an id cited here.
  - #7099 adds a §1.4 (note under Gaps).
- **PressureLawsAndTaggedPackets.** It is touched only by its own new-folder pull request, #7656. The ids cited are those at head 4300cfd: §§1.1, 1.3–1.9, 2.1–2.5, 2.9, 2.10, 2.11 and 5.8, the last two in prose only.
- **Board.** Part VI's triage adopts 2.3(f), and Part X's triage adopts M1–M7 and the ground move. The designs of Parts VII and VIII cite this part at 2.3, 2.4 and 4.8 with filed clause letters. Those ids and letters exist here: 2.3(a)–(f), 2.4(a)–(c), 2.5(a)–(c) and 4.8(a)–(c).
- **No Lean names.** There is no `Suggested.lean` at the design stage. The README backticks only Mathlib names, all checked at the pin.

## Proposed Part IIs

None.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph (twelve parts, subjects, layers) | Summary; Conventions (the family; numbering); Layer intros | reworded |
| The analytic input | Conventions, "What does not occur"; Scope and ownership | reworded. "the statement P of RankAndOrderOfVanishing §5" is RankAndOrderOfVanishing §4.1, as Part I's Conventions have it (slip, see Doubts); "Part I §9(d)" is §2.11 and "§16(d)" is §5.8 |
| What the statuses mean | Conventions, "Sources and status" | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded. Actions with the laws of a signal model are defined here (2.3(b)), since Part I §1.3 has only normed models (triage G6); Part III §§7–8, 10 are 3.7, 3.8 and 4.10; ATPF X §12(b) is §4.3 |
| Notation and conventions | Conventions | reworded. The file abbreviations RC, FL, SH, GT, TS, RZ, ER became full paths |
| §1 Decks of a flow, (a)–(c) | 1.1(a)–(c) | reworded |
| §2 Rank, entropy, data processing, Ruzsa, (a)–(f) | 1.2(a)–(f) | reworded. In (a), additive tests and tests bounded by d are cited from PressureLawsAndTaggedPacketsPartIV, Conventions (its §1.1); the filed definitions are recalled in this roadmap's Conventions. The addition to EntropyAndSourceCoding is carried as the planned section at the end of its Layer 1 (Exact supplier contracts; plan gap). (g) is added |
| §3 Tripods, normals and stages, (a)–(e) | 2.3(a)–(e) | reworded. (a) is cited from ArithmeticTensorProductFormulaPartX §4.3; (f) is added (triage G2) |
| §4 Watches and games, (a)–(c) | 2.4(a)–(c) | reworded |
| §5 The germ stage, (a)–(c) | 2.5(a)–(c) | reworded. The filed "chosen" ultrafilter and "fixed" partitions are parameters (any ultrafilter finer than atTop, any family of partitions), with the standard partition added to (b) |
| §6(a) Radios: definitions | 3.6(a) | reworded. The tuner is defined by its formula, which is the unique map the filed "chosen" one must be |
| §6(a) claims: injectivity, tuner, positivity | 3.6(a)(i)–(iv) | reworded, status T2 as filed |
| §6(a) claims: still functions form a subalgebra; frozen ⇔ still; trivial-hue criterion | PressureLawsAndTaggedPacketsPartX (its §1.1(d) by its triage) | moved, to break the supply cycle of triage G1 |
| §6(b) Stations | 3.6(b) | reworded |
| §6(c) Steps | 3.6(c) | reworded. The claim "under Probing a step is an upgrade" is moved to PressureLawsAndTaggedPacketsPartX (its §2.7(d)), triage G1 |
| §7(a) Barriers, fee, debit, Pad | 3.7(a) | reworded. The claim "a barrier gives Slope at every station" is moved to PressureLawsAndTaggedPacketsPartX (its §2.7(e)) |
| §7(b) Moves | 3.7(b) | compact: reworded. Split and ground: moved to PressureLawsAndTaggedPacketsPartX (its §2.7(f)), the ground move by the triage's rule (Decisions 1) |
| §7(c) Cabins, machine game | 3.7(c) | reworded |
| §7(d) Consoles, Games, one play | 3.7(d) | reworded. The station clause of the one-play claim is stated for nonempty N, as the library's Console.lanes has it |
| §7(e) Theorem (console supply) | 3.7(e), as the named statement ConsoleSupply | moved. The proof (filed status T2) is PressureLawsAndTaggedPacketsPartX's (its §2.7(g)), by triage G1(c); the statement and its hypotheses are as filed |
| §8(a) Layers and Local | 4.8(a) | cited: PressureLawsAndTaggedPacketsPartIII §4.10 (as filed) |
| §8(b) Digits | 4.8(b) | reworded |
| §8(c) Layouts | 4.8(c) | reworded |
| §9(a) GateStep | 4.9(a) | reworded. GateStepAll is added (triage G8) |
| §9(b) Theorem and its "more precisely" clause; outline; manuscript and differences | 4.9(b) (two named statements, status as filed), 4.9(c) (the T1 composition, added), the outline after 4.9, and "Comparison with the manuscript" | reworded |
| Why it matters for the library (end goal) | Summary, first paragraph | reworded |
| Known sources | References; sources.toml | reworded. Lines of build/main.tex are not cited; printed numbers only (G12) |

## Beyond the filed text

- 1.2(g), the Ruzsa inequality for a joint deck (triage G7).
- 2.3(f), the basic facts (triage G2).
- 2.5(b), the standard partition.
- 3.6(a)(i), base change of an action, made explicit.
- 3.6(a)(iii), the uniqueness of the tuner.
- 4.9(a), GateStepAll (triage G8).
- 4.9(c), the composition (triage G1(c)).
- All Checks are mine. The two Checks in ℤ/2 of the addition are filed.
- The comparison citation Tao10.
- The Conventions bullets on choices, tests and words with other meanings.
- The Comparison and Downstream consumers sections.

## Doubts about the filed text

- **Slip.** "the statement P of RankAndOrderOfVanishing §5 (the effective count of primes)". At the head of RankAndOrderOfVanishing's pull request, which is where PressureLawsAndTaggedPackets's Conventions cite it, P is §4.1. Corrected as a slip, the same way Part I and its sibling triages do.
- **The filed citations of Part I.** They use the numbering of Part I's filing (§§1–16). They are mapped to Part I's README ids (G4). This is not a correction of content.
- **Statuses that a complete route would raise.** The filed statuses of §6(a) (T2) and of the claims of §7(a)–(d) (T2) are kept. The routes this README writes for the claims kept are complete; the README says so beside the status.
- **Vacuity of GateStep over ℚ.** GateStep is not false. It is vacuous for setups over fields without a Galois totally complex subfield, because Engines quantifies over such fields (Check of 4.9).
- **Not opened.** I did not open the library's import closures claimed in "Manuscript and differences" (the absence of zeta and prime-count files from the closures of Transmission.lean and Realize/Console.lean); they are carried as filed. Nor did I open the [ERH] manuscript that OAI26RHE 3.6.4 cites. The citation is at OAI26RHE line 12573, as filed.

## Notes for the maintainers

- **Merge order.** This roadmap's true place is after PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and ArithmeticTensorProductFormulaPartX, none of which is in the merge order. The five UNRESOLVED section-check lines last until they are on main or in open pull requests. They are proved sound above.
- **Ownership that depends on later parts.** The moves of G1 (M1–M7 and the ground move to PressureLawsAndTaggedPacketsPartX) and of G2 (2.3(f), cited by PressureLawsAndTaggedPacketsPartVI) rely on those parts' designs adopting their triages, which both do. PressureLawsAndTaggedPacketsPartXI's triage records that its stale remark on Part V §6(a) should point to Part X.
- **The addition's id.** The EntropyAndSourceCoding section added here takes main's next free id in Layer 1 (1.4). Open pull request #7099 also adds a 1.4, so whichever merges second renumbers.
