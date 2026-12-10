# Review of PadicDifferentialEquationsAndRigidCohomologyPartII (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `e63e000`. The change replaces the de Jong contract by a citation of the new supplier section §RD.5.118 (in MS.1.5, Layer MS.1's Dependencies, the scope paragraph and the supplier list) and appends one sentence about §RD.5.119 to the docile contract. Both sections exist at this head and state what is used; the count of remaining contracts (eight) is right; the two sampled locators were read in the sources; the dependency check is clean and `Suggested.lean` elaborates. There is no finding. Four small corrections and one format note, none blocking; the main one is that the branch has since given §RD.5.119 a Frobenius hypothesis that the sentence added here does not name. One point is left for the human reviewers.

## C01 — The sentence added to the docile contract does not name the Frobenius hypothesis that the description, and the branch after this head, give §RD.5.119

The sentence appended to the docile contract (Exact supplier contracts, line 2850) says that §RD.5.119 "states this isomorphism" when the partial intersections are smooth with normal-crossings boundary, and that the contract is "for the rest", described only as dropping the conditions on the `Y_j`. "This isomorphism" is the contract's: for every overconvergent isocrystal with unipotent monodromy. At this head that is accurate: §RD.5.119 ends "No Frobenius structure is assumed" and has no hypothesis on constituents. But the description says "§RD.5.119 assumes that every constituent of the isocrystal admits a Frobenius structure for some power of Frobenius", and the branch's later commit `58e830e` rewrites §RD.5.119 that way without touching this folder. Abe–Esnault's category (§1.1 of their paper) does carry that condition, so the supplier's later form is the one the source supports. Once it is in, the sentence here misdescribes the remainder: MS.5.8 is stated for all docile isocrystals, "with and without Frobenius structures" (as D'Addezio's Theorem 4.4.2, p. 19, states it), so the contract is also for an isocrystal with a constituent that admits no Frobenius structure, in every dimension, surfaces included.

Add that clause to the sentence, for example: "§RD.5.119 states this isomorphism for `E` whose constituents each admit a Frobenius structure for some power of Frobenius, when …; this contract is for the rest: such `E` without the conditions on the `Y_j`, and `E` with a constituent that admits none." The description's bullet on this contract would take the same clause.

## C02 — MS.5.8 does not cite §RD.5.119, although the contract and the supplier both say §RD.5.119 supplies part of it

The supplier's list of consumers names MS.5.8 as a user of §RD.5.119, and the contract's new sentence says the section covers the case of smooth partial intersections. §RD.5.119 is named nowhere else in this README: not in MS.5.8's *Needs:* (line 1975), not in Layer MS.5's Dependencies (line 2002), not in the list under `### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology`. A reader who follows the supplier's pointer finds no use.

The section covers more than the sentence suggests. For `dim X̄ = 2` there is no intermediate intersection (`{j : 1 ≤ j < d − 1}` is empty), and for a curve on a surface "`Z ∩ C̄` is a reduced divisor of `C̄`" is the same as "transverse to every stratum" (through a point of `Z_1 ∩ Z_2` the intersection has multiplicity 2). So, subject to C01, §RD.5.119 already gives MS.5.8 on surfaces. You could add §RD.5.119 to the three places as the case it covers, or say in the contract that MS.5.8 does not use it.

## C03 — Eight supplier contracts inherited from `main` remain declared

Already on `main`, not blocking: `gap:extended-log-robba-growth`, `gap:unit-root-correspondence-perfect-base`, `gap:legendre-kummer-extension`, `gap:irreducible-iota-purity`, `gap:lefschetz-curves-irreducibility`, `gap:docile-curve-restriction`, `gap:coefficient-linear-weil-ii`, `gap:dejong-generic-affine-line-comparison`. The repair is the usual one: state each in PadicDifferentialEquationsAndRigidCohomology as a new section at the end of its layer and cite it, or state here those special to this roadmap. The description itself places `legendre-kummer-extension` in MS.2.8 and `coefficient-linear-weil-ii` in Layer MS.6 of this roadmap, which is the second repair.

## C04 — The description does not account for two of this roadmap's remaining contracts

The description's table of declarations that are not closed lists five of this roadmap's contracts, and a sixth (`docile-curve-restriction`) is among those that gain a sentence. The head keeps eight: `extended-log-robba-growth` and `unit-root-correspondence-perfect-base` appear nowhere in the description, whose closing paragraph defers only requests against PadicHodgeTheory and ModpRepresentationsOfGL2OverLocalFields. A row for each with its reason, or a sentence saying they were outside this pass, completes the account.

## N01 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this pull request and by #4856

The second to merge renumbers its addition and its citations; the description already says so. This folder does not cite that section.

## Verified sound

Previous review (same head): it had no finding. Its three small corrections are not repaired, the head being unchanged; they are C02, C03 and C04 above. C01 is new.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §RD.5.118 as cited in MS.1.5 and the new supplier bullet | `M = 0`; rank one | `0`: `P = 0`, `N = 0`; rank one: `P ∈ {0, R^bd⊗M}`, `N = M ∩ P ∈ {0, M}`, quotient free of rank 1, 0 | holds | none |
| same | `M = K[[t]]₀e_1 ⊕ K[[t]]₀e_2`, `D = d/dt`, `F = σ ⊗ diag(1, q)`, `σ_K = id` | constants of `R^bd` are `K`, so `P = R^bd ⊗ W`; `F`-stable `W`: `0, Ke_1, Ke_2, K²`; quotient rank `2 − dim W` | holds | none |
| same, non-split | `De_1 = 0`, `De_2 = e_1/(1+t)`, `σ(t) = (1+t)^q − 1`, `F = diag(1, q)` | horizontal `e_2 − log(1+t)e_1`, `log(1+t) ∉ R^bd`; stable `P`: `0, R^bd e_1`, all; `N = K[[t]]₀e_1`, quotient free of rank 1 | holds | none |
| MS.1.5 through MS.1.4 and §RD.5.118 | split example above, slopes 0, 1 | `P_1 = E e_2`; MS.1.4: `E†e_2`; §RD.5.118: `N = K[[t]]₀e_2`, `M/N` free of rank 1; matches the MS.1.4 Check | holds | none |
| Docile contract, new sentence, against §RD.5.119 at this head | `d = 2`; `d = 3`, `P³`, `Z` a plane, `C̄` a line | `d = 2`: no `j < d − 1`; reduced `Z ∩ C̄` ⇔ transverse, misses `Z_1 ∩ Z_2`. `d = 3`: needs `D_1` smooth, `Z ∩ D_1` a line | accurate at this head | C01, C02 |
| same, against §RD.5.119 after `58e830e` | `E` with a constituent admitting no Frobenius structure | this head: covered ("No Frobenius structure is assumed"); later text: not covered; MS.5.8 claims it | sentence then incomplete | C01 |
| Docility hypothesis | `P²`, `Z` the line at infinity, `C̄ = {x = 0}`, `E` the pullback of Dwork | `H⁰(A², E) = 0`; `H⁰(C, E|_C) = K`: dimensions 0, 1; same in MS.5.8's Check and §RD.5.119's | consistent | none |
| Scope paragraph, "eight further statements" | contract paragraphs counted | head: 8 (lines 2840–2854); merge base: 9 | correct | none |
| New bullet's locators | CT11 proof of Lemma 5.7; OHK Theorem 12.7 | CT11 lines 1171–1173 (printed p. 58) and OHK lines 2376–2377 both invoke de Jong's Proposition 6.4 for this descent | correct | none |
| Sample "PBQ": MS.1.5 | TSU Theorem 3.23(1); CT11 Theorem 5.6, Lemma 5.7, Corollary 5.10, Examples 5.2(3), 5.11 | TSU line 923, page 17; CT11 lines 1074, 1093, 1207, 1212 on printed pp. 56, 57, 59, 59; Example 5.2 on p. 55; `k` perfect in each | pp. 17, 55–59 correct | none |
| Sample "Lefschetz condition": MS.6.1 | TSU §6.3 (LC) | TSU lines 1456–1463, page 28: smooth curve, morphism to `X`, `k_α`-rational point over `α`, irreducible pullback; MS.6.1 adds "connected": an irreducible pullback of rank `> 0` lives on one component | equivalent; p. 28 correct | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| MS.1.5 | PadicDifferentialEquationsAndRigidCohomology §RD.5.118 | yes, end of Layer RD.5 at this head | yes: `F`, `D`-stable `R^bd`-subspaces of `R^bd ⊗ M` are `R^bd ⊗ (M ∩ P)`, `M/N` finite free; `k` perfect | `E† = R^bd` (Conventions 2; MS.1.6); `φ` preserves `O_K[[t]]` |
| MS.1.5 | PadicDifferentialEquationsAndRigidCohomology §RD.5.4 | yes | yes (unchanged) | |
| Layer MS.1 Dependencies | §RD.5.118 (MS.1.5) | yes | yes | |
| Scope and ownership | §RD.5.118 | yes | yes | |
| Exact supplier contracts, new bullet | §RD.5.118 | yes | yes; "saturated" is automatic over the field `R^bd` | |
| Docile contract, new sentence | §RD.5.119 | yes | yes at this head: `d ≥ 2`, effective ample `D_j`, `Y_j` smooth, `Z ∩ Y_j` normal crossings, every docile `E` | C01, C02 |

- Source locators: 11 read against the text (TSU 2, CT11 6, OHK 1, AE 1, DAD 1).
- Library: `PowerSeries.HasGaussNorm.subring`, named in Conventions and in §RD.5.118, is in `TauCeti/RingTheory/PowerSeries/Bounded.lean` at the Tau Ceti pin.
- Cross-roadmap citations: 6 rows resolved at this head. `gap:dejong-disc-robba-submodules` occurs nowhere under `TauCetiRoadmap/` at this head.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. The diff outside the pull request's own folders is empty.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged, has no declaration, `sorry` or `set_option`; the `#check` comparison and the one-tactic probe have no instance.
- Headline theorems: the change touches none; the module docstring still names each as not statable.
- Record: no layer, item or heading removed or retitled against the README at `e63e000`.
- Downstream use: MS.1.5 (descent of the PBQ filtration to `K[[t]]₀`), 3 clauses: filtration over `E†` → MS.1.4; descent of `E†`-subspaces to `K[[t]]₀` → §RD.5.118; uniqueness → §RD.5.118 (`N = M ∩ P`) with §RD.5.4.

Overlap check: read PadicDifferentialEquationsAndRigidCohomology (this head and the branch's later text of §RD.5.119), KloostermanSheavesAndBesselIsocrystals and CrystallineCohomologyPartII; nothing shared. No other open pull request changes this folder or drops an id it cites.

Source independence: changed passages only. 3 passages (the new bullet, the docile sentence, the scope clause) compared with 4 sources (OHK lines 2376–2377, CT11 lines 1171–1173, AE lines 509–514, DAD lines 757–764); none shared beyond "complete intersection of ample divisors". Largest share TSU, about 114 of 166 author-and-locator mentions. The diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: the roadmap proves Tsuzuki's minimal slope theorem for curves (Tsuzuki 2019) with Ohkubo's log-growth comparison (Ohkubo 2018) and D'Addezio's dagger hulls and Lefschetz reduction (D'Addezio 2020), towards Kedlaya's minimal slope conjecture and the parabolicity theorem; this rests on the README's Summary and on TSU §6 and DAD §4.4.

## Not verifiable

- DEJONG98 Proposition 6.4, on which §RD.5.118 rests: recorded as uncertified and cited by locator only; what was read is how CT11 and OHK use it.
- Whether Abe–Esnault's proof of Corollary 2.4 covers a curve whose intermediate intersections are singular: their Lemma 2.3 is stated for smooth `X` and applied by induction to an ample divisor containing the curve (AE lines 490–508); the text does not settle it.

## Source issues

- **Gap** in AE at Corollary 2.4, p. 12: the source assumes the curve is in "good position" with respect to `Z` and defines the term nowhere; it should say whether transversality is asked of the curve alone or of every partial intersection; affects a stated result.

## For the human reviewers

- **Not tested.** MS.1.5 now rests on §RD.5.118, taken from de Jong 1998, Proposition 6.4, alone; that source is uncertified (paywalled) and no review has read it. CT11 (proof of Lemma 5.7) and OHK (Theorem 12.7) cite it for the same statement.
- **Not tested.** The pull request's branch has nine commits after the head reviewed here; none changes this folder, but one rewrites §RD.5.119, which this folder's contract describes (C01).
