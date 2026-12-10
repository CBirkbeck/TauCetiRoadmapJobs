# Review of PurityForFlatCohomology (pull request #2272 at 78fa45e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `cf0d268`. The four changed lines rename the later consumer from SchemeAndStackFoundationsPartII to FlatCohomologyOfHenselianAndCompleteRings in Scope and ownership and in Downstream consumers; every section they name (§§0.2–0.3, 2.1, Layer 3, §7.10) was checked against what that roadmap cites and assumes at this head, and §§2.1, 3.1 and 3.3 against CS24 at their locators. Accepted, with no finding: two small corrections (one parenthetical names the wrong part of the consumer; one degree bound in untouched text is too weak for the step it supports) and two format notes, none blocking. One fact is left for the human reviewers.

## C01 — §7.10 is not the consumer's "Layer 1 Brauer comparison": its Layer 1 uses the affine comparison of HeightsRationalPointsAndObstructions §2.6c, and §7.10 is cited only in its Conventions and its Scope.

A reader who follows the second bullet of "Owned here and to be imported by later roadmaps" in Scope and ownership, "to be imported by FlatCohomologyOfHenselianAndCompleteRings (its Layer 1 Brauer comparison)" (line 244), finds no use of §7.10 in that roadmap's Layer 1. Its Layer 1 Dependencies cite HeightsRationalPointsAndObstructions §2.6c `Brauer.affine_comparison` for the Brauer comparison; §7.10 appears in its Conventions on the three Brauer objects (for a scheme with an ample invertible sheaf) and in its Scope and ownership. The import is real, so the bullet stands; only the parenthetical is wrong. "(the comparison its Conventions use for schemes with an ample invertible sheaf)" would be accurate.

## C02 — Untouched text: README §3.3, route (line 1493): the bound "`≤ 1`, resp. `≤ 0`" on `RHom_R(e^*L_{G/R}, M[1])` is weaker than what the stated ranges need, and its order does not match the clause before it.

The route derives the ranges of Corollaries 5.2.9 and 5.2.10 from where this complex lives. For connective `M` it lies in cohomological degrees `≤ −1` when `G` is smooth (`e^*L` projective in degree `0`) and `≤ 0` when `G` is finite locally free (amplitude `[−1, 0]`); for a discrete square-zero ideal this gives exactly surjectivity from `i ≥ 0`, resp. `i ≥ 1`, and bijectivity from `i ≥ 1`, resp. `i ≥ 2`, as stated (CS24 proof of Corollary 5.2.10, p. 57, which uses amplitude `[0, 0]`, resp. `[−1, 0]`). With "`≤ 1`" for the smooth case the long exact sequence gives nothing in degrees `0` and `1`. The sentence preceding it lists the general case first and the smooth case second, so the matching text is "lives in degrees `≤ 0`, resp. `≤ −1` for smooth `G`". No stated result changes.

## N01 — "later in the merge order" (Scope and ownership, line 234) is process vocabulary in a sentence this change rewrites; "FlatCohomologyOfHenselianAndCompleteRings takes statements of this roadmap" says the same.

## N02 — Untouched text: README Convention 3 (line 265) writes `localFppfCohomology` in code font, while §0.2 gives it in italics as a proposed name and `Suggested.lean` does not declare it; italics in both places would mark it as a proposal.

## Previous findings

The previous review read this same head and had no finding. Its remarks:

- C01 (the parenthetical "its Layer 1 Brauer comparison", line 244): not repaired; raised again as C01.
- C02 (the description did not say that the pull request also revises this roadmap): repaired. The description now has the paragraph "It also revises two roadmaps on main … In PurityForFlatCohomology four lines change: the consumer named in the 'Owned here and to be imported by later roadmaps' paragraph of Scope and ownership and in its two bullets, and the entry under Downstream consumers", which is what the head shows, and its validation line names both READMEs changed outside the new folder.
- N01 ("later in the merge order"): not repaired; raised again as N01.
- N02 (`localFppfCohomology` in code font, untouched text): not repaired; raised again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Changed claim: the consumer imports Layer 3 | its *Needs:* lines and its contract for this roadmap | cites §3.2, §3.3, §3.5, §3.6 in *Needs:* lines; contract states §§3.2–3.6; ranges for §3.3 identical to §3.3 here | holds |
| §2.1 key formula and `H^{≥2} = 0` (sampled; changed text cites it) | `ℤ/p` over `𝔽_p`, `𝔽̄_p`; `μ_{p^n}`; imperfect `𝔽_p(s)` | `H^0, H^1, H^2 = 𝔽_p, 𝔽_p, 0` and `𝔽_p, 0, 0`; `V^n = p^n φ^{-n} = 0` on `W_n`, so `RΓ = 0`; `Br(𝔽_p(s))[p] ≠ 0` | sound; CS24 Theorem 4.1.8 (4.1.8.2) p. 38, Corollary 4.1.9 pp. 38–39 |
| §3.1 deformation sequence (sampled) | `𝔾_m`, `J² = 0`; `𝔽_2[ε]/(ε³)`, `J = (ε)` | `1 + x ↦ x` additive since `xy = 0`; `(1+ε)² = 1 + ε² ≠ 1` while `2ε = 0` | sound; CS24 proof of Lemma 4.1.11, p. 39, citing Čes15 Lemma B.14 |
| §3.3 nilpotent invariance (sampled; changed text cites it) | `α_p`, `𝔽_p[ε]/(ε²)`; `μ_p`, `ℤ/p²`; smooth and finite locally free amplitude | `H^0 = 𝔽_p ε`, `H^1 = R/R^p = 𝔽_p ε` onto `0, 0`; `μ_p(ℤ/p²) = ℤ/p` onto `1`; complex in degrees `≤ −1`, resp. `≤ 0` | statement sound, CS24 Corollaries 5.2.9, 5.2.10 p. 57, §5.1.11 p. 52; route bound misprinted: C02 |
| §0.3 continuity (changed text cites it) | consumer's contract against §0.3 | qcqs, affine transitions, finitely presented `G` over `X_0`, quasi-compact complement of `Z_0`: same on both sides | holds |
| §3.5 excision (changed text cites it) | consumer's contract against §3.5; `ℤ/p² → 𝔽_p` | three equivalent conditions and Noetherian-local completion as here; `π_1(𝔽_p ⊗^L_{ℤ/p²} 𝔽_p) = 𝔽_p ≠ 0`, condition fails | holds; CS24 Lemma 5.4.3, Theorem 5.4.4 p. 67, Corollary 5.4.5 p. 68 as cited |
| §7.10 and C01 | `X = Spec R`; consumer Layer 1 Dependencies and Conventions | `𝒪` ample on affine `X`, both owners give `Br(R) ≅ H²(R, 𝔾_m)_tors`; Layer 1 cites HeightsRationalPointsAndObstructions §2.6c, Conventions cite §7.10 | import real, place named wrong: C01 |

- Source locators checked against the text: 6 (CS24 lines 1567, 1589, 1605–1619, 2149, 2366, 2378); the printed page numbers (38, 39, 52, 57) agree with the page markers of this file. Sampled targets outside the changed and affected passages (§§1.7, 4.1, 5.4, 5.10, 6.1, 6.3, 7.12a, 7.12d, 8.5, 8.8, 8.9, 8.15) were not reopened: the change does not touch or affect them.
- Cross-roadmap citations resolved: FlatCohomologyOfHenselianAndCompleteRings at this head (Conventions; *Needs:* lines of §§1.3, 1.5, 1.6, 2.5, 3.2; Layer 1 and 2 Dependencies; Scope and ownership; its contract for this roadmap); SchemeAndStackFoundations §2.9a and its sentence giving supports to §0.2 here; PerfectoidQuotientsPartII Downstream consumers; LocalPurity's line on what this roadmap consumes. SchemeAndStackFoundationsPartII is named nowhere under `TauCetiRoadmap/` at this head.
- Record: 9 layers at the merge base, 9 at the head; no heading, item or Lean declaration removed, retitled or added.
- Changes outside the three folders the pull request owns: none (the diff against the merge base is empty there).
- Elaboration: `lake env lean` on `TauCetiRoadmap/PurityForFlatCohomology/Suggested.lean` gives 15 `sorry` warnings and nothing else. The file is unchanged since the merge base, so the 25 elaborated types and the padding probe of the review at the merge stand.
- Automatic checks: all passed on this head. Dependency check, rerun: `depcheck: 31 roadmaps, 154 edges, 0 problem(s)`, no UPWARD or CYCLE line. The merge order has this roadmap at line 237 and the consumer at line 280, so the consumer is later, as the changed sentence says.
- Downstream use: the change touches no headline, definition or supplier; the headlines and `Suggested.lean` are unchanged and the earlier check stands.
- Description read against the head: the paragraph on this roadmap (four lines, Scope and ownership and Downstream consumers, no layer, target or declaration changed) agrees with the diff.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings (this pull request), LocalPurity, SchemeAndStackFoundations and PerfectoidQuotientsPartII (main); §§0.2–0.3, 2.1, 3.2–3.6 and 7.10 are owned here and the consumer's Scope says so; fppf cohomology with supports as an object is SchemeAndStackFoundations §2.9a, which hands excision and the comparison with étale supports to §0.2 here; the affine Brauer comparison is HeightsRationalPointsAndObstructions §2.6c, §7.10 being the wider form; CS24 §§5.6–5.7 are the consumer's and are not planned here. The open revisions of SchemeAndStackFoundations were not given as files; none changes this roadmap or drops an id it cites.

Source independence: changed passages only. The 4 changed lines name roadmaps and sections and carry no source wording or locator, so 0 passages are shared with any source; the 3 sampled passages read beside CS24 (§§2.1, 3.1, 3.3) share only formulas and hypothesis lists. Largest share of locators: CS24, 133 bracketed citations against 33 for C19. The change adds, removes or reorders no layer, so the contents were not compared again.

Research link: The headlines are the theorems of Česnavičius–Scholze, *Purity for flat cohomology* (2024), which settle Gabber's conjectures on local Picard and Brauer groups, and of Česnavičius, *Purity for the Brauer group* (2019). Rests on the README's Summary and References, with statements read in CS24.

## Not verifiable

- Sources outside the changed and affected passages were not reopened; those cited by locator without text ([Aus62], [Avr77], [Gab04b], [MB85], [Bou78], [BH], [DF84], [Gro68], SGA 3, SGA 4, SGA 5) stand as at the merge.
- [Čes15] Lemma B.14 was read only through its use in CS24's proof of Lemma 4.1.11, as §3.1 cites it.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- The pull request, titled as a new roadmap, also edits this roadmap on main (README lines 234–244 and 3312, the consumer's name only); its description now says so.
