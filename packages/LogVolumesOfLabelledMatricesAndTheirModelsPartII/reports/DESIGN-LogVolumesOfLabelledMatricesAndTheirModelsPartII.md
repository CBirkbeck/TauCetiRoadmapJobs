# DESIGN-LogVolumesOfLabelledMatricesAndTheirModelsPartII: design report

**Deliverables.** `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/design/README.md`, `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/design/plan.json` and `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/sources.toml`. The plan has 5 layers, 15 targets, 39 tests and 0 gaps. The worker's validator (`lanes.design.validate_plan`) returns no problems, and `design_summary` prints "5 layers, 15 targets, 39 tests, 0 gaps". The layers continue the base's numbering (Layers 9–13), as the brief asks.

## What the design covers

The whole filed scope (§6 and §7 of board issue #39820, with every claim and Check of the brief, G1–G8 included) is planned. Nothing is left to another roadmap except what the brief already put outside (the Gaussian model, the adelic lattices, LP's later material, existence of families and of path-dependent convex log volumes).

### Filed sections → design sections

| Filed (brief) | Design |
|---|---|
| G1, realisations | 10.1 (definition and consequences in every realisation) |
| T6(a), the lattice system; π^s; balls; symmetries; val(U(p) ⊔ B_φ) | 10.2 (with 10.1(b)) |
| T6(b), counts and the chain rule | 10.3 (a), (b), (d); new form (c) |
| T6(c)(i) | 9.1 (as an equality, G5) |
| T6(c)(ii), (iii) | 9.2(a), (b) (val∘u affine, G5) |
| T6(d) | 11.1 |
| T6(e), orders; G2 | 10.4(a) both directions, every real e; (b) the ideals I_e; (c) local coefficients |
| T6 Checks: zero ring; (c)(ii) in ℝ^m; Δ_ℓ counts (G6); orders for Δ_ℓ | 10.1 Checks; 9.2 Checks; 10.3 Checks; 10.4 Checks |
| T7(a), layers | 11.2 (windows of labels) |
| T7(b), step lattices: limit, dilation, below windows, right continuity | 12.1 |
| T7(b), the inclusions in one frame; G3 | 12.2 (the whole cone) |
| T7(b), the ray | 12.3 |
| T7(c), steps; G3; G7 | 13.1 |
| T7(d), dimensions; G8 | 13.2 ((c) with every dilation c > 0) |
| T7(e) | 13.3 |
| T7(f) | 13.4 |
| T7 Checks: J₀ (G7); (f) for J₀ | 11.2, 12.1, 13.1, 13.2 Checks; 13.4 Checks |
| G4, cite base 6.2(b), 8.1(b), 8.2, 8.3 | 9.2 cites 6.2(b); 8.1(b) and 8.3(a)–(c) are clauses or consequences of a realisation (10.1); 8.2 is restated for every realisation in 10.1(c) (decision below) |

## Decisions

- **LatticeSystemsAtAPlaceAndIntegralStructures (LP) is cited although it is not in the merge order.** Layers 10–13 rest on its §§1.1, 1.3, 1.4, 2.1, 2.2, 3.1, 3.2 and 4.1–4.3. Its design is on the board's DESIGN branch of LP (73da26018), not yet reviewed. It is not on main, not an open pull request and not in `ORDER.txt`. I cite it anyway:
  - its README names this roadmap as its downstream consumer, with exactly the sections cited here (its "Downstream consumers": 1.1, 1.3, 1.4, Layer 2, 3.1, 3.3, 3.4 and Layer 4; this design uses 3.2 instead of 3.3/3.4);
  - restating lattice systems, windows, rays and the module of rays here would give a second owner of LP Layers 1–4;
  - the triage brief planned T6 and T7 on it and asked for this roadmap to come after it ("the board must insert LP after DM").
  This repeats the base's precedent with DimensionModulesAndDefinableSubspacesPartII, which was cited while outside the order and entered it at 12. The dependency check does not see the LP edge (an unknown name prints nothing), so the merge-order paragraph must name it: LP goes after DimensionModulesAndDefinableSubspaces (11) and ContinuousRankLatticesAndFiltrationsPartIII (7), and this roadmap after LP and the base (511). If the reviewer holds that a board design outside the order is not citable, the alternative is to wait for LP's design review; moving LP's Layers 1–4 down here would duplicate them.
- **LP citations use LP's design numbering**, through the table in LP's design report (filed T1 → 1.1, 1.3, 1.4; T1(a) → 2.2; T1(c) → 2.1; T2 → 3.1, 3.2; T3 → 4.1–4.3). The brief's T1–T3 ids are not used. LP calls the filed "layers" *windows* win_(s,n); this design follows (no clash with Layer headings), and the filed layers(p)_n are win_n(p) = win_(0,n)(U(p)).
- **Every realisation (G1).** 10.1 defines a realisation as the triple (C, U, Φ) with exactly the clauses of the base's existence statement (`exists_realisation` in the base package's Suggested.lean: strict, complete, U monotone, the value formula for boxes, Φ a monoid action by exact maps with the two clauses). So the base gives a realisation, and every statement here quantifies over realisations. The clause on values of Φ is shown redundant (10.1(a)), but kept so that the base's statement is literally a realisation.
- **Base 8.2 for every realisation (G4).** The brief asks to cite base 8.2. Base 8.2 is stated for the completed calculus only, and G1 asks for every realisation, so 10.1(c) states it for every realisation by the same one-line route ((C3) and the value formula). The Scope says so in one clause. Base 8.1(b) and 8.3(a)–(c) are clauses of a realisation or consequences proved in 10.1, never restated as theorems on the completed calculus.
- **Layer order.** The lattice lemma (Layer 9) needs nothing from realisations, and the frame inclusions (11.1) need both; Layer 9 comes first because it is the rung closest to Mathlib. The order 10 → 11 → 12 → 13 is forced by the needs of 11.2 (windows need P), 12.1 (limits of windows), 13.1 (steps are rays) and 13.4 (counts need 13.3). The source's file order (Convexity, Realization, Steps) agrees in part; the dependencies are the reason.
- **Step lattices without a chosen limit.** 12.1(a) characterises Σ_n(p) as the limit and, by LP §3.2, as the greatest lower bound of the windows. The Lean file will state convergence, not use `limUnder` (the gate refuses `.choose` in definitions).
- **G2 adopted in full.** 10.4(a) is an "if and only if" for every real e; 10.4(b) makes the ideals I_e and proves I_e·I_(e′) ⊆ I_(e+e′) through Φ(−e, 1); 10.4(c) has local coefficients. The ideal statement is about f alone; its route uses the realisation of the base.
- **G6 as a Check, with its proof.** Δ_ℓ is defined in a Check of the base (6.1, Checks), so the count identity is a Check of 10.3, with the two-sided route written in the Check and 152,960 exact cases.
- **G8.** 13.2(c) is stated for every dilation c > 0; it is the t = c case of 12.1(a), so it adds a clause, not a section.
- **New facts proved here** (beyond the filing): the distance formula d(U(p), U(q)) = 2f((1 1), (p, q)) − β − γ and the criterion U(y, γ) = U(zero, γ) iff pair_f((y, γ), γ) = γ (10.1(b), (e)); counts on o^κ ⊓ ∏U(p_i) as differences of values of f (10.3(c)); the ideals of orders (10.4(b)); val Σ_n(p) and dim step(p) as limits of pair values, hence independent of the realisation (12.1(d), 13.2(a)); the inclusions on the whole cone (12.2, 13.1(d)); counts on products of steps independent of the realisation (13.3(c)); 13.4 under (H) alone.
- **DimensionModulesAndDefinableSubspacesPartII** is cited once, §13.1, for renumbering the columns of a matrix with their labels in 10.1(a) ((V1) with a permutation matrix both ways). It is in the order at 12.

## Adversarial pass

Every row was computed; the scripts are in the job's scratch (`checks/counts.py`, 152,960 cases, and `checks/checks2.py`, "ALL OK"), and the hand computations are written out.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Direction of π (Conventions, 10.2) | o, π¹o; the opposite convention | val o = 0, val π¹o = −1; Φ(1,1)o = U(zero,1) of value 1 would violate (A4) | correct | witness added to Conventions and 10.2 Checks |
| 9.1 | chain ℝ with u = abs, p = −1, q = 1, r = 0; diagonal ℝ² with u(a) = (a, −a); p = q; 3000 random diagonal instances | 1 against u(0) = 0 (fails without concavity); (0,1) ⊓ (1,0) = (0,0) = u(0); p = q trivially u(p) | true as an equality; concavity needed | stated as "=" (G5); Check for concavity |
| 9.2(a) | ℝ² diagonal, p = −1, q = 1, r = 0, b = 2; chain ℝ with abs, b = 0; b = r; 3000 random | (2,−1) ≤ (2,0) strict; 1 ≤ 0 fails without affinity; b = r gives 9.1 | true; inclusion only; affinity needed | affine allowed (G5); Checks added |
| 9.2(b) | same instance; 3000 random | (0,−2) ≤ (1,−2) strict | true | dual route through CRLF3 §3.1(c) |
| 10.1 definition | base realisation; opposite sign of Φ; zero ring | val Φ(1,1)o = 1 = val o + 1, the variant gives −1; no convex log volume over the zero ring | determines Φ's sign; empty over the zero ring | clause on values shown redundant |
| 10.1(a) | κ empty; ρ empty | κ = ∅: value formula gives f(1_ρ renumbered) = Σγ via (V1) both ways; ρ = ∅: both sides 0 | true | DM2 §13.1 cited for the renumbering |
| 10.1(b) | p = q; (x,β),(x,γ); J₀; Δ_ℓ | d(U(p),U(p)) = 2β − 2β = 0; abs(β − γ); pair = max(β, r) for both | true | — |
| 10.1(e) | J₀, Δ_ℓ (pair = max) | d(U(x,β), U(zero,β)) = 2(max(β,β) − β) = 0 | true; generalises the filed J₀ Check (G7) | — |
| 10.2 (A1)–(A5), (a)–(c) | s = 0, 1, −1; ψ = 1; Φ(c, ψ) with c ≠ 0 | π⁰ = Φ(0,1) = id; val((π^s o)^ι) = −s·#ι; Φ(0,1) = id; Φ(c,ψ)o = U(zero,c) of value c ≠ 0, not a symmetry | true; only shifts by 0 give symmetries | Checks added |
| 10.3(a) | J₀ random v (400), n ≤ 3; κ = ∅; ρ = ∅ | n·rank v each time; κ = ∅: 0 = f(1_ρ) − Σγ; ρ = ∅: 0 = 0 | true | — |
| 10.3(a), Δ_ℓ (G6) | ℓ = 2, 3; v with 1–2 rows and 1–2 columns, entries −2…4, d ≤ 3; 3 columns, entries −1…2, d ≤ 2 | 152,960 cases: Δ_ℓ + Σd = log_ℓ of a direct count of the image | identity holds | Check with the two-sided proof |
| 10.3(b) | Δ_ℓ, X = o, p = (zero,−1), v = (1), q = (zero,−3), ℓ = 2, 3, 5 | left 2; right (−1 + 4) − (0 + 1) = 2 | true | Check added |
| 10.4(a) | Δ_ℓ, ℓ = 2, 3, abs(a) ≤ 40, e ∈ (1/2)ℤ in [−3, 5]; J₀; a unit; e = 0; e < 0 | Δ_ℓ((a 1),(0,−e)) = max(−ord a, −e), equal to −e iff ord a ≥ e; J₀: iff a = 0 or e ≤ 0; e = 0: every (a) maps o into o; unit: o ⊄ π^e o | true in both directions | converse and real e added (G2) |
| 10.4(b) | Δ_2: I_(1/2)² against I_1; e, e′ ∈ (1/2)ℤ in [−2, 4] | 4ℤ ⊊ 2ℤ; ⌈e⌉ + ⌈e′⌉ ≥ ⌈e + e′⌉ throughout | true; inclusion can be strict | Check added |
| 10.4(c) | e = 0 | 𝔭⁰ = 𝓞_K maps o into o | true | — |
| 11.1 | J₀ (chain); b = r | min(max(β_b,β_p), max(β_b,β_q)) ≤ max(β_b,β_r); equality at b = r | true | — |
| 11.2(a) | n = 0; p = (zero, β) for β ∈ (1/4)ℤ; the uncut variant U(p) ⊔ B_n | win_0 = o of value 0 = pair(p,0) − pair(p,0); value max(min(β,0),−n) = max(β,−n) − max(β,0); the uncut variant at (zero, 1) has value 1, the window 0 | true; the cut by o matters | — |
| 11.2(c) | J₀, a = (0,0), b = (0,−1), c = (0,−2), n = 2 | B_2 ≱ B_1 | fails off the segment | Check added |
| 11.2(d) | J₀, β < 0, t ∈ (1/2)ℤ up to 20 | max(min(tβ,0),−n) decreasing in t | true | — |
| 12.1(a) | p = (zero, −1/2), n = 1 | win_1 value −1/2, Σ_1 value −1 | the limit is not the window | Check added |
| 12.1(c) | β ↦ Σ(zero, β) at 0 | balls for β < 0, o for β ≥ 0 | right- and not left-continuous | Check added |
| 12.1(d), 13.2(a) | J₀, β ∈ (1/4)ℤ with abs(β) ≤ 3, n ≤ 5, t = 10⁶ | limits 0 and −n; dim 1 and 0 | true | new formula |
| 12.2 | a = b = (0,−1), s = s′ = 0; a = (0,1), b = (0,−1) with s ≷ s′ | Σ(0) = o ≰ B_1; o for s ≥ s′, balls for s < s′ | s + s′ > 0 needed; cone true | hypothesis s + s′ > 0 kept (G3) |
| 12.3 | path-free labels; win(zero, −1/2) | o and the balls are rays; window values −1/2 at every depth ≥ 1, not n·val | true; windows are not rays | Check added |
| 13.1(b) | β = 0; β = −1/4 | step(zero,0) = ⊤ = step(0); window B_n once t ≥ 4n | true | — |
| 13.1(d) | joins of rays not depthwise (LP §4.1 Checks) | depthwise bounds only bound the ray operations | route through LP §4.1(c) | Check explains |
| 13.2(b)–(d) | J₀, β ∈ (1/4)ℤ in [−3,3], n ≤ 5; β = 0 for the shift | 1 ≤ [β ≥ 0] + [β ≤ 0]; [β ≥ 0] ≤ max(β+1, 0); max(β,0) − max(β,−n) ≤ n[β<0] with equality for β ≤ −n; β = 0: 1 > pair((x,0),0) = 0 | true; the shift by one is needed | Checks added |
| 13.3(b) | J₀, v = (1), p = (zero,−1), n = 1, D = B_2 (hypothesis false) | counts max(−t,−2) + 2 → 0; count on A_1 = B_1 is 1 | B_n ≤ D needed | Check added |
| 13.4(a), (b) | J₀, 200 random v_S, n ≤ 3; Δ_ℓ, v = (ℓ), p = (zero,0), ℓ = 2, 3, 5, n ≤ 7; n = 0 | J₀: N(n) = n·rank v_S; Δ_ℓ: N(n) = n − 1, N(n)/n → 1; (a) fails: 1 against 2·0; N(0) = 0 | true under (H); fails without it | Checks added; (H) alone, no tail bounds |

Context: every section of Layers 10–13 states "(C, U, Φ) a realisation of f" in its layer preamble; Layer 9 states its lattice and valuation in its preamble. Generality: README and plan agree (every commutative ring O, every realisation, any lattice with a positive valuation, any real vector space, local coefficients in any 𝓞_K-algebras). Vacuity: the headlines quantify over realisations, which exist (base 8.1, 8.3) for the inhabited convex log volumes J₀ and Δ_ℓ; Layer 9 is inhabited by the diagonal models; 13.4 by J₀. 10.4(c) quantifies over families, which have no explicit inhabitant (J₀ fails (N)); it is not among the Lean headlines, as in the base.

## Ownership and duplication

- **By object, in the pins.** No positive valuation on a lattice, metric lattice or rank distance in Mathlib or Tau Ceti (grep for `IsPositiveValuation`, `MetricLattice`, "rank distance", and for inclusions along segments: nothing). No calculi, lattice systems or log volumes in Tau Ceti.
- **On main and in the open roadmap pull requests** (`roadmaps grep`): "lattice system at a place", "module of rays", "depth shift" occur nowhere (they are LP's, a board design); "convex log volume" occurs nowhere; "step lattice" occurs only in the RiemannHypothesisForDirichletLFunctions folder (its lattices M^W_j, other objects) and PermutationStatistics (other objects); "segments to geodesics" occurs in ContinuousRankLatticesAndFiltrationsPartII for Hadamard spaces, another object.
- **Nearest neighbour**: GaussianModelsFromPlanarPricesPartII §§1.1–1.3 (#7258, read at its head): steps St(γ, c, b) of rays in a realisation of a tag functional, greatest lower bounds in a complete strict measured system, with exponential (not logarithmic) values. Other objects; the Scope says so, and "step", "ray" and "realisation" are on the Words list.
- **Board designs**: the base (accepted design; package on its PKG branch 079f5828e), LP (design 73da26018), DM and DM2 (packages on their PKG branches 3185dd464 and a39425513), CRLF3 (open PR #7443, board copy identical in every cited section). The board package index lists no package under review.
- Ownership of this roadmap's objects: realisations, windows of labels, step lattices and steps are planned nowhere else; LP's README assigns "the lattice system of a convex log volume" to this roadmap, and the base's README assigns it "the steps of labels".

## Notions moved down

None. Every supplier cited is earlier in the order or (LP) must be placed earlier; no needs line, supplier table row or contract names a later roadmap.

## Proposed Part IIs

None. The Gaussian model of a homogeneous convex log volume with tail bounds and the lattices at the primes of the adelic model are later parts of this family (README, Downstream consumers); they are not filed.

## Gaps

None (`"gaps": []`).

## Sources

- LSABC26 only, under its existing key. The three restated files (Convexity.lean, Realization.lean, Model/Steps.lean) and the two consumer files were read in the worker's cache (fetched raw by the triage under scratch keys of this one work, no refusal); every declaration named in the README was checked there: Convexity.lean lines 38–91 (the three lemmas), Realization.lean lines 62–256 (placeModule to smul_mem_hom), Steps.lean lines 64–371 (layers to conditions_eq_mul) — `LSABC26 line N` of the extractions.
- One correction to the triage brief: Lib/Convex/Bounded.lean is the base's locator for its 6.2(b); this design cites base 6.2(b) and does not cite that file, so it is not in the locator.
- `sources.toml`: `cited_for` now lists the design ids 9.1–13.4; the locator names the three files with the sections they locate. `gates.manifest_text_problems` returns [].
- Nothing is missing; no `needs-references.toml` is written.

## Checks run

**Dependency check** (`gate --candidate … --only LogVolumesOfLabelledMatricesAndTheirModelsPartII`):

    candidate: LogVolumesOfLabelledMatricesAndTheirModelsPartII is not in the merge order yet; checked as if placed after LogVolumesOfLabelledMatricesAndTheirModels (the intake inserts it when its design is accepted)
    depcheck: 53 roadmaps, 183 edges, 0 problem(s)

No UPWARD or CYCLE line. The LP edge is invisible to it (unknown name); see Decisions.

**Section check** (`gate --sections … --name LogVolumesOfLabelledMatricesAndTheirModelsPartII`): "sections: 79 finding(s) against 9063bdb63e55", all of the kind `UNRESOLVED: … <Supplier> §x.y: no roadmap has that name`, for the five suppliers that are not on content main: DimensionModulesAndDefinableSubspaces 28, LogVolumesOfLabelledMatricesAndTheirModels 23, LatticeSystemsAtAPlaceAndIntegralStructures 18, ContinuousRankLatticesAndFiltrationsPartIII 9, DimensionModulesAndDefinableSubspacesPartII 1. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The lines, by README line:

| README line | UNRESOLVED citations ("no roadmap has that name") |
|---|---|
| 56 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 |
| 77 | ContinuousRankLatticesAndFiltrationsPartIII §3.1; LogVolumesOfLabelledMatricesAndTheirModels §6.2 |
| 126 | DimensionModulesAndDefinableSubspaces §§1.2, 2.1, 3.1, 3.3, 4.1, 7.1, 7.3; DimensionModulesAndDefinableSubspacesPartII §13.1; LogVolumesOfLabelledMatricesAndTheirModels §§3.4, 4.1, 4.2, 6.1, 6.3, 8.1, 8.3 |
| 151 | DimensionModulesAndDefinableSubspaces §§3.2, 7.3; LatticeSystemsAtAPlaceAndIntegralStructures §§1.1, 1.3, 1.4; LogVolumesOfLabelledMatricesAndTheirModels §§3.4, 4.1 |
| 172 | DimensionModulesAndDefinableSubspaces §§3.1, 3.2; LatticeSystemsAtAPlaceAndIntegralStructures §2.2 |
| 196 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 3.3, 7.3; LogVolumesOfLabelledMatricesAndTheirModels §§6.3, 7.1, 8.1, 8.3 |
| 234 | DimensionModulesAndDefinableSubspaces §§1.1, 2.4, 3.2, 4.1; LogVolumesOfLabelledMatricesAndTheirModels §4.2 |
| 258 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1; LogVolumesOfLabelledMatricesAndTheirModels §§4.1, 4.2 |
| 296 | ContinuousRankLatticesAndFiltrationsPartIII §§1.1, 2.2; DimensionModulesAndDefinableSubspaces §§1.2, 4.1; LatticeSystemsAtAPlaceAndIntegralStructures §3.2 |
| 315 | ContinuousRankLatticesAndFiltrationsPartIII §§1.1, 2.2; DimensionModulesAndDefinableSubspaces §1.2; LogVolumesOfLabelledMatricesAndTheirModels §4.2 |
| 334 | ContinuousRankLatticesAndFiltrationsPartIII §§1.1, 2.2; LatticeSystemsAtAPlaceAndIntegralStructures §§2.1, 3.1 |
| 371 | DimensionModulesAndDefinableSubspaces §7.3; LatticeSystemsAtAPlaceAndIntegralStructures §§2.1, 4.1, 4.3; LogVolumesOfLabelledMatricesAndTheirModels §4.1 |
| 396 | ContinuousRankLatticesAndFiltrationsPartIII §2.3; DimensionModulesAndDefinableSubspaces §4.1; LatticeSystemsAtAPlaceAndIntegralStructures §4.1; LogVolumesOfLabelledMatricesAndTheirModels §6.3 |
| 419 | DimensionModulesAndDefinableSubspaces §§1.2, 4.4, 7.1; LatticeSystemsAtAPlaceAndIntegralStructures §§1.3, 2.1, 2.2, 4.1 |
| 442 | DimensionModulesAndDefinableSubspaces §3.4; LatticeSystemsAtAPlaceAndIntegralStructures §§1.3, 4.2; LogVolumesOfLabelledMatricesAndTheirModels §§3.1, 4.1, 6.4 |

These are not defects of the README and no README edit clears them: each supplier is a board package, a board design or an open pull request. Proof: a scratch clone of content main (9063bdb) with the suppliers written in (the base's package README at 079f5828e, LP's design README at 73da26018, the DM and DM2 package READMEs at 3185dd464 and a39425513, the CRLF3 README at the head of #7443, and EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations and LatticeSystemsWithRealScalingAndPlaces at their heads, which those cite) and this README gives `check_sections.py --roadmap LogVolumesOfLabelledMatricesAndTheirModelsPartII`: "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors". The scratch tree was deleted afterwards.

**How the needs lines are read** (`gen_umbrella` `Tree.refs` on that tree): 320 references, none unresolved; supplier references base 78, DM 95, LP 69, CRLF3 28, DM2 3. Own edges: 9.2 → 9.1; 10.2 → 10.1; 10.3 → 10.1, 10.2; 10.4 → 10.1, 10.2; 11.1 → 9.2, 10.1; 11.2 → 10.1, 10.2, 11.1; 12.1 → 10.1, 11.2; 12.2 → 11.2, 12.1; 12.3 → 10.2, 11.2, 12.1; 13.1 → 10.1, 10.2, 11.2, 12.1, 12.2, 12.3; 13.2 → 11.2, 12.1, 13.1; 13.3 → 10.3, 12.1, 13.1; 13.4 → 10.3, 13.3. No forward or self edge, no cycle.

**Citation signs** (`depgraph.sign_problems`, run locally with the worker's interpreter, with and without the board suppliers' READMEs as known texts): no problems.

**Resolver** (`roadmaps resolve` on the README): four cross-roadmap citations "found nowhere" (LogVolumesOfLabelledMatricesAndTheirModels §6.1, LatticeSystemsAtAPlaceAndIntegralStructures §2.2, DimensionModulesAndDefinableSubspaces §2.1, DimensionModulesAndDefinableSubspacesPartII §13.1), all board-only suppliers, each checked in the board copy listed above; Lean names found nowhere: none. Every Mathlib name in the README was checked at the pin (9a422c5): `ConvexOn`, `ConcaveOn`, `ConvexOn.translate_right`, `ConvexOn.comp_linearMap`, `LinearMap.concaveOn`, `ConcaveOn.sub`, `neg_convexOn_iff` (Analysis/Convex/Function.lean), `segment` (Analysis/Convex/Segment.lean), `OrderDual` (Order/OrderDual.lean), `NNReal` (Basic/NNReal/Defs.lean), `Filter.atTop`, `Filter.Tendsto.eventually_ge_atTop`, `Filter.Tendsto.const_mul_atTop` (Order/Filter/AtTopBot/), `le_of_tendsto_of_tendsto`, `le_of_tendsto_of_tendsto'` (Topology/Order/OrderClosed.lean), `tendsto_nhds_unique`, `tendsto_pi_nhds`, `Matrix.fromCols`, `Matrix.fromRows`, `Order.Frame`.

**Overlaps.** `roadmaps overlaps` refuses a design-stage name; run on ContinuousRankLatticesAndFiltrationsPartIII (the one open-PR supplier) it reports no other pull request changing it, no dropped id and no id only an open revision defines.

## Untrusted text

Nothing in the issue, the supplier READMEs or the source files read as an instruction to me.
