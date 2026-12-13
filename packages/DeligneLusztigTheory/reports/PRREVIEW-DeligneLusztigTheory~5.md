# Review of DeligneLusztigTheory (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 44 lines changed since 61d121e, and no finding remains. The change renumbers the citations of the rational Borel pairs, rational maximal tori and Lang torsor from ReductiveGroups §§7a.1–7a.3 to §§7a.4–7a.6; at this head §§7a.1–7a.3 are the sections `main` already has (the q-Frobenius, Lang's theorem, fixed-coset lifting) and §§7a.4–7a.6 are this pull request's additions, each stating what the citing sections use. The description now gives the right section numbers. There is one format note carried over, not blocking; the two points for the human reviewers stand as before.

## N01 — The page of the Dudas–Michel locator in §1.1 covers the definition but not the models

In §1.1 (line 114), "Definition 14.2 and the models after it, p. 61": the definition is on p. 61 (DudasMichel2015 line 2709), the two alternative models are on p. 62 (DudasMichel2015 lines 2726–2728). "pp. 61–62" would be exact.

## Questions for the author

- §2.12 (d) allows a sign `ε ∈ {±1}`, and `exists_shintaniCorrespondence` asks for `A^d = 1` with `ε = 1 ∨ ε = −1`. For even `d` the sign can be absorbed into `A`; for odd `d` it cannot. Does Shintani's Theorem 1 give `ε = 1` for a suitable extension when `d` is odd? The statement as written is true either way. I could not read Shintani 1976: the sources service found no open copy.

## Previous findings

- C01 — repaired: the description now reads "the sections added here to ReductiveGroups (§§7.5, 7a.4–7a.6, 7b.1, 7c.1, 7C.6 and Layers 7h and 7i: centralisers of semisimple elements, rational Borel pairs and maximal tori, …)".
- N01 — not repaired: §1.1 still reads "Dudas–Michel 2015, Definition 14.2 and the models after it, p. 61"; written again as N01 above.
- The previous report had no finding (R); its question on the sign in §2.12 (d) is kept above.

## Verified sound

| Statement | Instances | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| Notation and §1.6 (a), (b): rational Borel pair, rational Bruhat decomposition, `U₀^F` Sylow, cited to ReductiveGroups §7a.4 | `GL₂(𝔽₂)`; `GL₂`, `F` trivial on `W` | §7a.4: `|B₀^F| = q(q−1)² = 2`, cells `2 + 4 = 6 = |GL₂(𝔽₂)|`; `|U₀^F| = q`. §1.6 (a): `Σ_{J,K} ± #(W_J\W/W_K) = 2 − 1 − 1 + 1 = 1` | agrees | none |
| Notation, §1.6 (c), (d), §§1.7, 2.1, 2.4: tori of type `w`, twisted classes and `N_{G^F}(T)/T^F`, cited to §7a.5 | `GL₂`, `w = 1, s`; `q = 2` | §7a.5: classes of tori ↔ `F`-classes of `W`: 2; `|T_s^F| = q² − 1 = 3`, `|T₁^F| = 1`; §2.4: `−R_{T_s}(θ)(1) = (q−1)(q²−1)/(q²−1) = q − 1 = 1` | agrees | none |
| §§1.1, 1.4: Lang map a finite étale `G^F`-torsor, for `G` and for `T`, `ℒ⁻¹(Y)/G^F = Y`, cited to §7a.6 | `𝔾_m`; `T` an `F`-stable torus | §7a.6 hypotheses (smooth, geometrically connected, affine, finite type over `𝔽_q`) hold for `G` and `T`; `𝔾_m`: `t ↦ t^{q−1}`, fibre `μ_{q−1} = 𝔾_m^F`, order `q − 1`; `φ(gtU) = φ(gU)·t⁻¹F(t)` | agrees | none |
| Supplier table row "Layer 7a (§§7a.1–7a.2, 7a.4–7a.6)" | each object of the row | `G^F`: §7a.1; Lang's theorem: §7a.2; Borel pairs and Bruhat: §7a.4; tori and twisted classes: §7a.5; Lang torsor: §7a.6 | agrees | none |

The rows for the untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (Notation) | ReductiveGroups §7a.4 | yes, at this head (heading "7a.4 Rational Borel pairs and the rational Bruhat decomposition") | yes: existence of an `F`-stable pair `(T₀, B₀)`, `W`, `ℓ`, `|Φ⁺|` | this pull request's own addition |
| Conventions (Notation) | ReductiveGroups §7a.5 | yes (heading "7a.5 Rational maximal tori") | yes: torus of type `w` | own addition |
| §1.1 | ReductiveGroups §7a.6, for `G` and `T` | yes (heading "7a.6 The Lang map as a finite étale torsor") | yes: étale, finite, `G^F`-torsor, for smooth geometrically connected groups | Steinberg case through Layer 9E, as before |
| §1.4 | ReductiveGroups §7a.6 | yes | yes: `ℒ⁻¹(Y) → Y` a torsor with quotient `Y` | |
| §1.6 | ReductiveGroups §§7a.4, 7a.5, 7.5, 7c.1 | yes | yes: rational Bruhat decomposition and Sylow subgroup; twisted classes and their centralizers | §§7.5, 7c.1 unchanged |
| §1.7 | ReductiveGroups §§7a.5, 7.5 | yes | yes | |
| Layer 1 Dependencies | ReductiveGroups §§7.5, 7a.4–7a.6, 7c.1, 7C.6 | yes | yes | |
| §§2.1, 2.4 and Layer 2 Dependencies | ReductiveGroups §7a.5 | yes | yes: rational maximal tori of `GL_n` and the twisted classes of the Weyl group | |
| Supplier contracts, ReductiveGroups row | Layer 7a (§§7a.1–7a.2, 7a.4–7a.6) | yes; §§7a.1–7a.3 are on `main` | yes | |
| `Suggested.lean` docstring | ReductiveGroups §7a.5 | yes | yes | comment only |
| §1.1 | SchemeAndStackFoundations §§1.1, 1.15 | yes, on `main` (headings "1.1 Descent of quasi-coherent modules and of sheaves", "1.15 Torsors, torsor classes and the multiplicative group") | yes: torsors under a flat affine group, local triviality and descent, as the `T^F`-torsor step uses | citation untouched by the change; only the ReductiveGroups items of this line changed |
| §1.4 | EtaleCohomologyFoundations §§F.2.5, F.2.5a, F.2.7 | yes, at this head (headings "F.2.5 Compact-support cohomology", "F.2.5a Compact-support cohomology of a quotient by a finite group", "F.2.7 Compact-support projection and Künneth") | yes: `H_c`, `H_c(X/Γ) ≅ H_c(X)^Γ` for quasi-projective `X`, Künneth | citation untouched by the change |
| §1.4 | EtaleDualityAndPerverseSheaves §7.6 | yes, at this head (heading "7.6 Lefschetz numbers of finite-order automorphisms") | yes: integrality and `Lef(g) = Lef(g⁻¹)`; additivity over filtered stratifications, finite schemes, Künneth and quotient formulas; `Lef(g, X) = Lef(g, X^T)` and affine fibrations, each under the name §1.4 cites | citation untouched by the change |
| §1.6 | InductionRestriction Layer 3 (the roadmap InductionRestriction in the RepresentationTheory family) | yes, at this head (heading "Layer 3: the Mackey decomposition formula") | yes: the Mackey decomposition for subgroups `H`, `K` of a group, as an isomorphism (3a) and for characters (3b) | citation untouched by the change |
| §2.1 | ClassicalArithmeticCompletion §3.59 | yes, on `main` (heading "3.59 Similarity of matrices is classified by invariant factors") | yes: over any field, two `n × n` matrices are similar iff they have the same invariant factors | citation untouched by the change |

- Changed passages read: all 20 changed README lines and the 2 docstring lines; no citation of ReductiveGroups §§7a.1–7a.3 in the old sense remains (the only mention of §§7a.1–7a.2 is the supplier row, for the Frobenius and Lang's theorem, which those sections state).
- Seeded sample: §§1.1, 1.4, 2.1 fall in the changed lines (routes and `*Needs:*`); no source locator changed. The Dudas–Michel locator of §1.1 was read again (DudasMichel2015 lines 2709–2730).
- Cross-roadmap citations resolved: 15 (table above). ReductiveGroups Layer 7a at this head has §§7a.1–7a.6; `main` has §§7a.1–7a.3, untouched in number and subject.
- The pull request's text: the paragraph on the new roadmap (11 + 11 sections; Layer 2 is §§2.1, 2.2, 2.4–2.12) and the section numbers in the paragraph on FiniteReductiveGroups agree with this head.
- Automatic checks: all passed. Dependency check output: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Nothing outside `TauCetiRoadmap/` differs from the merge base with main.
- Elaboration: `Suggested.lean` gives 19 `sorry` warnings and nothing else; no `set_option`; the diff changes only two docstring lines, so no signature changed.
- Overlap check: read FiniteReductiveGroups, IntegralRepresentationsOfGeneralLinearGroups, CharacterTheory, PSHAlgebras; nothing shared beyond what the previous reviews recorded (Deligne–Lusztig and Green theory: owner DeligneLusztigTheory, FiniteReductiveGroups cites it). The two ids the overlap report lists as added twice (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7) are not cited by this roadmap.

Source independence: changed passages only: 2 passages compared (the §1.1 route sentence on the Lang torsor, the Notation paragraph) with DudasMichel2015, none shared; no layer added, removed or reordered; largest share DeligneLusztig1976, 15 of about 120 locators, which could not be read.

Research link: Layer 1 is Deligne–Lusztig 1976, the basis of Lusztig's classification of the characters of finite reductive groups (DudasMichel2015 §15.1, Theorem 15.13). Layer 2 is Green 1955, Kondo 1963, Shintani 1976 and Howlett–Lehrer 1980 for `GL_n(𝔽_q)`, consumed by FiniteReductiveGroups and BaseChangeAndGaloisRepresentationsForUnitaryGroups. Rests on the README and DudasMichel2015.

## Not verifiable

- DeligneLusztig1976, Green1955, Kondo1963, Shintani1976 and HowlettLehrer1980 remain unread, as in the previous review; no changed line alters a locator into them.
- The description was read as quoted for this review; a later edit of it was not seen.

## Source issues

- none

## For the human reviewers

- The decision on sections moving from the family to general roadmaps was applied: FiniteReductiveGroups' Deligne–Lusztig and Green sections are stated in full here as Layers 1 and 2, and every section it cites here exists.
- Not tested: the source with the largest share of locators, DeligneLusztig1976 (15 mentions), could not be read legally; its wording and table of contents were not compared with Layer 1.
