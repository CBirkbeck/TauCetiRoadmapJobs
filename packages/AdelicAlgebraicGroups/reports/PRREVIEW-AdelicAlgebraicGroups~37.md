# Review of AdelicAlgebraicGroups (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 219 changed lines since `6efc72c`. The three new units (2.8 rational masses of compact open subgroups, 3.9 heights, fibres and volumes on parabolic quotients, 4.15 the central parameter lattice of a Levi subgroup) and the two new downstream-consumer rows were checked statement by statement and Check by Check. No statement or Check came out false, and nothing the merge-base README has is removed or renumbered. Nothing blocks: there are five small corrections (the consumer row for AutomorphicSpectralTheoryPartII claims more than that roadmap consumes; the new targets have no source locator, and the rate in the fibre bound has neither a source nor a route; one route input in 4.15 has no provider; the description gives no merge order against the conflicting open revision of this README; one untouched-text remark on §3.1) and one format note. Nothing is left for a human to decide.

## C01 — The new consumer row says AutomorphicSpectralTheoryPartII §§2.1–2.4 consume AA.3.9, but that roadmap still keeps those four statements as open contracts

A reader of the consumer table would take the weight, depth and volume sections of AutomorphicSpectralTheoryPartII to rest on AA.3.9. In fact they still wait on contracts for a maximal compact that AA.3.9 does not cover. At this head, the *Needs* lines of AutomorphicSpectralTheoryPartII §§2.1–2.4 cite AdelicAlgebraicGroups §§3.1, 3.4–3.6 together with its four declared gaps (quotient-height-comparison, cusp-fiber-bounds, deep-cusp-uniqueness, quotient-neighborhood-volumes), and never AA.3.9. Its supplier contracts say that AA.3.9 proves these only when `K ∩ M_R(𝔸)` is admissible in every `M_R`, and they keep the contracts for the remaining cases. Only its §§4.1, 4.5 and 4.8 cite AA.4.15 directly. The row at line 5467 says that the consumer's weights, depth functions and volume function "are compared with `e^{⟨λ, H_0⟩}` on the Siegel sets of AA.3.9".

The smallest repair is to split the row. One row would read "§§4.1, 4.5 and 4.8 | AA.4.15 *levi-central-character-lattice*". For §§2.1–2.4, the row would say that AA.3.9 gives the four statements for a `K` meeting its Levi condition, and that the general admissible case is still a contract of that roadmap.

## C02 — None of the new targets cites a source, and the polynomial rate in the fibre bound has neither a source nor a route

The roadmap's Conventions (**Locators**) attach a source locator to each target. Unit 2.8, the five targets of 3.9 and unit 4.15 have none. For most of them the route is enough for an implementer. For *parabolic-quotient-fibres* (line 3694), however, the route proves only finiteness, through the Siegel property. It then says that the bound by a power of `ε^{−1}`, uniform in `y`, "is the content of the target" (line 3703). The one nontrivial claim of that target therefore has no support.

Where locators exist, they are a small addition:
- The `P`-Siegel sets `𝔖^P(T_1, ω)`, with only the roots `Δ_0^P` imposed, are [Arthur], §8, pp. 37–38.
- The case of *parabolic-quotient-deep-separation* with `Q = G` and both points deep is [Arthur], Lemma 8.2 with its geometric restatement, pp. 38–39.
- AutomorphicSpectralTheoryPartII attributes the fibre and deep-cusp properties to BPCZ §2.4.4, Lemmas 2.4.4.1–2.4.4.2, pp. 206–208. I did not open that text. If the rate is proved there, citing it settles the fibre bound; if not, a sentence on how the cosets are counted would.

## C03 — The route of 4.15 (i) relies on the compactness of `Z_M(𝔸)/Z_M^0(𝔸)`, which no target here and no named supplier states

An implementer of (i) has to prove a restricted-product fact about a disconnected group of multiplicative type that the *Needs* line does not supply. The route lists "the compact component group of `Z_M(𝔸)` over `Z_M^0(𝔸)`" as an input (line 5003). No target of this README states it: the only identity-component target is AA.3.4's, on `X*_F(G°)`. The *Needs* line names only AA.1.2, AA.2.1, AA.3.1, AA.3.4 and Mathlib `PontryaginDual`.

The fact is true. At almost every place both `Z_M(F_v)/Z_M(𝒪_v)` and `Z_M^0(F_v)/Z_M^0(𝒪_v)` map isomorphically onto `X_*(Z_M^0)^{Frob}`, so `Z_M(F_v) = Z_M^0(F_v) Z_M(𝒪_v)` at those places, and the quotient is compact. A clause stating it in (i), with that reason, would close the route. So would naming a supplier for groups of multiplicative type.

## C04 — The description gives no merge order against the open revision that adds AA §2.6, and the two heads conflict in this README

Whichever pull request merges second will need a manual merge in this README, and neither description says which one that is. A simulated merge of this head with the head of #3027 conflicts in `TauCetiRoadmap/AdelicAlgebraicGroups/README.md`, while #3027 merges cleanly with `main`. #3027 inserts §2.6 "Top forms on varieties, groups with a unipotent radical and homogeneous spaces" right after §2.5, which is where this pull request inserts §2.8.

The description says only: "This touches roadmaps that broad open pull requests also edit. The new units sit at the ends of layers or groups, away from existing text." One sentence would fix this, saying which of the two is rebased on the other. The tree-wide revisions that also conflict here already conflict with `main` in this README (checked for #4172), so their order is not this pull request's to state.

## C05 — Untouched text: §3.1, *Admissible maximal compact subgroup of `G(𝔸)`* (lines 2136–2140), puts no condition on `K` at the archimedean places relative to `M_0`

This remark is for a separate pull request. Under the current definition, `K ∩ M_R(𝔸)` need not be a maximal compact subgroup of `M_R(𝔸)`, which is why 3.9 has to state that as its own standing hypothesis and why four contracts of AutomorphicSpectralTheoryPartII remain open.

Example: for `GL₂/ℚ`, take `K_∞ = n(x) O(2) n(−x)` with `x ≠ 0` and `GL₂(ℤ_p)` at every `p`. This `K` is admissible in the sense of §3.1. However, `n(−x) diag(a, b) n(x) = [[a, x(a − b)], [0, b]]` is orthogonal only for `a = b = ±1`, so `K_∞ ∩ T(ℝ) = {±I}` rather than the maximal compact `{±1}²` of `T(ℝ)`. [Arthur], §10, p. 53, takes `K ∩ M_Q(𝔸)` as a maximal compact subgroup of `M_Q(𝔸)`. Requiring `K_∞` to be fixed by a Cartan involution that preserves `A_0` would make the standing hypothesis of 3.9 a consequence of admissibility.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual`, which neither the Dependencies of Layer 4 (line 5044) nor the contract *From Mathlib* (line 5838) lists. Add it to both.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.8 mass in `ℤ[1/p]`, index law | `G_m/ℚ_p`, `dT/T`, `U = 1+p^nℤ_p`; `p·dT/T` | `(1−p⁻¹)/((p−1)p^{n−1}) = p^{−n}`; `p^{−n−1}` | holds; Check correct |
| 2.8, not in `ℤ` | `G_a/ℚ_p`, `dT`, `W = ℤ_p^×` | `1 − p⁻¹ ∈ ℤ[1/p] ∖ ℤ` | Check correct |
| 2.8, `d = 0` | trivial group over `ℚ_2`, form `2` | `|2|_2 = 1/2`, agrees with AA.2.4 Checks | holds |
| 2.8 route | chart, `|f| = |f(1)| ∈ q^ℤ`, boxes `q^{−md}` | product of `q`-powers with integer sums | `ℤ[1/p]`, positive |
| 2.8 global form | `SL₂/ℤ_2` standard model, `ω_std` and `2ω_std` | `6·2⁻³ = 3/4`; `3/8`; index-3 subgroup `1/8` | consistent with Weil formula |
| 2.8 control | `SO(2)/ℝ`, `x dy − y dx` | mass `2π`, irrational | Check correct |
| 3.9 setup | `N_Q ⊂ N_P`; `δ_P` on `M_P(F)` | `δ_P(γ) = 1` (product formula); projections well defined | holds |
| 3.9 covering | `P = P_0`; `P = G` | `P_0(F)ω ⊇ N_0(𝔸)M_0(𝔸)^1` for large `ω`; `G`: AA.3.4 | holds |
| 3.9 standing hypothesis | `GL₂(ℝ)`, `n(x)O(2)n(−x)`; `O(2)×∏GL₂(ℤ_p)` | `K_∞∩T(ℝ) = {±I}`; second satisfies it | needed and satisfiable |
| 3.9 `n_P` Check | `G_m/ℚ`, real component `t` | translate `a/b`: `sqrt(a⁴t² + b⁴t⁻²)`, minimum at `|a| = |b| = 1` | Check correct |
| 3.9 fibres | `SL₂/ℚ`, `B ⊂ G`, `SL₂(ℤ̂)` | `c² < 1/(ε Im z)`; count `≤ (2(εy)^{−1/2}+1)(2(y/ε)^{1/2}+1) ≤ Cε⁻¹` | holds with `r = 1` |
| 3.9 fibres, `P = Q` | identity projection | one point | holds |
| 3.9 deep separation | `SL₂`, `ε ≤ 1` | `Im γz ≤ 1/(c² Im z) < 1/ε`, so `C = 1/ε` | Check correct |
| 3.9, `C = ε` fails | `z = e^{iθ}`, `π/3 < θ < π/2` | `Im z = Im(−z̄) = sin θ ∈ (√3/2, 1)`; shift `2cos θ ∉ ℤ` | Check correct |
| 3.9 volumes | `SL₂`, `P = G`, `g_∞ = diag(y^{1/2}, y^{−1/2})` | band area `∫_{ye^{−r}}^{ye^{r}} dy/y² ≍ y⁻¹ = e^{−α(H_0)}` | holds |
| 3.9 volumes, `P = B` | `SL₂`, `[G]_B` with `δ_B⁻¹ dt dk` | mass `≍ δ_B(a)⁻¹ = e^{−2ρ_0(H_0)}` | holds |
| 4.15 (i) | `G_m/ℚ`; `Res_{E/ℚ}G_m` | `c_M^1 = 0`, `C_J` finite; `c_M^1 = iℝ`, `C_J` = circle × `Cl_E` | holds |
| 4.15 (ii), `GL₂` torus | `J` of level 3, `ω = 1` | `c_M^1 = 0`, two orbits (`φ(3) = 2`), one image point | Check correct |
| 4.15 (ii), `ℚ(√−5)` | `J = Ô_E^×` | `n` even (`−1 ∈ E^×∩J`), `k = 1`, `h_E = 2` per `n` | Check correct |
| 4.15, `SL₂` | `μ₂` centre | `c_M = 0`, `Z = 1`, `μ₂(𝔸)/J` finite | Check correct |
| 4.15 route input | `D = {t ∈ R_{E/F}G_m : t² ∈ G_m}` at inert `v` | `D(F_v) = F_v^× ∪ √d F_v^× = D^0(F_v)D(𝒪_v)` | true; unowned (C03) |
| Consumer row (ASTPartII) | its §§2.1–2.4 *Needs* lines | cite AA §§3.1, 3.4–3.6 and four gap tokens, not AA.3.9 | overstated (C01) |

- Downstream use: BorelRegulators §3.5, positive rational mass of each finite factor, 4 clauses: characteristic-zero `F_v` → AA.2.8; `SL₁(D)` → AA.3.4; rational gauge form → AA.2.4; any compact open level, ramified included → AA.2.8.
- Downstream use: AutomorphicSpectralTheoryPartII §4.5, the central-data lattice, 4 clauses: standard Levi → AA.3.1; `J`, `ω` → AA.4.15 setup; `i(a_M^G)^*` twists → AA.4.15 (ii); affine coset with `ℂ`-independent generators and finitely many orbits per point → AA.4.15 (ii).
- Downstream use: AutomorphicSpectralTheoryPartII §2.1, the quotient height for its admissible `K`, 3 clauses: `[G]_P` height → AA.3.9 under the Levi condition; general admissible `K` → that roadmap's declared contract; Siegel comparison → AA.3.9 (same condition).
- Source locators: the diff adds none. Read [Arthur] §8, pp. 37–39 (arthur lines 2025–2118) and §10, p. 53 (arthur line 2923) for the suggested locators and for C05.
- Library: Mathlib `PontryaginDual` (`Mathlib/Topology/Algebra/PontryaginDual.lean`) at the pin.
- Cross-roadmap: ReductiveGroupsPartII RG2.0 *smooth-group-analytic-charts* on `main`; every AA id and slug that the new text cites exists; the citations of AA §§2.8, 3.9 and 4.15 in AutomorphicSpectralTheoryPartII and BorelRegulators at this head resolve.
- The roadmap as a record: compared with the merge base, no layer, item or id is removed or renumbered; the change adds 3 subsections and 2 table rows; `Suggested.lean` is unchanged; `main` has not changed this folder since the merge base.
- Dependency check: `depcheck: 48 roadmaps, 183 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `sorry` warnings and no errors.
- Overlap check: read ReductiveGroupsPartII, GlobalFields and ArithmeticLocallySymmetricSpaces (on `main`), and searched the open heads by object. None owns gauge masses of compact opens, heights, fibres or volumes on `[G]_P`, or the Levi central-character lattice, so AdelicAlgebraicGroups owns them. SmoothRepresentationsOfLocalGroups' `ℤ[1/p]`-valued Haar measure is relative to a pro-`p` subgroup, a different object.
- Ownership against open pull requests: checked by object search; the only matches are AutomorphicSpectralTheoryPartII's contracts addressed to this roadmap.

Source independence: 3 passages of 3.9 (the definition of the `P`-Siegel set, the `Y_P^Q(t)` regions, the `SL₂` deep-separation Checks) compared with [Arthur] §8, pp. 37–39, changed passages only, sharing at most two consecutive words outside forced formulas. Units 2.8 and 4.15 cite no source and have no counterpart in the cached texts. The diff adds no locator; README-wide the largest share is [Borel] with 51 bracketed citations. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Layer 3's reduction theory is the adelic Borel–Harish-Chandra theory of Arthur (2005), §8. Units 3.9 and 4.15 supply the parabolic-quotient estimates and central data that AutomorphicSpectralTheoryPartII consumes for the weighted spaces of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4. Unit 2.8 feeds BorelRegulators' volumes. Based on the README, the consumers' READMEs and Arthur §8.

## Not verifiable

- BPCZ §2.4.4, Lemmas 2.4.4.1–2.4.4.2: suggested in C02 only as the consumer's attribution. It is not in this roadmap's manifest and I did not open it.

Automatic checks set aside as false positives: a TeX-syntax hit in the volume route of 3.9 (line 3736), where an inline code span runs across a line break and the scanner read its second line as outside code (it renders as one code span); and, in my own rerun of the checks, the edits to the other 36 roadmap folders flagged as outside this folder, which the pull request owns.

## Source issues

- none

## For the human reviewers

- none
