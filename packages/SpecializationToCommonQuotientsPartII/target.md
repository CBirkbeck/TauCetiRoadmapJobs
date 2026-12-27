Verdict: part-ii
Name: SpecializationToCommonQuotientsPartII
Base: SpecializationToCommonQuotients
Owner: none

# Specialization to common quotients, Part II: setups over a station, the nodes at the remote primes, the corrected slot bundle and its degree formula, and the statements Passage, Soundness and Tight with the calculus they give

Filed as board issue #45915. The filed text (`packages/SpecializationToCommonQuotientsPartII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C12 and to the general target G1 below. The report
(`reports/TARGET-SpecializationToCommonQuotientsPartII.md`) records the searches and the checks of
the filed mathematics. The filed statements and routes check out against the collection's Lean and
against the arithmetic written in the routes; no filed statement is false as written.

Why Part II of SpecializationToCommonQuotients:
- The filing is the second of four parts of one roadmap. Its base, SpecializationToCommonQuotients
  (board issue #45914), holds penalties and the mask lemma, corrections, corrected curves with
  their degree, volume and pole formula (filed Part I §2(f)(vi)), wheels, panels, walks and the
  window (filed Part I §3(i)). Part II specialises that general theory to one construction: a setup
  over a station, whose correction has the remote primes as indices, the nodes as ports and the
  turned readings at the nodes as sensors. It starts where Part I stops and supplies in the same
  direction. Part I is a claimed target with no brief yet (R2).
- The two later parts, SpecializationToCommonQuotientsPartIII (#46087) and PartIV (#46088), are
  separate open targets. They prove Soundness (with Passage) and Tight given Soundness, and cite
  this part by its filed ids. They are consumers, not overlaps.
- No roadmap on main, no open pull request and no board package states setups, the global slot,
  remote primes in this sense, nodes, corrected slot bundles, Passage, Soundness or Tight. The brief
  of HorizontalLengthAndPrimeStencils (`packages/HorizontalLengthAndPrimeStencils/target.md`, C8 and
  its duplication list) assigns M1 Definition 7.3 and Proposition 7.7 (nodes at the remote primes,
  specialization to common quotients) to this part.

## Corrections and conventions (binding)

- **C1 — the estimate P is RankAndOrderOfVanishing 4.1, not "§5".** At the head of the open PR
  #7620, RankAndOrderOfVanishing §4.1 (Layer 4, an effective count of primes) defines P(σ): there is
  C > 0 with |θ(y) − y| ≤ C·y^σ·(1 + log y)² for all real y ≥ 1. The filed P is P(1/2), the Lean
  `PNT.Effective` (OAI26lib RC/Analytic/PNT.lean), the field `effective` of `Fixture`
  (SQ/Setup.lean). Its §5 is Layer 5 (the radial bound and the joint statements), a different
  statement. Cite `RankAndOrderOfVanishing §4.1` and write the hypothesis as P(1/2), never bare P.
  P(1/2) has the strength of the Riemann hypothesis (von Koch); RankAndOrderOfVanishing 4.1(c)
  derives it from the Riemann hypothesis. No statement may import 4.1(c) silently; a remark may
  record it. See G1 for where P(1/2) is carried.
- **C2 — ids of this roadmap.** Fifteen open filings cite this part by its filed ids, down to
  sub-items (`SCQ II §1(e)(v)`, `§2(h)(vii)`, `§3(iii)`, `§5(a)(iii)`, `§5(b)(iv)`; Consumers).
  Number the sections `### N.m` with filed §N(x) = N.m, x the m-th letter, and keep every filed
  sub-item label ((i), (ii), …; carrier clauses (1)–(10); Tight's (1)–(7)). This is the scheme of
  HorizontalLengthAndPrimeStencilsPartII and NoPatchRuleByDiagonalizationPartIV. With five layers the
  major id is the layer:
  - Layer 1, setups: 1.1 fixtures and setups (a), 1.2 the global slot (b), 1.3 remote primes (c),
    1.4 base, coat and ready swatches (d), 1.5 the pool, κ and the fixture's tax (e) with (i)–(vi),
    1.6 two tools (f).
  - Layer 2, the register, nodes and the corrected slot: 2.1 the register (a), 2.2 the correction of
    a setup (b), 2.3 feeds, hits and nodes (c), 2.4 actions on the nodes (d), 2.5 branch families
    (e), 2.6 the corrected slot bundle and its degree (f) with (i)–(iv), 2.7 poles (g) with (i)–(v),
    2.8 budgets (h) with (i)–(vii), 2.9 ports and budgets in general (i) with (i)–(v).
  - Layer 3, Passage: 3.1 (filed §3), the definition and its consequences (i)–(iii) with their
    filed labels; the unconditional clause "vol S(s, x, base) is f-moderate" takes a fresh label
    that collides with none (C11).
  - Layer 4, Soundness and Tight: 4.1 global objects (a), 4.2 carriers and Soundness (b), 4.3
    sections of the global slot (c), 4.4 Tight (d).
  - Layer 5, the calculus: 5.1 without the statements (a) with (i)–(iv), 5.2 given Soundness (b)
    with (i)–(vi), 5.3 given Tight (c), 5.4 auxiliary statements (d).
  Splitting the filed Layer 3 (§§3–4) into Layers 3 and 4 is forced by the dependencies (Soundness
  contains Passage) and keeps id = layer.minor. The Conventions carry the table filed §N(x) ↦ N.m
  once, so that the consumers' designs translate.
- **C3 — ids of the suppliers.** Every supplier keeps its filed number as its minor id (their
  briefs' C1). Translate the filed citations so:
  - RestrictionSpacesOfStations: §5(b) → 1.5(b), §6(b) → 1.6(b), §7 → 1.7, §11 → 3.11, §12 → 3.12.
  - RestrictionSpacesOfStationsPartII: §1 → 1.1, §2 → 1.2, §4 → 1.4, §7 → 2.7, §§9–11 → 3.9–3.11
    (§10(10) → 3.10(10), §11(21) → 3.11(21)), §15 → 3.15 (clauses (2), (3), (4), (12)), §16 → 3.16.
  - RestrictionSpacesOfStationsPartIII: §§1–4 → 1.1–1.4, §6 → 1.6.
  - RestrictionToSynchronizedIntervals: §7(a) → 3.7(a), §12 → 4.12 (stations are 4.12(c)).
    Its PartIII §7 → 1.7; its PartVI §4 → 1.4 (1.4(b): O_K/N·O_K, lifts, congruence as
    divisibility), §10 → 1.10 (1.10(a) changeY(m, m) = id; 1.10(b) laws of verY and brY).
  - LocalDifferentsThroughEmbeddings §8(b) → 3.8(b) (PlaceAPI).
  - HyperfiniteLengthCategories §9 → 4.9 (locality); its PartII §1 → 1.1, §6(b) → 2.6(b),
    §12(a) → 4.12(a); its PartIII §13 → 3.13 (Aut), §15(c) → 4.15(c).
  - InternalWeakCurves (brief C1): §10 → 2.10, §§12–15 → 3.12–3.15, §19 → 4.19, §21 → 4.21. Its
    PartII (brief C1): §9 → 2.9, §12 → 2.12.
  - SlotBundlesOfStations (brief: minor id = filed): §§1–3 → 1.1–1.3, §6 → 2.6, §13 → 3.13,
    §14 → 3.14, §15 → 4.15, §17 → 4.17, §23(d) → 5.23(d).
  - HorizontalLengthAndPrimeStencils (brief C2: item L.k = filed §k, letters kept): §1(c) →
    1.1(c), §2(b)–(h) → 2.2(b)–(h) (§2(c)(3) → 2.2(c)(3)), §3(a)–(d) → 3.3(a)–(d). Its PartII
    (brief C1: §N(x) = N.m): §2(k) → 2.11.
  - SpecializationToCommonQuotients (Part I): the filed ids (§1(g), §2(a)–(g), §2(f)(vi), §3(d),
    (g), (i)) until Part I's brief fixes its scheme; then follow that brief (R2).
- **C4 — one symbol, one meaning.** The filing already separates W (width scale) from Part I's weak
  curve, R from R_G, κ from the field K, tax′ from SBS's tax, P^tot from Part I's screens, depth from
  HPS II's depth, and "finite index type" from SBS's decks. Add: the estimate is P(1/2) (C1), while
  P_i and P^tot are the port's components and total, and RestrictionSpacesOfStations writes P for
  radial views (its 3.11). Γ is the global slot (the Lean's `B`).
- **C5 — owners by id, never through Part I's paragraph.** The filing cites the common notions of
  HyperfiniteLengthCategories I–III and InternalWeakCurves "as Part I's paragraph Owned elsewhere
  lists them". The design cites each notion at its owner's id (C3), so that the dependency edges are
  visible.
- **C6 — later parts and end goals out of Scope and Needs.** The proofs of Passage, Soundness and
  Tight are in the later parts named under Downstream consumers; ZerosOfEllipticLFunctions and
  RankAndOrderOfVanishing's joint statements are the end goals of the family. Name them only in the
  Summary and under Downstream consumers; a Scope or Dependencies sentence that names a later part as
  proving something is read as a supplier edge and becomes an upward edge once that part enters the
  merge order. The statuses say "a definition; its proof is in a later part of this roadmap".
- **C7 — locators.** M1 (OAI26BSD) is cited by printed number and printed page: Definition 7.2
  (p. 417), Definitions 7.3 and 7.5 (p. 418), Definition 7.6 and the prime estimate after it
  (p. 419), the standing assumptions and the choice of scales f ≪ W ≪ T ≪ J ≪ R ≪ Ω of §7.2
  (p. 420), Proposition 7.7 (1)–(4) (p. 421), the score before Definition 7.16 and Definition 7.16
  (p. 435), §7.4.5 (p. 442), Definitions 7.22 (p. 444) and 7.23 (p. 445), the node-length bound of
  §7.6.5 (p. 486) and inequality (7.13) of §7.6 (p. 492). The filed "l.N" numbers are lines of the
  filer's own PDF text and the filed `file:line` Source lines are lines of Lean files; neither may
  appear in the roadmap. OAI26lib is cited by folder, file and declaration name (unbackticked, so
  that the gate does not read them as pinned names): e.g. SQ/Setup.lean (Fixture, Setup), SQ/Read.lean
  (read, spin, cost, slot_degree, slot_volume).
- **C8 — statuses.** T1 and T2 keep the filed meanings, written once in Conventions. "T1 given
  Passage", "T2 given Soundness", "T2 given Tight" mark theorems whose hypothesis is that statement
  of Layers 3–4. Passage, Soundness and Tight are definitions (Prop-valued classes in the source:
  SQ/Passage.lean, SQ/Carrier.lean, SQ/Tight.lean); this part proves none of them.
- **C9 — the acceptance test.** No headline can be stated at the pins: stations, slots, R_G,
  length categories, weak curves, corrections and ports are board definitions (R1). `Suggested.lean`
  states standard forms only, each a check of a filed computation over Mathlib alone, with imports
  of the needed Mathlib modules only, no Tau Ceti module, no sorry'd data and no `set_option`:
  1. (1.2) For real J ≥ 1: 1/(2J) ≤ Real.log (1 + 1/J) ≤ 1/J.
  2. (1.2) For real T, W > 0: T ≤ ⌈T/W⌉₊·W ≤ T + W.
  3. (1.2) For real R > 0, J ≥ 1 and span > 0, with ℓ = Real.log (1 + 1/J) and t = span/ℓ:
     t·(1/R − 1/(R + R/J)) ≤ 2·span/R (the bound on ν_Γ).
  4. (1.3) For real x ≥ 0: (Nat.primeCounting ⌊x⌋₊ : ℝ) ≤ x + 1.
  5. (1.6) For primes p ≠ p′ and e ∈ ℤ: padicNorm p′ ((p : ℚ) ^ e) = 1.
  6. Optional (2.1), the register's size inequality: for reals n ≥ 1, dg ≥ 0, 1 ≤ J ≤ R and R ≥ 3,
     (R² + 1)·dg·(n·J + 2·Real.log R) ≤ 6·n·dg·R³ ≤ n·dg·R⁵·Real.log 2.
  The routes use Real.one_sub_inv_le_log_of_pos, Real.log_le_sub_one_of_pos, Nat.le_ceil,
  Nat.ceil_lt_add_one, Nat.count_le (π n is the count of primes below n + 1), padicNorm.mul and
  padicNorm.nat_eq_one_iff. The design elaborates each form against the pins with the commands its
  brief gives. None is a separate target.
- **C10 — finite index types (1.6).** Consumers cite `SCQ II §1(f)` for finite index types, so 1.6
  stays an own section. Its clause "res of a finite sum of moderate numbers is the sum of their res"
  is HyperfiniteLengthCategoriesPartII 4.12(a)–(b) at a transferred standard finite type (small at
  every scale; Σ_s(res ∘ g) = res hsum_s g for g moderate on s): write it as a recall with that
  citation, not as a new induction. The legality clause (legality of a family over a standard finite
  type from its members, by locality, HyperfiniteLengthCategories 4.9) stays own; its general home is
  HyperfiniteLengthCategories, which is not on main, so no addition is planned (a sentence says so).
- **C11 — corollaries of suppliers stay with their filed ids.** 2.9(iv) is the case a = b of the
  inverse and injective-image budgets of InternalWeakCurves 4.21; 3.1's unconditional clause is
  1.5(iv), (vi) coarsened to f. State them as corollaries, with the citation as the route, because
  routes of Layer 5 and the consumers cite them by these ids.
- **C12 — Tight (5) is structural.** Tight (5) (enterY(s, p) specialises enter(s) at p from sec(W)
  to skin(s)) is a field of the source's class, not a bound. The design checks whether it follows
  in this part from SlotBundlesOfStations 3.13(e), 3.14(b) and 4.17(a), 1.6 (powMat(p₀, −offset)
  integral at p ≠ p₀) and the composition of specialisations (InternalWeakCurves 2.10). If the route
  closes, it states that theorem in 4.4 beside the definition; Tight keeps its seven fields as filed
  either way.

## Scope

This roadmap owns, at a station z (RestrictionToSynchronizedIntervals 4.12(c)):
- **Setups** (Layer 1): fixtures (three auxiliary primes p₀, p₁, p₂ with the finiteness clauses of
  1.1) and setups (seven scales ⊥ < g < f < W < T < J < R < Ω < u with log R, log n, log dg
  g-moderate and every remote prime in the menu); the global slot Γ (band [R, R + R/J], length
  span = ⌈T/W⌉·W); the remote primes and their count; the swatches base, pad(e), coat and the
  predicate ready; the pool, the cap, κ and the fixture's tax with the bounds 1.5(i)–(vi); and the two
  tools of 1.6.
- **The register, nodes and the corrected slot** (Layer 2): the register (depth, modulus,
  congruence modulo N(p)·O_K, a vivid panel with lifts satisfying the ring laws modulo every remote
  prime) and its existence from Part I's window; the correction corr(k) with its new roof and dials;
  feeds, hits, low(s, i), the nodes node(s, i) = Lens(low(s, i), Γ, p) with lo and hi; the actions
  act, actBr, tuned, turn and tunedAt; the corrected slot bundle S^c(s, x, M), body(s, x), pixel,
  read, spin and cost; **the degree of the corrected slot** (2.6, the headline); poles (2.7), budgets
  (2.8) and the general port and budget lemmas of 2.9.
- **The three statements** (Layers 3–4): Passage with its consequences (3.1); global objects,
  carriers and Soundness (4.1–4.2); sources, loss, debt, regular and clean cuts, enter, enterY and
  loose (4.3); Tight (4.4).
- **The calculus** (Layer 5): what holds without the statements (5.1), given Soundness (5.2:
  depiction, its uniqueness up to f-tiny leakage, equivariance under vertical maps of f-moderate
  price, detection by evaluation), given Tight (5.3), and the auxiliary statements of these routes
  (5.4).

Boundaries:
- Not here: the proofs of Passage, Soundness and Tight, passage-plus and the book; they belong to the
  later parts named under Downstream consumers (C6).
- Part I owns penalties (its §1(g)), corrections, ports, sensors, readings, corrected bundles and
  their cost, carrying and credit, compatibility, the degree/volume/pole formula, wheels (its
  §2(a)–(g)), panels, walks and the window (its §3(d), (g), (i)). They are cited, never restated.
- Lenses, lo, hi, loOn and beam are RestrictionSpacesOfStationsPartII 3.15 and
  SlotBundlesOfStations 5.23(d); raw slot bundles, sec(x), swatches, index, tax and twists are
  SlotBundlesOfStations; hits, feeds, horizontal length, masses and stability are
  HorizontalLengthAndPrimeStencils. Lens crossings and readings against horizontal length are
  HorizontalLengthAndPrimeStencilsPartII and the third part of this roadmap.
- 2.8(v)–(vii) and 2.9 are general statements about vertical matrices at a station and about ports
  of any correction. The source places them here. If at design time the text of
  SlotBundlesOfStations, RestrictionSpacesOfStationsPartIII, InternalWeakCurves or Part I states one
  of them, cite it there and keep only the filed id as a recall.

## Final targets

Each filed section is a final target, at the filed generality and with the filed hypotheses and
status (C8), and with G1 beside it. The filed text states them in full; they are not repeated
here. Library locators are files and declarations of OAI26lib at commit 25d68c0 under
`lean/OAI/NumberTheory/RankCircuits` (RC; SQ = RC/SQ).

**Headline (2.6, filed §2(f), proved here, T1).** For a setup k over a station z, a live slot s, a
ready swatch M, any x ∈ ℝˢ and U ≤ X(s): (i) the readings of S^c(s, x, M) at U are
e ↦ spin(s, e)(read(s, U)) and its cost at U is cost(s, U), independent of x and M; (ii)
d(S^c(s, x, M); U) is r-moderate iff d(S(s, x, M); U) is (for all s, x, M, U); (iii) if
d(S(s, x, M); U) is r-moderate, then d(S^c(s, x, M); U) =ₐ_r d(S(s, x, M); U) − cost(s, U);
(iv) vol S^c(s, x, M) =ₐ_r vol S(s, x, M) − cost(s, ⊤). Source: SQ/Read.lean (reading_slot,
cost_slot, slot_mod_iff, slot_degree, slot_volume). Comparison: M1 Definition 7.5 and Proposition 7.7
(p. 418, p. 421).

**The three statements (definitions, stated in full).** Passage (3.1; SQ/Passage.lean, Passage with
forward and strong); Soundness = Passage and a carrier at every slot good at f, the carrier being the
ten clauses of 4.2 (SQ/Carrier.lean, Carrier, Soundness); Tight, the seven clauses of 4.4
(SQ/Tight.lean, Tight). Comparison: M1 Proposition 7.7 (1)–(4) (p. 421) and §7.4 (pp. 435–445).

**The calculus (5.2, given Soundness, T2).** For s good at f: if X depicts U and X depicts V at s,
then U ≡ₐ_f V; depiction is equivariant under vertical maps of f-moderate price (5.2(v)) and
detected by evaluation (5.2(vi)). Source: SQ/Portrait.lean (unique), SQ/Command.lean
(depicts_ver_iff), SQ/Project.lean (depicts_eval).

| Id | Filed | Content | Status | Library (file: declarations) |
| --- | --- | --- | --- | --- |
| 1.1 | §1(a) | fixtures (with P(1/2)), setups | definitions | SQ/Setup.lean (Fixture, Setup) |
| 1.2 | §1(b) | m, span, global band, ℓ bounds, Γ good at R, live, ν_Γ and tax(Γ) J-tiny, dim X(Γ) | T1 | SQ/Geometry.lean (span_bounds, band, band_ell, B, B_mu, good_B, live_B); SQ/Wide.lean (len, tiny_B_nu, tiny_B_tax, dim_space) |
| 1.3 | §1(c) | remote primes, card ≤ R² + 1, light at R | T1 | SQ/Geometry.lean (Remote, remote, remote_card) |
| 1.4 | §1(d) | base, pad, offset, coat, ready; fare(p₀, offset) =ₐ_G W | T2 | SQ/Coat.lean (base, Ready, pad, offset, coat, fare_offset, under_coat) |
| 1.5 | §1(e) | pool, cap, extra, κ, tax′; (i)–(vi) | T1; (i), (ii) T2 | SQ/Rate.lean (cap, extra, K, tax, tax_add, cost_bound, index_le, bill_canon, base_upper, base_vol_lower, base_vol_upper) |
| 1.6 | §1(f) | powMat(p, e) integral at p′ ≠ p; finite index types (C10) | as filed | SQ/Other.lean; SQ/Deck.lean |
| 2.1 | §2(a) | depth, modulus, ≡_p, Idx, registers, existence | definitions; T2 | SQ/Sampling/Register.lean (depth, modulus, agrees, Idx, budget, fill, Register, registered, reg) |
| 2.2 | §2(b) | corr(k), roof(k), dial, congruent scalars | T1 | SQ/CorrectionSetup.lean (corr, dial, agrees_diff) |
| 2.3 | §2(c) | feed, hit, thick, low, node, lo, hi, port, dims, onto, lo∘ey = hi∘ey | T2 | SQ/Portal.lean (footprint, Hit, thick, low, pairing, node, lo, hi, node_dim, port, miss_dim, lo_surj, hi_surj, lo_ey) |
| 2.4 | §2(d) | act, tuned, turn, tunedAt and their laws | T1 | SQ/Slot.lean (act, tuned, turn, tunedAt); SQ/Act.lean |
| 2.5 | §2(e) | partner, atPrime, actBr; four laws given PlaceAPI | T2 | SQ/Branch.lean |
| 2.6 | §2(f) | curve(k), S^c, body, pixel, read, spin, cost; the headline | T1 | SQ/Slot.lean (pays_iff, curve, label, slot, body, slot_spec_iff, slot_red); SQ/Read.lean |
| 2.7 | §2(g) | compatibility and equal poles along ver, br (PlaceAPI), id; fee; shrinking | T1 | SQ/Pole.lean (compatible_ver, slot_pole_ver, compatible_br, slot_pole_br, compatible_id, slot_pole_id, slot_fee, slot_shrink) |
| 2.8 | §2(h) | copy of budgets, widths, ver, twists, ready matrices, general and slot ver budgets | T1 | SQ/Bill.lean (copy_bill, slot_price_width, slot_width, slot_ver, compatible_power, slot_twist, slot_twist_back); SQ/VerBill.lean (ReadyVer, clear_ver, budget_ver_general, slot_ver_ht, slot_ver_price) |
| 2.9 | §2(i) | ports and budgets in general (compact C, graded W, as marked) | T1 | SQ/PortLeak.lean; SQ/AutBudget.lean |
| 3.1 | §3 | Passage; consequences (i)–(iii) and the unconditional volume bound | definition; T1 given Passage | SQ/Passage.lean (Passage, mod_base_vol, body_strong, body_le, body_stable, body_vol, body_vol_lower, body_vol_upper, body_upper, mod_of_body) |
| 4.1 | §4(a) | space, globalSec, sky, fixed, skin, paid, scan, depicts, command | definitions | SQ/Carrier.lean (space, globalSec, sky, Fixed, skin, Paid, scope, scan, Depicts, command) |
| 4.2 | §4(b) | carriers (ten clauses), Soundness | definitions | SQ/Carrier.lean (Carrier, Soundness) |
| 4.3 | §4(c) | source, loss, debt, regular, clean, enter, enterY, loose | definitions | SQ/Clean.lean (source, loss, debt, Regular, Clean, enter, enterY, loose) |
| 4.4 | §4(d) | Tight (seven clauses); C12 | definition | SQ/Tight.lean (Tight) |
| 5.1 | §5(a) | global bundles, monotonicity, widths and debt, vertical maps | (i) T1, rest T2 | SQ/Wide.lean; SQ/Clean.lean (debt_eq); SQ/Command.lean (fixed_ver_iff, paid_ver_iff); SQ/SourceVer.lean (regular_ver_iff, clean_ver_iff) |
| 5.2 | §5(b) | given Soundness: (i)–(vi) | T2 given Soundness (two T1 steps) | SQ/Optics.lean (scan_leak, scan_leak_back, Paid.read_leak); SQ/Portrait.lean (dim, hl, scan_leak_gap, hl_leak_eq, hl_leak, hl_leak_back, leak, unique); SQ/Command.lean (depicts_ver_iff); SQ/Project.lean (depicts_eval) |
| 5.3 | §5(c) | debt ≥ₐ 0 given Tight; ev(s, b)(source(b, Z)) ⊆ₐ_f U given both | T2 | SQ/Tight.lean (debt_nonneg, Depicts.ev_source) |
| 5.4 | §5(d) | sources under vx, projections and their carryings, commands | T2 | SQ/SourceVer.lean; SQ/Project.lean (project); SQ/Command.lean |

**G1 — bare setups (general statement beside the filed one).** P(1/2) is a field of every fixture
(1.1), but, as the filing says, no proof of this part uses it (the count in 1.3 rests on
π(N) ≤ N + 1). A *bare fixture* and a *bare setup* are the filed structures without the clause
P(1/2); a fixture (setup) is a bare one together with P(1/2). Every theorem of Layers 1 and 2 and of
5.1 holds for every bare setup, with the filed route, and the filed form follows by forgetting
P(1/2). The headline in this form: 2.6(i)–(iv) for every bare setup. The definitions of Layers 1–2,
4.1 and 4.3 are made for bare setups. Passage, Soundness and Tight keep the filed quantification
over setups with P(1/2) (the later parts use P(1/2) in their proofs), and so do 3.1(i)–(iii),
5.2–5.4 where they use one of the three statements. The Conventions say once which layers read
"setup" as "bare setup". Reason: the library must not carry a hypothesis of the strength of the
Riemann hypothesis (C1) on statements that do not use it.

## Suppliers

No supplier is on main. Every one is an open pull request, an accepted board design or a triaged
target (R1, R3). Ids by C3.

| Supplier | Board / PR | Order | State | Used here (filed ids) |
| --- | --- | --- | --- | --- |
| SpecializationToCommonQuotients (Part I, base) | #45914 | not in ORDER | target, claimed; no brief | §1(g); §2(a)–(g), §2(f)(vi); §3(d), (g), (i) |
| HyperfiniteLengthCategories | accepted board design | 530 | no PR | §9 (locality) |
| HyperfiniteLengthCategoriesPartII | accepted board design | 528 | no PR | §§1, 6(b), 12(a) (and 12(b) for C10) |
| HyperfiniteLengthCategoriesPartIII | accepted board design | 531 | no PR | §13 (Aut), §15(c) |
| InternalWeakCurves | DESIGN #43396, blocked | not in ORDER | triaged | §§10, 12–15, 19, 21 |
| InternalWeakCurvesPartII | DESIGN #43399, blocked | not in ORDER | triaged | §§9, 12 |
| RestrictionToSynchronizedIntervals | PR #9486 | 644 | open | §7(a), §12(c) |
| RestrictionToSynchronizedIntervalsPartIII | PR #9483 | 658 | open | §7 |
| RestrictionToSynchronizedIntervalsPartVI | PR #9546 | 661 | open | §4, §10(a)–(b) |
| RestrictionSpacesOfStations | PR #9131 | 625 | open | §§5(b), 6(b), 7, 11, 12 |
| RestrictionSpacesOfStationsPartII | PR #9230 | 636 | open | §§1, 2, 4, 7, 9–11, 15, 16 |
| RestrictionSpacesOfStationsPartIII | PR #9112 | 637 | open | §§1–4, 6 |
| SlotBundlesOfStations | DESIGN #45331, blocked | not in ORDER | triaged | §§1–3, 6, 13–15, 17, 23(d) |
| HorizontalLengthAndPrimeStencils | DESIGN #47802, blocked | not in ORDER | triaged | §1(c), §2(b), (c), (g), (h), §3(a), (b), (d) |
| HorizontalLengthAndPrimeStencilsPartII | DESIGN #47807, blocked | not in ORDER | triaged | §2(k) |
| RankAndOrderOfVanishing | PR #7620 | 61 | open | §4.1 (P(σ); C1) |
| LocalDifferentsThroughEmbeddings | PR #9539 | 638 | open | §8(b) → 3.8(b) (PlaceAPI) |

What each gives, in short:
- Part I: penalty(c, ·); corrections with Idx, prime and the new roof; ports, totals, sensors, peek,
  read, readings, corrected bundles and their cost; curve(q, W); carrying and credit; compatibility;
  the degree, volume and pole formula (§2(f)(vi)); wheels; panels, walks, steps(G), paint; the
  window.
- HLC I–III: locality of plots; orders of magnitude, residues, light sets and residue sums; Aut and
  hyperfinite products of subobjects.
- IWC, IWC II: d, vol, pole, stop, pass; specialisation; refund and rebate; grading; fee and
  shrinking; budgets; the roof and curve of a station.
- RSI I, III, VI: compact (full stock) cold categories, pocket scales, stations; congruences modulo
  N·O_K and lifts; the laws of changeY, verY and brY.
- RSS I–III: internal primes (nat, num, log, home), slots and their parameters, roofs, radial views,
  ⊆ₐ and ≡ₐ; live slots, scalar, powMat, fare, load, step, ht, price, OK, Cheap, CheapB, IntegralAt,
  OkLocal, vertical, atPrime, asHigh, X(s), Y(s, p, m), V(x), ev, ey, vx, ver, verY, br, brY,
  changeY, Lens, lo, hi, beam, FliesV, FliesB, Pairing, the lens page and factories; clearing,
  coherence of local families, laws of vx, ver, br, flights.
- SBS: mode costs, swatches, worn, under, twist, index, sec(x), the raw slot bundle S(s, x, M),
  paint, width budgets, tax, the critical slot, twists, loOn.
- HPS I, II: hits and feeds (side hi with L = s, H = Γ); hl, dimMass, hlMass and the slope bound
  2.2(c)(3); scalar-stable and stable subobjects; rad(s) sized on a live s.
- Mathlib: Real.one_sub_inv_le_log_of_pos, Real.log_le_sub_one_of_pos, Nat.primeCounting (defined
  through Nat.count) with Nat.count_le, Finset.exists_max_image, padicNorm.nat_eq_one_iff and
  padicNorm.mul, Fintype, Nat.le_ceil and Nat.ceil_lt_add_one. All exist at the pin.

No addition to any supplier is requested by the filing, and none is planned: the suppliers are not on
main, and the general clauses noted in Scope and C10 stay here with their filed ids.

## Consumers

Fifteen open filings cite this part (abbreviated `SCQ II` in most), by filed ids (C2):
- SpecializationToCommonQuotientsPartIII (#46087): "all of it" — §1(a), (b), (d), (e)(v), (f);
  §2(a)–(d), (f)(i)–(iii), (g)(i), (h)(v), (vii); §3; §4(a), (b), (d); §5(c), (d).
- SpecializationToCommonQuotientsPartIV (#46088): §1(a), (b), (d), (f); §2(c), (d), (f)(i), (ii),
  (h)(v); §§3, 4(b), (d); §5(a)(i)–(iv), (b)(i), (ii), (c), (d).
- InterpolationByReferenceFlags I (#46008), II (#46158), IV (#46374), V (#46375), VI (#46420),
  VII (#46490), VIII (#46622): §1(a)–(f); §2(a), (b), (f); §3 (consequence (ii)); §4(a)–(d);
  §5(a)(i)–(iv), (b)(i), (iii)–(v), (c); Soundness and Tight as hypotheses.
- SimultaneousVerticalRestriction II (#46287), III (#46491), IV (#46554): §1(a) (so P is never a
  separate hypothesis there), (b)–(f), (e)(iii); §2(b), (f), (h)(vii), (i)(ii), (i)(iv); §3(i)–(iii);
  §4(a)–(d), (d)(5); §5(a)(i), (iii), (b)(iii), (iv), (c), (d); Soundness and Tight as hypotheses.
- PointInsertionForFlags I (#46092): §§1(a), (d), 2(f), (h).
- FrobeniusShearsOnGrids VI (#47367): §1(a), (c), (d); §2(b), (f), (g)(ii), (h)(i), (ii), (v),
  (vii); §4(a).
- CalibrationOfShiftedHeight II (#47029): body(s, x) and the degree of the corrected slot (§2(f)),
  Passage (§3).
- The end goals ZerosOfEllipticLFunctions (PR #7622) and RankAndOrderOfVanishing (PR #7620) are
  reached through the later parts; named only (C6).
G1 changes none of these citations: the filed setups with P(1/2) remain, and every statement on bare
setups specialises to them.

## Sources

- **OAI26BSD** — OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1). Authors' repository openai/math at
  commit 25d68c0, Apache-2.0, `author-page`, certified in `sources.toml`. Machine-written, not
  refereed. Locators of C7, all read on the printed pages; used for comparisons only.
- **OAI26lib** — the formal library in the same repository (lean/OAI, Lean 4 with Mathlib), at
  commit 25d68c0, `author-page`, certified (keyed by SQ/Setup.lean). The 28 files of the filing's
  Source lines and RC/Lens/Horizontal.lean (hl_slope_lower, the slope bound of HPS I 2.2(c)(3)) were
  all read through the sources service; consulted as text, nothing built.
- Mathlib (the copy pinned by the content repository): the declarations listed under Suppliers.
- No book or paper beyond M1 is needed. M1's own reference for the prime sum ([36, Lemma 3.20])
  enters only as P(1/2), owned by RankAndOrderOfVanishing 4.1. Nothing is missing:
  `needs-references.toml` is not written.

## Risks

- **R1 — nothing statable at the pins.** Stations, slots, R_G, length categories, weak curves,
  corrections, ports and lenses are board definitions; Tau Ceti has no internal-set or station
  machinery. `Suggested.lean` carries only the standard forms of C9. If the design finds them too
  thin to stand as the acceptance test, it says so in the README and adds no imitation of the station
  objects.
- **R2 — the base is only a claimed target.** Part I's triage runs at the same time as this one and
  may renumber Part I (this brief assumes filed ids), move §2(f)(vi) or the window, or state a clause
  of 2.9 itself. The design of Part II follows Part I's brief and cites Part I by its README ids. If
  Part I states a clause of 2.9 or 2.8(v)–(vii), Part II cites it there and keeps only the filed id.
- **R3 — board-only suppliers block the merge order.** Part I, InternalWeakCurves I–II,
  SlotBundlesOfStations and HorizontalLengthAndPrimeStencils I–II are triaged targets or blocked
  designs, not in ORDER.txt. This design cannot be placed until they are. Per the section check,
  suppliers with no content PR stay off the *Needs:* lines (named in the Dependencies of each layer,
  signed per section) until they gain one.
- **R4 — P(1/2) has the strength of the Riemann hypothesis.** G1 keeps it off every statement that
  does not use it; the three statements keep it as filed. A reviewer reading "every statement about a
  setup has P among its hypotheses" (filed Scope) should find that sentence replaced by G1's
  convention.
- **R5 — junk values.** thick(s, i) = 1/n at a miss and the cap T at a hit, the node at a miss formed
  with one element, c = 1/res(m): the README states these conventions where they are defined, so
  that no Check collapses at a miss.
- **R6 — source quality.** M1 and OAI26lib are machine-written and unrefereed. Every route here is
  written out (T1) or names the Lean's steps (T2); the design re-derives the arithmetic it writes
  (the report checks the routes of 1.2, 1.3, 1.5, 2.1, 2.3 and 5.2(iv)).
- **R7 — renumbering breaks fifteen filings.** Any scheme other than C2 breaks the consumers'
  citations. The Summary carries the filed → README table.
