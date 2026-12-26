# Review of TensorEndomorphismLocalizations (pull request #6764 at 7e9e304)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since the braiding-unitarity theorem that §4.1 consumes is now a section of CategoricalOperatorAlgebras, added by this pull request and cited by its id, and Galindo's corrected text supports it as stated. There are two small corrections (the id CA2d collides with another open pull request's CA2c–CA2d, and the new supplier section names one of its inputs only in prose) and one format note, none blocking. The licence question of the earlier reviews remains for the human reviewers.

## C01 — The id CA2d is also taken, for another subject, by an open revision of the same supplier

Whichever of the two pull requests merges second has to renumber its addition and every citation of it, and this roadmap's four citations of `CategoricalOperatorAlgebras §CA2d` (README lines 291, 300, 308 and 354, and the module docstring of `Suggested.lean`, line 33) are among them. On main the layer CA2 of `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md` ends at CA2b, so the next free id is CA2c; this pull request adds "CA2d. Automatic unitarity of braidings" (line 618) and leaves CA2c unused. Pull request #6785 adds to the same layer "CA2c. Symmetric C*-categories and compact-group reconstruction" and "CA2d. Unitary semisimple modules and Morita transport", and its CA2d contains the same theorem as one sentence of a larger section.

The description already says that the second to merge cites the first and removes the duplicate theorem. It would also say which id survives: if this pull request merges first, #6785's CA2d takes another id; if #6785 merges first, this addition is dropped and §4.1 cites the section of #6785 that states the theorem. Whether this addition should carry CA2c, the next free id on main, is for the review of the supplier folder.

## C02 — The new supplier section names the unitary-centre equivalence as a need in prose, and the supplier states it only in a later layer

An implementer of §4.1 follows its Needs line to CA2d and finds there "the unitary-centre equivalence and unitary replacement used in Galindo, Theorem 3.2" (`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, lines 641–642), with no section cited. The unitary replacement is polar decomposition in a C*-category (CA1a's ground). The equivalence of the unitary centre with `Center C` is a theorem in its own right: Galindo's proof takes it from two earlier papers, and the supplier plans it in CA10 ("prove every object of `Center C` isomorphic to one with unitary half-braiding, so that the unitary centre Z†(C) is equivalent to `Center C`", lines 2259–2261). So the theorem §4.1 consumes can be proved only after that part of CA10, which neither CA2d's Needs line nor this roadmap says.

The smallest change is in CA2d's Needs line: cite the section that proves the equivalence. Since CA10 is a later layer, the review of the supplier folder may prefer the theorem at the end of CA10 instead; this roadmap's citations then follow it. This is not blocking here: the cited section exists and states what §4.1 uses.

## N01 — A stray comma in the ownership sentence

In "Scope and ownership", lines 307–308 read "CategoricalOperatorAlgebras, §CA2d owns the braiding-unitarity theorem"; the comma is left over from "CategoricalOperatorAlgebras, layer CA2, owns". Write "CategoricalOperatorAlgebras §CA2d owns".

## Previous findings

- R01 — repaired: README lines 290–292 and 300 cite "CategoricalOperatorAlgebras §CA2d"; this pull request adds that section (supplier README line 618), which states that every braiding of a unitary fusion category is unitary.

The previous C01 is repaired as well: the description now says the roadmap consumes braiding unitarity from CA2d, states `exists_tensor_endomorphism_tower`, and names PivotalSpherical §6.5 and the coordination with #6785.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA2d, cited by §4.1: every braiding of a unitary fusion category is unitary | sVec, odd simple f; Hilb(ℤ/3) with bicharacter braiding c(g,h)=ω^(gh), ω³=1; Vec with the flip | c_(f,f)=−1: (−1)·conj(−1)=1; c(1,1)=ω: conj(ω)·ω=1; a real value 2^(gh) fails the hexagon since 2³≠1; flip†·flip=1 | true on each; no non-unitary braiding exists in the samples | none |
| CA2d route: conjugation by the unitary part | f=ua: X→Y, τ=c on Y | naturality of c gives c_(S,Y)(1⊗u)=(u⊗1)c_(S,X), so c_(S,X)=(u⊗1)†c_(S,Y)(1⊗u), a product of unitaries | agrees with Galindo's proof; needs only the centre equivalence and polar decomposition | C02 |
| §4.1: Φₙ(u†)=Φₙ(u)† and R unitary | sHilb, X=f, scalar u=2+i | Φ(u†)=2−i=conj(Φ(u)); R=Φ₂(c_(f,f))=−1, unitary | consistent with the supplied theorem | none |

The rows for the untouched statements stand as in the previous review, of `b27cc32`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | CategoricalOperatorAlgebras §CA1a | yes, main | yes | C*-categories, dagger, unitary arrows |
| §4.1 | CategoricalOperatorAlgebras §CA2a | yes, main | yes | unitary tensor categories and duality |
| §4.1 | CategoricalOperatorAlgebras §CA2d | yes, added by this pull request, supplier README line 618 | yes | unitary fusion category with any braiding; every component unitary; the given braiding kept. Id shared with #6785 (C01); prose need (C02) |

- Source locators checked against the text: 2 (Galindo, arXiv:1209.2022v3, Remark 3.1, pp. 3–4; Theorem 3.2 with its proof, p. 4; Galindo lines 113–150). The statement, the hypotheses and the corrected route are as the README and CA2d give them.
- Cross-roadmap citations resolved: 3 rows above; the six rows of the previous review for §§0.1–0.3 are untouched. In the supplier folder the addition also rewords two old lines of the Examples paragraph of CA2 and adds no entry for this roadmap under Downstream consumers; both are left to that folder's review.
- Library declarations: none newly opened; the diff changes no Lean statement (one docstring line).
- Automatic checks: all passed at this head, the targeted build, the dependency check, the section check and the supplier-gap check included; none set aside.
- Dependency rerun: `depcheck: 159 roadmaps, 827 edges, 0 problem(s)`.
- Section rerun: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BraidImageFiniteness (#6687 at 028b832); BasedRingsAndFusionGradings (#6418 at 831061e)`; `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Direct elaboration of `TauCetiRoadmap/TensorEndomorphismLocalizations/Suggested.lean`: passed, the two `sorry` warnings (lines 52 and 82) the only output; the elaborated signatures are unchanged from the previous head.
- Filed text: none found.

Overlap check: read AccessibleTensorTowersAndCompactReconstruction (its revision of CategoricalOperatorAlgebras, CA2c–CA2d), CategoricalOperatorAlgebras, PivotalSpherical and BraidImageFiniteness; braiding unitarity is owned by CategoricalOperatorAlgebras §CA2d as added here, and the same theorem inside #6785's CA2d is to be removed by the second to merge (C01); finite copowers belong to PivotalSpherical §6.5, braid actions to BraidImageFiniteness §0.1, the tower construction here. Nothing else shared in the changed scope.

Source independence: changed passages only — 3 passages (§4.1's citation sentence, the ownership sentence, CA2d's statement and route) compared with 1 source, Galindo; none shared beyond the theorem's dozen-word statement and standard terms. Largest share remains GRR, 14 of 20 locators as counted earlier. No layer added, removed or reordered; the contents comparison stands.

Research link: the sections are the sufficiency half of the Rowell–Wang localization conjecture (Rowell–Wang 2012; Galindo–Hong–Rowell 2013), as proved in Galindo–Rowell–Ruan (arXiv 2026), Theorem 3.1 and Proposition 3.4; AccessibleTensorTowersAndCompactReconstruction uses them for necessity. Rests on GRR §1 and the README.

Scope: mainstream mathematics — quantum algebra; the notions (localization, FP dimension, integrality) are in Galindo–Hong–Rowell, IMRN 2013 (Crossref), Rowell–Wang, Comm. Math. Phys. 311 (2012) (Crossref), EGNO, AMS 2015 (read); the headline theorem is in the unpublished arXiv preprint 2611.27972v2, counted together with these. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The two papers Galindo's proof cites for the equivalence of the unitary centre with the ordinary centre were not opened; C02 rests on Galindo's text and on the supplier's CA10.
- As before, the GRR arXiv licence statement was not checked on its listing page, and Rowell–Wang was not reopened.

## Source issues

- none

## For the human reviewers

- Licence: §§1.1, 1.2 and 2.1 retain the proof steps and notation of GRR Lemmas 3.2–3.3 and Theorem 3.1 (arXiv:2611.27972v2). Earlier reviews reported no shared sentence; this change does not alter those passages.
