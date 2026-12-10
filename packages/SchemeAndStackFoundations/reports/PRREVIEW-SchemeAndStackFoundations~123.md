# Review of SchemeAndStackFoundations (pull request #5133 at 0bd3bce)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `d46e653`, together with the pull request's title and description read against this head. Both small corrections of the previous review are repaired, correctly: the needs line of §2.23a now names §0.4 and the library's finite push-forward statement for the coherence of `q_* F`, and the equality of the weight space with the character eigenspace is no longer a target but is said to hold by definition, which it does at the pin. There are no findings and no small corrections; the two format notes of the previous review stand unrepaired and do not block. The title and description agree with this head for this folder. One fact is left for the human reviewers.

## N01 — "the unit" at the end of the statement of §2.23b reads as a unit of `R`

At line 6323, "Beyond these cases the unit makes no claim on one `k_0` for all characters" follows, by one sentence, "`|G|` is a unit of `R`". "This subsection" would avoid the clash.

## N02 — `## Downstream consumers` names no consumer of §§2.23a–2.23b

AutomorphicBundles §12.24, in this pull request, cites §2.23a for the module eigenparts (its README, lines 5374–5397 and its supplier table, line 5906). A sentence in this README's consumer list would record it.

## Previous findings

- C01 — repaired: "*Needs:* §0.4 (quasi-coherence of `q_* F`), §1.17 …" and "`…isFinitePresentation_pushforward_of_isFinite` (coherence of `q_* F` for `q` finite and `Y` locally Noetherian)", with a matching supplier-contract entry.
- C02 — repaired: the bullet is now `charEigenspaceHomEquiv` alone; the weight space "is `Representation.charEigenspace ρ ψ` by definition. The targets are the equivalence … obtained by transport along that equality, and its naturality".
- N01 — not repaired: "Beyond these cases the unit makes no claim on one `k_0` for all characters" (line 6323); written again as N01.
- N02 — not repaired: `## Downstream consumers` still does not name AutomorphicBundles; written again as N02.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 2.23a: weight space of `(Units.coeHom R).comp ψ` is `charEigenspace ρ ψ` "by definition" | definition and lemma opened at the pin | `charEigenspace := ⨅ g, End.eigenspace (ρ g) (χ g : k)`; `weightSpace_eq_iInf_eigenspace`: `⨅ g, eigenspace (ρ g) (c g)`, `c g = ↑(ψ g)` | same expression; true | none |
| 2.23a `quotientEigenSheaf_coherent`: `q_* F` coherent for `q` finite, `Y` locally Noetherian, `F` coherent | hypotheses of the newly cited library instance | instance needs `[IsLocallyNoetherian Y] [IsFinite f] [M.IsQuasicoherent] [M.IsFiniteType]`; coherent `F` is both; conclusion `IsFinitePresentation` | covered | none |
| 2.23a needs line: §0.4 for quasi-coherence of `q_* F` | `q` finite | §0.4: `f_*` preserves quasi-coherence for `f` quasi-compact, quasi-separated; finite ⇒ affine ⇒ both | covered | none |
| supplier-contract entry for the finite push-forward | wording against the declaration | entry: quasi-coherent, finite type, finite morphism, locally Noetherian target ⇒ finitely presented; declaration: the same four hypotheses | agrees | none |

The rows for the untouched statements stand as in the previous review, of `d46e653`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.23a | EulerSystemsCyclotomicMainConjecture §0.18 | on main, `### 0.18 χ-components` | yes | comparison of carriers, not an input; untouched by the change |
| §2.23a | PadicMeasuresIwasawaAlgebras §4.6 | on main, `### 4.6 Characteristic ideals` | yes | named as not an input; untouched by the change |

- Source locators checked: none added or changed by the diff; the seeded sample's 15 targets lie in untouched text the change does not affect.
- Library declarations opened at the pin (4): `AlgebraicGeometry.Scheme.Modules.isFinitePresentation_pushforward_of_isFinite` (`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/Finite.lean`), `Representation.charEigenspace` (`TauCeti/RepresentationTheory/LinearCharacter/Eigenspace.lean`), `Representation.weightSpace_eq_iInf_eigenspace` (`TauCeti/RepresentationTheory/WeightSpace.lean`), `isQuasicoherent_pushforward` as §0.4 names it.
- Names: the removed target name `charEigenspace_eq_weightSpace` occurs nowhere else in the four folders of the pull request; the supplier-contract line on `charEigenspaceHomEquiv` still reads truly.
- Cross-roadmap citations resolved: 2 (table above), both on main; AutomorphicBundles §12.24 at this head cites §2.23a for left exactness, filtered colimits and flat base change, all still stated.
- Record: against the merge base no layer or item is removed, renumbered or retitled; the two deleted lines are old lines with a sentence appended; no change outside the pull request's four folders. The eight other open pull requests that change this roadmap merge cleanly with it.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 168 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`; the change touches no Lean file, so no padding probe applies.
- The pull request's text against this head: twelve sections in four roadmaps (2 + 4 + 4 + 2 headings counted); for this folder two lettered sections, two old lines changed only by an appended sentence, one reference entry, no Lean declaration changed; `2.24` does occur as a source locator (de Jong 1996, 2.24); every roadmap this folder cites is on main; the statistics quoted (84 dependencies dropped in 29 components, 470 unresolved ids) were recomputed at the merge base and at the head and agree. No sentence is contradicted and no change of this folder is unstated.

Overlap check: read PurityForFlatCohomology, ModularCurves, FunctorOfPoints (main), VirtualFundamentalClassPartII (open) as in the previous review, and EulerSystemsCyclotomicMainConjecture and PadicMeasuresIwasawaAlgebras for the shared object; the module eigenpart carrier is Tau Ceti's `Representation.charEigenspace`, which this roadmap and EulerSystemsCyclotomicMainConjecture §0.18 both name and neither redefines; nothing else shared.

Source independence: changed passages only; 3 passages compared with 0 sources and 2 library docstrings (the reworded bullet of §2.23a and the new supplier-contract entry against the docstrings of `Representation.charEigenspace` and of the finite push-forward instance), none shared beyond the names of the hypotheses; largest share of the locators the pull request adds: silliman-2020, 1 of 1; contents not compared (no layer added, removed or reordered).

Research link: §2.23b is the abstract equivariant lifting statement of Silliman (2020), Proposition 8.2, which that paper uses for its Theorem 8.4, the surjectivity of the constant term on character eigenparts of Hilbert modular forms with group-ring coefficients. Rests on silliman-2020 §8 and the README's reference entry.

## Not verifiable

- none

## Source issues

- **Gap** in silliman-2020 at Proposition 8.2, pp. 37–38: the source says one `k₀` serves all characters `ψ`, while its last step takes `k` large for a sheaf that depends on `ψ`; it should be a `k₀` for each `ψ`, or finitely many characters assumed; affects the proof.

## For the human reviewers

- §2.23b rests on one source, silliman-2020, read as arXiv:2009.14353v2 (28 June 2023) from an operator-held copy. Whether a refereed version exists, and whether its numbering agrees with v2, was not checked.
