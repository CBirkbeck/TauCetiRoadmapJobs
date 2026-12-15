# Review of PolyhedralAndCubicalComplexesDictionary (pull request #6414 at f742325)

**Verdict:** accepted

**Summary.** Accepted: the roadmap folder is unchanged since the previous review, the description now describes `Suggested.lean`, the build and the paths outside the folder correctly, and the one sentence reworded in the supplier addition AlgebraicTopology §1.7 is true and leaves the statement that 9.2 uses as it was. One small correction (the description states the cubical metric inequality without n ≥ 1) and two format notes carried from the previous review remain, none blocking; the human reviewers have four facts to weigh.

## C01 — The description states d₂ ≤ d₁ ≤ √n·d₂ without the condition n ≥ 1 that the README carries

The description's prose says "On the vertices of a cube complex the ℓ¹ string pseudometric is the combinatorial distance, and d₂ ≤ d₁ ≤ √n·d₂ in dimension at most n." The README's Summary (line 27) and 7.3 (line 944) both say "for n ≥ 1", and the condition is needed: a cube complex of dimension 0 with two vertices has d₁ = d₂ = ∞ between them, while √0·∞ = 0 in the extended reals, so the second inequality fails for n = 0. Adding "for n ≥ 1" after "in dimension at most n" makes the sentence agree with the README.

## N01 — The locator given for strings in 2.2 does not define them

Carried from the previous review; the folder is unchanged. In 2.2 (line 276) the definition of strings and of their infimum is followed by "LR24, §2.1.4, p. 14, where K is given this intrinsic pseudometric". That paragraph of LR24 says only that the cell metrics glue to a complete geodesic metric when there are finitely many shapes. Lea13, Appendix A, p. 23, which 2.2 cites two paragraphs later, defines strings and the pseudometric in these terms; adding it to the parenthesis would give a locator for the definition itself.

## N02 — The kernel statement of AlgebraicTopology §1.7 is statable at the pins and is in no Lean file

Carried from the previous review. The kernel statement of §1.7 has all its carriers at the pins (`TauCeti.TwoCellAttachment.incl`, `FundamentalGroup.map`, `FundamentalGroup.fromPath`, `Subgroup.normalClosure`). Layer 1 of AlgebraicTopology carries no signatures, so nothing requires it; the author would have the choice of appending it to `TauCetiRoadmap/AlgebraicTopology/Suggested.lean`, so that the statement 9.2 rests on is tested by the build.

## Previous findings

The previous review, of `7cbd246`, had no finding (no R01). Its other remarks:

- C01 (description misdescribes `Suggested.lean` and the diff) — repaired: "`Suggested.lean` declares nothing, and its docstring says which carrier each headline lacks"; "the targeted Lake build succeeds with no warning"; both AlgebraicTopology paths are named.
- N01 (locator for strings in 2.2) — not repaired: line 276 still cites LR24, §2.1.4, p. 14 alone; written again above as N01.
- N02 (kernel statement of §1.7 in no Lean file) — not taken up, which was the author's choice; written again above as N02.

## Verified sound

| target | README states | computed here | agrees |
|---|---|---|---|
| AlgebraicTopology §1.7, reworded route sentence (cited by 9.2) | for arbitrary X the route runs in the path component of x in the thickened space, with the traces of the two open sets | the two open sets (complement of the cell centres; complement of X) are subsets of the thickened space, not of Y, so the component must be taken there; thickened space deformation retracts to Y, same π₁ at x | yes |
| AlgebraicTopology §1.7, kernel statement on a non-path-connected X | X = point x ⊔ circle, one cell on the constant loop at x: statement holds | component of x in Y is a disc with boundary collapsed, a 2-sphere: π₁ = 1; π₁(X, x) = 1; normal closure of the trivial class = 1; kernel = 1 on both sides | yes |
| AlgebraicTopology §1.7, normal closure against generated subgroup | w = b⁻¹a⁻¹ba; quotient ℤ² | a·w·a⁻¹ = a b⁻¹ a⁻¹ b, reduced of length 4, ≠ w, ≠ w⁻¹ = a⁻¹b⁻¹ab; powers wᵏ have length 4\|k\|; F₂/⟨⟨w⟩⟩ = ℤ² | yes |
| 7.3 inequality as the description quotes it | d₂ ≤ d₁ ≤ √n·d₂ for n ≥ 1 | n = 0, two vertices: ∞ ≤ ∞ ≤ 0·∞ = 0 false; n ≥ 1, corners of `[0,1]^n`: d₁ = n, d₂ = √n, n = √n·√n | README yes; description lacks n ≥ 1 (C01) |

The rows of the previous review for the untouched statements stand as in that review, of `7cbd246`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 | AlgebraicTopology §1.7 (added by this pull request) | yes, at this head | yes | kernel = normal closure for any X and any index type; presentation for a wedge of circles with given loops; statement unchanged by the rewording |
| AlgebraicTopology §1.7 | AlgebraicTopology §1.3 | yes | yes | based presentation, used for the generation of π₁ of the intersection |
| AlgebraicTopology §1.7 | AlgebraicTopology §1.4 | yes | yes | two-open theorem applied to the two open sets of the thickened space |
| AlgebraicTopology §1.7 | AlgebraicTopology §1.5 | yes | yes | wedge-of-circles free-group equivalence |

- Change since `7cbd246`: 0 lines in the roadmap folder; in `TauCetiRoadmap/AlgebraicTopology/README.md` one sentence of the route of §1.7 ("in Y" becomes "in the thickened space"); in `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` the name `continuous_subtype_val` becomes `continuous_subtypeVal` three times in `properStrongDeformationRetract_of_inverse`.
- Library declarations opened at the pin: `continuous_subtypeVal`, with `continuous_subtype_val` its deprecated alias (`Mathlib/Topology/Constructions.lean`), so the rename changes no statement; `TauCeti.TwoCellAttachment.surjective_map_incl`, `map_incl_fromPath`, `exists_comp_incl_eq_iff` (`TauCeti/AlgebraicTopology/FundamentalGroup/TwoCellAttachment.lean`), `TauCeti.WedgeSum.circleFundamentalGroupMulEquiv`, `TauCeti.ker_vanKampenLift`, `TauCeti.classifyingSpace`.
- Cross-roadmap citations resolved: the 4 rows above; §§1.1–1.7 of AlgebraicTopology are present at this head, §1.7 after §1.6 at the end of Layer 1.
- Elaboration: `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` elaborates with no error and no warning (it declares nothing, so there is no declaration for the one-tactic probe or a signature comparison); `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` elaborates with `sorry` as its only warning, the deprecation warnings gone.
- Dependency check: `depcheck: 31 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass except the one on paths outside the roadmap folder (set aside below).
- The description read against the head, sentence by sentence: it says that the pull request adds the roadmap, names both AlgebraicTopology files and the rename, states the dependency on LengthSpacesAndPointedLimitsDictionary, and says `Suggested.lean` declares nothing; the one disagreement is C01.
- Seeded sample and source locators: no sampled section changed; not reopened in this incremental round.

Overlap check: read LengthSpacesAndPointedLimitsDictionary, CoarseGeometryOfGroupsDictionary, FreeGroupsAndLimitGroups, GraphsOfSpaces, TeichmullerGeometry; nothing shared (as in the previous review; no layer or ownership statement changed, and the overlap facts list no dropped or doubly added id).

Source independence: changed passages only: 1 passage (the reworded route sentence of AlgebraicTopology §1.7) compared with 1 source (Hat02, proof of Proposition 1.26), none shared; largest share HW08, 23 of 97 locators in the layers; contents not compared again (no layer added, removed or reordered; previous result: independent).

Research link: the layers supply the vocabulary in which Lafont–Ruffoni (2024) state special cubulation of strict hyperbolization, Munro (2025) property FW_n for random groups, Linton (2025) and Louder–Wilton (2024) one-relator results, and Marques–Neves (2017) and Zhou (2020) min–max sweepouts; README Downstream consumers table, each locator opened.

## Not verifiable

- [bridson-haefliger] (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): no readable copy; cited only in remarks.
- [HW08]: checked in the previous review against the authors' corrected preprint, whose numbering the README declares, not against the journal pagination.
- [OS24] p. 12 and [JZL25] §2.4 p. 9: outside the sample, not opened.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder flagged both files of `TauCetiRoadmap/AlgebraicTopology/`, because three existing lines of its `Suggested.lean` change; that folder is this pull request's own and has its own review, the change replaces a deprecated alias by the name it aliases, and no statement changes.

## Source issues

- **Misprint** in Zho20 at Appendix A, p. 37: the source says the vertex distance on I(m, k) is 3^k times the sum of \|x_i − y_i\| over i from 1 to k; it should be the sum over i from 1 to m; affects nothing.
- **Misprint** in Zho20 at Appendix A, p. 37: the source says the nearest-vertex map is n(k, l) and then evaluates n(i, j)(x) in the same sentence; it should be one pair of indices throughout; affects nothing.

## For the human reviewers

- The README cites LengthSpacesAndPointedLimitsDictionary 2.1, 3.1, 4.1 and 4.2, which exist only in the open pull request #6314; it must merge first, as the description's merge order says.
- `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` declares nothing: no statement of this roadmap is tested by the build, since neither pinned library has a polyhedral or cube complex.
- Bridson–Haefliger's book was not read (no legal copy); the README uses it only for remarks, through LR24, Lea13 and HW08.
- Besides the new §1.7, the pull request changes three existing lines of `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` (`continuous_subtype_val` to `continuous_subtypeVal`, a deprecated alias at the pin); the description says so; the statement is unchanged.
