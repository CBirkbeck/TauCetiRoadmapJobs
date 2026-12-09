# Review of ZagierConjecturePolylogarithms (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `6efc72c`. The change replaces the declared contract mixed-tate-number-fields with citations of PeriodsAndSpecialValues PS.9.24, which this pull request adds. At this head PS.9.24 states every clause of that contract: `MT(F)` neutral Tannakian with its graded fibre functor, `G_F = 𝔾_m ⋉ U_F`, `Ext¹(ℚ(0),ℚ(n)) ≅ K_{2n−1}(F)⊗ℚ` for `n ≥ 1`, and `Ext² = 0`. Every rewritten *Needs:* line, the dependency lists and the supplier contract name the two contracts that remain. The previous finding (Polylogarithms §4.4 cited for "three assertions") is repaired. The dependency check and the elaboration are clean. Accepted with no finding and three small corrections (one about the pull request's description and one about untouched text), none blocking. Nothing is left for a human to decide.

## C01 — The description does not say that this roadmap's contract mixed-tate-number-fields is closed, and its title files the batch under automorphic forms

A reader of this roadmap's change cannot find it in the pull request's text. The title and the opening sentence ("closes 53 of these declarations in the automorphic forms and representations roadmaps") do not cover a polylogarithm roadmap, and the description names none of the 26 consumer roadmaps. Only the table of new units mentions PeriodsAndSpecialValues §PS.9.24. A line like this would make it right: "ZagierConjecturePolylogarithms: gap mixed-tate-number-fields becomes a citation of PeriodsAndSpecialValues PS.9.24 (§§3.8, 3.11, 3.13, 6.3, the Layer 3 and Layer 6 dependencies, scope and supplier contracts); mixed-tate-hodge-realization and punctured-line-path-torsors stay declared." The title could also say "… of the automorphic forms and representations roadmaps and their neighbours", or something similar.

## C02 — In Scope and ownership the PeriodsAndSpecialValues entry still reads as if the number-field category were a contract

The entry at line 1096 now lists "PS.9.24 (mixed Tate motives over a number field and their extension groups)" and then continues "with the extensions to number fields and arbitrary punctures stated as its contracts below". Read straight after PS.9.24, this suggests that `MT(F)` is still partly a contract. The two contracts that remain are the Hodge realization of `MT(F)` under an embedding and the path torsors of `ℙ¹∖S` over a number field. The text could read: "with the Hodge realization of `MT(F)` and the path torsors of `ℙ¹∖S` over a number field stated as its contracts below".

## C03 — Untouched text: README summary (line 3) says the roadmap follows its source's proof

The project's principles say that a roadmap does not describe itself as following a source. The sentence "This roadmap, part II of the polylogarithm roadmaps, follows their proof" says exactly that, although the layers are the roadmap's own and their order is forced by its dependencies. A separate pull request could replace the sentence with, for example, "This roadmap, part II of the polylogarithm roadmaps, builds what that case needs." This pull request did not write the sentence and is not asked to change it.

## Verified sound

| Target | Instances tried | Values computed (README side / check side) | Result | Change |
|---|---|---|---|---|
| §3.8: primitive part = `Ext¹` = `K_{2n−1}(F)⊗ℚ` (now via PS.9.24) | F = ℚ, ℚ(i), ℚ(√2); n = 0,…,4 | Borel ranks (r₁+r₂ odd n, r₂ even n) for n = 2,3,4: ℚ 0,1,0; ℚ(i) 1,1,1; ℚ(√2) 0,2,0; PS.9.24 Checks agree; n = 0: both 0 | holds | none |
| §3.8: weight two over ℚ | `Cor_∞(0,1,3)` | kernel `K₃(ℚ)⊗ℚ = 0`; cobracket `u(−2)∧u(3) = u(2)∧u(3) ≠ 0`, so `L^M_2(ℚ) ≠ 0` with primitive part 0 | holds | none |
| §3.8: period of primitive classes vs regulator | weights 1 and 3 over ℚ | weight one `R = log|σx|`, the regulator on `K₁`; weight three `R(S₃)(1) = −ζ(3)/4 = −0.300514 ≠ 0` | holds | none |
| Contract line PS.9.24 (`Ext²` vanishing) | `Hom(ℚ(a),ℚ(b)[2])`, b−a = 1, 2, 3 | weight-(b−a) parts of `K₀, K₂, K₄`⊗ℚ: 0, 0, 0; the unweighted `K₀⊗ℚ = ℚ` would give ℚ (PS.9.24 Check excludes it) | holds | none |
| §3.11 (only *Needs:* changed) | ℓ = 3, all 8 subsets I | `Cor_b(a,a,a) = 0`; the three doubled-a terms have cross-ratio denominator a−a, so symbol at ∞ = 0; five terms remain; GR Thm 2.6 has m > 2 | holds | none |
| §3.13 motivic constant (only *Needs:* changed) | F = ℚ, m = 2, 3, 4 | `Ext¹_{MT(ℚ)}` ranks by PS.9.24: 0, 1, 0, matching the README's `K₃(ℚ)⊗ℚ = K₇(ℚ)⊗ℚ = 0`; weight three fixed by `S₃(1)` | holds | none |
| §6.3 periods of every cycle | ℚ(i) with `[i]`; `[x]+[x⁻¹]`; F = ℚ | `L₄(i) = Im Li₄(i) = β(4) = 0.988945`; Borel line `π³·2π⁻⁷ζ_{ℚ(i)}(4) = 0.0219765 = β(4)/45` contains it; inversion gives 0; ℚ: empty vector | holds | none |
| `zagier_four_exists` | ℚ(i) with `[i]`; ℚ | `π⁴β(4)/2 = 48.166095 = 45·ζ_{ℚ(i)}(4)`, `ζ_{ℚ(i)}(4) = 1.0703577`; ℚ: `π⁴ = 97.409091 = 90ζ(4)` | holds | none |
| `zagier_four_everyFamily` | ℚ(i): `c = 0`, `[2]+[1/2]`, `[i]` | determinants 0, 0, 48.166095; q = 0, 0, 45 | holds | none |
| Previous R01 (Polylogarithms §4.4) | README line 1133; Polylogarithms on main line 562 | README "the two assertions (rational existence, every-family rationality)"; heading "The two Zagier assertions…"; "three assertions" occurs nowhere | repaired | none |
| C02 (Scope, line 1096) | the entry against the contracts left | contracts left: Hodge realization of `MT(F)`, path torsors of `ℙ¹∖S`; `MT(F)` itself is now PS.9.24 | unclear | C02 |

- Previous review: one finding (R01, Polylogarithms §4.4 cited for three assertions); it is repaired at this head (line 1133).
- Source locators checked against the texts: 13 in the changed passages. These are GR §2 items 2–5, (62)–(68), Thm 2.2, Def 2.3, pp. 26–29 (GR lines 1122, 1157, 1196, 1266, 1272); §1.2 item 5, pp. 14–15 (617); Thm 1.13, (40)–(41), pp. 15–16 (660, 671); Thm 2.6, (70)–(72), p. 32 (1390–1416); Lemmas 2.7–2.8, (73), p. 33 (1438–1447); §1.5 item 2.1, p. 25 (1078); (191)–(192), pp. 77–78 (3595, 3608); and G08 §1.3, pp. 7–8 (G08 lines 294–302). All agree, and the printed pages equal the page markers.
- Seeded sample: §3.8 is the only sampled target in changed or affected text, and its locators are among the 13. The other fourteen targets lie in untouched, unaffected text and were not reopened.
- Cross-roadmap citations resolved: 1. PeriodsAndSpecialValues PS.9.24 at this head (heading at line 2344) states every clause of the former contract. 2. PS.9.8–PS.9.10 are unchanged. 3. BorelRegulators §§1.1, 2.2–2.3, 5.3–5.4, 6.0a, 6.2 keep their ids and headings at this head. 4. The two other open revisions of PeriodsAndSpecialValues stop at PS.9.23, so no other open pull request defines PS.9.24.
- Lean: `Suggested.lean` is unchanged. `lake env lean` gives only the two `sorry` warnings (lines 133, 144). `#check @` of the ten declarations agrees with the README headlines, and no binder is lost.
- Automatic checks: all passed; the `import Mathlib` note is not raised. Dependency check: `depcheck: 48 roadmaps, 185 edges, 0 problem(s)`. PeriodsAndSpecialValues precedes this roadmap in the merge order, and PS.9.24's new need, BorelRegulators §6.3, points down (BorelRegulators on main already lists PeriodsAndSpecialValues as a consumer of §§6.0a–6.3). No file outside `TauCetiRoadmap/` changes.
- Gaps: the board's design plan still lists `gap:mixed-tate-number-fields`, which the README now replaces with PS.9.24. The other four slugs are stated in the README with their suppliers, and the two remaining PeriodsAndSpecialValues contracts are not provided by PS.9.24 (it has no Hodge realization over F and no path torsors). Downstream-use check: not run, as this is a review of a change.
- Layers at the merge base against this head: 6 layers, none removed or retitled, no heading changed, no item removed.

Overlap check: read Polylogarithms, PolylogarithmFunctions and BorelRegulators on main. The object the change concerns, `MT(F)` over a number field with its `Ext` groups, is stated by none of them. A search by object finds it in no roadmap on main and, among the open heads, only in PeriodsAndSpecialValues PS.9.24 (this pull request). Its owner is PeriodsAndSpecialValues.

Source independence: changed passages only. 5 passages compared with 2 sources: §3.8 ¶1 with G08 lines 294–302; §3.8 ¶2 with GR lines 1202–1206; §3.11 with GR lines 1389–1434; §6.3 with GR lines 1078–1080; the PS.9.24 contract line with G08 lines 294–299. The longest shared run is 4 words ("induction on the weight", "tangent vector v at"), and nothing is copied. Largest share: GR, 67 of 125 bracketed source citations. Contents were not compared, because no layer is added, removed or reordered.

Research link: The headlines are Goncharov–Rudenko's theorem on Zagier's conjecture for ζ_F(4) (GR, 2018). §3.8's identification of the primitive part of the motivic Lie coalgebra of a number field with `K_{2n−1}(F)⊗ℚ` is the framework of Goncharov's Hodge correlators (G08 §1.3, 2008). This rests on the README summary, GR and G08.

## Not verifiable

- The numbering of the published version of GR against arXiv v5, whose page numbers the README cites: no open published copy was read.

## Source issues

- **Misprint** in G08 at §1.3, p. 7: the source gives the rank of `K_{2n−1}(F)` as r₁+r₂ or r₂ in a sentence that also covers n = 1; it should restrict to n ≥ 2, since `K₁(F) = F*` has infinite rank; affects nothing.

## For the human reviewers

- none
