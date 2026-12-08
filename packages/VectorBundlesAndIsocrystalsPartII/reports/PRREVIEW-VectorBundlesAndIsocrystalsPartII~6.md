# Review of VectorBundlesAndIsocrystalsPartII (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** An incremental re-review of the 36 lines changed since `a7a9df2`. The change removes the unused citation of PadicPeriodRings §§6.1–6.3 from sixteen `*Needs:*` and Dependencies lines and from the scope bullet, restores two single-section Fontaine03 locators, and merges the duplicated list in the `*Needs:*` line of §0.8; each remaining citation was read against PadicPeriodRings at this head, where Layer 1 is now stated over the general base, and still names a section holding the cited fact. No statement, hypothesis, layer or Lean declaration changes, and there is no finding. One format note, not blocking; nothing is left for a human to decide.

## N01 — The `*Needs:*` line of §3.5 (line 593) still lists PadicPeriodRings §§3.1–3.3, 5.1–5.6, 7.1–7.4, though the statement and its route use only `O_C{Y, Z}` and a binomial valuation

An implementer of the bounded-denominator lemma is told to wait for the de Rham and crystalline rings and the fundamental sequence, none of which the lemma touches. The line would be exact without the PadicPeriodRings item. In the same spirit, line 158 (§0.7) names PadicPeriodRings twice ("PadicPeriodRings §§2.1–2.8; PadicPeriodRings §§3.1–3.3, …"); the merged form now used in §0.8 would read better.

## Previous findings

The previous report (of `a7a9df2`) had no finding (no R01); its small corrections and format notes are accounted for here.

- C01 — repaired: "6.1–6.3" is gone from all sixteen lines and from the scope bullet (line 1150), which now agree with the supplier contract's "Layers 2–3 and §§5.1–5.6, 7.1–7.4"; the offered per-line narrowing was not taken (N01).
- C02 — repaired: the description now says "References are narrowed where the consumed input is clear", which this folder's change (the §§6.1–6.3 item dropped everywhere) bears out.
- N01 — repaired: line 257 reads "Fontaine03 §2.1, p. 296, and `χ⁽¹⁾` as in its §2.3, p. 306".
- N02 — repaired: line 170 reads "*Needs:* PadicPeriodRings §§2.1–2.8, 3.1–3.3, 5.1–5.6, 7.1–7.4."

## Verified sound

The diff changes no statement; the rows are for statements the changed lines cite and for the one N01 touches. The rows of the previous review, of `a7a9df2`, stand for every untouched statement.

| Statement | Instances tried | Computed value | Comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §0.8, unique `K`-algebra lift `ι : K̄ → B_dR⁺` with `θ∘ι` the inclusion (Needs now §§2.1–2.8, 3.1–3.3, 5.1–5.6, 7.1–7.4) | K=ℚ_p, p odd, x=√p; wrong model without the θ-clause | X²−p has simple roots ±√p in C; Hensel gives exactly two roots in `B_dR⁺`, one over each; θ-clause selects one. Without it, x↦−lift is also a K-algebra map | Colmez12 Lemme 1.3 (Colmez12 line 103): θ maps the separable closure in B isomorphically onto K̄ | Unique with the clause, two candidates without; the fixed embedding of K is in PadicPeriodRings §§3.1, 7.1 | none |
| §0.8, density of `K̄` in `B_dR⁺` | modulo `ker θ`: K̄ in C | image of K̄ in `B_dR⁺/ker θ = C` is dense by definition of C | Colmez12 Théorème 3.1, printed p. 117 (Colmez12 line 294); CN25 Proposition 2.13(ii) (CN25 line 493), for arbitrary K | Source states density at the README's generality | none |
| Twist invariants `H⁰(G_L, C(j)) = 0`, j≠0, cited to PadicPeriodRings §§2.1–2.8 | x∈L, j=1; p=2 with χ(g)=−1; j=0 | χ(g)x=x with χ(g)≠1 gives x=0; p=2: 2x=0, x=0; j=0 gives L | PadicPeriodRings §2.8 item 1 at this head: `H⁰(G_K, C)=K`, `H⁰(G_K, C(i))=0` for i≠0, perfect residue field | Agrees; §2.8 still holds it after the supplier's Layer 1/Layer 2 rewrite | none |
| Conventions, action of `G_K` on `ℂ_[p]` for finite K/ℚ_p, cited to PadicPeriodRings §1.1 | supplier §1.1 now over general K | §1.1 builds the action on `C_K` by `UniformSpace.Completion.map` with joint continuity, and names the `PadicComplex` specialization through §2.1 | README: extension by continuity `UniformSpace.Completion.map σ`, jointly continuous | The finite case is the stated specialization; citation holds | none |
| §3.5 bounded denominators (N01) | p=2, f=YZ | YZ−(X+Y)Z+X(Y+Z)−XY=0; primitive ±X²/2, in `2⁻¹O_C{X}` and not in `O_C{X}` | README bound `|a_k| ≤ p|b_(i,k−i)|`: k=2, i=1, |a_2| ≤ 2·1 | True and sharp at p=2; no period ring enters | N01 |

- Cross-roadmap citations resolved at this head: all citations of PadicPeriodRings in the README (§§1.1, 1.1–1.2, 2.1–2.8, 2.8, 3.1, 3.1–3.3, 5.1–5.6, 7.1, 7.1–7.4, Layers 2–3) against the headings and text of §§1.1, 1.2, 2.1, 2.8, 3.1, 3.3, 5.1, 7.1, 7.4; no "6.1–6.3" and no old numbering remains. PadicHodgeTheory §§0.3, 4.4 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.2 exist at this head.
- Source locators checked (sample target 0.8, the only sampled target in a changed passage): Colmez12 Lemme 1.3, printed pp. 111–112 (Colmez12 lines 103–109); Colmez12 Théorème 3.1, printed p. 117 (line 294); CN25 Proposition 2.13(ii), p. 11 (CN25 line 493). The other fourteen sampled targets fall in no changed passage.
- Record: same layers (0–6), sections and items as the README at the merge base; the folder's change against the base is 23 lines of citations; nothing removed, renumbered or reduced.
- Dependency check: `depcheck: 45 roadmaps, 200 edges, 0 problem(s)`; no UPWARD or CYCLE line. The declared gap gap:G-HOM is unchanged; the acceptance is conditional on it as before.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` (unchanged) gives two `sorry` warnings (lines 62, 83) and nothing else; the three elaborated signatures have no lost binder.
- Changes outside the roadmap folders the pull request owns: none.
- Pull request text: the title and description concern PadicPeriodRings; for this folder they state updated citations with no Lean change, which the diff confirms. No sentence is contradicted by this folder at this head.

Overlap check: read PadicPeriodRings, PadicHodgeTheory, VectorBundlesAndIsocrystals (each at this head) and CstConjectureForDaggerVarieties (main); nothing shared. No other open pull request changes this roadmap and no cited id is dropped.

Source independence: changed passages only; the 18 changed lines are section citations and two locators with no prose from a source, so 0 passages to compare; no layer added, removed or reordered, so the contents comparison of the earlier review (largest share CN25) stands: independent.

Research link: Layers 0–1 are Fontaine's theory of almost `C_p`-representations (Fontaine, 2003); Layers 2–6 are the Topological Vector Spaces, quasi-Banach–Colmez spaces and period-valued height of Colmez–Nizioł (2025), used for their `C_st`-conjecture; README Summary and sources Fontaine03, CN25.

## Not verifiable

- The item numeral "(iii)" of Colmez12 Théorème 3.1 (§0.8): the text is an OCR of a scan and prints the density item's numeral unreliably; the statement itself was read on printed p. 117, between items (i) and (iv).

## Source issues

- none

## For the human reviewers

- none
