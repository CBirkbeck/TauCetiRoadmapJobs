Verdict: part-ii
Name: SpecializationToCommonQuotientsPartIV
Base: SpecializationToCommonQuotients
Owner: none

# Specialization to common quotients, Part IV: banks of slots, entering a slot, maximisers and slopes, widths and the bounds for sources, gates and the potential, and Tight given Soundness

Filed as board issue #46088. The filed text (`packages/SpecializationToCommonQuotientsPartIV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C12 and to the general targets G1–G3 below. The report
(`reports/TARGET-SpecializationToCommonQuotientsPartIV.md`) records the searches and the checks of
the filed mathematics. Every filed route that I checked closes, and the 142 filed Lean locators all
point at the declarations named. No filed statement is false as written. Several supplier
citations point to the wrong place at the suppliers' current heads (C2, C4, C5). One route makes a
forward reference (C7). One filed hypothesis is not needed (G3).

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | SpecializationToCommonQuotients | triaged `design`; DESIGN job #47856, blocked |
| II | SpecializationToCommonQuotientsPartII | triaged `part-ii`; DESIGN job #47855, blocked |
| III | SpecializationToCommonQuotientsPartIII | target #46087, claimed by another worker; no brief yet |
| IV | this roadmap | target #46088 |

**Why `part-ii`.** The filing is the last of four parts of one roadmap, and the base is
SpecializationToCommonQuotients (Part I). Part II specialises Part I to setups over a station, and it
states Passage, Soundness and Tight. Part III proves Soundness. Part IV proves Tight given Soundness,
using banks, entering, slopes, widths, gates and the potential. It continues the same theory in the
same direction and starts where Parts I–III stop. Parts I–III are all suppliers: each is earlier in
the family, and none cites Part IV except to name it as a later part.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti. The report has the detail.
- *Nothing states these objects elsewhere.* No roadmap on main or in an open pull request mentions
  SpecializationToCommonQuotients. Banks of slots, tuned states, the perturbed value pay⁺, the
  potential pot, runs and gates in this sense, the packing lemma and Tight appear nowhere else. The
  hits for "matched pair" and "paired degree" are homonyms: perfectoid tilts, and paired cohomological
  degrees.
- *Eight open targets cite this part, and none restates it.* InterpolationByReferenceFlags Parts II and
  IV–VIII and SimultaneousVerticalRestriction Parts III–IV cite it as "SCQ IV". They are consumers
  (Consumers). InterpolationByReferenceFlagsPartII §5, "joint evaluation on a bank", builds random
  draws of masks on top of the banks of 1.1. It does not redefine them.
- *Other banks are other objects.* PointInsertionForFlagsPartIV's "bank β of Part III §2" is a
  different object.
- *Library.* Mathlib and Tau Ceti have the lattice facts the routes use (C12, Suppliers). They have
  nothing internal: no ℝˢ, R_G, stations, slots or weak curves.

## Corrections and conventions (binding)

- **C1 — ids of this roadmap.** Eight open filings cite this part by its filed ids, down to sub-items
  (`SCQ IV §1(d)(iv)`, `§2(a)(ii)`, `§2(b)(ii)`, `§3(c)(i)`, `§5(c)(ii)`, `§6(b)`; see Consumers). Use
  the scheme of the sibling Part II (its brief, C2): filed §N(x) = section N.m, where x is the m-th
  letter. Every filed sub-item label stays: (i), (ii), …, and Tight's clauses (1)–(7). This needs six
  layers, one for each filed section. The filed four layers group §§1–3 together; splitting them
  keeps id = layer.minor. The order is forced: 2.2 uses the wheels w°_s of 1.3; Layer 3 uses
  Layer 1; Layer 4 uses Layers 1 and 3; Layer 5 uses Layers 1–4; Layer 6 uses Layers 2, 4 and 5.
  - Layer 1, banks: 1.1 banks, masks, charges and the values pay and income (a); 1.2 grading (b),
    (i)–(v); 1.3 drifts, the wheels w°_s and quiet masks (c), (i)–(iii); 1.4 the perturbed value (d),
    (i)–(iv).
  - Layer 2, entering a slot: 2.1 without Soundness (a), (i)–(vii); 2.2 given Soundness (b),
    (i)–(iii).
  - Layer 3, maximisers and slopes: 3.1 maximisers of rewards (a); 3.2 from fixed cuts to all cuts
    (b); 3.3 slopes (c), (i)–(iii).
  - Layer 4, widths and the bounds for sources: 4.1 ranges of evaluations (a); 4.2 packing and losses
    (b), (i)–(v); 4.3 the lower bound (c), (i)–(v); 4.4 the upper bound (d), (i)–(iv).
  - Layer 5, gates, runs and the potential: 5.1 the constant c and paired degrees (a), (i)–(ii); 5.2
    gates, states and runs (b), (i)–(iii); 5.3 lowering one gate (c), (i)–(viii).
  - Layer 6, tightness: 6.1 one slot (a); 6.2 Tight (b).
  The Conventions carry the table filed §N(x) ↦ N.m once, so that the consumers' designs can
  translate their citations.
- **C2 — ids of the suppliers.** Translate the filed citations as follows. Write ids as they stand
  at each supplier's head or in its brief.

  | Filed | Id to write | Content |
  | --- | --- | --- |
  | Part I §1(g); §2(c)(i), (d), (e), (g) | SpecializationToCommonQuotients 1.1(g); 2.2(c)(i), 2.2(d), 2.2(e), 2.2(g) (its brief, C1) | toll; reward clause of the corrected curve; carrying and credit; rebate_new; wheels, price, still, best |
  | "the addition in the Needs line of Part I §2" | GraphConnectivityAndFlows Layer 4, its section on near-minimisers under an exchange inequality with slack (Part I's addition A1), by title | used in the route of 3.2 (C4) |
  | Part II §1(b), (d), (f) | SpecializationToCommonQuotientsPartII 1.2, 1.4, 1.6 (its brief, C2) | len, m, c; fare(p₀, offset) and ready swatches; finite index types |
  | Part II §2(c), (d), (f)(i)–(iii), (h)(v) | its 2.3, 2.4, 2.6(i)–(iii), 2.8(v) | hits and nodes; tuned(s, i, m); read, cost, body; ready matrices |
  | Part II §3; §4(a)–(d) | its 3.1; 4.1–4.4 | Passage; space, sky, fixed, paid, scan, depicts, command; carriers (1)–(10) and Soundness; source, loss, debt, regular, clean, enter, enterY, loose; Tight (1)–(7) |
  | Part II §5(a)(i)–(iv), (b)(i)–(ii), (c), (d) | its 5.1(i)–(iv), 5.2(i)–(ii), 5.3, 5.4 | the calculus |
  | Part III §§1(a)(i)–(ii), 1(e), 2(b)(ii), 3(a), 3(b)(ii), 3(d), 4(b) | filed ids until Part III's brief fixes its scheme (R2) | entering at any exponent; val(c)·len =ₐ_G W; the carrying of sections to the skin; the wheel w_s; scan still; c ≤ 1/2; the Soundness theorem |
  | HLC I §9, §9(b), (d), §10(a) | HyperfiniteLengthCategories 4.9(a), 4.9(b), 4.9(d), 4.10(a) | patching and locality; laws, legal and all-legal; the calculus of plots; internal types all-legal |
  | HLC II §6(b) | HyperfiniteLengthCategoriesPartII 2.6(b) | the residue map |
  | HLC III §8 and "the addition in its Needs line" | HyperfiniteLengthCategoriesPartIII 2.8 and 0.21 (C5) | leakage of zones; relative ranks read in an ordered abelian group |
  | HLC III §9(b), (c) | HyperfiniteLengthCategoriesPartIII 3.9(b), (c) | the modular lattice of subobjects; dim, D, dim(U ⊓ V) + dim(U ⊔ V) |
  | HLC V §§5(c), 8(b), 10(f), 11(a), 12, 13(b)–(c), 14(c), 15(b)–(d) | HyperfiniteLengthCategoriesPartV 2.5(c), 2.8(b), 2.10(f), 3.11(a), 3.12, 3.13(b)–(c), 3.14(c), 4.15(b)–(d) | rewards and two-way families; sums; tangents (squares); petit; rich; reward-like payoffs and their maximisers; full stock; richness of ⊓, ⊔ and products |
  | IWC §1(b), (c), §3(8), §6(c), §8(a), §12, §13(d), §15(c), §21 | InternalWeakCurves 1.1(b), 1.1(c), 1.3(8), 2.6(c), 2.8(a), 3.12, 3.13(d), 3.15(c), 4.21 (its brief, C1) | stop and pass; their leakages; rewards; degrees as rewards; sizes; refunds; supermodularity at h; grading with rebate and pole; budgets |
  | SBS §6, §15(a), (d) | SlotBundlesOfStations 2.6, 4.15(a), (d) (its brief: minor id = filed) | sec(x) and vol sec(x) = 0; budgets of id and of evaluations |
  | HPS I §3, §3(c), (d) | HorizontalLengthAndPrimeStencils 3.3, 3.3(c), (d) (its brief, C2); 3.3(e)(1) is the form for slots of a station | scalar-stable subobjects; vertical actions; integral scalars |
  | RSS §6(a) | RestrictionSpacesOfStations §1.6 (the definitions at its head) | slots apart |
  | RSS II §2(d); §8(9); §9(2), (7); §16(b) | RestrictionSpacesOfStationsPartII §1.2(d); §3.8(9); §3.9(2), (7); §3.16(b) | step and fare; the bijective copair of vx; the rank of an evaluation, ev∘vx = ver∘ev; unit = 1 in a factory |
  | RSI I §5 ("Monotone minimisers") | GraphConnectivityAndFlows Layer 4, its section on monotone minimizers that RestrictionToSynchronizedIntervals adds, by title (C4) | comparison only |
  | RSI I §7(a); §12 | RestrictionToSynchronizedIntervals §3.7(a); §4.12(c) | "compact" = full stock; the cold category of a station has full stock |
  | RSI III §7(a) | RestrictionToSynchronizedIntervalsPartIII §1.7(a) | telescoping at a scale |
  | ContinuousRankLatticesAndFiltrationsPartIII §2.1(a) | unchanged (open PR #7443) | supermodularity of x ↦ val(u ⊓ x) |
  | VerticalFluxReductionPartII §12(iv) | GraphConnectivityAndFlows Layer 4, its section on tilted maximisers of a supermodular function and invariant minimisers that VerticalFluxReductionPartII adds, clause (iv), by title (C4) | comparison only |
  | RankAndOrderOfVanishing §5 (P) | RankAndOrderOfVanishing §4.1, the estimate P(1/2) (C3) | the prime estimate |

- **C3 — the estimate is P(1/2) = RankAndOrderOfVanishing 4.1, not "§5".** This repeats Part II's
  C1. At the head of #7620, §4.1 is "the prime count with one constant", P(σ). §5 is the rank bound
  and the joint statements. Write P(1/2), never bare P. P is also this part's letter for cuts
  (P ≤ space). P(1/2) has the strength of the Riemann hypothesis. It enters this part only through
  Soundness (filed Scope), so G1 keeps it off every statement that does not use Soundness.
- **C4 — comparisons and the one addition used.**
  - *Monotone minimisers.* The filed "RSI I §5" is not a section of RestrictionToSynchronizedIntervals.
    The statement is a section that RestrictionToSynchronizedIntervals adds at the end of
    GraphConnectivityAndFlows Layer 4 (#9486; RSI I applies it at its 0.23(c)).
  - *Invariant minimisers.* The filed "VerticalFluxReductionPartII §12(iv)" is clause (iv) of the
    section that VerticalFluxReductionPartII adds at the end of GraphConnectivityAndFlows Layer 4
    (#9487). VFR II's own 4.12 is tilted potentials on sectors.
  - *Ids still move.* Both pull requests give their GraphConnectivityAndFlows section the id 4.5, and
    Part I's A1 would be a third new section there. So cite all three by layer and title, never by
    number (Part I's brief, C3).
  - *Comparisons stay off the Needs lines.* The two added sections, GraphConnectivityAndFlows §4.1
    (main) and Tau Ceti's `TauCeti.IsSubmodular.isMinOn_sup_inf` are comparisons in 3.2. As filed,
    no instance of `TauCeti.IsSubmodular` is claimed for −pay.
  - *A1 is a need.* Part I's A1 is a need of 3.2, because the route of 3.2 applies it with
    g = g′ = −Φ at (a·P*, P*), slack σ − η, ε = Φ(P*) − Φ(a·P*) and ε′ = 0. I checked this
    instantiation (report). If GraphConnectivityAndFlows does not take A1, cite Part I's fallback
    clause 2.2(i) instead (Part I's brief, A1).
- **C5 — "HLC III §8" and its addition.** HyperfiniteLengthCategoriesPartIII has no section 3.8. The
  filed §8 is its 2.8, leakage of zones. The "addition in its Needs line" is its own Layer 0 section
  0.21, which reads ContinuousRankLatticesAndFiltrationsPartIII §§2.1–2.3 with values in an ordered
  abelian group. It is not an addition to another roadmap. So the route of 4.2(iii) cites
  "ContinuousRankLatticesAndFiltrationsPartIII §2.1(a), read in R_G by
  HyperfiniteLengthCategoriesPartIII 0.21, for dim of 3.9(c)".
- **C6 — statuses and "given Soundness".** Keep the filed meanings of T1 and T2, and write them once
  in the Conventions.
  - Keep the filed rule that a theorem is marked "given Soundness" exactly when its source
    declaration has the hypothesis.
  - The filed status lines are right about the source declarations. The marked statements are:
    - the moderation and comparison clauses of 1.1;
    - 1.3 from w°_s on;
    - 1.4(iii)–(iv);
    - all of 2.2;
    - 3.2, 3.3(i) and 3.3(iii);
    - 4.4 from its sentence "Given Soundness" on;
    - 5.1(i)–(ii);
    - in 5.2, tuned states, (ii) and (iii);
    - in 5.3, everything but (iii) and ρ ≥ 0;
    - 6.1 and 6.2.
  - G2 and G3 add general statements beside these marks and leave the marks themselves unchanged.
  - Statements are definitions, theorems marked Theorem as filed, or clauses. Status words for the
    general targets: G1–G3 are T1 from the filed routes, with the changes the targets name.
- **C7 — a forward reference in the route of 4.2(v).** The filed route writes φ(2W − x) = 2c − φ(x)
  "as φ(W) = c". The identity c = φ(W) is only proved in 5.1. Write the route with φ(W) itself:
  debt(Z) = loss(W, Z) = φ(W)·dim Z − dim source(W, Z) by Part II's definition (its 4.3) and 4.2's
  formula for the loss. The source (Bellman.lean, loss_debt) does exactly this. No statement changes.
- **C8 — locators.**
  - Cite the manuscript M1 (OAI26BSD, `sources.toml`) by printed number and printed page. The pages
    are: Definition 7.5 with display (7.1) (p. 418), Definition 7.6 (p. 419), §7.4 (pp. 433–450),
    §7.4.2 with Definition 7.18 (pp. 438–439), §7.4.5 (p. 442), Definition 7.22 (p. 444),
    Definition 7.23 (p. 445) and §7.4.6 (p. 445). Printed pages equal page positions in this
    edition.
  - The filed "l.N" numbers are lines of the filer's own PDF text. The filed `file:line` Source
    lines are lines of Lean files. Neither may appear in the roadmap.
  - Cite OAI26lib by folder, file and declaration name, unbackticked, under
    lean/OAI/NumberTheory/RankCircuits/SQ/Book. Example: "Book/Flash.lean (flash, flash_sort,
    flash_drift)".
  - Do not copy the library's `set_option` lines.
- **C9 — one symbol, one meaning.** The filing reuses letters across meanings. Record each fix once
  in the Conventions:
  - *P*: cuts, against the estimate P(1/2) (C3).
  - *h*: the station's scale h, against the function h(P) of 4.4. Rename the function, for
    example H_S.
  - *k*: the setup k, against the numbers k₁ of 4.3 and k₃, k₄ of 4.4. Rename the numbers. Avoid
    "cap": it is already Part II's cap and InternalWeakCurves's cap.
  - *a*: bundles in 1.2(ii)–(iii), drifts in 1.3–1.4, offsets in Layer 4.
  - *f*: the scale f, against maps f : X → Y in 1.2 and InternalWeakCurves's stop_f, pass_f.
  - *S*: apart sets, against the slot bundles S(s, x, M).
  - *e*: rates in 1.1, against exponents in Part III §1(a).
  - *c*: Part II's constant c, against the rates c′, e ∈ R_G.
  - *C*: the regularity constant, against the category C.
  - *Words used elsewhere with other meanings*, each written with this roadmap's meaning:
    - charge;
    - toll (Part I's toll, against the section charge sc);
    - rebate (InternalWeakCurves 3.12 and Part I's rebate_new, against rb);
    - gate, state, run (other roadmaps' circuits);
    - share and bid (other markets);
    - "return" (M1's word).
  - Within one statement no letter has two meanings.
- **C10 — owners by id, never through the filing's paragraph.** The filing lists its owners in an
  "Owned elsewhere" paragraph. The design cites each notion at its owner's id (C2), so that the
  dependency edges are visible. Two groups stay out of Scope and the Needs lines and are named only
  in the Summary and under Downstream consumers:
  - the end goals ZerosOfEllipticLFunctions (#7622) and RankAndOrderOfVanishing's joint statements;
  - the consumers.
- **C11 — general clauses stay with their filed ids.** Three statements are general but stay here
  with their filed ids. The consumers cite them by these ids.
  - 3.1 is a statement about every length category with full stock. It gives legal maximisers over an
    all-legal parameter type, and HyperfiniteLengthCategoriesPartV 3.13(c) gives them only over a
    testable index type. Its natural home is that roadmap, an accepted board design with no pull
    request. So 3.1 stays here, and a sentence says where it belongs. If HyperfiniteLengthCategoriesPartV
    states it by the time of the design, cite it there and keep 3.1 as a recall.
  - 4.2(i), the packing lemma, is stated at the setup's scales.
  - The supermodularity step of 4.2(iii) cites ContinuousRankLatticesAndFiltrationsPartIII §2.1(a)
    (C5). For subspaces it is Tau Ceti's `Submodule.finrank_inf_add_finrank_inf_le`, a comparison.
- **C12 — the acceptance test.**
  - *What cannot be stated.* No headline can be stated at the pins. Stations, slots, R_G, ℝˢ,
    length categories, weak curves, corrections, carriers and Soundness are board definitions (R1).
    The module docstring says which sections are not statable and why.
  - *What `Suggested.lean` states.* Standard forms only, each a check of a filed computation over
    Mathlib alone. It imports only the Mathlib modules needed, no Tau Ceti module. No sorry'd data
    and no `set_option`.
  - *The forms:*
    1. (1.4(ii), exact form.) Let K be a field and V a finite-dimensional K-vector space. Let
       f : Submodule K V → ℝ satisfy f P + f Q ≤ f (P ⊓ Q) + f (P ⊔ Q) for all P, Q, and let
       ω ≥ 0. Put w P = f P + ω·(finrank P)². Then for all P, Q:
       w P + w Q + 2ω·(finrank(P ⊔ Q) − finrank Q)·(finrank(P ⊔ Q) − finrank P) ≤ w(P ⊓ Q) + w(P ⊔ Q).
       The differences are taken in ℝ. Route: `Submodule.finrank_sup_add_finrank_inf_eq` and the
       identity (p + q − j)² + j² − p² − q² = 2(j − q)(j − p).
    2. (2.1(v).) For subspaces A, B, M, N of such V with M ≤ N, and share = M ⊔ (B ⊓ N):
       finrank share = finrank M + (finrank(B ⊔ M) − finrank M) − (finrank(B ⊔ N) − finrank N),
       in ℤ. If moreover A ≤ B, then finrank(A ⊓ N) ≤ finrank(A ⊓ share).
    3. (4.2(i), packing over ℝ.) Let 0 < x ≤ L, c, D ∈ ℝ and F : ℝ → ℝ. Assume
       F a + c ≤ F (a + x) whenever 0 ≤ a and a + x ≤ L, and F a ≤ F 0 + D whenever 0 ≤ a ≤ L. Then
       (⌊L/x⌋₊ : ℝ)·c ≤ D. Route: `Nat.floor_le`, `Nat.lt_floor_add_one` and telescoping
       (`Finset.sum_range_sub`).
    4. Optional (5.2(ii), one gate at a time). Let ι have decidable equality and α carry a
       preorder. Let S be a Finset of ι, and let T be a set of maps ι → α. Let L ≤ H in T agree off
       S, and assume `Function.update A i (L i)` lies in T for every A in T and every i in S. Let 𝒫
       hold at H, and let 𝒫(B) imply 𝒫(A) whenever A ≤ B lie in T and agree off one i in S. Then
       𝒫 holds at L.
  - The design elaborates each form against the pins with the commands its brief gives. None of
    them is a separate target.

## Scope

This roadmap owns, for a setup k over a station z (Part II 1.1; G1 reads "bare setup"):
- **Banks** (Layer 1). These are finite index types of slots good at f. The layer has families of
  masks, apart sets, support and shut(S); the charge, the value pay of a cut and the value income of
  a space of sections; and the grading law v, with the exchange theorem 1.2(iv) and the
  section–cut exchange 1.2(v). It has drifts, the wheels w°_s and quiet masks, with the invariance
  theorem 1.3(iii). And it has the perturbed value pay⁺ with the slack σ, the fixedness criterion
  1.4(i) and the exchange with slack 1.4(ii).
- **Entering a slot** (Layer 2). The paired degree bid, the share and the rebate rb; 2.1(i)–(iii)
  recalled from Part III at e = offset; the theorem of one entering 2.1(vii); and, given Soundness,
  matched pairs and the stillness of scans and shares (2.2).
- **Maximisers and slopes** (Layer 3). Legal maximisers of reward families on a category with full
  stock (3.1, C11); the passage from fixed cuts to all cuts (3.2); regularity from fixed cuts,
  λ(S, C) and the slope bound (3.3).
- **Widths and the bounds for sources** (Layer 4). The ranges Λ(x) and the maps A_a and lay (4.1);
  packing, convexity of sources, and Tight (1)–(2) (4.2); the lower bound and Tight (4) (4.3); the
  upper bound and Tight (3) (4.4).
- **Gates, runs and the potential** (Layer 5). The constant c and depiction from a paired degree
  (5.1); gates, states, run, see, pot, changes, tuned states and the induction one gate at a time
  (5.2); the return, the value of a change and depiction of see (5.3).
- **Tightness** (Layer 6). One slot (6.1) and Tight (6.2).

Boundaries:
- Part I owns the toll, carrying and credit, rebate_new, wheels, price, still and best (its 1.1(g),
  2.2(c)–(g)). Part II owns setups, len, c, Idx, nodes, read, spin, cost, body, skin, ready matrices,
  space, sky, globalSec, fixed, paid, scan, depicts, command, carriers, Soundness, source, loss, debt,
  regular, clean, enter, enterY, loose, project and the definition Tight (its 1.2–5.4). Part III
  owns entering at any exponent, the wheel w_s, c ≤ 1/2 and the proof of Soundness. All of these
  are cited, never restated.
- HyperfiniteLengthCategories I–III and V, InternalWeakCurves, SlotBundlesOfStations,
  HorizontalLengthAndPrimeStencils and the station roadmaps own what C2 lists. They are cited.
- Not here: the proof of Soundness (Part III §4(b)); the random masks and grouped activation of
  InterpolationByReferenceFlagsPartII; the sweeps and erasures of M1 §7.4.3–§7.4.8. The filing
  records that M1's Definition 7.23 (erasures at crossings) is absent from the book. Keep it absent.

## Final targets

Each filed section is a final target, at the filed generality and with its filed status (C6), with
G1–G3 beside it. The filed text states the sections in full, and they are not repeated here.
Library locators are files and declarations of OAI26lib at commit 25d68c0 under
lean/OAI/NumberTheory/RankCircuits/SQ/Book (Bk below).

**Headline (6.2, filed §6(b), T1 from Layers 2, 4 and 5; given Soundness).** Tight (Part II 4.4)
holds. Its clauses come from these sections:

| Tight clause | Section here |
| --- | --- |
| (1) | 4.2(iv) |
| (2) | 4.2(v) |
| (3) | 4.4(iv) at the bank with no slot |
| (4) | 4.3(v) |
| (5) | 2.1(ii), which is Part III §1(a)(ii) |
| (6), (7) | 6.1 at the bank of one slot |

With Part III §4(b), Tight holds for every station and setup, and then Part II 5.3 needs no
hypothesis beyond the setup. Source: Bk/Tight.lean (empty, single, singleton, tight).

**Further headlines, each marked Theorem in the filing:**
- 1.2(iv): the exchange inequality for the value of a cut.
- 1.3(iii): invariance under drifts.
- 1.4(ii): the exchange with slack.
- 2.1(vii): one entering.
- 3.2: from fixed cuts to all cuts.
- 3.3(iii): the slope bound.
- 4.2(i): packing.
- 4.2(iii): convexity of sources.
- 4.4(iii): the upper bound for sections.
- 5.1(ii): depiction from a paired degree.
- 5.2(ii): one gate at a time.
- 5.3(ii): the value of a change.
- 5.3(vi): the potential of a tuned state off S is f-moderate.
- 5.3(viii): depiction of see.

| Id | Filed | Content | Status | Library (Bk file: declarations) |
| --- | --- | --- | --- | --- |
| 1.1 | §1(a) | banks, masks, apart, support, shut, charge, pay, sc, income, ν_i, μ_i; laws; moderation and comparison | definitions; T1 | Basic (Bank, Masks, Targets, Apart, Support, shut, charge, pay, toll, income, the laws, mod_charge, charge_le); Roof (income_bot) |
| 1.2 | §1(b) | (i) hits of apart slots; (ii) carried leakages; (iii) grading of v; (iv) exchange; (v) sections against cuts | T1 | Charge (Apart.hit, compensate, reward_sum, fees, utility, grade, pay_sort, eval_grade) |
| 1.3 | §1(c) | drifts; (i) fixedness; w°_s, quiet; (ii) commands; (iii) invariance | T2 | Drift (Drift, of_invariant, cog, Quiet, Quiet.mask, Quiet.charge, Quiet.pay) |
| 1.4 | §1(d) | ω, σ, safe, pay⁺; (i) fixedness by σ; (ii) exchange with slack; (iii)–(iv) | T1 from 1.2, 1.3 | Flash (wick, spark, spark_fixed, Safe, flash, flash_pay, flash_sort, pay_sky, flash_drift) |
| 2.1 | §2(a) | bid, share, rb; (i)–(iii) from Part III; (iv)–(vi); (vii) one entering | (i)–(iii) as there; (iv) T2; (v)–(vii) T1 | Quote (bid, share, rebate, enter_bill, enter_spec, carries_enter, enter_safe, project_source, share_dim, share_leak, entry_gain, Paid.safe, score_card) |
| 2.2 | §2(b) | price = cost; (i) bid bound; (ii) matched pairs; (iii) stillness | T1; second claim of (iii) T2 | Quote (cog_price, bid_upper, Sound, Sound.quiet, Sound.bid, scan_still, share_still) |
| 3.1 | §3(a) | legal maximisers of reward families; sums; pay and pay⁺ are rewards | T1 | Valley (peak); Slope (reward_pay, reward_flash); NSA/InternalLaw.lean (AllLegal) |
| 3.2 | §3(b) | from fixed cuts to all cuts | T1 | Slope (extend) |
| 3.3 | §3(c) | (i) regularity from fixed cuts; (ii) the comparison; λ(S, C); (iii) slope bound | T1 from 3.2 | Slope (regular, sky_slope, slope, slope_ok, pay_slope) |
| 4.1 | §4(a) | Λ(x), e_a, A_a, lay and their laws | T2 | Window (ledge, Pane.inj, Pane.section, Pane.spin, spin_fixed, cover, slice, lay, lay_step, eval_bill, Duo.bill) |
| 4.2 | §4(b) | φ, loss; (i) packing; (ii); (iii) convexity; (iv) Tight (1); (v) Tight (2) | T1 (C7) | Bellman (fraction, loss_fraction, fraction_val, Short.pack, ledge_mono, Duo.room, source_convex, Short.loss_nonneg, loss_debt) |
| 4.3 | §4(c) | (i)–(iv) lower bounds; (v) Tight (4) | T1 | Floor (Regular.source_up, Regular.increase, Lower.val, Lower.step, Lower.pack, Short.global, Regular.below) |
| 4.4 | §4(d) | (i)–(ii); k₃, k₄ (C9); (iii) upper bound; (iv) Tight (3) | T1 | Roof (lay_income, high, high_step, cap_mod, income_pack, income_upper, source_ceiling) |
| 5.1 | §5(a) | c·dim space = dim V(W), c = φ(W), bounds; baseline; (i) close; (ii) depiction from bid | T1 | Currency (c_space, c_eq, c_len, c_bounds, Regular.baseline, bid_close, Sound.close, depicts_bid) |
| 5.2 | §5(b) | gates, states, mute, run, see, pot, changes; laws; (i); tuned; (ii); (iii) | T1 | Thru (Gate, State, Tuned, Off, mute, run, see, pot, le_run, see_top, pot_tilt, pot_top, put, Change, Change.stop, tunnel, Tuned.safe, Tuned.size, Tuned.delta) |
| 5.3 | §5(c) | ret, β, ρ; (i)–(viii) | T1 | Tighten (response, counter, returnFee, Change.counter, Change.safe, Change.counter_le, Change.value, pot_loss, pot_lower, pot_upper, pot_clean, Change.affordable, depict) |
| 6.1 | §6(a) | one slot: depiction of loose(s, Z) and the bound with the rebate | T1 from Layer 5 | Tight (empty, single, singleton) |
| 6.2 | §6(b) | Tight | T1 | Tight (tight) |

**G1 — bare setups (beside every filed section).** Part II's brief (its G1) defines a bare fixture
and a bare setup: the filed structures without the clause P(1/2). Here:
- The definitions of Layers 1, 2, 4 and 5 are made for bare setups: banks, values, drifts, bid,
  share, rb, Λ, A_a, lay, φ, gates, states, run, see and pot.
- Every statement marked "without Soundness" holds for every bare setup, with the filed route. The
  filed form follows by forgetting P(1/2).
- The Conventions say once which statements read "setup" as "bare setup".
- This needs the cited clauses of Part III (§§1(a)(i)–(ii), 1(e), 2(b)(ii), 3(a), 3(d)) for bare
  setups. Their filed routes do not use P(1/2), which enters Part III only through the crossing of
  its §1(b) (R2).
- Reason: as Part II's C1 says, the library must not carry a hypothesis of the strength of the
  Riemann hypothesis on statements that do not use it.

**G2 — Soundness at one setup (beside every "given Soundness" statement and 6.2).**
- *The definition.* Call a bare setup k *sound* if two things hold:
  - Passage holds at k: (forward) and (strong) of Part II 3.1 for every slot s good at f, every
    f-moderate x and every U ≤ X(s);
  - every slot good at f has a carrier for k (Part II 4.2).
  Soundness is the statement that every setup is sound.
- *The statements.* Every statement of this part marked "given Soundness" holds for every sound
  bare setup k and its banks, with the filed route.
  - The notions w°_s, quiet, matched pair and tuned state are defined at a sound k.
  - In particular, Tight's seven clauses hold at every sound bare setup.
  - The filed statements follow at once, because Soundness makes every setup with P(1/2) sound.
- *Evidence.*
  - In the 15 Book files, the hypothesis is used only through the carrier at slots of the setup in
    hand (k.car, k.cog), and once through Passage at that setup (Currency.lean, body_cap, via
    Part II 3.1(iii)).
  - The Part II declarations that the routes use reach Soundness only through the same carrier at
    the same k (Optics.lean, car; Portrait.lean).
- *Ownership.* If Part II's design defines soundness at one setup, cite it. Otherwise define it in
  1.3, where w°_s is chosen, as an own definition with a sentence that it restricts Part II 4.2.

**G3 — Tight (3) needs no Soundness (beside 3.2, 3.3, 4.4 and 6.2).**
- *What changes.* Soundness enters 4.4 only through the slope bound 3.3(iii) for masks supported on
  an apart S. At S = ∅ the masks are ⊤, pay(⊤, 0, ·) = d(sky; ·), and 3.3(iii) is 3.3(ii), which
  has no hypothesis. In the same way:
  - (a) 3.2 at the family ⊤ needs no Soundness. Its statement is then: if Z is fixed, 0 ≤ m′ is
    T-moderate, and d(sky; P) ≤ₐ_T d(sky; Z) + m′·δ(Z, P) for every fixed P, then this holds for
    every P. Its route uses 1.3(iii) and 1.4(iii)–(iv) only at ⊤, where they follow from the
    drift laws of 1.3 and the definitions. So 3.3(i), regularity from fixed cuts, holds without
    Soundness.
  - (b) At S = ∅, the clauses of 4.4 from "Given Soundness" on hold without Soundness: k₄/len is
    f-moderate, k₃(U) ≤ₐ_W φ(x)·k₄, and (iii).
  - (c) Tight (3) holds for every bare setup. That is, for Z regular with C, 0 ≤ x ≤ 2W and every
    U ≤ V(x): d(sec(x); U) ≤ₐ_W x·d(globalSec; Z)/len + C·(loss(x, Z) + δ(source(x, Z), U)).
- *Consequence.* Tight's clauses (1)–(5) hold for every bare setup, and only (6) and (7) need
  soundness (G2).
- *Route.* The filed route of 4.4, with 3.3(ii) in place of 3.3(iii) at the two places where
  3.3(iii) is used (the moderation of k₄/len and the bound F(a) ≤ₐ_T pay(shut S, 0, Z)).
- *Evidence.* In the source, source_ceiling (Roof.lean) carries the class only through cap_mod and
  income_pack. Those use pay_slope (Slope.lean), which at shut ∅ = ⊤ reduces to sky_slope, a
  declaration stated without the class.
- *What stays.* The filed declarations keep the hypothesis, and C6 keeps their marks. G3 states the
  unconditional forms as theorems of their own.

## Suppliers

No supplier the routes use is on main except GraphConnectivityAndFlows (comparisons, and the host of
A1). Every other supplier is an open pull request, an accepted board design or a triaged target
(R3). Ids are by C2.

| Supplier | Board / PR | ORDER | State | Used here |
| --- | --- | --- | --- | --- |
| SpecializationToCommonQuotients (Part I, base) | DESIGN #47856 | not in ORDER | triaged, design blocked | 1.1(g); 2.2(c)(i), (d), (e), (g); A1 by title |
| SpecializationToCommonQuotientsPartII | DESIGN #47855 | not in ORDER | triaged, design blocked | 1.2, 1.4, 1.6; 2.3, 2.4, 2.6, 2.8(v); 3.1; 4.1–4.4; 5.1–5.4 |
| SpecializationToCommonQuotientsPartIII | target #46087 | not in ORDER | claimed, no brief | §§1(a)(i)–(ii), 1(e), 2(b)(ii), 3(a), 3(b)(ii), 3(d), 4(b) |
| HyperfiniteLengthCategories | accepted board design | 530 | no PR | 4.9(a), (b), (d); 4.10(a) |
| HyperfiniteLengthCategoriesPartII | accepted board design | 528 | no PR | 2.6(b) |
| HyperfiniteLengthCategoriesPartIII | accepted board design | 531 | no PR | 0.21; 2.8; 3.9(b), (c) |
| HyperfiniteLengthCategoriesPartV | accepted board design | 533 | no PR | 2.5(c); 2.8(b); 2.10(f); 3.11(a); 3.12; 3.13(b)–(c); 3.14(c); 4.15(b)–(d) |
| InternalWeakCurves | DESIGN #43396, blocked | not in ORDER | triaged | 1.1(b), (c); 1.3(8); 2.6(c); 2.8(a); 3.12; 3.13(d); 3.15(c); 4.21 |
| SlotBundlesOfStations | DESIGN #45331, blocked | not in ORDER | triaged | 2.6; 4.15(a), (d) |
| HorizontalLengthAndPrimeStencils | DESIGN #47802, blocked | not in ORDER | triaged | 3.3, 3.3(c)–(e) |
| RestrictionSpacesOfStations | PR #9131 | 625 | open | §1.6 (apart) |
| RestrictionSpacesOfStationsPartII | PR #9230 | 636 | open | §1.2(d); §3.8(9); §3.9(2), (7); §3.16(b) |
| RestrictionToSynchronizedIntervals | PR #9486 | 644 | open | §3.7(a); §4.12(c); its GraphConnectivityAndFlows section (comparison) |
| RestrictionToSynchronizedIntervalsPartIII | PR #9483 | 658 | open | §1.7(a) |
| ContinuousRankLatticesAndFiltrationsPartIII | PR #7443 | 7 | open | §2.1(a) |
| VerticalFluxReductionPartII | PR #9487 | 653 | open | its GraphConnectivityAndFlows section, clause (iv) (comparison) |
| RankAndOrderOfVanishing | PR #7620 | 61 | open | §4.1 (P(1/2), C3) |
| GraphConnectivityAndFlows | main | — | — | §4.1 (comparison); A1's section (need) |

What each gives, in short:
- Part I gives the toll and its laws, carrying and credit with the last law used in 1.2(ii) and
  2.1(vii), rebate_new, and wheels with price, still and best.
- Part II gives the setup's scales, len, m and c; finite index types; hits and nodes; tuned maps;
  read, cost and body with the degree formula; and ready matrices. It also gives the global objects;
  carriers and Soundness; sources, losses, debt, regular and clean cuts, enter and loose; Tight; and
  the calculus 5.1–5.4 (degrees of global bundles, the comparisons given Soundness, project and its
  carryings, and the laws of command).
- Part III gives entering at e = offset, the crossing used by Soundness, val(c)·len =ₐ_G W, the
  wheel w_s, scan still at T, c ≤ 1/2, and the theorem Soundness.
- The HyperfiniteLengthCategories parts give locality and legality; res; the modular lattice of
  subobjects with dim and D; and rewards, petit and rich families, reward-like payoffs and their
  maximisers, and full stock.
- InternalWeakCurves gives stop and pass with the δ-sorting of 1.1(c), rewards of marks, degrees as
  rewards, sizes, refunds, supermodularity at h, the grading with rebate and pole, and budgets.
- SlotBundlesOfStations gives sec(x) and vol sec(x) = 0, and the budgets of id and of evaluations.
  HorizontalLengthAndPrimeStencils gives vertical actions and scalar-stable subobjects.
  RestrictionSpacesOfStations gives slots apart. Its PartII gives step and fare, the copair
  bijection, the rank of an evaluation, ev∘vx = ver∘ev and unit = 1.
- RestrictionToSynchronizedIntervals gives full stock of the cold category. Its PartIII gives
  telescoping. ContinuousRankLatticesAndFiltrationsPartIII §2.1(a) gives supermodularity of
  x ↦ val(u ⊓ x).
- Mathlib (all present at the pin): `Nat.floor_le` and `Nat.lt_floor_add_one`
  (Mathlib/Algebra/Order/Floor/Semiring.lean), Nat.floor (Defs.lean), `Finset.sum_range_sub`,
  `Submodule.finrank_sup_add_finrank_inf_eq`.
- Tau Ceti (present at the pin; comparisons only): `TauCeti.IsSubmodular.isMinOn_sup_inf` and
  `TauCeti.IsSubmodular.isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean), and
  `Submodule.finrank_inf_add_finrank_inf_le` (TauCeti/LinearAlgebra/Dimension/Submodule.lean).

The filing asks no supplier for an addition. It uses Part I's planned addition A1, which Part I's
brief owns and places. None is planned here. 3.1 stays here (C11).

No cycle: I read the filed texts of Parts I–III and the briefs of Parts I–II. They name Part IV only
as a later part, in prose. Part III's Scope names Part IV's proof of Tight. Part III's design should
keep that sentence out of its Needs and Dependencies, as Part II's brief C6 does.

## Consumers

Eight open filings cite this part. They abbreviate it `SCQ IV` and cite filed ids (C1).
- InterpolationByReferenceFlagsPartII (#46158) cites the most:
  - §1(a): banks, masks, apart sets, support, charge, pay, income;
  - §1(b)(v); §1(c); §1(d)(i)–(iv);
  - §2; §2(b)(ii); §3(a); §3(c)(i);
  - §5(a)–(c); §5(c)(ii).
  Its §5 evaluates banks under random masks.
- InterpolationByReferenceFlagsPartIV (#46374): §1; §1(b)(iv); §1(c), (d), (d)(iii); §2(b)(ii); §5(a),
  (a)(i).
- InterpolationByReferenceFlagsPartV (#46375): §2 (rb), §2(a)(ii); §5(b) (gates, run).
- InterpolationByReferenceFlagsPartVI (#46420), PartVII (#46490) and PartVIII (#46622): Tight, proved
  at §6(b), named.
- SimultaneousVerticalRestrictionPartIII (#46491) and PartIV (#46554): §6(b).

G1–G3 change none of these citations. G3 lets InterpolationByReferenceFlagsPartII use §3(c)(i) at
the family ⊤ without Soundness, if its design wants to. Further up, the programme ends in
ZerosOfEllipticLFunctions (#7622) and the joint statements of RankAndOrderOfVanishing (#7620). Both
are named only (C10).

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1). It comes from the authors'
  repository openai/math at commit 25d68c0 (Apache-2.0; licence class `author-page`, certified, in
  `packages/SpecializationToCommonQuotientsPartIV/sources.toml`). It is machine-written and not
  refereed, so it is used for comparisons only, with the locators of C8.
  - The filed comparisons check out against this edition (report). Definition 7.5 subtracts an
    average leakage over powers of two and the mask length over m′.
  - §7.4.2 (pp. 438–439) imposes node masks for each draw, adds a quadratic perturbation over J and
    exchanges a cut with its translate.
  - §7.4.5 (p. 442) follows the difference of modified degrees.
  - Definition 7.22 gives the return.
  - Definition 7.23 has erasures, which the book omits.
  - §7.4.6 (p. 445) selects one fine step per coarse cell.
  - The filed text cites nothing from M1's bibliography, and neither will the design.
- **OAI26lib.** The formal library in the same repository, at the same commit. Same licence and
  status; certified (keyed by SQ/Book/Basic.lean). I read the 15 files of the filing's Source lines
  (SQ/Book/{Basic, Charge, Drift, Flash, Quote, Valley, Slope, Window, Bellman, Floor, Roof,
  Currency, Thru, Tighten, Tight}.lean) and NSA/InternalLaw.lean through the sources service.
  For G2 I also read the Part II files already in the cache (SQ/Carrier, Optics, Portrait, Passage,
  Tight.lean). They were consulted as text; nothing was built.
- Mathlib and Tau Ceti: the declarations under Suppliers.
- No book or paper beyond M1 is needed. Nothing is missing, so `needs-references.toml` is not
  written.

## Risks

- **R1 — nothing statable at the pins.** Stations, slots, R_G, ℝˢ, length categories, weak curves,
  corrections, carriers and Soundness are board definitions, and Tau Ceti has none of them.
  `Suggested.lean` carries the standard forms of C12 only. If the design finds them too thin, it
  says so in the README and adds no imitation of the station objects.
- **R2 — Part III has no brief yet.** Its triage runs at the same time as this one, by another
  worker. Its ids, and whether it states §§1(a), 1(e), 2(b)(ii), 3(a), 3(d) for bare setups, decide
  two things here: the ids of C2's Part III row, and the reach of G1 in 2.1(i)–(iii), 5.1 and the
  identification w°_s = w_s.
  - The design follows Part III's brief and cites it by its README ids.
  - If Part III keeps those sections on setups with P(1/2), the clauses of this part that use them
    keep setups too. The design says which, and G1 holds for the rest.
- **R3 — the merge order is blocked by board-only suppliers.** Parts I–III, InternalWeakCurves,
  SlotBundlesOfStations and HorizontalLengthAndPrimeStencils are triaged targets or blocked designs,
  not in ORDER.txt. HyperfiniteLengthCategories I–III and V are accepted designs without a pull
  request. This design cannot be placed until they are. By the board's section check, suppliers
  with no content pull request stay off the *Needs:* lines: name them there without ids, and list
  them signed per section in each layer's Dependencies until they gain a pull request. Re-check
  `open-pull-requests.md` each round.
- **R4 — G2's evidence is a grep.** I checked every use of the class in the 15 Book files and in the
  Part II files the routes reach (report). The design re-checks each "given Soundness" route as it
  writes it. If one route uses Soundness at a second setup, that statement keeps the global
  hypothesis and G2 says so.
- **R5 — ids under load.** Eight filings cite the filed ids. Any scheme other than C1's breaks them.
  The ids of three GraphConnectivityAndFlows sections are not settled (C4), so those sections are
  cited by title only.
- **R6 — homonyms and letters.** The filing's reuse of h, k, P, a, f, S, e and c (C9) passes every
  check unless the design renames them.
- **R7 — source quality.** M1 and OAI26lib are machine-written and unrefereed, and nothing was built.
  Every route here is written out (T1) or names the Lean's steps (T2). I checked these routes, and
  the design keeps the inequalities they write out:
  - 1.4(ii); 2.1(v), (vii);
  - 3.2, 3.3;
  - 4.2(i), (iii)–(v); 4.4(ii);
  - 5.1(i); 5.2(iii); 5.3(i).
