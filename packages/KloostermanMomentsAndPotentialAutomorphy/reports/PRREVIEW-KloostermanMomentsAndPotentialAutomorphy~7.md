# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `88b1f7a`. The change replaces the declared gap for the lattice-point projective embedding of the signed-permutation toric scheme by a citation of AnalyticToricGeometryPartII §0.11, which this pull request adds; I checked that §0.11, as it stands at this head, states the closed immersion over every commutative ring with hypotheses that `P_k` satisfies, that its minimum convention gives the support values §6.1 computes with the maximum, and that §§6.2, 7.1 and 11.3, which use the projectivity, are still supplied. There is no finding. There are three small corrections, none blocking: one on the changed *Needs* line (carried over from the previous review, not yet repaired) and two on untouched text; no format notes, and nothing is left for a human to decide.

## C01 — §6.1 applies §0.11 to the normal fan that AnalyticToricGeometryPartII §0.8 defines, but neither its *Needs* line nor the contract list names §0.8

The hypothesis of §0.11 is that the normal fan `Σ_P` of §0.8 is regular, and §0.8 defines that fan through `h_P(v) = min_{u ∈ P}⟨u, v⟩`. §6.1 proves that `Σ_k` is the normal fan of `P_k` with the maximum and remarks that minima give the same fan because `P_k = −P_k`; that remark is the identification with §0.8's `Σ_{P_k}` and `D_{P_k}` (on a ray with `j` nonzero entries, `−h_min = h_max = j(2k − j + 1)/2`). A reader who follows the *Needs* line of §6.1 (line 1427) or the list under "From TauCetiRoadmap.AnalyticToricGeometryPartII" (line 2934) does not reach the section that defines the object the hypothesis is about. The previous review made this remark and the folder has not changed since. Adding "§0.8 (normal fans of lattice polytopes)" in both places would make the dependency explicit.

## C02 — Untouched text: six supplier gaps inherited from `main` are still declared in README.md

Each is a statement of this roadmap resting on a contract that no supplier states:

- gap:toric-exponential-sum-hodge-bound and gap:toric-exponential-sum-ordinarity, used in §1.7 (lines 532–560), contracts on PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (lines 2810, 2823);
- gap:irregular-stationary-phase, used in §§4.1 and 5.4, contract on MixedHodgeModulesAndIrregularHodgeTheory §9.5 (line 2876);
- gap:nori-weight-filtration, used in §§4.4 and 7.4, contract on MotivesAndAlgebraicCycles Layer 5 (line 2958);
- gap:higher-thickness-picard-lefschetz, used in §9.1, contract on PadicDifferentialEquationsAndRigidCohomology §RD.7.20 (line 2804);
- gap:orthogonal-motive-root-number, used in §11.3, contract on MotivesAndAlgebraicCycles §2.7 (line 2963).

The repair, for a separate pull request: state each in its supplier as a new section at the end of the named layer and cite it from here, or state it in this roadmap if it is special to it.

## C03 — Untouched text: the contract of gap:irregular-stationary-phase is false as written, since a formal part at `∞` of slope strictly between 0 and 1 makes the transform singular at `τ = 0`

The contract (README.md, line 2876) allows, beside the factors `E^{c_i t} ⊗ R_i`, "parts of slope different from one", and asserts that the inverse transform is smooth away from the `c_i`. A part of slope `s < 1` at `∞` is sent by the local Fourier transform to a part of slope `s/(1 − s)` at `0`. Take `π(x) = x²` and `M = π_+E^x ⊕ E^t`: at `∞`, `π_+E^x` has the factors `e^{±t^{1/2}}` of slope `1/2`; the phase `tτ + t^{1/2}` is critical at `t^{1/2} = −1/(2τ)` with value `1/(4τ) − 1/(2τ) = −1/(4τ)`, so the transform has the irregular factor `E^{−1/(4τ)}` at `τ = 0`, while the only `c_i` is `1`.

The roadmap applies the contract to the decomposition `⊕_j E^{2(2j−k)t} ⊗ L_{−1}^{⊗k}` of §5.2, which has only factors of the form `E^{ct} ⊗ R`, so requiring the extra parts to have slope greater than one (or dropping the clause) keeps every use. The pull request's description gives the same reason for leaving this gap declared.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §6.1: closed immersion `X_k → ℙ^{N_k}_ℤ` by `χ^u`, `u ∈ P_k ∩ ℤ^k`, now by §0.11 | `k = 1`, `P₁ = [−1, 1]` | §0.11: `h_min(±1) = −1`, `D_P = D₊ + D₋`, three sections, `x₀/x₋₁ ↦ t`, `x₁/x₋₁ ↦ t²`: conic; §6.1 Check: conic `ℙ¹ → ℙ²` | holds |
| same | `k = 2`, vertices `(±1, ±2)`, `(±2, ±1)` | §0.11: `−h_min(1,0) = 2`, `−h_min(1,1) = 3`; §6.1: `h(1,0) = 2`, `h(1,1) = 3`; lattice points `25 − 4 = 21`, `N₂ = 20` | holds |
| Convention: minimum (§§0.8, 0.11) against maximum (§6.1) | ray with `j` nonzero entries | `−min = max = k + ⋯ + (k−j+1) = j(2k−j+1)/2`; `k = 2`: `2`, `3` | agree, through §0.8 (C01) |
| Hypothesis of §0.11, "`Σ_P` regular", at `P_k`; controls | vertex `(k, …, 1)`; `[−1,1]²`; §0.11's tetrahedron, `r = 2` | normals `e₁, e₁+e₂, …`: det `1`; edges `e_i − e_{i+1}` (length 1), `e_k` (length 2, to `(k,…,2,−1)`); square: 4 rays, not `Σ₂`'s 8; tetrahedron: det `2` | holds; controls excluded |
| Fan counts of §6.1 | `k = 1, 2` | `3^k − 1 = 2, 8` rays; `2^k·k! = 2, 8` cones | holds |
| Contract bullet for §0.11 (line 2938) against the supplier's text at this head | clauses (a)–(c) | supplier: generation, chart locus, closed immersion into `ℙ_A^{|P∩M|−1}`, base change, projectivity; bullet: the same without the chart locus | agrees |
| Scope bullet (line 2653) | ShimuraCompactifications §§0.16–0.18; AnalyticToricGeometryPartII §§0.3, 0.5, 0.11 | all six sections exist at this head with the subjects the bullet names | holds |
| §11.3 (sample; proof sketch uses `K̄_ℚ` projective by §6.1) | §0.11 (c), `A = ℚ` | base change of `φ_{P_k,ℤ}` embeds `X_{k,ℚ}` in `ℙ^{N_k}_ℚ`; `K̄_ℚ` closed in it; FSY p. 58 states sign `+` for odd `k` via T. Saito | holds |
| §§6.2, 7.1 (strata projective as closed subschemes of `X_k`) | field `F`, §0.11 (c) with `A = F` | `X_{k,F}` projective, hence `ℙ¹ × X_k` and each `D^{(i)}` | holds |
| Contract of gap:irregular-stationary-phase (C03) | `M = π_+E^x ⊕ E^t`, `π(x) = x²` | slope `1/2` at `∞`; critical value `−1/(4τ)`: singular at `0`; `c₁ = 1`; contract: smooth at `0` | false; §5.2's input unaffected |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 | ShimuraCompactifications §0.16 | yes, on `main` | yes: toric scheme of a finite fan over every commutative ring, with coefficient change | |
| §6.1 | ShimuraCompactifications §0.17 | yes | yes: properness by the support criterion; `Σ_k` is complete | |
| §6.1 | ShimuraCompactifications §0.18 | yes | yes: integral toric boundary of a regular chart | |
| §6.1 | AnalyticToricGeometryPartII §0.3 | yes | yes: `S_A(D)` free on `χ^u`, `u ∈ W_Σ(D)`, equal to global sections | |
| §6.1 | AnalyticToricGeometryPartII §0.5 | yes | yes: `O(D)` of an integral invariant divisor on a regular fan, every `A` | |
| §6.1 | AnalyticToricGeometryPartII §0.11 | yes, added by this pull request | yes: generation, closed immersion, base change, projectivity; `P_k` is full-dimensional with regular normal fan | normal fan in the sense of §0.8 (C01) |
| Scope bullet (line 2653) | AnalyticToricGeometryPartII §§0.3, 0.5, 0.11 | yes | yes | |
| Contract list (line 2938) | AnalyticToricGeometryPartII §0.11 | yes | yes, clause by clause | |

- Previous review (head `bcc3230`, accepted, no finding): C01 not repaired (the *Needs* line still reads "§§0.3, 0.5 and 0.11", and the folder is unchanged since that head); C02 and C03 concern untouched text and are carried as such. Since that head the supplier changed §0.11 (c) only in its citation ("§§0.3 and 0.5 above"), added a scope clause owning §§0.8 and 0.11, and added library entries; none alters what §6.1 uses.
- Merge base against head: 12 layers at both; no heading, layer, item or Lean declaration removed, added or renamed; four hunks, all citations of one supplier.
- Source locators checked against the text, 3: FSY §4.3.2 with (4.22)–(4.23), pp. 35–36 (FSY lines 1496–1532: `3^k − 1` rays, `2^k k!` cones, `z_r`, `g₁`); FSY §5.3.3, last paragraph, p. 58 (FSY lines 2656–2657); FSY §5.1 use of the closure in the toric compactification (FSY lines 1742–1751). Printed running heads agree with the page markers there. Of the seeded sample only §11.3 lies in text the change affects; the other targets are untouched and unaffected.
- Library declarations opened at the pin, those §0.11 rests on: `TauCeti.AlgebraicGeometry.InvertibleSheaf.isImmersion_projectiveMap_of_surjective` and `isClosedImmersion_projectiveMap` (`TauCeti/AlgebraicGeometry/LineBundle/ProjectiveMap/Immersion.lean`; the second needs properness over the coefficient ring, supplied by ShimuraCompactifications §0.17); `TauCeti.Toric.IsSmoothVertex.edgeBasis` (`TauCeti/Geometry/Toric/Delzant/TangentCone.lean`); `TauCeti.Toric.IsDelzant.edgeEnd` (`TauCeti/Geometry/Toric/Delzant/Edge.lean`).
- Cross-roadmap citations resolved: 6 (table above), plus the supplier's consumer entry for this roadmap, which names §6.1 and §0.11 correctly. The pull request's edits to MixedHodgeModulesAndIrregularHodgeTheory, MotivesAndAlgebraicCycles and LefschetzPencilsAndVanishingCycles change citations and add units; no section this roadmap cites is altered or removed.
- Elaboration of `Suggested.lean` with `lake env lean`: five "declaration uses `sorry`" warnings, nothing else; the file and the pins are unchanged since the merge base, so the one-tactic probe and binder comparison were not repeated. The automatic checks all passed (one note, the bare `import Mathlib`).
- Dependency check: `depcheck: 28 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. AnalyticToricGeometryPartII and ShimuraCompactifications are on `main` and earlier in the merge order. Nothing changes outside the pull request's own roadmap folders. Pull request #4629 changes one line of Layer 11 of this README; a trial merge of the two heads merges this README cleanly (its conflicts are in six other folders).
- The pull request's text (the part available; the description was read up to its table of declarations not closed): the table of new units names §0.11 for this roadmap and the table of declarations not closed lists gap:irregular-stationary-phase with the reason of C03; both agree with this head.

Overlap check: read KloostermanSheavesAndBesselIsocrystals, MixedHodgeModulesAndIrregularHodgeTheory, PadicDifferentialEquationsAndRigidCohomology; nothing shared by the change. The lattice-point projective embedding is owned by AnalyticToricGeometryPartII §0.11 (its scope paragraph says so); `main` has no §0.8 or §0.11 there, and no other open pull request adds the same id.

Source independence: changed passages only; 4 passages compared with 1 source (the §6.1 bullet and *Needs* line, the scope bullet, the contract bullet, against FSY §4.3.2 and §5.1), none shared: FSY does not introduce the polytope `P_k` or a projective embedding. Largest share FSY, 62 of 71 parenthesised locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap proves the theorems of Fresán–Sabbah–Yu (2018) on the motives, Hodge numbers and `L`-functions of symmetric power moments of Kloosterman sums, with functional equations by potential automorphy (Patrikis–Taylor), after Yun (2013); the changed citation supplies projectivity of their toric compactification (FSY §4.3.2). Rests on the README summary and FSY.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
