# Review of CerfTheory (pull request #7149 at d0afe47)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `5cf9e1b`. I checked the new §6.3, the added downstream-consumer sentence and the extended Laudenbach reference against Astérisque 12 (Théorème III.1.3, Lemme V.4.2 and the way III.4.3.2 uses them), against GeometricTopology §§1.4, 3.3, 8.1 and 8.2 on main and against the consumer SphereSystemsInThreeManifolds at this head, with the build and the dependency check, and there is no finding: §6.3 is true as stated, and each of its two hypotheses is needed (Lemme V.4.2 requires exactly them, and each has a counterexample without it). The folder is accepted with three small corrections (the *Needs:* line of §6.3 runs the wrong way against §6.2, the route points to a proof the source only sketches, and the consumer sentence glosses the cited sections loosely) and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The *Needs:* line of §6.3 lists §6.2, whose route uses §6.3, and leaves out the universal cover that §6.3's own route uses

Because of this, the dependency graph built from the *Needs:* lines puts §6.3 after §6.2, and so after §§4.2, 5.3 and 6.1. §6.3, and with it SphereSystemsInThreeManifolds 4.3, which cites it, then look blocked behind Cerf's theorem, although their proofs use none of it. Meanwhile §6.2's route ("homotopic sphere systems in `M_k` are isotopic", line 971) is the statement of §6.3. From §6.2, §6.3 takes only the notation ("Let `M_k` be as in §6.2", line 1005), and that notation is GeometricTopology §1.4's connected sum, which the line already names. The route also lifts a compact contractible submanifold to the universal cover (lines 1012–1016), and no provider for that is named. Tau Ceti has `TauCeti.UniversalCover` (AlgebraicTopology/UniversalCover/Basic.lean), and Mathlib has the lifting criterion `IsCoveringMap.existsUnique_continuousMap_lifts` (Topology/Homotopy/Lifting.lean).

A *Needs:* line that matches the route would read: "*Needs:* GeometricTopology §§1.4, 3.3, 8.1, 8.2; Tau Ceti `TauCeti.UniversalCover`; Mathlib `IsCoveringMap.existsUnique_continuousMap_lifts`." The words "as in §6.2" in the statement can stay.

## C02 — The route points the implementer to a proof whose hard case Astérisque 12 only sketches

The route reads "Route, Laudenbach's proof of Théorème III.1.3" (line 1011), and the reference cites only Astérisque 12 for §6.3. In that text, Théorème III.1.2 is proved by Proposition III.3.1, which lowers the number of intersection circles under one of two hypotheses, (H1) or (H2). The proof under (H1) is labelled a sketch (§III.3.3, p. 75), and for the details it refers to Laudenbach's Annals paper. An implementer who follows the route therefore finds no complete argument for that case. Adding, after the route's first sentence, "(the case (H1) of Proposition III.3.1, which Astérisque 12, §III.3.3, only sketches, is proved in Laudenbach, *Sur les 2-sphères d'une variété de dimension 3*, Ann. of Math. 97 (1973))" would close the gap. The reference list already contains that paper.

## C03 — The added consumer sentence attributes sphere twists to §4.2 and leaves out the realization of Nielsen moves in §6.2, which the consumer uses

The sentence at lines 1037–1038 glosses the cited sections as "(sphere twists, Cerf's theorem, Laudenbach's theorem and the isotopy …)". However, sphere twists are defined in §6.2, and §4.2 supplies the twist on a product neighbourhood. That is also how SphereSystemsInThreeManifolds' own contract with CerfTheory reads them. The consumer's 5.2 also uses §6.2's realization of the elementary Nielsen automorphisms by diffeomorphisms. The sentence would match the consumer as "(twists of product neighbourhoods, Cerf's theorem, sphere twists, the realization of Nielsen moves and Laudenbach's theorem, and the isotopy of homotopic sphere systems of `M_k`)".

## N01 — Untouched text: README §2.7, the flow statement carries no locator

The flow statement for time-dependent fields that vanish on the boundary (§2.7, line 492) cites no source, while every other target of Layer 2 does. This change neither touches nor affects that text. The note is carried over from the previous review.

## Previous findings

- The previous review read this folder as changed by another open revision (the one that derives the absolute one-parameter theorem inside GaugeQuiltFieldTheory and HeegaardFloer), and it raised no finding.
- Its C01, the MorseNovikov sentence, concerns text that only that revision adds. That text is not in this head.
- Its N01, §2.7's locator, lies in untouched text and still stands: N01 above.
- Its deferred D01, the ownership of the descending discs, lies in untouched text that this change does not affect. I did not re-examine it.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §6.3, one sphere, k = 1 | `S = {0}×S²`, `S′ = {½}×S²`; `S′` reversed | `π₂ = H₂(ℝ×S²) = ℤ`, trivial `π₁`-action; both represent the generator (reversed: after a reflection); rotating `S¹` by ½ carries S to S′ | holds |
| §6.3, k = 0 | `M₀ = S³` | every sphere bounds a ball (Alexander), so only the empty system qualifies | vacuous, true |
| §6.3, hypothesis "no member bounds a ball" | `M₂`, separating A with sides X, Y; small B ⊂ X, B′ ⊂ Y | B and B′ are null-homotopic, hence homotopic; no diffeotopy fixes A and carries B to B′ | hypothesis needed |
| §6.3, hypothesis "no two members parallel" | `M₂`; `S₁` a core sphere; `S₂`, `S′₂` its push-offs on opposite sides | `S₂ ≃ S′₂`; a diffeotopy fixing `S₁` and sending `S₂` to `S′₂` reverses `S₁`, giving `[γ₁]·[S₁] = −1`, not `+1` | hypothesis needed (in `S¹×S²` that pair is isotopic) |
| §6.3, every compact contractible submanifold of `M_k` is a ball | `M₁`, universal cover `ℝ×S²` = `S³` minus two points | `χ(∂C) = 2χ(C) = 2` and `∂C` is connected, so a sphere; its lift bounds balls on both sides; `C̃` is the side avoiding both points | holds; same direction as Remarque III.1.1 3), p. 63 |
| §6.3, the systems step | the hypotheses of Lemme V.4.2 | the first sphere is embedded, not null-homotopic (no ball), and not homotopic to the placed sphere (disjoint, not parallel; App. I, Prop. 1(2)) | the statement's hypotheses are exactly the lemma's |
| §6.3, locators | Th. III.1.3, p. 64; Lemme V.4.2, p. 124; II 5.3 | homotopic spheres in a manifold where every compact contractible submanifold is a ball are isotopic; homotopic means some parametrizations are homotopic | supports the statement as written |
| §6.2 (affected), locator | Astérisque Ch. III §4 | Th. 4.3, p. 80: the kernel is `⊕ℤ/2` of rotations; Prop. 4.4, p. 84: extension over `♮ S¹×D³`; III.4.3.2 uses III.1.4 and V.4.2 | supports §6.2; §6.3 is the step |
| Added consumer sentence | SphereSystemsInThreeManifolds at this head | 4.3 cites §6.3; 5.1 cites §§4.2, 6.2 (Check: §5.3); 5.2, 5.4 and 5.5 cite §6.2 | true; the gloss is loose (C03) |
| Extended reference line | Astérisque 12 | Th. III.1.3 is on p. 64 and Lemme V.4.2 on p. 124 of that volume | true |
| Headline: one-parameter theorem | `exists_isGenericPath_mem_nhds` | unchanged; elaborates | stated |
| Headline: handle-move theorem | module docstring | handle attachment is absent at the pin | named as not statable |
| Headline: Cerf's theorem | `cerfTheorem : TauCeti.CerfTheorem` | unchanged; elaborates | stated |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 | GeometricTopology §1.4 | yes, on main | yes: the connected sum and its cut-and-glue description | gives `M_k` |
| §6.3 | GeometricTopology §3.3 | yes, on main | yes: an isotopy of a compact source extends to a compactly supported diffeotopy | turns the isotopies into one diffeotopy |
| §6.3 | GeometricTopology §8.1 | yes, on main | yes: Alexander's theorem, a locally flat sphere in `S³` bounds a ball on each side | used for the ball property of `M_k` |
| §6.3 | GeometricTopology §8.2 | yes, on main | yes: sphere systems, and parallel spheres cobound `S² × [0, 1]` | gives the notion of parallel spheres |

- Source locators checked against the text: 9 in Laudenbach1974 (lines 1806–1839, 1919–1925, 2164–2187, 2280–2303, 2313–2321, 2383–2400, 2408–2410, 3623–3653, 3734–3738), from Remarques III.1.1 to Appendix I, Proposition 1.
- Library declarations opened at the pin: `TauCeti.UniversalCover` (AlgebraicTopology/UniversalCover/Basic.lean) and `IsCoveringMap.existsUnique_continuousMap_lifts` (Topology/Homotopy/Lifting.lean).
- Cross-roadmap citations resolved: the 4 supplier citations of §6.3 on main, and the consumer's citations of §§4.2, 5.3, 6.2 and 6.3 at this head. The other open revision of this README has the same §6.2 and adds no §6.3; the merge-order paragraph of the description covers the textual conflict with it.
- The record is kept. No layer, item, Check, example or heading of the merge base is removed, renumbered or reworded. §6.3 is the next free id at the end of Layer 6, one old reference line grows at its end, and nothing outside this pull request's two folders changes.
- Seeded sample: of the sampled targets, only §§6.2 and 6.3 lie in changed or affected text, and both are checked above. The other thirteen lie in untouched, unaffected text and were not re-read.
- Dependency check: `depcheck: 44 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else. The file is unchanged since the merge base, and §6.3, like the rest of Layer 6, has no signature (the docstring calls Layer 6 not statable).
- Duplication: outside this roadmap, Laudenbach's theorem is stated only for general compact orientable 3-manifolds, in GeometrizationAndItsConsequences §9.2 (open), which reaches `M_{n,s}` through SphereSystemsInThreeManifolds 4.3 and so through §6.3. Mathlib and Tau Ceti have no owner of it.

Downstream use: SphereSystemsInThreeManifolds 4.3, third item with `s = 0`, 5 clauses: `M_n = #ₙ(S¹ × S²)` → GeometricTopology §1.4 (the same `M_k`); sphere systems indexed by one finite set → §6.3's statement; no member bounding a ball → §6.3's hypothesis; no two members parallel → §6.3's hypothesis; member-by-member homotopy as maps → §6.3's homotopy for some parametrizations (weaker, so it applies). The conclusion, an isotopy of images, is §6.3's; 4.3 adds the parametrizations.

Overlap check: read PseudoIsotopy, KirbyCalculus, DiffeomorphismGroupsOfThreeManifolds, KnottedSurfaceMovies, GeometrizationAndItsConsequences and SphereSystemsInThreeManifolds. The only shared object is Laudenbach's sphere-isotopy theorem. CerfTheory owns it for `M_k` (§6.3); SphereSystemsInThreeManifolds 4.3 cites it and extends it to `M_{n,s}`; GeometrizationAndItsConsequences §9.2 states the general case downstream of both.

Source independence: changed passages only. I compared 6 passages (the statement of §6.3, its four route sentences and the reference line) with 1 source, Laudenbach 1974, which is in French; none follows its sentences. The largest share of locators is Laudenbach 2023, about 33 of 75 in the previous review's count; this change adds 3 locators, all to Laudenbach 1974. Contents were not compared again, since the change adds no layer.

Research link: §6.3 is Laudenbach's theorem that homotopic spheres are isotopic (Ann. of Math. 1973; Astérisque 12, 1974), the step of his classification of `Diff(#ₖ S¹ × S²)` that §6.2 and the Laudenbach–Poénaru theorem use. Layers 2–5 are Cerf's one-parameter theory (1970) and `Γ₄ = 0` (Cerf 1968; Laudenbach 2023). This rests on the README's references and the Astérisque text read.

Scope: mainstream mathematics — the added target is Laudenbach's theorem in Astérisque 12, Société mathématique de France (1974), verified on the title page of the Numdam copy, and Ann. of Math. 97 (1973). The other headline sources are unchanged. No cited author matches the pull request's author.

## Not verifiable

- Laudenbach, *Sur les 2-sphères d'une variété de dimension 3*, Ann. of Math. 97 (1973): only behind a paywall, so not opened. C02 names it only as Astérisque 12 does, for the details of case (H1).
- The README's other sources were not re-read, since none of their locators lies in changed or affected text.

## Source issues

- **Misprint** in Laudenbach1974 at Chapter III, Remarque 4 after Définition 1.1, p. 63: the source says that two disjoint embedded spheres that are not null-homotopic are parallel. It should also require the two spheres to be homotopic to each other, as Appendix I, Proposition 1(2), does. Affects nothing.

## For the human reviewers

- none
