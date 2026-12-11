# Review of GeometricTopology (pull request #5314 at a493cbc)

**Verdict:** accepted

**Summary.** An incremental re-review, this round of the pull request's title and description: the folder's text is unchanged since `963e02f`, and the description now states both existing supplier sentences that the change rewrites, so the previous point on the description is repaired. Accepted with no finding. Four small corrections (one clause of the description, three on untouched text) and three format notes remain, none blocking, and nothing is left for a human to decide.

## C01 — The description says "the plain cutoff is not monotone"; it is the straightened map that is not

In "Notes for review", the bullet on targets says of §3.12: "a cutoff `ρ` with `t·|ρ′(t)| ≤ η`; the plain cutoff is not monotone". A cutoff equal to `1` on `[0, ε/2]` and to `0` on `[ε, 1)` can be chosen monotone; what the fourth Check of 3.12 (lines 1627–1631) shows is that with it the second coordinate `(1 − ρ(t))·t/20 + ρ(t)·t` takes the value `ε/2` at `t = ε/2` and `ε/20` at `t = ε`, so the interpolated map is not increasing in `t`. It would be right as: "with a plain cutoff the interpolated map is not monotone in `t`". The rest of the description agrees with this folder's change: two units at the end of Layer 3 (§3.12 after §3.4, §3.13), the rewritten Layer 3 bullet of Scope and ownership now named, no heading or declaration removed, `Suggested.lean` untouched.

## C02 — Untouched text: Scope and ownership, the Kirby–Siebenmann paragraph (line 10800), sends FourManifolds' `gap:tangent-microbundle-stable-classifier` to a Part II that declines it

The paragraph says that GeometricTopology, Part II is "where FourManifolds' contract `gap:tangent-microbundle-stable-classifier` is addressed". The open GeometricTopologyPartII marks "the torus trick, topological microbundles, the Kirby–Siebenmann obstruction and TOP/PL comparison" as "not here" in its table of this roadmap's deferrals (its README, line 1728). So the statement has no owner that accepts it, and the gap token, which the roadmap already had on main, stands.

A separate pull request would either state the stable tangent microbundle and its classifying map here, as a new section at the end of Layer 11 next to the PL structures, and have FourManifolds cite it, or say that these lie outside this roadmap and outside Part II. This change did not write the paragraph.

## C03 — Untouched text: Layer 3, Examples (lines 1682–1683), says Cerf's theorem is stated in `Suggested.lean`; it is not

The sentence reads "the three headline statements, Smale's, Cerf's and Watanabe's, all statable at the pins and stated in `Suggested.lean`". The file declares `smale_conjecture` and `watanabe_theorem` and nothing for Cerf's theorem, and §3.4 (lines 1441–1442) says that it "does not state it separately", the pinned `TauCeti.SmaleConjecture.cerfTheorem` deriving it. It would read: "Smale's and Watanabe's stated in `Suggested.lean`, Cerf's derived from Smale's by `TauCeti.SmaleConjecture.cerfTheorem`."

## C04 — Untouched text: two Tau Ceti names in Layers 6 and 9 and in the supplier contracts do not exist at the pin

`TauCeti.rank_fundamentalGroup_handlebody_le` (lines 8995 and 11263) is not declared at the pin; the pin has `TauCeti.rank_fundamentalGroup_handlebody` in `TauCeti/LowDimTopology/Handlebody/FundamentalGroup.lean`. The module `TauCeti.Analysis.Matrix.HermitianSignature` (line 7392) and the path `Analysis/Matrix/HermitianSignature/Basic.lean` (line 11125) do not exist either; a search of the pinned sources for `HermitianSignature` finds nothing. A reader who searches for the names as written finds nothing; the existing names would replace them.

## N01 — In the fourth Check of 3.12 (line 1627), "flat" names the wrong property

The title "The cutoff must be flat" uses "flat" for "`t·|ρ′(t)|` is small". A flat function is one whose derivatives all vanish at a point, and the failing plain cutoff is already flat at `ε/2` and at `ε`. "The cutoff must vary slowly in `log t`" would say what the Check shows.

## N02 — The Checks of 3.12 and 3.13 use items their *Needs:* lines do not list

The Checks of 3.12 use §1.7.2, `Diffeomorph.nhdsFixingSubgroup` and `TauCeti.WatanabeTheorem`; those of 3.13 use `TauCeti.circleRotationHom` and `Diffeomorph.ofSmoothFamily`. Listing them in the two *Needs:* lines (1608 and 1657), marked as used by the Checks only, would complete those lines.

## N03 — Untouched text: in 3.4 (lines 1449–1450), "Layer 3" and "Layer 3.3" belong to two different roadmaps

"DiffeomorphismGroupsOfThreeManifolds Layer 3 proves the Smale conjecture by Hatcher's route from the restriction fibration of Layer 3.3": the restriction fibration is this roadmap's 3.3. "of Layer 3.3 above" would remove the doubt.

## Previous findings

- The previous report, of `963e02f`, had no finding (no R01): nothing to account for under that numbering.
- Its C01 (the description named one changed supplier sentence) — repaired: the description now reads "Two existing sentences of suppliers are changed" and its Notes name the Layer 3 bullet of Scope and ownership with §§3.12 and 3.13.
- Its C02, C03, C04, N01, N02 and N03 — not repaired (the folder did not change); written again above under the same numbers. C02–C04 and N03 lie in text this pull request did not write.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.12, fourth Check (cited by the description) | plain cutoff on `[ε/2, ε]`; `b = t/20`, `s = 1` | `∫_{ε/2}^{ε} dt/t = log 2 ≈ 0.693 < 1 ≤ ∫\|ρ′\|`, so `t\|ρ′\| > 1` somewhere; values `ε/2` at `ε/2`, `ε/20` at `ε` | Check true; description's clause misnames what fails | C01 |
| Description: "19 new units in 5 supplier roadmaps" | table of new units | `7 + 2 + 6 + 2 + 2 = 19`; GeometricTopology's two are §§3.12, 3.13 | true | none |
| Description: "Of the 33 requests … 10 are not closed" | counts in the bullets and the table | `14 + 9 + 10 = 33`; table has 10 rows, 5 on GeometricTopology | true | none |
| Description: §3.12 follows §3.4 | Layer 3 headings at head | 3.1, 3.2, 3.3, 3.4, 3.12, 3.13 | true | none |
| Description: Layer 3 bullet of Scope now names §§3.12, 3.13 | README lines 10513–10519 | names the disc theorem, `TauCeti.DiscDiff 2`, the straightening (3.12), `Diff(M, P; s)` and the permutation (3.13) | true | none |
| Description: Arf algebra in the library | pin | `QuadraticMap.arf` (`LinearAlgebra/QuadraticForm/Arf/Basic.lean`), `traceArf` (`Arf/Trace.lean`) exist | true | none |
| Description: IndexTheory cites §1.7; HermitianKTheoryOfPoincareCategories names GeometricTopology only in Scope | both READMEs at head | IndexTheory lines 1324, 1353, 1564; the other README: one mention, line 1296, under Scope and ownership | true | none |

The rows of the previous review, of `963e02f`, for 3.12, 3.13 and the untouched statements stand as they are there: the folder's text is identical.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | InverseGaloisAndArithmeticFundamentalGroupsPartII §2.1 | yes | cites §3.12 (lines 817, 822, 881) and §3.13 (782, 847) at this head | consumer README changed since `963e02f`; citations of §§3.12, 3.13 unchanged |
| Downstream consumers | InverseGaloisAndArithmeticFundamentalGroupsPartII §2.5 | yes | *Needs* "Layer 3 (§3.13)" (line 987) | as before |

- Change since `963e02f` in the folder: 0 lines (`git diff` empty); against the base 154 insertions, 2 deletions in the README, 2 headings added, none removed, no Lean declaration changed.
- Files changed outside the folder since `963e02f`: six, all in the pull request's own folders; none of the four supplier READMEs' changes mentions GeometricTopology, and the consumer's changed lines keep its citations of §§1.7.2, 3.3, 3.4, 3.12, 3.13.
- Library declarations opened at the pin, 4: `QuadraticMap.arf`, `QuadraticMap.traceArf`, `TauCeti.rank_fundamentalGroup_handlebody`; no file contains `HermitianSignature`.
- Cross-roadmap citations resolved: 2 consumer sections, IndexTheory §1.7 uses, GeometricTopologyPartII's deferral table (line 1728).
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; one supplier gap inherited from main (C02). Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: 38 `sorry` warnings and nothing else.
- Seeded sample: none of its targets (2.2, 2.3, 3.4, 4.2.4, 4.2.5, 4.2.7, 4.5.6, 4.7.3, 4.7.5, 4.12.1, 4.13, 5.4.1, 8.1, 9.4, 11.5) lies in a changed passage, there being none; they were not re-verified in this re-review.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, GraphManifolds, SurfacesInFourManifolds and DiffeomorphismGroupsOfThreeManifolds (open), and KhovanovHomology, FourManifolds and TeichmullerGeometry (main), as the previous review did; nothing changed in this folder, so ownership stands as recorded there: the straightening of compact families in `Diff(M, ∂M)` and `Diff(M, P; s)` with its permutation homomorphism are GeometricTopology §§3.12 and 3.13; nothing else shared.

Source independence: changed passages only; the folder has none since `963e02f`, so 0 passages were compared; no layer is added, removed or reordered, so contents were not compared. The previous review's comparison (5 passages with smale1959, none shared) stands.

Research link: 3.12 and 3.13 supply the disc diffeomorphism groups through which InverseGaloisAndArithmeticFundamentalGroupsPartII §2.1 identifies braid groups with mapping class groups of marked discs; Layer 3's headlines are Smale (1959), Hatcher (1983) and Watanabe (2018). Rests on the README (§3.4, Downstream consumers) and the consumer's §2.1.

## Not verifiable

- Hirsch, *Differential Topology*, Chapter 4 §6 (uniqueness of collars, used by 3.12's point case through §1.1): settled as uncertified, text not readable.
- Farb–Margalit, *A Primer on Mapping Class Groups* (the annulus, behind 3.12's second Check through §1.7.2): settled as uncertified, text not readable.

## Source issues

- none

## For the human reviewers

- none
