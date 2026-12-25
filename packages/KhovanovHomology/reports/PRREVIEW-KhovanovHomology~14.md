# Review of KhovanovHomology (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings remain in this incremental re-review of an unchanged folder. The description now explicitly records the abridged statements, resolving the previous description correction. One small correction and one format note remain, neither blocking; the previous questions about the retained record and the conflicting movie-theorem revision remain for human reviewers.

## C01 — Untouched text: §5.3 and the Tau Ceti supplier list name an absent braiding declaration

A reader cannot resolve `TauCeti.koszulBraiding` in `TauCetiRoadmap/KhovanovHomology/README.md`, lines 1249, 1258 and 2149. It occurs nowhere in either pinned library. The signed interchange is `HomologicalComplex.tensorBraiding`, defined in `TauCeti/Algebra/Homology/Monoidal/Tensor/Symmetry.lean`, line 105; its action on tensor summands is stated at line 112. Replace the name in a separate pull request: these lines are untouched by this PR. This carries forward previous C02.

## N01 — §7.2 refers to a diffeotopy whose construction the abridgment omits

In `TauCetiRoadmap/KhovanovHomology/README.md`, line 1764, “the resulting `TauCeti.Diffeotopy`” would read more clearly as “the ambient `TauCeti.Diffeotopy` of LinkDiagrams §3.2”; that section constructs it at lines 750–757. This is the previous N01, unchanged.

## Previous findings

- R01 — repaired: the earlier restoration remains unchanged; Layers 1 and 8 and §§4.2–4.3, 5.10, 7.1–7.4 retain their ids and statements with LinkDiagrams ownership citations.
- R02 — repaired: the Dependencies paragraphs still repeat “LinkDiagrams” before mixed layer and section lists.
- C01 — repaired: the description now says “In §§7.1–7.3 and Layer 8 it is abridged” and explicitly identifies omitted target clauses.
- C02 — not repaired: `TauCeti.koszulBraiding` remains at README lines 1249, 1258 and 2149; carried as C01 above, for a separate pull request.
- N01 — not repaired: §7.2 still says “the resulting `TauCeti.Diffeotopy`”; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §7.6, cited by the updated description and KnottedSurfaceMovies §4.2 | Disc; cylinder; closed genus-two surface | Movie counts: `1−0+0=1`, `0−0+0=0`, `1−4+1=−2`; homology ranks: `1`, `1−1=0`, `1−4+1=−2` | agree | none |
| §5.3 signed interchange, C01 | Tensor degrees `(1,1)` and `(1,2)` | Required signs: `(-1)^1=−1`, `(-1)^2=1`; native tensor braiding: `−1`, `1` | name correction only | C01 |
| §7.2 collar fixing, N01 | Constant product-cylinder isotopy | Velocity `0`; flow `Φ_t(x)=x`; collar restriction `id=id` | wording only | N01 |

The rows for untouched statements stand as in the previous review of `6596a41`.

- Source locators newly checked: 0; no changed mathematical statement intersects the seeded sample. Prior source checks stand.
- Library declarations opened: `HomologicalComplex.tensorBraiding` and `ιTensorObj_tensorBraiding_hom_f`, `TauCeti/Algebra/Homology/Monoidal/Tensor/Symmetry.lean`, lines 105 and 112; no occurrence of `koszulBraiding` in either pin.
- Changed context checked: LinkDiagrams' added consumer entry changes no supplied statement; GeometricTopology §1.3 supplies the gluing used in §7.6; KnottedSurfaceMovies §4.2 now explicitly lists the already-contracted §7.6.
- Automatic checks supplied for this head: all passed, including the targeted build, dependency check, section check and supplier-gap check; none set aside. Independent dependency rerun: `depcheck: 139 roadmaps, 689 edges, 0 problem(s)`.
- Independent section rerun: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Independent `lake env lean` elaboration passed with five `sorry` warnings only. Eight supplied elaborated signatures retain their binders; the Lean declarations and library pins are unchanged since `6596a41`.
- Title and description checked against the base diff and retained units: the revision, abridgments, supplier replacement and unchanged Lean declarations are accurately described. Outside the ten named folders and the fingerprint record: 0 changed files; the fingerprint report records 0 classification problems.
- Filed text: none found.

Overlap check: prior ownership audit of EquivariantKhovanovHomology, OddKhovanovHomology, AnnularKhovanovHomology, GlNLinkHomologyFunctoriality and KhovanovArcAlgebras stands. Reread affected context in LinkDiagrams, GeometricTopology and KnottedSurfaceMovies: diagrams and collared movies belong to LinkDiagrams, gluing to GeometricTopology, the Euclidean movie theorem and Euler count to KhovanovHomology, and the relative thickened-surface theorem to KnottedSurfaceMovies. No ownership change since `6596a41`; the description explicitly places #7229 before #7143.

Source independence: changed passages only; 0 roadmap passages changed, 0 new source comparisons. No layer was added, removed or reordered, so the previous arrangement check stands (largest share recorded there: Kho99, 11 of 19 parenthetical locators). The revised description records the abridgments in its own words.

Research link: the headlines are invariance, the integral `T(2, m)` computations and crossing minimality of Khovanov homology (Khovanov 2000, after Thistlethwaite), with its local invariance and projective functoriality (Bar-Natan 2005; Jacobsson 2004). These are basic inputs of knot-homology research. This line rests on the README's references and on the texts read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Khovanov, Duke Math. J. 101 (2000), as the README gives it; Bar-Natan, Algebr. Geom. Topol. 2 (2002) and Geom. Topol. 9 (2005); Jacobsson, Algebr. Geom. Topol. 4 (2004), the last three read from their cached first pages.

## Not verifiable

- Prior limitations stand: Carter–Saito (1993) was paywalled; Golubitsky–Guillemin §II.4, Theorem 4.13 was not opened; the cached Kho99 text did not establish its publication venue. No new source-dependent passage requires either text.

## Source issues

- none

## For the human reviewers

- Checks and Examples of Layers 1 and 8 and §§4.2, 7.1–7.3 now stand only in LinkDiagrams; the units here retain ids, statements and declaration names. The previous question about preservation of the record remains.
- Pull request #7143 moves the movie theorem in the opposite direction and conflicts in this README. The description now explicitly orders #7229 first, with #7143 rebased to preserve this direction of supply.
