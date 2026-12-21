# Review of CerfTheory (pull request #7149 at 37ef4e8)
**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `4c34310`, and a check of the pull request's title and description against this head. The three small corrections of the previous review are repaired, each as it was asked: the *Needs:* line of §6.3 no longer lists §6.2 and now names the universal cover and the lifting criterion; the route says where the case (H1) is proved in full; the consumer sentence glosses the cited sections correctly. The repairs introduce no new problem, and the description describes the CerfTheory change as it stands. There is no finding; one small correction (the fingerprint change of the roadmap's opening unit is not recorded), not blocking; nothing is left for a human to decide.

## C01 — The change moves the fingerprint of the roadmap's opening unit and the pull request records no kind for it

The pull request changes the fingerprint of the unit `CerfTheory.S` (the README's own text from line 1) and carries no record file under `goals/fingerprint-changes/`, so the change is unclassified and the completion recorded for that unit cannot be carried over. What moved it is the added consumer sentence, the two added contract lines and the extended Laudenbach reference; no existing section's hypotheses, conclusion or needs change (the only new statement is §6.3, a new unit), so the kind that fits is `editorial`. The repair is to record it with `tauceti-roadmap fingerprints --pr 7149 --kinds FILE`.

## Previous findings

- The previous review (at 4c34310) raised no finding; its three small corrections are accounted for here.
- C01 of that review — repaired: "*Needs:* GeometricTopology §§1.4, 3.3, 8.1, 8.2; Tau Ceti `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isCoveringMap`; Mathlib `IsCoveringMap.existsUnique_continuousMap_lifts`." §6.2 is gone from the line; the statement keeps "as in §6.2" for notation only.
- C02 of that review — repaired: "(Astérisque 12 only sketches, in §III.3.3, the case (H1) of its Proposition III.3.1, and refers for the details to Laudenbach, *Sur les 2-sphères d'une variété de dimension 3*, Ann. of Math. 97 (1973))"; the reference line follows.
- C03 of that review — repaired: "(twists of product neighbourhoods, Cerf's theorem, sphere twists, the realization of Nielsen moves and Laudenbach's theorem, and the isotopy of homotopic sphere systems of `M_k`) in its Layers 4 and 5."

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §6.3 *Needs:* line, Tau Ceti names | `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isCoveringMap` at the pin | structure in `AlgebraicTopology/UniversalCover/Basic.lean`; theorem in `.../Covering.lean` under `[LocallyPathConnectedSpace X] [SemilocallySimplyConnectedSpace X]`, no path-connectedness | exist; contract gloss states the same two hypotheses |
| §6.3 *Needs:* line, Mathlib name | `IsCoveringMap.existsUnique_continuousMap_lifts` at the pin | `Topology/Homotopy/Lifting.lean`: `[SimplyConnectedSpace A] [LocallyPathConnectedSpace A]`, `f : C(A, X)`, base lift `e₀`; gives `∃! F, F a₀ = e₀ ∧ p ∘ F = f` | exists; covers the route's use (A a compact contractible submanifold: simply connected, locally path-connected) |
| §6.3 *Needs:* line, no §6.2 | needs graph of Layer 6 | §6.2's route uses §6.3's statement; §6.3 now needs only GeometricTopology and the libraries; section check 0 findings | no cycle, §6.3 schedulable before §6.2 |
| §6.3 route parenthesis | Astérisque 12, Chapter III | Prop. 3.1: (H1) or (H2) ⇒ fewer intersection circles; §3.2 proves (H2); §3.3 is headed a sketch under (H1) and sends to [L3] = Ann. of Math. 97 (1973) | true as written |
| §6.3 statement (cited by the changed text) | k = 1, `S = {0}×S²`, `S′ = {½}×S²`; k = 0 | k = 1: both generate `π₂ = ℤ` up to sign, rotation by ½ carries S to S′; k = 0: every sphere bounds a ball, only the empty system | holds; unchanged |
| Consumer sentence | SphereSystemsInThreeManifolds at this head | 4.3 cites §6.3; 5.1 cites §§4.2, 6.2 and §5.3; 5.2 and 5.4 cite §6.2 (Nielsen realization, exactness); all in its Layers 4 and 5 | true |
| Mathlib and Tau Ceti contract lines | the three declarations above | hypotheses in the glosses equal the instance arguments at the pin | true |
| Reference line | Astérisque 12 | Th. III.1.3 (p. 64), Prop. III.3.1 and §III.3.3 (pp. 73–74), lemma of V.4.2 (p. 124) all in that volume; [L3] is the Annals paper | true |

The rows of the previous review for untouched statements stand as in the previous review, of `4c34310`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 | GeometricTopology §1.4 | yes, on main | yes: the connected sum | gives `M_k` |
| §6.3 | GeometricTopology §3.3 | yes, on main | yes: isotopy extension | isotopies to one diffeotopy |
| §6.3 | GeometricTopology §8.1 | yes, on main | yes: Alexander's theorem in the section on Dehn's lemma, the loop and sphere theorems | the ball property of `M_k` |
| §6.3 | GeometricTopology §8.2 | yes, on main | yes: sphere systems and parallel spheres, with prime decomposition | the notion of parallel |

- Source locators checked against the text: 3 in Laudenbach1974 (lines 2161–2166 for Proposition III.3.1, 2167–2181 for §III.3.2, 2182–2188 for §III.3.3 and the reference to [L3], line 4328).
- Library declarations opened at the pin: `TauCeti.UniversalCover` (`AlgebraicTopology/UniversalCover/Basic.lean`), `TauCeti.UniversalCover.isCoveringMap` (`AlgebraicTopology/UniversalCover/Covering.lean`), `IsCoveringMap.existsUnique_continuousMap_lifts` (`Topology/Homotopy/Lifting.lean`).
- Cross-roadmap citations resolved: the 4 supplier citations of §6.3 on main; the consumer's citations of §§4.2, 5.3, 6.2 and 6.3 at this head.
- Seeded sample: none of the fifteen sampled targets lies in a changed passage; they stand as the previous reviews read them.
- Dependency check: `depcheck: 59 roadmaps, 205 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 525aef3e2396 (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed.
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else; the file is unchanged since `4c34310` and against the merge base.
- The record is kept: against the merge base the folder gains §6.3 at the end of Layer 6 and lines in its consumers, contracts and references; one old reference line grows at its end; no heading, layer or item is removed or renumbered; nothing outside the pull request's two folders changes.
- The pull request's text, read at the live head (the same commit): it says that it adds SphereSystemsInThreeManifolds and one section, §6.3, to CerfTheory, with the consumer sentence, one line under each of the Mathlib and Tau Ceti contracts and the extended Laudenbach reference, and that no other existing line changes; each clause agrees with the diff against the merge base. No sentence is contradicted and no change of this folder is left unstated.

Overlap check: read PseudoIsotopy, KirbyCalculus, DiffeomorphismGroupsOfThreeManifolds, KnottedSurfaceMovies, MorseTheory, SurfacesInFourManifolds and SphereSystemsInThreeManifolds; the change adds no object; the one shared object stays as before: CerfTheory owns Laudenbach's sphere isotopy theorem for `M_k` (§6.3), SphereSystemsInThreeManifolds 4.3 cites it.

Source independence: changed passages only; 3 passages (the route parenthesis, the consumer sentence, the reference line) compared with 1 source, Laudenbach 1974 (in French), none shared; largest share of the README's locators Laudenbach 2023, unchanged; contents not compared, since the change adds, removes and reorders no layer.

Research link: §6.3 is Laudenbach's theorem that homotopic spheres are isotopic (Ann. of Math. 1973; Astérisque 12, 1974), the step of his description of the diffeomorphisms of `#ₖ(S¹ × S²)` that §6.2 and the Laudenbach–Poénaru theorem (1972) rest on; Layers 2–5 are Cerf's one-parameter theory (1970) and `Γ₄ = 0` (Cerf 1968). Rests on the README's references and the Astérisque text read.

Scope: mainstream mathematics — the added target is Laudenbach's theorem in Astérisque 12, Société mathématique de France (1974), verified on the copyright page of the Numdam copy, with Ann. of Math. 97 (1973) as its reference [L3]; the other headline sources are unchanged; no cited author matches the pull request's author.

## Not verifiable

- Laudenbach, *Sur les 2-sphères d'une variété de dimension 3*, Ann. of Math. 97 (1973): behind a paywall, not opened. The README cites it only as Astérisque 12 itself does, for the details of case (H1), and that reference was read in Astérisque 12.

## Source issues

- none

## For the human reviewers

- none
