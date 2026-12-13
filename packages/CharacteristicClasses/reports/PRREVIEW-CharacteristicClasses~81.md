# Review of CharacteristicClasses (pull request #5314 at 081d5ca)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `26cc846`, together with the pull request's title and description read against this head. The change repairs the earlier small correction: C2.1 now names the pinned `TauCeti.exists_isThomClass_of_two_eq_zero` with its own hypotheses (arbitrary base, a commutative ring in which 2=0) and its own file, and the statement elaborates at the pin exactly as C2.1 describes it. No finding; one small correction (the neighbouring oriented existence is still called "compact-base", although the pin proves it over an arbitrary base, so two statements of `Suggested.lean` now close by one library theorem each) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — C2.1 and the Lean file still call `TauCeti.VectorBundleOrientation.exists_isThomClass` a compact-base result; at the pin it holds over an arbitrary base, and so does the unique gluing

A reader of C2.1 (lines 1099–1101 and 1115–1118) is asked to prove that every oriented bundle has a Thom class over an arbitrary base "by the directed-union gluing of the local classes of the compact-base proof", and the same for the unique class prescribed on the fibres. The pinned Tau Ceti already has both, with no compactness: `TauCeti.VectorBundleOrientation.exists_isThomClass` and `TauCeti.VectorBundleOrientation.existsUnique_singularCohomology_thomPair_fiber` in `TauCeti/Topology/VectorBundle/Orientation/ThomClass.lean` (the docstring of each says the base is arbitrary; the base `B` carries only `[TopologicalSpace B]`). On a copy of `Suggested.lean`, `exact TauCeti.VectorBundleOrientation.existsUnique_singularCohomology_thomPair_fiber hι o ω g` closes `existsUnique_singularCohomology_thomPair_fiber` and `exact TauCeti.VectorBundleOrientation.exists_isThomClass hι o K` closes `exists_isThomClass_of_orientation`, with no error. This is text the change does not touch, but it now sits beside a sentence that describes the mod 2 case correctly as realized at the pin, so the two read inconsistently.

The item stays in C2.1 with its statement. The smallest change: say "the existence over an arbitrary base" for "the compact-base existence" at line 1099, add to the two "Prove …" sentences that the pinned declarations realize them (as the mod 2 sentence now does), correct "over a compact base" in the module docstring and in the two declaration docstrings of `Suggested.lean`, and take the two restatements out of `Suggested.lean`, since the library proves them. This can be done here, where C2.1 is already being corrected against the pin, or in a separate pull request.

## N01 — The supplier-table row for C5a.8 (line 3559) names no declaration and points to §5a.8 instead

The sentence under the table says "Every declaration named in this table is consumed"; listing the Tau Ceti and Mathlib names in the row would let the table be read on its own.

## Previous findings

The review of `26cc846` had no finding (no R-numbered remark). Its other remarks:

- C01 (undeclared Thom-class name in C2.1) — repaired: "the mod2 existence over an arbitrary base `TauCeti.exists_isThomClass_of_two_eq_zero` without an orientation for a commutative coefficient ring in which 2=0 (`Orientation/ThomClass.lean`, `MayerVietoris/DirectedUnion.lean`)".
- N01 (supplier-table row without names) — not repaired: the row is unchanged (now line 3559); carried as N01 above.

## Verified sound

The diff changes no target statement; the rows are for the three changed passages of C2.1 and the statements C01 touches.

| statement | instances tried | values computed (README / independent) | result | change |
| --- | --- | --- | --- | --- |
| C2.1 consumes `TauCeti.exists_isThomClass_of_two_eq_zero`: arbitrary base, no orientation, commutative K with 2=0 | pinned signature; K=ℤ/2; K=𝔽₄; K=0 (zero ring); K=ℤ | signature `(K : Type w) [CommRing K] (h2 : (2:K)=0)`, base only a topological space; 2=0 in ℤ/2, 𝔽₄ and 0; 2≠0 in ℤ, hypothesis fails as it must (Möbius) | true; a scratch `example` with these hypotheses is closed by the declaration | none |
| File parenthesis `Orientation/ThomClass.lean`, `MayerVietoris/DirectedUnion.lean` | both files at the pin | oriented existence is in the first, the mod 2 existence in the second; the old `MayerVietoris/Basic.lean` held neither | true | none |
| Route sentence: mod 2 existence over an arbitrary base "realized by the pinned" declaration | declaration docstring and proof | glues local classes by the characteristic-two unique gluing over an arbitrary trivializing cover; no compactness assumed | true | none |
| Möbius Check: with ℤ/2 the pinned mod 2 existence gives a Thom class, with ℤ none exists | Möbius bundle over the circle, K=ℤ/2 and K=ℤ | 2=0 in ℤ/2, so a class exists; pinned `TauCeti.not_exists_isThomClass_moebiusCore` gives none over ℤ; the old wording "compact-base" was true of the circle but named no pinned result | true | none |
| `exists_isThomClass_of_orientation` and `existsUnique_singularCohomology_thomPair_fiber` (C2.1 headlines, untouched) | one-tactic probe on a scratch copy | each closed by `exact` with the pinned theorem of `Orientation/ThomClass.lean`; a deliberately false `example` in the same file errors, so the probe does elaborate | hold at the pin, already proved there | C01 |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `26cc846`.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| C2.1 (changed passages) | no other roadmap; pinned Tau Ceti `TauCeti.exists_isThomClass_of_two_eq_zero` | yes, `TauCeti/Topology/VectorBundle/MayerVietoris/DirectedUnion.lean` | yes | hypotheses as C2.1 gives them |

- Changed passages: 3 hunks in C2.1 (consumed declaration and its files; the route sentence; the Möbius Check), 8 lines added and 6 removed; against `main` the folder shows 129 insertions and 6 deletions, 2 headings added, no layer removed or retitled, no Lean declaration changed.
- Library declarations opened at the pin: `TauCeti.exists_isThomClass_of_two_eq_zero` (`MayerVietoris/DirectedUnion.lean`), `TauCeti.VectorBundleOrientation.exists_isThomClass` and `…existsUnique_singularCohomology_thomPair_fiber` (`Orientation/ThomClass.lean`), `TauCeti.not_exists_isThomClass_moebiusCore` (`Thom/Moebius.lean`); `exists_isThomClass_of_compactSpace` occurs nowhere in the folder any more.
- Pull request text against this head: the title (17 = 15 declarations turned into citations + 2 that ChromaticHomotopyTheory states itself) and the sentences on this folder agree with the head: the table row "CharacteristicClasses | §5a.8, §6.6 | BorelRegulators (tokens kept)"; the first bullet's "the existing item C2.1 of CharacteristicClasses" changed for a name the pin lacks; the note "A Tau Ceti name in existing CharacteristicClasses text", which gives the old and new names, hypotheses and files, the route sentence and the Check's wording as the head has them, and "What C2.1 asks to prove is unchanged" (the diff changes no "Prove" clause). Nothing about this folder is left unstated.
- Automatic checks: all passed on this head (one note on the form of the import header, not a remark). Nothing outside the pull request's ten roadmap folders differs from `main`.
- Dependency check output: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CharacteristicClasses/Suggested.lean` gives six `declaration uses sorry` warnings and nothing else; the file is unchanged.
- Seeded sample: none of the sampled targets falls in the changed passages (all in C2.1); the only source the changed text stands beside is Milnor–Stasheff Theorem 10.4 (see Not verifiable).

Overlap check: read TopologicalKTheory, AlgebraicTopology, TangentialBordism; nothing shared (as in the previous review; the change adds no object). The other open pull requests listed as changing this roadmap either merge cleanly with this one or conflict only in other folders.

Source independence: changed passages only; 3 passages (the consumed-declaration sentence, the route parenthesis, the Möbius Check) compared with 0 sources, since they describe pinned declarations and cite no text; largest share of the README's locators: dupont-ccc (uncertified, text not held), by the earlier count about 12 of 70; contents not compared, since the change adds, removes and reorders no layer.

Research link: C6's Chern character and Riemann–Roch statements are those of Atiyah–Hirzebruch (1959); C2.4a is Thom (1954). The new §6.6 fixes the normalization BorelRegulators uses for Borel's regulator (Borel 1977; Burgos 2002, Proposition 9.22, as that roadmap cites them). Rests on the README's references and BorelRegulators' citations.

## Not verifiable

- milnor-stasheff, Theorem 10.4 (cited by the untouched sentence of C2.1 that the changed route parenthesis extends): uncertified, no legal text held; not checked.

## Source issues

- none

## For the human reviewers

- none
