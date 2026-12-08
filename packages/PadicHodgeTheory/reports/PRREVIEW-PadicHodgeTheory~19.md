# Review of PadicHodgeTheory (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `d71f6a3`. The previous report had no finding; its small correction (the undefined `P₀` of §3.1) and the three wording slips of its format note are all repaired, and the repairs agree with PadicPeriodRings §§2.5, 5.5 and 7.2 at this head. No finding, no small correction and no format note remain. One movement of ownership stays noted for the human reviewers.

## Previous findings

- C01 — repaired: line 577 now reads "has `a∈P₀ˣ`, where `P₀=W(k̄)[1/p]` is the completed maximal unramified extension of `K₀`, and is a crystalline unit"; the supplier's §7.2 defines `P₀` the same way.
- N01 — repaired: line 215 reads "the image of `u_π` under the embedding for that branch"; line 577 has one import sentence for §7.2; line 940 cites "PadicPeriodRings §2.5’s completed unramified descent".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §3.1 (line 577): a stable-line period in `B_cris`/`B_st` has `a∈P₀ˣ`, `P₀=W(k̄)[1/p]` the completed maximal unramified extension of `K₀` | `K=ℚ₃`, η unramified, Frobenius value 4 (the Check of line 584); wrong reading `P₀=K₀`; wrong reading `P₀=K₀^nr` | `σ(b)=4b` solvable in `W(F̄₃)ˣ` (4 a unit); orbit `{4ⁿb}` infinite, so `b∉ℚ₃` and `b` not algebraic over `ℚ₃`; `W(F̄₃)/3ⁿ=∪W_n(F_{3^m})`, so `W(F̄₃)[1/3]` is the completion of `ℚ₃^nr` | holds; the clause excludes both wrong readings; equals supplier §7.2's `P₀` |
| §0.5 (line 215): under the embedding for the branch `c`, `u_π↦log_dR([π^♭]/π)+log_K(π)`, `log_K(π)=(c+log v)/e` | `π^e=p·v`; `K=ℚ_p(√p)`, `v=1`, `e=2` | `e`·image = `log_dR([p^♭]/p)+c+` a unit logarithm of `[v^♭]/v`; for `√p`: `2·image(u_π)=image(u)` exactly, `log_K(√p)=c/2`; `N(u_π)=−1/e` | agrees with supplier §5.5 (`u_π↦log_dR([π^♭]/π)+ℓ_c(π)`) |
| §5.3 (line 940): completed unramified descent cited as PadicPeriodRings §2.5 | supplier §2.5 at this head; rank one `R′(η)`, `η(Frob)=1+p`; `M=R′^r`, `r=0` | §2.5 states `R′⊗_R M^{G_k}≅M` for finitely generated `R′`-modules with continuous semilinear action; rank-one invariant line has a unit generator; `r=0` gives `0≅0` | the section states what is cited; §§2.1–2.4, 2.6–2.8 do not |

The rows for untouched statements stand as in the previous review, of `d71f6a3`.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; as in the previous review, the stable-period-line classification and unit statements are owned by PadicPeriodRings §7.2 and imported by §3.1 here, the full logarithm on `K̄ˣ` is owned by §0.5 here with the supplier's §5.5 taking only the constant `c`; nothing else shared, and the change moves no ownership.

Dependency check output: `depcheck: 45 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: changed passages only; 3 passages read (a clause defining `P₀`, a rephrased antecedent, a section number), none carries a source locator or wording a source could share, so 0 sources compared anew; largest share BC, about 33 of the README's locators, FO next with about 28 and not readable; contents not compared, since no layer is added, removed or reordered.

Research link: The README's summary and sources place the roadmap in Fontaine's period-ring theory and the comparison theorems: Scholze's de Rham comparison for rigid spaces, the crystalline and semistable comparisons (Tsuji; Colmez–Nizioł), Colmez–Fontaine's weakly admissible ⇒ admissible, and Coleman–Iovita's criterion for good reduction of abelian varieties. Rests on the README.

- Source locators checked against the text: none; the diff changes no locator and the seeded sample falls in no changed passage.
- Library declarations opened: none; no Lean changed.
- Cross-roadmap citations resolved: PadicPeriodRings §2.5 (completed unramified descent), §5.5 (branch interface, `u_π`), §7.2 (`P₀`, classification) read at this head.
- Merge base against head: 10 layers at both, no heading removed or added, no Lean declaration changed.
- Automatic checks: all passed on this head; elaboration of `Suggested.lean` exits 0 with `sorry` (line 70) the only warning.
- Changes outside the folder since `d71f6a3`: none.
- Pull request text: read against this head; its sentences on §7.2, on completed unramified descent at §2.5 and on the branch parameter `c∈K` match the head; no sentence contradicted, and the change needs no statement there.

## Not verifiable

- Fontaine, *Le corps des périodes p-adiques* (Astérisque 223), Theorem 4.2.4, p. 86, and §§4.3.2–4.3.3, pp. 87–89, cited in §0.5: no legal copy found (as in the previous review); not touched by this change.
- Fontaine–Ouyang, *Theory of p-adic Galois representations* (equation (6.9), p. 119, beside the changed sentence of §0.5; Def. 6.61 and Prop. 6.62, p. 143, beside that of §5.3): no legal copy found; not checked.

## Source issues

- none

## For the human reviewers

- **Decision applied.** The one changed citation of PadicPeriodRings (§2.5, README line 940) was checked against its new numbers (decision of 2026-12-08): it points to the section that states completed unramified descent; no old number was asked back.
- **Scope of the record.** At the merge base §3.1 proved the stable-period-line classification, §3.5 semistable ⇒ de Rham and §0.5 the tensor injectivity; at this head (README lines 577, 656, 223) all three are imported from PadicPeriodRings §§7.2, 7.3, 5.5, which this pull request also writes. The statements stay; their routes moved.
- **Not tested.** Fontaine–Ouyang, the second most cited source (about 28 locators against Brinon–Conrad's 33), could not be read legally; wording was compared with Brinon–Conrad only.
