# Review of PlaneTreesAndDissections (pull request #6060 at b831d87)
**Verdict:** accepted

**Summary.** Accepted: the repairs resolve the previous three small corrections and three format notes, and introduce no blocking defect. There are no new small corrections or format notes. The source-access and reuse questions from the previous review remain for human consideration.

## Questions for the author

- The previous question about the second-edition EC2 pages in §§1.2–1.3 remains: are pages 32, 33 and 36 verified against that edition? Neither edition was available for checking those locators.

## Previous findings

The previous report had no P1 or P2 findings. Its six remarks are accounted for below.

- C01 — repaired: the Scope paragraph, README lines 603–606, and the module docstring now say the two notions are stated here and agree with TransferMatrixMethod; no general theorem from that roadmap is needed.
- C02 — repaired: Conventions, README lines 53–54, explicitly distinguish the claimed later implementation from the pinned library. The local definition takes the word first.
- C03 — repaired: the citations in §§1.1 and 1.3 explicitly identify Gessel's reversed, children-first convention; Lemmas 4.5.1–4.5.2 use that convention.
- N01 — repaired: Summary and Scope no longer call TransferMatrixMethod an open roadmap.
- N02 — repaired: §4.4 and the Mathlib contracts cite the existing power-series equation, whose pinned statement is exactly the equation used.
- N03 — repaired: Suggested.lean lines 127 and 144 identify the first edition for pages 32 and 34. The edition labels are consistent; the pages themselves remain unverified.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 prefix criterion; reversed convention | `[2,0,0]`, reversed `[0,0,2]`; empty word | Forward heights `0,1,0,−1`; reversed nonempty-prefix heights `−1,−2,−1`; empty forest: both criteria true | agrees | citation clarification |
| §1.1 first-letter criterion | `j=0,v=[]`; `j=2,v=[0,0]`; `j=0,v=[0]` | Tree membership / forest-code predicate: true/true, true/true, false/false | agrees | edition label only |
| §1.2 free hull and circular cuts | factors `[1,0]`, `[0]`; empty generator set | Good rotations `0,2`, permitted cuts `0,2,3`; empty generator set has hull `{[]}` | agrees with both definitions | ownership clarified |
| §1.3 reversed cycle convention | `[1,0,1,0]`, total height `−2` | Forward good indices `0,2`; reversed `[0,1,0,1]` has negative-prefix indices `0,2`; both counts `2` | agrees | citation clarification |
| §4.4 supplied series equation | coefficients in degrees `0…6` | Both sides: `1,2,6,22,90,394,1806` | agrees | exact library citation |
| §4.4 quadratic substitution | `w=t(1+L)`, degrees `0…6` | `w`: `0,2,2,6,22,90,394`; quadratic left side `0,0,0,0,0,0,0`, right side `0` | agrees | route checked |
| §4.4 dissection count | polygons with `N=3,4,5,6` | Enumerated noncrossing diagonal subsets `1,3,11,45`; `smallSchroder(N−1)` gives `1,3,11,45` | agrees | route checked |

Rows for untouched statements stand as in the previous review of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | BienaymeGaltonWatsonTrees §1.1 | yes, main | yes | finite plane trees and forests |
| 1.1 | BienaymeGaltonWatsonTrees §1.2 | yes, main | yes | equivalence with labelled trees at `Unit`, preserving size |
| 1.1 | BienaymeGaltonWatsonTrees §2.1 | yes, main | yes | degrees, forest codes, unique decoding, all forest sizes |
| 1.3 | BienaymeGaltonWatsonTrees §2.4 | yes, main | yes | exactly `r` rotation indices when `sum(w)+r=length(w)` and `r≥1` |
| Scope and module docstring | TransferMatrixMethod §§4.1–4.2 | yes, #3904 | yes | agreement of definitions; comparison, not a supplier edge |

- Two revised source locators checked: Gessel, arXiv:1609.05988v1, §4.5, Lemmas 4.5.1–4.5.2, manuscript pp. 26–27; the reversed-code definition precedes them.
- Three pinned declarations opened: `PowerSeries.largeSchroderSeries` and its functional equation, Mathlib/RingTheory/PowerSeries/Schroder.lean:41,100; `Nat.two_mul_smallSchroder_succ`, Mathlib/Combinatorics/Enumerative/Schroder.lean:90. The latter requires a nonzero index, supplied by `m≥2`.
- Five supplier/comparison rows resolved above; no new supplier or target. The two definitions in the module docstring agree with the cited roadmaps.
- Elaboration passed with 35 warnings, all `sorry`; fully qualified `#check @name` probes cover all 74 declarations. The touched declarations retain their stated binders; no signature changed. The previous one-tactic results therefore stand.
- All worker automatic checks passed, including the targeted build and supplier-gap check; independent checks returned `depcheck: 66 roadmaps, 232 edges, 0 problem(s)` and `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- The title and description still describe this folder accurately. The merge-base diff has no changes outside the authorized folders and fingerprint record; the long intervening-history list includes main-branch changes. Metadata has `core = true`.
- Filed text: none found.

Overlap check: reread BienaymeGaltonWatsonTrees and TransferMatrixMethod for the changed references; retain the earlier scope comparisons of RandomMappingsAndFunctionalGraphs, PlanarMaps, FormalLagrangeInversion and SymbolicMethodAndCombinatorialClasses. Plane trees/codes/cycle lemma belong to BienaymeGaltonWatsonTrees; general very-purity criteria to TransferMatrixMethod; formal inversion to FormalLagrangeInversion; polygon primitives to SymbolicMethodAndCombinatorialClasses. No new overlapping target.

Source independence: changed passages only; four passages compared with Gessel and pinned Mathlib, plus the revised definition comparisons against two roadmaps; no copied source prose found. EC2 remains the largest share, 17 of 42 locators as recorded previously; its text is unavailable. No layer was added, removed or reordered, so the previous arrangement assessment stands.

Research link: Layer 1 is the circular-factorization input of Stanley's proof of the count of plane forests by type (EC2 Theorem 5.3.10) and of Raney's proof of Lagrange inversion (Gessel 2016, §4.5); Layers 2–4 are EC2 Proposition 6.2.1 and the Schröder count (Flajolet–Sedgewick 2009, Example I.15). Rests on the README and on Gessel and Flajolet–Sedgewick as read.

Scope: mainstream mathematics — Stanley, Enumerative Combinatorics vol. 2 (Cambridge University Press, 1999; venue from the bibliographies of Flajolet–Sedgewick and Gessel); Flajolet–Sedgewick, Analytic Combinatorics (Cambridge University Press, 2009, from its copyright page); Stanley EC1 (author's version read). Field: combinatorics. No cited manuscript or repository is the pull request author's.

## Not verifiable

- EC2 first-edition pages newly labelled in the docstrings, and the unchanged second-edition pages: neither edition available; this review verifies the edition clarification, not the page contents.
- The earlier limits remain: Stanley's Catalan Numbers, Theorem 1.5.1; Concrete Mathematics §7.5; Drmota's Random Trees §1.2.7; and the assertion about the EC2 supplement were not independently verified.
- The claimed later Tau Ceti implementation was not inspected; its absence at the pin and the local word-first definition were confirmed.

## Source issues

- none

## For the human reviewers

- Not tested: Stanley's EC2 carries 17 of the README's 42 source locators and could not be read; its wording and table of contents were not compared with the roadmap.
- Licence: `Polygon.IsSDissection` represents two-sided regions by a finitely supported multiplicity on chords, as the Axiom formalization (Apache-2.0, cited in the Provenance section) does in `Tree/Dissection/Basic.lean`; no declaration name coincides with one of its eight cited files.
