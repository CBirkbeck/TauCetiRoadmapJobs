# Review of PadicDifferentialEquationsAndRigidCohomologyPartII (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `e63e000`. The change replaces the de Jong contract with a citation of the new supplier section §RD.5.118 in MS.1.5, Layer MS.1's Dependencies, the scope paragraph and the supplier list, and adds one sentence to the docile contract about §RD.5.119. Both supplier sections exist at this head and state what is used, with hypotheses that cover the use; the count of remaining contracts (eight) is right. The sampled locators (PBQ descent, the Lefschetz condition) were read in the source, the dependency check is clean and `Suggested.lean` elaborates. There is no finding. Three small corrections, none blocking: MS.5.8 does not cite §RD.5.119, the eight contracts inherited from `main` remain, and the description does not account for two of them. One point is left for the human reviewers.

## C01 — MS.5.8 does not cite §RD.5.119, although the docile contract now says §RD.5.119 supplies part of what MS.5.8 needs

The sentence appended to the docile contract (Exact supplier contracts, line 2850) says that §RD.5.119 states the isomorphism when every partial intersection is smooth and meets `Z` in a normal-crossings divisor, and that "this contract is for the rest". The supplier's list of consumers also names MS.5.8 as a user of §RD.5.119. But §RD.5.119 is not named in MS.5.8's *Needs:* (line 1975), in Layer MS.5's Dependencies (line 2002) or in the list under `### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology`. A reader who follows the supplier's pointer finds no use of the section, and cannot tell whether MS.5.8 rests on it.

The section covers more than the sentence suggests. For `d = dim X̄ = 2` there is no partial intersection before `C̄` (the range `1 ≤ j < d − 1` is empty). For a curve, `Z ∩ C̄` being a normal-crossings divisor means that `C̄` is transverse to every stratum. So §RD.5.119 already gives MS.5.8 for all surfaces, and the contract is needed only when `d ≥ 3`. You could add §RD.5.119 to those three places as the case of smooth partial intersections, which includes every surface. Alternatively, say in the contract that it asks for the general statement and that MS.5.8 does not use §RD.5.119.

## C02 — Eight supplier contracts inherited from `main` remain declared

These contracts were already on `main` and are not blocking: `gap:extended-log-robba-growth`, `gap:unit-root-correspondence-perfect-base`, `gap:legendre-kummer-extension`, `gap:irreducible-iota-purity`, `gap:lefschetz-curves-irreducibility`, `gap:docile-curve-restriction`, `gap:coefficient-linear-weil-ii` and `gap:dejong-generic-affine-line-comparison`. The repair is the usual one: state each in PadicDifferentialEquationsAndRigidCohomology as a new section at the end of its layer and cite it, or state here the ones that are special to this roadmap. The description itself puts `legendre-kummer-extension` in MS.2.8 and `coefficient-linear-weil-ii` in Layer MS.6 of this roadmap, which is the second repair. For `docile-curve-restriction`, D'Addezio's Theorem 4.4.2, p. 19, states the general form with no condition on partial intersections. MS.5.8 already cites that locator, but the contract cites only Abe–Esnault, so a supplier section stated in the general form could carry D'Addezio's locator.

## C03 — The description does not account for two of this roadmap's remaining contracts

The description lists five of this roadmap's contracts in the table of declarations that are not closed, and a sixth (`docile-curve-restriction`) among the contracts that gain a sentence. The head keeps eight. `extended-log-robba-growth` and `unit-root-correspondence-perfect-base` appear nowhere in the description, and its closing paragraph defers only the requests against PadicHodgeTheory and ModpRepresentationsOfGL2OverLocalFields. A row for each in the table, with its reason, or a sentence saying that they were outside this pass, would make the account complete.

## Verified sound

Previous review: no finding was open. Its R01–R03 are still repaired at this head: README line 377 (the MS.0.4 Check), `Suggested.lean` line 62 (the Legendre bullet) and README line 1450 (Tsuzuki, Corollary 5.5 and Proposition 5.6, p. 25). The diff touches none of them.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §RD.5.118 as cited in MS.1.5 and the new bullet | `M_0 = 0`; rank one | `0`: only `P = 0`, `N = 0 = M_0 ∩ 0`; rank one: `P ∈ {0, E†⊗M_0}`, `N ∈ {0, M_0}`, quotients free of rank 1, 0 | holds | none |
| same | `M_0 = K[[t]]₀e_1 ⊕ K[[t]]₀e_2`, `∇ = d/dt`, `F = σ ⊗ diag(1, q)`, `σ_K = id` | `ker(d/dt)` on `R^bd` is `K`, so `P = E† ⊗ W`; `F`-stable `W`: `0, Ke_1, Ke_2, K²`; `N = K[[t]]₀ ⊗ W`, quotient free of rank `2 − dim W` | holds | none |
| MS.1.5 through MS.1.4 and §RD.5.118 | the same `M_0` (slopes 0 and 1) | `P_1(E⊗M_0) = E e_2`; MS.1.4 gives `E†e_2`; §RD.5.118 gives `N_1 = K[[t]]₀e_2`, `M_0/N_1 ≅ K[[t]]₀e_1` free; agrees with the MS.1.4 Check `E†(−1) ⊂ M†` | holds | none |
| Docile contract, new sentence, against §RD.5.119 | `d = 2`; `d = 3` | `d = 2`: `{j : 1 ≤ j < 1} = ∅`, `Y_1 = C̄`, reduced `Z∩C̄` ⇔ transverse to strata, residue empty; `d = 3`: §RD.5.119 also needs `D_1` smooth, `Z∩D_1` normal crossings | sentence accurate; residue only for `d ≥ 3` | C01 |
| Docility hypothesis (§RD.5.119 Check, MS.5.8 Check) | `P²`, `Z` = line at infinity, `C̄ = {x = 0}`, `E` = pullback of Dwork | `H⁰(A², E) = 0` (`exp(−πx)` not overconvergent); `H⁰(C, E|_C) = K`: dimensions 0 and 1 | two Checks agree | none |
| MS.5.8 hypotheses against sources | DAD Thm 4.4.2; AE Cor 2.4 | DAD line 757: curve a complete intersection of hypersurfaces transverse to `D`, no condition on partial intersections; AE line 511: "good position", term defined nowhere in AE | supported by DAD | C02 |
| Scope paragraph, "eight further statements" | count of contract paragraphs | head: 8 (slugs as in C02); merge base: 9 (with `dejong-disc-robba-submodules`) | correct | none |
| Bullet locators (CT11, OHK) | CT11 proof of Lemma 5.7; OHK Thm 12.7 | CT11 lines 1171–1173 (printed p. 58, within proof of Lemma 5.7) and OHK lines 2376–2377 cite dJ98 Prop. 6.4 for this descent | correct | none |
| Sample "PBQ": MS.1.5 locators | TSU Thm 3.23(1); CT11 Thm 5.6, Lemma 5.7, Cor 5.10 | TSU line 923 under page marker 17; CT11 lines 1074, 1093, 1207 with running heads 56, 57, 59 | pp. 17 and 56–59 correct | none |
| Sample "Lefschetz condition": MS.6.1 | TSU §6.3 (LC) | TSU line 1456, running head 28; TSU asks a smooth curve, MS.6.1 a connected one: an irreducible pullback cannot live on two components (each summand has rank `rk M† > 0`) | equivalent; p. 28 correct | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| MS.1.5 | PadicDifferentialEquationsAndRigidCohomology §RD.5.118 | yes, Layer RD.5 at this head | yes: `F`, `D`-stable `R^bd`-subspaces are `R^bd ⊗ (M ∩ P)`, `M/N` finite free; `k` perfect | `E† = R^bd` (Convention 2, MS.1.6); `φ` preserves `O_K[[t]]` |
| MS.1.5 | PadicDifferentialEquationsAndRigidCohomology §RD.5.4 | yes | yes (unchanged) | |
| Layer MS.1 Dependencies | §RD.5.118 (MS.1.5) | yes | yes | |
| Scope and ownership | §RD.5.118 | yes | yes | |
| Exact supplier contracts, new bullet | §RD.5.118 | yes | yes; "saturated" is automatic over the field `R^bd` | |
| Docile contract, new sentence | §RD.5.119 | yes | yes: `d ≥ 2`, effective ample `D_j`, `Y_j` smooth of pure dimension `d − j`, `Z ∩ Y_j` normal crossings, docile `E` | C01 |

- Source locators: 9 read against the text (TSU 2, CT11 4, OHK 1, AE 1, DAD 1).
- Library: `PowerSeries.HasGaussNorm.subring` in `TauCeti/RingTheory/PowerSeries/Bounded.lean` at Tau Ceti `f98bd9c`.
- Cross-roadmap citations: 6 rows resolved at this head. No other open revision of PadicDifferentialEquationsAndRigidCohomology (#4172, #4186, #4189, #4349, #4355) adds §RD.5.118 or §RD.5.119. `gap:dejong-disc-robba-submodules` is cited nowhere in the repository.
- Dependency check: `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The diff outside the pull request's own folders is empty.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing, so the `#check` comparison and the one-tactic probe have no instance.
- Headline theorems: the change touches none. The module docstring still names each headline as not statable.
- Downstream use: MS.1.5 (descent of the PBQ filtration to `K[[t]]₀`), 3 clauses: the filtration over `E†` → MS.1.4; descent of `E†`-subspaces → §RD.5.118; uniqueness → §RD.5.118 (`N = M ∩ P`).

Overlap check: read PadicDifferentialEquationsAndRigidCohomology (on main and at its five open revisions), KloostermanSheavesAndBesselIsocrystals and CrystallineCohomologyPartII. Nothing is shared. Roadmaps on main and open pull requests were searched for de Jong's Proposition 6.4 and Abe–Esnault's Corollary 2.4: they occur only in this roadmap and in this pull request's supplier sections.

Source independence: changed passages only. 3 passages were compared with 3 sources (OHK lines 2376–2377, CT11 lines 1171–1173, AE lines 509–514). They share no wording beyond the standard phrase "complete intersection of ample divisors". The largest share of locators is TSU, 76 of 106, as counted in the previous review; the diff moves one locator group from the removed contract to the new bullet and adds no locator. The diff adds, removes or reorders no layer, so the contents comparison stands: independent.

Research link: the roadmap proves Tsuzuki's minimal slope theorem for curves (Tsuzuki 2019), with Ohkubo's log-growth comparison (Ohkubo 2018) and D'Addezio's dagger hulls (D'Addezio 2020). These are the inputs of D'Addezio's parabolicity theorem and of Kedlaya's minimal slope conjecture. This rests on the README's Summary and Downstream consumers and on TSU §6 and DAD §4.4.

## Not verifiable

- DEJONG98 Proposition 6.4, which §RD.5.118 rests on: settled as uncertified and cited by its locator only. What was checked is how CT11 and OHK use it.
- Whether Abe–Esnault's proof of Corollary 2.4 covers singular partial intersections: their Lemma 2.3 is stated for smooth `X` and applied by induction to an ample divisor containing `C`, and the text read (pp. 10–12) does not settle it.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap's folder, rerun without the list of the other roadmap folders this pull request adds or revises, reports ten of their READMEs as outside changes. Each is one of this pull request's own roadmap folders, reviewed separately, so none is a change outside the folder, and the same check run with that list passes.

## Source issues

- **Gap** in AE at Corollary 2.4, p. 12: the source assumes the curve is in "good position" with respect to `Z` and defines the term nowhere; it should say whether transversality is required of the curve alone or of every partial intersection; affects a stated result.

## For the human reviewers

- **Not tested.** MS.1.5 now rests on §RD.5.118, which takes its statement from de Jong 1998, Proposition 6.4, alone. That source is recorded as uncertified (paywalled), and no review has read it. CT11 (proof of Lemma 5.7) and OHK (Theorem 12.7) cite it for the same statement.
