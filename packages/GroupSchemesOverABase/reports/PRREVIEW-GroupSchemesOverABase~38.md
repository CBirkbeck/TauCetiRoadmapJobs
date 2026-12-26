# Review of GroupSchemesOverABase (pull request #8589 at b7db0ce)
**Verdict:** accepted

**Summary.** An incremental re-review of the three lines this folder changed since `6b03e1e`: the route of 4.10 (i) now cites Milne's Proposition 1.26 (a) as "whose proof covers every algebraic scheme", which is what the proof at that locator says, so the one small correction of the previous review that the change answers is repaired. The title and description agree with this folder's change at this head. There are no findings. Accepted with three small corrections and one format note, none blocking, all carried from the previous review; two of the corrections are about old lines that this addition may not edit. Nothing is left for a human to decide.

## C01 — Pull request #7673 adds a different §4.10 to this roadmap, so the second to merge renumbers its addition and its citations

At #7673's head this roadmap gains "4.10 Multiplication by an invertible integer on a connected commutative group scheme" at the same place, and the two heads conflict in both files of this folder. The description already says that whichever merges later renumbers. If that is this pull request, the section becomes §4.11, and with it the citations of GroupSchemesOverABase §4.10 in DivisorClassesOnSurfacesOverFiniteFieldsPartII (the route and *Needs:* line of its §3.6, its Dependencies, its scope paragraph and its supplier contracts) and the label "4.10 (ii)" in the docstring of `exists_abelianQuotient_of_isProper`.

## C02 — Untouched text: the guide to the layers (README, line 54) and the module docstring of `Suggested.lean` (lines 17–33) stop before 4.10

The guide says Layer 4 "ends with Perrin's approximation"; the layer now ends with 4.10. The docstring's list "Headline theorems stated here" stops at 4.9 and does not name `exists_abelianQuotient_of_isProper`. Both are old lines an addition to this folder may not change, so the repair belongs to a separate pull request. One clause in each would do: "… and ends with the Frobenius image and the abelian quotient of a proper group scheme (4.10)"; "4.10, `exists_abelianQuotient_of_isProper`".

## C03 — Untouched text: two Dependencies lines and one *Needs:* line list another roadmap's sections in a form the repository's tools misread

In the Dependencies of Layer 6 (README, lines 1122–1123) and on the *Needs:* line of 7.5 (line 1193), four lists give an id with no sign of its own: "ReductiveGroups §8.1, 9B and Layer 9D", "SchubertGeometry S3 and S7", "EquivariantIntersectionTheory 1.1 and 1.3", "ReductiveGroups §8.2, 9B". The tools that build the merge order read such an id as possibly this roadmap's own and drop it when this roadmap has a section of that number; sections 1.1 and 1.3 exist here, so the edge to EquivariantIntersectionTheory is lost today. These lines are on main and the change leaves them alone, so the repair belongs to a separate pull request: "ReductiveGroups §§8.1, 9B and ReductiveGroups Layer 9D", "SchubertGeometry §§S3 and S7", "EquivariantIntersectionTheory §§1.1 and 1.3", "ReductiveGroups §§8.2, 9B".

## N01 — The roadmap's own lists were not extended for 4.10

Layer 4's Dependencies and the supplier contracts name none of 4.10's suppliers (SchemeAndStackFoundations §§0.23, 0.29 and 4.12, JacobianChallenge §E.2, AbelianSchemesAndArithmeticModuli §A3.1, AlgebraicModuliForArithmeticGeometry §1.4, Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective`); `## Downstream consumers` has no entry for DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6; `## References` has no entry for Brion's notes. One line appended to each would keep them complete.

## Previous findings

- The previous report (this pull request at `6b03e1e`) had no finding. Of its small corrections, its C02 (the Milne locator in the route of 4.10 (i)) is repaired: the route now reads "(Milne, Proposition 1.26 (a), whose proof covers every algebraic scheme)". Its C01, C03, C04 and N01 stand and are written again above as C01, C02, C03 and N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| route of 4.10 (i), the changed sentence: a reduced algebra over a perfect field is geometrically reduced | Milne 1.26 at its locator; `A = k^perf[X,Y]/(Y − t^(1/p)X)`; nonperfect control `k[X,Y]/(Y^p − tX^p)` | (a) is stated for an algebraic group, its proof one line saying the fact holds for all algebraic schemes; first ring `≅ k^perf[X]`, reduced after every extension; control over nonperfect `k` gains `(Y − t^(1/p)X)^p = 0` | the sentence and its locator note are true; perfectness is needed and present | none |
| 4.10 (i), where the sentence is used | `N` the nilradical of `A ⊗ k^perf`, perfect `K ⊇ k` | `(A ⊗ k^perf)/N ⊗ K` reduced, so the nilradical of `A_K` is `N ⊗ K`, same index; image of `a ↦ a^(pⁿ)` reduced once `pⁿ ≥` index | holds | none |

The rows for the untouched statements stand as in the previous review, of `6b03e1e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 | GroupSchemesOverABase §§4.5, 4.6 | yes | yes | own sections |
| 4.10 | SchemeAndStackFoundations §0.23 | yes, at this head | yes: a universal homeomorphism is integral | |
| 4.10 | SchemeAndStackFoundations §0.29 | yes | yes: relative Frobenius, a universal homeomorphism | |
| 4.10 | SchemeAndStackFoundations §4.12 | yes | yes: generic flatness over an integral base | |
| 4.10 | JacobianChallenge §E.2 | yes, on main | yes: abelian varieties and their projectivity | |
| 4.10 | AbelianSchemesAndArithmeticModuli §A3.1 | yes, on main | yes, as a route: surjectiveHom_flat | |
| 4.10 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, on main | yes: relative very ampleness | |
| 4.10 (prose) | GeometricSatakeAndFusion §4.9 | yes, on main | yes: Frobenius images, the algebraically closed case | comparison, not on the *Needs:* line |

- Source locators checked against the text: 1. Milne, Proposition 1.26 (a) with its proof and Example 1.27, in the author's 2017 version that the references name (printed pp. 13–14; milne-iag2017 lines 948–962). The proof of (a) says the fact holds for all algebraic schemes, as the changed sentence now says. The seeded sample does not fall in the changed passage.
- Cross-roadmap citations resolved: 8, as in the table; each heading is there at this head or on main. The contents of those sections were compared with their use in the previous review and the change touches none of them.
- Automatic checks: all passed at this head. Run here: `depcheck: 147 roadmaps, 762 edges, 0 problem(s)` and `sections: 0 finding(s) against ee1648fd958d (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 26 `sorry` warnings, no error. The file did not change since `6b03e1e`.
- Record: since `6b03e1e`, 2 insertions and 1 deletion in the README, inside the route of 4.10 (i); against the merge base, 73 insertions and 0 deletions, one heading, one declaration and one import added; no layer or item removed or renumbered; no fingerprint of this folder changed; nothing changed outside the pull request's own folders and its record file.
- Pull request's text: the title names the roadmap the pull request adds. For this folder the description says a new section §4.10 at the end of a layer, the declaration `exists_abelianQuotient_of_isProper` of §4.10 (ii) with its import, and that another open pull request adds a §4.10 too; the head agrees with each, and the change since `6b03e1e` alters none of it.
- Filed text: none found.

Overlap check: read ReductiveGroups, PurityForFlatCohomology and ReductiveGroupsPartIII, and GeometricSatakeAndFusion §4.9; nothing shared, except that GeometricSatakeAndFusion §4.9 states the algebraically closed case of 4.10 (i), which 4.10 names while owning the statement over every field. Pull request #7673 adds another §4.10 (C01); #6810 also changes this roadmap and merges cleanly with this one.

Source independence: changed passages only; 1 passage (the changed sentence of the route of 4.10 (i)) compared with 1 source (Milne), none shared: the added clause describes the proof in the roadmap's own words. The change adds no locator. Arrangement not compared: no layer added, removed or reordered.

Research link: 4.10 is from Brion's structure theory of algebraic groups (Brion 2017: Lemma 2.9.1, Proposition 2.9.2, proof of Theorem 5.2.2), within the roadmap's SGA 3 relative theory (Demazure–Grothendieck 1970). It supplies the abelian quotient used by DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 towards Jacobian retracts and finiteness of Ш over global function fields. This rests on the README, BRI16 and the consumer's README.

Scope: mainstream mathematics — 4.10 is stated in Brion, *Some structure theorems for algebraic groups*, Proc. Sympos. Pure Math. 94, AMS, 2017. I read the series on the arXiv v3 front page; volume and year are as the references give them. The roadmap rests on SGA 3 (Springer LNM, 1970). No cited author matches the pull request's author.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- **Error** in BRI16 at Lemma 2.9.1 (2), proof, p. 26: the source says an exponent read from the nilpotent elements over `k` makes the image reduced, and extends the field afterwards; it should be read after base change to the perfect closure: for `{Y^(p²) = t^p X^(p²)}` in `𝔾_a²`, `t ∉ k^p`, `n = 1` leaves the nilpotent `Y^p − tX^p` in the image; affects the proof.

## For the human reviewers

- none
