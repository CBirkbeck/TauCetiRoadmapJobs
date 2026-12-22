# Review of TateShafarevichFiniteness (pull request #7619 at 43658bb)
**Verdict:** accepted

**Summary.** Accepted: the 38 changed lines add classical citations and reword the Summary and the consumers paragraph, change no statement, and leave no finding. Every new locator into Milne's three texts and Tate's Bourbaki exposé was read at its page and supports the sentence it stands beside. One small correction (a clause that follows Milne's wording) and one format note remain, neither blocking; three citations could not be read, and a licence question and an untested source comparison are left for a human.

## C01 — One clause of 3.4 repeats the wording of Milne's Remark I.6.7

The roadmap is published under the project's own licence, so its sentences should be its own even where a source is cited. In the parenthesis of 3.4 that follows "No Mordell–Weil theorem is used" (README line 276), the clause "are extensions of finite groups by divisible groups isomorphic to direct sums of copies of" agrees word for word, fifteen consecutive words, with the second-to-last sentence of MilneADT, Remark I.6.7, p. 77 (MilneADT line 2917). The mathematics is correctly reported, and most of the phrase is standard, which is why this is not raised as more.

The clause could read: "… shows that Sel_(p^∞)(A/K) and Ш(A/K)[p^∞] each contain a divisible subgroup of the form `(ℚ_p/ℤ_p)^s`, s finite, with finite quotient."

## N01 — Three Checks and 3.2(a) use inputs their Needs lines do not list

In the README, the Checks at lines 72, 137 and 246 use 1.1, 2.4 and 3.1, and 3.2(a) uses `TauCeti.AddCommGroup.maxDivisible`. These could be added to the Needs lines at 67, 130 and 242, the first three marked as used by a Check only. This is the earlier note, unchanged.

## Previous findings

The previous report had no R-findings.

- C01 — repaired: the description now says "The suppliers, all on main, are SelmerIwasawaCohomology, AbelianSchemesAndArithmeticModuli, SatoTateGroups, HeightsRationalPointsAndObstructions and ProfiniteCohomology; the other roadmaps the README names are cited for comparison or to mark ownership".
- N01 — not repaired: the three Needs lines are unchanged; written again above as a format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1, a class killed by restriction to an open subgroup is killed by the index (now with MilneCFT II.1.30) | G = ℤ/4 acting trivially on ℤ/4, H = 2ℤ/4 | H¹(G) = Hom(ℤ/4, ℤ/4) = ℤ/4; kernel of restriction = {f : f(1) ∈ {0, 2}}, order 2; index 2 kills it, 1 does not | agrees | none |
| 1.2, ψ ∘ φ = [n] for an isogeny (now with MilneAV 8.6) | φ = [2] on E; φ a 2-isogeny E → E′ | n = 2: ψ = id, degrees 4 · 1 = 2^(2g) = 4; ψ the dual, 2 · 2 = 4 | agrees | none |
| Conventions, descent sequence (now with MilneADT I.6.4) | `y² = x³ − x` over ℚ, n = 2 | E(ℚ)/2 = (ℤ/2)², Sel₂ = (ℤ/2)², Ш[2] = 0: orders 4 = 4 · 1 | agrees | none |
| 2.4, isogeny to a principally polarised variety (now with MilneAV 13.10) | E, L = O(2·(0)) | K(L) = E[2], degree 4; quotient by N of order 2, a maximal isotropic subgroup: degree 4/2² = 1 | agrees | none |
| 3.4, structure of Sel_(p^∞) (now with MilneADT I.6.7) | A(K) = ℤ with Ш[p^∞] = 0; E(ℚ) = (ℤ/2)², p = 2 | D = ℚ_p/ℤ_p, Sel = ℚ_p/ℤ_p, finite part 0; D = 0, Sel = Ш[2^∞] = 0 | agrees with 3.4(a), (c) | none |
| Conventions, Ш over all places is Milne's group | real place, G = ℤ/2 | Tate cohomology and ordinary cohomology agree in every degree ≥ 1, so in degree 1 | agrees | none |

The diff changes no statement: the rows for untouched statements stand as in the previous review, of `2eda4ea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2, 1.4, 2.1, 3.3, 3.4 | SelmerIwasawaCohomology §2.12a | yes, on main | yes | Ш over all places, local H¹ comparison, descent sequence, finiteness of Ш[n] and of Sel_φ |
| 3.4 | SelmerIwasawaCohomology §2.11 | yes | yes | coranks |
| 1.1 | ProfiniteCohomology §10.7 | yes | yes | annihilation by the index of an open subgroup, degree ≥ 1 |
| 1.2 | ProfiniteCohomology §1.7 | yes | yes | additivity of coefficient maps |
| 3.4 | ProfiniteCohomology §10.2 | yes | yes | filtered colimits of coefficients, compact G |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | additive points, functoriality |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | `ShaFinitenessConjecture` |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A3.3, A3.4, A6.41 | yes | yes | isogenies, [n], quotients, divisibility, isogeny factors |
| 2.1 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A3.1, A6.4 | yes | yes | dual, Mumford map, polarisations, simple varieties |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3, A6.4, A6.5, A6.31 | yes | yes | images, Poincaré reducibility |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A2.8, A2.10, A3.2, A3.11 | yes | yes | A3.11 is the principally polarised quotient over an algebraically closed field |
| 2.1, 2.3 | SatoTateGroups §§8.2, 8.3 | yes | yes | endomorphism field, `IsGeomSimple` |

- Source locators checked against the text: 14, all correct. MilneADT §I.6 pp. 74–75, Proposition I.6.4 p. 75, Remark I.6.7 p. 77 (file page minus 8); MilneAV §8 p. 34, Remark 8.6 p. 36, Proposition 10.1 p. 42, §10 p. 43, §11 p. 53, Corollary 13.10 p. 60 (its section assumes k algebraically closed, as the README says); MilneCFT II.1.30 p. 70, II.4.2 p. 87, II.4.4 p. 88; Tate66 p. 420; the editions and versions named in the References.
- Seeded sample: checked where it falls in the changed passages (1.1, 1.2, 1.4, 2.1, 2.3, 2.4, 3.3, 3.4); 3.1, 3.2, 3.5, 1.3 and 2.2 are untouched.
- Cross-roadmap citations resolved on main: the 28 section ids of the table, all present.
- Automatic checks: all passed at this head. Rerun: `depcheck: 79 roadmaps, 291 edges, 0 problem(s)`; `sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration of `Suggested.lean` (unchanged): succeeds; the only warnings are four `declaration uses sorry`, at lines 161, 234, 244 and 289.
- Title and description read against the head: nothing contradicted; "with the classical sources cited beside the manuscript" now holds. Nothing changed outside the folder; `metadata.toml` has `core = true`.
- Fingerprints and overlaps: no unit changes fingerprint; no open pull request changes this roadmap or drops an id it cites.
- Filed text: none found.

Overlap check: no scope read afresh, the change adding no section or object; the previous audit stands (read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AbelianVarietiesOverFiniteFields, CyclicCoverDescent; nothing shared).

Source independence: changed passages only; 14 passages compared with 4 sources (MilneADT, MilneAV, MilneCFT, Tate66), one clause of 15 consecutive words shared with MilneADT Remark I.6.7 (C01), none other; largest share still OAI26TSF; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 2 is the reduction (Lemma 1.3) on which OpenAI's 2026 manuscript OAI26TSF rests its claimed proof of the Tate–Shafarevich conjecture (Tate 1966, p. 420; Milne 2006, Remark I.6.7); Layer 3 is its Corollaries 1.8 and 30.1 on p^∞ descent. Rests on the README, on Tate66 and MilneADT as read here, and on OAI26TSF as read in an earlier review.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance: the headlines are OAI26TSF Theorem 1.1, Lemma 1.3, Corollaries 1.8 and 30.1, an unrefereed preprint read in github.com/openai/math, built on its arithmetic tensor geometry (§1.3). Field: number theory. No author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- LangTate58, Theorem 5 (cited in 1.1 and 1.4 for the finiteness of Ш[n]): the article is reachable only through JSTOR; not read. MilneADT, Remark I.6.7, cited beside it, was read and gives the statement.
- Mumford66, Propositions 1 and 2 and the proof of Theorem 1 (cited in 2.4): the article is behind the publisher's paywall; not read.
- OAI26TSF: no legal copy could be retrieved this round, so the new clause of 2.4 saying how its proof of Lemma 1.3 uses Mumford66, and the reworded sentences of the Summary and of Downstream consumers about its §30, were not compared with it. Their locators are those the earlier reviews checked.
- Limits carried from earlier reviews: OAI26lib ShaAV/NoSimpleBad.lean, ShaAV/NoBad.lean and lean/docs/386.md were not read; OAI26ERH Theorem 1.1 and OAI26RHE Theorem 3.5 were checked only through OAI26TSF's citations.

## Source issues

- none

## For the human reviewers

- Licence: `specClosure`, `specGalois`, `GeometricPoints` and its Galois action in `TauCetiRoadmap/TateShafarevichFiniteness/Suggested.lean` are adapted, renamed, from openai/math `lean/ComparatorChallenges/ShaAV.lean`, whose header is Apache-2.0 ("The Formal Conjectures Authors"); a docstring credits it.
- Not tested: the wording of the README's Summary and Downstream consumers paragraph, as revised at this head, was not compared with OAI26TSF, the most-cited source, which could not be retrieved. Earlier comparisons cover the other passages.
