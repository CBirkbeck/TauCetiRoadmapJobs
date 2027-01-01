# Review of DivisorClassesOnSurfacesOverFiniteFields (pull request #8015 at 023b736)
**Verdict:** accepted

**Summary.** Accepted: the roadmap folder has not changed since the review of 0a8d8fc, and this round, which reads the pull request's title and description against the head, finds no finding and no small correction. The description now says correctly that one cited roadmap (ArithmeticTensorPricesPartII) is still an open pull request and that the three others it names are on main, and its account of the two supplier additions matches the diff. One format note is carried, not blocking; the two licence questions of the earlier reviews remain for the human reviewers.

## N01 — The Check of §10.6 uses SchemeAndStackFoundations §4.13, which the *Needs:* line of §10.6 does not list

Unchanged since the previous review: the Check on curves (line 1850) cites SchemeAndStackFoundations §4.13 for the smoothness of a regular curve over a perfect field, and the *Needs:* line (line 1845) reads "ResolutionInPositiveCharacteristic §§2.3 and 8.1" only. A sentence of prose after the Check saying that §4.13 is used by the Check only would do; the statement of §10.6 does not use it.

## Deferred findings

- D02 — stands

## Previous findings

- C01 — repaired: "One of the cited roadmaps is the new roadmap of an open pull request, which merges first: ArithmeticTensorPricesPartII (#6991) … Three others are on main: SpectralPointsOfPlacedTensors … ResolutionInPositiveCharacteristic … TwistedBundlesAndHermitianPencils".
- N01 — not repaired: "*Needs:* ResolutionInPositiveCharacteristic §§2.3 and 8.1." with the Check still citing SchemeAndStackFoundations §4.13; written again as N01.

## Verified sound

| statement | instances tried | values computed (this README / supplier, pin or check) | result | change |
| --- | --- | --- | --- | --- |
| 10.2, universe invariance cited as SchemeAndStackFoundations §2.31 (the supplier's text changed since 0a8d8fc; this folder's did not) | one-point site, `G = ℤ`; `f` the identity morphism of sites | point: `H⁰ = ℤ` against `ULift ℤ`, `Hⁱ = 0` on both sides for `i > 0`; identity: `f⁻¹(G↑) → (f⁻¹G)↑` is the identity, both composites equal `uliftEquiv` | §2.31 still states isomorphisms in every degree, naturality, connecting maps and pullback, which is what §10.2 and the supplier contract (README lines 1644–1645, 2158–2162) use | none |
| §2.31, the isomorphism now named as Tau Ceti's `CategoryTheory.Sheaf.H.uliftEquiv` | declaration opened at the pin | `F.H n ≃+ ((sheafCompose J AddCommGrpCat.uliftFunctor).obj F).H n` under `PreservesInjectiveObjects`; `uliftEquiv_apply`: lift of the class preceded by the constant-sheaf identification | as the section describes it; in `TauCeti/CategoryTheory/Sites/SheafCohomology/ULift/CoefficientChange.lean` | none |
| description, "One of the cited roadmaps is the new roadmap of an open pull request … Three others are on main" | the four folders on main and in the open heads | on main: SpectralPointsOfPlacedTensors, ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencils; not on main, open head present: ArithmeticTensorPricesPartII | true | none |
| description, the supplier additions and the changes outside the folder | diff against main | outside the folder: `JacobianChallenge/README.md` +59 (§E.8, one line in Layer E Dependencies, one in the contract with SchemeAndStackFoundations, one reference), `SchemeAndStackFoundations/README.md` +86 (§2.31 only), the fingerprint record +7; nothing else | true | none |
| description, "`Suggested.lean` declares nothing" and the validation sentence | the file, the elaboration, the dependency check | 0 declarations, 0 `sorry`, 0 `set_option`; elaboration exit 0, no message; `0 problem(s)` | true | none |
| 10.6 Check, curves | integral projective curve, smooth open `U` | normalisation finite, isomorphism over `U`, regular hence smooth over perfect `k` by §4.13 | true; §4.13 not on Needs | N01 |

The rows of the earlier reviews stand, as in the previous review, of 0a8d8fc, for every statement of the folder: none changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.2 | SchemeAndStackFoundations §2.31 | yes (added by this pull request, at the end of Layer 2) | yes | re-read at this head, where its statement names the Tau Ceti isomorphism and targets its compatibilities |

- Source locators checked this round: 0 new; the folder is unchanged and no sampled target's text changed.
- Library declarations opened at the pin: `CategoryTheory.Sheaf.H.uliftEquiv` and `uliftEquiv_apply` (Tau Ceti, `CategoryTheory/Sites/SheafCohomology/ULift/CoefficientChange.lean`), the two injective-preservation statements and the sheafification instance (`AlgebraicGeometry/Sites/Etale/ULift.lean`), `CategoryTheory.Sheaf.H.pullback` (`CategoryTheory/Sites/SheafCohomology/Pullback.lean`); Mathlib's five `Ext.mapExactFunctor` lemmas found in use under `Algebra/Homology/DerivedCategory/Ext/`.
- Cross-roadmap citations resolved: 1 re-read (table above); the description's four named roadmaps located (three on main, one open).
- The pull request's text: title and description read sentence by sentence against the head and the diff against main; no sentence is contradicted and no change a reader must know of is left out (a new roadmap, no declaration, two supplier additions, one open supplier).
- Automatic checks at this head: every check of the worker's run passed. The dependency check printed `depcheck: 159 roadmaps, 1120 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. The section check printed `sections: 0 finding(s)`, reading ArithmeticTensorPricesPartII at its open head. `lake env lean` on `Suggested.lean`: exit 0, no message; the file declares nothing, so there is no signature to compare and no one-tactic probe.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: 0 sections compared (the diff changes no passage of the folder); departures: none.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, PlanarPricesInPositiveCharacteristic (open) and TwistedBundlesAndHermitianPencils (main) as in the previous review; nothing in the folder changed, and the overlap facts list no pull request changing this roadmap, no dropped id and no shared new id; owners stand as recorded there (cohomology of a pair: TwistedBundlesAndHermitianPencils §4.3, cited here; the classification of pointed gerbes: this roadmap §8.1).

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; no layer was added, removed or reordered, so the arrangement was not compared again; largest share OAI26TCD, as before.
Research link: Layers 1–5 state, given the surface case, the reductions and consequences of Tate (1966), Milne (1975, 1986, 1988), Morrow (2019), Ambrosi (2018), Kahn (2023), Kato–Trihan (2003) and Geisser–Suzuki (2020); Layers 6–10 state OpenAI's 2026 deduction of the surface case and its statement files. Rests on the README's references and the texts opened.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"). It meets the published, personal and fit tests for §§6.1–10.8, which are carried only by OAI26TCD, OAI26CC and OAI26lib (openai/math). Field: arithmetic geometry. The other headlines are refereed: Amer. J. Math. 108 (1986), Ann. of Math. 102 (1975), Compositio Math. 68 (1988) and Sém. Bourbaki exp. 306, all verified on the texts. No author matches CBirkbeck.

## Not verifiable

- KT03, the main theorem of Chapter I, p. 541: paywalled and recorded as uncertified; not touched by this change.
- GAB83: the citation is waived; not touched by this change.
- OAI26lib, FunctionFieldBSD/Resolution/Instance.lean, named in the locator line of §10.6: not opened beyond its statement, as in the previous reviews.
- The description's sentence on the review rounds on the job board (how many, by which models): a statement about process, not checked against the files.

## Source issues

- none

## For the human reviewers

- Licence: README §§10.1 and 10.4 restate in prose, field by field and in the files' order, the definitions of OpenAI's `TateDivisorsSurface.lean` and `FunctionFieldBSD.lean` (Apache 2.0, OpenAI copyright line), credited as OAI26CC. No Lean text is copied.
- Licence: README §§7.3, 8.4 and 8.5 state OAI26TCD's Theorems 2.7, 3.11 and 5.1 as named inputs, clause for clause in the README's words; the manuscript is in the same Apache 2.0 repository and is not peer reviewed.
