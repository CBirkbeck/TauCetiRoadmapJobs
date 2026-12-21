# Review of HadamardProductsAndDFiniteSeries (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** Accepted: the changed boundary sentence repairs the attribution of lattice walks, and the description repairs the EC1 page-numbering exception. No blocking finding remains; one earlier small correction in untouched text remains, with no format notes. The previous source-access and formalisation-licence questions remain for human reviewers.

## C01 — Two completed items still lack their pinned library references

The unchanged items in `TauCetiRoadmap/HadamardProductsAndDFiniteSeries/README.md`, lines 525 and 613, still read as work to implement. `PowerSeries.isDFinite_iff_pRecursive` and `PowerSeries.isDFinite_derivative_iff`, in `TauCeti/RingTheory/PowerSeries/DFinite/Basic.lean`, lines 578 and 256, already supply the equivalence and integration implication. A copy closes that equivalence with the single tactic `exact _root_.PowerSeries.isDFinite_iff_pRecursive`. The equivalence remains admitted in `TauCetiRoadmap/HadamardProductsAndDFiniteSeries/Suggested.lean`, line 432.

As in the previous review, this is a carried correction in untouched text, not a condition on this repair. A separate change would retain the readable statements, add their `*In Tau Ceti:*` references, and remove the repeated admitted equivalence from the acceptance test.

## Previous findings

The review of `4610b53` had no findings (R). Its three small corrections are accounted for here:

- C01 — repaired: “PlaneTreesAndDissections owns plane `S`-trees and their encodings.” The unsupported attribution to TransferMatrixMethod is gone.
- C02 — repaired: the description now says “except in HadamardProductsAndDFiniteSeries and in older text of existing roadmaps”.
- C03 — not repaired: §§5.1–5.2 still lack the two library references, and `isDFinite_iff_isPRecursive` remains admitted. Carried as C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Retained boundary: plane S-trees and encodings, PlaneTreesAndDissections §2.1 | S={2}; leaf; root with two leaves | Tree sizes/leaves: (1,1), (3,2); word lengths/zero counts for [0], [2,0,0]: (1,1), (3,2); both heights −1 | agrees with cited owner | unsupported second clause removed |
| §5.1 equivalence, C01 | f=(1−2X)⁻¹ over ℚ; n=0,1 | Recurrence: 2−2=0, 4−4=0. Differential equation: constant 2−2=0; linear coefficient 8−4−4=0 | both predicates hold | none |
| §5.2 integration, C01 | f=X² over ℚ and F₂ | ℚ: f′=2X, D²(f′)=0=D³f. F₂: f′=0 and Df=0 | implication holds in both characteristics | none |

The rows for untouched statements stand as in the previous review, of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, changed boundary sentence | PlaneTreesAndDissections, plane S-trees and encodings | yes, §§2.1–2.3 at this PR head | yes | ownership boundary only; no supplier edge |

- Source locators: 0 added or changed; no seeded mathematical target changed. Source verification from the previous review stands, with its limitations below.
- Pinned library: opened the two declarations in `TauCeti/RingTheory/PowerSeries/DFinite/Basic.lean`, lines 256 and 578; their field/algebra generality matches §§5.1–5.2.
- Incremental diff: README changes only the boundary sentence; Suggested.lean is identical to `4610b53`. No layer, target, source or supplier added or removed. Generated status/progress changes are inherited from main, absent from the PR's three-dot diff.
- Fingerprints: the repair changes no theorem requirement; the previous assessment of 17 editorial entries and two strengthened entries (§§2.3, 6.2) stands. Metadata retains `core = true`.
- Automatic checks: every worker check passed, including targeted build and supplier-gap check; no failure set aside. The PR diff contains only the named roadmap folders and its fingerprint record. Title and description checked against this folder's change.
- Fresh dependency output: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`. Fresh section output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Fresh `lake env lean` elaboration succeeded with 37 sorry warnings and no errors. No signatures changed; the existing elaborated-signature comparison remains applicable.
- Filed text: none found.

Overlap check: reread PlaneTreesAndDissections §§2.1–2.3 at this pull request's head; it owns the plane S-tree encodings. The earlier overlap audit of HypergeometricTermsAndCreativeTelescoping, DiophantineApproximationAndTranscendencePartII, FormalLagrangeInversion, DiophantineApproximationAndTranscendence, NoncommutativeRationalAndAlgebraicSeries and TransferMatrixMethod stands; this repair introduces no object or supply edge. No other open pull request changes this folder or drops a cited id.

Source independence: changed passages only: 1 ownership sentence compared with its named roadmap; 0 new source passages or locators. No copied source expression introduced. Largest share remains EC2, 41 of 72 locators; its text and contents remain unverified. Arrangement not compared again: no layer added, removed or reordered.

Research link: the closure theorems are those of holonomic function theory as Flajolet–Sedgewick 2009 (Definition B.1, Theorem B.2, Note B.12, crediting Stanley and Lipshitz) and Stanley 2023 (Ch. 6) state them; DiophantineApproximationAndTranscendence §5.1 uses the same D-finite series for Siegel's E- and G-functions. Rests on the README's overview and on FS.

Scope: mainstream mathematics — Stanley, Enumerative Combinatorics 1–2 (Cambridge University Press, 2nd eds. 2012 and 2023) and Flajolet–Sedgewick (CUP 2009) state the headline closure theorems; EC1 read in the author's posted version, EC2's 2023 release on the author's page; the publisher's pages did not load.

## Not verifiable

- Carried from the previous review: EC2's text and contents, including the locators in §§2.3 and 3.2, were unavailable from the legal locations previously checked; no source passage changed here.
- Carried from the previous review: EC1's printed pages 464 and 471 and the publication-year discrepancy for EC2's second edition were not independently verified.

## Source issues

- none

## For the human reviewers

- **Not tested.** EC2 carries 41 of the README's 72 source locators; its text and contents page could not be read, and the description says the EC2 citations “rest on Axiom's labels and the colleague's locators”.
- **Licence.** The description says the pull request's roadmaps were written with AxiomMath/EnumerativeCombinatorics (Apache-2.0) read for how objects are used. This folder's eleven added declarations were not compared with that repository.
