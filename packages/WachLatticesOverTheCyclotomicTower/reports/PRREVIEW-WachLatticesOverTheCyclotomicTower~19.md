# Review of WachLatticesOverTheCyclotomicTower (pull request #3027 at ff48142)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/WachLatticesOverTheCyclotomicTower/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 18 lines changed since `61d121e` found no finding. The change repoints the citations of the filtered comparison `D_cris(V) ≅ N(V)/πN(V)` from PhiGammaModulesAndIwasawaCohomology §6.0 to its new §6.4a, which does state that comparison with the filtration `Fil^iN(V) = {x : φ(x) ∈ q^iN(V)}`; every use in 6.4 and 6.5 is covered. There is one small correction (a pointer the move left behind) and two format notes, none blocking; three facts are left for the human reviewers, as before.

## C01 — The Check of 6.4 on `ℤ_p(−1)` still sends the reader to §6.0 for the generator `πe_{−1}`, which now stands in §6.4a

In the Checks of 6.4 (line 236): "`n = πe_{−1}` (PhiGammaModulesAndIwasawaCohomology §6.0)". At this head §6.0 of that roadmap no longer mentions this vector: its Check on `V = ℚ_p(−1)` with `n = πe_{−1}`, `φ(n) = qn` moved to §6.4a with the filtered reduction, and that roadmap's own §6.4 was repointed to "§6.4a's Checks". A reader who follows the pointer finds the definition of `N(V)` but not the vector. Writing "§6.4a" there (or "§6.0, with the generator of §6.4a's Checks") would make the pointer land.

## N01 — The reference entries for Caruso–Liu and Gee–Liu–Savitt name the journal without volume and pages, unlike the other entries

In the References (lines 998–999). The Gee–Liu–Savitt entry also has no year of publication: the "2012" in it and in the label of 6.11 (line 883) is the year of the arXiv preprint.

## N02 — The Dependencies paragraph of the layer does not name §6.4a

Line 950 lists "§§0.1, 1.0, 2.2, 2.4, 2.5, 3.1, 3.4, 3.5, 3.6, 6.0, 6.1 and 6.4–6.6" of PhiGammaModulesAndIwasawaCohomology. The range covers §6.4a only by its position in that roadmap; the `*Needs:*` lines of 6.4 and 6.5 and the supplier contracts name it. Adding "6.4a" would match them.

## Previous findings

- The previous review had no findings (P1 or P2). Its format note:
- N01 — not repaired: lines 998–999 are unchanged; written again above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Filtration formula of PhiGammaModulesAndIwasawaCohomology §6.4a, as cited in 6.4 (4) and the labelling Check | `F = ℚ_p`, `V = ℚ_p(−1)`, `n = πe_{−1}` | `φ(n) = φ(π)e_{−1} = qn`: `n ∈ Fil¹`, `n ∉ Fil²` (`qn ∉ q²N`); jump `1` = the weight of `ℤ_p(−1)` in this roadmap's convention, `φ^*N̄ = X¹N̄` | holds |
| 6.4 labelling Check, `n = 2`, `φ(e) = (u_0q^{k_0}, u_1q^{k_1})e` | `(k_0, k_1) = (5, 0)` | `φ(e_0e) = u_1q^{k_1}e_1e`: jump on component 0 is `k_1 = 0`, on component 1 is `k_0 = 5`; the other labelling gives 5 and 0 | holds; agrees with route (4) |
| Supplier contract §6.0 / §6.4a split (line 968) | §6.0 and §6.4a at this head | §6.0: existence, uniqueness, tensor, dual, twist, `N(T)[1/p] = N(V)`; it defers the filtered comparison to §6.4a. §6.4a: the comparison and `Fil^i`, for `F = W(k)[1/p]`, `k` perfect | holds; finite unramified `F` covered |
| Needs order after the move | §6.4a needs §§6.0, 6.4; 6.4 here needs §§6.0, 6.4, 6.4a, 6.6 | no section cited by 6.4 or 6.5 needs a section of this roadmap; dependency check reports 0 problems | no cycle |

The rows for the untouched statements (6.4–6.11 and the four headlines) stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 statement (line 124) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | `N(V)/πN(V) ≅ D_cris(V)` |
| 6.4 route (4) (line 154) | PhiGammaModulesAndIwasawaCohomology §6.0, §6.4a | yes | yes | §6.0 the rank-one Wach module; §6.4a the filtration formula |
| 6.4 route (6) (line 175) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | the filtration recovered at the zeros of `q` |
| 6.4 route (8) (line 193) | PhiGammaModulesAndIwasawaCohomology §6.4a, §6.0 | yes | yes | weights as jumps; uniqueness stays in §6.0 |
| 6.4 `*Needs:*` (line 215) | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1, 1.0, 3.4, 6.4, 6.6, 6.4a | yes | yes | §6.4a added for (4), (6), (8), the places that use it |
| 6.4 Checks (line 232) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | filtration formula |
| 6.4 Checks (line 236) | PhiGammaModulesAndIwasawaCohomology §6.0 | yes | partly | the vector `πe_{−1}` is in §6.4a's Checks: C01 |
| 6.4 route (6) (line 176) | PadicHodgeTheory §1.5 | yes | yes | §1.5 defines `ι_n` on `B_(rig,F)^(†,r)` with `π ↦ ζ_(p^n)exp(t/p^n) − 1`, `ι_(n+1)φ = ι_n`, kernel of evaluation `φ^(n−1)(q)`; untouched by the change |
| 6.4 route (6) and sources (lines 178, 201) | PadicHodgeTheory §5.2 | yes | yes | Berger's modification of a filtered module, with its localized `Fil⁰` lattices; cited as the counterpart, not as an input |
| 6.4 `*Needs:*` (line 215) | PadicHodgeTheory §1.5 | yes | yes | the localisation maps at every level `n ≥ 1`, as used in (6) |
| 6.4 `*Needs:*` (line 215) | PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3 | yes | yes | all ten headings present: de Rham completion and `t` (3.1–3.3), crystalline carriers (5.1), invariant modules and comparison maps (6.1–6.3), comparison predicates (7.1–7.3) |
| 6.5 `*Needs:*` (line 325) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | filtered reduction |
| Scope (line 962), supplier contract (line 968) | PhiGammaModulesAndIwasawaCohomology §6.0, §6.4a | yes | yes | the split matches the two sections at this head |

- Source locators checked against the text, 2: Berger-Wach-2004 Théorème III.4.4 (line 764: the filtered isomorphism for positive `V`, deduced from the inclusion of `D_cris(V)`) and Corollaire III.4.5 (line 792: every crystalline `V`), the sources of §6.4a. The seeded sample (6.4–6.11) falls in the changed passages at the citations of 6.4 and the needs line of 6.5, checked in the table above.
- Library: `Suggested.lean` is unchanged and declares nothing; no signature to compare, no one-tactic probe to run.
- Cross-roadmap citations resolved at this head: PhiGammaModulesAndIwasawaCohomology §6.0 (line 2493) and §6.4a (line 2747) of its README; every remaining citation of §6.0 here (10 places) is for the modules, their uniqueness or their tensor and twist laws, which §6.0 keeps, except the one of C01.
- Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `lake env lean` on `Suggested.lean`: no output, exit 0.
- Record: no heading or layer of the README at the merge base is removed or renamed; the changed lines are rewritten in place.
- The pull request's text: its sentences on this folder (PhiGammaModulesAndIwasawaCohomology states the filtered comparison in §6.4a; 6.4 and 6.5 here cite §6.4a for it, and cite §§6.4–6.6 in `*Corollary of:*` lines) agree with the head.
- Overlaps: no open pull request changes this roadmap, and none drops an id it cites; the ids listed as added twice belong to other folders of the pull request and are not cited here.

Overlap check: as in the previous review (read TriangulineVarietyAndItsLocalModel, SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies and PhiGammaModulesAndIwasawaCohomology); the change touches no ownership. The filtered reduction of a Wach module: owner PhiGammaModulesAndIwasawaCohomology, now its §6.4a, cited here. Berger's comparison, the `Γ_F` action modulo `φ^{s−1}(q)` and Wach's criterion with one height bound: owner PhiGammaModulesAndIwasawaCohomology §§6.4–6.6, cited here. The criterion with labelled heights, 6.4 (8): owner this roadmap. The lattices at finite level: owner SelmerLengthBoundsAndLocalLifting, a consumer. Nothing else shared.

Source independence: changed passages only; 9 changed passages (repointed citations and one added clause each) compared with 1 source (Berger-Wach-2004, Théorème III.4.4 and Corollaire III.4.5), none shared beyond the formula of the filtration; largest share [FormalProof], 52 of about 78 locators, text not read; contents not compared, since no layer is added, removed or reordered.

Research link: 6.4–6.11 extend Wach (1996), Berger (2004) and Herr (1998) to reduced Wach lattices with weights beyond `p`, with Caruso–Liu (2009) and Gee–Liu–Savitt (2012) as nearest results on Kisin modules; they supply SelmerLengthBoundsAndLocalLifting and CongruenceModulesOfThetaLifts in Alpöge's formal proof (2026). Rests on the README and the sources read.

## Not verifiable

- The `*Method of the formal proof:*` labels and the clause "which [FormalProof] has one level at a time" describe the Lean repository [FormalProof], which is not in the sources cache; unchanged since the previous review.
- Gee–Liu–Savitt is not in the sources cache; the description of it in the label of 6.11 was not read against it. No locator is cited.

## Source issues

- none

## For the human reviewers

- Neither decision is exercised here: no section leaves this roadmap. 6.4 (6), 6.4 (8) and 6.5 (1) stay, with `*Corollary of:*` lines naming PhiGammaModulesAndIwasawaCohomology §§6.4–6.6, which do state those theorems.
- Scope: the labels mark the reductions of 6.4, and 6.8 and 6.9, as particular to the formal proof; their only source is [FormalProof], a Lean repository announced on 20 November 2026 ([Announcement]), not refereed (README lines 41, 515, 560).
- Not tested: [FormalProof] has the largest share of the locators and its text was not read, so wording was not compared against it.
