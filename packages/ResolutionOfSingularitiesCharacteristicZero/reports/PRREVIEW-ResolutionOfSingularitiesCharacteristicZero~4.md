# Review of ResolutionOfSingularitiesCharacteristicZero (pull request #4741 at 30f8cdc)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 17 changed lines since `8767275`. It checks the new §7.15 (principalization of a regular quasi-excellent ℚ-scheme by blowups over the ideal), its four Checks and the new downstream-consumer sentence against Temkin 2008 at every cited locator, against §7.7, against the supplier sections it names and against LocalUniformization §6.2, which uses it. The statement and its Checks are true and match Temkin 2008. One finding remains. The clause that makes §7.15 more than §7.7, that every centre lies over `V(J)`, comes from two steps the route imports from Temkin and says are "not derived in this section", and no target, supplier section or pinned declaration states either step in the form used. There are three small corrections, one of them on untouched text, and three format notes, one on untouched text. Nothing is left for a human to decide.

## R01 (P2) — The centre clause of §7.15 rests on two inputs that no target, supplier section or pinned declaration states

The clause that every centre of π lies outside the strictly monomial locus, and hence over `V(J)`, is what separates §7.15 from §7.7, and LocalUniformization §6.2 consumes exactly this clause. The proof route (§7.15, line 1145) obtains it from two results of Temkin 2008 and says of each that it "is not derived in this section". As a result an implementer of §7.15 has nothing in the roadmap to build the clause on.

The first step needs Temkin's semi-strict desingularization in its blowup form: a single blowup along a coherent ideal whose support avoids the strictly monomial locus (Temkin 2008, Theorem 1.1(iii) with Definitions 2.2.6(i) and 2.2.10(iii) and Lemma 2.3.7; Temkin2008 lines 83–93, 513–558, 709–720). The route names §7.7 as the outline for this step, but §7.7 (line 1105) states only a projective birational modification that "can preserve" that locus. It says nothing about a blowup or about where the centre lies. §7.15's own first Check shows why that matters: being an isomorphism over an open set does not control where the centre is. The second step needs Temkin 2008, Lemma 4.2.4 (Temkin2008 line 1262): blowing up maximal self-intersections one at a time keeps the scheme regular, and every centre lies where the divisor is not SNC. SchemeAndStackFoundations §4.17 on main states `nc_to_snc` only as a finite sequence of blow-ups in strata whose reduced inverse image is SNC. It does not say where the centres lie, and blowing up the crossing point of an SNC pair is also a blow-up in a stratum.

The smallest change is to make both inputs assertions of this roadmap. One option is to replace the two "not derived in this section" sentences in §7.15 with statements proved there, under the locators already given:
- (i) the pair `(X,V(J))` has a desingularization that is one blowup along a coherent ideal supported off the strictly monomial locus;
- (ii) on a regular scheme with a normal crossings divisor, the blowups of maximal self-intersections keep the scheme regular, end with an SNC divisor, and have every centre in the non-SNC locus.

The other option is to strengthen the conclusion of §7.7 to Temkin's blowup form and state (ii) in §7.15. The rest of the route is sound: nowhere density of the first centre, invertibility of the pullback, and the monomial generator by factoriality.

## C01 — The Tau Ceti supplier contract does not name the factoriality instance that §7.15 now uses

§7.15's *Needs:* line (line 1147) adds `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`. It exists at the pin, in `TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean`, and says that every regular local ring is a unique factorization domain. `### From Tau Ceti` (line 1234) does not list it, so a reader of the contracts misses this dependency. One sentence there, naming the instance and what §7.15 uses it for, would close the gap.

## C02 — The description does not say that the pull request also revises ResolutionOfSingularitiesCharacteristicZero on main

The description presents the pull request as adding LocalUniformization, and its validation line says that no file outside that roadmap's folder changes. A reader is therefore not told that a roadmap on main is revised. The head, however, also changes `TauCetiRoadmap/ResolutionOfSingularitiesCharacteristicZero/README.md`: it adds §7.15 and a sentence under Downstream consumers. The description also lists ResolutionOfSingularitiesCharacteristicZero among the "suppliers on main", but LocalUniformization §6.2 cites §7.15, which only this pull request defines. Suggested addition: "It also revises ResolutionOfSingularitiesCharacteristicZero, on main: a new §7.15, principalization of regular quasi-excellent ℚ-schemes by blowups over the ideal (Temkin 2008), which LocalUniformization §6.2 uses, and one sentence under its Downstream consumers." The title could name both folders.

## C03 — Untouched text: the module docstring of `Suggested.lean` (lines 16–26) and §6.3 of the README predate the scheme blowup and Cartier separation now in the pinned Tau Ceti

The docstring says general scheme blowups are absent at the pins and that "the missing carrier for the Cartier-separation headline is the scheme blowup". The pinned Tau Ceti has `AlgebraicGeometry.Scheme.IdealSheafData.blowup` (in `TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`). It also proves the facts of §6.3 in `TauCeti/AlgebraicGeometry/Blowup/CartierSeparation.lean`: the residual divisors `blowupSupResidualLeft` and `blowupSupResidualRight`, `p*Dᵢ = F + D′ᵢ`, disjoint residual supports, the cross-sum identity, and Cartier residuals of Cartier divisors (`comap_blowupToBase_sup_mul_blowupSupResidualLeft`, `disjoint_support_blowupSupResidualLeft_blowupSupResidualRight`, `comap_mul_blowupSupResidualRight_eq`, `IsEffectiveCartier.blowupSupResidualLeft`, all in `AlgebraicGeometry.Scheme.IdealSheafData`). For a separate pull request: name these on an *In Tau Ceti:* line in §6.3, and update the docstring's account of which carriers are missing.

## N01 — §7.15 follows §7.8 with no §§7.9–7.14

Unless those numbers are reserved, 7.9 would let a reader find the section in sequence. LocalUniformization §6.2 and its contracts cite the number as well.

## N02 — A Check would pin down that the strictly monomial locus in §7.15 belongs to the ideal and not to the set `V(J)`

§7.7 defines the locus through the ideal, and the statement is false for the set reading. For example, take `J=(x²,xy)` on `A²_ℚ`. The set `V(x)` is SNC everywhere, yet the origin lies outside the locus because `J` is not invertible there. One blowup of the origin makes `J·O` generated by `x²` on one chart and by `x₁y²` on the other.

## N03 — Untouched text: the supplier contracts (lines 1230 and 1234) give Mathlib at `6b7abb3` and Tau Ceti at `a91d3aa`

The manifest pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §7.15, main statement | `A²_ℚ`, `J=(x,y)` | One blowup at the origin; `J·O=I_E` invertible, `E≅ℙ¹`; centre `{0}⊂V(J)`, nowhere dense | Holds |
| §7.15, ideal versus set reading of the locus | `A²_ℚ`, `J=(x²,xy)` | `V(J)_red=V(x)` SNC everywhere; `J` not invertible at 0; after blowup `(x²)` and `(x₁y²)` | Holds only with §7.7's ideal reading (N02) |
| §7.15, degenerate cases | `X=∅`; `X=Spec ℚ`; `J=(1)` | Empty tower; on `Spec ℚ`, `J≠0` forces `J=(1)`; π the identity | Holds |
| §7.15, generic-nonzero hypothesis | `J=0` on one component of `A¹⊔A¹` | `J·O=0` on that component, never invertible | Hypothesis needed and present |
| §7.15, isomorphism over `X∖V(J)` and density | Composite of blowups with centres over `V(J)` | Unit-ideal steps over `X∖V(J)`; complement of the Cartier `J·O` contains every generic point | Holds |
| §7.15, Check 1 | Blowup of `A²_ℚ` along `(y²−x³)` | Invertible centre, so an isomorphism; `J·O=(1)`; centre nonempty, not over `V(J)=∅` | True; separates the centre clause from the isomorphism clause |
| §7.15, Check 2 | `J=(x²y³)`; `J=(x,y)` | `V(xy)` SNC, locus is all of `A²`, multiplicities 2 and 3; origin outside for `(x,y)` | True |
| §7.15, Check 3 | Cusp, chart computations | `x²(y₁²−x)`; then `x₂²y₁³(y₁−x₂)`; then orders `2+3+1=6` | `C̃+2E₁+3E₂+6E₃`, SNC: true |
| §7.15, Check 4 | Singular cusp curve, `J=(1)` | Empty centres force π to be an isomorphism, so `X_n` is singular | True |
| Route step 1 against Temkin Theorem 1.1(iii), Definitions 2.2.6 and 2.2.10(iii), Lemma 2.3.7 | Read at the locators | Single blowup, centre in `(X,Z)ssing`, `Z′=Z×X′` scheme-theoretic and monomial | Source supports it; §7.7 does not state it (R01) |
| Route step 2 against Temkin Lemma 4.2.4 | Read at the locator | Each `X_i` regular, centres are maximal self-intersections, composite supported over `(X,Z)ssing` | Source supports it; §4.17 `nc_to_snc` lacks the location of the centres (R01) |
| Pullback invertibility and monomial generator | `X_n→X_1` dominant between regular schemes | Local maps injective between domains; generator is a unit times `∏u_k^{m_k}` with `m_k≥1` | True; the Tau Ceti instance exists at the pin |
| §7.7, as touched by R01 | Its statement against what §7.15 needs | Projective modification that preserves the locus; no blowup, no location of the centre | Does not provide the centre clause |
| SchemeAndStackFoundations §4.17 `nc_to_snc` (main) | Its statement against Lemma 4.2.4 | Blow-ups in strata with SNC reduced preimage; the crossing point of an SNC pair is also a stratum | Does not provide the location of the centres |
| Downstream-consumers sentence (line 1217) | LocalUniformization §6.2 at this head | Applies §7.15 to regular `X₂` and `J` for the logarithmic form | True |
| Headline `exists_resolution` | `k[x,e]/(e²,xe)`; `k[e]/(e²)`; `∅` | `D(x)` dense, `Spec k[x]` a closed immersion that is surjective; second excluded by the hypothesis; `Y=∅` | Holds |
| Headline `formalDivision` | `m=0`; `n=m=1`, `F=X` | `qr.2=G` is unique; `G=qX+r` with constant `r` is unique | Holds |
| Headline `hsLexStabilization` | Constant sequence | First disjunct at every step; `j₀=0` | Holds |

- Source locators checked against the text: Temkin 2008 (arXiv v2, the post-referee version) Theorem 1.1(iii) and the semi-strict definition (Temkin2008 lines 83–93, p. 2), Definitions 2.2.1 and 2.2.3 with Lemma 2.2.2 (lines 432–460, pp. 9–10), Definitions 2.2.6 and 2.2.10(iii) (lines 513–558, pp. 11–12), blowup conventions (lines 272–296, pp. 6–7), Lemma 2.3.7 (lines 709–720, p. 15) and Lemma 4.2.4 (lines 1262–1291, p. 27): eight locators, all supporting §7.15 as written.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` (`TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean`), `AlgebraicGeometry.Scheme.IdealSheafData.blowup` (`Blowup/IdealSheaf.lean`), and the Cartier-separation declarations (`Blowup/CartierSeparation.lean`).
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§0.21, 4.13, 4.17 and StableReduction Layer 4 on main; LocalUniformization §6.2 and its contract at this head. The WeakFactorizationOfBirationalMaps head declares two gaps that ask this roadmap for functorial pair resolution and principalization; §7.15 owns a non-functorial case without a boundary, so no object has two owners.
- Automatic checks: all passed. Dependency check: `depcheck: 33 roadmaps, 149 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` gives exactly three `declaration uses sorry` warnings (lines 48, 66, 81) and no error. The file is unchanged by this pull request, and its four elaborated signatures keep their binders.
- Previous review: the earlier review of this folder recorded no open finding. The passages of its repaired findings (§§2.1–2.3, 2.15, 6.3, 7.0) are untouched, since the diff deletes nothing. Layer record: no layer or item is removed, retitled or renumbered; one section id is added.
- Files changed outside the folder: only `TauCetiRoadmap/LocalUniformization/`, which is the pull request's own.
- None of the 15 seeded targets falls in changed or affected text. No locator is flagged as unverified.
- Downstream use: LocalUniformization §6.2's logarithmic form, 6 clauses: regular noetherian quasi-excellent `X₂` → the consumer's route with SchemeAndStackFoundations §0.21; `J` nonzero at generic points → the consumer; finite composite of blowups → §7.15 with StableReduction Layer 4; centres over `V(J)` → no provider (R01); `J·O` invertible with SNC support → §7.15 with §7.7, SchemeAndStackFoundations §4.17 and the Tau Ceti UFD instance; exceptional locus inside the support → §7.15.
- Overlap check: read WeightedResolutionCharacteristicZero, WeakFactorizationOfBirationalMaps, AlgebraicModuliForArithmeticGeometry, AdicSpacesPartV and AdicCoefficientsAndComparisonsPartII. The only shared object is quasi-excellent pair principalization; this roadmap owns it, WeakFactorizationOfBirationalMaps requests functorial forms of it by declared gaps, and the others consume §§5.1, 7.5–7.8. Eight open pull requests change this roadmap; all merge cleanly with this head and none drops a cited id.
- Source independence: 7 passages compared with 1 source, changed passages only (the §7.15 statement, three proof steps, the Checks and the downstream sentence against Temkin 2008 Theorem 1.1, Definitions 2.2.1–2.2.10, Lemmas 2.2.2, 2.3.7, 4.2.4). The longest shared run is 3 words ("of maximal multiplicity"). Arrangement not compared, since no layer is added, removed or reordered. The largest named share of the README's citations is Temkin 2011, with 20 mentions.
- Research link: Layer 7 and §7.15 restate Temkin's desingularization of quasi-excellent ℚ-schemes (Temkin 2008, Adv. Math. 219; Temkin 2011), which builds on Bierstone–Milman 1997. §7.15 feeds the logarithmic local uniformization of LocalUniformization §6.2, after Zariski 1944. This rests on the README and on Temkin 2008 read at its locators.

## Not verifiable

- The published pagination of Temkin 2008 (Adv. Math., paywalled) was not checked. The README cites theorem and lemma numbers, which were read in arXiv v2.

## Source issues

- **Misprint** in Temkin2008 at the proof of Lemma 2.2.5, p. 11: the source concludes that the étale-local divisor is SNC at u if and only if X is normal crossing at x; it should say Z, not X; affects nothing.

## For the human reviewers

- none
