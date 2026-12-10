# Review of JacobianChallengePartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `88b1f7a`. It checked the new §2.8 (the pointed Albanese property over a base), the sentence added to Layer 2's Dependencies, the new downstream-consumer entry, every supplier citation of §2.8, and the consumer's use of it. The statement, its uniqueness and existence routes and its three Checks are correct. The formula `h = κ_A⁻¹ ∘ (u⁻¹ ∘ φ^*)^∨ ∘ κ_J` was computed on a pointed elliptic curve, on multiplication maps, over the dual numbers and over a disconnected base, and the first Check pins the sign of `u`. There are no findings, two small corrections (one on untouched text) and one format note, none of them blocking. Nothing is left for a human to decide.

## C01 — The exact supplier contracts do not name the dual map and the biduality that §2.8 uses

A reader of `## Exact supplier contracts` cannot see that the roadmap now uses two more declarations from AbelianSchemesAndArithmeticModuli A2.2. The *Needs:* line of §2.8 (line 364) cites `AbelianScheme.dualMap` and `AbelianScheme.bidual`. The A2 row of the table under "From relative moduli and comparison roadmaps" (line 1178) lists only the dual with its Poincaré bundle, `normalizedPoincare`, the Mumford map, `Polarization` and the graph bundle. A row added at the end of that table would fix this, for example: `| AbelianSchemesAndArithmeticModuli §A2.2 (for §2.8) | AbelianScheme.dualMap, the dual of a homomorphism by pullback of rigidified bundles; AbelianScheme.bidual, the evaluation isomorphism A ≅ A^∨∨, natural in A. |`

## C02 — Untouched text: the "Owned here" paragraph of Scope and ownership does not list §2.8

Under Scope and ownership, line 1100 lists what Layer 2 owns: the Abel maps, their pointed factorization, the closed immersion, finiteness and the difference morphism. It stops there, so an ownership search that reads this paragraph will not find the pointed Albanese property over a base, which §2.8 now owns. The rules for supplier additions keep this paragraph as it is in this pull request. In a separate pull request, adding "and the pointed Albanese property over a base" after "its description as an Abel map over `X`" would complete the list.

## N01 — The new downstream-consumer entry (line 1075) names the consumer's supplier subsection rather than the section that uses §2.8; "*SheafConvolutionOnAbelianVarieties* §9.2 (surface period finiteness by Torelli)" would match the other entries.

## Verified sound

Previous review: the last review of this folder raised no finding that is still open, so nothing carries over.

| Statement | Instances | Computed, one side | Computed, other side | Result; change |
| --- | --- | --- | --- | --- |
| §2.8 formula | `C = E` elliptic, `c₀ = 0`, `A = E`, `φ = id` | `i` an isomorphism, `u = i^∨`, `φ^* = id`, `h = κ_E⁻¹∘(i⁻¹)^∨∨∘κ_J = i⁻¹` | `h∘i = id = φ` | holds; none |
| Sign of `u` in §2.8 | replace `u` by `−u` (Esteves–Gagné–Kleiman's pullback) | `h′ = −i⁻¹`, so `h′∘i = −id` | `φ = id` | wrong model excluded by Check 1 (`φ = i` gives `h = id`); none |
| §2.8 formula | `A = J`, `φ = [n]∘i`, `n = 0, −1, 2` | `φ^* = u∘[n]`, `h = κ⁻¹∘[n]^∨∨∘κ = [n]` | `h∘i = [n]∘i = φ`; for `n = 0`, `h = 0` | holds; none |
| §2.8, nonreduced `T` | `T = Spec k[ε]/ε²`, pointed `φ` reducing to `0` | deformations of `0`: elements of `H⁰(C,O)⊗Lie A` vanishing at `c₀`, so `φ = 0` | `h` lifts `0`; homomorphisms are rigid, so `h = 0`, `h∘i = 0` | consistent; none |
| Check 2 (pointedness) | constant `φ = b`, `b ≠ e` | `(h∘i)(c₀) = h(e) = e` | `φ(c₀) = b ≠ e` | Check true; none |
| Check 3 (disconnected `T`) | `T = Spec k ⊔ Spec k` | `Hom_T(J_T, A_T) = Hom(J, A)²`, `h = (h₁, h₂)` | a single `k`-homomorphism forces `h₁ = h₂` | true and discriminating; none |
| §2.8, `dim A = 0` | `A = S` | `A^∨ = S`, `φ^* = 0`, `h = 0` | the only map `J_T → S_T`; `φ = h∘i` | holds; none |
| Uniqueness route | any `h` with `φ = h∘i_T` | `φ^* = i^*∘h^* = u∘h^∨` (A2.2: the dual map is pullback) | `h = κ_A⁻¹∘h^∨∨∘κ_J` by A2.2's `f^∨∨∘κ_A = κ_B∘f` | correct; none |
| Existence route | restriction to `{x} × B^∨` | gives `κ_B(ψ(x)) = (ψ^*)^*β(x)`; for `ψ = i`, `β = (u^∨)⁻¹∘κ_J∘i` | for `ψ = φ`, `(φ^*)^∨∘(u⁻¹)^∨ = (u⁻¹∘φ^*)^∨`, so `κ_A∘φ = κ_A∘h∘i` | correct; none |
| `φ^*` lands in `Pic⁰` | `L ∈ A^∨(V)`, fibre over `v` | `L_v` algebraically trivial on `A_v` | `φ_v^*L_v` algebraically trivial, so of degree 0 on `X_v` | holds; none |
| Hypothesis of §7.6.1a | `X/S` smooth projective, geometrically connected fibres | fibres geometrically integral (§0.3) | `O_T ≅ π_{T*}O` universally, as `sectionPicardSplit` requires | satisfied; none |
| Field case against JacobianChallenge §F.1 | `S = T = Spec k` | F.1: `a(x) = O(x − x₀)`, `φ = b_A⁻¹∘(q⁻¹∘f^*)^∨∘b_J` | §2.2: `i_{O(x₀)}(x) = [Γ_x − x₀]`; §2.8 has the same formula | agree; none |
| Generality | abelian scheme `B` over `T` not coming from `S` | the route is written for any pointed `ψ : X_T → B` | the statement takes `A` over `S`; the consumer needs a constant `A` over `k` | narrower than the route but covers the consumer; none |
| Dependencies sentence, line 378 | the *Needs:* line of §2.8 | cites §1.4, the duality and biduality of A2.2, and §7.6.1a | the sentence names exactly these | true; none |
| Downstream entry, line 1075 | consumer §9.2 and its supplier subsection | §9.2's *Needs:* cites `JacobianChallengePartII §2.8`; the subsection title matches the parenthesis | the consumer's reduced connected `T` and constant `A` are a special case of §2.8 | true; N01 |
| A2 contract row, line 1178 | against §2.8's *Needs:* | row: dual, Poincaré, `normalizedPoincare`, Mumford map, `Polarization`, graph bundle | §2.8 also uses `dualMap` and `bidual` | omission; C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.8 | AbelianSchemesAndArithmeticModuli §A0.1 (`AbelianScheme`) | yes, on main | yes | pinned Tau Ceti also has the carrier `TauCeti.AlgebraicGeometry.AbelianScheme` |
| §2.8 | AbelianSchemesAndArithmeticModuli §A2.2 (`dual`, `dualMap`, `poincare`, `bidual`) | yes, on main | yes: dual map by pullback, contravariant; biduality by evaluation, an isomorphism, natural; base change of the dual | its five open revisions keep these clauses of A2.2 |
| §2.8 | AlgebraicModuliForArithmeticGeometry §7.6.1a (`sectionPicardSplit`) | yes, on main | yes: `Pic_{X/B}(T) ≅ ker σ_T^*` when `O_T ≅ f_{T*}O` universally | the hypothesis holds by §0.3 |
| §2.8 (statement) | JacobianChallenge §F.1 | yes, on main | yes: the field Albanese property, with the same biduality formula | comparison only |
| line 1075 | SheafConvolutionOnAbelianVarieties §9.2 | yes, at this head | yes: §9.2's *Needs:* and its supplier subsection cite §2.8 | the consumer's case is a special case |

Downstream use: SheafConvolutionOnAbelianVarieties §9.2, factorization of a pointed family `C × T → A × T`, 5 clauses: pointed smooth projective geometrically connected curve of genus ≥ 1 over `k` → field case of §2.8 (§§1.2, 2.2); reduced connected `T` → §2.8, every `k`-scheme `T`; constant abelian scheme → `A` over `S = Spec k` (A0.1); unique homomorphism → §2.8 (A2.2, §1.4); base change in `T` → last clause of §2.8 (§1.3).

- Source locators read: 2 in `milne-jv` (Milne, *Jacobian Varieties*), fetched from the author's page: Proposition 6.1 and its proof, pp. 19–20 (lines 937–954), and §8, Theorem 8.1, pp. 27–28 (lines 1274–1311). Both are field results only; neither states a relative Albanese property.
- Library declarations opened at the pins: Tau Ceti `AbelianVariety.IsAlbanese` (`TauCeti/AlgebraicGeometry/AbelianVariety/Albanese.lean`) factors `K`-morphisms only, with no test-scheme families; the carrier `AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`). There is no dual abelian scheme and no relative Albanese property at the pin.
- Cross-roadmap citations resolved: 5 (table above). The id 2.8 was unused at the merge base, and no roadmap on main cited `JacobianChallengePartII §2.8` before this change.
- Duplication: main, the 32 open checkouts and the five open revisions of AbelianSchemesAndArithmeticModuli were searched for a relative or pointed Albanese property over a base. The only match is the consumer's former contract.
- Automatic checks: the worker's run passed every check. A rerun gave 0 on every check of this folder.
- Dependency check: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives nine `declaration uses sorry` warnings (lines 79, 91, 110, 129, 140, 158, 178, 210, 226) and no other message. The file is unchanged since the merge base; the elaborated signatures show no lost binder.
- Record: the head keeps all 8 layers and every unit of the README at the merge base. The only addition is §2.8, at the end of Layer 2, before its Examples.

Overlap check: read JacobianChallenge (Layer F), AbelianSchemesAndArithmeticModuli (A2.2 and its open revisions) and RelativeJacobiansAndIntegralCurveModels (scope and supplier table). The relative pointed Albanese property is stated nowhere else. JacobianChallenge F.1 owns the field case and AbelianSchemesAndArithmeticModuli A2.2 owns duality and biduality; §2.8 cites both. Nothing is shared.

Source independence: changed passages only. 6 passages (the statement of §2.8, its uniqueness route, its existence route, its Checks, the Dependencies sentence and the downstream entry) were compared with 1 source (`milne-jv`, Proposition 6.1 and proof). No wording is shared beyond standard terms, and the route differs from Milne's: biduality against symmetric powers. §2.8 cites no source locator, so there was no largest share to compare. The arrangement was not compared because no layer was added, removed or reordered.

Research link: §2.8 is the version over a base of the Albanese property of the Jacobian (Milne, *Jacobian Varieties*, 1986, Proposition 6.1). SheafConvolutionOnAbelianVarieties §9.2 uses it for period finiteness by Torelli. The README places Layers 2–5 under Yuan (2021) and Dimitrov–Gao–Habegger (2021). This rests on the README and `milne-jv` §6.

## Not verifiable

- Nothing in the change needs a text that could not be read. The three `uncertified` sources of untouched sections (Zhang, Serre, Mumford–Fogarty–Kirwan) lie outside the change and were not reopened.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review (so that no change elsewhere merges unreviewed) flagged, on a rerun made without this pull request's list of folders, 25 changes in other folders of the pull request (consumer citations and supplier units). Those folders belong to the pull request, and each has its own review.

## Source issues

- none

## For the human reviewers

- none
