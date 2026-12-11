# Review of JacobianChallengePartII (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `88b1f7a`. The folder is identical to the head the previous review read; this round re-derived the new §2.8 (the pointed Albanese property over a base) from the sections it cites, and checked the sentence added to Layer 2's Dependencies, the new downstream-consumer entry, every supplier citation of §2.8 and the consumer's use of it. The statement, both proof routes and the three Checks are correct; the formula `h = κ_A⁻¹ ∘ (u⁻¹ ∘ φ^*)^∨ ∘ κ_J` type-checks and was computed on `φ = i`, on `[n] ∘ i`, on a pointed elliptic curve and over a disconnected base. Accepted with no findings; two small corrections (one on untouched text) and one format note, all carried over from the previous review and none blocking. Nothing is left for a human to decide.

## C01 — The exact supplier contracts do not name the dual map and the biduality that §2.8 uses

A reader of `## Exact supplier contracts` cannot see that the roadmap now consumes two more declarations of AbelianSchemesAndArithmeticModuli A2.2. The *Needs:* line of §2.8 (line 364) cites `AbelianScheme.dualMap` and `AbelianScheme.bidual`, and the formula for `h` is built from them; the A2 row of the table under "From relative moduli and comparison roadmaps" (line 1178) lists the dual with its Poincaré bundle, `normalizedPoincare`, the Mumford map, `Polarization` and the graph bundle only. A row added at the end of that table would complete it, for example: `| AbelianSchemesAndArithmeticModuli §A2.2 (for §2.8) | AbelianScheme.dualMap, the dual of a homomorphism by pullback of rigidified bundles, contravariant; AbelianScheme.bidual, the evaluation isomorphism A ≅ A^∨∨, natural in A. |`

## C02 — Untouched text: `README.md`, Scope and ownership, the "Owned here" paragraph (line 1100) does not list §2.8

The paragraph lists what Layer 2 owns: the Abel maps, their pointed factorization, the closed immersion, finiteness and the difference morphism with its description as an Abel map over `X`. A search for the owner of the pointed Albanese property over a base that reads this paragraph does not find §2.8. This pull request rightly leaves the paragraph alone; in a separate pull request, "and the pointed Albanese property over a base" after "its description as an Abel map over `X`" would complete it.

## N01 — The new downstream-consumer entry (line 1075) identifies the consumer by the title of its supplier subsection, where the neighbouring entries name the section that uses the result; "*SheafConvolutionOnAbelianVarieties* §9.2 (surface period finiteness by Torelli)" would match them.

## Verified sound

Previous review (at `bcc3230`, the same folder text): no findings. Its C01, C02 and N01 are not repaired (lines 1178, 1100 and 1075 are unchanged) and are carried above; none blocks.

| Statement | Instances | Computed, one side | Computed, other side | Result; change |
| --- | --- | --- | --- | --- |
| §2.8 formula, types | general | `φ^* : A_T^∨ → J_T`, `u⁻¹∘φ^* : A^∨ → J^∨`, dual `J^∨∨ → A^∨∨` | `κ_J : J → J^∨∨`, `κ_A⁻¹ : A^∨∨ → A`; composite `J_T → A_T` | well typed; none |
| §2.8 formula (Check 1) | `A = J`, `φ = i` | `φ^* = i^* = u` (§1.4: `u` is the pullback along the degree-one Abel map) | `h = κ_J⁻¹∘(u⁻¹u)^∨∘κ_J = id`, `h∘i = i` | holds; pins the sign: `−u` would give `h = −id` |
| §2.8 formula | `A = J`, `φ = [n]∘i`, `n = 0, −1, 2` | `φ^* = u∘[n]^∨ = u∘[n]`, `h = κ⁻¹∘[n]^∨∨∘κ = [n]` | `h∘i = [n]∘i`; `n = 0` gives `h = 0` | holds; none |
| §2.8 formula | elliptic `E`, `c₀ = 0`, `A = E`, `φ = id` | `i` an isomorphism, `φ^* = id`, `h = κ_E⁻¹∘(u⁻¹)^∨∘κ_J = i⁻¹` (naturality, `u = i^∨`) | `h∘i = id = φ` | holds; agrees with JacobianChallenge F.1's elliptic Check |
| Uniqueness route | any `h` with `φ = h∘i_T` | `φ^* = i_T^*∘h^∨ = u∘h^∨`, so `h^∨ = u⁻¹∘φ^*` | A2.2: `h^∨∨∘κ_J = κ_A∘h`, so `h = κ_A⁻¹∘(u⁻¹φ^*)^∨∘κ_J` | correct; none |
| Existence route, comparison of bundles | fibre over `ξ ∈ B^∨(V)` | `(ψ×id)^*P_B` restricts to `ψ_V^*(P_B` on `B × ξ) = ψ_V^*ξ`; trivialised on `x₀ × B^∨` since `ψ(x₀) = e` | `(id×ψ^*)^*𝒫` restricts to the class of the point `ψ^*ξ` of `J`; rigidified by `𝒫` | same class, both rigidified: unique isomorphism by §7.6.1a; none |
| Existence route, restriction to `{x} × B^∨` | `ψ = i`, then `ψ = φ` | `κ_J∘i = u^∨∘β`, so `β = (u^∨)⁻¹κ_J i` lands in `J^∨` | `κ_A∘φ = (φ^*)^∨(u^∨)⁻¹κ_J i = (u⁻¹φ^*)^∨κ_J i = κ_A∘h∘i` | correct; none |
| `φ^*` lands in `J_T` | `A_T^∨` with connected fibres | `φ^*(e) = e`, homomorphism of Picard sheaves | image of a connected fibre through `e` lies in `Pic⁰`; degree 0 | holds; none |
| Hypothesis of §7.6.1a | `X/S` of the conventions; abelian scheme | proper, flat, geometrically integral fibres | `O_T ≅ f_{T*}O` for every `T`, as `sectionPicardSplit` requires | satisfied; none |
| Check 2 (pointedness) | constant `φ = b ≠ e` | `(h∘i)(x₀) = h(0) = e` | `φ(x₀) = b` | Check true and tests the hypothesis; none |
| Check 3 (disconnected `T`) | `T = Spec k ⊔ Spec k` | `Hom_T(J_T, A_T) = Hom(J, A)²`, `h = (h₁, h₂)` | one `k`-homomorphism would force `h₁ = h₂` | true and discriminating; none |
| Degenerate `A` | `A = S` (relative dimension 0) | `A^∨ = S`, `φ^* = 0`, `h = 0` | the only pointed `φ` is the zero section; `h∘i = φ` | holds; none |
| Field sentence against JacobianChallenge F.1 | `S = T = Spec k` | F.1: `a(x) = O(x − x₀)`, `φ = b_A⁻¹∘(q⁻¹f^*)^∨∘b_J` | §2.2: `i_{O(x₀)}(x) = [Γ_x − x₀]`; same formula with `q = u` | agree; none |
| Dependencies sentence (line 378) | §2.8's *Needs:* | §1.4, A2.2 (`dualMap`, `bidual`), §7.6.1a | the sentence names exactly these | true, no statement or instruction; none |
| Downstream entry (line 1075) | consumer at this head | its §9.2 *Needs:* and its supplier subsection cite `JacobianChallengePartII §2.8` | consumer's reduced connected `T`, constant `A`: a special case | true; N01 |
| A2 contract row (line 1178) | §2.8's *Needs:* | row: dual, Poincaré, `normalizedPoincare`, Mumford map, `Polarization`, graph bundle | §2.8 also uses `dualMap`, `bidual` | omission; C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.8 | AbelianSchemesAndArithmeticModuli §A0.1 (`AbelianScheme`) | yes, on main | yes | the carrier is also in pinned Tau Ceti (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`) |
| §2.8 | AbelianSchemesAndArithmeticModuli §A2.2 (`dual`, `dualMap`, `poincare`, `bidual`) | yes, on main | yes: dual map by pullback, contravariant; `κ_A` an isomorphism with `f^∨∨∘κ_A = κ_B∘f`; base change of the dual; evaluation biduality compatible with base change | covers the uniqueness and base-change steps |
| §2.8 | AlgebraicModuliForArithmeticGeometry §7.6.1a (`sectionPicardSplit`) | yes, on main | yes: `Pic_{X/B}(T) ≅ ker σ_T^*` when `O_T ≅ f_{T*}O` for all `T` | hypothesis holds for `X` and for abelian schemes |
| §2.8 (statement) | JacobianChallenge §F.1 | yes, on main | yes: field Albanese property with the same biduality formula | comparison only |
| §2.8 | §§1.2, 1.3, 1.4, 2.2 of this roadmap | yes | yes: §1.4 gives `u = i_β^*`, an isomorphism compatible with base change; §2.2 gives `i_{O(x₀)}` and its base change | internal |
| line 1075 | SheafConvolutionOnAbelianVarieties §9.2 | yes, at this head | yes | consumer's case is a special case |

Downstream use: SheafConvolutionOnAbelianVarieties §9.2, factorization of a pointed family `C × T → A × T`, 5 clauses: pointed smooth projective geometrically connected curve of genus ≥ 1 over `k` → field sentence of §2.8 (§§1.2, 2.2); reduced connected `T` → §2.8 for every `k`-scheme `T`; constant abelian scheme → `A` over `S = Spec k` (A0.1); unique homomorphism → §2.8 (A2.2, §1.4); base change in `T` → last clause of §2.8 (§1.3).

- Source locators: §2.8 cites no source; it is derived from the sections of its *Needs:* line, and the derivation is written out in its route (rows above). The seeded sample's targets lie in untouched text; of them §1.4 and §2.2 were read as the sections §2.8 rests on, and no source was reopened this round.
- Library declarations opened at the pins: 2. Tau Ceti `AbelianVariety.IsAlbanese` (`TauCeti/AlgebraicGeometry/AbelianVariety/Albanese.lean`, used in `Curves/Genus/Albanese.lean`) is the field property only; `AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`) is the carrier. The pin has no dual abelian scheme (`dualMap`, `bidual` occur only for vector bundles), so §2.8 is not statable in `Suggested.lean` and is not a duplicate of the library.
- Cross-roadmap citations resolved: 5 (table). The id 2.8 does not occur in the README at the merge base, and no roadmap on main cites `JacobianChallengePartII §2.8`.
- Duplication: a search of main and of the open heads for a relative or pointed Albanese property over a base returns only this pull request's §2.8 and its consumer's entry.
- Automatic checks: all passed on this head.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives nine `declaration uses sorry` warnings (lines 79, 91, 110, 129, 140, 158, 178, 210, 226) and nothing else; the file is unchanged since the merge base.
- Record and pull-request text: the head keeps all 8 layers and every unit of the README at the merge base; the only added heading is §2.8, after §2.7 and before Layer 2's Examples. The description's table row "JacobianChallengePartII | §2.8 | SheafConvolutionOnAbelianVarieties" matches the head.

Overlap check: read JacobianChallenge (Layer F), AbelianSchemesAndArithmeticModuli (A2.2) and RelativeJacobiansAndIntegralCurveModels (scope); JacobianChallenge F.1 owns the field Albanese property and AbelianSchemesAndArithmeticModuli A2.2 owns duality and biduality, both cited by §2.8; the property over a base is stated nowhere else; nothing shared.

Source independence: changed passages only; 6 passages (statement, uniqueness route, existence route, Checks, Dependencies sentence, downstream entry) compared with 1 text, JacobianChallenge F.1 on main, the only prior statement of the route: none shared beyond the formula; §2.8 cites no source locator, so there is no largest share; contents not compared (no layer added, removed or reordered).

Research link: §2.8 is the form over a base of the Albanese property of the Jacobian (Milne, *Jacobian Varieties*, Proposition 6.1, as JacobianChallenge F.1 cites it); the README places Layers 2–5 under Yuan's adelic line bundles and Dimitrov–Gao–Habegger's height inequalities. Rests on the README and on JacobianChallenge's README.

## Not verifiable

- Nothing in the change needs a text that could not be read. The sources of the untouched sampled sections were not reopened.

## Source issues

- none

## For the human reviewers

- none
