# Review of ZagierConjecturePolylogarithms (pull request #4856 at 0bcebc6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `6efc72c`. The change replaces the declared contract mixed-tate-number-fields by citations of PeriodsAndSpecialValues PS.9.24, a section this pull request adds; at this head PS.9.24 states every clause the contract asked for (`MT(F)` neutral Tannakian with its graded fibre functor, `G_F = 𝔾_m ⋉ U_F`, `Ext¹(ℚ(0),ℚ(n)) ≅ K_{2n−1}(F)⊗ℚ` for `n ≥ 1`, `Ext² = 0`), and the nine rewritten passages name exactly the two contracts that remain. The folder is the same as at the head the previous review read, which had no finding; the dependency check and the elaboration are clean. Accepted with no finding and three small corrections (one on the pull request's description, one on untouched text), none blocking; nothing is left for a human to decide.

## C01 — The description does not say that this roadmap's contract mixed-tate-number-fields is closed, and its title files the batch under automorphic forms

A reader looking for this roadmap's change in the pull request's text does not find it. The title and the opening sentence ("closes 53 of these declarations in the automorphic forms and representations roadmaps") do not cover a polylogarithm roadmap, and the description never names ZagierConjecturePolylogarithms; only the table of new units mentions PeriodsAndSpecialValues §PS.9.24. A line such as the following would make it right: "ZagierConjecturePolylogarithms: gap mixed-tate-number-fields becomes a citation of PeriodsAndSpecialValues PS.9.24 (§§3.8, 3.11, 6.3, the Layer 3 and Layer 6 dependencies, scope and supplier contracts); mixed-tate-hodge-realization and punctured-line-path-torsors stay declared." The title could say "… of the automorphic forms and representations roadmaps and their neighbours", or similar.

## C02 — In Scope and ownership the PeriodsAndSpecialValues entry still reads as if the number-field category were a contract

The entry (line 1096) now lists "PS.9.24 (mixed Tate motives over a number field and their extension groups)" and continues "with the extensions to number fields and arbitrary punctures stated as its contracts below". Read after PS.9.24, that suggests `MT(F)` itself is still partly a contract. The two contracts left are the Hodge realization of `MT(F)` under an embedding and the path torsors of `ℙ¹∖S` over a number field; the clause could read "with the Hodge realization of `MT(F)` and the path torsors of `ℙ¹∖S` over a number field stated as its contracts below".

## C03 — Untouched text: README summary (line 3) says the roadmap follows its source's proof

The sentence "This roadmap, part II of the polylogarithm roadmaps, follows their proof" describes the roadmap as following a source, which a roadmap does not say of itself; the layers are its own and their order is forced by the dependencies. A separate pull request could write, for example, "This roadmap, part II of the polylogarithm roadmaps, builds what that case needs." This pull request did not write the sentence and is not asked to change it.

## Verified sound

| Target | Instances tried | Values computed (README side / check side) | Result | Change |
|---|---|---|---|---|
| §3.8: kernel of cobracket = `Ext¹` = `K_{2n−1}(F)⊗ℚ` via PS.9.24 | F = ℚ, ℚ(i), ℚ(√2); n = 2, 3, 4; n = 0 | Borel ranks: ℚ 0,1,0; ℚ(i) 1,1,1; ℚ(√2) 0,2,0; PS.9.24 Checks give the same; n = 0: `K_{−1}` = 0 both sides | holds | none |
| §3.8: period on primitives vs regulator | weight 3 over ℚ | `−ζ(3)/4 = −0.3005142 ≠ 0`, consistent with a nonzero rational multiple on rank-one `K₅(ℚ)⊗ℚ` | holds | none |
| Supplier line PS.9.24 (`Ext²` vanishing) | `Hom(ℚ(a),ℚ(b)[2])`, b−a = 1, 2, 3 | weight-(b−a) part of `K₀, K₂, K₄ ⊗ℚ`: 0, 0, 0; unweighted `K₀⊗ℚ = ℚ` would give ℚ (PS.9.24's Check excludes it) | holds | none |
| §3.11 (only *Needs:* changed) | hypotheses against GR Theorem 2.6, Lemma 2.8 | README ℓ ≥ 3, a ≠ b; source m > 2, a ≠ b; Lemma 2.8 needs some xᵢ ≠ a, as README | holds | none |
| §3.13 route (cites `Ext¹_{MT(ℚ)}`) | F = ℚ, m = 2, 3, 4 | ranks by PS.9.24: 0, 1, 0; README: `K₃(ℚ)⊗ℚ = K₇(ℚ)⊗ℚ = 0`, weight three fixed by `S₃(1)` | holds | none |
| §6.3 periods of every cycle | ℚ(i), `[i]`; F = ℚ | `L₄(i) = β(4) = 0.9889446`; Borel line `π³·2π⁻⁷ζ_{ℚ(i)}(4) = 0.02197655 = β(4)/45`; ℚ: `K₇(ℚ)⊗ℚ = 0`, r₂ = 0, empty vector | holds | none |
| `zagier_four_exists` | ℚ(i) with `[i]`; ℚ | `π⁴β(4)/2 = 48.166095 = 45·ζ_{ℚ(i)}(4)`, `ζ_{ℚ(i)}(4) = 1.0703577`; ℚ: `π⁴ = 97.409091 = 90ζ(4)` | holds | none |
| `zagier_four_everyFamily` | ℚ(i): c = 0, `[i]` | determinants 0, 48.166095; q = 0, 45 | holds | none |
| C02 (Scope, line 1096) | entry against the contracts stated at lines 1157, 1159 | contracts left: Hodge realization of `MT(F)`, path torsors of `ℙ¹∖S`; `MT(F)` itself is PS.9.24 | unclear | C02 |

- Previous review (head 34bb553): no finding; its three small corrections are unrepaired at this head (C01–C03 above, the folder being byte-identical between the two heads).
- Source locators checked against the texts, changed passages: 12. GR Theorem 1.13 with (40)–(41), pp. 15–16 (GR lines 660–671); §1.2 item 5 (617); (62), Theorem 2.2, p. 27 (1157, 1196); (66), p. 28 (1217); (67)–(68), p. 29 (1251, 1272); Theorem 2.6 with (70)–(72), p. 32 (1390–1416); Lemmas 2.7–2.8 with (73), p. 33 (1438–1447); §1.5 item 2.1 (1078); (191)–(192), pp. 77–78 (3595, 3608); G08 §1.3, pp. 7–8 (G08 lines 294–302). All agree; printed page numbers equal the page markers in both files.
- Seeded sample: §3.8 is the only sampled target in changed or affected text (its locators are among the 12); the other fourteen lie in untouched, unaffected text and were not reopened.
- Cross-roadmap citations resolved: PeriodsAndSpecialValues PS.9.24 at this head (README line 2344) with all four clauses; BorelRegulators §§1.1, 2.2–2.3, 5.3–5.4, 6.0a, 6.2, 6.3 headings present at this head (its 6 lines changed since the previous head touch only Layer 3 *Needs:* lines). On main PeriodsAndSpecialValues stops at PS.9.23; no other open head defines a PS.9.24.
- Lean: `Suggested.lean` unchanged; elaboration gives only the two `sorry` warnings (lines 133, 144). Signatures were compared with the README headlines by the previous review on the identical file.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside `TauCetiRoadmap/` changes.
- Gaps: the README states four of the five declared slugs with their suppliers; the fifth, mixed-tate-number-fields, is now supplied by PS.9.24 and its `What … must provide` line is replaced by a description of PS.9.24. The two remaining PeriodsAndSpecialValues contracts are not provided by PS.9.24 (no Hodge realization over F, no path torsors). Downstream-use check: not run (a review of a change).
- Layers at the merge base against this head: 6 layers, none removed or retitled; no heading, item or Lean declaration removed.

Overlap check: read Polylogarithms, PolylogarithmFunctions, BorelRegulators (main); the object the change concerns, `MT(F)` over a number field with its `Ext` groups, is stated by none of them and, among main and the open heads, only by PeriodsAndSpecialValues PS.9.24 (this pull request): owner PeriodsAndSpecialValues.

Source independence: changed passages only; 5 passages compared with 2 sources (§3.8 ¶1 with G08 lines 294–302; §3.8 ¶2 with GR lines 1196–1217; §3.11 with GR lines 1390–1447; §6.3 with GR lines 1078–1080; the PS.9.24 supplier line with G08 lines 294–299), none shared beyond forced four-word phrases; largest share GR; contents not compared, since no layer is added, removed or reordered.

Research link: The headlines are Goncharov–Rudenko's theorem on Zagier's conjecture for ζ_F(4) (GR, 2018); §3.8's identification of the primitive part of the motivic Lie coalgebra of a number field with `K_{2n−1}(F)⊗ℚ` is the framework of Goncharov's Hodge correlators (G08 §1.3, 2008). Rests on the README summary, GR and G08.

## Not verifiable

- The numbering of the published version of GR against the arXiv version whose pages the README cites: no open published copy was read.

## Source issues

- **Misprint** in G08 at §1.3, p. 7: the source says the rank of `K_{2n−1}(F)` is r₁+r₂ for every odd n, in a sentence that also mentions `K₁`; it should restrict to n ≥ 2, since `K₁(F) = F*` has infinite rank; affects nothing.

## For the human reviewers

- none
