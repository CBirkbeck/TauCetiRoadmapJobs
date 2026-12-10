# Review of ResolutionOfSingularitiesCharacteristicZero (pull request #4741 at 800bf26)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `8767275`. It checks the new §7.15 (its main statement, the two statements it now proves first, the proof route and five Checks), the downstream-consumer sentence and the new Tau Ceti contract paragraph against Temkin 2008 at every cited locator, against §7.7, the supplier sections on main, the pinned Tau Ceti and LocalUniformization §6.2 at this head. Accepted: the previous finding is repaired, since strictification with centres in the non-strict locus and semi-strict principalization in one blowup are now statements of §7.15 with their own locators and routes, and no finding remains. There are two small corrections (one on untouched text) and two format notes (one on untouched text), none blocking; nothing is left for a human to decide.

## C01 — The new contract paragraph names an instance that does not exist at the Tau Ceti commit its subsection gives

The paragraph added under `### From Tau Ceti` (line 1243) cites `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`, and the subsection opens "Use the pinned Tau Ceti at `a91d3aa`" (line 1239). A reader who checks out that commit to find the instance finds no file: at `a91d3aa` the directory `TauCeti/RingTheory/RegularLocalRing/` holds `Basic`, `Flat`, `Intersection` and `Node` only. The instance is in `TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean` at the commit the manifest pins, `f98bd9c`, of which `a91d3aa` is an ancestor.

The smallest change is to give the manifest's commit in the opening sentence of the subsection (the two other declarations of it I opened, `affineBlowupι` and `isRegularLocalRing_stalk_blowup_iff`, are at `f98bd9c` too), or to say in the new paragraph that the instance is at the manifest's pin `f98bd9c`.

## C02 — Untouched text: the module docstring of `Suggested.lean` (lines 16–26) and §6.3 of the README predate the scheme blowup and Cartier separation in the pinned Tau Ceti

The docstring says the principalization and Cartier-separation statements "require general scheme blowups" and that "the missing carrier for the Cartier-separation headline is the scheme blowup". The pinned Tau Ceti has `AlgebraicGeometry.Scheme.IdealSheafData.blowup` (`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`) and the residual divisors of §6.3, `blowupSupResidualLeft` and its companions (`TauCeti/AlgebraicGeometry/Blowup/CartierSeparation.lean`). For a separate pull request: name these on an *In Tau Ceti:* line in §6.3 and bring the docstring's account of the missing carriers up to the pin. This pull request does not touch either passage.

## N01 — One *Needs:* line serves the three statements of §7.15

The strictification statement (line 1145) uses only SchemeAndStackFoundations §§4.13, 4.17 and StableReduction Layer 4; §7.7, §0.21 and the factoriality instance enter with the second statement and the theorem. A clause saying so on line 1151 would keep an implementer of the strictification from waiting on §7.7.

## N02 — Untouched text: the Mathlib contract (line 1235) gives the pin as `6b7abb3`

The manifest pins Mathlib at `9a422c5`.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §7.15 main statement (seeded) | `A²_ℚ`, `J=(x,y)`; `J=(1)`; `X=Spec ℚ`; `X=∅` | One blowup at 0, `J·O=I_E`, centre `{0}⊂V(J)`; unit ideal: all centres empty, π identity; empty tower | Holds |
| §7.15, generic-nonzero hypothesis | `J=0` on one component of `A¹⊔A¹` | `J·O=0` there, never invertible; generic point then outside the locus | Needed and present |
| §7.15, clause "`V(J)` the subscheme, not the set" (changed) | `J=(x²,xy)` | Set `V(x)` SNC everywhere; `J/mJ` has dimension 2 at 0, so not invertible; origin outside locus | Holds for the ideal reading only; now stated |
| Strictification with control of centres (new) | Nodal cubic `y²=x²(x+1)`; `V(xy)`; `D=∅`; one component with 3 branches at a point of a threefold | Node: 2 branches, centre the node, `y=xt` gives `x²(t²−x−1)`, `C̃` meets `E` at `t=±1`, max drops 2→1, `m=1`. `V(xy)`: max is 1<2, `m=0`. Threefold: 3→2→1, double curves disjoint after step 1 | Holds; excludes blowing up the crossing point of an SNC pair |
| Strictification, centre images in non-SNC set | Induction on j | Over the SNC open set each component has one branch, so no centre meets its inverse image and `Y_j→Y` is an isomorphism there | Holds; matches Temkin Lemma 4.2.4 |
| Semi-strict principalization in one blowup (new) | `J=(x,y)`; `J=(y²−x³)`; `J=(1)` | `I_0=(x,y)`, zero set `{0}` off the locus `A²∖0`; cusp: composite of three point blowups over 0 is one blowup supported at 0 (Lemma 2.1.4); `I_0=(1)` | Holds; Theorem 1.1(iii), Defs 2.2.6(i), 2.2.10(iii), Lemma 2.3.7 support it |
| Proof of the theorem: first centre nowhere dense | Generic point η | `O_η` a field, `J_η=(1)`, empty divisor is strictly monomial | True |
| Proof: pullback invertible, monomial generator | `X_n→X_1` birational between regular schemes | Local maps injective between domains; generator is unit times `∏u_k^{m_k}`, `m_k≥1`, by factoriality | True; instance at the pin |
| Check 1 | Blowup of `A²_ℚ` along `(y²−x³)`, `J=(1)` | Invertible centre, so isomorphism; centre nonempty, `V(J)=∅` | True, tests the centre clause |
| Check 2 | `J=(x²y³)`; `J=(x,y)` | Locus all of `A²`, multiplicities 2, 3, support `V(xy)`; origin outside for `(x,y)` | True |
| Check 3 (new) | `J=(x²,xy)`, charts `y=xv`, `x=uy` | `(x²,x²v)=(x²)`; `(u²y²,uy²)=(uy²)`; `u=0` strict transform of `V(x)`; exceptional `x=0`, `y=0` | True |
| Check 4 | Cusp, three point blowups | `x²(y₁²−x)`; `x₂²y₁³(y₁−x₂)`; `2+3+1=6` | `C̃+2E₁+3E₂+6E₃`: true |
| Check 5 | Cusp curve, `J=(1)` | Empty centres force π identity, source singular | True |
| §7.7 (seeded; §7.15 relies on it) | Its locus and locators against Temkin | Locus = `(X,Z)sreg` of Def 2.2.3(ii); Theorem 1.1(iii), Prop 4.2.1, Lemma 4.2.4, §4.3, Lemma 2.3.7 read | Supports §7.15's use |
| Downstream sentence (line 1222) | LocalUniformization §6.2 at this head | Applies §7.15 to regular `X₂` and `J`, uses centres over `V(J)` and SNC support containing the exceptional locus | True |
| Tau Ceti contract paragraph (line 1243) | Instance at `f98bd9c` and at `a91d3aa` | Present in `UniqueFactorization.lean` at the pin; file absent at `a91d3aa` | True at the pin; C01 |
| Headline `formalDivision` | `m=0`; `n=m=1`, `F=X` | `qr.2=G` unique; `G=qX+r`, `r` constant, unique | Holds |
| Headline `hsLexStabilization` | Constant sequence; bare functions `(1,0,…)>(0,1,0,…)>…` | `j₀=0`; the bare lex order has infinite descent, so the ideals carry the content | Holds as stated on ideals |
| Headline `exists_resolution` | `k[x,e]/(e²,xe)`; `k[e]/(e²)`; `∅` | Smooth locus `D(x)` dense, `Spec k[x]` resolves; second excluded by density; `Y=∅` | Holds |

- Previous review, finding by finding: R01 — repaired ("Prove first strictification with control of the centres…", "Prove next semi-strict principalization in one blowup…", each with its locator and route; the two "not derived in this section" sentences are gone). C01 — repaired (contract paragraph at line 1243; see C01 above for its commit). C02 — repaired (the description now says "It also revises **ResolutionOfSingularitiesCharacteristicZero**, which is on main", and the title names both folders). C03 — not repaired, untouched text: C02 above. N01 — not repaired: deferred (D01). N02 — repaired (the Check on `J=(x²,xy)` and the clause on the subscheme). N03 — not repaired: the Tau Ceti half is C01, the Mathlib half is N02.
- Source locators checked against the text, Temkin 2008 arXiv v2: Theorem 1.1(iii) and the semi-strict definition (Temkin2008 lines 83–93, p. 2), blowup conventions and Lemma 2.1.4 (lines 272–302, pp. 6–7), Definitions 2.2.1, 2.2.3 and Lemma 2.2.2 (lines 432–458, pp. 9–10), Definitions 2.2.6 and 2.2.10(iii) (lines 513–558, pp. 11–12), Lemma 2.3.3 (line 612, p. 13), Lemma 2.3.7 (line 709, p. 15), Proposition 4.2.1 (line 1168, p. 25), Lemma 4.2.4 (line 1262, p. 27), Lemma 4.3.1 and the proof of Theorem 1.1 (lines 1407–1462, pp. 29–31): eleven locators, all supporting the text. Of the seeded targets, 7.7 and 7.15 fall in changed or affected text and were checked; the other thirteen (1.10, 2.9, 2.11, 2.12, 2.14, 3.4, 3.6, 3.7, 5.2, 5.6, 6.2, 7.0, 7.3) lie in untouched text the change does not affect. No locator is flagged as unverified.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` (`TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean`), `AlgebraicGeometry.Scheme.IdealSheafData.blowup` (`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`), `blowupSupResidualLeft` (`TauCeti/AlgebraicGeometry/Blowup/CartierSeparation.lean`), `affineBlowupι`, `isRegularLocalRing_stalk_blowup_iff`.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§0.21, 4.13, 4.17 (`nc_to_snc`, `.local_equation`) and StableReduction Layer 4 on main; LocalUniformization §6.2 and its contract at this head. Layer record: no layer or item removed, retitled or renumbered; one section id added. Files changed outside the folder: only `TauCetiRoadmap/LocalUniformization/`, the pull request's own.
- Automatic checks: all passed. Dependency check: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Elaboration of `Suggested.lean`: three `declaration uses sorry` warnings (lines 48, 66, 81), no error; the file is unchanged by the pull request and its four elaborated signatures keep their binders.
- Downstream use: LocalUniformization §6.2's logarithmic form, 6 clauses: regular noetherian quasi-excellent `X₂` → the consumer's route with SchemeAndStackFoundations §0.21; `J` nonzero at generic points → the consumer; finite composite of blowups → §7.15 with StableReduction Layer 4; centres over `V(J)` → §7.15 (its two first statements); `J·O` invertible with SNC support → §7.15 with the Tau Ceti instance; exceptional locus inside the support → §7.15.
- Overlap check: read WeightedResolutionCharacteristicZero, WeakFactorizationOfBirationalMaps, AlgebraicModuliForArithmeticGeometry, AdicSpacesPartV, AdicCoefficientsAndComparisonsPartII; nothing shared. WeightedResolutionCharacteristicZero principalizes by weighted blowups, WeakFactorizationOfBirationalMaps asks by a declared gap for functorial principalization of monoidal triples, the three on main consume §§7.0, 7.1, 7.5–7.8. SchemeAndStackFoundations §4.17 owns `nc_to_snc`; §7.15 states the refinement by the position of the centres and says so. Eight open pull requests change this roadmap, all merging cleanly with this head; none drops a cited id.
- Source independence: 8 passages compared with 1 source, changed passages only (the §7.15 statement, the strictification and one-blowup statements, three proof steps, the new Check and the contract paragraph against Temkin 2008 Theorem 1.1, Definitions 2.2.1–2.2.10, Lemmas 2.1.4, 2.3.3, 2.3.7, 4.2.4, §4.3), none shared beyond standard names; arrangement not compared, no layer being added, removed or reordered; largest share of the README's citations Temkin 2011.
- Research link: Layer 7 and §7.15 state Temkin's desingularization of quasi-excellent ℚ-schemes (Temkin 2008, Adv. Math. 219; Temkin 2011), built on Bierstone–Milman–Temkin's field input; §7.15 feeds the logarithmic local uniformization of LocalUniformization §6.2, after Zariski 1944. Rests on the README and on Temkin 2008 read at its locators.

## Not verifiable

- The published pagination of Temkin 2008 (Adv. Math., paywalled) was not checked; the README cites theorem, definition and lemma numbers, read in arXiv v2.

## Source issues

- **Misprint** in Temkin2008 at the proof of Lemma 2.2.5, p. 11: the source says the étale-local divisor is SNC at u if and only if X is normal crossing at x; it should be Z, not X; affects nothing.

## For the human reviewers

- none
