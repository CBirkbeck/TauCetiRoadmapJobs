# Review of QuasiregularMaps (pull request #7280 at 6c9505c)
**Verdict:** accepted

**Summary.** Accepted: the orientation qualification and revised supplier citations are supported, and the description accurately records this folder's changes. No blocking finding remains. Three earlier small corrections and one format note remain in untouched text; none blocks acceptance, and no new question requires a human decision.

## C01 — Four acceptance tests still restate results proved at the pin

The unchanged statements in `TauCetiRoadmap/QuasiregularMaps/Suggested.lean`, lines 94, 110, 164 and 181, ask for results already supplied by `TauCeti.IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow`, `TauCeti.IsQuasiregularOn.of_det_le_mul_minimalStretch_pow`, `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn` and `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt`. The first pair is in `TauCeti/Analysis/Quasiregular/InnerOuter.lean`, lines 140 and 151; the second in `TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.lean`, lines 587 and 561. As earlier C05 noted, name these as proved in the docstring, retain their README statements, and state the remaining comparison at line 195 on the native carriers.

## C02 — The completed items still lack their library record lines

The unchanged README items do not tell implementers which parts the pin already provides. Earlier C06 remains: add `*In Tau Ceti:*` lines while keeping the statements. Examples are §1.1 (`LinearMap.minimalStretch`, `TauCeti/Analysis/InnerProductSpace/SingularValues/Least.lean`, line 86), §1.2 (`Orientation.outerDistortion` and `Orientation.innerDistortion`, `TauCeti/Analysis/InnerProductSpace/LinearDistortion.lean`), §1.5 (`orientedJacobian_wirtingerPartsCLM`, `TauCeti/Analysis/Complex/Wirtinger/LinearDistortion.lean`, line 222), §2.9 (`TauCeti.IsQuasiregularOn`, `TauCeti/Analysis/Quasiregular/Euclidean.lean`, line 81), and §§5.1–5.2 (the ACL definitions and the results named in C01).

## C03 — The unchanged metric and orientation routes still point to a page that only defines quasiregularity

In `TauCetiRoadmap/QuasiregularMaps/README.md`, lines 823 and 851, HeikkilaPankka2025 §1, p. 1 follows the metric-comparison and orientation-sign routes. That page states (1.1), not either transformation law. Earlier C07 remains: attach that locator to the definition being transported; the routes already cite their providers, SobolevMapsBetweenManifolds §§5.3 and 6.2.

## N01 — The six supplier-contract paragraphs remain unwrapped

Earlier N01 remains: the six “Used from these sections:” paragraphs in `TauCetiRoadmap/QuasiregularMaps/README.md`, lines 1921–1955, would be easier to edit if wrapped like the surrounding prose.

## Previous findings

The previous report had no R findings. Its nonblocking remarks are accounted for here:

- C01 — repaired: the Jacobian contract at line 1943 now requires one orientation on both sides for equality with the determinant.
- C02 — repaired: §§1.2, 1.3 and 1.5 and Layer 1 Dependencies now take the linear Jacobian from the pinned Tau Ceti.
- C03 — repaired: §§2.1–2.3 and 2.6–2.8 now cite SobolevMapsBetweenManifolds §3.1 explicitly.
- C04 — repaired: the description names the conflict with #5316 and says that it is rebased after this pull request merges.
- C05 — not repaired: Suggested.lean is unchanged; carried as C01.
- C06 — not repaired: completed items retain their statements but lack record lines; carried as C02.
- C07 — not repaired: the two route locators are unchanged; carried as C03.
- N01 — not repaired: the six long contract paragraphs remain; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Linear Jacobian contract, definition and determinant | `A = diag(2,1)`; identity with target orientation reversed | pullback multiplier `2 = det A`; reversed identity `J = −1`, `det = 1` | Pass | Qualification repaired |
| Linear Jacobian composition and signs | `A = diag(2,1)`, `B = diag(1,3)`; reverse either orientation | `J(BA) = 6 = 3·2`; reversal gives `−2` on either side | Pass | Library provider verified |
| Linear Jacobian scaling and continuity | `A = diag(2,1)`, `c = −2`; `diag(t,1)` | `J(cA) = 8 = (−2)²·2`; `J(diag(t,1)) = t → 0` | Pass | Library provider verified |
| Linear Jacobian absolute value and bound | `diag(2,1)`; zero map in dimension two | `abs J = normDet = 2 ≤ 4`; `0 = 0 ≤ 0` | Pass | None |
| §1.1, library record | `diag(3,1)`; zero space | least singular value `1 = min norm`; zero-space convention `0 = 0` | Pass | C02 |
| §1.2 | `diag(2,1)`; reflection | `q_O = q_I = 2`; reflection gives `∞, 0`, not naive quotient `−1` | Pass | None |
| §1.3 | `diag(3,2,1)`; positive scalar in dimension one | `6 ≤ 81/4`, `9/2 ≤ 36`; dimension one `1 = 1⁰` | Pass | None |
| §1.5 | `z + conjugate(z)/3` | norm `4/3`, stretch `2/3`, Jacobian `8/9`; `q_O = 2` | Pass | None |
| §§2.1–2.3, null-set citation | fold; empty domain | fold: `1 ≤ −K` false, `K_O = ∞`, both sets empty; empty domain: both sets `[1,∞)` | Pass | §3.1 supplied |
| §2.6 | two components mapped to distinct points; constant on connected domain | both have `Df = 0`; first has two values, second one | Pass | Connectedness retained |
| §2.7 | identity; reflection with standard orientations | `J = 1`, bound `1 ≤ K`; reflection `J = −1`, bound impossible | Pass | §3.1 supplied |
| §2.8 | winding in three dimensions; fold | winding singular values `2,1,1`: `8/2 = 4`; fold derivative norm `1`, Jacobian `±1` | Pass | §3.1 supplied |
| §2.9 and §3.2 acceptance tests | radial exponent `1/2` in dimension three | `K_O = 2`, `K_I = 4`; `4 = 2²`, `2 ≤ 4²` | Pass | C01–C02 |
| §§5.1–5.2 acceptance tests | `abs(t)` on a bounded interval | weak derivative and line derivative both `sign(t)` a.e.; norm `1`, locally in every `Lᵖ` | Pass | C01–C02 |
| §4.1 route | identity into metric `4g` in dimension two | norm `2`, Jacobian `4`, distortion `4/4 = 1` | Pass | C03 locator only |
| §4.2 route | reflection into oppositely oriented plane | `J = −det R = 1`, norm squared `1` | Pass | C03 locator only |

Untouched statements stand as in the previous review of `dea87c1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.1 | SobolevMapsBetweenManifolds §§3.1, 4.2, 4.3, 5.1, 6.1–6.3 | yes | yes | null sets, class, differential, norm, Jacobian |
| §2.2 | SobolevMapsBetweenManifolds §§3.1, 4.2, 4.3, 5.1, 6.2 | yes | yes | measurable distortion and volume-null agreement |
| §2.3 | SobolevMapsBetweenManifolds §§3.1, 4.3, 6.2 | yes | yes | same almost-everywhere filter |
| §2.6 | SobolevMapsBetweenManifolds §§3.1, 4.2–4.3 | yes | yes | chartwise weak derivative and null sets |
| §2.7 | SobolevMapsBetweenManifolds §§3.1, 4.4, 5.1, 6.2 | yes | yes | smooth differential, norm and Jacobian |
| §2.8 | SobolevMapsBetweenManifolds §§1.2, 3.1, 4.2, 4.3 | yes | yes | chartwise Sobolev class and differential |
| Jacobian contract | SobolevMapsBetweenManifolds §§6.1–6.3 | yes | yes | linear part also supplied by the pin |

- Sources: reopened MRV Definition 2.20, (2.21)–(2.22), (2.25), and Heikkilä–Pankka §1, (1.1), Lemma B.2; sampled §§1.3, 2.2, 2.6 and 2.8 are the affected seeded targets.
- Library: nine newly cited Jacobian declarations verified in `TauCeti/Analysis/InnerProductSpace/OrientedJacobian.lean`, lines 131, 399, 435, 444, 456, 491, 717, 850 and 907; four existing theorem matches reopened for C01.
- Suppliers: seven rows resolved on main; the new §3.1 citations provide exactly the chartwise/volume null-set equivalence used here.
- Dependency output: `depcheck: 70 roadmaps, 255 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed, including targeted build and supplier-gap check; independent Lean elaboration succeeded with five sorry warnings only. Ten supplied elaborated signatures retain their binders; no Lean declaration changed.
- Record and description: no removed or renumbered unit, changed Lean declaration, or unauthorized outside file; editorial fingerprint entries preserve statements and suppliers. The prose records the revised supplier lines, orientation qualification and conflict order. `core = true` is present.
- Filed text: none found.

Overlap check: re-read SobolevMapsBetweenManifolds §§1.2, 3.1, 4.2–4.4, 5.1 and 6.1–6.3; its ownership of manifold Sobolev maps is retained, and the linear Jacobian is supplied by Tau Ceti. The previous overlap audit of DifferentialGeometry, PlanarQuasiconformalMaps and TeichmullerGeometry stands; no new object or layer is added. The description now addresses the shared-folder conflict with #5316.

Source independence: changed passages only; five prose passages and nine citation paragraphs compared with the pinned Jacobian API, SobolevMapsBetweenManifolds and the two cached sources MRV and Heikkilä–Pankka. No copied source passage or reused material found. Largest locator share remains MartioRickmanVaisala1969; arrangement comparison not repeated because no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's question; from the README's sources and HeikkilaPankka2025 §1, pp. 1–2, read.
Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source.

## Not verifiable

- Rickman1993 Ch. I, including the affected §2.6 route, and Ahlfors2006 Ch. I for §1.5 remain settled as uncertified; their texts were not requested again.

## Source issues

- none

## For the human reviewers

- none
