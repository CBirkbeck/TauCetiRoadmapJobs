# Review of MinimalModelProgramDictionary (pull request #6482 at d562eea)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 2 lines changed since `4bd8ed6`, one line of the Dependencies of Layer 1 whose citation of AlgebraicModuliForArithmeticGeometryPartII now carries a section sign on each id. The change is correct and touches no statement. There is one small correction (that line omits §3.2, which 1.4 uses) and no format note; the previous review left no finding open. Two questions of ownership remain for the human reviewers.

## C01 — The Dependencies line of Layer 1 for 1.3 and 1.4 omits §3.2 of the supplier, which 1.4 uses

A reader who plans the build from the layer's Dependencies would not see that 1.4 waits on the rigidity statement. The line (README line 737) reads "1.3 and 1.4 use AlgebraicModuliForArithmeticGeometryPartII Layer 1, §3.1 and §3.3", while the `*Needs:*` line of 1.4 (line 683) lists "§1.3, §1.4, §1.5, §3.1, §3.2", its text cites §3.2 for the uniqueness of the contraction of a face (line 678), and the supplier contracts say "§3.2: rigidity (1.4)". Nothing is unowned, since the `*Needs:*` line and the contracts are right; the summary line alone is short by one id. It would read "Layer 1, §3.1, §3.2 and §3.3".

## Questions for the author

- 1.3 calls the closure of Eff(X/S) "the π-pseudo-effective cone" and points to LM22 Definition 5.10, which defines π-pseudo-effectivity on the generic fibre. Is agreement meant for every Noetherian S, including S with no ample sheaf? Carried from the earlier reviews: I found neither an argument nor a separating example. The passage is unchanged.

## Previous findings

- none: the previous report, of `4bd8ed6`, was an acceptance with no finding, no small correction and no format note; its one question for the author is carried above.

## Verified sound

| target | claim tested | values computed | result |
|---|---|---|---|
| Layer 1 Dependencies, line for 1.3 and 1.4 | the supplier's Layer 1, §3.1 and §3.3 exist on main and are what 1.3 and 1.4 use | main: "Layer 1: numerical groups, cones, nefness and bigness"; "3.1 Contractions"; "3.3 Semiample invertible sheaves and the section ring". 1.3 needs §1.1, 1.5, 1.6, 1.7, 3.3; 1.4 needs §1.3, 1.4, 1.5, 3.1, 3.2 | holds, short of §3.2 (C01) |
| 1.4, contraction of an extremal face | cited by the changed line; uniqueness rests on §3.2 | main: "3.2 Rigidity: maps contracting the curves of a contraction factor through it"; two contractions of one face factor through each other, so are isomorphic | holds |
| Old and new wording of the line | same set of ids | old "Layer 1 and §§3.1, 3.3" = {Layer 1, 3.1, 3.3}; new "Layer 1, §3.1 and §3.3" = {Layer 1, 3.1, 3.3} | no change of content |

The rows for untouched statements stand as in the previous review, of `4bd8ed6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies (1.3, 1.4) | AlgebraicModuliForArithmeticGeometryPartII Layer 1 | yes, main | yes | Num(X/S), N₁ and NE(X/S), nefness, bigness, ampleness: §1.1, §1.3–§1.7 as the two `*Needs:*` lines list |
| Layer 1 Dependencies (1.3, 1.4) | AlgebraicModuliForArithmeticGeometryPartII §3.1 | yes, main | yes | contractions, for the contraction of an extremal face in 1.4 |
| Layer 1 Dependencies (1.3, 1.4) | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes, main | yes | semiample sheaves, for Nef ⊆ Mov in 1.3 |

`depcheck: 41 roadmaps, 136 edges, 0 problem(s)`

- Source locators read against the text this round: 0; the changed line cites no source, and no target of the seeded sample falls in it.
- Cross-roadmap citations of the changed line resolved: 3 (Layer 1, §3.1, §3.3 of AlgebraicModuliForArithmeticGeometryPartII, on main), and §3.2 for C01.
- `Suggested.lean` is unchanged since `a34d2ff`; it elaborates with 3 warnings, one `sorry` per theorem, and nothing else.
- The automatic checks, run again on this head, all pass; nothing outside the folder changes; no open pull request changes this roadmap or drops an id it cites.
- Title and description read against this head: no sentence contradicted; the change removes or renumbers no section and changes no supplier.
- Venues for the scope check read from the bibliographies of the cached texts: BCHM (HW23 line 1666), KOL23 and KM98 (AAB25 lines 4061–4064), HK00 (OHT22 line 1302), KOL97 (BGLM24 line 1351), ADHL (LM22 line 6009), VDB04 (DW16 line 2446).

Overlap check: read LogCalabiYauPairs, AlgebraicModuliForArithmeticGeometryPartII, MultiplierIdealsOfPairsAndPointSeparation, AlgebraicFoliations (open), AbundanceStatement (open); as in the previous review, discrepancies and klt, lc, dlt are shared: the narrower field and characteristic-zero forms are owned on main and named in Scope, the general form is owned here; the change touches none of them.

Source independence: changed passages only; 1 passage compared (a dependency line that cites no source), none shared; largest share KOL23, as in the earlier reviews; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: the vocabulary of BMP23 and HW23 (mixed and positive characteristic), LM22 (excellent and formal bases), AAB25 (Mori fans of Kulikov degenerations), KS25 (Mukai bundles on nodal Fano threefolds), DW16 and BW25 (contraction algebras), HP10 and KOL23 (ℚ-Gorenstein and KSB families); rests on the README's sources, read at their locators.

Scope: mainstream mathematics — algebraic geometry; notions stated in Kollár–Mori (Cambridge Tracts 134, CUP 1998), BCHM (J. Amer. Math. Soc. 23, 2010), Kollár (Cambridge Tracts 231, CUP 2023), Hu–Keel (Michigan Math. J. 48, 2000); venues read in bibliographies of the cached texts; no source is the pull request author's; lowest rung is Tau Ceti's Weil-divisor sheaves.

## Not verifiable

- KM98, REI83 and HL10: no legal text available; their locators are unchecked. The changed line cites none of them.
- HW23 Corollary 4.7, cited by the unchanged first sentence of 3.2, was not opened in this round.

## Source issues

- none

## For the human reviewers

- 7.3 owns slope and Gieseker stability of torsion-free sheaves on normal projective varieties; no roadmap on main or open owns them in dimension above one. Whether a dictionary of the minimal model program is their owner is yours to decide.
- AbundanceStatement (open, #545) defines discrepancies and klt for projective varieties over a field with zero boundary; 0.3–0.4 here own the general form. The two do not cite each other.
