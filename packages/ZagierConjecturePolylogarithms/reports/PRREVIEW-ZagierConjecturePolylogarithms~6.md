# Review of ZagierConjecturePolylogarithms (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** An incremental re-review of 41 changed lines since `0bcebc6`: one README sentence (the PeriodsAndSpecialValues entry of Scope and ownership) and the generated progress files brought in by merging `main`. The previous review had no finding; two of its three small corrections are repaired (the scope entry now names the two contracts that remain, and the description now states this roadmap's change), and the supplier section PS.9.24, whose text changed since, still states every clause this roadmap cites. Accepted with no finding and two small corrections, both on text this pull request did not write, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: the README summary (line 3) says the roadmap follows its source's proof

The sentence "This roadmap, part II of the polylogarithm roadmaps, follows their proof" describes the roadmap as following a source, which a roadmap does not say of itself; the layers are its own and their order is forced by the dependencies. It could read "This roadmap, part II of the polylogarithm roadmaps, builds what that case needs." The sentence is on `main` and this pull request is not asked to change it.

## C02 — Four supplier contracts inherited from `main` remain declared

The README still carries, as on `main`, four statements its suppliers are asked for: on Polylogarithms, closure of the trilogarithm relations under one-parameter specialization (§3.1 entry, line 1125) and the acyclicity and comparison map for decorated flags of every length (§3.4 entry, line 1128); on PeriodsAndSpecialValues, the Hodge realization of `MT(F)` under an embedding (line 1157) and the motivic path torsors of `ℙ¹∖S` over a number field (line 1159). The description says the two PeriodsAndSpecialValues contracts stay declared. Each would be closed the way mixed-tate-number-fields was: state it in the supplier as a new section at the end of its layer (Polylogarithms Layer 3; PeriodsAndSpecialValues Layer PS.9, after PS.9.24) and cite that section here. Not blocking.

## Previous findings

The previous report (head `0bcebc6`) had no finding (no R01); its three small corrections stand as follows.

- C01 (description silent on this roadmap, title filed under automorphic forms) — repaired: the title ends "… roadmaps and their neighbours", and the description has a paragraph "In ZagierConjecturePolylogarithms, gap mixed-tate-number-fields … becomes a citation of that roadmap's new §PS.9.24".
- C02 (scope entry read as if `MT(F)` were still a contract) — repaired: line 1096 now ends "with the Hodge realization of `MT(F)` and the path torsors of `ℙ¹∖S` over a number field stated as its contracts below".
- C03 (summary says the roadmap follows the source's proof) — not repaired: "This roadmap, part II of the polylogarithm roadmaps, follows their proof." Written again as C01 above.

## Verified sound

| Target | Instances tried | Values computed (README side / check side) | Result | Change |
|---|---|---|---|---|
| Scope entry, line 1096 (the changed sentence) | the contracts stated at lines 1157 and 1159 against PS.9.24 at this head | two left: Hodge realization of `MT(F)`, path torsors of `ℙ¹∖S`; PS.9.24 states neither, and states `MT(F)`, `G_F`, `Ext¹`, `Ext²` | holds | none |
| PS.9.24 Beilinson–Soulé range (proof paragraph reworded since `0bcebc6`) | (i,n) = (0,1), (−1,0), (−1,1), (−2,0), (0,0) | degrees 2, 1, 3, 2: even ≥ 2 gives 0; `K₁` weight 1 ≠ 0; `K₃` weight 2 ≠ 1; (0,0): `K₀⊗ℚ = ℚ`, weight 0 | holds | none |
| PS.9.24 `Ext¹` as cited in §3.8 | F = ℚ, ℚ(i); n = 0, 2, 3 | ℚ: 0, 0, 1; ℚ(i): 0, 1, 1 (Borel ranks r₂, r₁+r₂); n = 0 from `K₋₁ = 0` | holds | none |
| Contract at line 1157: projection `ℂ/(2πi)ⁿℚ → ℝ(n−1)` well defined | n = 1, 2, 3 | `(2πi)ⁿ` = 2πi, −4π², −8π³i; `ℝ(n−1)` = ℝ, iℝ, ℝ; the lattice lies in the complementary line each time | holds | none |
| Contract at line 1159: Lie algebra free on the `X_s` modulo their sum | S of size 2, 3 | rank 1 (abelian, `𝔾_m`); free on 2 generators (`ℙ¹∖{0,1,∞}`, as PS.9.10) | holds | none |

The rows of the previous review for untouched statements (§§3.8, 3.11, 3.13, 6.3, `zagier_four_exists`, `zagier_four_everyFamily`) stand as in the previous review, of `0bcebc6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, PeriodsAndSpecialValues entry | PeriodsAndSpecialValues PS.3.0 | yes, at this head | yes | number-field Tate-Hom and Adams comparison |
| same | PeriodsAndSpecialValues PS.9.3 | yes | yes | tangential regularization |
| same | PeriodsAndSpecialValues PS.9.8–PS.9.9 | yes | yes | over ℤ; the number-field Hodge realization is the declared contract |
| same | PeriodsAndSpecialValues PS.9.10 | yes | yes | three-punctured line; arbitrary punctures are the declared contract |
| same | PeriodsAndSpecialValues PS.9.24 | yes (added by this pull request; `main` has none) | yes | all four clauses of the supplier line at 1155 |

- Changed lines read: README 1 line (2 with its removal); `PROGRESS.md` and `STATUS.md` (39 lines) are the generated progress files of `main`, identical to `main`'s; the folder's change against `main` is the same 18 README lines as at the previous head.
- Source locators checked, changed passages: none (the changed sentence carries no locator). Seeded sample: none of the fifteen sampled targets lies in changed or affected text; not reopened.
- Cross-roadmap citations resolved: 5 (table above), in PeriodsAndSpecialValues at this head; the changes to Polylogarithms (new §2.6, wording in §§3.1–3.7, 5.x) and BorelRegulators (Layer 3 *Needs:* lines) since `0bcebc6` remove or renumber no section this roadmap cites.
- Lean: `Suggested.lean` unchanged since `0bcebc6`; elaboration gives only the two `sorry` warnings (lines 133, 144).
- Automatic checks: all passed. Dependency check: `depcheck: 38 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside `TauCetiRoadmap/` changes.
- Layers at the merge base against this head: 6 layers, none removed or retitled; no heading or Lean declaration removed.
- Overlaps: the one other open pull request that changes this folder (a metadata change marking core roadmaps) merges cleanly with this head; no cited id is dropped by an open pull request. The ids listed as added twice concern other folders of this pull request, not this roadmap's citations.
- Pull request text: the title and the paragraph on this roadmap agree with the head (PS.9.24 is named in §§3.8, 3.11, 3.13, 6.3, the Layer 3 and Layer 6 dependencies, the scope list and the supplier contract).

Overlap check: read Polylogarithms, PolylogarithmFunctions, BorelRegulators (main); the object the change concerns, `MT(F)` over a number field with its `Ext` groups, is stated by none of them and only by PeriodsAndSpecialValues PS.9.24 (this pull request): owner PeriodsAndSpecialValues.

Source independence: changed passages only; 1 passage compared (the scope sentence), which paraphrases no source and carries no locator, none shared; largest share GR; contents not compared, since no layer is added, removed or reordered.

Research link: The headlines are Goncharov–Rudenko's theorem on Zagier's conjecture for ζ_F(4) (GR, 2018); §3.8's identification of the primitive part of the motivic Lie coalgebra of a number field with `K_{2n−1}(F)⊗ℚ` is the framework of Goncharov's Hodge correlators (G08 §1.3, 2008). Rests on the README summary, GR and G08.

## Not verifiable

- The numbering of the published version of GR against the arXiv version whose pages the README cites: no open published copy was read.

## Source issues

- **Misprint** in G08 at §1.3, p. 7: the source says the rank of `K_{2n−1}(F)` is r₁+r₂ for every odd n, in a sentence that also mentions `K₁`; it should restrict to n ≥ 2, since `K₁(F) = F*` has infinite rank; affects nothing.

## For the human reviewers

- none
