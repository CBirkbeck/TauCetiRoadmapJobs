# Review of AbelianSchemesAndArithmeticModuliPartII (pull request #5059 at 54df0c2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `55cb48f`, and of the pull request's title and description against this head. The new derivation of B2.6 from B2.25 is correct: I recomputed it in both cases (isolated and non-isolated ℝᵇ-coordinate) and against the three Checks of B2.6, and it yields the stated corollary, including the condition π₂(γ(0))∈π₂(Σ). The earlier small correction is repaired. Accepted with one small correction (the *Needs:* line of B2.6 cites the R_an,exp section for tools it uses over an arbitrary o-minimal structure) and three format notes, none blocking; the title and description agree with the head; nothing is left for a human to decide.

## C01 — The *Needs:* line of B2.6 cites ShimuraVarieties §3.5a for tools that B2.6 uses over an arbitrary o-minimal expansion of the real field; their general statements are §§3.4c and 3.4e

An implementer who follows the line lands on the construction of R_an,exp, while B2.6 is stated "in a fixed o-minimal expansion of the real field" and its new route uses three general facts.

- Uniform finiteness is a bullet of ShimuraVarieties §3.4c (Monotonicity and cell decomposition).
- Definable choice is §3.4e (Definable choice and curve selection).
- The last new sentence, "A point of Σ whose ℝᵇ-coordinate is not isolated gives γ inside its fibre", is curve selection, also §3.4e; the *Needs:* line (line 1125) does not name it.

§3.5a only applies §§3.4c–3.4e to R_an,exp. The ownership bullet of the scope section (line 3203) likewise lists "§§3.4b–3.4d and §§3.5a–3.5d" and leaves out §3.4e. Nothing is unowned: the sections are in ShimuraVarieties on `main`. The line would be exact as "ShimuraVarieties §§3.4b–3.4e (definable sets, uniform finiteness and cell decomposition, dimension, definable choice and curve selection); B2.25", with "§§3.4b–3.4e" in the bullet; §3.5a can stay beside it for the application to R_an,exp.

## N01 — The link definitions after the references list are still glued to the Pila09 entry

`[ConradTrace]: …` (line 3608) follows the Pila09 item with no blank line, so a CommonMark renderer reads the definitions as continuation text of that item. A blank line after the Pila09 entry repairs it.

## N02 — B2.25 states the height of a rational number in prose where Mathlib has the carrier

Mathlib's `Height.mulHeight₁` is this height on ℚ, and the consumer LogicAndDefinabilityInNumberTheory §6.12 names it. Naming it in B2.25 would tie the two units to one convention.

## N03 — The new route of B2.6 does not say that the graphs of the f_i lie in Z

"lie on the graphs of finitely many continuous definable maps f_i:E_i→ℝᵇ" (lines 1105–1107) is only a covering statement; the arc γ must lie in Z_t, so the f_i are sections of the isolated locus. Definable choice gives that; "whose graphs lie in Z" would say it.

## Previous findings

The previous report had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: B2.6 now reads "Derive it from B2.25: …", its *Needs:* line lists B2.25, B2.25 says "B2.6 derives its semirational block decomposition from it", and the scope bullet gives B2.25 the rational block covering.
- N01 — not repaired: raised again as N01.
- N02 — not repaired: raised again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| B2.6 route, isolated locus | Z_iso={(t,x,y)∈Z : y isolated in Z_(t,x)} | Fibres discrete definable, so finite; uniformly ≤N; lexicographic order or definable choice gives N sections; cell decomposition makes them continuous on cells E_i | holds |
| B2.6 route, B2.25 applied to E_i⊆ℝʳ×ℝᵃ over ℝʳ | n=a, m=r in B2.25 | (E_i)_t(ℚ,T) in ≤c_i·T^ε blocks ⊆(E_i)_t; graphs over blocks: ≤(Σc_i)·T^ε connected pieces, rational height bound in ℝᵃ only | holds |
| B2.6 corollary from the decomposition | #π₂(Σ)>c_ε·T^ε, c_ε=Σc_i, all points isolated | Pigeonhole: z,z′ on one graph over one block B, π₂(z)≠π₂(z′), so π₁(z)≠π₁(z′), dim B>0. Piecewise semialgebraic analytic path in B (open in A); first arc where f_i varies starts at p with f_i(p)=π₂(z) | γ exists; π₂(γ(0))∈π₂(Σ) |
| B2.6 route, non-isolated point | z=(x,y)∈Σ, y not isolated in Z_(t,x) | Curve selection in Z_(t,x)∖{y}: γ(s)→z, γ(s)≠z; π₁∘γ constant, π₂∘γ nonconstant, γ(0)=z | holds; needs §3.4e (C01) |
| B2.6 Check 1 against the route | Z={y=αx}, α irrational | Every point isolated; N=1, E=ℝ, f=αx; one block ℝ; γ(s)=(s,αs) | consistent |
| B2.6 Check 2 | singleton fibre | #π₂(Σ)≤1≤c_ε·T^ε for c_ε≥1; hypothesis never met | consistent |
| B2.6 Check 3 | Z={0}×[0,1] | No isolated point; γ(s)=(0,s) in the fibre, π₁ constant | consistent |
| B2.25 closing sentence | B2.25 *Needs:* against B2.6 *Needs:* | B2.25 needs ShimuraVarieties §§3.4b–3.4d only; B2.6 needs B2.25 | one direction, no cycle |
| Scope bullet | ShimuraVarieties P.1, §§3.4b–3.4d, §§3.5a–3.5d on main and at head | All headings present in both; §3.4e (line 843 at head) not listed | true; C01 |

The rows for untouched statements stand as in the previous review, of `55cb48f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| B2.6 | ShimuraVarieties §3.5a | yes, on main and at head | for R_an,exp only | general uniform finiteness is §3.4c, definable choice and curve selection §3.4e (C01) |
| B2.6 | B2.25 (this roadmap) | yes | yes | covering of (E_i)_t(ℚ,T) by c·T^ε block fibres, uniform in t |
| scope bullet | ShimuraVarieties P.1, §§3.4b–3.4d, §§3.5a–3.5d | yes | yes | §3.4e missing from the list (C01) |

- Source locators checked against the text: 1 (GH, proof of Lemma 5.2, GH lines 931–959: the semirational counting statement is taken from Habegger–Pila, Corollary 7.2, with the (γ,a) coordinates rational and y unrestricted, as B2.6 states it). B2.25's own locators are unchanged since the previous review.
- Cross-roadmap citations resolved: ShimuraVarieties P.1, §§3.4b–3.4e, §§3.5a–3.5d on main and at this head; LogicAndDefinabilityInNumberTheory §§6.14–6.16 still cite B2.25 and B2.6.
- Seeded sample: every target is a citation in untouched text; none falls in a changed passage.
- Record: against the README at the merge base the head removes or retitles no heading or layer and adds one unit, B2.25. The pull request changes 23 README files, all in its own roadmap folders, and no Lean file.
- Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged): three `sorry` warnings (lines 69, 101, 111), nothing else.
- Pull request text against this head: the title, the row "AbelianSchemesAndArithmeticModuliPartII | B2.25", the count of 24 units (1+4+4+2+2+1+4+3+3), "README files only (23); no Lean file changes", and the sentence on B2.6 ("gains two sentences … lists B2.25 and definable choice in its *Needs:* line; the ownership bullet …") all agree with the diff; no change to this folder is left unstated.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, AbelianSchemesAndArithmeticModuli, AbelianVarietiesOverFiniteFields; nothing shared. The basic block also appears in LogicAndDefinabilityInNumberTheory §6.13, which identifies its notion with B2.25's: owner B2.25 here, the earlier roadmap.

Source independence: changed passages only; 3 passages compared with 1 source (the two new sentences of B2.6 and its *Needs:* line against GH, proof of Lemma 5.2), none shared; arrangement not compared, as the change adds no layer.

Research link: B2.25 is the block-family refinement of the Pila–Wilkie counting theorem (Pila 2009, Theorem 3.5); B2.6, its semirational form, is the counting step in Gao–Habegger 2018 (proof of Lemma 5.2). Rests on the README's B2.6 and B2.25 and on Pila09 §3 and GH as read.

## Not verifiable

- Habegger–Pila, Corollary 7.2, which GH cites for the semirational statement: not in the sources at hand and not cited by the README; the derivation was checked by computation instead.
- The numbering and pages of Definition 3.2 and Theorem 3.5 in the published Selecta Mathematica version of Pila's paper: paywalled, not read. The README cites the author copy by name.

## Source issues

- none

## For the human reviewers

- none
