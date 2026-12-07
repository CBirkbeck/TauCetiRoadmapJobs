# Review of GeometricTopology (pull request #3799 at c6806e8)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 28 lines changed since `c60030f`, together with the pull request's title and description, finds no finding. The small correction of the previous review is repaired: Layer 3.4, the overview, Scope and ownership and the module docstring of `Suggested.lean` now give the proof of Cerf's theorem to CerfTheory §5.3 and the proof of the Smale conjecture to DiffeomorphismGroupsOfThreeManifolds Layer 3, and both citations resolve at those roadmaps' open heads and agree with GeometricTopologyPartII's open head. There is one small correction (a clause of the description's summary block that the head now contradicts), one format note and one question for the author carried over, none blocking; the point on unreadable sources is again left to the human reviewers.

## C01 — The description's summary block says the proof ownership of the headline theorems is unchanged, while this head reassigns the proof of the Smale conjecture

The summary block that opens the description ends: "retains its existing scope and headline theorems, including Markov, Mostow rigidity, Kneser–Milnor and Moise, with their proof ownership unchanged." The Smale conjecture is a headline theorem (`smale_conjecture` in `TauCetiRoadmap/GeometricTopology/Suggested.lean`, line 148), and on main the README says "Both proofs are GeometricTopology, Part II's" (Layer 3.4) where this head says "Neither proof is this roadmap's. CerfTheory §5.3 proves Cerf's theorem, and DiffeomorphismGroupsOfThreeManifolds Layer 3 proves the Smale conjecture" (lines 1448–1450). The description's own second paragraph states the change correctly, so the two parts of the description disagree and a reader who stops at the summary is told nothing moved.

The clause would be right as: "with their proof ownership unchanged, except that the proofs of Cerf's theorem and of the Smale conjecture are now named as CerfTheory §5.3's and DiffeomorphismGroupsOfThreeManifolds Layer 3's instead of GeometricTopology, Part II's." The rest of the title and description agrees with the head: six headings and three Lean declarations added, none removed; FreeGroupsAndLimitGroups §4.7 the one new supplier subsection; the eight conflicting pull requests named are the eight whose heads conflict with this README.

## N01 — In 3.4, "Layer 3" and "Layer 3.3" in one sentence belong to two different roadmaps

Line 1449: "DiffeomorphismGroupsOfThreeManifolds Layer 3 proves the Smale conjecture by Hatcher's route from the restriction fibration of Layer 3.3". The restriction fibration is this roadmap's Layer 3.3; §3.3 of DiffeomorphismGroupsOfThreeManifolds is the filling of primitive spheres. "of Layer 3.3 above" or "of this roadmap's Layer 3.3" would remove the doubt.

## Questions for the author

- Carried over, on unchanged text: in the route of 9.1.3 item 2 for `g ≥ 1` (reused in item 3), after cutting along `E` the induction gives an isotopy of the cut surface `S'` to standard position fixing `∂H'`, but it drags the two plug arcs `(E ∩ V) × [0, ε]` along which `S` is recovered from `S'`, and a stabilizing disc of `S'` may meet them. Why can the stabilizing pair be taken off the plugs? What stopped me: Scharlemann's proof of Theorem 7.1 only says that Waldhausen's theorem and Proposition 3.6 give the statement by induction on genus, and Lei's paper could not be read.

## Previous findings

- C01 — repaired: "Neither proof is this roadmap's. CerfTheory §5.3 proves Cerf's theorem, and DiffeomorphismGroupsOfThreeManifolds Layer 3 proves the Smale conjecture by Hatcher's route"; the overview, Scope and ownership and the module docstring say the same.
- Question 1 (the `g ≥ 1` step of 9.1.3 item 2) — unchanged text; asked again above.
- The previous report had no finding (R) and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.4, ownership sentence (changed) | CerfTheory §5.3 and DiffeomorphismGroupsOfThreeManifolds Layer 3, §3.4, at their open heads | §5.3: "Prove `TauCeti.CerfTheorem`", does not use Smale; §3.4: proves pinned `TauCeti.SmaleConjecture`, names this roadmap's `smale_conjecture` | both citations resolve and prove the statements as 3.4 states them | none |
| 3.4, route sentence: `Diff(Sⁿ) ≃ O(n+1) × Diff(Dⁿ, ∂)` at `n = 3` | `n = 1, 2, 3, 4`; `π₀` | `n=1`: `Diff(D¹,∂) ≃ ∗`, `Diff(S¹) ≃ O(2)`; `n=2`: `O(3)` (Smale); `n=3`: Smale ⇔ `Diff(D³,∂) ≃ ∗`; `n=4`: fails under Watanabe; `π₀`: 2 = `|π₀ O(4)|` | true up to homotopy equivalence, as DiffeomorphismGroupsOfThreeManifolds §1.3 proves it; agrees with the Checks of 3.4 | none |
| Lean `smale_conjecture` (cited by the changed text; statement untouched) | elaborated type; pinned definition | `TauCeti.SmaleConjecture`: a homotopy equivalence with `toFun = continuousOrthogonalToDiffSphere 3 ∞`, the specific map, not an abstract equivalence | equals the README's statement; `TauCeti.SmaleConjecture.cerfTheorem` gives Cerf, so no separate Lean statement is needed | none |
| Overview and Scope sentences (changed) | GeometricTopologyPartII at its open head | its table: "3.4, Scope: Cerf's theorem and `Γ₄ = 0`: CerfTheory"; "3.4, Summary: Hatcher's proof of the Smale conjecture: DiffeomorphismGroupsOfThreeManifolds, Layer 3"; JSJ kept by Part II | the three roadmaps agree; no object has two owners | none |
| Supply direction of the new names | both roadmaps' supplier contracts | each has `### From TauCetiRoadmap.GeometricTopology` (§§3.3, 3.4 among others); this README lists neither as a supplier or in a *Needs* line | consumers named as proof owners, not suppliers; no cycle | none |

The rows for the untouched statements stand as in the previous review, of `c60030f`.

- Library declarations opened at the pin: `TauCeti.SmaleConjecture` (`TauCeti/Geometry/Diffeomorphism/Smale.lean`), `TauCeti.CerfTheorem` and `TauCeti.SmaleConjecture.cerfTheorem` (`TauCeti/Geometry/Diffeomorphism/Cerf.lean`), `TauCeti.continuousOrthogonalToDiffSphere` (`TauCeti/Geometry/Diffeomorphism/Sphere.lean`).
- Cross-roadmap citations resolved: 3 (CerfTheory §5.3, DiffeomorphismGroupsOfThreeManifolds Layer 3, GeometricTopology, Part II for JSJ), each at its open head.
- Source locators checked against the text: 0; the changed lines add no locator, and the two they stand beside (Cerf 1968, Hatcher 1983) are not readable (below).
- Dependency check: `depcheck: 51 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: no errors, 38 `sorry` warnings and nothing else; the change to the file is in the module docstring only.
- Record: no heading, layer, item or Lean declaration is removed or renumbered against main (11 layers kept, 6 headings and 3 declarations added); nothing outside the folder changes.
- Pull request text: title and description read against the head and against main (the three sentences on main that gave both proofs to Part II are at Layer 3.4, the overview and Scope and ownership, as the description says); one clause contradicted, C01.
- Seeded sample: of its targets only 3.4 lies in the changed passages; its statements are checked in the table, its two source locators are under Not verifiable; the other targets are untouched and stand as previously reviewed.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, GraphManifolds, DiffeomorphismGroupsOfThreeManifolds and CerfTheory (open) and KhovanovHomology, TeichmullerGeometry and FourManifolds (main). Statements of Cerf's theorem and the Smale conjecture: GeometricTopology 3.4 on the pinned propositions; proof of Cerf's theorem: CerfTheory §5.3; proof of the Smale conjecture: DiffeomorphismGroupsOfThreeManifolds Layer 3; GeometricTopologyPartII's head claims neither. Other shared objects and owners unchanged from the previous review: bigon criterion, GeometricTopology 9.3 item 7; pants decompositions by dual graph, ComplexCurveModuli §0.1e; Heegaard diagrams and pointed Reidemeister–Singer, HeegaardFloer §6.1 and CombinatorialHeegaardFloer; Bass–Serre trees, FreeGroupsAndLimitGroups §4.7.

Source independence: changed passages only: 4 passages compared with 0 sources (the changed lines carry no new locator and neither Cerf 1968 nor Hatcher 1983 could be read); compared instead with the wording of CerfTheory §5.3 and DiffeomorphismGroupsOfThreeManifolds §§1.3, 3.4, none shared; no layer is added, removed or reordered, so the contents were not compared.

Research link: the new sections state inputs of current Heegaard-splitting theory as the README's References give them: Casson–Gordon's ∂-reduction lemma (1987), standardness after Waldhausen (1968) and Scharlemann–Thompson (1993), Lei's proof of Reidemeister–Singer (2000), Hatcher–Thurston's pants moves (1980) and Hatcher's pants complex (1999). Rests on the README and scharlemann2002 §§3, 6.4, 7.

## Not verifiable

- Cerf, *Sur les difféomorphismes de la sphère de dimension trois (Γ₄ = 0)*, Théorème 1 and Corollaire 1, and Hatcher, *A proof of the Smale conjecture* (1983), pp. 553–607, the two locators of 3.4: neither text is among the texts held for this roadmap; the locators are unchanged by this revision.
- Casson–Gordon (1987), Scharlemann–Thompson (1993), Hatcher–Thurston (1980), Farb–Margalit: settled as uncertified, not readable; none is cited by the changed lines.
- Lei, *On stability of Heegaard splittings* (2000): no legal copy; known only as reported in scharlemann2002 Theorem 7.1.

## Source issues

- none

## For the human reviewers

- Not tested: Casson–Gordon (1987), Lei (2000), Scharlemann–Thompson (1993), Hatcher–Thurston (1980), Farb–Margalit, Cerf (1968) and Hatcher (1983) could not be read. Their statements in 3.4 and 9.1.1–9.3 were checked only through scharlemann2002, hatcher-pants1999 and the pinned library.
