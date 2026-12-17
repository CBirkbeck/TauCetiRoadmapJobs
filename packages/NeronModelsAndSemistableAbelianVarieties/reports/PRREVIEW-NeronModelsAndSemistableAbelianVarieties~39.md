# Review of NeronModelsAndSemistableAbelianVarieties (pull request #6719 at 0c8e708)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `5f5a1c8`. Accepted with no finding: the ten narrowed citations of AbelianSchemesAndArithmeticModuli (`A0.1–A0.3, A1`, and `A0.1–A0.3, A1.1–A1.2` in 1.8) name the units the citing sections use, the supplier states each of them, the dependency check is clean and `Suggested.lean` elaborates. There are four small corrections, none blocking and all carried over from the previous round, which had no finding: the description's bullet for this folder does not say that the folder now equals `main`; the Tau Ceti contract does not name the pinned `AbelianScheme`; the *Needs:* line of 6.5 omits its AbelianSchemes inputs; and, in untouched text, 3.13 does not cite A0.4. There is no format note and nothing is left for a human to decide.

## C01 — The description's bullet for this folder still presents the narrowing as this pull request's change, though the folder is identical to `main`

A reader of the description expects the merge to change this README, and it will not. The opening paragraph now says that #6292 is merged and `main` holds every section this part adds, and the bullets for AbelianSchemesAndArithmeticModuli and ArakelovGeometryAndAbelianHeights say that their files are `main`'s unchanged. The bullet for this roadmap still reads "narrows its citations `A0.1–A1` to `A0.1–A0.3, A1`, so that they do not take in A0.4" and nothing more. At this head `git diff origin/main HEAD -- TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties` is empty: the ten lines differ only from the merge base `5f5a1c8`. The bullet would be right as "carries main's `README.md` unchanged; compared with the branch's base, its citations `A0.1–A1` are narrowed to `A0.1–A0.3, A1`, so that they do not take in A0.4", in the form of the two sibling bullets.

## C02 — The Tau Ceti contract on a changed line routes abelian schemes over a base only to the roadmap, though the pinned Tau Ceti declares them

In the supplier contract "From Tau Ceti" (line 4538) the changed sentence reads "abelian schemes over a base are `AbelianSchemesAndArithmeticModuli:A0.1–A0.3, A1`". That contract lists what the pinned library supplies, and the README nowhere names the pinned carrier: `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`), a structure with fields `toOver`, `grpObj`, `isProper`, `smooth` and `geometricallyConnected`, which AbelianSchemesAndArithmeticModuli A0.1 describes. The sentence would be accurate as "abelian schemes over a base are `TauCeti.AlgebraicGeometry.AbelianScheme` (AbelianSchemesAndArithmeticModuli A0.1), with the API of A0.1–A0.3 and A1". Optionally, the body of `HasGoodModel` in `Suggested.lean`, which spells out the same four conditions by hand, could be an existential over that structure with the same marking.

## C03 — The *Needs:* line of 6.5 omits the AbelianSchemesAndArithmeticModuli sections its statement cites

An implementer who reads only the *Needs:* line of 6.5 does not see the abelian-scheme inputs. The changed line 3711 cites "ModularCurves Layer 1 and `AbelianSchemesAndArithmeticModuli:A0.1–A0.3, A1`" for the statement that the smooth proper Weierstrass scheme is an abelian scheme; the *Needs:* line (3716–3717) lists 1.8, 2.7, Mathlib, EllipticCurves Layer 4 and ModularCurves Layer 1, and no section of AbelianSchemesAndArithmeticModuli. Through 1.8 the carrier A0.1 is reached, but A1.6, the relative elliptic equivalence that makes the Weierstrass group scheme an abelian scheme of relative dimension one, is not. Appending "AbelianSchemesAndArithmeticModuli A0.1, A1.6" to the *Needs:* line repairs it.

## C04 — Untouched text: `README.md`, 3.13, builds a formal abelian scheme without citing A0.4, the supplier section that defines one

In `RaynaudExtensionComparison` (3.13, line 1550) the quotient of the completed identity component by the lifted torus "is a formal abelian scheme `ℬ̂`": a compatible system of abelian schemes over `R/π^{n+1}`, which is the object of AbelianSchemesAndArithmeticModuli A0.4. The section's *Needs:* names AdicSpacesPartIII F0 and SchemeAndStackFoundations for the formal input but not the owner of the notion, and the README cites A0.4 nowhere. In a separate pull request the *Needs:* of 3.13 and the AbelianSchemesAndArithmeticModuli entry of the scope section could add "A0.4 (formal abelian schemes)"; A0.4 rests only on A0.1 and SchemeAndStackFoundations, so no cycle arises.

## Verified sound

Previous review (round 38, head `e7aaa7a`): no finding. Its four small corrections: C01 partly repaired (the opening paragraph now states that #6292 is merged; the bullet for this folder is unchanged, C01 above); C02, C03, C04 not repaired, the folder being unchanged since that head (C02–C04 above).

| Statement | Instances tried | Values, this README | Values, supplier or source | Result |
|---|---|---|---|---|
| The ten changed citations | counted at base and at head | base `A0.1–A1`: A0.1–A0.3, A1.1–A1.9 with A1.3a (12 units); 0 occurrences left at head, 10 of the new form | head supplier: A0.1–A0.4, A1.1–A1.9, A1.3a, A1.6a; new range excludes A0.4, gains A1.6a | same units used; A0.4 excluded as intended |
| 1.8 `AbelianSchemeModel` | `S = Spec ℤ_p`, `E: y² + y = x³ − x` | `b2 = 0, b4 = −2, b6 = 1, b8 = −1`, `Δ = 64 − 27 = 37`; `p ≠ 37`: abelian scheme, so Néron model | `p = 37`: `c4 = 48` a unit, `ord Δ = 1`, multiplicative; no abelian-scheme model | holds |
| 1.8, field base | `S = Spec K` | restriction is the identity; an abelian variety is its own Néron model | A1.8(2) with `η = S`: the identity map on Hom sets | holds |
| 1.8 *Needs:* A1.8 | smooth `X` over connected Dedekind `S` | uses `Hom_S(X, 𝒜) → Hom_K(X_K, A)` bijective | A1.8(2) states exactly this; source need not be proper or quasi-compact | states what is used |
| 1.9 gluing | `S = Spec ℤ`, the same curve | abelian scheme over `ℤ[1/37]`; complement `{37}` finite | local model at 37: smooth locus of the nodal Weierstrass model | holds |
| 6.5 `EquationGoodComparison` (headline) | the same curve over `ℤ_p`, `ℤ_37` | `p ≠ 37`: `ord Δ = 0`, all three conditions true | `p = 37`: `ord Δ = 1`, nodal fibre, all three false | holds; *Needs:* incomplete (C03) |
| `HasGoodModel` against Tau Ceti `AbelianScheme` (C02) | field by field | body: `Smooth`, `IsProper`, `GeometricallyConnected`, `Nonempty (GrpObj X)`, marking iso | structure: `grpObj`, `isProper`, `smooth`, `geometricallyConnected` on `toOver` | same four conditions plus the marking |
| 3.13 `ℬ̂` against A0.4 (C04) | `T = 0`; split Tate curve | `T = 0`: the reductions of the abelian scheme mod `π^{n+1}`; Tate curve: `B = 0` | A0.4: compatible abelian schemes over the thickenings; the zero family | fits A0.4 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes (head = main) | yes: the A0.1 carrier and group objects of `Over S`; A0.2 field adapters | |
| 1.8 (statement) | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes: the A0.1 definition | |
| 1.8 | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1.1–A1.2 | yes | yes: A1.1 base change, A1.2 rigidity | |
| 1.8 | AbelianSchemesAndArithmeticModuli A1.8 | yes | yes: A1.8(2), the Dedekind bijection | |
| 1.9 | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes: carrier, A1.1 base change | |
| 1.9a | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | |
| 1.9a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.20 | yes | yes: flat closures of generic subgroups over a Dedekind base | line unchanged apart from the range |
| 1.9a | AlgebraicModuliForArithmeticGeometry §5.4 | yes (main) | yes: schematic closure and flat base change | line unchanged apart from the range |
| 6.5 (statement) | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes: A0.1 carrier, A1.6 elliptic equivalence | absent from *Needs:* (C03) |
| 6.5 | EllipticCurves Layer 4 | yes (main; folder untouched by this pull request) | yes: 4.1, Mathlib's reduction predicates on a minimal equation over a discrete valuation ring, each extending `IsMinimal R W` | *Needs:* line unchanged |
| 6.5 | ModularCurves Layer 1 | yes (main; folder untouched by this pull request) | yes: 1.1, the projective Weierstrass model over a ring, proper, and smooth of relative dimension one when the equation is elliptic | *Needs:* line unchanged; the statement's citation of it is unchanged too |
| Layer 1 and Layer 6 Dependencies, scope, Tau Ceti contract | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | Tau Ceti carrier not named (C02) |

- Downstream use: `AbelianSchemeModel` (1.8), 5 clauses: abelian scheme over `S` → AbelianSchemesAndArithmeticModuli A0.1 (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`); connected Dedekind base → Conventions and 1.1; generic fibre → Mathlib `Over.pullback`; extension of generic morphisms → AbelianSchemesAndArithmeticModuli A1.8(2); marked uniqueness → 1.4.
- Source locators checked against the text: none; the changed lines carry no locator.
- Library declarations opened at the pin: `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`).
- Cross-roadmap citations resolved: 12 rows above, against AbelianSchemesAndArithmeticModuli at this head, and EllipticCurves and ModularCurves on `main` (headings A0.1–A0.4, A1.1–A1.9, A1.3a, A1.6a present).
- Record: 6 layers kept; 0 headings removed or added; 0 Lean declarations changed; the folder at this head is byte-identical to `main` (`cb36662`). No file changes outside the four folders the pull request names.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` warnings only, at lines 68, 83, 112 and 124.
- Dependency check: `depcheck: 42 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull-request text: title, opening paragraph, the bullet for this folder and the Checks paragraph read against this head and `main` (C01); the live description's bullet is the same as the quoted one.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations; AbelianSchemesAndArithmeticModuli owns abelian schemes over a base (A0.1) and formal abelian schemes (A0.4), cited here except in 3.13 (C04); nothing else shared, and no object has two owners. No open pull request drops an id this README cites; the two other open pull requests that change this folder merge cleanly with this one.

Source independence: changed passages only; the 10 changed lines are supplier-citation ranges with no source prose, so 0 passages compared with 0 sources; no layer added, removed or reordered, so the contents were not compared.

Research link: the roadmap builds the reduction theory of Bosch–Lütkebohmert–Raynaud (1990) and of Grothendieck's SGA 7 I, Exposé IX (1972): Néron models, semistable reduction, the monodromy criterion; FaltingsFinitenessAndIsogenyTheorems consumes it. Rests on the README's summary, references and downstream consumers.

Scope: mainstream mathematics — headline targets are in Bosch–Lütkebohmert–Raynaud, *Néron Models*, Ergebnisse der Mathematik 21, Springer, 1990, and SGA 7 I, Exposé IX, Lecture Notes in Mathematics 288, Springer, 1972; venues as the README's reference list gives them, publisher pages not opened in this review of a change.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, *Néron Models*, §1.2 Proposition 8, §1.4, §1.5 (locators standing beside the changed lines in 1.8, 1.9 and 6.5): paywalled, no legal open copy; the change does not touch these locators.
- The seeded sample (2.1, 2.7, 2.9, 3.2, 4.5, 4.7, 4.9, 4.14, 5.3h, 5.5, 5.6, 5.7, 6.2, 6.10, 6.14) lies wholly outside the changed and affected passages, and the README flags no locator as unverified; it was not checked in this review of a change.

## Source issues

- none

## For the human reviewers

- none
