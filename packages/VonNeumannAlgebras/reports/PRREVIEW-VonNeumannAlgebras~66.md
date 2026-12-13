# Review of VonNeumannAlgebras (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `571d722`. The change is the item V9.IntegrableDiscreteSeries of Layer 9 (statement, route, remark and *Needs:* line), one clause in the layer's sentence on Schur orthogonality and formal degree, and the three list lines that go with them (Layer 9's Dependencies, the BanachAlgebras supplier paragraph, the Barnes reference); the statement and its route were recomputed, the two BanachAlgebras sections read on `main`, and the pinned Tau Ceti searched for the same object. There are no findings: accepted, with one small correction in untouched text (a line of the `Suggested.lean` docstring that the pinned Tau Ceti has overtaken) and one format note carried from the previous review, neither blocking. One item is left for the human reviewers: the two printed sources of the changed text have no legal copy.

## C01 — Untouched text: the module docstring of `Suggested.lean` (lines 58–60) says the pins have "no square-integrable representation or formal degree", and the pinned Tau Ceti has both

A reader of the docstring concludes that Layer 9's formal degree cannot be written against the pins, and an implementer of V9.IntegrableDiscreteSeries would look for a carrier that is already there. At the pin, `TauCeti/RepresentationTheory/Continuous/Unitary/SquareIntegrable.lean` declares `ContRepresentation.squareIntegrableVectors` and the coefficient map `ContRepresentation.coeffLp`, and `TauCeti/RepresentationTheory/Continuous/Unitary/FormalDegree.lean` declares `ContRepresentation.HasFormalDegree` (positivity and `∫|⟪π(g)v,w⟫|² = ‖v‖²‖w‖²/d`) and `ContRepresentation.formalDegree`, for an arbitrary measure and with no countability hypothesis. The second reason the docstring gives stands: the covolume formula is an identity between Layer 7 coupling dimensions, which the pins lack.

The pull request did not write this line and the change does not depend on it, so this is a remark for a separate pull request: keep the second reason and replace the first, for example "the pinned Tau Ceti has `ContRepresentation.formalDegree`, but the covolume formula is an identity between Layer 7 coupling dimensions".

## N01 — `*` denotes both convolution and the involution in the route of V9.IntegrableDiscreteSeries

In the route (lines 2565 and 2569), `e_π*=e_π` and `e_π*f**f*e_π` can be read in more than one way. Writing the involution as a superscript (`e_π^*=e_π`, `e_π * f^* * f * e_π`) would remove the ambiguity. Carried from the previous review.

## Questions for the author

- Does Barnes state the range of `ρ(e_π)` for an arbitrary unitary representation ρ at Lemma 1, p. 233, with Proposition 1 on the earlier pp. 230–231, as the locator says? No legal copy of the paper could be read, so I could not tell which part of the statement is his and which the route written here supplies.
- Does Goodman–de la Harpe–Jones §3.3 state Schur orthogonality and the formal degree without second countability, as the sentence at line 2518 now does under that locator? The statement is true in that generality (the proof uses only Schur's lemma for a closed intertwining operator, and the pinned Tau Ceti states the formal degree with no countability hypothesis); the book could not be read, so I could not check that its hypotheses cover it.

## Previous findings

- none: the previous review (of `61d121e`) had no findings. Its C01 (the layer's Schur orthogonality and formal degree did not say for which groups they are stated) is repaired: lines 2517–2519 now read "For square-integrable irreducible unitary representations of a unimodular locally compact group G, which need not be second-countable, construct coefficient maps into L²(G)…". Its N01 (two uses of `*`) is not repaired and is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| V9.IDS: `e_π*e_π=e_π`, `e_π(g⁻¹)=conj e_π(g)` | general π, Schur in the form `∫⟪a,π(g)b⟫⟪π(g)d,c⟫dg=d_π⁻¹⟪a,c⟫⟪d,b⟫` | `(e*e)(x)=d²∫⟪π(y)w,w⟫⟪π(x)w,π(y)w⟫dy=d²·d⁻¹⟪π(x)w,w⟫=e(x)`; `e(g⁻¹)=d⟪w,π(g)w⟫=conj e(g)` | holds | none |
| V9.IDS: `π(e_π)` is the projection on ℂw | general π, vectors u, v | `⟪u,π(e)v⟫=d∫⟪π(g)w,w⟫⟪u,π(g)v⟫dg=⟪u,w⟫⟪w,v⟫` | holds | none |
| Sign convention `e_π=d_π·conj⟪w,π(g)w⟫` | `G=S¹`, `π=zⁿ`, `ρ=zᵐ` | `e=z⁻ⁿ`; `ρ(e)=∫z^(m−n)=δ_(mn)`; without the conjugate `δ_(m,−n)`: the conjugate is needed | holds | none |
| Route: `e_π*f*e_π=⟪w,π(f)w⟫·e_π` | general f in `L¹` | `(f*e)(x)=d⟪π(x)w,π(f)w⟫`; `e*(f*e)(x)=d²·d⁻¹⟪π(x)w,w⟫⟪w,π(f)w⟫` | holds | none |
| Route: `‖ρ(f)x‖²=‖π(f)w‖²‖x‖²`, `T(w)=x` | x in the range of `ρ(e)` | `⟪x,ρ(e f* f e)x⟫=⟪w,π(f*f)w⟫‖x‖²`; `T(π(e)w)=ρ(e)x=x` | holds | none |
| Range of `ρ(e_π)` on a non-abelian group | `G=S₃`, π the 2-dimensional representation, ρ regular, Haar mass 1, `d_π=2` | `tr ρ(e)=(2/6)·⟪w,w⟫·6=2`; `dim Hom_G(π,ρ)=2`, and `T↦Tw` is injective | holds | none |
| Remark: weight 2 on `SL₂(ℝ)` | coefficient `≈e^(−kt)`, Haar density `≈e^(2t)` | `L²` iff `2k>2` (k=2 yes); `L¹` iff `k>2` (k=2 no) | holds | none |
| Layer 9 sentence without second countability | `(ℤ/2)^ℝ`, a character χ; Tau Ceti `HasFormalDegree` | `∫|χ|²=1=‖v‖²‖w‖²/d` with `d=1`; the pinned definition has no countability binder | holds | none |
| Docstring claim on Layer 9 (`Suggested.lean` 58–60) | pinned Tau Ceti | `ContRepresentation.formalDegree`, `HasFormalDegree`, `squareIntegrableVectors` exist | claim out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.2 | yes, on `main`, "7.2 Convolution and approximate identities" | yes: `(f*h)(x)=∫f(y)h(y⁻¹x)dμ(y)`, `f*(x)=c(x)·conj f(x⁻¹)`, the Banach algebra and isometric involution, "no standing second-countability" | covers a unimodular group that is not second-countable |
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.3 A7.IntegratedRepresentations | yes, on `main` | yes: the integrated operator of a uniformly bounded strongly continuous representation on a Banach space, its multiplicativity for convolution on arbitrary locally compact Hausdorff groups, and "both inverse laws and intertwiner compatibility" | `ρ(f*)=ρ(f)*` is proved in the item's own route |
| Layer 9 Dependencies; supplier paragraph "From BanachAlgebras" | BanachAlgebras §§7.2–7.3 | yes, as above | yes | the two added list lines name only what the item's *Needs:* line names |

- The change: 44 lines added and one changed in `README.md`; `Suggested.lean` and every other file of the folder are as on the merge base. Record: 14 layers at the merge base and at this head; no heading, labelled item or declaration removed or retitled.
- Library declarations opened at the pin: `ContRepresentation.HasFormalDegree` and `ContRepresentation.formalDegree` (`TauCeti/RepresentationTheory/Continuous/Unitary/FormalDegree.lean`), `ContRepresentation.squareIntegrableVectors` and `coeffLp` (`…/Unitary/SquareIntegrable.lean`), `TauCeti.IsIdempotentKernel` (`TauCeti/MeasureTheory/Group/Convolution/IdempotentKernel/Basic.lean`). The last is the abstract kernel with its action on the right regular representation; it states neither that a coefficient of a discrete series is one nor the range of `ρ(e_π)` in an arbitrary ρ, so the new item duplicates nothing at the pin.
- Cross-roadmap citations resolved: 2 in the changed sections (the table), both on `main`; BanachAlgebras is not changed by this pull request. One consumer of the item, RowTowerAndRallisIdentities 5.2a (in this pull request), states it as its second-countable case with the same hypotheses.
- Source locators checked against the text: 0 (Barnes 1980 and Goodman–de la Harpe–Jones have no legal copy). The seeded sample (1.2, 1.3, the sections of Layer 11, 13.1) lies wholly outside the change and was not re-read; no locator is flagged unverified in the README.
- Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` gave 33 `declaration uses sorry` warnings and nothing else. No declaration changed, so the one-tactic probe and the `#check` comparison were not repeated; the elaborated signatures show no lost section binder.
- Pull request text: the description says each added section is "stated in the generality of its source"; the item says of Barnes "proved there for every unimodular locally compact group" and is stated so. Nothing in the title or description is contradicted by this folder's change; the description names no removal or renumbering here and there is none.

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras, OperatorAlgebraDynamics (on `main`; their open revisions do not touch Layer 9's subject); the results list was empty; nothing shared: the projector of V9.IntegrableDiscreteSeries is stated only here (a search of every roadmap, open and on `main`, finds it elsewhere only as the citation in RowTowerAndRallisIdentities 5.2a), `L¹(G)` and its integrated representations are owned by BanachAlgebras §§7.2–7.3 and cited, and RepresentationTheory/DufloMoore §2.3 cites Layer 9 for the scalar formal degree. The two open pull requests that also change this folder do not conflict in it.

Source independence: changed passages only; 4 changed passages (the statement, the route, the remark on compact groups and `SL₂(ℝ)`, the clause of the layer's sentence), 0 compared with their 2 sources, Barnes 1980 and Goodman–de la Harpe–Jones, neither of which could be read legally. No layer added, removed or reordered, so the arrangement was not compared; largest share of the README's locators as the previous review counted it: anantharaman-popa, 38 of about 139.

Research link: Layer 13 states the classification of injective factors (Connes; Haagerup 1987, 2016). The added projector (Barnes 1980), with Layer 9's formal degrees (Goodman–de la Harpe–Jones), is the general theorem of which RowTowerAndRallisIdentities 5.2a is the second-countable case. Rests on the README's Summary and References.

## Not verifiable

- Barnes 1980, Lemma 1 (p. 233) and Proposition 1 (pp. 230–231), cited in V9.IntegrableDiscreteSeries: no legal copy (looked in the texts the project holds; the publisher's page is paywalled). The statement was checked by computation only.
- Goodman–de la Harpe–Jones, §3.3, pp. 142–148, the locator of the sentence the change widens: a book with no legal copy among the texts the project holds; its hypotheses on G were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Barnes 1980 (Proc. Edinburgh Math. Soc. 23, 229–238, DOI 10.1017/S0013091500003114), the only source of V9.IntegrableDiscreteSeries (README lines 2551–2562), has no legal copy; its locators and the item's wording were not compared with it.
- Not tested: Goodman–de la Harpe–Jones §3.3, cited at README line 2521 for Schur orthogonality and formal degree now stated without second countability, could not be read; whether the book assumes it is unchecked.
