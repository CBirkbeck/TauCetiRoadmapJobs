# Design report: RestrictionToSynchronizedIntervalsPartVI

The design is `packages/RestrictionToSynchronizedIntervalsPartVI/design/README.md` (680 lines), with `design/plan.json` (18 targets, no gaps) and `sources.toml` (three sources, `cited_for` updated to the README's ids). It follows the triage brief (`target.md`, verdict `part-ii`, Base RestrictionToSynchronizedIntervals) and its conventions C1–C8, with G1 and G2.

## What the design covers

- **Layer 1, branch, vertical and local actions keep the slot bindings (1.1–1.11).** These are the filed §§1–11, with minor id = filed number (C1) and every clause letter kept:
  - graph defects and relation maps, and stability of K₂(U) under cheap branch actions that fly canonically (1.1);
  - double-bar shadows (1.2);
  - the winding map and its vanishing (1.3);
  - units and lifts modulo N, with the new general clause 1.4(a′) (G2) (1.4);
  - peeling (1.5);
  - winding down and the global branch action (1.6);
  - counting maps (1.7);
  - interpolation trees and the tree bound (1.8);
  - cleared actions and approximation at p (1.9);
  - the flight calculus on hot slots (1.10);
  - the sky and local covariance (1.11).
- **Layer 2, saturation, spreads, joints, lenses and power costs (2.12–2.17).** These are the filed §§12–17.
- **Comparison.** Filed §18 is the closing section "Comparison with the manuscripts".
- **G1 (C3).** Every clause that names fly₂ is stated for an arbitrary air α of z with AirPage(α), a standing hypothesis of the Conventions. The family's form, at the air air(z) that the library fixes by choice, is stated as the instance (Conventions, 1.1). Part VII's citations use that instance.
- **Headlines of the part** (none is a family headline): 1.9(d), 1.11(d), 2.15(e) and 2.16(d), with 2.17(b) the wind gap. The Summary states the first four with their hypotheses.
- **Formal statements.** The README's Conventions plan a companion Lean file with 1.4(a) and 1.4(a′) only (C8). No other statement can be stated at the pins. No Lean file is a deliverable of this lane, and no Lean command was run. Every Mathlib name was read in its file at the pin (list below).

## Suppliers and citation forms

| Supplier | State | Form in the README | Ids used |
| --- | --- | --- | --- |
| RestrictionSpacesOfStations | open PR (head cbeab32), ORDER 624 | signed `§` | §§1.1, 1.4–1.7, 2.8–2.10, 3.11, 5.17, 5.18 |
| RestrictionSpacesOfStationsPartII | open PR (head c369113), ORDER 634 | signed | §§1.1, 1.2, 1.4, 1.6, 2.7, 3.8–3.16, 5.19, 5.20 |
| RestrictionSpacesOfStationsPartIII | open PR (head cd41dea), ORDER 635 | signed | §§1.2, 1.3, 1.4, 1.6, 2.10, 2.12 |
| PressureLawsAndTaggedPacketsPartIII | open PR (head 2c122f3), ORDER 559 | signed | §3.6 |
| HyperfiniteLengthCategories I–III | accepted board designs (commits fb1bb0e0c, 18aea6d56, 9c06a14ee), in ORDER, no PR | bare (name before every id) | I 2.5; II 1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13, 5.14; III 2.6–2.8, 2.22, 3.9, 3.12–3.14 |
| RestrictionToSynchronizedIntervals, Parts III, IV, V | triaged targets only (no design, not in ORDER, no PR) | bare, at the ids their triage briefs fix (minor id = filed number) | I 4.11; III 1.2; IV 3.7; V 1.4, 2.6–2.10 |

- I checked every bare id with a scratch script: 220 citations, all present among the HLC design headings or the siblings' recommended schemes. Every signed id exists at its supplier's PR head.
- The family's filed references map as follows:
  - HLC-II §n → HyperfiniteLengthCategoriesPartII L.n, and HLC-III §n → HyperfiniteLengthCategoriesPartIII L.n (their Conventions tables);
  - HLC-I §5 → HyperfiniteLengthCategories 2.5;
  - RSS, RSS-II and RSS-III §n → section L.n (their Conventions tables);
  - PL-III §6(c) → PressureLawsAndTaggedPacketsPartIII §3.6(c);
  - Part I §11 → 4.11, Part III §2 → 1.2, Part IV §7 → 3.7, Part V §4 → 1.4 and §§6–10 → 2.6–2.10 (the sibling triage briefs' C1).

  These are rewordings of the filed citations, not re-pointings.
- **Merge order.** The dependency check placed the candidate after RestrictionSpacesOfStationsPartIII, because it cannot see board-only suppliers. The intake should insert this roadmap after RestrictionToSynchronizedIntervals and its Parts III, IV and V once their designs are accepted. If those designs adopt other ids, these citations follow them (triage C5).

## Gate outputs

Dependency direction (`gate --candidate … --only RestrictionToSynchronizedIntervalsPartVI`):

    candidate: RestrictionToSynchronizedIntervalsPartVI is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
    depcheck: 168 roadmaps, 953 edges, 0 problem(s)

No UPWARD or CYCLE line. The counts are global and moved between runs: the same file gave between 166 and 169 roadmaps and between 947 and 957 edges as the open-PR index refreshed. Every run reported 0 problems and the same placement.

Section needs (`gate --sections …`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against 39a1bd7a82ef (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Control probe.** A scratch copy with a bogus `RestrictionSpacesOfStationsPartIII §9.99` on the 1.1 Needs line gave `UNRESOLVED: … RestrictionSpacesOfStationsPartIII §9.99: not in the README` (1 finding). So the signed citations are actually read. All four signed suppliers are listed in the "read against the head" line.
- **Other scans.**
  - `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere. Names outside TauCetiRoadmap are not checked on this host, so I checked the Mathlib names in their files.
  - The worker's scans `scan_process_residue`, `scan_private_paths`, `scan_latex`, `scan_pr_numbers`, `scan_long_fences`, `scan_tex_residue`, `scan_layer_ids` and `scan_target_ids`: all empty.
  - No never-cite name occurs in the README.

**Mathlib names, read at the pin.** Each is given with its file:
- `Finite.exists_ne_map_eq_of_infinite` (Data/Fintype/Pigeonhole.lean:75)
- `exists_max_ideal_of_mem_nonunits` (RingTheory/Ideal/Nonunits.lean:59)
- `isArtinian_of_finite` (RingTheory/Artinian/Module.lean:116, a lemma, not an instance)
- the instance `Finite (MaximalSpectrum R)` for `[IsArtinianRing R]` (RingTheory/Artinian/Module.lean:516)
- `Ideal.IsMaximal.coprime_of_ne` (RingTheory/Ideal/Maximal.lean:75)
- `Ideal.isCoprime_iff_sup_eq` (RingTheory/Ideal/Operations.lean:726)
- `Ideal.quotientInfToPiQuotient_surj` (RingTheory/Ideal/Quotient/Operations.lean:221)
- `Ideal.finiteQuotientOfFreeOfNeBot` (LinearAlgebra/FreeModule/IdealQuotient.lean:45; assumes `Module.Free ℤ S`, `Module.Finite ℤ S` and I ≠ ⊥)
- `NumberField.Embeddings.card` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61; `Fintype.card (K →+* A) = finrank ℚ K` for A algebraically closed of characteristic 0)
- `NumberField.house` (NumberTheory/NumberField/House.lean)

Mathlib has no statement of sums of two units in semilocal rings. The one hit for "two units", `Int.isUnit_add_isUnit_eq_isUnit_add_isUnit`, is about ℤ. Tau Ceti's hit, in Data/ZMod/Divisibility.lean, is unrelated.

## Ownership against open work

- **Search.** I searched by object with `roadmaps grep` over main and the 547 open roadmap pull requests at their heads, for "sum of two units", "suffix saturation", "interpolation tree", "knot₂", "slot binding", "glaze", "wind₂", "count₂" and "semilocal".
  - "glaze" occurs only as a file name in RestrictionSpacesOfStations' locators (RC/Glaze/Guard.lean).
  - "semilocal" occurs only as semilocal simple connectivity in BelyiMaps.
  - "sum of two units" occurs only inside a route of HodgeTateLatticesAndLubinTateLogarithms (README line 721), for one ring, and at the same place in the bulk PR #3027.
- **Owner.** This roadmap owns 1.4(a′). It is the general form of the filed 1.4(a), and no supplier or roadmap on main states it. The triage's board-wide search, by file and by object, found no other owner of any object of 1.1–2.17. The overlaps tool reports no open PR for this roadmap.
- **Supplier records.** Two clauses repeat facts that suppliers record in other forms, and the Scope says so:
  - 2.13(b), the zero cut, is computed in the Checks of RestrictionSpacesOfStationsPartIII §2.10;
  - 1.10(a)'s changeY(m, m) = id is HotPage (12).

  Both are kept because the family cites them here (Part VII cites §13(b)).
- **Lean names.** No declaration of a roadmap I can read is named in the README, and the planned Lean file declares only the two ring-theoretic statements.

## Adversarial mathematics pass

The computations were written in pure Python (scratch `adv/`: `units.py`, `bars.py`, `bars2.py`, `tilt.py`, `crop.py`, `tree.py`); all of them pass. "Classical model" means finite abelian 2-groups with ρ_t multiplication by 2^t, dim the length log₂|·| and D(U, V) = dim U − dim(U ∩ V). RestrictionSpacesOfStations' own Checks use this model for free bars.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: sign of defect(f, x, y) | X = Y = Z = ℤ/3, f = x = y = id | (1, 1): y(v) − f(x(u)) = 0, so it lies in the kernel; with + it would be 2 ≠ 0 | sign pinned | witness in Conventions |
| 1.1(a) kernel and image | f = id, x = y = id; x = 0; x injective | kernel = diagonal; codim formula: 0 = 0 at x = 0; dim U = dim x(U) when injective | holds | Check |
| 1.1(c) | x = y = 0 (0 is a width, RSS II §1.1(c)) | restrict(U, 0) has dim mass(U)·res 0 = 0, so the image is ⊥, while dim restrict(U, μ_s) = mass(U)·res μ_s > 0 | the wide-y hypothesis is needed | non-example Check |
| 1.1(d) dimension count | symbolic | dim T₂ − dim red₂(…) = 2B(dim T − dim(T ⊓ ker)) = 2B·mass(U)·res μ_s = dim K₂(U) (free 2B, mass mass(U)res μ_s) | consistent | none |
| 1.1(d) at A = 0, A = 1 | A = 0: fly₂(atPrime 0) = 0 by AirPage (3); A = 1: AirPage (2) gives id | images ⊥ and K₂(U) | holds | Check (A = 0) |
| 1.2 | P = 1, x′ = x, y′ = y | MM ≤ MM; ver₂(s, p, 1) = id by Part V 2.9 | consistent; no informative Check, so none written | none |
| 1.3(a) route | shapes canon 0 ≤ sep 1, shifts 0 ≤ 0 (FlightPage (7)); (9), (4), (11) | target mode twist(sep, sepBill) carried to canon | holds | none |
| 1.3(b) | e = 0; e + e′ | powMat(p, 0) = 1, ver₂(1) = id; powMat additive (RSS II §1.2(c)) | wind₂(0) = id, not 0 | witness in Conventions |
| 1.3(c) | e = 0 | hypothesis bar² ≤ 0 fails; wind₂(0 + 0) = id ≠ 0 (dim Y₂ = 2B·unit·res μ_s) | hypothesis needed | Check |
| 1.3(c) inequality chain | s.b, s.t ≤ slotCap; 1 ≺_v(basic) bar | fare − s.t log p − bar s.b ≥ bar² − slotCap(log p + bar) ≥ bar²/2 > 0 | holds | inequality written out |
| 1.3(d) | k with bar³ ≤ k ≤ bar³ + 1, log p ≥ 1/2, bar ≥ 2 | fare(p, kn) = k·log p ≥ bar³/2 ≥ bar² (needs bar ≥ 2: bar³/2 ≥ bar² ⟺ bar ≥ 2) | holds | none |
| 1.4(a) | ℤ/N, 1 ≤ N < 80 | every element a sum of two units exactly for odd N (0 mismatches); ℤ/4: units {1, 3}, sums {0, 2}; zero ring: 0 = 0 + 0 | holds; 2 must be a unit | Checks |
| 1.4(a) route | ℤ/45, all 45 residues | u = 2(a − 1)^(j−i) − 1 and a − u units in every case; a = 1: u = −1 = 44, a − u = 2 | holds | Check |
| 1.4(a′) (G2) | 𝔽₄; ℤ/3 × ℤ/5 × ℤ/9; 𝔽₃[X]; 𝔽₂; R = 0 | 𝔽₄: 0 = 1 + 1, 1 = ω + ω², ω = 1 + ω² (2 = 0, so (a) does not apply); the product: all 675 elements; 𝔽₃[X]: X not a sum of two constants; 𝔽₂: 1 + 1 = 0; R = 0: no maximal ideal, 0 = 0 + 0 | finiteness and the 𝔽₂ exclusion are both needed; (a′) strictly generalises (a) | new clause, Checks |
| 1.4(b) | K = ℚ, kit (1), cost 0, N = 10, a = 37 mod 10 | b = 7, logHouse 7 = log 7 ≤ log 10 | holds | Check |
| 1.4(b) bound ≥ 0 | N = 1 | r_τ = 0, b = 0, logHouse 0 = 0 ≤ log n_K + C₀ + 0 | holds (n_K ≥ 1, C₀ ≥ 0) | none |
| 1.4(c) | N = p^(i+j) | logHouse(a) ≤ log n_K + C₀ + (i + j)log p; x − a ∈ p^(i+j)O_K | holds | none |
| 1.5(a) row-sum bound | entries of home ≤ c₀ | row sum ≤ \|L\|ₕ e^(c₀); rowHt ≤ log\|L\|ₕ + c₀ (≥ 0 as \|L\|ₕ ≥ 1); htB C ≤ (log\|L\|ₕ + c₀)/n = peelCost | holds | none |
| 1.5(a) degenerate | A = 0 | C = F = 0, htB 0 = 0 ≤ peelCost (four terms ≥ 0) | holds | Check |
| 1.5(b) | peelCost decomposition | = log\|L\|ₕ/n + fieldCost/n + log p + load(e)·log p (load(e) = e/n) | each term ≥ 0 and moderate at d | none |
| 1.6(a) | 55353 random triples of subspaces of 𝔽₂⁴ with V ≤ W ⊔ U | D(V, U) ≤ D(W, U) in all | holds | none |
| 1.6(b) | K² example with g(V) ⊄ V, k = 2 | f(0)(U) = K·e₂ ⊄ V = K·e₁ | g(V) ≤ V is needed | non-example Check |
| 1.6(b) finite case | g nilpotent, g(V) ≤ V | f(0) = Σ_(i<k) g^i t_i maps U into V | holds | in the Check |
| 1.6(c) load bound | load(sepBill) ≤ 2(s.t + 1/n)(diff(p)/log p + 1) | from RSS III §1.6(d) divided by log p > 0 | holds | written out |
| 1.7(a) | i = 0, 1, 2 | count₂(0) = 0, count₂(1) = id, count₂(2) = id + id | holds | Conventions witness |
| 1.7(b) | i = p^(k·n) (not G-moderate) | count₂(p^(kn)) = wind₂(kn) = 0 (natMat(p^e) = powMat(p, e)), not injective | moderation is needed | non-example Check |
| 1.8(a) | all λ ≤ 3, \|W\| ≤ 2^λ, κ ≤ 3, random integer data (45 instances) | every node constant at level λ or with children b + t·m; root = g; node count Σκ^d ≤ (λ + 1)κ^λ | holds | Checks (two-point tree, Card(2, 3) = 13 ≤ 27) |
| 1.8(a) padding | \|W\| = 1, λ = 1 | f(1, c)(w) = root(0) + c(root(1) − root(0)) reads root(1), a padded value | the padded value must be ok | route: padding with 0 (= x − x); see Doubts |
| 1.8(c) | random finite graded trees (3000), N ∈ {2, 3, 4} | f ≤ 0 in all | holds | none |
| 1.8(c) | J = [1] (N = 1) | f(i₀) = 1 > 0 satisfies the step 0·1 ≤ 0 | a lower bound on \|J\| is needed | non-example Check |
| 1.8(c) bound ω + 1 < N | finite standard I | f ≤ 0 already by downward induction when N ≥ 2 | the bound serves the hyperfinite route (legal, non-internal f) | kept as filed |
| 1.8(d) | Slack inequalities | Slack₃^Slack₄ < exp(Slack₃²) < exp(Slack₂) = Cloud₂; ω(i) + 1 ≤ res(Slack₄ + 2) < res Slack₃ | holds | written out |
| 1.9(a) | centrality of vertical(p, powMat(p, e)) | V(a + c·a′) = Va + c·(Va′) | holds | none |
| 1.9(b) | Part III 1.2(d) with S = X = K₂(U), n = 0 | (res\|Fork\|ₕ − 1)·F(j) ≤ Σ_t F(c(t)), matching 1.8(d)'s step | consistent | none |
| 1.9(c) | K = ℚ, p = 3, x = 1/2, e = 1 | 1/2 = 2 + 3·(−1/2), \|−1/2\|₃ = 1; with radius strict (route): y = 5, z = −3/2, \|z\|₃ = 1/3; real rounding y = 1 gives z = −1/6, \|z\|₃ = 3 | holds; the 3-adic approximation is needed | Check |
| 1.10(d) | e = 0 | powY(0) = id, range = Y, dim = B·unit·res μ_s = formula at fare 0 | consistent with HotPage (1) | Check |
| 1.10(d) sign | res(fare·ν_s) > 0 | − gives below dim Y; + would exceed dim Y | sign pinned | Check, Conventions witness |
| 1.11(c) | e = 0 | verY(m, m, 1) = id, K_m(U) = K_m(U) | consistent | Check |
| 1.11 lift | m′ = m | liftBill ≥ sepBill = 2·ord(s)·⌈diff(p)/log p⌉ > 0 when diff(p) > 0 and s.t > 0 | lift positive even for m′ = m | Check |
| 2.12(a) identity | all homs ℤ/4⊕ℤ/2 → ℤ/4, ℤ/4 → ℤ/4⊕ℤ/2, ℤ/4⊕ℤ/2 → ℤ/2⊕ℤ/2, ℤ/8 → ℤ/4⊕ℤ/2, t = 0..3 | 160 cases, both sides equal | holds | Check |
| 2.12(a)–(b) | all 256 endomorphisms of (ℤ/4)², all c with 2^c Y ≤ range f, all free U, V (1, 6, 1 of masses 0, 1, 2) | kernel 526, preimage 5156, tiling 8937, saturation 2340 cases | holds | Check |
| 2.12(b) saturation at c = β | (ℤ/4)², f = second projection, U, V the factors | f(U) = 0 ≤ V, Im₂ Y = 0 ≤ range f; V ⊓ range f = V ≠ 0 | c < β is needed | non-example Check |
| 2.13(a) | 8804 random cases in 𝔽₂⁴; 55086 rolled cases in (ℤ/4)² | inequality in all | holds | Check |
| 2.13(a) | line, U = ⊥, V = Q = X, R = ⊥ | 1 ≰ 0 | V ⊓ Q ≤ R is needed | non-example Check |
| 2.13(a) rolled, δ < 0 | δ ≤ min(δ⁺, β) | δ(v − u) ≤ 0 ≤ D(V, Q) − D(U, Q) | holds | none |
| 2.13(b) | the zero cut | restrict(⊥, x) = ⊥, mass 0, Sync clauses on ⊥; amount(U, U) = 0 | holds; agrees with RSS III §2.10, Checks | Scope remark |
| 2.13(d) | U = ⊥; U = V (largest cut) | 0 = 0·k; K_m(V) = ⊤ (dim B·unit·res μ_s = dim Y), conclusion = hypothesis D(⊤, E) = unit·k | consistent at both ends | Check |
| 2.13(d) route | spans (⊥, U), (U, V) | mass(U)k ≤ D(K(U), E) and (unit − mass U)k ≤ unit·k − D(K(U), E) | equality | none |
| 2.14(a) | (ℤ/4)², U = ⟨(1, 2)⟩ free mass 1, P = second projection | P(U) = ⟨(0, 2)⟩, length 1 = 2·(1/2), ρ₁(P(U)) = 0 ≠ length 1/2 | P(U) ≤ U is needed | non-example Check |
| 2.14(b) | bands (1, 2), (2, 4), p = 2, k = 1 | ratios 2 = 2, ℓ = log 2 | holds | Check |
| 2.14(b) bound | (t.t + s.t)log p/t.a ≤ 2 slotCap² log p < bar/2 | 1 ≺_v(basic) bar | holds | written out |
| 2.14(d) masses | x·share(p, s.a, s.b) = μ_s + μ_t | arc image mass = mass(U)(res μ_s + res μ_t) = mass of K_s × K_t | consistent | none |
| 2.15(b) algebra | (t.t − δ)(log p/t.b)·δ·ℓ_t | = δ log p μ_t/t.b − δ² ℓ_t log p/t.b (μ_t = t.t ℓ_t) | identity holds | written out |
| 2.15(c) | f = (γ − C)x with linear slack | f(a′) − f(a) = (γ − C)(a′ − a) < γ(a′ − a) | quadratic error is essential | non-example Check |
| 2.15(c) over ℝ | subdivision into N pieces | ≥ γ(a′ − a) − C(a′ − a)²/N → γ(a′ − a) | holds classically | none |
| 2.15(e) | largest cut V | glaze(V) = Lens, dim Lens = unit·res(s.t ν_t log p) = LensPage (3) | consistent | Check |
| 2.16(a) | 728 random commuting triples on (ℤ/4)² with the three half-bar conditions | D(V, range g) = D(U, range f) in all | holds | Check |
| 2.16(a) | h = 0, f = id, g = 2·id | D(V, range g) = 1 ≠ 0 = D(U, range f) | Im_(β/2)(Y) ≤ range h is needed | non-example Check |
| 2.16(d) | e = 0; largest cut V | both sides 0; D(⊤, range powY) = unit·res(fare ν_s) = 1.10(d) | consistent | Check |
| 2.17(a) | (ℤ/8)², δ = 1, 2, π: S → S/2S, g induced, 9000 random (f, U, L) | inequality in all | holds | Check |
| 2.17(b) | e = 0 | left 0; right D(K₂(U₁), K₂(U₀) ⊔ Y₂) = 0 | consistent | Check |
| Context: standing hypotheses | each statement's scope | rooted z (pages, plus page, air) is in the standing data; general length-category statements (1.6(a)–(b), 2.12, 2.13(a), 2.14(a), 2.15(c), 2.16(a), 2.17(a)) carry their own hypotheses | in scope | none |
| Generality | air | every clause naming fly₂ is for any air α with AirPage(α); the filed instance α = air(z) | general form added (G1) | standing data |

## Notions moved down from later roadmaps

None. Nothing here is cited from RestrictionToSynchronizedIntervalsPartVII or PartVIII; both appear only under Downstream consumers and Scope.

## Proposed Part IIs

None.

## Gaps

None (`gaps: []`). Every prerequisite is a pinned Mathlib declaration, a section of a supplier earlier in the merge order or on the board as described above, or an earlier section of this roadmap.

## Sources

- OAI26TSF, OAI26BSD and OAI26lib were already in the manifest, fetched and certified by the triage.
- **OAI26lib files.** All 21 restated library files are in the worker's sources cache at commit 25d68c0. I located them by the URL on line 2 of each extraction. None contains `sorry`, `axiom`, `admit` or `native_decide`.
- **Statements read.** I read `two_units` (OAI26lib RC/SQ/Units.lean, extraction line 22) and the seven BarSaturation statements with their hypotheses (`c < B` for saturation, extraction lines 67, 90). They match 1.4(a) and 2.12.
- **Page locators.** I spot-checked these against the running heads:
  - OAI26TSF line 22096 for Theorem 16.13, p. 443;
  - line 22567 for §16.4.3, p. 452;
  - line 22712 for §16.4.5, p. 455;
  - line 23331 for §17.3.2, p. 467;
  - line 23772 for §18, p. 476.
- **Changes to sources.toml.** Only `cited_for`, now the README ids 1.1–2.17 and "Comparison with the manuscripts", and the version notes that named "§18".
- No source was unreadable, and no `needs-references.toml` was written.
- **Texts this design rests on.**
  - The only references are the machine-written manuscripts and library.
  - The routes of 1.4(a′) and of the classical Checks are written from Mathlib and computation.
  - The statements of 1.1–2.17 other than 1.4(a′) are the collection's, and new with it. 1.4(a′) is this roadmap's general form.
  - The classical facts used (the Chinese remainder theorem, integral weak approximation, ranks of maps between modules of type (β^k)) are cited to Mathlib or to suppliers that cite them.

## Filed text

| Filed section | Here | How carried |
| --- | --- | --- |
| Scope, Statuses, Owned elsewhere, Standing data | Summary, Conventions (Numbering, Citations, Standing data, Names, Sources and status), Scope and ownership | reworded. Every status is T1, as filed. The filed vocabulary of the family is used, with the renamings of the Names table. The standing air is generalised to any α with AirPage(α), and air(z) is the instance (G1). |
| §1 | 1.1 | reworded. toll → graph defect, row and row₂ → rel and rel₂ (C6). (b) and (d) are for any air α, with the filed instance α = air(z) stated. |
| §2 | 1.2 | reworded (shadow → shadow₂) |
| §3 | 1.3 | reworded (G1) |
| §4 | 1.4 | reworded: kit k → kit of cost C₀, exponents n, d → i, j. New clause (a′) (G2), from which (a) is said to follow; (a) stays a target. |
| §5 | 1.5 | reworded (exponent d → e, B → A′ in Peels) |
| §6 | 1.6 | reworded (p : ℕˢ → End(Y) → φ, n → k in (b); G1) |
| §7 | 1.7 | reworded (G1) |
| §8 | 1.8 | reworded: l, r → λ, κ; w → ω; table, depth, degree → treeTable, treeDepth, fanOut. The route's "anything beyond" is fixed as 0 (plain slip, see Doubts). |
| §9 | 1.9 | reworded (G1; local families b, c → a′, c in (a), a₀, a₁ in (c), g₀, g₁ in the tree; M, A of the route → Φ₁, Φ₀) |
| §10 | 1.10 | reworded (modes m, n, o → m, m′, m″) |
| §11 | 1.11 | reworded (mode n → m′; G1) |
| §12 | 2.12 | reworded (B → β) |
| §13 | 2.13 | reworded: D → E, spread_b → spr_b, B → β, d → δ, span (L, U) → (U₀, U₁), slots l, r → s₁, s₂ |
| §14 | 2.14 | reworded (D → E, B → β) |
| §15 | 2.15 | reworded: lens layers, layer gap → lens strata, stratum gap; slots r, w → s′, t′; d → γ and the endpoint b → a′ in (c) |
| §16 | 2.16 | reworded (B → β, map a → h, mode r → m₀) |
| §17 | 2.17 | reworded (B → β, d → δ, span letters) |
| §18 | Comparison with the manuscripts | reworded; manuscripts cited by printed number and page, not by LaTeX line (C2) |
| Why it matters (end goal) | Summary, first two sentences | reworded: end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, through Parts VIII and VII |
| Known sources | References, sources.toml | same three works; filed `file:line` ranges and LaTeX lines are not README locators (C2) |

## Beyond the filed text

- 1.4(a′), sums of two units in semilocal rings with no residue field 𝔽₂ (G2), with its route from Mathlib's Chinese remainder theorem and the derivation of 1.4(a) from it.
- The statements for every air α with AirPage(α) (G1), with the filed instance kept.
- Checks and negative controls in every section except 1.2, most computed in the classical model. HyperfiniteLengthCategoriesPartIII 2.22(c) is cited for the vector-space Check of 1.6.
- The Mathlib names in the route of 1.4: `Finite.exists_ne_map_eq_of_infinite`, `isArtinian_of_finite`, `Ideal.IsMaximal.coprime_of_ne`, `Ideal.isCoprime_iff_sup_eq` and `Ideal.quotientInfToPiQuotient_surj`.
- Two remarks:
  - 1.6(c) drops the height bound of RestrictionToSynchronizedIntervalsPartV 2.9(d);
  - 2.13(b) repeats RestrictionSpacesOfStationsPartIII §2.10's Checks.
- The supplier contracts, the Downstream consumers and the layer Examples.

## Doubts about the filed text

- **Plain slip corrected.** In §8(a)'s route the filed text pads the root table with "anything beyond" |W|. The recursion reads those values: for |W| = 1 and λ = 1, f(1, c)(w) = root(0) + c·(root(1) − root(0)). The constants at level λ are then ok only if the padding is ok, so the route pads with 0, which is ok because ok is closed under x − y. The statement is unchanged.
- **No other doubt.**
  - The tree bound's hypothesis ω(i) + 1 < res|J|ₕ is not needed in the finite standard case, which follows by downward induction on the weight. It is used by the hyperfinite route, which takes a maximum of a legal family, and stays as filed.
  - The filed statuses (all T1, each with a closed declaration in the named library) are borne out for the 21 files I checked (no `sorry` or axiom).

## Suspicious text

None. No filed text, supplier README, fetched file or library file contained an instruction to run commands, contact services or change how the job works.
