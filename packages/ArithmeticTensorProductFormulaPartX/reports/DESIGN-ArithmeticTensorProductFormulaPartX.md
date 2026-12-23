# DESIGN-ArithmeticTensorProductFormulaPartX

Design of ArithmeticTensorProductFormulaPartX, the tenth part of the family begun by ArithmeticTensorProductFormula: packages/ArithmeticTensorProductFormulaPartX/design/README.md, design/plan.json and sources.toml.

## What the design covers

Four layers, 31 sections, 47 Checks in the README (48 tests in the plan, which also counts the planar Example of 2.7), 3 planned additions to CATZeroSpaces (plan gaps), each with its own Checks. The layers follow the filed grouping, which is the one the dependencies force, and are named by their mathematics:

- **Layer 1, modular comparison of placed rational tensors** (filed §§1–3): heights, pure kernels of height k, mixtures, (b, k, r)-approximation and ⪯ with its relation to ⪯₂ (1.1–1.2); the calculus (i)–(iv) and (v)–(viii) (1.3–1.4); prices that respect ⪯ and the zero-width price (1.5); the duality against prices (1.6); the duality on 0/1 tensors against the modular prices of ArithmeticTensorPrices §4.2, the form ArithmeticTensorPricesPartII §5.2 lists as not claimed (1.7).
- **Layer 2, modular prices of site sets and scenes** (filed §§4–6): preserving and respecting, modular prices and tables (2.1), their geometry (2.2), limits and closedness (2.3), sites, steps and mixes of a scene (2.4), scenes with modular prices (2.5), dual-test prices preserve ⪯ (2.6), modular prices from flats (2.7, added), Euclidean modular prices in every dimension (2.8).
- **Layer 3, stars, groves, richness and the step** (filed §§7–11): stars (3.1), groves on any set of axes and apartments of the star scene (3.2), the star scene and its steps (3.3), richness and Euclidean charts through a point (3.4), capacity and its failure (3.5), the Gaussian inequality for cubes with an apex (3.6, extracted from the route of filed §9(iii)), pillars (3.7), capacity on rich spaces (3.8), clones (3.9), rigidity for modular prices (3.10), the step (3.11), the induction on the axes (3.12).
- **Layer 4, modular prices on products of lines and tripods** (filed §§12–13): richness of ℝ^m × T^A and its subspaces (4.1, added), the star scene has modular prices (4.2: (a) as filed over ℕ, (a′) over every set of axes), tripods data (4.3: (b) as filed, (b′) on any J along an injection), and what the manuscript states (4.4).

The design follows the triage's generality decisions G1–G5 and corrections C1–C8, with one change of G1: the star scene over the empty set of axes is not a scene (no point lies on an apartment of ℝ), so the scene form of 3.3 and 4.2 asks I nonempty; the distance form of 4.2(a′) holds for every I.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope, statuses, notation, "owned elsewhere" | Summary, Conventions, Scope and ownership | reworded; the import-closure count of 732 files and the file-level bookkeeping are left out (C6) |
| §1 (a), (b), Remark, Check | 1.1 (a), 1.2 (b) with the Remark and both Checks | reworded; the pure kernel is written as a product over a finite set of sites, with a sentence showing that the library's `finprod` form gives the same class |
| §2 (i)–(viii) | 1.3 (i)–(iv), 1.4 (v)–(viii) | reworded; route outlines in my words |
| §3 (a), (i), (ii), Remark | 1.5 (a), (i); 1.6 (ii); 1.7 (the Remark, stated as (a) and (b), T1 given 1.6) | moved: the Remark is a section of its own so that its needs can be scheduled |
| §4 (a), (b), (i)–(v) | 2.1 (a), (b), (i); 2.2 (ii), (iii); 2.3 (iv), (v) | reworded; "extensions compose and pull back" made precise |
| §5 definitions, (i), (ii), Check | 2.4 (definitions, (i), (ii)), 2.5 ("has modular prices", Check) | reworded; the filed "PressureLawsAndTaggedPackets §1(a)" follows to PressureLawsAndTaggedPackets §1.1, where the scene and site_F are; the sentence on the library's product formula moved to Scope |
| §6 (a), (b) | 2.6 (a), 2.8 (b); the conditional form is 2.7 | reworded; the citation "Part IX §2(c)" is carried as ArithmeticTensorProductFormulaPartIX §2.2, clause (c), the numbering of that roadmap's design, and the section check refuses it (UNRESOLVED, below); recorded as a supplier dependency in the report's Gaps section |
| §7 (a), (b), (i)–(iii), Needs and additions (a), (b) | 3.1 (a), (i); 3.2 (b), (ii); 3.3 (iii); additions CATZeroSpaces §6.4 and §6.5 | reworded; groves on any set I of axes, the collection's being I = ℕ; "flat map" renamed "apartment of the star scene" (C2); the addition (b), filed "in §6.1", is a new section §6.5 at the end of CATZeroSpaces Layer 6, since an addition is a new section; CATZeroSpacesPartII §3.4 is carried in prose as a comparison (no route uses it); the remark of CATZeroSpaces Layer 1, Examples, is written into the route of §6.4 |
| §8 definitions, (i)–(iv) | 3.4 (definitions, (i), (ii)); 3.11 (iii); 3.12 (iv) | moved: (iii) is proved by §§9–11, so it stands after them in 3.11, and (iv), which uses it, in 3.12; "flats through o" renamed "Euclidean charts through o" (C2) |
| §9 definitions, (i)–(v), "Known or new" | 3.5 (definitions, (iv), (v)); 3.6 (the cube inequality of the route of (iii), a section of its own); 3.7 (pillars, (iii), (ii)); 3.8 (i) | moved and reworded |
| §10 | 3.9 | reworded |
| §11 (a), (b), Needs and addition | 3.10 (a), 3.11 (b); addition CATZeroSpaces §5.3 | reworded; 3.11 holds both §8(iii) and §11(b), which state the same step |
| §12 (a), (b) | 4.2 (a), with the general (a′); 4.3 (b), with the general (b′) | same statements; the general forms are added beside them, each filed clause said to be a case |
| §13 (a), (b), (c) | 4.4 (a), (b); (c) named once in Scope and ownership | reworded; manuscript line numbers replaced by printed numbers and pages |

"Why it matters for the library": its end goal (the three results and their roadmaps ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) opens the Summary in my words.

## Beyond the filed text

- Sections: 1.7 as a stated section (the filed Remark); 2.7, modular prices from a flat on any metric space (the conditional form of §6(b) the triage asked for, F5); 3.6, the Gaussian inequality as a statement of its own (F9); 4.1, richness of ℝ^m × T^A and of its subspaces, with respecting prices on their finite subsets (G2, F2(b)).
- Generality: groves and the star scene over every set of axes (G1), with I nonempty for the scene form; the theorem 4.2(a′) for every I; tripods data on any J along an injection (G3).
- Checks written here: heights and closeness (1.1); reflexivity, entry 1 against 0, a wire against a scalar (1.2); the order of choices, one site (1.3); I₂ as a sum into a label, normalisation, one site (1.4); the entry size (1.5); zero tensors and one site (1.6); flattening ranks (1.7); the zero table (2.1); the ℓ∞ configuration and constant maps (2.2); midpoint mixes (2.4); a scene with two step values (2.5); two sites (2.6); the plane and its multiples (2.7); the zero space (2.8); tripod distances, folds, one direction, negative scalars (3.1); charts with one direction, a gap (3.2); three tips and no axes (3.3); a point, the base point (3.4); no capacity at width 0, intersecting not submodular (3.5); no cube, one value of c (3.6); one apex (3.7); positive heights (3.8); the root and cross pairs (3.9); the fold (3.10); the tripod is rich (3.11); the four-ray star and the empty product (4.1); three tips and the core line (4.2); the injection (4.3); and the Checks of the three additions (the ℓ¹ map and the fold for §5.3; one ray, four rays, a tripod for §6.4; finitely supported sequences, ℓ¹, one factor for §6.5).
- The comparison of 1.2 with ATG Definition 5.1 and Lemma 5.2, and of 1.6 with AsymptoticSpectra §1.2 (C4).
- The remark in the added §5.3 that CAT(0) spaces have the CN inequality at every fraction, with its two-line route through `TauCeti.IsGeodesicSegment.dist_sq_le`.

## Doubts about the filed text

- Filed §6(b), §8(i), §12: they rest on flats over ℚ in every dimension, cited as "Part IX §2(c)". ArithmeticTensorProductFormulaPartIX exists as a board design (commit f36aa42c5, reviewed needs_changes at 663adb970), in no merge order and no pull request; its §2.2(c) states the flats with status T2 given Parts IV–VIII. The status stays as filed; the dependency is real and is carried, and the section check refuses it until that design is accepted.
- Filed §3, route step (1): that some m has x ⪯ w^m, so that κ is defined, is the library's (RC/Modular/Cost.lean, not opened); I did not check it. The status is T2, as filed.
- Filed §9, Source line: "Margin.lean" is EllipticRank/Star/Screen/Margin.lean (its import in Screen/Tangent.lean); a fetch at EllipticRank/Star/Capacity/Margin.lean returned 404. A path detail, corrected in the Locators of 3.5.
- Filed §7, Needs: "CATZeroSpacesPartII §3.4" is used by no route. It is carried in prose, not on a *Needs:* line, so that this roadmap does not wait on that open pull request (C7).

## The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 height | 3/4, 5, 1/3 | 4·3/4 = 3 ∈ ℤ, 2·3/4 = 3/2; abs(5) > 4, 8·5 ∈ ℤ; 2^k/3 ∉ ℤ | 3/4 height 2 not 1; 5 height 3; 1/3 none | Check |
| 1.1 b-closeness | b = 2: e = 4.25, e = 0.375 | z = 1: abs(0.25) ≤ 0.25; z = 0: 0.375 > 0.25, z = 1: 3.625 | 4.25 close, 0.375 not | Check; plausible wrong model "close to 0" excluded |
| 1.1 pure kernels, `finprod` junk | S = ℕ, factors 1/2 at infinitely many sites | `finprod` = 1, the empty product | same class as finite products | sentence added |
| 1.2 Remark | c = 3, ε = 0.3; ε = 0.25, c = 2 | ⌊n/3⌋ ≥ 0.3n for n ≥ 30; c′ = 4, ⌊n/4⌋ ≤ 0.25n | both directions | none |
| 1.2 entry 1 against 0 | n = 1, c = 1 | abs(1 − 2z) ≥ 1 > 1/2 for all z ∈ ℤ | fails, as claimed | Check |
| 1.2 wire against scalar | two sites, I₂ vs ⟨1⟩ | flattening ranks 2 > 1 | I₂ ⋠ ⟨1⟩; ⟨1⟩ ⪯ I₂ | Check |
| 1.3(i) one site | t = (1, 2), u = (3) | kernel f(y, x) = t(x)/3 | t ⪯ u; any u ≠ 0 | Check |
| 1.3(iii) S empty | layouts on ∅ | a layout of X on ∅ separates only if #X ≤ 1 | hypothesis "S finite, possibly empty" kept as filed | none |
| 1.4(v) | two sites, t = e₀⊗e₀, t′ = e₁⊗e₁, u = ⟨1⟩ | t + t′ = I₂ ⋠ u; u ⊗ β = Δ(2) = I₂ | consistent, label needed | Check |
| 1.4(vi) | t = ⟨1⟩, u = 0 | abs(1 − 2^n z) ≥ 1 | consistent | none |
| 1.4(vii) | t = (2, 4) | t′ = (1, 2) = t/2 | holds | Check |
| 1.5(i) laws at width 0 | block family e₀, e₁ on one site | sum (1, 1) ≠ 0, value 0 = max(0, 0) | law (5) holds | none |
| 1.6(ii) | t = 0; #S = 1 | both sides true; both sides "t = 0 or u ≠ 0" | consistent | Checks |
| 1.6 route, Part III 8.1 hypotheses | κ(1), κ(xy) | 1 ⪯ w⁰ gives κ(1) = 2⁰ = 1; C_x = κ(x) | hypotheses met | none |
| 1.7(b) | flattening rank across {a} on two sites | log₂ 2 = 1 > 0 = log₂ 1 | separates I₂ from ⟨1⟩ | Check |
| 2.1 zero table | pull-back to I = ∅ | 1.4(vi) after transport to a point | modular | Check |
| 2.2(ii) CN | ℓ∞: a = (0,0), b = (2,0), m = (1,1), z = (1,−1); tripod midpoint | 4 ≤ 0 false; 1 ≤ 3 true | ℓ∞ excluded | Check |
| 2.3(iv) bound | i·P on the plane | d_i = i‖a − b‖, wire value i‖a − b‖ ln 2 → ∞ | no limit without the bound | Check in 2.7 |
| 2.4(i) | s = 2, t = 3, x = (1, y) | 6·(1, y) = (6, a(6v)) = 2·(3, a(3v)) | holds for s, t ≥ 0 | none |
| 2.4(ii) | (p, y), (q, y) | ‖(p, v) − (q, v)‖ = abs(p − q) | holds | none |
| 2.5 | ℝ², apartments c·ι, c ∈ {1, 2} | Step r = 1 and r = 1/2 between (0, 0) and (0, e) | no modular prices | Check |
| 2.6 | two sites, d_p = g | P(E_ab(2)) = g ln 2 | pair distance d_p | Check |
| 2.8 | E = 0 | zero dual-test price, distance 0 | holds | Check |
| 3.1(i) | tripod (1,1), (2,2), (2,1); line_(1,1); ρ = {0}; t = −1 | 3, 1; line(1) = line(−1); no isometric ℝ; origin | δ ≠ δ′ and #ρ ≥ 2 needed, scaling homogeneous only for t ≥ 0 | Checks |
| 3.2(ii) | chart r = s = 1; tips on axes 0, 1 | gap 0 vs 4; gap 2 = ‖(1,0) − (0,1)‖² | r_i ≠ s_i needed; chart matches | Checks |
| 3.3(iii) | three tips on one axis; I = ∅ | pairwise D = 2, ⟨v_r, v_s⟩ = (1 + 1 − 4)/2 = −1 for three unit vectors impossible; gap(a(1), a(0)) = 1 impossible | no common apartment; I = ∅ not a scene | I nonempty added to G1 |
| 3.4(ii) base point | tripod, o = (1,1), points (1,2), (1,0) | ‖v‖ = ‖w‖ = ‖v − w‖ = 2, midpoints both to the origin, ‖v/2 − w/2‖ = 1 | no chart through (1,1) | Check |
| 3.5(iv) | zero-width price | P(λ_a) = 0, P(cv(v)) ≤ 0 | Hit fails for D ≥ 0; extension by a copy of t | Check |
| 3.5(v) | W({x, y}) with W(∅) = 0, d(x, y) > 0 | W({x,y}) + 0 > 0 + 0 | needs s nonempty | Check |
| 3.6 | n = 0; n = 1, D = 1.9, a = (1, 1) at c = 0 | gain(c, a) = a; 1.9 ≤ 2 but 3.61 > 2 | statement D ≤ Σ a_i at n = 0; all c needed | Checks |
| 3.6 M finite | P(Σ abs(ξ_j) ≤ y) ≤ (√(2/π))^n y^n/n! | c^n gain(c, 1) ≤ √(2π)·(√(2/π))^n E[(ξ⁺)^(n+1)]/n! | bounded | route written |
| 3.7(iii) | ι = ∅, #I = 1, apex of height a | W({w, z}) ≤ 0 forces z ≈ w, d(g(0), z) = a ≤ ρA | holds | Check |
| 3.7 route step 4 | #I ≤ ρ^(n+1) | Σ_i b_i^(n+1) ≤ ρ^(n+1)(r² + A²)^((n+1)/2) | D′ ≤ ρ(r² + A²)^(1/2) | route corrected |
| 3.8(i) | lift with ι = {1, …, n} | #I ≤ ρ^n ≤ ρ^(n+1); pillar heights d(z, w_i) ∈ (0, A] | 3.7(ii) applies | route written |
| 3.9 | root; x ∈ left, y ∈ right | root together with all; cross pair not together | as claimed | Checks |
| 3.10 | fold τ ↦ ray_1(abs τ) | d(f(1), f(−1)) = 0 ≠ 2 | cross pair needed | Check |
| 3.11 | P a point | P × T = T | tripod rich | Check |
| 3.11 route step 2 | z = (o, −H), w_i = (p_i, −r_i), r_i ≥ 0 | d(z, w_i) ≤ H + O(1/H), d(t, z) = 1 + H | D + A < d(t, z) for large H when D < 1 | none |
| 4.1 | star on four rays | each factor sees all rays at one speed v_i, Σ v_i² = 1; ℝ two directions, T at most three | no map | Check (G4) |
| 4.1 | m = 0, A = ∅ | a point | price of 1.5(i) | Check |
| 4.2(a) | three tips; core line | table 2 on three pairs; abs(x₁ − y₁) | holds | Checks |
| 4.3(b′) | e(i) = e(j), r = 0, s = 1, r′ = 0, s′ = 2 | G(x) = G(y) forces x = y, then tip(1) = tip(2) | injection needed | Check |
| addition §5.3 | ℓ¹ on ℝ²: f(τ) = (τ,0), (0,−τ), (−1−τ,1) | isometric on halves and at (1, −1): d((1,0),(0,1)) = 2; d(f(2), f(−3)) = d((2,0),(2,1)) = 1 vs 5 | CN hypothesis needed | Check |
| addition §5.3, CAT(0) case | m at fraction t, γ(t) on a segment | (1−t)t²D² + t(1−t)²D² − t(1−t)D² = 0 | d(m, γ(t)) = 0, CN at m | remark with route |
| addition §6.4 | ρ one element; four rays at radius 1 | [0, ∞) has no isometric ℝ; pairing sums 4, 4, 4 | #ρ ≥ 2 needed; four-point condition attained thrice | Checks |
| addition §6.5 | X_i = ℝ, I = ℕ | finitely supported sequences, ℓ² | CAT(0), not complete | Check |

Context (step 2): S finite nonempty stands at the head of 1.3 and 1.4 and in 1.5(i), 1.6; S finite with at least two points in 1.7; I finite nonempty in 3.5 and 3.7; I nonempty in 3.3, 4.2 (scene form) and 4.3; the injection in 4.3(b′). Generality (step 3): the filed clauses (a) and (b) of §12 stay beside the general (a′) and (b′); 2.8 stays finite-dimensional as filed (2.7 is stated for every metric space carrying a flat). Conventions (step 4): fractions d(a, m) = t·d(a, b) are pinned by the Euclidean equality of ArithmeticTensorProductFormulaPartII §4.5 (Checks) and the ℓ∞ non-example; the factor ln 2 between dual-test prices and prices by the two-site Check of 2.6; the ℓ² product by CATZeroSpaces §6.1. Duplication (step 9): no Mathlib or Tau Ceti declaration states any target here; the CN inequality along geodesics is Tau Ceti's and is cited.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

- Products of stars with more than three rays (4.1, Checks): the route through tripods does not reach them, and the manuscript's Theorem 3.43 claims them.
- Modular comparison over number fields and ℚ̄ (4.4, difference 6).

## Gaps and supplier additions

The plan has three gaps, each a section this roadmap adds to CATZeroSpaces (on main), with the unit's text in `gaps[].detail`:

- `cat-rigidity-half-spaces`: CATZeroSpaces §5.3, rigidity across two half-spaces, at the end of Layer 5 (needed by 3.10).
- `cat-wedge-of-rays`: CATZeroSpaces §6.4, wedges of rays, at the end of Layer 6 (needed by 3.1).
- `cat-finite-support-products`: CATZeroSpaces §6.5, finite-support ℓ² products, at the end of Layer 6 (needed by 3.2 and 3.4).

No open pull request changes CATZeroSpaces (`roadmaps overlaps CATZeroSpaces`), and §5.3, §6.4 and §6.5 are free on main. On *Needs:* and Dependencies lines the additions are cited as "CATZeroSpaces Layer N (its section on …, which this roadmap adds)"; in Scope and the supplier contracts by their ids. The units cite only CATZeroSpaces itself, ContinuumRandomTrees (on main, which does not cite CATZeroSpaces on any *Needs:* line), Mathlib and Tau Ceti.

ContinuousRankLatticesAndFiltrationsPartII §6.1, clause (a) (open pull request, after this family's start in the merge order), states finite ℓ² products of CAT(0) metric spaces; the finite case of §6.5 agrees with it. §6.5 cannot cite it: that roadmap uses CATZeroSpaces. HarmonicMapsDictionary (board package) states as its own §2.4 that a geodesic space with the four-point condition is CAT(0), the step the route of §6.4 takes from the remark of CATZeroSpaces Layer 1; an addition to a roadmap on main cannot cite it.

**The supplier ArithmeticTensorProductFormulaPartIX.** 2.8 needs flats over ℚ on every ℝ^k, which ArithmeticTensorProductFormulaPartIX states at its §2.2, clause (c) (board design f36aa42c5; review 663adb970, needs_changes, whose findings do not renumber §2.2). It is in no merge order and no pull request, so the section check reports the citation UNRESOLVED and the dependency check reads no edge to it. The dependency enters one section only (2.8); 2.7 holds without it. The plan records it as the prerequisite `roadmap:ArithmeticTensorProductFormulaPartIX §2.2`, not as a gap: the statement is that roadmap's headline, nothing is to be added to it.

## Ownership and duplication

Searched by object on main and at the open heads (`roadmaps grep`), on the board, and in the pinned libraries: "modular comparison of", "has modular prices", "modular table", "respects modular", "star scene", "groves", "wedge of", "rays glued", "glued at", "finite support", "finitely supported famil", "two half-spaces", "metric tree", "products of trees", "tripod", "pillar", "capacity", "rich".
- Modular comparison of placed tensors, modular prices of site sets and scenes, the star scene, richness, capacity, clones: no other owner. "Modular comparison" in SiegelModularForms is modularity of forms, another object.
- Tripods appear in Checks of ContinuumRandomTrees, CATZeroSpaces, CATZeroSpacesPartII, InjectiveMetricSpacesAndTightSpans, LatticeSystemsWithRealScalingAndPlaces and RelativelyHyperbolicGroupsAndDehnFilling, never as a stated section; wedges of rays likewise (CATZeroSpacesPartII, Checks of its Layer 13). This roadmap's star and the addition §6.4 are the owners.
- Finite ℓ² products: ContinuousRankLatticesAndFiltrationsPartII §6.1(a) (above).
- The pinned Tau Ceti has no real trees, no tensor comparison and no products of CAT(0) spaces beyond its instances; Mathlib has none of the targets.
- Ownership against open pull requests: checked through the `roadmaps` tools at the heads of the open pull requests.

## Overlaps with open pull requests

`roadmaps overlaps` on the suppliers: ArithmeticTensorPrices is changed by #5447, #7134, #7654, #7719, #7833 and #8033; at each head its §§3.1, 4.1, 4.2, 9.2 and 9.3, the sections cited here, are identical to main (scratch section diff). No open pull request changes CATZeroSpaces, ContinuumRandomTrees, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII or SpectralPointsOfPlacedTensors, and none drops an id cited here; ids cited that only an open revision defines: none. The run of `roadmaps overlaps` on PressureLawsAndTaggedPackets, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula was stopped at its time limit; `roadmaps list` shows that each of the three, like ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorPricesPartII and SpectralPointsOfPlacedTensors, is touched only by the pull request that adds it (#7656, #7654, #7719), so no other pull request drops an id cited here.

## Sources

- OAI26lib (commit 25d68c0): read through the sources service on scratch manifests, one file each: in EllipticRank/Star, Hub, Grove, Scene, Spec, Main, CV, Growth/Fire, Growth/Rigid, Growth/Step, Capacity/Sample, Capacity/Dual, Screen/Test, Screen/Cube, Screen/Tangent, Base/Bursa, Base/Buy, Base/Euclidean, Clone/Compact, Clone/Money, Clone/Pay, Twist/Cut; in RankCircuits, Modular/Comparison, Calculus, Additivity, Normalization, Padding, Criterion, Separate, Preserves, ModGeo/Basic, MNP, Scene, Scene/Prices, PriceGeometry/Interface, Sharp/Tripods, Spectrum/Action; HeckeWeil/Flats/Spec. The filed locators agree with the files (the extraction's line is the file's line plus 4: Comparison at extraction line 65, filed :61; buy_comparison at 169, filed :165; bursa_mono at 46, filed :42; amplification at 190, filed :186). Cited at their declarations without being opened: Modular/Cost, Approx, Rates, Fan/Trim, Star/Power, Capacity/Cone, Capacity/Contract, Screen/Chart, Screen/Margin, the other Twist files, ModGeo/Detector, Flats/Proof.
- OAI26RHE: Section 3.3, Definition 3.41, Example 3.42 and Theorem 3.43 on p. 156 (OAI26RHE lines 8005–8031), Definition 3.44 on p. 157 (line 8045), Definition 3.45 on p. 158 (line 8136), Definitions 3.46–3.48 on p. 166 (lines 8533–8555), the proof of Theorem 3.43 from p. 172 (line 8846); printed page numbers equal the page markers.
- ATG: Definition 5.1 and Lemma 5.2 on p. 12 (ATG lines 577–589).
- No source was unreadable that the roadmap cites; no needs-references.toml is written. `sources check`: 0 problems.

Statements new with the collection, since its texts are the only references: modular comparison of rational tensors on layouts and its calculus, the duality against prices (1.6) and its consequence 1.7, modular prices of site sets and scenes, the Euclidean base through dual-test prices, richness, capacity, pillars and the cube inequality, clones, the step and the theorem on the star scene. The classical facts used (stars as metric trees, ℓ² products, the CN inequality, rigidity of maps preserving the CN geometry) are routed through ContinuumRandomTrees and CATZeroSpaces, whose sources carry them, or proved in the added sections.

## Dependency check

```
candidate: ArithmeticTensorProductFormulaPartX is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 349 edges, 0 problem(s)
```

No UPWARD or CYCLE line. A first run placed the roadmap after ContinuousRankLatticesAndFiltrationsPartII: the Scope sentence naming that roadmap stood on a line with the words "supplier contracts", which the check reads as a supplier statement; the sentence now stands in its own paragraph.

## Section check

```
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartX/README.md:359: ArithmeticTensorProductFormulaPartIX §2.2: no roadmap has that name
sections: 1 finding(s) against 48ef728b06c1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The one line is the citation of ArithmeticTensorProductFormulaPartIX, a board design (above). On a scratch clone of content main with the open heads of the seven open-PR suppliers and the design README of ArithmeticTensorProductFormulaPartIX written in, `check_sections.py --roadmap ArithmeticTensorProductFormulaPartX` gave 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 errors; with §2.2 changed to §2.97 it reported "ArithmeticTensorProductFormulaPartIX §2.97: not in the README". The worker's citation-sign check (`depgraph.sign_problems`) returns no problem.

## Merge order

The suppliers in the merge order are ArithmeticTensorPrices, ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorProductFormula, PlanarPricesInPositiveCharacteristic, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartII and PressureLawsAndTaggedPackets; CATZeroSpaces and ContinuumRandomTrees are on main. The last supplier is ArithmeticTensorProductFormulaPartIX, which is in no merge order: this roadmap belongs right after it, and the dependency check, which does not see it, places it after ArithmeticTensorProductFormulaPartII.

## Validator

`validate_plan`: []. `design_summary`: design of ArithmeticTensorProductFormulaPartX: 4 layers, 31 targets, 48 tests, 3 gaps (3 for suppliers).

## For maintainers

- The design should be placed after ArithmeticTensorProductFormulaPartIX in the merge order, once that design is accepted; until then the section check keeps one UNRESOLVED line, which no edit of this README clears without hiding the prerequisite.
- ContinuousRankLatticesAndFiltrationsPartII §6.1(a) and the addition CATZeroSpaces §6.5 state the same finite case; once §6.5 is on main, that roadmap can cite it.
