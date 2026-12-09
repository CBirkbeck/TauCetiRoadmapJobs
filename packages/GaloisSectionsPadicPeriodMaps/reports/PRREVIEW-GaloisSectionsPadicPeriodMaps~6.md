# Review of GaloisSectionsPadicPeriodMaps (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 74 changed lines since `7d85c93`. Accepted. The four declared gaps this change closes now cite MordellLawrenceVenkatesh §§2.12, 3.20, 7.10, 8.15 and AnalyticNumberTheoryPartI §1.10; each exists at this head and states what its gap asked, at least as generally as this roadmap uses it. The rewritten reduction from modulus `2k` to `k` in §8.4 is correct and agrees with Betts–Stix Proposition 6.20, and the checks, the elaboration and the dependency check are clean. There is one small correction (a merge conflict with eight open pull requests that the description does not mention) and one question for the author; nothing is left for the human reviewers.

## C01 — The Layer 6 Dependencies paragraph is also rewritten by eight open pull requests, and the description says the edits stay away from existing text

Whichever of these pull requests merges second will hit a conflict in this README. A three-way merge of this README (merge base `7d85c93`, this head, and the head of #4628) leaves exactly one conflict: the Dependencies paragraph of Layer 6 (line 988). This pull request replaces "the characteristic-zero local-fibre contract" with "§8.15" at the end of that line. #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629, whose versions of this file are identical, add "and 2.29" to the HeightsRationalPointsAndObstructions citation at its start. The two edits change different citations on the same line and combine without loss.

The description says only: "This touches roadmaps that broad open pull requests also edit. The additions sit at the ends of layers, away from existing text." That holds for the new supplier units, but not for the consumer edits, which rewrite existing *Needs:* and Dependencies lines. One sentence would settle it, for example: "In the consumer roadmaps the edits rewrite existing *Needs:* and Dependencies lines; in GaloisSectionsPadicPeriodMaps the Layer 6 Dependencies paragraph is also edited by the open pull requests that add HeightsRationalPointsAndObstructions §2.29, and whichever merges second keeps both changes."

## Questions for the author

- Linnik's polynomial least-prime bound is already stated on `main`, as RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) (`exists_prime_modEq_le`). §8.6 and the AnalyticNumberTheoryPartI contract (line 1516) now cite the new AnalyticNumberTheoryPartI §1.10 for the same statement. RieszSumsOverPrimesAndExceptionalZeros is on `main` and does not consume this roadmap, so a citation of §1.7b (iii) would also point downward. If the review of AnalyticNumberTheoryPartI settles on a single owner, which section should §8.6 cite? This roadmap's citation follows that decision, which I did not make here.

## Previous findings

The previous review, of this roadmap's own pull request, had no finding. Both of its small corrections are repaired on `main`:
- The `adicCompletion` path now names `Mathlib/RingTheory/DedekindDomain/AdicValuation/Completion.lean` (line 1402).
- The §3.2 remark now reads "can fail" (line 524).

Its five format notes (the Summary omits the curve; isotropic and Lagrangian are unnamed at lines 187–188; §2.1 cites two ranges; a `#Σ` Check in §6.8; the former LocalFieldsRamification layer numbers) lie in untouched text that this change does not affect, and are not repeated.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §1.1 bullet, MLV §3.20 for locally constant rank | `E = k×k`, `V = k² ⊕ k⁴` | `LGr_E = ℙ¹ × LGr(2,4)`, dim `1+3 = 4`; `LGr(V, ω_tr)` dim 6; a `(0,3)` subspace is not isotropic | Holds |
| §1.2 fibre pair, variable rank (sampled) | `Y′ = Spec(F×F)`, `X = E ⊔ A`, dims 1, 2; dimension-0 component | `H⁰ = ℚₚ²`, `H¹` of rank 2 and 4 on the two factors: locally free, not free; rank 0 on `X₀ = Y′₀` | Holds; bs Def. 4.1 (line 1666, p. 32) imposes no constant dimension |
| §1.3 relative pair | `E×E → E → E` via `pr₂`, `[2]` | four elliptic components, `H¹` total rank `4·2 = 8`; `H⁰` rank 4 | Holds; MLV §2.12 works over any base scheme |
| §5.2 period variety `H_{y₀}` | split base, `d = (1,2)` | `ℙ¹ × LGr(2,4)`, dim 4; Hodge `F¹` of ranks (1,2) is a point (MLV §3.20, third Check) | Holds |
| §5.3 period comparison | `d = (0,1)` split | `H = Spec K_v × ℙ¹`; the transport is the model-free contract applied to each component of MLV §2.12(a) | Holds |
| §5.4 decomposition | residue degrees (1,2), `d = 1`; `d = (0,1)` | rank `2+4 = 6`, dim `1+2 = 3 = Σ[E_d:k]·d(d+1)/2`; `ℙ¹` | Holds; agrees with MLV §3.20(c) |
| §6.6 non-symplectic locus (sampled) | `g = 3`, `q = 11, 23` | `d_q = 2.5·10 = 25`, `2.5·22 = 55` (MLV §8.13 formula) | Holds; bs Rem. 1.4 line 128, p. 3 |
| §7.1 `T_i`, `B` (sampled) | `d = (1,2)` split; constant `d = 1`, `δ = 2` | `B = 2+4 = 6`; `B = 4 = 2dδ` | Holds; bs Def. 6.11 (line 2472, p. 48) indexes `d_i` |
| §7.6 with MLV §7.10 | `d = 1`, `r = 4`; `d = 2`, `W = ⟨e₁+ie₂, f₁+if₂⟩` | lines `e, f, e+f, e+2f`: no common line; `ω = 1+i² = 0`, meets `F₁,F₂,F₃` in lines, `Γ_D` in 0 | Holds; same statement as bs Sublemma 6.18 (line 2616, p. 51) |
| MLV §7.10 proof | `P = Q`, `DP ⊆ P`, char 2 `D = diag(0,1)` | `F₄ = ⟨e₁, e₂+f₂⟩`; distinct eigenvalues force `P` spanned by `e_i`, `e_i·e_i = 1` | Holds; transversality of `F₄` not needed |
| §8.4 proof via MLV §8.15 | `g = 2`, `k = 5`; `q = 3` | `J₄(10)/J₄(5) = 9360/624 = 15 = J₄(2)`, uniform; `#fibre = 9·15 = 135` | Holds; bs Prop. 6.20 proof line 2694, pp. 52–53 |
| §8.4 bound | `g = 2`, `q_v = 5`, `q = 83` | `ζ(4) = 1.0823 < 9/8`; `63/13448 ≈ 0.0047 < 1/124 ≈ 0.0081` | Holds |
| §8.6 (I) via ANT I §1.10 (sampled) | `r₀ = 101` | modulus `m = 4·∏_{3≤r≤97} r`, `log m ≈ 84.4 = O(r₀)`; `q ≤ C m^L` gives `log q = O(r₀)` | Holds; bs Rem. 6.23(I) line 2786, p. 54 |
| ANT I §1.10 contract | class 0 mod 4; class −1 mod `m` | no prime; least prime `≥ m − 1` forces `L ≥ 1`; statement equals the closed gap's | Holds |
| §9.1 (headline) | self-conjugate `v`, `q` of §8.5 | `(a)`, `(b)` finite (§§7.5, 7.8), `(c) = ∅` (§8.4, now via MLV §8.15) | Holds; supplier now stated |
| §9.3 (headline) | `ℚ(i)` | `(3)`, `(1+i)` self-conjugate, `(2±i)` exchanged; unchanged inputs | Holds |
| §9.4 (headline) | `ℚ` | no CM subfield, every place self-conjugate; Linnik enters only §8.6 (I), not the end theorem | Holds |
| §9.5 (headline) | hypotheses against §9.4 | same field and genus; no changed citation | Holds |
| C01 merge | base, this head, #4628 head | `git merge-file`: 1 conflict, line 988 only | Small correction |

- Source locators checked against bs: 11 (Definition 4.1, line 1666, p. 32; Lemma 4.2, line 1707, p. 33; Example 4.5, line 1752, p. 34; Remark 6.6, line 2340, p. 46; Remark 1.4, line 128, p. 3; Definition 6.11, line 2472, and Lemma 6.12, line 2481, p. 48; Sublemma 6.18 and Remark 6.19, lines 2616 and 2648, p. 51; Proposition 6.20 and its proof, lines 2679–2728, pp. 52–53; Remark 6.23(I)–(III), lines 2746–2800, pp. 53–54); all agree.
- Cross-roadmap citations resolved at this head: MordellLawrenceVenkatesh §§2.1, 2.12, 3.8, 3.20, 7.10, 8.13, 8.14, 8.15 and its downstream-consumer entry for this roadmap; AnalyticNumberTheoryPartI §§0.32, 1.10; RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) on `main`. None missing. The open revision of MordellLawrenceVenkatesh (#4770) has the same headings as `main` and drops nothing cited here.
- Library: no library declaration is added or changed. `Mathlib/RingTheory/DedekindDomain/AdicValuation.lean` is a `deprecated_module` shim (line 11), opened to confirm that the earlier correction was repaired.
- Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every automatic check passed. Nothing changes outside the folders this pull request owns.
- Elaboration: `lake env lean` of `Suggested.lean` exits 0 with no output. The file has no declarations and is unchanged, so there is no `#check` inventory or one-tactic probe; its docstring still names §§0.5, 1.8, 2.1, 2.4, 3.2–3.4, 4.3–4.5, 5.3, 6.8, 7.4–7.8, 8.4–8.5 and 9.1–9.5 as not statable at the unchanged pins.
- Declared gaps: the README now declares four (`horizontal-pst-specialisation`, `model-free-polarised-fibres`, `model-free-period-maps`, `symplectic-faltings-finiteness`), each with the same slug as the board's plan. The plan still lists the four closed slugs, whose content the cited sections now state.
- The record is kept: no heading, layer or item is removed, retitled or renumbered. Every changed line swaps a citation, apart from the §8.4 proof sentence.
- Downstream use: §9.1 at a self-conjugate `v`, 5 clauses: the Kodaira–Parshin family → MordellLawrenceVenkatesh §8.13; its `K_v`-fibres as a `G_v`-set → MordellLawrenceVenkatesh §8.15; exclusion of type (c) → §8.4 with §8.3; finiteness of types (a) and (b) → §§7.5, 7.8 (type (b) through §7.6 and MordellLawrenceVenkatesh §7.10); full monodromy → MordellLawrenceVenkatesh Layer LV.10.

Overlap check: read MordellLawrenceVenkatesh (on `main`, at this head and at the open revision #4770), MordellLawrenceVenkateshPartII, AnalyticNumberTheoryPartI and RieszSumsOverPrimesAndExceptionalZeros; nothing shared. The four objects the change now cites belong to MordellLawrenceVenkatesh §§2.12, 3.20, 7.10, 8.15 and AnalyticNumberTheoryPartI §1.10, and this roadmap states none of them. Linnik's theorem has a second statement in RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii), which belongs to AnalyticNumberTheoryPartI's review (question above). Ownership was searched by object over every open head and `main`.

Source independence: 10 passages compared with 1 source (the changed sentences of §§1.1, 1.2, 5.2, 7.6, 8.4, 8.6 and the four new supplier-contract paragraphs, against bs Definition 4.1, Sublemma 6.18, Proposition 6.20 with proof and Remark 6.23(I)); changed passages only. Nothing is shared beyond forced phrases (longest run 4 words, "proper Zariski-closed subscheme of"). Largest share bs, about 99 of 106 locators. The arrangement was not compared: no layer is added, removed or reordered.

Research link: Layer 9 states Theorems A and B of Betts–Stix (2022; Annals of Mathematics 2025), which adapt Lawrence–Venkatesh (2020) to Galois sections and reach finite descent through Harari–Stix (2010) and Stoll (2007). The changed citations supply its Lawrence–Venkatesh inputs (bs Sublemma 6.18, Proposition 6.20, Remark 6.23). This rests on the README's references and on bs as read here.

## Not verifiable

- Bombieri 1987, Théorème 13, the locator AnalyticNumberTheoryPartI §1.10 gives for Linnik's theorem: this roadmap does not cite it and it was not opened. The statement here was checked against the closed gap's wording and bs Remark 6.23(I).
- The generated blocks of the description (summary of the other folders, the dependency block) lie outside this folder's text and were not checked.

## Source issues

- none

## For the human reviewers

- none
