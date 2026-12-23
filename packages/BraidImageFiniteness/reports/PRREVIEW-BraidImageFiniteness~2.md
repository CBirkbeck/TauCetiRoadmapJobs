# Review of BraidImageFiniteness (pull request #6687 at 028b832)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new finding arises from the 126 changed lines. `Suggested.lean` now states the monomial-group bound of §0.2, the finite-root cochain change of §1.1 and the p-group filtration lemma of §2.2; the three statements were recomputed on degenerate instances, elaborate with `sorry` as the only warning, and none closes with one tactic. The five earlier small corrections and two format notes are all answered. There are two small corrections and one format note, none blocking, and one point for the human reviewers.

## C01 — The filtration lemma in `Suggested.lean` carries two hypotheses it does not need, one of which the README's statement does not have

`isPGroup_of_stabilizes_filtration` assumes `h_normal` (each `N i` normal in `H`) and `h_map` (each `a ∈ A` maps `N i` onto `N i`). The README's lemma in §2.2 (lines 255–259) speaks only of "a terminating filtration with elementary abelian p-group factors", so the Lean statement is narrower than the prose, and an implementer cannot tell which is meant.

Neither is used. `h_map` follows from the others: for `x ∈ N i`, `h_triv` gives `a x * x⁻¹ ∈ N (i + 1) ≤ N i`, so `a x ∈ N i`, and an injective self-map of the finite set `N i` is onto. `h_normal` is not needed for the conclusion: `h_comm` already makes `N (i + 1)` normal in `N i`, `H` is a p-group by `h_pow`, `h_comm`, `h_top`, `h_bot`, and for `a` of order prime to `p` that is trivial on `N (i + 1)` and on `N i / N (i + 1)` one has `a x = x c` with `a c = c`, hence `c ^ ord(a) = 1` and `c = 1`; descending induction from `N n = ⊥` gives `a = 1`.

Either drop the two hypotheses, or keep `h_normal` and write "normal subgroups" in the README's sentence (the weighted filtration of §2.2 is by characteristic subgroups, so both forms serve its use).

## C02 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.QA"`. The roadmap is algebra (braided tensor categories and finite groups), and its supplier QuasiHopfAlgebrasAndTwists, of the same topic, has `core = true` after its topic line. Without the key the roadmap is passed over by workers that choose among the core ones. Add the line `core = true` after the topic.

## N01 — The four Lean names do not appear in the README

`IsMonomialPhase`, `finite_isMonomialPhase_card_le`, `exists_normalized_cochain_pow_card_eq_one` and `isPGroup_of_stabilizes_filtration` are named only in the Lean file, so a reader of §§0.2, 1.1 and 2.2 cannot tell which sentence each formalises. Naming each in backticks at its statement would tie the two files together.

## Previous findings

- R01 — repaired: `Suggested.lean` is added with one predicate and three theorems (§0.2, §1.1, §2.2); its docstring names the three headlines as not statable, lacking `D^ω(G)` and `ρ_{X,n}` at the pins. New remark from the repair: C01.
- C01 (earlier) — repaired: §1.1 lines 159–162 and the contract lines 334–337 say that §1.1 is the cochain change of QuasiHopfAlgebrasAndTwists §4.4 over any algebraically closed field.
- C02 (earlier) — repaired: Conventions lines 36–38 name the evaluation of DiagrammaticCoherence §3.1 as the diagram evaluation meant, used by the comparison only.
- C03 (earlier) — repaired: §2.2 lines 266–268 write the basis vector as `(g, x)`, with group coordinates of weight 1 and grading coordinates of weight 2; the Check uses the same words.
- C04 (earlier) — repaired: §2.1 lines 226–227 now state as a remark that property F is defined from `C` and its braiding alone.
- C05 (earlier) — repaired: the unreferenced citation is gone; line 306 states the scope boundary without it.
- N01 (earlier) — repaired: the Mathlib contract no longer names pull requests. N02 (earlier) — repaired: both names carry `TauCeti.BraidGroup.`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `finite_isMonomialPhase_card_le` (§0.2) | `I = ∅`; `s = 1`, `card I = 3`; `s = p` in char `p`; `s = 0` | 1 ≤ `s⁰·0!` = 1; 6 ≤ `1³·3!` = 6; `card I!` ≤ `p^card I · card I!`; `s = 0` excluded by `hs` (else infinite for infinite `k`) | true; `f` determined by `(π, z)`, at most `card I! · s^card I` pairs | none |
| `IsMonomialPhase` against §0.2 | README: `e_i ↦ z_i e_(π(i))`; identity; a non-monomial shear | Lean: `f (Pi.single i 1) = Pi.single (π i) (z i)`; identity has `π = 1, z = 1`; shear `e₁ ↦ e₁ + e₂` has no `(π, z)` | same object | none |
| `exists_normalized_cochain_pow_card_eq_one` (§1.1) | general `G`, `n = card G`; `G = 1`; `ω` not normalized | `ωⁿ = δd`, `γⁿ = d⁻¹`: `(ω·δγ)ⁿ = δd·δ(d⁻¹) = 1`; `G = 1`: `ω = 1`, `γ = 1`; unnormalized `ω(1,1,1) = c`: `δγ(1,1,1) = 1`, needs `cⁿ = 1`, so `hnorm` is used | true; coboundary formula is the standard `δ` of a 2-cochain | none |
| cocycle identity in `hcocycle` | `g₁ = 1` | `ω(g₂,g₃,g₄)·ω(1,g₂g₃,g₄)·ω(1,g₂,g₃) = ω(g₂,g₃,g₄)·ω(1,g₂,g₃g₄)`: consistent with `hnorm` | standard multiplicative 3-cocycle | none |
| `isPGroup_of_stabilizes_filtration` (§2.2) | `n = 0`; `H = C_p × C_p`, `N 1 = ⊥`; `H = C_p²`, `N 1 = pH`; a `p′`-automorphism | `H = 1`, `A = 1`; `h_triv` forces `a = 1`, `A = 1`; `a = 1 + p·u`, order divides `p`; `p′`-element is trivial by C01's computation | true | C01 |
| §2.2 weights (lines 266–268) | [ERW] proof of Theorem 4.5 | source: `(g, x)` denotes `g δ_x`, `deg(g_i) = 1`, `deg(x_i) = 2` (ERW07 lines 201, 223); README: the same | agree | none |
| §1.1 comparison sentence (lines 159–162) | QuasiHopfAlgebrasAndTwists §4.4, `k = ℂ` | supplier: normalized `d` with `αⁿ = δd`, `γⁿ = d⁻¹`, `α·δγ` normalized and `μ_n`-valued, U(1) coefficients; README: the same over `k×` | sentence true | none |
| §2.1 remark (lines 226–227) | two Morita witnesses of one braided `C` | property F quantifies over objects of `C` and `ρ_{X,n}` only; no witness enters | true by the Conventions' definition | none |
| Conventions (lines 36–38) | DiagrammaticCoherence §3.1 | supplier: braid category with endomorphisms `TauCeti.BraidGroup n` and its evaluation; README names it for the comparison only, not in a Needs line of §0.1 | consistent | none |

The rows of the previous review for the untouched statements stand as in that review, of `1d82da1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | DiagrammaticCoherence §3.1 | yes, on main | yes | braid category with native braid-group endomorphisms and evaluation |
| 1.1 | QuasiHopfAlgebrasAndTwists §4.4 | yes, on main | yes | first paragraph: the U(1) finite-root cochain change; cited as a comparison |
| 1.1 | CohomologyOfGroups §6.1 | yes, on main | yes | normalized cochains |
| 1.1 | QuasiHopfAlgebrasAndTwists §§2.1, 3.2, 4.1–4.2 | yes, on main | yes | twists, braided twisting, cochain change, double |
| 2.1 | ConcreteFusionCategories §4.1 | yes, on main | yes | Morita characterization |
| 2.1 | TensorMoritaAndCentres §§3.1–3.2 | yes, on main | yes | centre and its transport |
| 2.1 | BraidedFusionAndModularData §0.2 | yes, on main | yes | central tensor functor |
| 2.1, 2.2 | QuasiHopfAlgebrasAndTwists §4.2 | yes, on main | yes | twisted double |

- Source locators checked against the text: 2 in the changed passages ([ERW] proof of Theorem 4.5: the notation `(g, x)` and the degrees; Lemma 4.6's hypotheses, which are normal subgroups with `p`-group factors).
- Library declarations opened at the pin: `TauCeti.BraidGroup.lift`, `TauCeti.BraidGroup.permHom`, `TauCeti.BraidGroup.pureSubgroup` (`TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`); `groupCohomology.natCard_nsmul_eq_zero` (`TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction.lean`). No twisted double or quasi-bialgebra declaration in the pinned Tau Ceti; no library statement matches any of the three theorems.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings and nothing else. No `set_option`, no sorry'd data, no `lemma`. Elaborated types compared with the README: they agree except as C01 says.
- One-tactic probe on a copy of the file: `simp`, `aesop`, `infer_instance` and `exact?` close none of the three theorems.
- Dependency check: `depcheck: 91 roadmaps, 373 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Every automatic check passed at this head. Nothing changed outside the folder.
- Pull request's text read against the head: title and description agree with it (new roadmap, six sections, three Lean statements, the §2.2 weights); nothing to correct.
- Overlap check: read WeaklyGroupTheoreticalBraidImages, FiniteGroupDoubleSubcategories, ConcreteFusionCategories, QuasiHopfAlgebrasAndTwists, DiagrammaticCoherence; the twisted double and the U(1) cochain change are owned by QuasiHopfAlgebrasAndTwists §§4.2, 4.4 and cited; the braid category by DiagrammaticCoherence §3.1 and cited; tensor-power braid images and property F have no other owner.
- Filed text: none found.

Source independence: changed passages only; 4 passages compared with 1 source ([ERW]), none shared; largest share [ERW], 8 of 12 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: The headlines are Etingof–Rowell–Witherspoon (2008) Theorems 4.2, 4.5 and Corollary 4.4, the known case of the Naidu–Rowell (2009) property F conjecture; Green–Nikshych (2019) extend it to weakly group-theoretical categories. Rests on the sources read and the README's scope section.

Scope: mainstream mathematics — the headlines are Etingof–Rowell–Witherspoon, Pacific J. Math. 234 (2008), 33–41 (publisher's page read); property F is Naidu–Rowell, Algebr. Represent. Theory 14 (2011), 837–855 (journal reference on the arXiv listing). No cited author matches the pull request's author. Lowest rung: braid groups in Tau Ceti, braided categories in Mathlib.

## Filed text

Filed text: none found.

## Not verifiable

- The published text of [ERW] (Pacific J. Math. 234 (2008), 33–41): its venue and pages were confirmed, but only arXiv v1 was read, so whether the printed bound of Theorem 4.2 stands in print is not known.

## Source issues

- none

## For the human reviewers

- The README replaces the bound printed in [ERW] Theorem 4.2 on the strength of arXiv v1; the journal text (Pacific J. Math. 234) was not readable here. The counterexample `G = 1`, `V = k²`, `n = 3` was recomputed in the previous review and is correct.
