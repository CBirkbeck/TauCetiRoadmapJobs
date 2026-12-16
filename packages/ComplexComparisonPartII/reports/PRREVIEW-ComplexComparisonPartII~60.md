# Review of ComplexComparisonPartII (pull request #6636 at 6f70bdc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `36dba3e`. The one changed line is in the `*Needs:*` line of the logarithmic-lattice criterion for `RegularSingular` in C5.6: "ResolutionOfSingularitiesCharacteristicZero §6.2 (SNC compactification) and §C1.9" becomes "…§6.2 (SNC compactification); §C1.9", so that §C1.9 no longer reads as a section of the resolution roadmap. That is right: C1.9 (proper coherent GAGA, `properSchemeGagaEquivalence`) is this roadmap's own section and ResolutionOfSingularitiesCharacteristicZero has no such id; both citations resolve and state what the route uses. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide beyond the note on the regenerated goal lists.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| C5.6 logarithmic-lattice criterion (its `*Needs:*` line is the changed line): curve condition ⇔ logarithmic extension on an SNC compactification | `(O, d + a dz/z)` on `G_m ⊂ P¹`; `(O, d + dz)` on `A¹ ⊂ P¹`; `D = ∅` | First: lattice `O_{P¹}`, residues `a` at 0, `−a` at ∞, log poles; regular. Second: `w = 1/z` gives `d − dw/w²`; generator `w^k e` gives `(k/w − 1/w²)dw`, pole order 2 for every `k`; neither side holds. Third: extension is `E` itself | both directions agree on each instance | none |
| C1.9 `properSchemeGagaEquivalence` as cited by the changed line: equivalence of coherent categories on a proper finite-type complex scheme | `X = P¹` (proper); `X = A¹` (not proper) | `P¹`: `Hom(O, O(n))` has dimension `n+1` algebraically and analytically for `n ≥ 0`, 0 for `n < 0`. `A¹`: `Hom(O^an, O^an)` contains `e^z`, not algebraic, so fullness fails | properness is needed and is present: the route applies it on the proper `X`, not on `U` | none |
| monodromy normalisation in the same unit: residue `a` ↦ `exp(−2πia)` | `a = 0, 1, 1/2, 1/4` | `1, 1, −1, −i`; horizontal section of `d + a dz/z` is `z^{−a}`, continued along a positive loop: factor `exp(−2πia)` | sign agrees with the Checks | none |
| residue-strip tensor carry in the same unit | `3/4 + 3/4` | `3/2`, strip representative `1/2 ≠ 3/2` | Check true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| C5.6 (logarithmic-lattice criterion) | ResolutionOfSingularitiesCharacteristicZero §6.2 | yes, "6.2 SNC compactification"; folder not changed by this pull request | yes: for smooth quasi-projective `U` over a characteristic-zero field, a smooth projective `Ū ⊇ U` with reduced strict-SNC complement; its consumer table lists ComplexComparisonPartII | the criterion is stated on a given compactification, so quasi-projectivity in §6.2 restricts nothing stated here |
| C5.6 (logarithmic-lattice criterion) | §C1.9 (this roadmap) | yes, "C1.9 Projective and proper coherent GAGA" | yes: `properSchemeGagaEquivalence` on proper finite-type complex schemes | internal; the changed punctuation makes this reading unambiguous; ResolutionOfSingularitiesCharacteristicZero has no id C1.9 |
| C5.6 (`RegularSingular` definition; text not changed by this pull request) | CrystallineCohomology CR.1.3 (ordinary connection carrier) | yes, "CR.1.3 Differentials, connections and stratifications"; same heading on `main` and at this head, and this pull request's edit to that README lies in another section | yes: under "Modules with integrable connection and their de Rham complexes", a connection on a `B`-module for a ring map `A → B`, integrability, and the ordinary Kähler-differential case as the shared carrier over arbitrary commutative base rings | covers `ℂ → B` on affine charts of `U`; no characteristic or quasi-nilpotence restriction enters the carrier |
| C5.6 (`RegularSingular` definition; text not changed by this pull request) | CrystallineCohomology §CR.5.1, "Logarithmic differentials" | yes, "CR.5.1 Log differentials, residues and the Cartier isomorphism", whose first labelled unit is "Logarithmic differentials"; unchanged by this pull request | yes: the universal log differential module of a prelog ring map with `d` and `dlog`, its étale sheafification on log schemes and the affine-chart identification | used for the logarithmic pole of the lattice at a point at infinity of the curve; the divisorial log structure is this roadmap's `DivisorialLog` |
| C5.6 (`deligneRiemannHilbert`; text not changed by this pull request) | SchemeAndStackFoundations §1.1 (gluing along open covers) | yes, "1.1 Descent of quasi-coherent modules and of sheaves"; same heading on `main` and at this head, and this pull request's edits to that README lie in other sections | yes: `qcoh_fpqc_descent` (quasi-coherent modules are an fpqc stack) and `sheaf_stack`; its Check records that sheaves on the Zariski site glue along open covers | Zariski covers are fpqc covers, so the cover of a general `U` by quasi-projective opens is within the stated hypotheses |

- Source locators checked against the text: 0; none of the seeded targets falls in the changed passage, and the one source the passage cites (Deligne 1970) could not be read (below).
- Library declarations opened at the pin: none needed; the changed line cites no library declaration.
- Cross-roadmap citations resolved: 5 (table above: the 2 of the changed line and the 3 other supplier citations of C5.6, which the change leaves as they were), at this head; the same pair in the `*Needs:*` line of `deligneRiemannHilbert` in C5.6 already had the unambiguous form.
- Record: README at the merge base against the head: 8 layers, none removed, retitled or added; no heading and no Lean declaration removed or changed.
- Dependency check: `depcheck: 37 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds and removes no edge.
- Elaboration of `TauCetiRoadmap/ComplexComparisonPartII/Suggested.lean`: succeeds, `sorry` the only warning (4 declarations); the file is unchanged, so the one-tactic probe and the downstream-use check, which belong to a full review, were not repeated.
- Pull request text: title and description read against the head; this folder is one of the 20 roadmaps named, "use the current section identifiers for existing roadmap targets" describes its change, and "adds no roadmap targets and introduces no new mathematical statements" holds for it.
- Other open pull requests that change this roadmap (three) merge cleanly with this head; no cited id is dropped by an open pull request.

Overlap check: read ComplexKahlerGeometry, EtaleCohomologyFoundations, AbelianSchemesAndArithmeticModuli; nothing shared. ComplexKahlerGeometry owns the holomorphic Picard group and exponential sequence and hands the `c₁` identification to C5.4 here; EtaleCohomologyFoundations names this roadmap as owner of Betti and analytic comparison; AbelianSchemesAndArithmeticModuli consumes C1.9 and C3.2 and restates neither.

Source independence: changed passages only: 1 passage (a `*Needs:*` line, a list of section ids with no prose of a source) compared with 0 sources, none shared; largest share not recounted for a one-line change, Deligne 1970 being the source of C5.6 (22 mentions in the README) and unreadable here; contents not compared, since the diff adds, removes and reorders no layer.

Research link: The roadmap builds complex analytification, coherent GAGA (Serre 1956; SGA 1, Exposé XII), Deligne's 1970 Riemann–Hilbert correspondence for regular singular connections, and Artin's étale–Betti comparison (SGA 4, XI and XVI); Caraiani–Scholze (2017, §2.3) use the Riemann–Hilbert step on Shimura varieties. Rests on the README's summary, C5.6 and references.

## Not verifiable

- Deligne, *Équations différentielles à points singuliers réguliers* (1970), II.4.1–4.6 and II.5.1–5.9, the locators of the paragraph whose `*Needs:*` line changed: the roadmap's manifest does not record the text and no legal copy was found (the author's publication page was tried). The change does not touch these locators.

Automatic checks set aside as false positives: the check that a pull request changes nothing beyond its roadmap folders named `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; these are lists generated from the READMEs, their change mentions no section of ComplexComparisonPartII, and the description states that they were regenerated.

## Source issues

- none

## For the human reviewers

- Scope of the change: besides its 20 roadmap folders the pull request commits three generated lists under `goals/`; none of their changed lines concerns ComplexComparisonPartII, and `main` regenerates them itself after a merge.
