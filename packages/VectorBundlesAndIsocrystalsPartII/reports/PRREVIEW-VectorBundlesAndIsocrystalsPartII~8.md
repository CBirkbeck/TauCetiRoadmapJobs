# Review of VectorBundlesAndIsocrystalsPartII (pull request #4656 at 4c02328)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `4d010d0`. The one finding of the previous review, that §0.8 hands its lift of `K̄`, the density theorem and their Checks to PadicPeriodRings §3.1, is settled by a decision of the human reviewers; §3.1 at this head states the lift with existence, uniqueness and Galois equivariance, the density theorem for the general base field, and all five Checks that §0.8 has on main, the fifth having been added in this change. No finding remains. There are one small correction (a source locator of main's §0.8 that §3.1 does not carry) and one format note, neither blocking; nothing new is left for a human to decide.

## C01 — PadicPeriodRings §3.1 does not carry the CN25 locator that §0.8 on main gives for the density over a general base field

On main, §0.8 supports the density of `ι(K̄)` by "Colmez12, Théorème 3.1(iii), p. 117; CN25, Proposition 2.13(ii), p. 11". The sources line of PadicPeriodRings §3.1 (line 433) has Colmez's Lemma 1.3, pp. 111–112, Proposition 3.6 and Theorem 3.1(iii), and Astérisque 223, Theorem 1(iii), but no page for Theorem 3.1(iii) and no citation of CN25 at all; that locator now survives only in the supplier contract of CstConjectureForDaggerVarieties (line 1002). CN25 §2.3 is where the statement is recorded as valid for arbitrary `K` (CN25 line 489–495), which is the generality §0.8 and §0.9 of this roadmap rely on; Colmez's own setting, a finite extension of `W(k)[1/p]` with `k` perfect (Colmez12 line 137), is the same class, so no stated result is affected. Adding "CN25, Proposition 2.13(ii), p. 11" and "p. 117" to the sources line of §3.1 would complete the move.

## N01 — The `*Needs:*` line of §3.5 still lists PadicPeriodRings §§3.1–3.3, 5.1–5.6, 7.1–7.4, though the bounded-denominator lemma uses only `O_C{Y, Z}` and a binomial valuation

Carried from the two previous reviews (untouched text, line 585). The line would be exact without the PadicPeriodRings item.

## Previous findings

- R01 — repaired: settled by a decision of the human reviewers
- C01 — repaired: the description now reads "§3.1 takes over the general-base algebraic-closure lift `K̄→B_dR⁺`, Colmez's theorem on density in the inverse-limit topology, and their checks from VectorBundlesAndIsocrystalsPartII §0.8 … That section now cites §3.1."
- N01 — repaired: line 168 reads "Use the canonical `G_K`-equivariant lift `ι:K̄→B_dR⁺` of `K̄⊂C` and Colmez's theorem that its image is dense …".
- N02 — not repaired: line 585 reads "*Needs:* §3.1; LocallyAnalyticDistributions §0.0; PadicPeriodRings §§3.1–3.3, 5.1–5.6, 7.1–7.4." Written again as N01.

## Verified sound

The diff changes the notation of one sentence (§0.8) and no statement; the rows are for §0.8 as it cites PadicPeriodRings §3.1, whose text changed outside the folder.

| Statement | Instances tried | Computed value | Comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §0.8: canonical `G_K`-equivariant lift `K̄ → B_dR⁺`, from PadicPeriodRings §3.1 | K=ℚ_p, x=√p; K₀-algebra versus K-algebra uniqueness | X²−p: two simple roots ±√p in C, two Hensel lifts; residue selects one; g(ι√p) has residue −√p, equals ι(g√p). K₀-uniqueness implies K-uniqueness | §3.1: unique `K₀`-algebra lift, theta identity, equivariance, finite-extension compatibility; main §0.8: unique `K`-algebra lift | Same map; nothing of main's statement lost | none |
| Uniqueness needs the algebra condition (fifth Check of main, now in §3.1) | K=ℚ_p, transcendence basis element x ↦ ι(x)+ξ, ξ generating J | Nonzero polynomials in the basis have nonzero residue, so are units; Hensel extends over the algebraic extension; map differs at x by ξ≠0, same residue | main §0.8 Check: x ↦ canonical image plus t | Same example (t generates J); Check true and present | none |
| §0.8: density of `ι(K̄)` in `B_dR⁺` for the inverse-limit topology, from §3.1 | modulo J; K for K̄; modulo J² | mod J: K̄ dense in C; K complete, closed, proper in C, not dense; class in J/J² has residue 0, so residue density is insufficient | §3.1 density paragraph, general K, topology of §3.2; CN25 Prop. 2.13(ii) for arbitrary K; Colmez12 Thm 3.1(iii) | Supplier states it at this README's generality; CN25 locator absent from §3.1 | C01 |
| Base field of §3.1 against main's §0.8 | read both conventions | §3.1: characteristic zero, complete discrete valuation, arbitrary perfect residue field, p=2 included | main §0.8: complete discretely valued, characteristic zero, perfect residue field | Equal generality | none |

The rows for all other statements stand as in the previous review, of `4d010d0`.

- Decision on §0.8 applied and checked: PadicPeriodRings §3.1 has existence (Hensel lifting, union over finite `L/K`), uniqueness, `G_K`-equivariance, the density theorem, and five Checks matching the five of main (roots of `X²−p` with equivariance; algebra condition; modulo `J`; `K` closed; `J/J²`). Locators: Colmez Lemma 1.3, pp. 111–112, and Theorem 3.1(iii) present; CN25 Proposition 2.13(ii) and the page of Theorem 3.1(iii) not (C01).
- Citations of the lift or the density in the roadmaps this pull request changes: this README lines 168, 170, 183, 1142, 1198; PadicHodgeTheory line 87; CstConjectureForDaggerVarieties lines 1002 and 1006; all name PadicPeriodRings §3.1. CstConjectureForDaggerVarieties §5.1 now takes density through this roadmap's §0.9, as the description says.
- Source locators read: CN25 Proposition 2.13 (CN25 lines 489–495, "K is arbitrary"); Colmez12 standing hypotheses (Colmez12 line 137). Sample: of the fifteen targets only 0.8 lies in a changed passage. The README flags no locator as unverified.
- Record: layers 0–6 and all headings as at the merge base; §0.8 keeps its number and title and cites §3.1, as decided.
- Dependency check: `depcheck: 49 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line. The declared gap gap:G-HOM is unchanged; the acceptance is conditional on it.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` (unchanged): two `sorry` warnings (lines 62, 83), nothing else; the three elaborated signatures have no lost binder.
- Changes outside the roadmap folders the pull request owns: none.
- Pull request text: title and description read against this head; no sentence contradicted by this folder and the §0.8 move is now stated.

Overlap check: read PadicPeriodRings, PadicHodgeTheory, VectorBundlesAndIsocrystals (each at this head) and CstConjectureForDaggerVarieties (main and this head); the lift of `K̄` and its density are owned by PadicPeriodRings §3.1 by decision of the human reviewers and cited here; nothing else shared. No other open pull request changes this roadmap and no cited id is dropped.

Source independence: changed passages only; 2 passages (the sentence of §0.8 and the added Check and sources line of PadicPeriodRings §3.1) compared with 2 sources (CN25 Proposition 2.13, Colmez12 §1), none shared; no layer added, removed or reordered, so the contents comparison of the earlier review (largest share CN25) stands: independent.

Research link: Layers 0–1 are Fontaine's theory of almost `C_p`-representations (Fontaine, 2003); Layers 2–6 are the Topological Vector Spaces, quasi-Banach–Colmez spaces and period-valued height of Colmez–Nizioł (2025), used for their `C_st`-conjecture; README Summary and sources Fontaine03, CN25.

## Not verifiable

- The printed page of Colmez12 Théorème 3.1(iii) was taken from the README on main (p. 117) and the previous review's reading; the item numeral is unreliable in the OCR of the scan.

## Source issues

- none

## For the human reviewers

- The decisions on PadicPeriodRings numbering and on the move of §0.8 to PadicPeriodRings §3.1 were applied; §3.1 carries the lift, the density and all five Checks. One locator of main (CN25 Proposition 2.13(ii)) is not in §3.1: C01.
