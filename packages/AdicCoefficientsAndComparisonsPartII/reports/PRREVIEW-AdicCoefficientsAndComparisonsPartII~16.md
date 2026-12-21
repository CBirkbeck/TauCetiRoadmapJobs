# Review of AdicCoefficientsAndComparisonsPartII (pull request #7211 at 9c3f422)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `18206f1`, which add §0.13, Cossart–Jannsen–Saito's embedded resolution of nowhere dense closed subschemes of dimension at most two in a regular excellent scheme; I checked it against their Corollary 0.4 and its proof (arXiv v2, p. 5), checked its four supplier citations and its consumer's use, and computed both of its Checks. The statement is correct, and the nowhere-dense hypothesis it adds is necessary: the corollary as printed fails when X contains a component of Z (recorded under Source issues). Accepted with no finding; two small corrections (the route's wording, and untouched §§0.11–0.12) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The route of §0.13 names its main step only as "embedded resolution with empty boundary", and no section of the repository states that step

An implementer reading the route (line 341) does not learn what the first step provides, or that it is the bulk of the work. That step is Cossart–Jannsen–Saito Theorem 0.3 with B = ∅, the main theorem of the source (cjs lines 77–106, pp. 3–4). I searched the open and merged roadmaps for "Corollary 0.4", "embedded resolution" and the source's title. No roadmap states Theorem 0.3. LocalUniformization explicitly leaves embedded resolution of surfaces outside its layers, and EnriquesSurfaces §2.3 covers only curves on regular surfaces. The locator "Corollary 0.4 and its proof using Theorem 0.3" makes that theorem part of the work §0.13 asks for, so this is a matter of clarity, not of ownership.

A smallest repair would rewrite the first sentence of the route. One possible text: "One proof route applies Cossart–Jannsen–Saito's embedded resolution with boundary (Theorem 0.3) with B = ∅, proved here as part of this section. It gives a projective surjective π₁ : Z₁ → Z, an isomorphism over Z ∖ X_sing, with Z₁ and the strict transform X₁ regular, an exceptional strict normal crossings divisor B₁, π₁⁻¹(X) = X₁ ∪ B₁, and X₁ transversal to B₁. It then blows up X₁, …".

## C02 — Untouched text: §§0.11 and 0.12 apply Corollary 0.4 in their routes without citing §0.13, which now states it

The routes of §0.11 (line 304) and §0.12 (line 324) each restate Cossart–Jannsen–Saito Corollary 0.4 as a step, applied to a nowhere dense D that they show to be nowhere dense. Their *Needs:* lines (316, 335) cite §0.8 and the suppliers but not §0.13. A reader therefore does not see that this roadmap owns the step. The Scope and ownership paragraph (line 1646) also lists what the layers own without naming embedded resolution. This text predates the change, and this pull request cannot edit it as a supplier addition. In a separate pull request, both *Needs:* lines would gain §0.13 (no cycle arises: §0.13 needs only §0.8 and suppliers), and the ownership list would name it.

## N01 — The second Check of §0.13 reads "a surjective inverse image is all of Z′", which is garbled

Line 348 means: for surjective π, the inverse image of X = Z is all of Z′, which is nonempty and of codimension zero. Writing it so would make the Check read as intended.

## N02 — Untouched text: the Dependencies paragraph of Layer PA.0 keeps an item that no *Needs:* line cites in that form

Line 358 still lists "TauCetiRoadmap.SchemeAndStackFoundations §0.9, noetherian approximation and finite-presentation descent" as an item of its own. §0.9 is already covered by the range §§0.9, 0.16–0.21 in the same paragraph. This was carried over from the previous review, for a separate pull request.

## Previous review

The previous review (of another pull request, which has since merged into `main`) had no finding. Its C01 asked for a correction to that pull request's description, which this pull request does not carry: not applicable. Its N01 is not repaired: line 358 is unchanged, and it is written again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.13, X = ∅ | Z any regular excellent scheme | π = id; reduced preimage ∅, the empty divisor, which §0.8 and SchemeAndStackFoundations §4.17 allow | Holds | None |
| §0.13, Check 1: Z = A²_k, X the origin | Charts k[x,t] (y = xt) and k[s,y] (x = sy) | Preimage x = 0, resp. y = 0, glued by t = 1/s: E ≅ P¹_k, codimension 1; identity leaves codimension 2 | Check true | None |
| §0.13 without nowhere-dense, X = Z = Spec k (Check 2; cjs Cor 0.4 as printed) | Any surjective projective π | π⁻¹(X) = Z′ ≠ ∅, codimension 0; an snc divisor has codimension 1 everywhere | Corollary as printed fails; README hypothesis needed | None (source issue) |
| §0.13, Z = Spec k ⊔ A²_k, X = Spec k ⊔ {0} | Component containment | X contains the component Spec k, so it is not nowhere dense and is excluded; failure as in the row above | Hypothesis is sharp | None |
| §0.13, X = V(y) ⊂ A²_k | Theorem 0.3 with B = ∅ | X_sing = ∅ ⇒ π₁ = id, X₁ = X, B₁ = ∅; blowing up a Cartier divisor is id; preimage V(y) snc | Holds with π = id | None |
| §0.13, X the nodal cubic, char k ≠ 2 | Blow-up of the node | C̃ meets E transversally in 2 points; final blow-up of Cartier C̃ is id; C̃ + E snc (SchemeAndStackFoundations §4.17 Check) | Holds | None |
| §0.13, ambient dimension 3: X a line in A³_k | X regular | π₁ = id; blowing up the line gives E, a P¹-bundle over it, regular of codimension 1 | Holds; ambient dimension unrestricted | None |
| Route: "final blow-up remains surjective" | X₁ ⊂ Z₁ after Theorem 0.3 | X₁ is the closure of a nowhere dense subset of a dense open, so nowhere dense; the blow-up is proper and an isomorphism over a dense open, hence surjective | True; fails if X₁ contains a component (empty blow-up) | None |
| "Z′ regular", "isomorphism over Z ∖ X" | cjs lines 92, 135–142 | Z₁, X₁ regular ⇒ Bl_{X₁}Z₁ regular; π₁ iso off X_sing, π₁⁻¹(Z∖X) ∩ X₁ = ∅, π₂ iso off X₁ | Supported by the proof (the corollary states neither) | None |
| "strict" against cjs's "simple" normal crossings | cjs Definition 3.1(2); SchemeAndStackFoundations §4.17 | cjs: B(x) cut out by a product of part of a regular system of parameters; §4.17: components regular, D_J regular of codimension \|J\| | Same notion | None |
| Consumer: LogicAndDefinabilityInNumberTheoryPartII §1.4, condition (G)_{2,q} | X′ regular projective irreducible over 𝔽₂, W ⊊ X′ closed, dim W ≤ 2 | W nowhere dense; π of degree 1; Z′ irreducible, since no component lies in the divisor π⁻¹(W)_red; projective over 𝔽₂ | §0.13 covers the use | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.13 | §0.8 (this roadmap) | yes, line 219 | yes: snc supports, the empty support allowed | the conclusion's convention |
| §0.13 | SchemeAndStackFoundations §0.21 | yes, on main (README line 1946) | yes: `IsExcellentScheme`, locally noetherian | the hypothesis "excellent" |
| §0.13 | SchemeAndStackFoundations §4.13 | yes, on main (line 8027) | yes: `TauCeti.AlgebraicGeometry.IsRegular` | the hypothesis "regular" and the regularity of Z′ |
| §0.13 | SchemeAndStackFoundations §4.17 | yes, on main (line 8487) | yes: `IsStrictNormalCrossings`; its Check makes the empty divisor SNC | the conclusion |
| §0.13 | StableReduction §4.1 | yes, on main (line 813) | yes: the blow-up of a finite-type quasi-coherent ideal is projective | the blow-ups of the route; that the composite is projective comes from cjs Theorem 0.3 |

Downstream use: the consumer's condition (G)_{2,q} (LogicAndDefinabilityInNumberTheoryPartII §1.4), 5 clauses. Regular excellent ambient → §0.13 hypothesis (finite type over 𝔽₂, SchemeAndStackFoundations §0.21). W nowhere dense → X′ irreducible and W proper closed. Generically finite surjective map of degree prime to 2 → π projective surjective and an isomorphism over X′ ∖ W. Regular projective irreducible source → Z′ regular, irreducible by the row above, projective over 𝔽₂. Reduced preimage snc → the conclusion of §0.13.

- Source locators checked against the text: cjs Corollary 0.4 and its proof (cjs lines 131–142, printed p. 5), Theorem 0.3 (lines 77–106, pp. 3–4), Definition 3.1 and Lemma 3.2 (lines 1475–1490, p. 40). The seeded sample: none of its fifteen targets lies in the changed passage or depends on it.
- Library and supplier declarations opened: SchemeAndStackFoundations §§0.21, 4.13, 4.17 and StableReduction §§2.5, 4.1 on main; `IsAlteration.IsGenericallyEtale` in SchemeAndStackFoundations' Suggested.lean (line 1259).
- Cross-roadmap citations resolved: the 4 of the table; the consumer's 3 citations of §0.13 (LogicAndDefinabilityInNumberTheoryPartII lines 491, 506, 1514). With the repository's own citation parser, the three citations of LefschetzPencilsAndVanishingCycles §0.13 in this README (lines 906, 921, 1041) still resolve to that roadmap, not to the new §0.13.
- Numbering: §0.13 follows §0.12 at the end of Layer PA.0, before its Examples. The only earlier mentions of "0.13" in the README cite LefschetzPencilsAndVanishingCycles, so the id is free; no old line changes (15 insertions, 0 deletions).
- Duplication: no roadmap on main or at an open head states Cossart–Jannsen–Saito Corollary 0.4 or Theorem 0.3; EnriquesSurfaces §2.3 states only curves on noetherian regular surfaces by closed-point blow-ups (Stacks 0BIC), under other hypotheses.
- Automatic checks: all passed. Dependency check: `depcheck: 56 roadmaps, 197 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 18206f1ca23f`.
- Elaboration: `lake env lean` on TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean exits 0; the only warnings are the two `sorry` (lines 127, 137). No Lean file of this folder changes, so the six signatures are those of the previous review; §0.13 is no headline.
- Pull request text, read against this head: the description says that LogicAndDefinabilityInNumberTheoryPartII §1.4 uses the new §0.13, "embedded resolution of nowhere dense closed subschemes of dimension at most two in a regular excellent ambient scheme of arbitrary dimension", appended to its layer. All of this is true at this head. No heading, layer, item or declaration of this folder is removed or renumbered, and no supplier is added or dropped.

Overlap check: read LocalUniformization, ToroidalSemistableReduction and EtaleDualityAndPerverseSheavesPartII (main), SchemeAndStackFoundations and NormalizedLinksAndModelFunctions (open), and EnriquesSurfaces (main). Embedded resolution of excellent closed subschemes of dimension at most two has one owner, this roadmap's §0.13. LocalUniformization excludes it from its layers. EnriquesSurfaces §2.3 owns only its special case of curves on regular surfaces, under its own hypotheses. No other open pull request changes this folder.

Source independence: changed passages only: 3 passages of §0.13 (statement, route, Checks) compared with 1 source (cjs Corollary 0.4 and its proof, cjs lines 131–142). The longest shared run is 7 words, the hypothesis "Let Z be a regular excellent scheme", which the mathematics forces. Largest share: ilo14, 69 of 201 source-key mentions in the README body (temkin17 61). No layer added, removed or reordered, so contents not compared.

Research link: the layers lead to Temkin's desingularization by p-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023). §0.13 is the embedded resolution of Cossart–Jannsen–Saito that §§0.11–0.12 and Kerz–Saito's condition (G) use. Based on the README's summary and the texts read.

Scope: mainstream mathematics — §0.13 is Cossart–Jannsen–Saito Corollary 0.4, published by Springer in Lecture Notes in Mathematics (2020; Crossref record of the book), arXiv v2 numbering read. The headline sources are Temkin, Annals of Mathematics 186 (2017), read on the cached text, and Illusie–Laszlo–Orgogozo, Astérisque, SMF (Crossref DOI 10.24033/ast.935).

## Not verifiable

- The published Lecture Notes version of cjs is behind Springer's paywall: I could not check whether its Corollary 0.4 adds the missing hypothesis or keeps the arXiv numbering. The README cites arXiv v2, which I read.

Automatic checks set aside as false positives: the citation lookup reports the generic-étaleness predicate on alterations, named in the SchemeAndStackFoundations contract (line 1699), as found nowhere. It is declared in that roadmap's own Suggested.lean (line 1259), which the lookup does not search.

## Source issues

- **Error** in cjs at Corollary 0.4, printed p. 5 (arXiv v2): the source asserts the corollary for every reduced closed X ⊂ Z of dimension at most two; it should require that X contain no irreducible component of Z, since for X = Z = Spec k no surjective π makes π⁻¹(X) a divisor, and the proof's appeal to Definition 3.1 needs r ≥ 1; affects a stated result.

## For the human reviewers

- none
