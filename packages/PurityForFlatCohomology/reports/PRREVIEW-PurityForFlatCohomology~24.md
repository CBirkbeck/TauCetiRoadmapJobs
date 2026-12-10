# Review of PurityForFlatCohomology (pull request #2272 at 78fa45e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `cf0d268`. The four lines rename the later consumer from SchemeAndStackFoundationsPartII to FlatCohomologyOfHenselianAndCompleteRings in Scope and ownership and in Downstream consumers. Each section they name (§§0.2–0.3, 2.1, Layer 3, §7.10) was checked against what that roadmap cites at this head, and §§3.2 and 3.5 against CS24 at their locators. Accepted, with no finding: there are two small corrections (one parenthetical names the wrong part of the consumer, and the pull request's description does not say that it edits this roadmap) and two format notes, none blocking. Two facts are left for the human reviewers.

## C01 — §7.10 is not the consumer's "Layer 1 Brauer comparison": its Layer 1 uses the affine comparison of HeightsRationalPointsAndObstructions §2.6c, and it cites §7.10 only in its Conventions.

A reader who follows the pointer in the second bullet of Scope and ownership, "to be imported by FlatCohomologyOfHenselianAndCompleteRings (its Layer 1 Brauer comparison)" (line 244), finds no use of §7.10 in that roadmap's Layer 1. Its §1.2 (H² invariance over a henselian pair) needs only Gabber's affine comparison, and its *Needs:* line cites HeightsRationalPointsAndObstructions §2.6c `Brauer.affine_comparison` for it (FlatCohomologyOfHenselianAndCompleteRings README, §1.2 and Scope and ownership). §7.10 appears once in that README, in its Conventions on the three Brauer objects, for schemes with an ample invertible sheaf. That roadmap does import §7.10, so the bullet stands. Only the parenthetical is wrong: "(the comparison its Conventions use for schemes with an ample invertible sheaf)" would be accurate.

## C02 — The description does not say that the pull request also revises PurityForFlatCohomology on main, and its closing validation line, which says that no path outside the new folder changes, does not hold for this head.

The description lists only the new folder ("Roadmap folder `TauCetiRoadmap/FlatCohomologyOfHenselianAndCompleteRings` (README, `Suggested.lean`, `metadata.toml`)"). This head also changes four lines of this README and one line of the README of PerfectoidQuotientsPartII. Someone approving the pull request would not learn from the description that it edits two accepted roadmaps. A sentence such as the following would fix this: "It also renames the consumer SchemeAndStackFoundationsPartII to FlatCohomologyOfHenselianAndCompleteRings in two roadmaps on main: PurityForFlatCohomology (Scope and ownership and Downstream consumers, four lines) and PerfectoidQuotientsPartII (Downstream consumers, one line)." The last clause of the validation line would then say that the only paths changed outside the new folder are those two READMEs.

## N01 — "later in the merge order" (Scope and ownership, line 234) is still process vocabulary in the sentence this change rewrites; "FlatCohomologyOfHenselianAndCompleteRings takes statements of this roadmap" says the same.

## N02 — Untouched text: README Convention 3, line 265, writes `localFppfCohomology` in code font, while §0.2 (line 926) gives it in italics as a proposed name and `Suggested.lean` does not declare it; italics in both places would mark it as a proposal.

## Previous findings

The previous review (of pull request 1840 at `261d3fe`, since merged to main) had no finding. Its three remarks:

- C01 (the locator "[CS24] §1.4 and Lemma 7.1.1, p. 86" attached to the derived-functor description of `H^i_Z(X, −)`): repaired on main before this pull request branched. The bullet "The complex" of §0.2 (lines 915–923) now carries no locator, and its route proves the claim.
- N01 (`localFppfCohomology` in code font in Convention 3): not repaired. It is in untouched text, so it is raised again as N02 under "Untouched text".
- N02 ("later in the merge order"): not repaired. The changed sentence keeps it, so it is raised again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Changed claim: the consumer imports Layer 3 (§§3.2–3.6) | its *Needs:* lines and its contract for this roadmap | §3.2 ×7, §3.3 ×8, §3.4 ×2, §3.5 ×7, §3.6 ×5 citations; contract §3.3 ranges: smooth bijective `i ≥ 0`, finite locally free `i ≥ 1`, as in §3.3 here | holds |
| §3.5 excision along finitely generated ideals (sampled) | identity; `I = π_0 A`; `ℤ_(p)`, `μ_p`; `ℤ_(p) → ℚ` | trivial; both `0`; `H²_𝔪 = K^×/(R^× K^{×p}) = ℤ/p` on both sides; residue `𝔽_p` against `0`, so condition fails, `ℤ/p ≠ 0` | sound; CS24 Lemma 5.4.3 and Theorem 5.4.4 p. 67, Corollary 5.4.5 p. 68 |
| §3.2 supports for animated rings (sampled) | `A = k ⊕ k[1]`, `𝔾_a`, `Z = ∅`; discrete `A` | `fib(id) = 0` against classical `fib(A → k) = k[1]`; agrees with §0.2 | sound; CS24 Proposition 5.2.4 p. 54, §5.2.5 p. 55, Theorem 5.2.6 p. 56 |
| §2.1 vanishing `H^{≥2}` over perfect `𝔽_p`-algebras (changed text cites it) | `𝔽_p`, `μ_p`; imperfect `𝔽_p(s)` | `Br(𝔽_p)[p] = 0`; `Br(𝔽_p(s))[p] ≠ 0` shows perfectness is needed | consumer's scope states the same hypotheses |
| §0.3 continuity (changed text cites it) | consumer contract against §0.3 | qcqs, affine transitions, finitely presented `G` over `X_0`, quasi-compact complement: same on both sides | holds |
| §7.10 and C01 | `X = Spec R`; consumer §1.2 | `𝒪` ample on quasi-affine `X`, so `Br(R) ≅ H²(R, 𝔾_m)_tors` from either source; §1.2 *Needs:* cites HeightsRationalPointsAndObstructions §2.6c, not §7.10 | import real, place named wrong: C01 |

- Source locators checked against the text: 7 (CS24 lines 2256, 2279, 2318, 2800, 2816, 2832, and 207 for Theorem 1.2.1 on p. 6). Printed page numbers agree with the page markers in this file.
- Cross-roadmap citations resolved: FlatCohomologyOfHenselianAndCompleteRings at this head (Conventions; §§1.2, 1.3–1.6, 2.2–2.6, 3.2 *Needs:* lines; Scope and ownership; its contract for this roadmap); SchemeAndStackFoundations §2.9a, now on main. SchemeAndStackFoundationsPartII is named nowhere on main or at this head after the change, apart from the line of PerfectoidQuotientsPartII that the same pull request renames.
- Changes outside the three folders the pull request owns: none.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PurityForFlatCohomology/Suggested.lean` gives 15 `sorry` warnings and nothing else. The Lean file is unchanged since the merge base, so the earlier comparison of the 25 elaborated types and the one-tactic probe stand.
- Automatic checks: all passed in the worker's run on this head. My rerun of the full gate stopped at a GitHub rate limit before it reported. The dependency check, run locally, printed `depcheck: 33 roadmaps, 162 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The merge order lists this roadmap at line 237 and FlatCohomologyOfHenselianAndCompleteRings at line 280, so the consumer is later.
- Downstream use: the change touches no headline. The headlines and `Suggested.lean` are unchanged, and the earlier check stands.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings (this pull request), PerfectoidQuotientsPartII (main, the one line this pull request changes), SchemeAndStackFoundations (main, §2.9a) and LocalPurity (main, its section on what this roadmap consumes). The supports, nilpotent invariance, `p`-adic consequences, finite-ideal excision and fpqc hyperdescent for animated rings (§§3.2–3.6), §§0.2–0.3, §2.1 and §7.10 are owned here, and the consumer says so in its Scope and ownership. It owns CS24 §§5.6–5.7, which this README does not plan (its only reference there is the limit formalism used in the proof of Corollary 5.6.9). The affine Brauer comparison is owned by HeightsRationalPointsAndObstructions §2.6c, and §7.10 here is the wider, kept form, as the README on main already says.

Source independence: changed passages only. The 4 changed lines (Scope and ownership, lines 234–244; Downstream consumers, line 3312) name roadmaps and sections and carry no source wording or locator, so 0 passages are shared with any source. The largest share of locators is CS24's, 133 bracketed citations against 33 for C19, the next largest. The change adds, removes or reorders no layer, so the contents were not compared again: independent, as found when the roadmap merged.

Research link: The headlines are the theorems of Česnavičius–Scholze, *Purity for flat cohomology* (Ann. of Math. 2024), which settle Gabber's conjectures on local Picard and Brauer groups, and of Česnavičius, *Purity for the Brauer group* (Duke 2019). This rests on the README's Summary and References, with the statements read in CS24 and C19.

## Not verifiable

- Sources outside the changed passages were not reopened. The list from the review at the merge ([Aus62], [Avr77], [Gab04b], [MB85], [Bou78], [BH], [DF84], [Gro68], SGA 3, SGA 4, cited by locator without text) stands.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- This pull request, titled as a new roadmap, also edits two roadmaps on main (PurityForFlatCohomology README lines 234–244 and 3312; PerfectoidQuotientsPartII, one line) to rename their consumer.
- The merge-order file lists EtaleDualityAndPerverseSheavesPartII (on main, a supplier of §1.6 here) after this roadmap, as noted in the review at the merge.
