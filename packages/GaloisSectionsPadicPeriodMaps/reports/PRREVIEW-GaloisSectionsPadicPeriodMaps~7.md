# Review of GaloisSectionsPadicPeriodMaps (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 74 changed lines since `7d85c93`. Accepted, with no finding, no small correction and no format note. The change turns four declared gaps into citations of MordellLawrenceVenkatesh §§2.12, 3.20, 7.10, 8.15 and AnalyticNumberTheoryPartI §1.10; each section was read at this head and states what its gap asked, at least as generally as this roadmap uses it. The rewritten reduction from modulus `2k` to `k` in §8.4 was recomputed and agrees with Betts–Stix Proposition 6.20. The folder is unchanged since the head the previous review read, and nothing is left for the human reviewers.

## Previous findings

The previous review had no finding. Its one small correction concerned the description's sentence "The additions sit at the ends of layers, away from existing text." That sentence is gone: the description now reads "the changes conflict textually with several of them; whichever merges second is rebased on the other", which states the order. Repaired. Its question, on the second statement of Linnik's theorem in RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii), is now answered in the description's notes for review, and it belongs to the review of AnalyticNumberTheoryPartI.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §1.1 bullet, MLV §3.20 for locally constant rank | `E = k×k`, `V = k² ⊕ k⁴` | `LGr_E = ℙ¹ × LGr(2,4)`, dim `1+3 = 4`; ambient `LGr(V, ω_tr)` dim `3·4/2 = 6` | Holds |
| §1.2 fibre pair with MLV §2.12 (sampled) | `Y′ = Y ⊔ Y`, fibres of dim 1 and 2; a dim-0 component | `H¹` rank 2 and 4 on the two factors, not free over `H⁰`; rank 0 where `X₀ = Y′₀` | Holds; bs Def. 4.1 (line 1666, p. 32) fixes no dimension |
| §1.3 relative pair (sampled) | constant `d`; mixed `d = (1,2)` | `∧^•` of `R¹` has top degree `2d` per component; §2.12 is over any base scheme | Holds; bs §7.1, line 2819, p. 55 |
| §5.1 Needs, §5.2 `H_{y₀}` (sampled) | split base, `d = (1,2)`; `d = (0,1)` | `ℙ¹ × LGr(2,4)`, dim 4; `Spec K_v × ℙ¹` | Holds; MLV §3.20 (b), second Check |
| §5.4 decomposition (sampled) | residue degrees (1,2), `d = 1` | `K_v`-rank `2·1+2·2 = 6`; dim `1+2 = 3 = Σ[L_{w_i}:K_v]·d_i(d_i+1)/2` | Holds; bs (4.3), Lemma 4.12, lines 1954, 1973, p. 38 |
| §6.8 remark citing §7.6 with MLV §7.10 (sampled) | `d = 1`, `r = 4` | lines `e, f, e+f, e+2f`: no line equals all four; tuple outside the locus | Holds; bs Prop. 6.7, line 2352, p. 46 |
| §7.1 `T_i`, `B` | `d = (1,2)` split, `δ = 2`; constant `d = 1`, `δ = 2` | `B = 2+4 = 6`; `B = 4 = 2dδ` | Holds |
| §7.6 with MLV §7.10 | `d = 0`; `d = 1`; `d = 2`, `W = ⟨e₁+ie₂, f₁+if₂⟩` | empty locus; small diagonal; `ω = 1+i² = 0`, meets `F₁,F₂,F₃` in lines, `Γ_D` in 0 | Holds; same statement as bs Sublemma 6.18 (line 2616, p. 51), `r ≥ 4` on both sides |
| §8.4 proof via MLV §8.15 | `g = 2`, `k = 5`, `q = 11`; `q = 3` | `J₄(10)/J₄(5) = 9360/624 = 15 = 2⁴−1`, uniform by CRT as `k` is odd; `9·15 = 135` | Holds; bs lines 2691–2697, p. 52 |
| §8.4 bound | `g = 2`; `g = 3`, `k = 5`; `q_v = 5`, `q = 83` | `4k > 3k+1` iff `k > 1`; `100 > 26`; `63/13448 ≈ 0.0047 < 1/124 ≈ 0.0081` | Holds; bs line 2727, p. 53 |
| §8.6 (I) via ANT I §1.10 | `r₀ = 101` | class `2 mod r` is reduced; `m = 4·∏_{3≤r<r₀} r`, `log m ≈ θ(r₀) = O(r₀)`; `q ≤ C m^L` gives `log q = O(r₀)` | Holds; bs Rem. 6.23(I), lines 2783–2787, p. 54 |
| ANT I §1.10 contract (line 1516) | `m = 2`, `a = 1`; class 0 mod 4 | prime 3; excluded by coprimality; same quantifiers as §1.10 and its `linnik_least_prime` | Holds |
| §9.1 (headline, sampled) | self-conjugate `v`, `q` of §8.5 | (a), (b) finite (§§7.5, 7.8), (c) empty (§8.4 via MLV §8.15) | Holds; bs Thm 6.5, line 2279, p. 44 |
| §9.4 (headline, sampled) | `K = ℚ` | no CM subfield, every place self-conjugate; Linnik enters §8.6 (I) only | Holds; bs Theorem A, line 44, p. 1 |

- Source locators checked against bs: 18 (Theorem A, p. 1; Remark 1.4, p. 3; Propositions 3.19–3.20, pp. 27–28; Definition 4.1, p. 32; Lemma 4.2, p. 33; Example 4.5, p. 34; §4.1.3, p. 35; §4.2.1, (4.3) and Lemma 4.12, p. 38; Theorem 6.5, p. 44; Remark 6.6 and Proposition 6.7, p. 46; Lemma 6.17, p. 50; Sublemma 6.18 and Remark 6.19, p. 51; Proposition 6.20 with footnotes 22–24, pp. 52–53; §6.5 and Remark 6.23, pp. 53–54; §7.1, p. 55); all agree.
- Seeded sample: §§1.2, 1.3, 5.1, 5.4, 6.8, 9.1 and 9.4 fall in changed or affected text and were checked; §§0.2–0.5, 1.4, 2.1, 2.2 and 3.1 lie in untouched text the change does not affect.
- Cross-roadmap citations resolved at this head: MordellLawrenceVenkatesh §§2.1, 2.12, 3.8, 3.20, 7.10, 8.13, 8.14, 8.15; AnalyticNumberTheoryPartI §§0.32, 1.10. None missing. The open revision of MordellLawrenceVenkatesh (#4770) ends at §§2.11, 3.19, 7.9 and 8.14, so it defines none of the four new ids with another subject.
- Library: no library declaration is added or changed in this folder.
- Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every automatic check passed. Nothing changes outside the folders the pull request owns.
- Elaboration: `lake env lean` of `Suggested.lean` gives no output. The file has no declarations and is unchanged, so there is no `#check` inventory and no one-tactic probe; no `set_option`, no `sorry`.
- The record is kept: no heading, layer or item is removed, retitled or renumbered (10 layers at the merge base and at the head). The README declares four gaps (`horizontal-pst-specialisation`, `model-free-polarised-fibres`, `model-free-period-maps`, `symplectic-faltings-finiteness`), each with a named supplier.
- Downstream use: §9.1 at a self-conjugate `v`, 5 clauses: the Kodaira–Parshin family → MordellLawrenceVenkatesh §8.13; its `K_v`-fibres as a `G_v`-set → MordellLawrenceVenkatesh §8.15; exclusion of type (c) → §8.4 with §8.3; finiteness of types (a) and (b) → §§7.5, 7.8 (type (b) through §7.6 and MordellLawrenceVenkatesh §7.10); full monodromy → MordellLawrenceVenkatesh Layer LV.10.

Overlap check: read MordellLawrenceVenkatesh (on `main`, at this head and at the open revision #4770), MordellLawrenceVenkateshPartII and AnalyticNumberTheoryPartI; nothing shared. The objects the change cites belong to MordellLawrenceVenkatesh §§2.12, 3.20, 7.10, 8.15 and AnalyticNumberTheoryPartI §1.10, and this roadmap states none of them.

Source independence: 8 passages compared with 1 source (the changed sentences of §§1.2, 5.2, 5.4, 7.6, 8.4, 8.6 and the supplier-contract paragraphs for §7.10 and §8.15, against bs Definition 4.1, §4.2.1, Sublemma 6.18, Proposition 6.20 with proof and Remark 6.23(I)); changed passages only. Nothing is shared beyond forced phrases (longest run 4 words, "proper Zariski-closed subscheme of"). Largest share bs, 100 of 107 locators. The arrangement was not compared: no layer is added, removed or reordered.

Research link: Layer 9 states Theorems A and B of Betts–Stix (2022), which adapt Lawrence–Venkatesh (2020) to Galois sections and reach finite descent through Harari–Stix (2010) and Stoll (2006). The changed citations supply the Lawrence–Venkatesh inputs of bs Sublemma 6.18, Proposition 6.20 and Remark 6.23. This rests on the README's references and on bs as read here.

## Not verifiable

- The textual conflict of this README with the open pull requests #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 was not recomputed: their heads were not available to read. The description states the order for such conflicts.
- Bombieri, *Le grand crible*, §6, Théorème 13, the locator AnalyticNumberTheoryPartI §1.10 gives for Linnik's theorem: this roadmap does not cite it and it was not opened.
- The generated blocks of the description and the parts about other folders were not checked here.

## Source issues

- none

## For the human reviewers

- none
