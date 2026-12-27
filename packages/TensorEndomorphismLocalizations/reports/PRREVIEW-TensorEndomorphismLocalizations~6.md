# Review of TensorEndomorphismLocalizations (pull request #6764 at f894fa4)

**Verdict:** accepted

**Summary.** Accepted: the change since the previous review only re-points the braiding-unitarity citation of §4.1 from CA2d to `CategoricalOperatorAlgebras §CA10c`, and that section exists at this head, states the theorem §4.1 uses, and now cites the intrinsic-centre equivalence (CA10a) it rests on. Both small corrections and the format note of the previous review are repaired; there are no findings, no small corrections and no format notes. The licence question of the earlier reviews remains for the human reviewers.

## Previous findings

The previous review had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: the theorem is now "CA10c. Automatic unitarity of braidings" at the end of layer CA10; no other open pull request adds an id CA10c, and CA2 is left as on main.
- C02 — repaired: CA10c's needs line reads "CA1a, CA2a, CA6, CA10a; Mathlib `HalfBraiding`, `Center` and continuous functional calculus"; CA10a proves the unitary-centre equivalence for an arbitrary unitary fusion category.
- N01 — repaired: "CategoricalOperatorAlgebras §CA10c owns the braiding-unitarity theorem consumed by §4.1" (README lines 307–308), without the comma.

The pull request's description agrees with this head: it names CA10c, CA10a and CA6 as the head has them, and says the target left CA2.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA10c, cited by §4.1: every component of a given braiding on a unitary fusion category is unitary | sVec, odd simple f; ℤ-graded Hilbert spaces with `c = 2^(ab)·flip` (infinitely many simples) | `c_(f,f) = −1`: (−1)·conj(−1) = 1. `c_(δ₁,δ₁) = 2`: 2·conj(2) = 4 ≠ 1; hexagon 2^(2·1) = 2·2 holds | true under the fusion hypothesis; the non-unitary braiding lies outside it, so finiteness is needed | none |
| CA10c route: polar part and conjugation | f = 3·id on a simple X = Y; general f: X → Y | u = 3·(9)^(−1/2) = 1, unitary; naturality gives `c_(S,X) = (u⊗id)† c_(S,Y) (id⊗u)`, a product of three unitaries | consistent; inputs are CA10a (centre equivalence) and CA1a (functional calculus in End(X)) | none |
| §4.1: Φₙ(u†) = Φₙ(u)† and R unitary | sHilb, X = f, scalar u = 2+i | Φ(u†) = 2−i = conj(Φ(u)); R = Φ₂(c_(f,f)) = −1, |−1| = 1 | consistent with the supplied theorem | none |

The rows for the untouched statements stand as in the previous review, of `7e9e304`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | CategoricalOperatorAlgebras §CA1a | yes, main | yes | C*-categories, dagger, unitary arrows |
| §4.1 | CategoricalOperatorAlgebras §CA2a | yes, main | yes | unitary tensor categories and duality |
| §4.1 | CategoricalOperatorAlgebras §CA10c | yes, added by this pull request at the end of layer CA10 | yes | any unitary fusion category, any given braiding, `c_(S,X)† = c_(S,X)⁻¹` for all S, X; the given braiding is kept |

- Changed passages checked: all five (README lines 291, 300, 307–308, 354; `Suggested.lean` module docstring line 33); each names CA10c, and no mention of CA2d remains in the folder.
- Source locators checked against the text: none new in this folder; the Galindo locator of §4.1 (Theorem 3.2, arXiv:1209.2022v3) is unchanged and was verified in the previous review.
- Cross-roadmap citations resolved: 3 rows above. In the supplier folder this pull request also divides the existing layer CA10 into CA10a and CA10b and adds no entry for this roadmap under its downstream consumers; both belong to that folder's own review.
- Library declarations: none newly opened; the diff changes no Lean statement (one docstring line).
- Automatic checks: all passed at this head, the targeted build, the dependency check, the section check and the supplier-gap check included; none set aside.
- Dependency rerun: `depcheck: 167 roadmaps, 944 edges, 0 problem(s)`.
- Section rerun: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BraidImageFiniteness (#6687 at 028b832); BasedRingsAndFusionGradings (#6418 at 831061e)`; `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Direct elaboration of `TauCetiRoadmap/TensorEndomorphismLocalizations/Suggested.lean`: passed, the two `sorry` warnings (lines 52 and 82) the only output. Filed text: none found.

Overlap check: read AccessibleTensorTowersAndCompactReconstruction, CategoricalOperatorAlgebras, PivotalSpherical and BraidImageFiniteness; braiding unitarity is owned by CategoricalOperatorAlgebras §CA10c as added here (the same theorem inside #6785's CA2d is to cite it, as the description says); finite copowers belong to PivotalSpherical §6.5, braid actions to BraidImageFiniteness §0.1, the tower construction here. Nothing else shared in the changed scope.

Source independence: changed passages only — 3 passages (§4.1's citation sentence, the ownership sentence, CA10c's statement and route) compared with 1 source, Galindo; none shared beyond the theorem's dozen-word statement and standard terms. Largest share remains GRR, 14 of 20 locators as counted earlier. No layer added, removed or reordered; the contents comparison stands.

Research link: the sections are the sufficiency half of the Rowell–Wang localization conjecture (Rowell–Wang 2012; Galindo–Hong–Rowell 2013), as proved in Galindo–Rowell–Ruan (arXiv 2026), Theorem 3.1 and Proposition 3.4; AccessibleTensorTowersAndCompactReconstruction uses them for necessity. Rests on GRR §1 and the README.

Scope: mainstream mathematics — quantum algebra; the notions (localization, FP dimension, integrality) are in Galindo–Hong–Rowell, IMRN 2013 (Crossref), Rowell–Wang, Comm. Math. Phys. 311 (2012) (Crossref), EGNO, AMS 2015 (read); the headline theorem is in the unpublished arXiv preprint 2611.27972v2, counted together with these. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's sentence that pull request #8038 adds CA2e to layer CA2 was not checked: that pull request is not among the open heads available to this review.
- As before, the GRR arXiv licence statement was not checked on its listing page, and Rowell–Wang was not reopened.

## Source issues

- none

## For the human reviewers

- Licence: §§1.1, 1.2 and 2.1 retain the proof steps and notation of GRR Lemmas 3.2–3.3 and Theorem 3.1 (arXiv:2611.27972v2). Earlier reviews reported no shared sentence; this change does not alter those passages.
