# Review of CharacteristicClasses (pull request #5314 at c153c4a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 84 lines changed since `081d5ca`, with the pull request's title and description read against this head. The change repairs the earlier small correction in full: C2.1 now describes the oriented Thom-class existence and the unique class prescribed on the fibres as holding at the pin over an arbitrary base, names the two pinned theorems that realize them, and `Suggested.lean` no longer restates them; the two pinned signatures agree binder for binder with the statements removed. No finding, no small correction, and one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — The supplier-table row for C5a.8 (line 3560) names no declaration and points to §5a.8 instead

The sentence under the table says that every declaration named in the table is consumed; listing the Tau Ceti and Mathlib names in the row would let the table be read on its own.

## Previous findings

The review of `081d5ca` had no finding (no R-numbered remark). Its other remarks:

- C01 (C2.1 and the Lean file called the oriented existence a compact-base result and restated two pinned theorems) — repaired: "the existence over an arbitrary base `TauCeti.VectorBundleOrientation.exists_isThomClass`"; both "Prove …" sentences say "realized by the pinned …"; the two restatements are gone from `Suggested.lean`.
- N01 (supplier-table row without names) — not repaired: the row is unchanged (now line 3560); carried as N01 above.

The repair introduced no new problem: C2.1 keeps both statements in full, with hypotheses and conclusion; no phrase "compact base" or "compact-base" remains in C2.1 or in `Suggested.lean`; no README sentence refers to the two removed Lean names.

## Verified sound

The diff changes no target statement of the README; it removes two statements from `Suggested.lean`. Rows for the changed passages:

| statement | instances tried | values computed (README / independent) | result | change |
| --- | --- | --- | --- | --- |
| C2.1: unique class of `H^n(E,E∖0;R,M)` prescribed by o, ω, g, "realized by the pinned `…existsUnique_singularCohomology_thomPair_fiber`" | pinned signature; trivial line bundle over a point, g a generator, K=ℤ and K=ℤ/2 | pinned: `hι, o, ω, g`, R projective, base only a topological space, conclusion identical to the removed statement; o=ω gives g, o=−ω gives −g; distinct over ℤ, equal over ℤ/2 | true; pin realizes it | none |
| C2.1: every oriented bundle has a Thom class with any commutative K, "realized by the pinned `…exists_isThomClass`" | pinned signature; K=ℤ; K=0; Möbius bundle | pinned: `(hι) (o) (K : Type w) [CommRing K]`, no compactness, same conclusion as removed statement; K=0: zero class generates the zero module; Möbius has no orientation, hypothesis empty | true; pin realizes it | none |
| C2.1 route: "directed-union gluing of the classes over finite unions of trivializing open sets" | the consumed declarations | finite-union gluing `…thomPairOver_biUnion` and directed-union gluing `…thomPairOver_iUnion` are both consumed above in C2.1; the pinned proof spreads local fibre classes and glues | consistent | none |
| Module docstring of `Suggested.lean`: C2.1 headline "proved" at the pin, "cited in the README, not restated here" | file at this head | 4 theorems remain (C2.2, C2.3, C2.4a, C7.3a); both pinned names occur in C2.1; `r = dim F` equals `card ι` by `hι` | true | none |
| `eulerClass_eq_zero_iff_exists_ne_zero` (C2.2) after `{ι} [Fintype ι]` left the section variables | elaboration | statement mentions no ι; elaborates with `sorry` as only warning | unaffected | none |
| C1.5a and C2.4a `*Needs:*`: "AlgebraicTopology §8.3 …" for "AT8.3 …" | each cited section in AlgebraicTopology at this head | same ten sections as before (the README defines AT=AlgebraicTopology); all ten headings exist; these lines equal the text on `main` | true | none |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `081d5ca`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.5a | AlgebraicTopology §8.3 | yes, "Absolute Hurewicz" | yes | notation only; same section as before |
| 1.5a | AlgebraicTopology §8.5 | yes, "Whitehead and proper homotopy" | yes | notation only |
| 1.5a | AlgebraicTopology §8.8 | yes, "Nonabelian classifying spaces" | yes | notation only |
| 1.5a | AlgebraicTopology §8.10 | yes, "Ordinary representability" | yes | notation only |
| 1.5a | AlgebraicTopology §8.12 | yes, "Classical EM comparisons" | yes | notation only |
| 2.4a | AlgebraicTopology §6.4 | yes, "Poincaré–Lefschetz duality" | yes | notation only |
| 2.4a | AlgebraicTopology §8.7 | yes, "Smooth-manifold CW type" | yes | consumes the smooth triangulation; CW type by dimension |
| 2.4a | AlgebraicTopology §8.10 | yes, "Ordinary representability" | yes | circle classifying map, as §8.13 also uses it |
| 2.4a | AlgebraicTopology §8.12 | yes, "Classical EM comparisons" | yes | circle as K(ℤ,1), as §8.13 also uses it |
| 2.4a | AlgebraicTopology §8.13 | yes, "Smooth representatives in codimensions one and two" | yes | owns smoothing, parametric and relative transversality, transverse circle classifying map |
| 2.4a | AlgebraicTopology §4.5 | yes, "Cofibrations and CW transport" | yes | cellular approximation stated there |
| 2.4a | AlgebraicTopology §4.6 | yes, "Projective spaces" | yes | projective atlas |
| 2.1 | no other roadmap; pinned Tau Ceti `TauCeti.VectorBundleOrientation.exists_isThomClass`, `…existsUnique_singularCohomology_thomPair_fiber`, `TauCeti.exists_isThomClass_of_two_eq_zero` | yes, `Orientation/ThomClass.lean`, `MayerVietoris/DirectedUnion.lean` | yes | hypotheses as C2.1 gives them |

- Changed passages: 5 README hunks (two `*Needs:*` lines of C1.5a and C2.4a; three passages of C2.1) and 2 hunks of `Suggested.lean` (module docstring; the C2.1 block of two theorems and its section comment removed); against `main` the folder shows 147 insertions and 62 deletions, 2 headings added, no layer removed or retitled.
- Library declarations opened at the pin: `TauCeti.VectorBundleOrientation.existsUnique_singularCohomology_thomPair_fiber` and `TauCeti.VectorBundleOrientation.exists_isThomClass` (`TauCeti/Topology/VectorBundle/Orientation/ThomClass.lean`), `TauCeti.exists_isThomClass_of_two_eq_zero` (`TauCeti/Topology/VectorBundle/MayerVietoris/DirectedUnion.lean`).
- Cross-roadmap citations resolved: 10 sections of AlgebraicTopology at this head (the pull request's own folder), all present; the README's citation search finds none unresolved.
- Roadmap as a record: C2.1 keeps its id, subject and both statements; the two statements left `Suggested.lean` because the pinned library proves them, and the item names the declarations.
- Pull request text against this head: the note "A Tau Ceti name in existing CharacteristicClasses text" states the C2.1 rewording, the removal of `existsUnique_singularCohomology_thomPair_fiber` and `exists_isThomClass_of_orientation` from `Suggested.lean`, and "the file builds with its other four statements", all as the head has them; the table row "CharacteristicClasses | §5a.8, §6.6 | BorelRegulators (tokens kept)" agrees. Nothing about this folder is unstated.
- Automatic checks: all passed on this head (one note on the form of the import header, not a remark). Nothing outside the pull request's ten roadmap folders differs from `main`.
- Dependency check output: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CharacteristicClasses/Suggested.lean` gives four `declaration uses sorry` warnings and nothing else. Seeded sample: none of the sampled targets falls in the changed passages (C1.5a, C2.1, C2.4a).

Overlap check: read TopologicalKTheory, AlgebraicTopology, TangentialBordism; nothing shared (as in the previous review; the change adds no object). The two other open pull requests that change this roadmap merge cleanly with this one.

Source independence: changed passages only; 4 passages (the consumed-declaration sentence, the two "realized by" sentences with the route clause, the module docstring) compared with 0 sources, since they describe pinned declarations and the one text beside them (milnor-stasheff) is not held; largest share of the README's locators: dupont-ccc (uncertified, text not held), by the earlier count about 12 of 70; contents not compared, since the change adds, removes and reorders no layer.

Research link: C6's Chern character and Riemann–Roch statements are those of Atiyah–Hirzebruch (1959); C2.4a is Thom (1954). The new §6.6 fixes the normalization BorelRegulators uses for Borel's regulator (Borel 1977; Burgos 2002, Proposition 9.22, as that roadmap cites them). Rests on the README's references and BorelRegulators' citations.

## Not verifiable

- milnor-stasheff, Theorem 10.4 (cited in the C2.1 route sentence the change rewords): uncertified, no legal text held; not checked.

Automatic checks set aside as false positives: the list of Lean declarations computed for this head reports a declaration named `of` as added; it is the module-docstring line that begins "class of `Hʳ(E, E₀; R, M)`", read as a `class` declaration. The file declares four theorems and nothing else.

## Source issues

- none

## For the human reviewers

- none
