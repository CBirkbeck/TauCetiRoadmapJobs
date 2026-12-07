# Review of GeometricTopology (pull request #3799 at c60030f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 30 lines changed since `e2af70d` finds no finding. The one finding of the previous review is repaired: the genus-zero step of 9.1.3 item 2 now uses a conjugation argument resting only on the disc theorem and isotopy extension of 3.3, and I recomputed it; the wording of 9.4 item 1 on parallel discs is repaired as well. One small correction on untouched text is carried over and one question for the author stays open, neither blocking; the point on unreadable sources is again left to the human reviewers.

## C01 — Untouched text: 3.4 and Scope and ownership assign the proof of Cerf's theorem to GeometricTopology, Part II, whose open head hands it to CerfTheory

In `TauCetiRoadmap/GeometricTopology/README.md`, Layer 3.4 ("Both proofs are GeometricTopology, Part II's", line 1447) and Scope and ownership (line 10589) say that Part II owns the proof of Cerf's theorem. The open head of GeometricTopologyPartII lists Cerf's theorem and `Γ₄ = 0` under what it takes from the CerfTheory roadmap (its scope table row "3.4, Scope" and its `### From the CerfTheory roadmap`). Neither roadmap is on main, so the sentence would say that the proof is outside this roadmap and planned, without naming an owner that does not hold it. This is not part of this change and can go in a separate pull request; since 9.1.3 no longer uses Cerf's theorem, nothing here depends on it.

## Questions for the author

- In the route of 9.1.3 item 2 for `g ≥ 1` (reused in item 3): after cutting along `E`, the induction gives an isotopy of the cut surface `S'` to standard position fixing `∂H'`, but it drags the two plug arcs `(E ∩ V) × [0, ε]` along which `S` is recovered from `S'`, and a stabilizing disc of `S'` may meet them. Why can the stabilizing pair be taken off the plugs, so that "`S` is their boundary sum along `E`, which is `S_k`"? What stopped me: Scharlemann's proof of Theorem 7.1 says only that Waldhausen's theorem and Proposition 3.6 easily show the statement by induction on genus, and Lei's paper could not be read.

## Previous findings

- R01 — repaired: "`F_t = h_t ∘ φ⁻¹ ∘ h_t⁻¹ ∘ φ` is a diffeotopy of `H`, the identity near `∂H`, with `F₀` the identity, and `F₁(S) = S_k`"; the *Needs* line of 9.1.3 no longer lists Layer 3.4.
- C01 — not repaired (untouched text, outside this change): "Both proofs are GeometricTopology, Part II's". Written again as C01 above.
- C02 — repaired: "For every disc system `Δ` of `V` there is a complete disc system, containing one disc of each parallel class of `Δ`, whose boundaries form a meridional pants decomposition adapted to `Δ`", with "parallel" defined.
- Question 1 (the `g ≥ 1` step of 9.1.3 item 2) — unchanged text; asked again above.
- Question 2 (further conflicting pull requests) — answered: the description now names #4628 and #4629 among the pull requests that conflict with this README.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9.1.3 i2, `g = 0` (changed route) | `φ` on `H = D³`, identity near `∂H`, `φ(S) = S_k`; `t = 0`; `t = 1`; `φ = id` | `F₀ = φ⁻¹φ = id`; `supp(h₁φ⁻¹h₁⁻¹) = h₁(supp φ) ⊂ h₁(D) ⊂ U`, `U ∩ S_k = ∅`, so `F₁(S) = h₁φ⁻¹h₁⁻¹(S_k) = S_k`; each factor identity near `∂H` | holds; inputs: disc theorem for arbitrary centres and compactly supported extension, both items of 3.3 | none |
| 9.1.3 i2, remark on Cerf | `Diff(D³ rel ∂) → Diff⁺(S³) → Emb⁺(D³, S³) ≃ SO(4)` | `π₁(Diff⁺(S³)) → π₁(SO(4))` onto, so `π₀(Diff(D³ rel ∂)) → π₀(Diff⁺(S³))` injective | the sentence is true | none |
| 9.1.3 *Needs* | route inputs against the list | Waldhausen (9.1), disc theorem and isotopy extension (3.3), 9.1.1 items 4, 7, 8; no use of 3.4 remains in 9.1.3 | agrees with the route and with the Layer 9 dependencies ("Layer 3.3 (isotopy extension and the disc theorem)") | none |
| 9.4 i1 (changed sentence) | genus 2, `Δ` = two parallel nonseparating discs; `Δ = ∅`; `Δ` = one separating disc | keep one of the two, add 2 discs: 3 cuffs = `3·2 − 3`, 2 balls; standard 3 discs; separating disc + one meridian of each solid torus: 3 cuffs, pants `(c, m, m)` twice | holds; a ball meeting 1 disc is excluded by essentiality, 2 discs by discarding parallels, `k ≥ 4` cut down to 3 | none |
| 9.4 definition of "adapted to `Δ`" against i1 | two parallel discs | one curve per class under cobounding an annulus = one disc per parallel class | consistent | none |
| Lean `exists_meridional_pantsDecomposition_frontier_handlebody` (cited by 9.4 i1) | `g = 2`, `g = 3` | 3 discs; `4 + 2 = 6 = 3·3 − 3` | true; statement untouched | none |

The rows for the untouched statements stand as in the previous review, of `e2af70d`.

- Source locators checked against the text: 2 in scharlemann2002 (Theorem 3.7, line 425, for Waldhausen's theorem used by the changed route; Theorem 7.1 and its proof, lines 966–978).
- README sections opened for the changed passages: 3.3 (relative isotopy extension, the disc theorem for arbitrary centres), 3.4, 9.1, 9.1.1, 9.1.2 (disc system, complete), the Layer 9 dependencies, Scope and ownership.
- Cross-roadmap citations resolved: GeometricTopologyPartII at its open head (Cerf's theorem taken from CerfTheory), for C01. The change adds no citation.
- Dependency check: `depcheck: 50 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, rerun at this head. Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: no errors, 38 `sorry` warnings and nothing else; the file is unchanged since `e2af70d`.
- Record: the change touches only `TauCetiRoadmap/GeometricTopology/README.md`; no heading, layer, item or Lean declaration is removed or renumbered, and nothing outside the folder changes.
- Pull request text: the title and description do not mention the route of the genus-zero step or Cerf's theorem, and the head contradicts no sentence of them.
- Seeded sample: of its targets only 9.1 is relied on by the changed text (Waldhausen's theorem, checked at Theorem 3.7); 9.3 and the others are untouched and stand as previously reviewed.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites and GraphManifolds (open) and KhovanovHomology, TeichmullerGeometry and FourManifolds (main), as in the previous review; the change adds no object. Shared objects and owners unchanged: bigon criterion, GeometricTopology 9.3 item 7 (TeichmullerGeometry §5.5 holds the closed case on its model surface); classification of pants decompositions by dual graph, ComplexCurveModuli §0.1e; Heegaard diagrams and pointed Reidemeister–Singer, HeegaardFloer §6.1 and CombinatorialHeegaardFloer; Bass–Serre trees, FreeGroupsAndLimitGroups §4.7; Cerf's theorem, CerfTheory (open), no longer used by 9.1.3.

Source independence: changed passages only: 2 passages compared with 1 source (scharlemann2002, Theorem 3.7 and the proof of Theorem 7.1), none shared; the conjugation argument and the parallel-disc sentence appear in neither cited text; largest share of the locators in the changed lines: none (the changed lines carry no source locator); no layer is added, removed or reordered, so the contents were not compared.

Research link: the new sections state inputs of current Heegaard-splitting theory as the README's References give them: Casson–Gordon's ∂-reduction lemma (1987), standardness after Waldhausen (1968) and Scharlemann–Thompson (1993), Lei's proof of Reidemeister–Singer (2000), Hatcher–Thurston's pants moves (1980) and Hatcher's pants complex (1999). Rests on the README and scharlemann2002 §§3, 6.4, 7.

## Not verifiable

- Casson–Gordon (1987), Lemma 1.1; Scharlemann–Thompson (1993); Hatcher–Thurston (1980); Farb–Margalit, Proposition 1.7 and Theorem 4.3: settled as uncertified, not readable; none is cited by the changed lines.
- Lei, *On stability of Heegaard splittings* (2000): no legal copy; known only as reported in scharlemann2002 Theorem 7.1.
- Palais, *Extending diffeomorphisms*, and Hirsch, Chapter 8, Theorem 3.1 (the disc theorem of 3.3 that the new route uses): not readable; 3.3 is untouched and derives the statement from pinned declarations.

## Source issues

- **Misprint** in hatcher-pants1999 at the introduction, printed page 1: the source says an A-move replaces `β` by any circle meeting it transversely in two points and disjoint from the other curves; it should require that circle to be essential and not boundary-parallel in the `(0, 4)` piece; affects nothing.

## For the human reviewers

- Not tested: Casson–Gordon (1987), Lei (2000), Scharlemann–Thompson (1993), Hatcher–Thurston (1980), Farb–Margalit and Cerf (1968) could not be read. Their statements in 9.1.1–9.3 were checked only through scharlemann2002 and hatcher-pants1999.
