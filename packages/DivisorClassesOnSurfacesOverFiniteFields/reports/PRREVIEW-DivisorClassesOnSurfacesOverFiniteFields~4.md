# Review of DivisorClassesOnSurfacesOverFiniteFields (pull request #8015 at 0a8d8fc)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 14 lines changed since c50e9ee finds no finding. The citation of the universe invariance of sheaf cohomology now follows the supplier section to SchemeAndStackFoundations §2.31, where this pull request adds it with the statement unchanged, and Scope and ownership now says where the classification of pointed `μ_n`-gerbes belongs. There are one small correction (the description still calls three suppliers open that are now on main) and one format note, neither blocking; the two licence questions of the earlier reviews remain for the human reviewers.

## C01 — The description says four cited roadmaps are still open pull requests; three of them are on main

The description's sentence "Four of the cited roadmaps are new roadmaps of open pull requests, which merge first" names SpectralPointsOfPlacedTensors (#6836), ArithmeticTensorPricesPartII (#6991), ResolutionInPositiveCharacteristic (#7690) and TwistedBundlesAndHermitianPencils (#7673). At this head, which has main merged in, `TauCetiRoadmap/SpectralPointsOfPlacedTensors/`, `TauCetiRoadmap/ResolutionInPositiveCharacteristic/` and `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/` are on main, and the generated task list under the description ticks those three; only ArithmeticTensorPricesPartII is still an open pull request. A text that would be right: "One cited roadmap is the new roadmap of an open pull request, which merges first: ArithmeticTensorPricesPartII (#6991), for the planar inputs of Layer 6. SpectralPointsOfPlacedTensors, ResolutionInPositiveCharacteristic (§§2.3 and 8.1, for (R) and (R₀) of §10.6) and TwistedBundlesAndHermitianPencils (§4.3, for §§8.1 and 8.4) are on main", keeping what each supplies as the present paragraph has it.

## N01 — The Check of §10.6 uses SchemeAndStackFoundations §4.13, which the *Needs:* line of §10.6 does not list

Unchanged since the previous review: the Check on curves (line 1850) cites SchemeAndStackFoundations §4.13 for the smoothness of a regular curve over a perfect field, and the *Needs:* line (line 1845) reads "ResolutionInPositiveCharacteristic §§2.3 and 8.1" only. A sentence of prose after the Check saying that §4.13 is used by the Check only would do; the statement of §10.6 does not use it.

## Deferred findings

- D01 — resolved: the addition is now SchemeAndStackFoundations §2.31, after main's §§2.26–2.30; no other open pull request adds that id.
- D02 — stands
- D03 — resolved: the generated task list now names all four pull requests, three ticked; the merge-order chain lists no roadmap already on main.

## Previous findings

- C01 — repaired: "That classification is not special to this roadmap: it belongs with the gerbes of AlgebraicModuliForArithmeticGeometry Layer 4, and §8.1 states it because the groups of a pair it uses are those of TwistedBundlesAndHermitianPencils §4.3".
- C02 — not repaired: deferred (D03)
- N01 — not repaired: "*Needs:* ResolutionInPositiveCharacteristic §§2.3 and 8.1." with the Check still citing SchemeAndStackFoundations §4.13; written again as N01.

## Verified sound

| statement | instances tried | values computed (this README / supplier, source or check) | result | change |
| --- | --- | --- | --- | --- |
| 10.2, universe invariance cited as SchemeAndStackFoundations §2.31 | one-point site, `G = ℤ`; small étale site of `Spec ℝ`, `G = μ_2` | point: `H⁰ = ℤ` and `ULift ℤ`, `Hⁱ = 0` both sides for `i > 0`; `Spec ℝ`: `H¹(μ_2) = ℝ^×/ℝ^×² = ℤ/2` both sides, connecting map sends `−1` to the nonzero class | §2.31 states the isomorphisms, naturality, connecting maps and pullback that §10.2 uses; statement identical to the §2.26 read before | none |
| §2.31 route (changed in the supplier since c50e9ee) | `I` injective, `P_• → ℤ` by sums of `ℤ[U]` | `Extⁱ(⊕ℤ[U], I↑) = ∏ Hⁱ(U, I↑) = 0`; `Hⁱ(C, I↑) = Hⁱ(Hom(P_•↑, I↑)) = Hⁱ(Hom(P_•, I))↑ = 0` for `i > 0` | lift of an injective is acyclic; δ-functor argument closes | none |
| Scope sentence on §8.1 | the two roadmaps named, on main | AlgebraicModuliForArithmeticGeometry Layer 4 is "gerbes, bands and profinite stages"; TwistedBundlesAndHermitianPencils §4.3 is "Pairs and relative classes" and its scope places the classification with the former's gerbes | sentence true; AlgebraicModuliForArithmeticGeometry is earlier in the merge order than §4.3's roadmap, so it could not cite §4.3 | none |
| 10.6 Check, curves | integral projective curve, smooth open `U` | normalisation finite, iso over `U`, regular hence smooth over perfect `k` by §4.13 | true; §4.13 not on Needs | N01 |

The rows of the previous review, of c50e9ee, stand for the statements this change does not touch.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.2 | EtaleCohomologyFoundations §0.9 | yes (main) | yes | Algebraic cycle classes and the projective bundle formula |
| §10.2 | EtaleCohomologyFoundations §F.1 | yes (main) | yes | finite-coefficient cohomology |
| §10.2 | SchemeAndStackFoundations §2.1 | yes (main) | yes | Pullback and higher direct images on sites |
| §10.2 | SchemeAndStackFoundations §2.31 | yes (added by this pull request, at the end of Layer 2) | yes | isomorphisms in every degree, natural, compatible with connecting maps and pullback |

- Source locators checked this round: 0 new; the diff changes no locator, and the sampled §10.2 changes only in the supplier's section number.
- Stale citations: no occurrence of "2.26" remains in the README; "2.31" occurs at the five places the diff changes (§10.2 statement and Needs, Layer 10 Dependencies, Scope, the supplier contract).
- Cross-roadmap citations resolved: 4 (table above), with ResolutionInPositiveCharacteristic §§2.3 and 8.1 and TwistedBundlesAndHermitianPencils §4.3 re-read on main, where they now are, under the same ids and titles.
- Automatic checks at this head: every check of the worker's run passed. The dependency check printed `depcheck: 159 roadmaps, 1120 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. The section check printed `sections: 0 finding(s)`, reading ArithmeticTensorPricesPartII at its open head. `lake env lean` on `Suggested.lean`: exit 0, no message; the file declares nothing, so there is no signature to compare and no one-tactic probe.
- Changes outside the folder: against main, the pull request changes only `TauCetiRoadmap/JacobianChallenge/README.md` (§E.8 and its list lines), `TauCetiRoadmap/SchemeAndStackFoundations/README.md` (§2.31) and the fingerprint record for JacobianChallenge; the other files that differ from c50e9ee come from merging main.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: 1 section compared (board issue 40539, §7, whose ownership sentence the change touches); departures: none. The change adds a sentence on ownership and renumbers a citation; no filed statement, status or citation changes.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, PlanarPricesInPositiveCharacteristic (open) and TwistedBundlesAndHermitianPencils (main), for the changed passages; shared objects and owners: cohomology of a pair, TwistedBundlesAndHermitianPencils §4.3, cited here; the classification of pointed gerbes, this roadmap §8.1, which TwistedBundlesAndHermitianPencils places outside itself and which the new sentence of Scope and ownership records. The other entries stand as in the previous review.

Source independence: changed passages only; 1 passage compared with 1 source (the new sentence of Scope and ownership against OAI26TCD, Definitions 3.2–3.4, p. 19), none shared; the other changed lines are section numbers. No layer was added, removed or reordered, so the arrangement was not compared again; largest share OAI26TCD, as before.
Research link: Layers 1–5 state, given the surface case, the reductions and consequences of Tate (1966), Milne (1975, 1986, 1988), Morrow (2019), Ambrosi (2018), Kahn (2023), Kato–Trihan (2003) and Geisser–Suzuki (2020); Layers 6–10 state OpenAI's 2026 deduction of the surface case and its statement files. Rests on the README's references and the texts opened.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"). It meets the published, personal and fit tests for §§6.1–10.8, which are carried only by OAI26TCD, OAI26CC and OAI26lib (openai/math). Field: arithmetic geometry. The other headlines are refereed: Amer. J. Math. 108 (1986), Ann. of Math. 102 (1975), Compositio Math. 68 (1988) and Sém. Bourbaki exp. 306, all verified on the texts. No author matches CBirkbeck.

## Not verifiable

- KT03, the main theorem of Chapter I, p. 541: paywalled and recorded as uncertified; not touched by this change.
- GAB83: the citation is waived; not touched by this change.
- OAI26lib, FunctionFieldBSD/Resolution/Instance.lean, named in the locator line of §10.6: not opened beyond its statement, as in the previous reviews.

## Source issues

- none

## For the human reviewers

- Licence: README §§10.1 and 10.4 restate in prose, field by field and in the files' order, the definitions of OpenAI's `TateDivisorsSurface.lean` and `FunctionFieldBSD.lean` (Apache 2.0, OpenAI copyright line), credited as OAI26CC. No Lean text is copied.
- Licence: README §§7.3, 8.4 and 8.5 state OAI26TCD's Theorems 2.7, 3.11 and 5.1 as named inputs, clause for clause in the README's words; the manuscript is in the same Apache 2.0 repository and is not peer reviewed.
