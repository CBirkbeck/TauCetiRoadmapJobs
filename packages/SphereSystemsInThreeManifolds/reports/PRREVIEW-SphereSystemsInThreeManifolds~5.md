# Review of SphereSystemsInThreeManifolds (pull request #7149 at 37ef4e8)
**Verdict:** accepted

**Summary.** Accepted: no finding. The change since the previous review is two entries in the list of downstream consumers, naming PositivityOfUniversalPairings and GeometrizationAndItsConsequences with the sections each uses; both lists agree with the needs lines of those roadmaps at their open heads. There is no small correction and one format note, carried over and not blocking; one question for the author is carried over, and one fact for the human reviewers about marked graphs in TrainTracks.

## N01 — CerfTheory §6.3 still opens "Let `M_k` be as in §6.2" although its needs line does not list §6.2

The opening sentence would agree with the needs line as "Let `M_k = #ₖ(S¹ × S²)` (GeometricTopology §1.4)". (Carried over; the CerfTheory text did not change.)

## Questions for the author

- 7.5 cites Baumslag–Taylor, Proposition 1, for "the outer automorphisms acting trivially on `H₁(F_n)` form a torsion-free group". My recollection is that their statement is about automorphisms acting trivially on `F/F′`, a subgroup of `Aut(F_n)`; the outer form needs one more step (if `φ` acts trivially on `H₁` and `φ^k` is inner, then `φ` is inner). Does Proposition 1 cover the outer form, or should the route name that step? The paper is behind a paywall and I could not read it. (Carried over; 7.5 did not change.)

## Deferred findings

- D01 — stands

## Previous findings

- N01 — not repaired: CerfTheory §6.3 opens "Let `M_k` be as in §6.2"; written again as N01 above.
- The question on Baumslag–Taylor: not answered; written again above.

(The previous report had no finding R01, … and no small correction.)

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.3 maximal systems (cited by the new GeometrizationAndItsConsequences entry) | general `(n, s)` with `2n + s ≥ 3`; `M_{2,0}`; `M_{0,4}` | trivalent pieces `P`, spheres `E`: `3P = 2E + s`, `b₁ = E − P + 1 = n`, so `E = 3n − 3 + s`; `M_{2,0}`: `P = 2`, `E = 3`; `M_{0,4}`: `P = 2`, `E = 1` | holds | none |
| 2.3 realization formula (cited by the new PositivityOfUniversalPairings entry) | `S¹ × S²` with the core sphere; with the empty system | one vertex of label `S³`, one loop, `b₁ = 1`: `S³ # (S¹ × S²)`; empty system: label `S¹ × S²`, `b₁ = 0`, same manifold, not adequate | holds | none |

The rows for the statements this change does not touch stand as in the previous review, of `8d345f8`.

- Changed passage: the two new consumer entries, read against the consumers at their open heads. PositivityOfUniversalPairings' needs line reads "SphereSystemsInThreeManifolds §§1.2, 2.1–2.4, 3.2–3.4", which is the list of the entry (1.2, 2.1, 2.2, 2.3, 2.4, 3.2, 3.3, 3.4). GeometrizationAndItsConsequences' needs lines and Dependencies read "SphereSystemsInThreeManifolds §§1.3, 4.2" and "§§4.2, 4.3", which is the list of the entry. The headings of 1.2, 1.3, 2.1, 2.2, 4.2 and 4.3 here carry the subjects the entries give them.
- The change adds no section, target, source, statement or needs line, so no supplier citation is changed and the citation table has no row; consumers are later in the order, and the entries create no supply edge (dependency check below).
- Automatic checks: all pass at this head; the note on `import Mathlib` is not a remark. Dependency check: `depcheck: 55 roadmaps, 189 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The roadmap is not yet listed in the merge order and is placed after its last supplier.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SphereSystemsInThreeManifolds/Suggested.lean` gives 11 `sorry` warnings and nothing else; the file did not change.
- Outside the folder the pull request changes only `TauCetiRoadmap/CerfTheory/README.md` (its own supplier addition, §6.3, with its list lines), unchanged since the previous review.
- The pull request's title and description agree with this head; the change touches nothing they describe.

Overlap check: read GeometrizationAndItsConsequences and PositivityOfUniversalPairings at their open heads (both cite this roadmap and restate nothing of it in the passages read), CerfTheory and GeometricTopology on main, and the open TrainTracks; the change adds no object. Marked graphs: 7.1 here; TrainTracks §4.3 at its head also defines them (for the human reviewers). Nothing else shared.

Source independence: changed passages only; the 2 added entries cite no source and were compared with none (their wording is the roadmap's own section titles); largest share Hatcher–Vogtmann 2004, about 20 of 99 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent. Hatcher 1995 and Culler–Vogtmann could not be read.

Research link: Layers 2–3 are Laudenbach's sum-graph theorems as Calegari–Freedman–Walker (2010) state and use them for the complexity `c₂` of their positivity theorem; Layers 5–8 are Brendle–Broaddus–Putman (2023), Hatcher (1995), Culler–Vogtmann (1986) and Hatcher–Vogtmann (2004, with Wahl 2006) on `Out(F_n)`. Rests on the README's sources, read.

Scope: mainstream mathematics — headline targets in J. Amer. Math. Soc. 23 (2010), Trans. Amer. Math. Soc. (2023), Comment. Math. Helv. 70 (1995), Invent. Math. 84 (1986), Algebr. Geom. Topol. 4 (2004) and 6 (2006), Astérisque 12 (1974); venues read from article headers, the Numdam volume and EuDML records; no author is the pull request's.

## Not verifiable

- Hatcher 1995, Lemma 3.3 (8.3) and its Appendix (7.3): paywalled, no open copy; untouched by this change.
- Baumslag–Taylor, Proposition 1 (7.5): paywalled (see the question).

## Source issues

- none

## For the human reviewers

- TrainTracks (an open new roadmap by another author) defines marked graphs in its §4.3 and lists them as owned there; 7.1 here defines the same object and its Scope claims ownership. TrainTracks is not in the merge order.
