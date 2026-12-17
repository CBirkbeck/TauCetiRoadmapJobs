# Review of RedeiReciprocityAndEightRanks (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `cb36662`. Accepted with no finding. All six remarks of the previous review are repaired; the Pell remark is repaired without the locator it suggested. The new paragraph of 5.2 was recomputed and is correct: `x² − 505y² = −1` has no solution, both quartic symbols at `5·101` vanish, and the narrow class group of `ℚ(√505)` is cyclic of order 8, which also agrees with the eight-rank formula of 4.4. The route changes in 3.2, 4.4 and 5.2 and the corrected page locators were checked against arXiv v3. There is one small correction (to the description) and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — The description's row for this roadmap does not mention the shortened "Prior formalization" paragraph

The row lists every other change to the folder, so a reader would take the scope section to be untouched. In fact it loses its clause about what a search for Lean "Rédei" declarations returned (Scope and ownership, lines 549–550). Adding one sentence to the row would cover it: "The Prior formalization paragraph no longer reports what a search for Lean 'Rédei' declarations returned."

## N01 — The new paragraph of 5.2 gives no locator for its two background facts and no computation for the non-solubility at 505

Equations (17) and (20) of [St], p. 6, state that `x² − dy² = −1` is soluble in integers exactly when the fundamental unit has norm `−1`, and exactly when the narrow Hilbert class field is totally real. Citing them at lines 496–498, and adding "(17), (20) p. 6" to the References entry, would let a reader check those sentences. In the sentence on `D = 505` (lines 499–501), "`x² − 505y² = −1` has no integer solution" is the only claim given without its computation. "(the fundamental unit is `809 + 36√505`, of norm `1`)" would supply it.

<details>
<summary>What was checked</summary>

The automatic checks passed on this head; none was set aside. Every supplier this roadmap cites stands earlier in the merge order and no citations form a cycle (41 roadmaps and 141 citation edges read, no problem found), so nothing holds the merge back behind a later roadmap. `Suggested.lean` is not changed by the pull request. It was elaborated again and gives 13 `sorry` warnings and nothing else. The pull request changes nothing outside this folder except the fourteen other roadmap folders it revises, each of which has its own review. No other roadmap cites this one.

Earlier findings, at this head:
- C01 (four page locators): repaired. The entry now reads "Corollary 7.4 p. 17; Lemma 7.7 and Definition 7.8 p. 18; Theorem 7.9 and Proposition 7.10 p. 19; (44)–(48) pp. 18–20; … Theorem 1.1 p. 2, its proof and Corollary 8.2 p. 23", and each page matches arXiv v3.
- C02 (`m = 1` in the route of 4.4): repaired. The route now says "For `m = 1` both are zero (`[𝔪] = 0`, and `redeiValue F_e 1 = 0` by §3.1). For `m ≠ 1`, first … is admissible".
- C03 (the name "negative Pell criterion"): repaired, without the suggested locator (N01). The new text: "`F` totally real is a necessary condition for a solution, not a sufficient one".
- N01 (§3.5 unused): repaired. "*Needs:* §3.1, §3.3, §3.4, §4.3, §5.1.", "linearity in `c` (§3.1)", and the Dependencies line of Layer 5 now agree.
- N02 (the letter `c` reused): repaired. The text now reads "`N(1 + tη) = 1 − 2t − t²π³s`".
- N03 (a search reported in the text): repaired. The paragraph now ends "or eight ranks of class groups."

Not verifiable: the journal version of [St], whose page numbers were not compared (the README cites arXiv v3, which was read).

</details>

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.2 dyadic lemma (letter `t`) | `t` a unit; `t = πt₀`; `t = π²t₀` | `η+η' = −2`, `ηη' = −π³s` give `1 − 2t − t²π³s`; leading terms `1+π²`, `1+π³`, `1+π⁴`; `U⁽⁵⁾` squares | generates `U⁽²⁾`; `t` used nowhere else in 3.2 | none |
| 4.4 row of `m = 1` | Lean index set; St Def. 4.4 | `𝔪 = (1)`, class trivial, a square; `redeiValue F 1` = empty sum + `archDefect F 1 = 0`; `j(φ₈(0)) = 0`; `Art((1)) = 0` | both sides 0 | none |
| 4.4 formula at `D = 505` | `W = {1, 5, 101, 505}`; `e = 5, 101` | 8 cycles of reduced forms, 2-rank 1: `Cl⁺ ≅ ℤ/8`, `rk₄ = rk₈ = 1`; rows `(101/5)₄ = 0`, `(5/101)₄ = 0`, `[5,101,505] = 0` | rank `0 = 1 − 1` | none |
| 5.2 remark: integer solution ⇔ unit of norm −1 | `d ≡ 1 mod 8`, `d ≡ 5 mod 8`, `d` even | index `[O_Kˣ : ℤ[√d]ˣ] ∈ {1, 3}`, cube keeps norm `−1`; for 505, `x² − 505y² ≡ 0 mod 8`, never `±4` | holds; St (17), p. 6 | N01 |
| 5.2 remark: ⇔ narrow Hilbert class field totally real | `D = 205, 136, 505` | `P/P⁺ ≅ {±1}²/(signs of units)`, trivial iff a unit has norm −1; `h⁺ = 4, 4, 8`; `h = 2, 2, 4` | holds; St (20), p. 6 | N01 |
| 5.2 remark: necessary, not sufficient | 126 radicands `d < 4000`, two prime discriminants, second kind | 37 soluble, all with sum 0; 70 with sum 1, none soluble; 19 with sum 0 insoluble, all with `8 ∣ h⁺` | as stated | none |
| 5.2 remark at `D = 505` | `5·101` | `505 ≡ 1 mod 4`; `(101/5) = (5/101) = 1`; `5²⁵ ≡ 1 mod 101`; `101 ≡ 1 mod 5`; `√505 = [22; 2, 8, 2, 44]`; `809² − 505·36² = 1` | every claim true | N01 |
| 5.2 route without §3.5 | each step of the chain | St p. 25 uses linearity in the third argument and reciprocity; `[d₁,d₂,d₂] = [d₂,d₁,d₂] = [d₂,d₂,d₁]` by §3.3 | §3.5 not used | none |
| 5.2 statement (unchanged) against the remark | `D = 205`, `136` | `5¹⁰ ≡ −1 mod 41`: sum `1+0`; `2⁴ ≡ −1 mod 17`: sum `1+0`; periods of `√205`, `√34` are 8, 4: insoluble | consistent | none |
| References, page locators of [St] | changed and kept entries | Cor. 7.4 p. 17; Lem. 7.7, Def. 7.8, (44) p. 18; Thm 7.9, Prop. 7.10 p. 19; (48) p. 20; Thm 1.1 p. 2; its proof, Cor. 8.2 p. 23 | all match printed pages | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | ArithmeticStatisticsPartIV §3.10 | yes, on main | yes: `rk_{p^k}(A) = log_p #((A^{p^{k−1}})[p])` for finite abelian `A`, `k ≥ 1` | written out as `twoPowRank` |

- Source locators checked against arXiv v3 (its printed pages match the page markers): 28. These are every locator of the References entry, plus (17) and (20) on p. 6, (23) on p. 8 and Definition 4.4 on p. 9.
- Tau Ceti declarations opened at the pin: 6 (`hilbertSymbol`, `hilbertSymbol_eq_one_iff_exists_norm_eq`, `hilbertSymbol_productFormula`, `narrowHilbertClassArtinEquiv`, `isSquare_iff_forall_genusCharFunNarrowClassGroupHom_eq_one`, `sq_eq_one_iff_exists_map_ringOfIntegersQuadraticConj_eq_self`). The statements of `eightRank_eq` and `isTotallyReal_iff` were read against 4.4 and 5.2.
- Cross-roadmap citations in changed sections: 1 of 1 resolved. For the Pell remark, ArithmeticStatisticsPartV §3.31, MultiquadraticPartII (the Check at `d = 34`) and ClassicalArithmeticCompletion §§4.9, 4.26 were read. None states solubility as equivalent to total reality, so there is nothing to cite and no second owner.
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings, no other message.
- Changes outside the folder: none besides the fourteen folders this pull request revises.

Overlap check: read MultiquadraticPartII, NumberFieldArithmetic, GlobalQuadraticForms, ClassFieldTheory and ArithmeticStatisticsPartV; nothing shared. The new remark states nothing that another roadmap owns and states no target.

Source independence: changed passages only. 5 passages were compared with 1 source: the 5.2 remark against [St] pp. 6 and 25, the `m = 1` sentence of 4.4 against Definition 4.4 on p. 9, the dyadic lemma of 3.2 against the proof of Lemma 8.1 on p. 22 (the source argues by conductors), the 5.2 route against the proof of Theorem 10.1 on p. 25, and the References entry. No shared wording beyond standard terms. Largest share: St, all locators. Arrangement not compared, since no layer is added, removed or reordered.

Research link: The symbol and its reciprocity law are those of Stevenhagen (2022), building on Rédei's symbol. The source says they underlie Smith's work on 2-power class groups and connect, through Section 10, to Fouvry–Klüners (2010) on the negative Pell equation. This rests on the README and on St §1, §3 and §10.

Scope: mainstream mathematics — every headline is carried by Stevenhagen, Math. Proc. Cambridge Philos. Soc. (the journal reference is on the arXiv abstract page, 2021; the README gives vol. 172, 2022). The subject is the algebraic number theory of quadratic fields. The venue was verified on the arXiv abstract page.

## Not verifiable

- The journal version of [St]: not read. Every locator was checked in arXiv v3, which the README cites, so whether the journal's pages agree is unchecked.

## Source issues

- none

## For the human reviewers

- none
