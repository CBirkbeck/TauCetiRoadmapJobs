# Review of VectorBundlesAndIsocrystalsPartII (pull request #4656 at 4e8b9f1)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `4c02328`: the `*Needs:*` line of §3.5 no longer lists PadicPeriodRings, which the bounded-denominator lemma never used, and PadicPeriodRings §3.1 now carries the Colmez–Nizioł locator and the printed pages that §0.8 has on main. Both remarks of the previous review are repaired and no finding remains. There are no small corrections and no format notes; nothing new is left for a human to decide.

## Previous findings

- C01 — repaired: the sources line of PadicPeriodRings §3.1 now reads "Proposition 3.6 (p. 119) and Theorem 3.1(iii) (p. 117) … See also Colmez–Nizioł, Proposition 2.13(ii), p. 11 of the author manuscript, for the statement over general `K`."
- N01 — repaired: line 585 reads "*Needs:* §3.1; LocallyAnalyticDistributions §0.0."

## Verified sound

The diff changes one `*Needs:*` line and no statement; the rows are for §3.5, whose line changed, and for §0.8 as it cites the changed sources line of PadicPeriodRings §3.1.

| Statement | Instances tried | Computed value | Comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §3.5: an additive analytic two-cocycle `f ∈ O_C{Y,Z}` is the coboundary of `u ∈ p⁻¹O_C{X}` | f = c; f = YZ; k = p; k = p², i = p; k = 6, p = 2, i = 1; k = 6, p = 3, i = 1 | u = −c gives −c+c+c = c; u = X²/2 gives YZ; v_p(binom(p,1)) = 1; v_p(binom(p²,p)) = 2−1 = 1; v_2(binom(6,1)) = 1; v_3(binom(6,1)) = 1 | README: `\|a_k\| ≤ p\|b_(i,k−i)\|` with i = 1 or p^(r−1); CN25 Lemma 4.13: u ∈ p⁻¹O_C{X} | Agree; `b_(i,k−i) = binom(k,i)·a_k` has valuation defect at most 1 | none |
| §3.5 `*Needs:*` after the change: §3.1 and LocallyAnalyticDistributions §0.0 only | inputs of statement, route and Checks, item by item | Statement and route use `O_C{Y,Z}`, Banach coefficients, Taylor coefficients, a binomial valuation; no period ring, no Galois action, no `t` | Removed item: PadicPeriodRings §§3.1–3.3, 5.1–5.6, 7.1–7.4 (de Rham, crystalline periods, fixed fields) | Nothing of the removed sections is used; the line is now exact | none |
| §0.8: density of `ι(K̄)` in `B_dR⁺`, from PadicPeriodRings §3.1 (sources line changed) | pages of the three locators against the texts | Colmez12: article begins p. 109, Proposition 3.6 on the 11th page = p. 119, Theorem 3.1 on the page headed 117; CN25 Proposition 2.13 on p. 11 | §3.1: "Proposition 3.6 (p. 119) and Theorem 3.1(iii) (p. 117)"; "Proposition 2.13(ii), p. 11" | All three agree; main's locators of §0.8 are all in §3.1 | none |

The rows for all other statements stand as in the previous review, of `4c02328`.

- Source locators read: CN25 Lemma 4.13 and its proof, p. 24 (CN25 lines 1155–1168): hypotheses and conclusion as §3.5 states them; CN25 Proposition 2.13 (CN25 line 492, p. 11); Colmez12 Proposition 3.6 (Colmez12 line 379) and the page headed 117 (Colmez12 line 291). Sample: of the fifteen targets only 3.5 lies in a changed passage. The README flags no locator as unverified.
- Cross-roadmap citations resolved: LocallyAnalyticDistributions §0.0 exists on main ("Nonarchimedean topology, exact categories and completed tensors"); the Layer 3 Dependencies line still lists PadicPeriodRings for §3.2, so no supplier of the roadmap is dropped.
- Changes outside the folder since `4c02328`: the sources line and a reference of PadicPeriodRings §3.1 (C01's repair) and one clause of the PadicPeriodRings contract of CstConjectureForDaggerVarieties ("This roadmap's §5.1"); both belong to folders of this pull request. No change outside its own folders.
- Record: layers 0–6 and all headings as at the merge base; §0.8 keeps its number and title and cites PadicPeriodRings §3.1, as decided.
- Dependency check: `depcheck: 50 roadmaps, 202 edges, 0 problem(s)`; no UPWARD or CYCLE line. The declared gap gap:G-HOM is unchanged; the acceptance is conditional on it.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` (unchanged): two `sorry` warnings (lines 62, 83), nothing else; the three elaborated signatures have no lost binder.
- Pull request text: title and description read against this head; no sentence contradicted by this folder; the §0.8 move is stated, and the change of one `*Needs:*` line needs no mention.

Overlap check: read PadicPeriodRings, PadicHodgeTheory, VectorBundlesAndIsocrystals (each at this head) and CstConjectureForDaggerVarieties (main and this head); the lift of `K̄` and its density are owned by PadicPeriodRings §3.1 by decision of the human reviewers and cited here; nothing else shared. No other open pull request changes this roadmap and no cited id is dropped.

Source independence: changed passages only; 2 passages (the route and `*Needs:*` line of §3.5, the sources line of PadicPeriodRings §3.1) compared with 2 sources (CN25 Lemma 4.13 and proof, Colmez12 §3), none shared; no layer added, removed or reordered, so the contents comparison of the earlier review (largest share CN25) stands: independent.

Research link: Layers 0–1 are Fontaine's theory of almost `C_p`-representations (Fontaine, 2003); Layers 2–6 are the Topological Vector Spaces, quasi-Banach–Colmez spaces and period-valued height of Colmez–Nizioł (2025), used for their `C_st`-conjecture; README Summary and sources Fontaine03, CN25.

## Not verifiable

- The item numeral (iii) of Colmez12 Théorème 3.1 is unreliable in the OCR of the scan; the page (117) and the density statement on it were read.

## Source issues

- **Misprint** in CN25 at the proof of Lemma 4.13, p. 24: the source says to take the index `i = p^r` with `r = v_p(k)`, which is not below `k` when `k` is a power of `p`; it should be `i = p^(r−1)`, where the binomial coefficient has valuation 1; affects nothing.

## For the human reviewers

- The decisions on PadicPeriodRings numbering and on the move of §0.8 to PadicPeriodRings §3.1 were applied; §3.1 carries the lift, the density, all five Checks and now every source locator of main's §0.8.
