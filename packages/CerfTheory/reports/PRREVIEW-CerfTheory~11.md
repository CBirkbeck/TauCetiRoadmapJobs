# Review of CerfTheory (pull request #7149 at 4c34310)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `525aef3`. I checked the new §6.3, the added downstream-consumer sentence and the extended Laudenbach reference against Astérisque 12 (Théorème III.1.3, the lemma of V.4.2, and the use III.4.3.2 makes of them), against GeometricTopology §§1.4, 3.3, 8.1 and 8.2 on main and against SphereSystemsInThreeManifolds at this head, with the build, the dependency check and the section check. There is no finding: §6.3 is true as stated, its two hypotheses are the ones the source's lemma requires, and the statement fails without either. The folder is accepted with three small corrections (the *Needs:* line of §6.3 runs against §6.2's route and omits the universal cover, the route points to a proof whose hard case the cited text only sketches, and the consumer sentence glosses the cited sections loosely), none blocking; nothing is left for a human to decide.

## C01 — The *Needs:* line of §6.3 lists §6.2, whose route uses §6.3, and leaves out the universal cover that §6.3's own route uses

The scheduling graph read from the *Needs:* lines puts §6.3 after §6.2, hence after §§4.2, 5.3 and 6.1, so §6.3 and SphereSystemsInThreeManifolds 4.3, which cites it, look blocked behind Cerf's theorem although their proofs use none of it. In the other direction, §6.2's route for Laudenbach's theorem ("homotopic sphere systems in `M_k` are isotopic", line 1065) is the statement of §6.3, as §6.3 itself says ("This is the step of §6.2's route", lines 1104–1105). From §6.2, §6.3 takes only the notation ("Let `M_k` be as in §6.2", line 1099), and that is GeometricTopology §1.4's connected sum, which the line already names. The route also lifts a compact contractible submanifold to the universal cover (lines 1107–1110) and names no provider for it; the pinned libraries have one: Tau Ceti's `TauCeti.UniversalCover` (`AlgebraicTopology/UniversalCover/Basic.lean`) and Mathlib's lifting criterion `IsCoveringMap.existsUnique_continuousMap_lifts` (`Topology/Homotopy/Lifting.lean`).

A line that matches the route would read: "*Needs:* GeometricTopology §§1.4, 3.3, 8.1, 8.2; Tau Ceti `TauCeti.UniversalCover`; Mathlib `IsCoveringMap.existsUnique_continuousMap_lifts`." The words "as in §6.2" in the statement can stay.

## C02 — The route points the implementer to a proof whose hard case Astérisque 12 only sketches

The route reads "Route, Laudenbach's proof of Théorème III.1.3" (line 1105), and the reference line cites only Astérisque 12 for §6.3. There, the disjunction theorem III.1.2 is reduced to Proposition III.3.1, which lowers the number of intersection circles under one of two hypotheses (H1), (H2). The proof under (H1) is headed a sketch (§III.3.3, p. 75; Laudenbach1974 lines 2182–2188) and sends the reader to [L3], the Annals paper, for the details. An implementer following the route finds no complete argument for that case in the text cited. Adding after the route's first sentence "(the case (H1) of Proposition III.3.1, which Astérisque 12, §III.3.3, only sketches, is proved in Laudenbach, *Sur les 2-sphères d'une variété de dimension 3*, Ann. of Math. 97 (1973))" would close this; the reference list already has that paper.

## C03 — The added consumer sentence attributes sphere twists to §4.2 and leaves out the realization of Nielsen moves, which the consumer uses

The sentence at lines 1138–1139 glosses "§4.2, §5.3 and §§6.2–6.3" as "(sphere twists, Cerf's theorem, Laudenbach's theorem and the isotopy …)". Sphere twists are defined in §6.2; §4.2 supplies the twist on a product neighbourhood. SphereSystemsInThreeManifolds 5.2 and 5.4 also take from §6.2 the realization of the elementary Nielsen automorphisms by diffeomorphisms, which the gloss omits. The sentence would match the consumer as "(twists of product neighbourhoods, Cerf's theorem, sphere twists, the realization of Nielsen moves and Laudenbach's theorem, and the isotopy of homotopic sphere systems of `M_k`)".

## Previous findings

- The previous review (at d0afe47) raised no finding. The folder's change against `main` is the same text at this head; the branch has since merged `main`, which moved the line numbers.
- Its three small corrections are not taken up in this head and are restated above as C01–C03, each re-verified here.
- Its format note on §2.7 (the flow statement has no source locator) is not carried: that statement lies in untouched text, and its route derives it from named Tau Ceti declarations and supplier sections, so a reader loses nothing.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §6.3, one sphere, k = 1 | `S = {0}×S²`, `S′ = {½}×S²`, also with `S′` reparametrized by a reflection | both generate `π₂(S¹×S²) = ℤ` up to sign; rotation of `S¹` by ½ carries S onto S′ | holds |
| §6.3, k = 0 and k = 1 systems | `M₀ = S³`; `M₁ = S¹×S²` | k = 0: every sphere bounds a ball, only the empty system qualifies; k = 1: two disjoint essential spheres are parallel, so systems have ≤ 1 member | vacuous / one-sphere case, true |
| §6.3, empty index set | `I = ∅` | the identity diffeotopy | true |
| §6.3, hypothesis "no member bounds a ball" | `M₂`, separating A with sides X, Y; small B ⊂ X, B′ ⊂ Y | B, B′ null-homotopic hence homotopic; no diffeotopy fixing A carries B to B′ | hypothesis needed |
| §6.3, hypothesis "no two members parallel" | `M₂`, `S₁` a core sphere, `S₂`, `S′₂` push-offs on opposite sides | `S₂ ≃ S′₂`; a diffeotopy fixing `S₁` and exchanging its sides reverses `S₁`'s class, `−1 ≠ +1` against a dual loop | hypothesis needed |
| §6.3, route: compact contractible C ⊂ `M_k` is a ball | `M₁`, cover `ℝ×S²` ⊂ `S³` | `χ(∂C) = 2χ(C) = 2`, `∂C` connected, so a sphere; lift bounds balls on both sides in `S³`; C̃ is one side | holds; direction agrees with Remarque III.1.1 3) |
| §6.3, systems step | hypotheses of the lemma of V.4.2 at step j, `V = M_k ∖ (S₁ ∪ … ∪ S_{j−1})`, `S = S_j` | next member embedded, not null-homotopic (no ball; (C.P.)), not homotopic to `S_j` (disjoint and not parallel; App. I Prop. 1(2)) | statement's hypotheses give the lemma's |
| §6.3, locators | Th. III.1.3, printed p. 64; lemma under V.4.2, printed p. 124; II 5.3 | (C.P.) manifold, S, S′ embedded and homotopic ⇒ isotopic; lemma: homotopy with ends off S, first end embedded, not null-homotopic, not homotopic to S ⇒ homotopic in `V − S` | supports the statement |
| §6.2 (affected), Laudenbach's theorem | III.4.3.2, printed p. 83; Prop. 4.4, p. 84 | proof places the spheres one by one using Th. 1.4 and "V 4.2 Lemme", then cuts to a punctured sphere | §6.3 is the step §6.2's route uses |
| Added consumer sentence | SphereSystemsInThreeManifolds at this head | 4.3 (Layer 4) cites §6.3; 5.1 cites §§4.2, 6.2 and §5.3 in a Check; 5.2, 5.4 cite §6.2 | true; gloss loose (C03) |
| Extended reference line | Astérisque 12 | Th. III.1.3 and the lemma of V.4.2 are in that volume at the pages above | true |
| Headline: one-parameter theorem | `Suggested.lean` | unchanged by this change; elaborates | stated |
| Headline: Cerf's theorem | `Suggested.lean` | unchanged; elaborates | stated |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 | GeometricTopology §1.4 | yes, on main | yes: the connected sum with its cut-and-glue description | gives `M_k` |
| §6.3 | GeometricTopology §3.3 | yes, on main | yes: an isotopy of a compact source is the restriction of a compactly supported diffeotopy | turns the isotopies into one diffeotopy |
| §6.3 | GeometricTopology §8.1 | yes, on main | yes: Alexander's theorem, a locally flat 2-sphere in `S³` bounds a ball on each side | the ball property of `M_k` |
| §6.3 | GeometricTopology §8.2 | yes, on main | yes: sphere systems; parallel spheres cobound `S² × [0, 1]` | the notion of parallel |

- Source locators checked against the text: 7 in Laudenbach1974 (lines 1806–1839, 2164–2188, 2383–2400, 2408–2410, 3614–3653, 3734–3738, 4328).
- Library declarations opened at the pin: `TauCeti.UniversalCover` (`AlgebraicTopology/UniversalCover/Basic.lean`), `IsCoveringMap.existsUnique_continuousMap_lifts` (`Topology/Homotopy/Lifting.lean`).
- Cross-roadmap citations resolved: the 4 supplier citations of §6.3 on main; the consumer's citations of §§4.2, 5.3, 6.2, 6.3 at this head.
- The record is kept: no layer, item, Check or heading of the merge base is removed, renumbered or reworded; §6.3 is the next free id at the end of Layer 6; one old reference line grows at its end; nothing outside the pull request's two folders changes; the head merges cleanly with `main`.
- Seeded sample: of the sampled targets only §6.2 lies in affected text (checked above); the other fourteen lie in untouched, unaffected text and were not re-read.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 525aef3e2396 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed.
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else; the file is unchanged against the merge base, and §6.3, like the rest of Layer 6, has no signature (the module docstring names Layer 6 as not statable).
- Duplication: Mathlib and Tau Ceti have no statement of Laudenbach's sphere isotopy theorem. GeometrizationAndItsConsequences §9.2 (an open new roadmap) states the general compact orientable case, downstream of SphereSystemsInThreeManifolds 4.3 and so of §6.3.

Downstream use: SphereSystemsInThreeManifolds 4.3, third item with `s = 0`, 5 clauses: `M_n = #ₙ(S¹ × S²)` → GeometricTopology §1.4 (the same `M_k`); sphere systems indexed by one finite set → §6.3's statement; no member bounding a ball → §6.3's hypothesis; no two members parallel → §6.3's hypothesis; member-by-member homotopy as maps → §6.3's homotopy for some parametrizations (weaker, so it applies). The conclusion used, an isotopy of images, is §6.3's; 4.3 adds the parametrizations.

Overlap check: read PseudoIsotopy, KirbyCalculus, DiffeomorphismGroupsOfThreeManifolds, KnottedSurfaceMovies, MorseTheory, SurfacesInFourManifolds, GeometrizationAndItsConsequences and SphereSystemsInThreeManifolds; the only shared object is Laudenbach's sphere isotopy theorem: CerfTheory owns it for `M_k` (§6.3), SphereSystemsInThreeManifolds 4.3 cites it and extends it to `M_{n,s}`, GeometrizationAndItsConsequences §9.2 states the general case downstream of both.

Source independence: changed passages only; 6 passages (the statement of §6.3, its four route sentences, the reference line) compared with 1 source, Laudenbach 1974 (in French), none shared; largest share of the README's locators Laudenbach 2023, unchanged by this change, which adds 3 locators, all to Laudenbach 1974; contents not compared, since the change adds no layer.

Research link: §6.3 is Laudenbach's theorem that homotopic spheres are isotopic (Ann. of Math. 1973; Astérisque 12, 1974), the step of his description of the diffeomorphisms of `#ₖ(S¹ × S²)` that §6.2 and the Laudenbach–Poénaru theorem (1972) rest on; Layers 2–5 are Cerf's one-parameter theory (1970) and `Γ₄ = 0` (Cerf 1968). Rests on the README's references and the Astérisque text read.

Scope: mainstream mathematics — the added target is Laudenbach's theorem in Astérisque 12, Société mathématique de France (1974), verified on the copyright page of the Numdam copy, with Ann. of Math. 97 (1973) as its reference [L3]; the other headline sources are unchanged; no cited author matches the pull request's author.

## Not verifiable

- Laudenbach, *Sur les 2-sphères d'une variété de dimension 3*, Ann. of Math. 97 (1973): behind a paywall, not opened. C02 names it only as Astérisque 12 does, for the details of case (H1).
- The README's other sources were not re-read: none of their locators lies in changed or affected text.

## Source issues

- **Misprint** in Laudenbach1974 at Chapter III, Remarque 4) after Définition 1.1, p. 63: the source says two disjoint embedded spheres that are not null-homotopic are parallel; it should also require the two spheres to be homotopic to each other, as Appendix I, Proposition 1(2) does; affects nothing.

## For the human reviewers

- none
