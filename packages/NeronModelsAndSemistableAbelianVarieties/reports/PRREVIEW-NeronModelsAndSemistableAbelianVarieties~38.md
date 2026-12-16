# Review of NeronModelsAndSemistableAbelianVarieties (pull request #6719 at e7aaa7a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `5f5a1c8`. Accepted with no finding: on all ten changed lines the narrowed citations of AbelianSchemesAndArithmeticModuli (`A0.1–A0.3, A1`, and `A0.1–A0.3, A1.1–A1.2` in 1.8) name the same supplier units as before, and the supplier states what each citing section uses. There are four small corrections, none blocking: the description is out of date, because #6292 has merged these same hunks and this folder at this head is byte-identical to `main`; the Tau Ceti contract does not name the pinned `AbelianScheme`; the *Needs:* line of 6.5 omits its AbelianSchemes inputs; and, in untouched text, 3.13 does not cite A0.4. There is no format note, and nothing is left for a human to decide.

## C01 — The description says #6292 stays open, but it has merged with these hunks, so this folder no longer differs from `main`

A reader of the description expects this pull request to bring the narrowed citations to `main`, but `main` already has them. The description's opening says "#6292 stays open meanwhile; once this part is merged and `main` is merged there, it no longer carries these hunks". Instead, `main` gained commit `7c87638` (#6292), which makes the same ten-line change to this README. `git diff origin/main HEAD -- TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties` is empty. The bullet "NeronModelsAndSemistableAbelianVarieties narrows its citations `A0.1–A1` to `A0.1–A0.3, A1`" therefore describes a change that is already on `main`. Merging `main` into the branch removes this folder from the diff. That merge conflicts in the three other READMEs, which have their own reviews. The fix is to replace the sentence with "#6292 has merged with these hunks; after `main` is merged in, this pull request no longer changes NeronModelsAndSemistableAbelianVarieties", and to drop or mark the NeronModels bullet in the same way.

## C02 — The Tau Ceti contract on a changed line routes abelian schemes over a base only to the roadmap, though the pinned Tau Ceti declares them

In the supplier contract "From Tau Ceti", lines 4538–4539, the changed sentence reads "abelian schemes over a base are `AbelianSchemesAndArithmeticModuli:A0.1–A0.3, A1`". This contract lists what the pinned library supplies, but the README nowhere names the pinned carrier. The pinned Tau Ceti declares `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`), a structure on `Over S` with fields `grpObj`, `isProper`, `smooth` and `geometricallyConnected`. AbelianSchemesAndArithmeticModuli A0.1 records it on its *In Tau Ceti:* line. The sentence would be accurate as "abelian schemes over a base are `TauCeti.AlgebraicGeometry.AbelianScheme` (AbelianSchemesAndArithmeticModuli A0.1), with the API of A0.1–A0.3 and A1". There is an optional, untouched follow-up: the body of `HasGoodModel` in `Suggested.lean` (line 101) spells out the same four conditions by hand, and it could be written as an existential over that structure with the same marking.

## C03 — The *Needs:* line of 6.5 omits the AbelianSchemesAndArithmeticModuli sections its statement cites

An implementer who reads only the *Needs:* line of 6.5 does not see the abelian-scheme inputs. The changed line 3712 cites "ModularCurves Layer 1 and `AbelianSchemesAndArithmeticModuli:A0.1–A0.3, A1`" for the statement that the smooth proper Weierstrass scheme is an abelian scheme. The *Needs:* line (3717–3718) lists 1.8, 2.7, Mathlib, EllipticCurves Layer 4 and ModularCurves Layer 1, but no section of AbelianSchemesAndArithmeticModuli. Through 1.8 the carrier A0.1 is reached, but A1.6, the relative elliptic equivalence that turns the Weierstrass group scheme into an abelian scheme, is not. The *Needs:* line is unchanged by this pull request. The fix is to append "AbelianSchemesAndArithmeticModuli A0.1, A1.6" to it, or the range the statement cites.

## C04 — Untouched text: 3.13 builds a formal abelian scheme but does not cite A0.4, the supplier section that now defines one

In `RaynaudExtensionComparison` (3.13, line 1550), the quotient of the completed identity component by the lifted torus "is a formal abelian scheme `ℬ̂`". Its levels over `R/π^{n+1}` are abelian schemes with compatible transition isomorphisms. That is exactly a FormalAbelianScheme over `Spf R` in the sense of AbelianSchemesAndArithmeticModuli A0.4, now on `main`. When `T = 0` it is A0.4's FormalAbelianScheme.ofAbelianScheme along `(π)`. The section's *Needs:* names AdicSpacesPartIII F0 and SchemeAndStackFoundations §§4.8–4.10 for the formal input, but not the owner of the notion. The change explicitly keeps A0.4 out of this README's citations, so 3.13 remains the one place that uses the object without citing it. In a separate pull request, 3.13's *Needs:* (and the AbelianSchemesAndArithmeticModuli entry of the scope section) could add "A0.4 (formal abelian schemes)". This would not cycle: A0.4 rests only on A0.1 and SchemeAndStackFoundations §§4.7–4.8.

## Verified sound

Previous findings: the previous report on this folder (round 37, of another pull request's head) had no finding, no small correction and no format note, so there was nothing to repair.

| Statement | Instances tried | Values, this README | Values, supplier or source | Result |
|---|---|---|---|---|
| The ten changed citations | resolved at merge base and at head | base `A0.1–A1`: A0.1–A0.3, A1.1–A1.9 with A1.3a (12 units) | head `A0.1–A0.3, A1`: the same 12 plus A1.6a; A0.4 excluded; 10 of 10 replaced, 0 left | same units; A1.6a needs only A0.1, A1.1, A1.6 |
| 1.8 `AbelianSchemeModel` (sampled) | `S = Spec ℤ_p`, `E: y² + y = x³ − x` | `b2 = 0, b4 = −2, b6 = 1, b8 = −1`, `Δ = 37`; for `p ≠ 37` the Weierstrass model is an abelian scheme, hence the Néron model | `p = 37`: `c4 = 48` a unit, `ord Δ = 1`, multiplicative, fails GoodReduction as the Check says | holds |
| 1.8, field base | `S = Spec K` | restriction is the identity; every abelian variety is its own Néron model | A1.8 Check: over a field `η = S`, the identity for every smooth source | holds |
| 1.8 *Needs:* A1.8 | smooth `X` over a connected Dedekind `S` | uses `Hom_S(X, 𝒜) → Hom_K(X_K, A)` bijective | A1.8(2): this restriction is bijective; `X` need not be proper or quasi-compact | states what is used |
| 1.9 `SpreadAbelian`, `DedekindGluing` (sampled) | `S = Spec ℤ`, the curve of discriminant 37 | `U = Spec ℤ[1/37]` carries an abelian scheme; the complement `{37}` is finite | local model at 37: the smooth locus of the `I₁` Weierstrass model, component group trivial | holds |
| 6.5 `EquationGoodComparison` (headline) | the same curve over `ℤ_p`, `ℤ_37` | `p ≠ 37`: `ord Δ = 0`, smooth proper Weierstrass scheme, abelian scheme: all three true | `p = 37`: `ord Δ = 1`, nodal fibre, no abelian-scheme model: all three false | holds; *Needs:* incomplete (C03) |
| `GoodIsogeny` (headline) | 11a1 and 11a3, 5-isogenous, over `ℤ_11`, `ℤ_p` | 11a3: `b2 = −4, b6 = 1, b8 = −1`, `Δ = −11`; 11a1: `Δ = −11⁵` | both bad at 11, both good at every `p ≠ 11` | holds |
| `LocalExistence`, `DedekindExistence` (headlines) | the discriminant-37 curve over `ℤ_37`, over `ℤ` | finite-type Néron model, not proper (no abelian-scheme model at 37) | glued model over `ℤ` from `ℤ[1/37]` and the local model | holds; unchanged since `main` |
| `HasGoodModel` against Tau Ceti `AbelianScheme` (C02) | field by field | body: `Smooth`, `IsProper`, `GeometricallyConnected`, `Nonempty (GrpObj X)`, marking | structure: `grpObj`, `isProper`, `smooth`, `geometricallyConnected` on `toOver` | the same four conditions plus the marking |
| 3.13 `ℬ̂` against A0.4 (C04) | `T = 0`; split Tate curve | `T = 0`: the levels of the abelian scheme over `R/π^{n+1}`; Tate curve: `B = 0` | A0.4: FormalAbelianScheme.ofAbelianScheme along `(π)`; the zero family | fits A0.4 |
| A4.5, altered by this pull request, cited at 1146, 1205, 1952, 3998 | connected DVR or field base | towers `A[p^∞]` of height `2g` over connected bases | head: the height is a locally constant function, constant on a connected base | no citing passage breaks |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes (head = main) | yes: the A0.1 carrier and the `Over S` group-object API; A0.2 field adapters | |
| 1.8 (statement) | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes: the A0.1 definition | |
| 1.8 | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1.1–A1.2 | yes | yes: A1.2 (1)–(2), rigidity and commutativity | |
| 1.8 | AbelianSchemesAndArithmeticModuli A1.8 | yes | yes: A1.8(2), the Dedekind bijection | |
| 1.9 | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes: carrier, A1.1 base change | |
| 1.9a | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | |
| 1.9a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.20 | yes (same on main) | yes: closures of generic subgroups are flat over a Dedekind base | cited as the same argument |
| 1.9a | AlgebraicModuliForArithmeticGeometry §5.4 | yes (main) | yes: `DMSchematicClosure.stack` commutes with flat base change and is `Scheme.Hom.image` on schemes | |
| 6.5 (statement) | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes: A0.1 carrier, A1.6 elliptic equivalence | absent from *Needs:* (C03) |
| 6.5 | EllipticCurves Layer 4 | yes (main) | yes: reduction types over local fields | |
| 6.5 | ModularCurves Layer 1 | yes (main) | yes: elliptic curves over a base, Weierstrass coordinates, group law (1.3–1.4) | |
| Layer 1 and Layer 6 Dependencies, scope, Tau Ceti contract | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | Tau Ceti carrier not named (C02) |

- Downstream use: `AbelianSchemeModel` (1.8), 5 clauses: abelian scheme over `S` → AbelianSchemesAndArithmeticModuli A0.1 (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`); connected Dedekind base → Conventions and 1.1; generic fibre → Mathlib `Over.pullback`; extension of generic morphisms → AbelianSchemesAndArithmeticModuli A1.8(2); marked uniqueness → 1.4.
- Source locators checked against the text: none. The changed lines carry no locator; Bosch–Lütkebohmert–Raynaud (1.8, 1.9) is paywalled.
- Library declarations opened at the pin: `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`); `TauCeti/AlgebraicGeometry/GoodReduction/Witt.lean` and `AbelianScheme/Reduction.lean`, which have no good-reduction predicate for abelian varieties.
- Cross-roadmap citations resolved: 12 rows above. AbelianSchemesAndArithmeticModuli A0.1–A1.9 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.20 are byte-identical on `main` and at this head.
- Record: all six layers kept; 0 headings removed or added; 0 Lean declarations changed; the folder at this head equals `main`.
- Automatic checks: all passed; the note on the bare `import Mathlib` is not raised. Elaboration of `Suggested.lean` (`lake env lean`) gives `sorry` warnings only, at lines 68, 83, 112 and 124.
- Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull-request text: the title, the opening paragraph, the NeronModels bullet and "No Lean file changes" were read against this head and `main` (C01).

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli and ArithmeticGaloisRepresentations. AbelianSchemesAndArithmeticModuli owns abelian schemes over a base (A0.1) and formal abelian schemes (A0.4), and this roadmap cites both or should (C04). FaltingsFinitenessAndIsogenyTheorems and ArithmeticGaloisRepresentations hand Néron models, semistable reduction, §§5.0a–5.3i and §6.0 to this roadmap. No object has two owners. No open pull request drops an id this README cites. #5417 merges cleanly in this folder. #4856 conflicts with this pull request only in two other roadmaps' READMEs.

Source independence: changed passages only; 10 changed lines, all supplier-citation ranges with no source prose, so 0 passages were compared with 0 sources. No layer is added, removed or reordered, so the contents were not compared.

Research link: the roadmap builds the reduction theory of Bosch–Lütkebohmert–Raynaud (1990) and Grothendieck's SGA 7 IX (1972), Néron models, semistable reduction and the monodromy criterion. FaltingsFinitenessAndIsogenyTheorems and the abelian-surface modularity consumers use it. The line rests on the README's summary and its downstream consumers.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, *Néron Models* (1990), §1.2 Proposition 8 and Lemma 5, §1.4 Propositions 1–2 and Theorem 3 (the sampled 1.8 and 1.9): paywalled, with no legal open copy; the changed lines do not touch these locators.
- The rest of the seeded sample (1.6, 2.4, 2.7, 4.1, 4.9, 4.10, 4.13, 4.14, 5.0b, 5.1a, 5.3b, 5.7, 6.12) lies outside the changed and affected passages.

## Source issues

- none

## For the human reviewers

- none
