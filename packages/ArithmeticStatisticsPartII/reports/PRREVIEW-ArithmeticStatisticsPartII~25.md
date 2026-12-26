# Review of ArithmeticStatisticsPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: the two-line update correctly identifies ArithmeticStatisticsPartI §0.4 as the supplier of the invariant conventions used in §1.7. No findings, small corrections or format notes remain. Nothing additional requires a human decision; final approval remains human.

## Previous findings

- The review of `ff00df2` had no findings, small corrections or format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.7's cited invariant and height conventions (ArithmeticStatisticsPartI §0.4) | `A = −1, B = 0` | `(I,J)=(3,0)`; `H=27`, curve height `4`; `27·4=4·27=108`; scaled invariants `(48,0)=(−48A,−1728B)` | Agrees | Citation only |
| §1.7's nonsingularity and rescaling | `A = −1, B = 0`; zero pair | `4I³−J²=108=−27(−4)`; coefficients after `u=1/6`: `(−1296,0)` on both sides. Zero pair gives `0≠0`, false. | Agrees; zero pair excluded | None |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7, binary quartic parametrization | ArithmeticStatisticsPartI §0.4 | Yes, “Elliptic invariant families”, including “Invariants height and eligible pairs” | Yes: `(−3A,−27B)`, invariant height, eligibility and normalization | Read on main, README lines 697–699 and 807–821; same unit at #6810's head |
| 1.7 | EllipticCurves Layer 4; EllipticCurves Layer 7 | Yes | Yes: minimal Weierstrass models over a DVR; explicit/cohomological 2-Selmer comparison and Kummer exact sequence | Read on main, TauCetiRoadmap/EllipticCurves/README.md, lines 1050–1115, 1882–1890 and 1938–1969; applies over ℚ_p and number fields respectively |
| 1.7 | GenusOneCurvesAndJacobians §§1.1, 1.3, 1.4, 1.6, 7.1, 7.2 | Yes | Yes: proper equivalence, ternary invariants and Weierstrass models, primitive columns and projection, levels and soluble-model minimisation | Read on main, TauCetiRoadmap/GenusOneCurvesAndJacobians/README.md, at each cited heading; the minimisation hypotheses include ℚ₂ and ℚ₃ |

- Source locators checked: [1], Lemma 3.4 and Theorem 3.5, printed p. 23 (ref-1 lines 1272–1281); the seeded sample intersects the changed citation at §1.7 only.
- Library declaration opened: `WeierstrassCurve.Affine.selmerGroup₂`, `TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/SelmerGroup.lean:104`; norm kernel intersected with finite and auxiliary local conditions.
- Supplier citation resolved: 1 changed external reference; the references to §§1.5–1.7 and the native Selmer carrier retain their meanings.
- Pull-request title and description agree with this folder's change; the ArithmeticStatisticsPartII bullet describes the added §1.6 naturality and its use by §1.7. No supplier or declaration is added or removed in this update.
- Outside-file scope: all changed files belong to the folders assigned their own reviews or the designated fingerprint record; no extra file found. Number-theory metadata retains `core = true`.
- Automatic checks at this head: all passed, including targeted build and supplier-gap check. Independent elaboration: exit 0, ten `sorry` warnings only; no Lean declaration changed, so no new binder or one-tactic probe was needed.
- Dependency output: `depcheck: 152 roadmaps, 792 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartIII and GenusOneCurvesAndJacobians scope and ownership; Part I owns the cited invariant conventions, Part III the counts, and Part II the integral orbit dictionary. This citation change creates no new ownership; no cited id is dropped by an open revision.

Source independence: changed passages only; 1 citation line examined, with its mathematical context compared to 1 source ([1], Theorem 3.5); no copied expression or reuse. Locator shares unchanged (previous review records [6], about 19 of 136); no layer added, removed or reordered, so arrangement not rechecked.

Research link: §§1.6–1.7 are the Birch–Swinnerton-Dyer correspondence between 2-Selmer elements and locally soluble integral binary quartics, which Bhargava–Shankar (2010, [1] Theorem 3.5) use to bound the average size of 2-Selmer groups and the average rank of elliptic curves over ℚ; rests on the README's statement of purpose and ref-1.

Scope: mainstream mathematics — number theory; headlines stated in Bhargava–Shankar, Annals of Mathematics 181 (2015), 191–242, and Bhargava, Annals of Mathematics 159 (2004), 1329–1360 and 167 (2008), 53–94, each verified on the journal's own article page; no cited work is by the pull request's author; the revision adds one statement, the transport that [1] Theorem 3.5 uses.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications were not verified: the fingerprint report for this head could not be made; no kinds were inferred from the record.

## Source issues

- none

## For the human reviewers

- none
