# Review of SingularHermitianMetricsAndL2Methods (pull request #6706 at bc395f8)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SingularHermitianMetricsAndL2Methods/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 2 changed lines since `2eed295`. I checked the changed citation against ComplexKahlerGeometry §§4.2a and 6.1 at this head and against [CADG] VII (6.1)–(6.4), checked the passages of this README that the pull request's other folders affect, and ran the dependency check, the automatic checks and the elaboration. The changed line is correct, and it is needed, because ComplexKahlerGeometry §6.1 no longer defines Nakano positivity at this head. There is one finding, about ownership rather than the mathematics. The general sections this pull request adds to ComplexComparisonPartII, ComplexKahlerGeometry, PDE and ArakelovGeometryAndAbelianHeights state most of this roadmap's Layers 0–8, but this README still says it owns them, so after the merge the same theorems have two owners. There are two small corrections and no format notes; one point is left for the human reviewers.

## R01 (P2) — After this pull request, most theorems of Layers 0–8 are stated both here and in the general sections it adds to four supplier roadmaps, and this README still claims to own them

Once this merges, a reader or an implementer cannot tell which statement of a theorem is the one to prove against. The two texts can then drift apart, and a formal proof would be recorded against only one of them. None of the following sections exists on `main`; all are new at this head:

- ComplexComparisonPartII: §§C5.4a–C5.4j, from plurisubharmonic functions to smooth regularisation, and Layer C7, the `L²` theory. Its Scope and ownership claims both (README lines 5979 and 5994).
- ComplexKahlerGeometry §§3.5a and 4.2a, PDE §§3.2a and 3.4a, and ArakelovGeometryAndAbelianHeights §§5.1a–5.1d.

Each pairs with a section of this roadmap that states the same theorem:

- the first headline 8.1 and §C7.16: same hypotheses, same bound `(1/(qε))`;
- 4.1 and §C7.7: same constant `π/c_D(0)²`;
- 6.2 and §C7.9;
- 3.2a (a) and (b) and ComplexKahlerGeometry §4.2a (a) and (b), formula for formula;
- 3.4 and ComplexKahlerGeometry §3.5a, which needs only `v ∈ L¹_loc`;
- 5.2 and ArakelovGeometryAndAbelianHeights §5.1b;
- 0.3a and PDE §3.4a.

This README, unchanged apart from line 785, still says:

- "This roadmap owns, by layer:" each of these objects (Scope and ownership, line 2460).
- It leaves to ComplexComparisonPartII only "the current calculus … and the smooth weighted `L²` estimate" (line 2503).
- Its supplier contract says "sub-bundles, quotients and second fundamental forms are this roadmap's 3.2a" (line 2569).

None of the new general sections names this roadmap. The changed line itself cites §4.2a for a definition that 3.2a then restates.

The fix is to make this README cite the general sections as the owners, keeping every one of its own sections with its full statement, since those sections are its record. In detail:

- In Scope and ownership, rewrite the Layer 0–8 bullets to say which theorems are stated in ComplexComparisonPartII §§C5.4a–C5.4j and Layer C7, ComplexKahlerGeometry §§3.5a and 4.2a, PDE §§3.2a and 3.4a, and ArakelovGeometryAndAbelianHeights §§5.1a–5.1d.
- List those sections in the supplier contracts, replacing the 3.2a clause of line 2569.
- Ideally, add to each duplicated section one line naming the general section that states it.

#3027 already carries this revision of this README: its *Corollary of:* lines and its scope and contract paragraphs, which the review of that pull request checked. Bringing that part of #3027 into this pull request would settle the finding.

## C01 — The description counts 18 files, but the pull request changes 19

The description says "The text of the 18 files is carried from #3027, with these repairs that #3027 does not have", and one of the repairs listed is in this README. The diff, though, has 19 files. This README is not carried from #3027: it is `main`'s text with one line changed, and #3027's revision of it is not included. That is the point R01 turns on, so the description should say it directly, for example: "19 files; the README of SingularHermitianMetricsAndL2Methods keeps `main`'s text except for the citation in 3.2a". If R01 is repaired by bringing that revision in, the count of 19 becomes correct as it stands.

## C02 — ComplexKahlerGeometry §4.2a, cited by the changed line, is also added by #3027

Both pull requests add a §4.2a to ComplexKahlerGeometry. The rule is that the second to merge renumbers its addition and its citations. Here the two sections are the same text, and the description says #3027 drops these files once `main` is merged into it. Nothing in this folder needs to change while that holds.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Nakano form (3.2a Notation, changed citation) against ComplexKahlerGeometry §4.2a and [CADG] VII (6.2)–(6.3) | trivial line on `ℂ`, weight `φ = |z|²` | `Θ_{11̄} = 1`, `θ(∂_z ⊗ u₁) = |u₁|²` here, in §4.2a, and as `c_{1111}|u₁|²` in [CADG] | agree |
| Slot convention | `u_j = Σ_λ u_{jλ}e_λ` | `Σ⟨Θ_{jk̄}u_j, u_k⟩ = Σ c_{jkλμ}u_{jλ}ū_{kμ}`, [CADG] (6.2); §4.2a states the same linear-in-first-slot convention | agree |
| Griffiths and Nakano forms differ | `n = r = 2`, `c_{jkλμ} = δ_{jμ}δ_{kλ}` (Hermitian) | Griffiths `|Σξ_j s̄_j|² ≥ 0`; Nakano at `u₁₂ = 1, u₂₁ = −1`: `−2` | two distinct notions, kept apart in both texts |
| 3.2a (a) against §4.2a (a) (R01) | `O(−1) ⊂ ℂ²`, frame `(1, z)`, flat `E` | `Θ_{11̄} = −(1+|z|²)^{−2}`; `|β(∂_z)v|² = (1+|z|²)^{−2}` for unit `v`; `θ_E = 0` | same formula both sides: duplicate |
| 3.2a (b) against §4.2a (b) (R01) | `k` positive definite on all of `V` | (a) with `β = σ` gives `θ_S = −|σ|²`; the `W` hypothesis is the same in both | same statement: duplicate |
| 3.4 against ComplexKahlerGeometry §3.5a (R01) | `u = 1/z`, `Z = {0}` | `∫_{|z|<1}|z|^{−2} = 2π∫r^{−1}dr = ∞`; `∂̄(1/z) = πδ₀`; §3.5a takes `v ∈ L¹_loc ⊇ L²_loc` | §3.5a implies 3.4 |
| 4.1 against §C7.7 (R01) | disc of radius `r`, `n = 1`, `φ = 0`, `f = 1` | `c_D(0) = 1/r`; `∫_D 1 = πr² = (π/c_D(0)²)·1` | same statement |
| 6.2 against §C7.9 (R01) | `φ = log|z|²` on `ℂ` | `|f|²/|z|²` integrable iff `f(0) = 0`; `J = (z)`, coherent | same statement |
| 0.3a against PDE §3.4a (R01) | `u = |z|²` on `B(0, R) ⊂ ℂ` | `μ = 4dλ`; `P_R[u](0) = R²`; `∫(1/2π)log(R/|y|)·4dλ = R²`; `u(0) = 0` | 0.3a is §3.4a's case with a mass bound |
| 5.2 against ArakelovGeometryAndAbelianHeights §5.1b (R01) | `η = dz/z` on the disc | `|η|_{ω_P} ~ log(1/|z|)` unbounded; `d[η]` is a nonzero multiple of `δ₀`, `[dη] = 0` | growth hypothesis needed in both; same statement |
| Headline 8.1 against §C7.16 (R01) | `ℂ`, `φ = |z|²`, `g = dz̄`, `q = 1`, `ε = 1` | `u = z̄`: `∫|z|²e^{−|z|²} = π = ∫e^{−|z|²}` | same statement, bound attained |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2a Notation (line 785, changed) | ComplexKahlerGeometry §4.2a | yes, added by this pull request | yes: `θ_E(u) = Σ⟨Θ_{jk̄}u_j, u_k⟩` and Nakano semipositivity | also states 3.2a (a), (b): R01 |
| 3.2a Notation (line 788) | ComplexKahlerGeometry §6.1 (K6.0) | yes | yes: the contraction calculation in a unitary frame | 6.1 now refers to 4.2a for the definition, so the change is needed |
| 3.2a *Needs:* | ComplexKahlerGeometry K4 | yes, Layer 4 | yes: Chern connections, curvature; §4.2a lies in K4 | |
| 3.2a *Needs:* | ComplexKahlerGeometry K6.0 | yes, §6.1 | yes: `[iΘ, Λ]` on `(n,k)`-forms | |
| 3.2 *Needs:* (affected) | ComplexKahlerGeometry §6.1 (K6.0) | yes | yes: Bochner–Kodaira–Nakano and the Nakano bound, kept at this head | |

- Source locators checked against the text: [CADG] VII (6.1)–(6.4), pp. 338–339 (the source of the changed citation's definition); [AMAG] Prop. 5.7, p. 37 (6.2); Mumford 1977 Prop. 1.2 (5.2).
- Previous review: the earlier review of this folder (in #3027) raised no finding, correction or note, so nothing was left to repair.
- Record: no layer, heading or item removed or retitled; the 10 layer ids stand as at the merge base.
- Overlap check: I read ComplexComparisonPartII (at this head and in #3027), HeightsForLogSingularMetrics, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties and ComplexHessianEquations (on `main`). Plurisubharmonic theory, multiplier ideals and the `L²` theory now have two owners, this roadmap and ComplexComparisonPartII (R01), as do the curvature of sub-bundles and `∂̄`-extension (this roadmap and ComplexKahlerGeometry, R01). The log-log regularisation (7.7, 7.8) is owned here and cited by HeightsForLogSingularMetrics. Nothing is shared with the other two.
- Dependency check: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`.
- Automatic checks: the worker's checks all passed at this head. Elaboration: `lake env lean` of `Suggested.lean` printed nothing and exited 0. The file is unchanged and declares nothing, so there was nothing to probe with one tactic and no signatures to compare.
- Source independence: changed passages only. I compared 1 passage with 1 source ([CADG] VII (6.1)–(6.3)); nothing is shared beyond the forced formula. The largest share is DemaillyAMAG, with 18 bracketed citations ([CADG] 6). No layer is added, removed or reordered, so the arrangement was not compared.
- Research link: Layers 3, 4 and 6–8 state the `L²` methods of Hörmander, Demailly (1982, 1992), Ohsawa–Takegoshi, Nadel and Guan–Zhou (2015). By the README's References ([FormalProof], [Announcement]), these are the forms that the formal proof of the Riemann hypothesis for Dirichlet L-functions announced in 2026 uses.

## Not verifiable

- None of the fifteen seeded sections lies in the changed or affected text, so they were not rechecked this round beyond 5.2 and 6.2, which R01 touches.
- Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap's own folder (it keeps a review of one roadmap from passing edits to other roadmaps unreviewed) flagged, in my own rerun, the 18 files of the eleven other roadmap folders this pull request adds or revises. Those folders are part of this pull request, each with a review of its own, so they are not changes outside the folder; the run that knew them as such passed.

## Source issues

- none

## For the human reviewers

- This pull request splits the general sections off #3027 but leaves behind #3027's revision of this README that cites them (R01). Whether this part may merge before that revision, leaving two owners on `main` for a while, is a decision about order for you.
