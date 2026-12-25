# Review of TwistedBundlesAndHermitianPencilsPartIV (pull request #8224 at 0e20112)
**Verdict:** accepted

**Summary.** Accepted: no finding. The 27 changed lines name TwistedBundlesAndHermitianPencilsPartV in place of "a planned Part V", and each of the new sentences about it is true at that roadmap's open head (it proves the three endpoint statements and the unconditional compression statement, and it cites exactly the sections listed). The title and description agree with this head, including their account of the supplier additions and of the section ids that other open pull requests also take. There is one small correction and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — SchemeAndStackFoundations §3.9 is also added by two later pull requests

This pull request adds §3.9 "Riemann–Roch along a divisor and interpolation of germs on curves" to SchemeAndStackFoundations and cites it in 5.2 (line 887). The pull requests adding TwistedBundlesAndHermitianPencilsPartV and DivisorClassesOnSurfacesOverFiniteFieldsPartIII each add a different §3.9 there ("Negative twists and kernel bundles on curves", "Surjectivity of Pic along flat monomorphisms"). The second to merge renumbers its addition and its citations. Both merge after this one, as the description says, so the renumbering falls there and nothing changes in this folder.

## N01 — Citations of SchemeAndStackFoundations by layer and description remain

"SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres)" and "Layer 2 (its section on Godement cochains on the small étale site)" (for instance in the *Needs:* lines of 0.1, 3.1 and 3.2, lines 236, 693 and 732) are sections that the pull request adding RankGapsOnThickCrosses adds, with ids of their own at its head (§2.27 for the Godement cochains). Once that pull request has merged, citing the ids would let the tools schedule against the section and not the whole layer.

## Deferred findings

- D01 — stands
- D02 — resolved: PurityForFlatCohomology §7.16 now cites "HeightsRationalPointsAndObstructions §2.30" in its statement and on its *Needs:* line.

## Previous findings

- C01 — repaired: "TwistedBundlesAndHermitianPencilsPartV proves the first three" (Conventions (vi)); the Summary, the three Status lines, Downstream consumers, Scope and ownership and the comparison table name the roadmap; no "Part V" or "planned" is left.
- C02 — partly repaired: the description now states the three adders of §3.9 and where the renumbering falls; the collision itself stands until one merges (C01 above).
- N01 — partly repaired: the third instance is settled (D02); the two SchemeAndStackFoundations forms stand (N01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions (vi) and Downstream consumers: "PartV proves the three named statements 2.4, 3.1 and 3.2, hence … 12.1 with no hypothesis" | Part V §11.2 at its open head; d = 2 over 𝔽₂ against algebraically closed k | Part V 11.2(a): availability, good pushes, vanishing, citing §§2.4, 3.1, 3.2 here; (b): Comp(k) unconditional. Extract(k)(v) needs #k ≥ 2d: 2 < 4 fails over 𝔽₂, holds for infinite k | true as written | none |
| Downstream consumers: "It cites the Conventions and 0.3, 0.4, 0.7, 1.1, 1.2, 2.1–2.4, 3.1, 3.2 and 12.1" | every citation of this roadmap in Part V's README | distinct ids cited there: Conventions, 0.3, 0.4, 0.7, 1.1, 1.2, 2.1, 2.2, 2.3, 2.4, 3.1, 3.2, 12.1: the same 13 | lists equal | none |
| Summary: Part V proves exclusion "from the geometric deformation statement … and the compression statement derived here" | Part V Summary and §12.3 | Part V names four inputs: generic injectivity, bounded exponent, geometric deformation, compression; the sentence names two of them and denies none; Downstream consumers lists bounded exponent too | true | none |
| 7.5 (cites PurityForFlatCohomology §7.16(b), reworded since the previous review in (c) only) | m = 0; Spec ℝ with the quaternion gerbe and a neutral gerbe | m = 0: r = 1, as 7.5's first Check; R = {2, 4, …} and {1, 2, …}, common r = 2; (c) now gives the class α_i with no sign, and 7.5 uses (b) alone | holds | none |
| 0.6 (cites EtaleCohomologyFoundations §F.9, route reworded) | Z = ∅; Z = X | Cone(A → i_*i⁻¹A) ≅ j_!j^*A[1], so H¹ of the cone is H²(X, j_!j^*A). Z = ∅: H²(X, A), all gerbes. Z = X: cone 0, group 0, every neutralised gerbe trivial | holds | none |

The rows for the untouched statements stand as in the previous review, of `c434c44`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | heading "Flags over a base, split flags and panels"; statement as in the earlier reviews |
| 2.4 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | yes (open head) | yes | as in the earlier reviews |
| 2.4 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (open head) | yes | heading "Paths of a panel and their jets" |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | as above |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (open head) | yes | as above |
| 3.1 | SchemeAndStackFoundations §0.29 and SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | yes (main; RankGapsOnThickCrosses's head) | yes | §0.29 "Scheme Frobenius" on main; the second by layer and description (N01) |
| 3.2 | RankGapsOnThickCrosses §1.1 | yes (open head) | yes | heading "Flags" |
| 3.2 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes (open head) | yes | heading "Dilated families" |
| 3.2 | SchemeAndStackFoundations §3.3 and SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | yes (main; RankGapsOnThickCrosses's head) | yes | as above (N01) |

- Changed passages: the 9 hunks of the README (Summary, Conventions (vi), the Status lines of 2.4, 3.1 and 3.2, Downstream consumers, Scope and ownership, the comparison table) read against TwistedBundlesAndHermitianPencilsPartV at its open head; the diff adds no section, target, source or *Needs:* item, and `Suggested.lean` is unchanged (it declares nothing, so there is no signature to compare and no one-tactic probe to run).
- Outside the folder since `c434c44`: three supplier READMEs, all inside this pull request's added sections or the suppliers' own lists (EtaleCohomologyFoundations §F.9 route and one supplier-table row; PurityForFlatCohomology §7.16 and one consumer entry; SchemeAndStackFoundations §§2.26 and 3.9). The citations of them here (0.6; 7.5; 1.1, 5.2, 5.3, 8.3) still hold: §7.16(b) and the statements of §§2.26, 3.9 and F.9 are unchanged. Against the base, no path outside the roadmap's folder and the four supplier folders is changed.
- Library declarations opened at the pin: `AlgebraicGeometry.Scheme.IdealSheafData.shortExact_tensor_toPushforwardSubscheme` and `surjective_tensorRestriction_of_subsingleton_cohomology_one` (`TauCeti/AlgebraicGeometry/IdealSheaf/TensorSequence.lean`), `eulerCharBelow_sub_tensor_sheaf` (`TauCeti/AlgebraicGeometry/IdealSheaf/RestrictionEulerCharacteristic.lean`), which the changed supplier text names: all three exist.
- The pull request's text: the title, the summary block and every paragraph of the description read against the head and the heads of the other pull requests it names: the six other adders of SchemeAndStackFoundations §2.26 and their titles, the two other adders of §3.9, the other adder of HeightsRationalPointsAndObstructions §2.30, the sections of this roadmap and of the suppliers that cite each id, the two old lines of HeightsRationalPointsAndObstructions that gain a sentence, and the two names of the RankGapsOnThickCrosses addition; each is as the description says. No sentence is contradicted and no change is left out.
- Automatic checks, run again at this head: all pass. The dependency check gave "depcheck: 136 roadmaps, 673 edges, 0 problem(s)", with no UPWARD or CYCLE line; the section check gave "sections: 0 finding(s)", reading the roadmaps not on main at the heads of the pull requests that add them.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean` gives no output. `metadata.toml` has `topic = "math.AG"` and `core = true`.
- Filed text: three sections compared (§§2 and 3 and the scope paragraph of board issue 40792, the places whose "route: Part V" the diff rewords); departures: none. The filed "Part V" is the text the board placed under the name TwistedBundlesAndHermitianPencilsPartV, and the citation follows it there.

Overlap check: read TwistedBundlesAndHermitianPencilsPartV, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, RankTestsAndBlockApproximationPartII and TwistedBundlesAndHermitianPencilsPartIII (no roadmap on main was listed). The routes of the three endpoint statements, unconditional compression and the exclusion statement: TwistedBundlesAndHermitianPencilsPartV, which cites this roadmap for the statements. Carried classes, pair classes, codes of sheaves and conditional compression: this roadmap. Nothing has two owners.

Source independence: changed passages only; 9 passages compared with 1 source (OAI26lib: the changed lines are names of a roadmap and share no wording with it); largest share OAI26lib, about 42 of 57 locators, as in the previous report; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: 12.1 is the compression input of the exclusion term in OpenAI's 2026 formal proof of the Tate conjecture for divisors on surfaces over finite fields (OAI26lib, JetCompression/Proof.lean and Spec.lean, which I read); DivisorClassesOnSurfacesOverFiniteFields carries that conjecture to Tate–Shafarevich finiteness over function fields, by the README's Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance and fit: carried and pair classes, codes of good modules, common rank (7.2) and compression are OAI26lib declarations I opened; field: algebraic geometry; no source author matches CBirkbeck; 7.5 widens 7.2 through PurityForFlatCohomology §7.10 on main.

## Not verifiable

- The fingerprint changes: the report on them could not be made (the check failed or ran out of time, which is no finding against the pull request). The roadmap is new, and the pull request has no record file under `goals/fingerprint-changes/`; the kinds of the supplier folders' changes were not judged here.
- The description's count of review rounds on the job board was not checked.
- As in the previous review: OAI26lib SurfaceFlags/Basis.lean, the formal-library files cited outside the sample, OAI26TCD, and the venues of [dJ02] and [CS24] were not opened.

## Source issues

- none

## For the human reviewers

- none
