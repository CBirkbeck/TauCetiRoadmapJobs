# Review of EnriquesSurfacesAndIntegralNonexistence (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 144 changed lines since `4afc439`, together with a reading of the pull request's title and description against this head. Both small corrections of the previous review are repaired: `Suggested.lean` no longer restates the four theorems that the pinned Tau Ceti proves, §§1.26, 3.6 and 6.1–6.3 keep their statements and name the library declarations, all of which exist at the pin with the statements the README gives; and every citation of EnriquesSurfaces now uses a section number that roadmap has. There is no finding and no small correction; four format notes, none blocking. One question of scope, on unchanged text, stays with the human reviewers.

## N01 — Carried over, untouched text: §8.2a attributes `χ(L)=χ(L⊗ω_Y)` to the curve H

In the route of §8.2a (line 1774), "H makes h²(L) and h²(L⊗ω_Y) vanish and χ(L)=χ(L⊗ω_Y)" reads as if H gave the equality of Euler characteristics. H gives the two vanishings; the equality is Riemann–Roch with ω_Y numerically trivial. Splitting the sentence would make this clear.

## N02 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests

This pull request, #4856 and #3027 each add a §7.10.3 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §§2.3, 8.2, the Layer 8 Dependencies and two list entries).

## N03 — Eleven locators give a line of a text extraction, which a reader cannot resolve

Untouched text, apart from §1.26 where the changed paragraph keeps "Lang1983 line 760" (line 530): also lines 402, 528, 611, 621, 1017, 1083, 1692, 1790 and 1937 (for example "SCH23 lines 601–610", "CDL2021 lines 28665–28696"). Each stands beside a theorem, section or page number, so dropping the line numbers loses nothing.

## N04 — The first sentence of the module docstring says the file states the headline theorems and then that it states none

In `Suggested.lean`, "It states the roadmap's headline theorems against the pinned APIs: … are those statable there, and the pinned Tau Ceti proves each, so this file states none" opens with a claim its end withdraws. Would read better as "The headline theorems statable at the pins are …; the pinned Tau Ceti proves each, so this file states none." The five `TauCeti.*` imports are no longer used by any declaration.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding. Its two small corrections and three format notes are accounted for.

- C01 — repaired: `Suggested.lean` declares nothing; §§1.26, 3.6, 6.1–6.3 carry `*In Tau Ceti:*` lines; the contracts say "The explicitly ordered representative comparison of §3.6 is `TauCeti.existsUnique_isSquare_div_dyadicRepresentative`".
- C02 — repaired: no label E0–E1f remains; lines 68, 178, 188, 1011, 1790, 1863 and 1900 cite EnriquesSurfaces §§0.1–0.3, 1.1, 1.2–1.5 and 1.6, which exist.
- N01 — not repaired: the sentence is unchanged (now line 1774). Written again as N01.
- N02 — stands as a note: §7.10.3 is still added by this pull request, #4856 and #3027. Written again as N02.
- N03 — not repaired: eleven extraction-line locators remain. Written again as N03.

## Verified sound

### Adversarial table

The diff changes no mathematical statement; it removes the Lean restatements and names the library declarations. The rows are the statements whose record lines changed.

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §1.26 positive-cone decomposition, now `TauCeti.IntegralLattice.exists_eq_add_enriquesNumericalLattice` | d = 2e + f, h = e + f in U (e² = f² = 0, e·f = 1) | d² = 4, h² = 2, d·h = 3; d₁ = e, d₂ = e + f: squares 0, 2; d₁·h = 1, d₂·h = 2 | Holds; library statement has the README's hypotheses h²>0, d²>0, d·h>0 and conclusion; none |
| §3.6 square-class theorem, now `TauCeti.existsUnique_isSquare_div_dyadicRepresentative` | x = 6; x = 0 | 6/(−10) = −3/5 ≡ −3·5 = −15 ≡ 1 mod 8, a square: (e,a,b) = (1,1,1); x = 0: all eight quotients are 0, a square, uniqueness fails | Holds for x ≠ 0, which the library hypothesis `hx : x ≠ 0` and the README ("x∈Q₂×") both carry; none |
| §3.6 `TauCeti.dyadicRepresentative` | (e,a,b) = (1,1,1), (0,0,0) | library body `(-1)^e * 2^a * 5^b`: −10 and 1; README formula (−1)^e2^a5^b: −10 and 1 | Same object; none |
| §6.1 Gram matrices, `TauCeti.EnriquesTenCurve.firstGram`, `secondGram` | determinant of N₂ = D₈(−1) ⊕ U; entries R·C₄, R·F, F² | det D₈(−1) = (−1)⁸·4 = 4, det U = −1, product −4; library rows: entry (3,8) = 1, (8,9) = 1, (9,9) = 0, (8,8) = −2; N₁ is N₂ conjugated by transvections of determinant 1 | Agrees with README "determinant −4", "R²=−2, R·C₄=R·F=1"; none |
| §§6.2–6.3 discriminant groups, `natCard_…` and `exponent_…` for both lattices | order 4 with exponent 2 against ℤ/4 | |det| = 4 gives order 4; ℤ/4 has exponent 4, (ℤ/2)² exponent 2; library states `Nat.card … = 4` and `AddMonoid.exponent … = 2` | Holds; the two library theorems together are the README's headline; none |
| §0.4 route, EnriquesSurfaces §§1.2–1.5 outside characteristic two | invariants of U ⊕ E₈(−1) | rank 2 + 8 = 10; det (−1)·(+1) = −1; signature (1,1) + (0,8) = (1,9); §1.5 there applies IntegralLattices 6A to signature (1,9) | Sound; none |

The rows of the earlier reviews for statements this change does not touch stand as in the previous review, of `4afc439`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 (route) | EnriquesSurfaces §§1.2–1.5 | yes, headings 1.2–1.5 | yes: §1.2 integral pairing on Pic, §1.5 isometry of Num with U⊕E₈(−1) | characteristic ≠ 2 |
| §1.5 (route) | EnriquesSurfaces §1.6 | yes | yes: effective-root reflection reduction to nef representatives | |
| §1.6 (route) | EnriquesSurfaces §1.6 | yes | yes: existence of genus-one fibrations | |
| §3.10 (route) | EnriquesSurfaces §1.1 | yes | yes: K3 invariants of the connected étale canonical cover | |
| §8.3a | EnriquesSurfaces §1.1 | yes | yes: projective smooth W(k)-lift for p > 2 | |
| Scope and ownership | EnriquesSurfaces §§0.1–0.3, 1.1–1.6 | yes, nine headings | yes: §0.1 surface adapters with curve restriction and field extension; §§1.1–1.6 as above | |
| Exact supplier contracts | EnriquesSurfaces §§0.1–0.3, §1.1, §§1.2–1.5, §1.6 | yes | yes: §1.1 kernel of Pic→Num is {O,K}, vanishing, cover, lift; §1.6 half-fibres and two tame double fibres | |

### Counts

- Change since `4afc439`: README 35 lines added and 13 replaced or removed, `Suggested.lean` 96 lines; no heading, layer or `*Needs:*` line changes; no `gap:` token and no "must provide" in the README.
- Library declarations opened at the pin `f98bd9c` (checked that the package is at that commit): 17 named on the new `*In Tau Ceti:*` lines and in the docstring, in `TauCeti/LinearAlgebra/IntegralLattice/Enriques/NumericalLattice.lean`, `…/Enriques/TenCurve.lean` and `TauCeti/NumberTheory/Padics/SquareClassRepresentatives.lean`; all present, statements compared with the README.
- Source locators: 1 of the seeded sample falls in a changed passage (§1.5, MMV22 Lemma 2.3, p. 4: MMV22 line 118, on the extraction's page 4, states the reduction D ~ D′ + Σ aᵢRᵢ for effective D with D² ≥ 0, quoted from the literature without proof, as the README says). The other fourteen sampled targets lie outside the changed passages.
- Cross-roadmap citations resolved at this head: EnriquesSurfaces 9 sections (7 rows above); AlgebraicModuliForArithmeticGeometry §7.10.3 present (line 9457). D01's three supplier lines are as deferred.
- Elaboration of `Suggested.lean`: no output, exit 0 (no declaration, so no `sorry` warning). No padding probe applies: the file has no theorem.
- Automatic checks at this head: all pass; one note, the bare `import Mathlib`. Dependency check: `depcheck: 29 roadmaps, 132 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Title and description against this head: 35 + 2 + 4 + 6 + 4 + 1 + 2 + 1 = 55 closures, as the title says; 24 README files and six `Suggested.lean` files changed, as it lists; its sentences on this roadmap (the supplier citations, §8.2a, §8.4, `Suggested.lean` "no longer restates the four theorems that the pinned Tau Ceti proves and declares nothing") agree with the head. Nothing outside the roadmap folders changes.
- Overlap check: read EnriquesSurfaces, K3Surfaces, K3SurfacesAndSymplecticBoundedness; nothing shared in the changed passages, which cite EnriquesSurfaces for characteristic ≠ 2 only. No open pull request drops an id this README cites; #5417 also changes this folder and merges cleanly.

Source independence: changed passages only; 1 passage compared with 1 source (§1.5 route against MMV22 Lemma 2.3), none shared; the other changed text is section ids and library names; largest share SCH23, as in the earlier reviews; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 8 and the integral endpoint carry Schröer's theorem that there is no Enriques surface over ℤ (SCH23, 2020) and the W₂ nonlifting of supersingular and exceptional Enriques surfaces (Schröer, DI21, 2019, §§3–7; Ekedahl–Shepherd-Barron, ESB21). Rests on the README's summary and on DI21 §§1–6, read in an earlier review.

## Not verifiable

- CDL2021, BM1977 and Fontaine are waived, CD89 and LLR04 uncertified; no locator into them is changed.
- The description as quoted is cut after its table of declarations not closed; its notes after the cut, the one on this roadmap among them, were not read.
- The description's sentences about the mathematics of the other 23 folders were not checked beyond the counts above; each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- Scope, unchanged text: README line 5 says both nonexistence theorems rest on two classification results beyond SCH23; the Layer 5 exclusions are called "a new proof target" (line 1336), with no source cited that proves them.
