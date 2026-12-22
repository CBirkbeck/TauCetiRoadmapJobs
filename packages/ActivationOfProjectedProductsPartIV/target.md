Verdict: part-ii
Name: ActivationOfProjectedProductsPartIV
Base: ActivationOfProjectedProducts
Owner: none

## Scope

This is Part IV of the five-part roadmap whose Part I is ActivationOfProjectedProducts. The filed
text, which the design reads whole, is `packages/ActivationOfProjectedProductsPartIV/filed.md`.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | ActivationOfProjectedProducts | target #41530; triaged `design` (board pull request #42695) |
| II | ActivationOfProjectedProductsPartII | target #41536; triaged `part-ii` (board commit e664c87) |
| III | ActivationOfProjectedProductsPartIII | target #41537, claimed; no triage file yet |
| IV | this roadmap | target #41538 |
| V | ActivationOfProjectedProductsPartV | target #41539, available |

The family's headline is the activation inequality, a predicate on a studio stated in Part II
§15(c). Parts III–V prove it for every studio whose costs carry a bank arena at an embedding of the
number field into ℂ_2, under the world rules WAPI. Its manuscript counterpart is Proposition 8.43
with Assumption 8.62 of OAI26TSF.

This part supplies three interfaces to that proof:
1. **The bank class and banks from scenes** (Layers 1–2). A bank is an arena of costs at a finite
   place that satisfies one inequality between the price of a full readout and the price of a
   quadratic readout. Every scene with modular prices carries costs with a bank arena at every
   prime p and every embedding into ℂ_p (§8(b)). The proof goes through one hydro engine at a time
   (§7(f)).
2. **Light and good beacons** (Layer 3). Light is the existence of a valid prism, the formal
   counterpart of the manuscript's certificate for a block. The shine theorem dilates a valid
   prism over radial bins into a good beacon whose credit pays for the claim (§13(b)).
3. **The radar at the prime 2** (Layer 4). Under WAPI, a bank at an embedding into ℂ_2 and a good
   beacon compare the price of reading input bits at their depths with the price of reading the
   outputs at the beat, up to the beacon's credit less its toll (§17).

**Why `part-ii`.** The target is one part of the family that Part I opens, and it continues the
family in the same direction. It builds on Part II's problems, groupings, fleets and tangents
(§14) and on Part III's cages and hydro engines (§§15–16), and Part V consumes it. Part I is the
Base by the board's convention for the later parts of a family, as for Part II of this family and
for the PressureLawsAndTaggedPackets and ArithmeticTensorProductFormula parts.

**No merge, no duplicate.** I compared the target by object with every open target and design on
the board, with main, and with the open roadmap pull requests. The objects compared were:
- stencils, scores, desks, Full and Ask tests, the bank class;
- chords, products that miss a window, glasses and lenses of cells;
- stages, reaches, commands and trios of an engine;
- local worlds, taps, evaluation algebras, steepness along fences, supports and their projections;
- voices, dials, jobs, trials, blocks and rehearsals; reels, tunes, rigs and tickets;
- tints, spots, facets, prisms, light; momentum cells and boxes; bins and zones; lexicographic
  scores;
- beacons and the shine theorem; halos, coasts and desks of a beacon; literal bits; cabins,
  shields and the radar.

Findings:
- *PressureLawsAndTaggedPacketsPartIII* (design #42514). It owns realizable profiles, tests,
  arenas with their 21 clauses, pools, quotes and the arena of a pool (filed §§1–3; its G5), and it
  proves WAPI (§9(d)). Its triage says in so many words that the local worlds and evaluation
  algebras behind its route are **not** stated there, and that this part's filed §5 states them.
  It names this part's §8(a) as the theorem that the arena of a pool is a bank. Its §3(c) (costs
  from modular prices carry an arena at every finite place) cites the same library file as §8(b)
  here (`Apex/Bank/FromScene.lean`). §8(b) is the stronger statement that the arena is a bank, and
  it cites §3 there. Supplier, no overlap.
- *PressureLawsAndTaggedPacketsPartII* (design #42128). It owns configurations, costs, means,
  engines, tapes, `Has`, `Mix_u`, the product formula and the engines `E_r` (filed §§1–11). It
  names `Apex/Bank/FromScene.lean` as a consumer that composes its §§9–11 with PL III §3.
  Supplier, no overlap.
- *PressureLawsAndTaggedPacketsPartIV* (design #42520). It owns slope sectors, cones, faces, the
  angular measure, mass, the polar form of Λ and charts (filed §10, library `Apex/Wind/`). §10(b)
  here (boxes in Mom as good spots, with a lower bound on their Λ-mass) uses its §10(c). Its §10(a)
  "boxes of slopes are sectors" concerns slopes, not boxes in Mom. Supplier, no overlap.
- *PressureLawsAndTaggedPacketsPartV* (design #42579). Its §3(b) defines *actions* of a scene on a
  commutative algebra over any commutative ring, with the laws of signal models and no norm
  (library `Spectrum/Action.lean`; its G6). §2(b) here is stated for exactly that object (the
  library's `Weave/Miss.lean` takes an `Action`), so it cites PL V (G4). Its stages and cabins are
  other objects (G8).
- *SimultaneousFeasibilityOfPrices I–IV* (#41540–#41543) and *SimultaneousArithmeticRealization
  III* (#41549). They name §1(d) only to say that their wallet bank is a different object.
- *SimultaneousArithmeticRealization V* (#41551). Its quotes, choruses and voices (§§21–23,
  library `Gate/Encore`) are other objects than the voices of §5 here (`Apex/Chorus`) and the
  quotes of PL III §3.
- *ObstructionToMixing I* (#41706). Its "lexicographic scores" belong to its own decoder, not to
  §12 here.
- *Main and the open heads* (`roadmaps grep`). There are no matches for beacon, radar, halo,
  literal bit, momentum cell, activation inequality, bank inequality, local world or evaluation
  algebra in this sense. "Stencil" occurs only as the stencil of a finite-difference scheme
  (FiniteDifferenceStabilityAndMethodOfLines, LaxEquivalenceAndFiniteDifferenceSchemes), another
  object. No roadmap states the separation of a compact set of lexicographically positive
  vectors by a linear form.
- *Tau Ceti and Mathlib.* Neither states anything of this part. The Mathlib tools the routes use
  are present at the pin (Sources).

**What this part owns.** Four layers, in the filed order, which the dependencies force. Section
numbers are the filed ones (G1).

1. **Stencils, desks, the bank class, chords and lenses** (filed §§1–3).
   - Stencils on a frame for a fleet, with windows, tags, scores, thresholds and rates. Goodness
     and credit. Desks, fitting, the tests Full and Ask, and the bank class (§1).
   - Chords of a relation and their four laws. Products of window-supported elements that miss a
     cell vanish under every action (§2).
   - Glasses of a window and their existence. Lenses of a stencil, routes to a desk, and foci with
     a gap and an error (§3).
2. **The bank inequality at one engine; banks from scenes** (filed §§4–8).
   - Stages of an engine, logs, Keeps, reaches, commands and trios, with the midpoint step (§4).
   - Local worlds, admissible tapes, taps, evaluable signals, the evaluation algebra `A_W(x)` with
     its supports and projections, values and profiles of words. Jobs, trials, blocks. Voices,
     dials, rehearsals, Passes, Shines and Amplifies, with the dial trio, the dial charge and the
     lift (§5).
   - Reels, tunes and rigs (§6).
   - Tickets and the bank inequality at one hydro engine (§7).
   - Pools of hydro engines give banks. Scenes with modular prices give costs with a bank arena at
     every finite place (§8).
3. **Prisms, light and the shine theorem** (filed §§9–13).
   - Tints, spots, facets, prisms, light (§9).
   - Momentum cells and boxes (§10).
   - Bins, zones and tangent scores (§11).
   - Lexicographic scores (§12).
   - Beacons and the shine theorem (§13).
4. **Halos, literal bits and the radar** (filed §§14–17).
   - Halos of a sector, the moment of a slab in a cone, coasts, Ready and the desk of a beacon
     (§14).
   - Reading a literal bit under WAPI (§15).
   - Cabins, shields, backs, the toll and the statement Radar (§16).
   - The radar theorem (§17).

**Imported by name and section, never restated.** The ids are in G2.
- *PressureLawsAndTaggedPackets (Part I, "PL")*, pull request #7656:
  - Conventions: bands and `ℓ_b`;
  - 1.1: scenes, frames, `M_F`, `q₁`, `site_F`, cells, slabs;
  - 1.2: Λ, mass, moment;
  - 1.3: signal models, projections `e_(F,U)`, symbols, words;
  - 1.4: `W(A)`, ghosts, lifted projections, `wval`;
  - 1.5: worlds, Forward;
  - 2.1: the world rules (rule (vi)) and WAPI.
- *PressureLawsAndTaggedPacketsPartII* (design #42128), filed:
  - §1: sites, `core` (a pointer to ArithmeticTensorProductFormulaPartX §5);
  - §§2–5: configurations, records, holding, costs, flavours `fin(v)`, means, engines, tapes,
    `used`, `Has`, `Mix_u`;
  - §§9–11: the formula from modular prices, the engines `E_r`, and the costs of a formula with
    the composite §11(c).
- *PressureLawsAndTaggedPacketsPartIII* (design #42514), filed:
  - §1(c): compactness of realizable profiles;
  - §2(a)–(b): tests, windows, `Valid`, `Meets`, arenas and the clauses compact, model, wall,
    test, add_test, base, mono and copy_bit;
  - §3: pools, quotes `quote_E` and the arena of a pool (its G5);
  - §4(b)–(c): heads and `Deep`;
  - §9(d): WAPI holds.
- *PressureLawsAndTaggedPacketsPartIV* (design #42520), filed §10(a), (c), (f): sectors, cones,
  faces, interior, mass, the density and polar form of Λ, charts and Riesz vectors.
- *PressureLawsAndTaggedPacketsPartV* (design #42579), filed §3(b): actions over a commutative ring
  (G4).
- *ArithmeticTensorProductFormulaPartII* (pull request #7877): 1.4(c) (dilation of Λ) and 1.4(d)
  (finite Λ-mass away from 0).
- *ArithmeticTensorProductFormulaPartX* (design #42130), filed:
  - §5: scenes with modular prices;
  - §12(a): the star scene has them, for the corollary of G7 only.
- *ActivationOfProjectedProductsPartII*, filed §14(a), (c)–(e): problems and ranges; groupings
  and validity; chunks, fleets, slots, entries, `Wet`, payoff; tangents and the density `dens(R)`.
- *ActivationOfProjectedProductsPartIII*, filed:
  - §15: the row set `R(S, L)`, fences and their sides, cages, ignite, flash, the slot signals
    `spawn_s`, the products `emit_j`, the class Hydro, and §15(a), cages exist on windows;
  - §16: the engines of nominal inner data are hydro.
- *Mathlib*, each name checked at the pin (Sources).

**Boundaries.**
- *The activation inequality is not proved here.* Part V turns light into a good beacon (§13(b)
  here), and the radar (§17 here) into a call, and the call into the inequality (Part V §§9(d),
  14(c)–(d)). The chain is stated in the Scope as a forward pointer only, never on a *Needs:* line.
- *Pools, quotes and the arena of a pool are PL III §3's* (G3). §8(a) states only that such an
  arena is a bank when every engine of the pool is hydro.
- *The local worlds and evaluation algebras are this part's* (§5). PL III's triage placed them
  here, and PL III's route names them by locator only. They are stated once, here (G3).
- *Hydro engines are Part III's.* §§5–8 use the class and its theorem; they restate neither.
- *Charts of the scene are PL IV's* (§10(f) there). Part I's charts (finite sets of spots) are
  another object (G8).
- *The manuscript's task costs are not defined.* M2 Definition 8.44 and Theorem 8.45 give pure
  tasks a cost with rules and a Wishart estimate. The bank inequality takes their place. Filed
  "Manuscript" paragraphs stay as one-line comparisons and state no target.

## Corrections and generality (binding on the design)

**G1. Section ids, and a mapping table.** Open targets cite this part by its filed numbers:

| Citer | Filed sections cited |
| --- | --- |
| ActivationOfProjectedProductsPartV (#41539) | §§1(d), 2(a), 8(b), 9, 9(c), 9(e), 10(a), 10(b), 11, 13, 13(a), 13(b), 14(a), 14(c), 16, 17 |
| ActivationOfProjectedProducts, PartII, PartIII (#41530, #41536, #41537) | §§1(d), 8(b), 13(b), 17 in their Scope chains; Part II §17(10) names §9 and Part III §17(1) names §1(d), both in comparisons |
| PressureLawsAndTaggedPacketsPartIII (triage) | §5 (local worlds), §8(a) (the arena of a pool is a bank) |
| SimultaneousFeasibilityOfPrices I–IV, SimultaneousArithmeticRealization III | §1(d), as a homonym only |

Recommended scheme, as in the triages of Parts I and II and of the PressureLawsAndTaggedPackets
parts: the minor id is the filed number.
- §§1–3 become 1.1–1.3.
- §§4–8 become 2.4–2.8.
- §§9–13 become 3.9–3.13.
- §§14–17 become 4.14–4.17.

If a check refuses ids that are not contiguous, use 1.1–1.3, 2.1–2.5, 3.1–3.5 and 4.1–4.4.
Either way:
- Conventions carries a table from every filed § to its README id;
- the filed clause labels are kept, and a new clause takes the next free letter.

**G2. Supplier citations, mapped.**

| Filed citation | Id to cite |
| --- | --- |
| PL §1 (scenes, frames, `M_F`, `q₁`, slabs, cells) | PressureLawsAndTaggedPackets 1.1 |
| bands, `ell(b)` | PressureLawsAndTaggedPackets, Conventions (`ℓ_b`) |
| Λ, mass, moment | PressureLawsAndTaggedPackets 1.2 |
| PL §1(b) (signal models, `e_(F,U)`, symbols, words) | PressureLawsAndTaggedPackets 1.3 |
| PL §1(b), the laws of an *action* (§2(b)) | PressureLawsAndTaggedPacketsPartV filed §3(b), recommended id 2.3(b) (G4) |
| PL §1(c) (`W(A)`, ghosts, lifted projections, `wval`) | PressureLawsAndTaggedPackets 1.4 |
| worlds, Forward | PressureLawsAndTaggedPackets 1.5 |
| PL §4 (world rule (vi), WAPI) | PressureLawsAndTaggedPackets 2.1 |
| PL II §§1–5, 9, 10, 11 | PressureLawsAndTaggedPacketsPartII, recommended ids 1.1–1.5, 2.9, 3.10, 3.11 (its G1); §11(c) for the composite |
| PL III §§1(c), 2(a), 2(b), 3, 4(b)–(c), 9(d) | PressureLawsAndTaggedPacketsPartIII, recommended ids 1.1(c), 1.2(a), 1.2(b), 1.3, 2.4(b)–(c), 4.9(d) (its G1) |
| PL IV §10(a), (c), (f) | PressureLawsAndTaggedPacketsPartIV, recommended id 5.10 (its G1) |
| ArithmeticTensorProductFormulaPartII §1 (Λ) | Λ itself is PressureLawsAndTaggedPackets 1.2 |
| ArithmeticTensorProductFormulaPartII §1(c), §1(d) | ArithmeticTensorProductFormulaPartII 1.4(c), 1.4(d) at #7877 |
| ArithmeticTensorProductFormulaPartX §5, §12(a) | its README ids once designed; filed numbers until then |
| Part II §14(a), (c)–(e), §15(b) | ActivationOfProjectedProductsPartII 4.14, 4.15(b) (its G1) |
| Part III §§15, 15(a), 16 | ActivationOfProjectedProductsPartIII, by the ids its design adopts |
| Part I §§1(c), 2(a) | Notation only, to name other objects; never on a *Needs:* line |
| Part V §§4, 5(e), 9(d), 14(c)–(d) | Scope prose only (a consumer); never on a *Needs:* line |

Two filed details, checked against the suppliers' current texts:
- *The clause compact (§15(b)).* PL III §2(b) has the clause, and PL III §1(c) proves it, as
  filed. The *Needs:* line of §15 cites both (recommended ids 1.2(b) and 1.1(c)).
- *"Λ(slab) < ∞ by ATPF II §1(d)" (§14(b)).* ATPF II 1.4(d) bounds the Λ-mass of `{‖x‖ > s}`, and
  a slab `{a < q₁ < b}` with `a > 0` lies in `{‖x‖ > a}`. PL 1.2 states `mass(slab_F(b)) = μ_b`
  directly. Cite PL 1.2 for slabs, and ATPF II 1.4(d) for windows (§11(c)).

**G3. Ownership at the boundary with PressureLawsAndTaggedPacketsPartIII.**
- *Pools.* PL III §3 defines pools, the quote `quote_E(c, ts)` (independent of the implementing
  tape) and the arena of a pool (its G5). §8(a) here cites them. It does not restate the filed
  pool definition. Its statement reads: "for a pool of PL III §3 whose engines are all hydro, the
  arena of the pool is a bank". The filed Route of §8(a) (quotes real and bounded in i, the mean
  monotone, additive and normalised) stays as the route.
- *§8(b) and PL III §3(c).* PL III §3(c) proves that costs from modular prices carry an arena at
  every finite place. §8(b) proves that some such arena is a bank, by the same pool: PL II
  §§10(a), 11(b) give the engines `E_r` and the mean of the formula at v, and Part III §16 makes
  every `E_r` hydro. The route cites PL III §3(b)–(c) for the pool and its arena, and adds §8(a).
- *Local worlds.* §5 states local worlds `(c, t, E)`, admissible tapes, `Bound`, `Tap_W`,
  evaluable signals, the algebra `A_W(x)` with `val_W`, steepness, guarding, `Supp(x, F, U)`, the
  projections `e_(F,U)` of `A_W(x)`, values and profiles of words, jobs, trials and blocks. They
  are stated here once, at the filed generality (any normed field 𝔽, any field K, any ring map v).
  - The README says that PL III's route (2)–(4) uses these objects.
  - The design checks the filed description against `Virtual/Evaluation.lean`. There, `A_W(x)` is
    the separation quotient of the evaluable signals with the tap seminorm, *not* completed; the
    filed "completeness apart" is right. PL III's filing describes the algebra as completed. If
    PL III's README keeps that sentence, the report says which file each part reads.
- *Never both.* If PL III's accepted README states any of §5's objects after all, §5 cites it and
  states only the rest.

**G4. Other objects owned by suppliers.**
- *Actions.* §2(b), §3(a) and §6 use "an action": linear maps `e_U` of a commutative algebra over
  a commutative ring, with the laws of signal-model projections and no norm. The filing attributes
  this to "PL §1(b)". PL 1.3 defines only normed signal models over ℂ_p. PressureLawsAndTaggedPacketsPartV
  filed §3(b) defines exactly this object (its G6, library `Spectrum/Action.lean`), and the
  library's `Weave/Miss.lean` takes an `Action`. So §2(b) cites PL V §3(b). The README says that
  PL 1.3's signal models and the algebras `A_W(x)` of §5 are instances. This makes PL V a
  supplier (R1).
- *The row set.* Part III §15 introduces the library's row set `R(S, L)`, an infinite set
  containing ℕ (`Virtual/Names.lean`). §4 cites it there. It adds here only what Part III does not
  state: the physical names (those in ℕ), the auxiliary names, and the injective naming
  `name(z, s)` of §5.
- *Fleets.* Chunks, fleets, slots, entries, `Wet` and `payoff` are Part II §14(d). §1 recalls them
  by citation. It defines `kept(j; s, t)` only if Part II's README does not.
- *Fences, cages, ignite, flash, spawn and emit* are Part III §15. §§2(a)(iii), 5 and 6 cite them.

**G5. Choices in the library's definitions.** `Suggested.lean` may not contain `.choose` or sorry'd
data, and the README must say what the choices are. The library makes these:
- *The interior slope of a halo.* `Mist/Halo.lean` defines `tip_K(d) = d·dir(x_K)` with
  `x_K = k.solid.choose`. State halos for an explicit interior slope, `halo(K, x, d)` for x in
  the interior of K, and state §14(a)–(d) for every choice of interior slopes. The coast (or the
  beacon) carries the choice. §§16–17 then hold for every choice, so the radar does not depend on
  it.
- *The retraction r of §5.* In the value of a word at x, a leaf that c does not hold at
  `core(x)` is replaced by `f∘r`, r a chosen map. State the value for any such r, and add a clause
  that the value does not depend on r. If the design finds that it does depend on r, it makes r a
  parameter of the job and says so.
- *The quote.* `quote_E` is PL III's, independent of the implementing tape.
- *The bound `A_n` of a cage* is Part III's.
- *Existence statements* (lenses §3(d), reels and logs §6(e), rehearsals §5(c), beacons §13(b))
  assert existence only. That is already the filed form.

**G6. Generality: final targets beside the filed ones.**
- **(a) Lexicographic positivity in every dimension (§12).** Let n ≥ 1 and K ⊆ ℝ^n be compact,
  every x ∈ K nonzero with its first nonzero coordinate positive. Then some linear form f has
  `f ≥ 1` on K.
  - Route: induction on n, by the filed two-function step (a positive part and a remainder, on the
    compact piece where the next level is small).
  - The filed ℝ³ statement is the case n = 3 and stays a final target. §12(b) is then stated for
    scores with values in ℝ^n.
  - T1.
- **(b) Beacons at every beat (§13).** The filed beat is the constant `log 2/8`. Define beacons and
  good beacons for a beat parameter b > 0: thresholds `h_k ≤ 2b`, and `h_k ≤ b·p_∗` on `Z(j)`.
  - The shine theorem: if `Light(A, c)`, then for every chart and every b > 0 some good beacon
    with beat b has `b·c ≤ credit(B)`.
  - The filed route is linear in the beat (the entry thresholds are `c_i(1 − 2q)·b`), so it is
    T1.
  - The filed statement is the case `b = log 2/8`.
- **(c) The radar at every prime (conditional).** M2 Theorem 8.45 (p. 204) works modulo any prime
  p, with input bands of ratio p. Its §8.6.2 (p. 207) reads outputs at depth `s = log p/(2p²)`,
  which is the filed beat at p = 2. The library has p = 2 only. Two arena facts limit the general
  form:
  - the clause copy_bit reads `{0, 1}`-valued functions only (PL III §2(b));
  - every other step of §17's route uses p = 2 through `|2| = 1/2`, the ℤ/2 chord identity,
    `log 2` in `dab` and halos, and §15(c) on bands of ratio 2.

  So the design checks the following general form and, if every step carries, states it as a
  final target beside the filed radar (T1, written here, not in the library):
  - *Cabins at p.* The wires stay `{0, 1}`-valued, as copy_bit needs. The echoes and the `air_j`
    take values in ℤ/p, and `air_j = chord(wire) − Σ echo` mod p.
  - *Constants at p.* `dab` and halos use `log p` in place of `log 2`. The beacon has beat
    `b_p ≤ log p/2`, input bands `(minima(i), p·minima(i))`, and depths with
    `2b_p ≤ depth(i)·minima(i)` and `depth(i)·p·minima(i) ≤ log p`. The manuscript's `s` with
    `depth(i) = p·s/minima(i)` satisfies these, and at p = 2 they are the filed constants.
  - *Toll at p.* `toll_p = Σ_i depth(i)·log p·mass(color i)`.
  - *Statement.* Under WAPI, for a bank arena of H at `v : K → ℂ_p`, a good beacon with beat
    `b_p` and a coast: `Radar_p(H, v, C)`.
  - *Route.* §17's steps: the chord identity holds in ℤ up to `p·m`, so its valuation is
    `≥ log p`. §15(c) applies on bands of ratio p. §14(b) gives `moment → log p·mass`. The banks
    of §8(b) exist at every prime.

  If a step fails, the design states the clauses that do carry, names the failing step in the
  README, and keeps the filed radar at 2, which Part V cites, unchanged (R4). Either way no
  general-prime activation inequality is introduced; Part II's triage (its G8) keeps §15 there at
  the prime 2.
- **(d) Banks for the costs of every formula (§8).** The library's route (`from_scene`) uses
  modular prices only to obtain a formula F (PL II §9). It then builds the pool from the costs of
  F (PL II §11). So state §8(b′):
  - *Statement.* For every scene S, number field K and formula F for (S, K) (PL II §7), the costs
    of F (PL II §11(b)) have, at every prime p and every `v : K → ℂ_p`, the arena of their pool,
    and it is a bank.
  - §8(b) as filed follows with PL II §9, and stays a final target.
  - T1 given the cited sections.
- *Kept as filed, already general:*
  - §4, §7(f): any normed field 𝔽 (the library's `earn_literal` takes any normed field);
  - §2(a)(iv): any ultrametric normed ring;
  - §2(b): any action over a commutative ring;
  - §3: any window with compact closure;
  - §15: every prime p;
  - §8: every prime and embedding.

**G7. Composites and unconditional corollaries.** WAPI holds (PL III §9(d)), and the star scene
has modular prices (ArithmeticTensorProductFormulaPartX §12(a)). So the design adds, after §17,
two corollaries, each T1 from the cited sections:
- (i) For every bank arena R of costs H at `v : K → ℂ_2`, every good beacon B and every coast C:
  `Radar(H, v, C)`, with no WAPI argument.
- (ii) For every scene with modular prices and every number field K, there are costs H over
  (S, K) with a bank arena at every finite place (§8(b)), and with `Radar(H, v, C)` for every
  `v : K → ℂ_2`, every good beacon and every coast. For the star scene this holds with no
  hypothesis.

The filed statements keep their instance argument and hypothesis, as filed ("deep terms"). Both
corollaries are named in the Scope as what Part V may use.

**G8. Homonyms, said once in the README.** These words name objects of this part that are not the
objects of the same name elsewhere:
- *stencil*: not the Stencil of PressureLawsAndTaggedPacketsPartVIII §4, nor the stencil of a
  finite-difference scheme;
- *desk*, *ticket*: not PL 1.9's desks and tickets;
- *reel*: not PL IV §2's reels;
- *rig*: not the rig of a context in Parts I and II;
- *stage*: not PL V's stages;
- *prism*: not PL III §7's Witt prisms;
- *spot*, *chart*: not Part I §§1(c), 2(a); a chart here is PL IV §10(f)'s chart of the scene;
- *cabin*: not PL V §7's cabins;
- *fence*: Part III §15's fence, not PL VIII §4's Fence;
- *voice*, *quote*: not SAR V §§21–23 (Voice, quotes, choruses);
- *local world*: the library calls it `World` (`Virtual/Acquire.lean`), but it is not a world of
  PL 1.5;
- *block*, *Ready*: not Part II §14(c)'s blocks of a certificate or §15(b)'s Ready;
- *bank*: not the wallet bank of SimultaneousFeasibilityOfPrices;
- *glass*, *lens*: not the glass of ExtractionOfGaussianFlagsPartV, nor anything of the library's
  `RankCircuits/Lens` files that RestrictionSpacesOfStations restates.

The filed Notation lists *pool* among this part's own words. It is PL III §3's (G3), so the README
drops it from that list.

**G9. Statuses.** Keep the filed statuses:
- T2 (exact statement, an outline of the library's steps): §5, §6;
- T1 given the cited sections or earlier sections: §§2–4, 7, 8, 10–15, 17;
- definitions: §§1, 9, 16 (with T1 remarks).

Do not upgrade the T2 sections. §5's facts on `A_W(x)` rest on `RankCircuits/Virtual` (Acquire,
Tap, Evaluation, Fence, Split, Band, Project, Execute). PL III's filer says the proofs of those
files were not followed, so the README keeps them T2. The G6 statements are T1 written here,
except (c), whose status the design records after checking.

**G10. Presentation and locators.**
- The README presents the three interfaces in its own organisation and does not describe itself
  as a restatement of the library or of the manuscript. The layers keep the filed names, which
  are names of the mathematics.
- OAI26TSF is cited by printed number and page, never by lines of `build/main.tex`, which the
  filing uses. Pages are checked against the running heads (Sources):
  - Proposition 8.43 is on p. 203;
  - Definition 8.44 and Theorem 8.45 (pure tasks, the rules, the Wishart estimate) are on p. 204;
  - §8.6 and §8.6.1 begin on p. 205;
  - §8.6.2 runs from p. 207 (`s = log p/(2p²)` there) to p. 213;
  - Definition 8.61 and Assumption 8.62 are on p. 222, in §8.7.3.
- OAI26lib is cited by path and declaration. Line numbers go in reports only. Library identifiers
  appear in plain type.

## Final targets

Notation and status words as filed. Library paths are under `lean/OAI/NumberTheory/EllipticRank/Apex`
("AX") and `lean/OAI/NumberTheory/RankCircuits` ("RC"), in OAI26lib at commit 25d68c0. Each item
restates every clause of the filed section in the design's own words, with the corrections above.
The summaries fix hypotheses and objects; they are not full clause lists.

### Layer 1: stencils, desks, the bank class, chords, lenses

- **§1 Stencils, desks, Full and Ask, the bank class** (definitions; (c) T1).
  - A stencil J on a frame for a fleet: slot and entry windows, tags, `edge`, thresholds, rates, q.
    Good: compact closures, kept terms present and landing in their entry windows, scores (with
    exact additivity on kept terms and gap 1 elsewhere), `h_k > 0`, `Wet`, rates below the slot
    masses. `credit(J) = payoff`.
  - A desk L: windows, tags and a threshold d, with `cap(L) = Σ_i d·mass(U(i))`, and fitting.
  - (c) Full and Ask tests, with the validity clause.
  - (d) *The bank class.* An arena A of costs H at `v : K → ℂ_p` is a bank if, for every good
    stencil J fitting a desk L and all valid `(c, ts)` and `f_i` held at core 0 with `|f_i| ≤ 1`:
    `cost(c, ts + Full(L, f)) + credit(J) ≤ cost(c, ts + Ask(J, L, f)) + cap(L)`.
  - The filed Check.
  - Library: `Weave/Stencil.lean`, `Weave/Book.lean`, `Bank/API.lean` (Bank).
- **§2 Chords and products that miss a window** (T1).
  - (a) chord laws (i)–(iv). `chord_kept = emit_j` is cited from Part III §15.
  - (b) For an action (G4): vanishing of `e_W(xy)` when `(U + V) ∩ W = ∅`, and the localisation
    `e_W(e_U x·e_V y) = e_W(e_(G∩U) x·e_(H∩V) y)`.
  - The route uses Mathlib `geometric_hahn_banach_open`.
  - Library: `Weave/Chord.lean`, `Weave/High.lean`, `Weave/Miss.lean`, `Weave/Local.lean`,
    `Bank/Loud.lean`.
- **§3 Glasses and lenses** (T1).
  - (a)–(b) Glasses exist with small pieces, and adapted to a continuous function and an open
    cover. The route uses Mathlib `lebesgue_number_lemma_of_metric`.
  - (c)–(d) Some lens of a good stencil fitting L has a route to L and a focus with gap `d(L)` and
    any error δ > 0.
  - Library: `Weave/Glass.lean`, `Weave/Lens.lean`.

### Layer 2: the bank inequality at one engine; banks from scenes

- **§4 Stages, reaches and the midpoint step** (T1). For an engine E over `R(S, 𝔽)` (Part III
  §15) at `v : K → 𝔽` and a good configuration c:
  - (a) for a command w: `Reach(b, β, P)` iff `cost(b + w) ≤ β`;
  - (b) commands add, and trios combine;
  - (c) the midpoint step `Reach(b, (β + β′)/2, R)`.
  - Library: `Chorus/Base.lean`.
- **§5 Local worlds, dials and amplification** (definitions; T2).
  - The local-world vocabulary of G3.
  - Voices, dials, rehearsals, large sets of blocks, cues and played voices; `Passes`,
    `endpoint` (PL III's quote), `Shines`, `Amplifies`.
  - (a) the dial trio;
  - (b) the dial charge `Reach(b, β + a·mass(U), P ∧ val x ≥ a)`, also for finitely many dials;
  - (c) the lift for hydro E, with the played-voice calculus.
  - Library: `Chorus/{Dial, Build, Slots, Flash, Tests, Lift}.lean`;
    `RC/Virtual/{Names, Acquire, Evaluation, Yard, Fence, Band, Project, Execute, Multiply,
    Value, Probe, Quote, Pull, Block}.lean`.
- **§6 Reels, tunes and rigs** (T2).
  - (a)–(d) the tune calculus;
  - (e) for hydro E, a reel and a log carrying a rig with the real endpoints q, p of Ask and Full.
  - Library: `Bank/{Loud, Reel, Tune, Rig}.lean`.
- **§7 Tickets and the bank inequality at one engine** (T1 given §§4–6).
  - (a)–(e) the ticket calculus.
  - (f) **Theorem.** For a stage (c, E), E hydro over any normed field, J good fitting L, valid
    ts, `E(c, empty tape) > −∞`, and `f_i` held at core 0 with `|f_i| ≤ 1`:
    `endpoint(ts, Full) + credit(J) ≤ endpoint(ts, Ask) + cap(L)`.
  - Library: `Bank/Ticket.lean`, `Bank/Earn.lean` (earn_literal).
- **§8 Banks from scenes** (T1 given cited).
  - (a) The arena of a PL III §3 pool of hydro engines is a bank (G3). Library: `Bank/Earn.lean`
    (pool_bank), `RC/Virtual/{Pool, Arena}.lean`.
  - (b) **Theorem.** For a scene with modular prices and a number field K, there are costs over
    (S, K) with a bank arena at every prime p and every `v : K → ℂ_p`. Library:
    `Bank/FromScene.lean` (from_scene).
  - (b′) (G6(d)) The same for the costs of every formula.
  - The deep term is the hypothesis of modular prices, as filed.

### Layer 3: prisms, light and the shine theorem

- **§9 Tints, spots, facets, prisms and light** (definitions, with the filed Check).
  - Good tints; good spots offering a rate; facets good for a tint; prisms valid with claim c.
  - `Light(A, c)`.
  - Library: `Prism/API.lean`, `Prism/Cuts.lean`; `ACT/Cert.lean` located.
- **§10 Momentum cells and boxes** (T1).
  - (a) the closure properties of momentum cells;
  - (b) boxes are good spots offering `(1 − q)·dens(R)·Π_k w_k`, via PL IV §10(c) and Mathlib
    `Convex.addHaar_frontier`.
  - Library: `Prism/Cuts.lean`, `Prism/Rect.lean`.
- **§11 Bins and zones** (T1).
  - (a) the numerical facts on bins;
  - (b) bin uniqueness at w = 0;
  - (c) zones are cells with offered rates `r/c_i`, via ATPF II 1.4(c)–(d);
  - (d) tangent scores and bin selection (Part II §14(e)).
  - Library: `Prism/Bins.lean`, `Prism/Scale.lean`, `Prism/Trace.lean`.
- **§12 Lexicographic scores** (T1).
  - (a)–(b) as filed in ℝ³;
  - (a′)–(b′) in ℝ^n (G6(a)).
  - Library: `Prism/Height.lean`.
- **§13 Beacons and the shine theorem** (T1 given §§9–12).
  - (a) beacons and good beacons;
  - (b) **Theorem.** If `Light(A, c)`, then for every chart a some good beacon B for (A, a) has
    `beat·c ≤ credit(B)`;
  - (a′)–(b′) at every beat b > 0 (G6(b)).
  - Library: `Prism/{Beacon, Laser, Seek, Shine}.lean`.

### Layer 4: halos, literal bits and the radar

- **§14 Halos, moments, coasts and the desk of a beacon** (T1). For an explicit interior slope
  (G5):
  - (a) halos are momentum cells containing the cone, cut out by `dab < log 2`, and they shrink
    to the cone;
  - (b) `moment(slab(b) ∩ cone K) = ell(b)·mass(K)`, and the halo moments converge to it
    (dominated convergence);
  - (c) coasts, `Ready(C, d)`, `desk(d)`;
  - (d) for a good beacon: Ready for all small d, fitting, and the moment limits.
  - Library: `Mist/{Halo, Flux, Routing, Station}.lean`.
- **§15 Reading a literal bit** (T1 given cited; under WAPI, at every prime p).
  - (a) beams of a forward world;
  - (b) the compactness step;
  - (c) the copy estimate for every arena.
  - The deep term is WAPI.
  - Library: `Hoist/Forward.lean`, `Hoist/Bool.lean`.
- **§16 Cabins, shields and the radar statement** (definitions; two T1 remarks). Cabins with ℤ/2
  bits, `air_j`, In, Out, ports, Shield, Back, toll, and `Radar(H, v, C)` for `v : K → ℂ_2`.
  Library: `Radar/Surface.lean`, `Radar/API.lean`.
- **§17 The radar theorem** (T1 given §§1, 2, 14–16 and cited).
  - **Theorem.** Under WAPI, for a good beacon B, a coast C, costs H and a bank arena R of H at
    `v : K → ℂ_2`: `Radar(H, v, C)`.
  - Steps (a)–(e) as filed.
  - Library: `Radar/{Receiver, Spray, Mixer, Response, Charge, Rate}.lean` (radar).
  - Then (G7) the corollaries without WAPI and for scenes with modular prices, and (G6(c)) the
    radar at every prime if its check succeeds.

## Suppliers

In the order of supply; this part must come after all of them and before ActivationOfProjectedProductsPartV.

- **Mathlib** (each checked at the pin):
  - `geometric_hahn_banach_open`, `lebesgue_number_lemma_of_metric`;
  - `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Convex.addHaar_frontier`;
  - `PadicComplex`, `ZMod`, `EReal`, `Ultrafilter`, `SeparationQuotient`.
- **PressureLawsAndTaggedPackets** (Part I; pull request #7656, head 4300cfd; merge order line 61):
  Conventions, 1.1–1.5, 2.1.
- **ArithmeticTensorProductFormulaPartII** (pull request #7877, head b5ce270; merge order line
  527): 1.4(c), 1.4(d).
- **ArithmeticTensorProductFormulaPartX** (design #42130, available; **not in the order**, R1):
  filed §5; §12(a) for the corollary of G7 only.
- **PressureLawsAndTaggedPacketsPartII** (design #42128, submitted; **not in the order**): filed
  §§1–5, 9–11.
- **PressureLawsAndTaggedPacketsPartIII** (design #42514, available; **not in the order**): filed
  §§1(c), 2(a)–(b), 3, 4(b)–(c), 9(d).
- **PressureLawsAndTaggedPacketsPartIV** (design #42520, available; **not in the order**): filed
  §10(a), (c), (f).
- **PressureLawsAndTaggedPacketsPartV** (design #42579, available; **not in the order**): filed
  §3(b) (G4). Its triage cites nothing of this part except the cabin homonym, so there is no
  cycle.
- **ActivationOfProjectedProductsPartII** (target #41536, triaged; **not in the order**): filed
  §14(a), (c)–(e).
- **ActivationOfProjectedProductsPartIII** (target #41537, claimed; **not in the order**): filed
  §§15, 15(a), 16.
- **ActivationOfProjectedProducts** (Part I): not a supplier. It is named in the Notation only, to
  tell its charts and spots apart from these.

*Direction of supply.* Parts I–III name §§1(d), 8(b), 9, 13(b) and 17 of this part only in their
Scope chains and comparisons. Their designs must keep those as prose, never on a *Needs:* line, or
the family has a cycle (R2). PL III's triage names §§5 and 8(a) only in its Boundaries and G5.

## Consumers

- **ActivationOfProjectedProductsPartV** (#41539): §§1(d), 2(a), 8(b), 9 (with (c), (e)), 10(a),
  (b), 11, 13 (with (a), (b)), 14(a), (c), 16, 17. Part V §9(d) turns the radar into a call, and
  §14(c)–(d) proves the activation inequality. Part V may use G7's corollaries.
- **Through the activation inequality** (Part II §15(c), proved in Part V):
  - SimultaneousArithmeticRealization I–V, ObstructionToMixing I–III and
    InterpolationAtRetainedPlaces III–V, which apply the inequality or Part II's calculus;
  - the source's end goals, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and
    TateShafarevichFiniteness (open pull requests), whose data over a number field include the
    activation inequality.
- **PressureLawsAndTaggedPacketsPartIII**: its route (2)–(4) uses the local worlds that §5 states;
  by locator only, so it is not a dependency.
- **Possible future citers:**
  - §12 (linear separation of compact sets of lexicographically positive vectors);
  - §3 (glasses: partitions of a cell into small cells of no more total mass);
  - §2(a) (chords);
  - §4 (the midpoint step for midpoint-convex engines).

## Sources

- **OAI26TSF (M2).** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf` of its folder.
  - Licence: Apache-2.0, licence class author-page; certified in `sources.toml`. The key is the
    one Parts I and II of this family use.
  - Machine-written and not refereed. Printed page numbers equal page positions (checked on the
    running heads of pp. 203–223).
  - Locators, checked in the PDF text: Proposition 8.43 (p. 203); Definition 8.44 and Theorem
    8.45 with its rules and Wishart estimate (p. 204); §8.6 and §8.6.1 (from p. 205); §8.6.2
    (pp. 207–213, with `s = log p/(2p²)` on p. 207); Definition 8.61 and Assumption 8.62 (p. 222,
    §8.7.3).
- **OAI26lib.** The formal library in the same repository at 25d68c0.
  - Licence: Apache-2.0; author-page; certified, keyed by `EllipticRank/Apex/Bank/API.lean`.
  - Read through the sources service at the same commit, with the declarations checked where the
    filing puts them:
    - `Bank/API.lean` (Bank), `Bank/FromScene.lean` (from_scene), `Bank/Earn.lean`
      (earn_literal, pool_bank);
    - `Weave/Stencil.lean`, `Weave/Book.lean`, `Weave/Miss.lean` (takes an `Action`),
      `Weave/Local.lean`, `Weave/Lens.lean`;
    - `Chorus/Base.lean`, `Chorus/Dial.lean`, `Chorus/Lift.lean`;
    - `Prism/API.lean`, `Prism/Bins.lean`, `Prism/Height.lean` (ℝ³ lex positivity),
      `Prism/Beacon.lean` (beat = log 2/8, Beacon, Good), `Prism/Shine.lean`;
    - `Mist/Halo.lean` (tip by a chosen interior slope; dab with log 2), `Mist/Routing.lean`;
    - `Hoist/Bool.lean` (every prime; Bool literals);
    - `Radar/Surface.lean` (cabins in ZMod 2), `Radar/API.lean` (Radar at the prime two),
      `Radar/Rate.lean` (radar);
    - `RankCircuits/Virtual/Acquire.lean` (local worlds, Tap), `Virtual/Evaluation.lean`
      (A as a separation quotient), `Virtual/Pool.lean`.
  - The design reads the other files of the Source lines in the same way.
- **The tree.** The roadmaps under Suppliers, read on main, at the open heads named, or in their
  board triage files.
- No book or paper is needed. No references request was filed: every text was readable.

## Risks

- **R1. Sequencing.** Seven suppliers are neither in the merge order nor in a content pull
  request:
  - PressureLawsAndTaggedPacketsPartII, III, IV and V (designs);
  - ArithmeticTensorProductFormulaPartX (design). Its §12 rests on ATPF IX; its §5, all that the
    main statements need, does not;
  - ActivationOfProjectedProductsPartII (triaged) and PartIII (claimed).

  The section gate refuses citations of such roadmaps. So this design waits until they are
  accepted and ordered, then maps every filed citation to their README ids (G2). Re-planning their
  objects here would duplicate ownership, so it is not an option. PL V enters only through G4, the
  definition of an action. If PL V lags far behind, the design may ask a maintainer to move that
  definition to PL 1.3 while #7656 is open. It may not define the action a second time.
- **R2. A cycle through forward pointers.** Parts I–III cite this part's §§1(d), 8(b), 9, 13(b)
  and 17 in prose (G1). If any of their designs puts one on a *Needs:* line, the family has a
  cycle. The report says so for Part III's triage, which is still open.
- **R3. Ownership of the local worlds (G3).** §5 is the only statement of local worlds and
  evaluation algebras in the tree. If PL III's design restates them after all, the two must be
  reconciled before either is accepted.
- **R4. The radar at every prime (G6(c)) may not carry.** The arena class reads only
  `{0, 1}`-valued literals (copy_bit), and the beacon geometry uses bands of ratio 2. The general
  form keeps bit wires and widens the bands to ratio p. The design checks each step. A failing
  step is recorded, never papered over, and the filed radar at 2 stays unchanged.
- **R5. The acceptance test.**
  - Costs, arenas, engines, local worlds, configurations and charts come from suppliers that are
    not yet roadmaps. PL and its parts declare such carriers "not statable at the pins", and the
    same holds here for §§1(d), 4–8 and 14–17.
  - Priority for `Suggested.lean`:
    1. §12 and G6(a): reals only.
    2. §11(a)–(b): reals and `Real.exp`, `Real.log`.
    3. §2(a): finite sums, and (iv) in an ultrametric normed ring.
    4. §2(b) with a local structure of an action (Prop fields only).
    5. §10(a) and §3(a)–(b), with cells and Λ defined locally (Λ as in PL 1.2).
    6. §14(b), with sectors, cones and the angular measure defined locally.
  - No sorry'd data, no `set_option`, and no `.choose` in a definition (G5).
- **R6. Unrefereed source; T2 statuses.** Everything rests on a machine-written, unrefereed
  manuscript and library, and nothing was built. §§5–6 are T2 over `RankCircuits/Virtual`, whose
  proofs PL III's filer did not follow. Only the other sections have complete routes.
- **R7. Open suppliers may move.** #7656 and #7877 are open pull requests. The design re-checks
  every cited id against their heads. Filed library line numbers are re-checked at 25d68c0.
