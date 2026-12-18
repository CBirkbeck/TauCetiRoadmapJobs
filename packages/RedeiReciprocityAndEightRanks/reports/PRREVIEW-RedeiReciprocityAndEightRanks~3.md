# Review of RedeiReciprocityAndEightRanks (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `cb36662`. Accepted with no finding. The folder's text is the same as at the head the previous review read, and each changed passage was recomputed or reread against the source: the `m = 1` row of 4.4, the renamed parameter in 3.2, the new paragraph of 5.2 (`x² − 505y² = −1` insoluble, both quartic symbols at `5·101` zero, narrow class number of `ℚ(√505)` equal to 8), the shortened needs of 5.2 and the page locators of the References against arXiv v3. One small correction (to the description) and one format note remain from the previous review, neither blocking, and nothing is left for a human to decide.

## C01 — The description's row for this roadmap does not mention the shortened "Prior formalization" paragraph

The row lists every other change to the folder, so a reader takes the scope section to be untouched; it loses its clause on what a search for Lean "Rédei" declarations returned (Scope and ownership, lines 549–550). One sentence added to the row would cover it: "The Prior formalization paragraph no longer reports what a search for Lean 'Rédei' declarations returned."

## N01 — The new paragraph of 5.2 gives no locator for its two background facts and no computation for the non-solubility at 505

Equations (17) and (20) of [St], p. 6, are the equation and the equivalence of its integral solubility with total reality of the narrow Hilbert class field; citing them at lines 496–498 (and in the References entry) would let a reader check those sentences. In the sentence on `D = 505` (lines 499–501) the non-solubility is the one claim without its computation; "(the fundamental unit is `809 + 36√505`, of norm `1`)" would supply it.

<details>
<summary>What was checked</summary>

The automatic checks passed on this head; none was set aside. Every supplier this roadmap cites stands earlier in the merge order and no citations form a cycle, so nothing holds the merge back behind a later roadmap. `Suggested.lean` is not changed by the pull request; it elaborates with 13 `sorry` warnings and nothing else. The pull request changes nothing outside this folder except the fourteen other roadmap folders it revises, each with a review of its own. No other roadmap cites this one.

Remarks of the previous review, at this head:
- C01 (the description's row omits the Prior formalization change): not repaired; the row is unchanged. Raised again as C01.
- N01 (no locator and no computation in the 5.2 paragraph): not repaired; lines 496–501 are unchanged. Raised again as N01.

Not verifiable: the journal version of [St], whose page numbers were not compared (the README cites arXiv v3, which was read).

</details>

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.2 dyadic lemma (letter `t`) | `t` a unit, `t ∈ πO`, `t ∈ π²O` | `η + η' = −2`, `ηη' = −π³s`: `N(1+tη) = 1 − 2t − t²π³s`; leading terms `1+π²·`, `1+π³·`, `1+π⁴·` | identity holds; `t` clashes with no other letter of 3.2 | none |
| 4.4 row of `m = 1` | `𝔪 = (1)` | class trivial, `φ₈(0) = 0`, `j(0) = 0`; `redeiValue F 1` = empty sum plus `archDefect F 1 = 0` (1 > 0) | both sides 0 | none |
| 4.4 formula at `D = 505` | second-kind `e = 5, 101` | 60 reduced forms in 8 cycles: `h⁺ = 8`, 2-rank 1, so `Cl⁺ ≅ ℤ/8`, `rk₄ = rk₈ = 1`; rows `(101/5)₄ = 0`, `(5/101)₄ = 0` | matrix rank 0, `rk₈ = 1 − 0` | none |
| 5.2 remark at `D = 505` | `5·101` | `5²⁵ ≡ 1 mod 101`; `101 ≡ 1 mod 5`; `√505 = [22; 2, 8, 2, 44]`, period 4; least solution `809² − 505·36² = +1` | every claim true; sum of symbols 0, equation insoluble | N01 |
| 5.2 remark: soluble ⇔ unit of norm −1 ⇔ narrow Hilbert class field totally real | `D = 505`; `d ≡ 5 mod 8` | `505 ≡ 1 mod 8`: `x² − 505y²` never `±4` with odd `x, y`; for `d ≡ 5 mod 8` the cube of the unit keeps norm −1; St (17), (20), St line 263, line 287 | holds | N01 |
| 5.2 route without §3.5 | each equality of the chain | St p. 25 (St line 1297–1300) uses 7.10, linearity in the third argument, reciprocity, Def. 7.1; `[d₁,d₂,d₂] = [d₂,d₂,d₁]` by §3.3 | §3.5 not used | none |
| 5.2 statement (unchanged) against its Check | `D = 205` | `5¹⁰ ≡ −1 mod 41`: symbols `1 + 0 = 1`; field not totally real | consistent with the new remark (necessary condition fails) | none |
| References, page locators | every changed entry | Cor. 7.4 p. 17; Lem. 7.7, Def. 7.8, (44) p. 18; Thm 7.9, Prop. 7.10 p. 19; (48) p. 20; Lem. 8.1 pp. 21–22; Thm 1.1 p. 2; its proof, Cor. 8.2 p. 23; Thm 10.1 p. 25 | all match the printed pages of arXiv v3 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | ArithmeticStatisticsPartIV §3.10 | yes, on main | yes: `rk_{p^k}(A) = log_p #((A^{p^{k−1}})[p])` for finite abelian `A`, `k ≥ 1` | unchanged by this pull request |

- Source locators checked against arXiv v3 (printed page = page marker): 14 (the changed References entries, Theorem 10.1 with its proof, (17) and (20) on p. 6).
- Cross-roadmap citations in changed sections: 1 of 1 resolved on main.
- Library declarations: none in the changed text; `Suggested.lean` untouched (26 declarations, no binder lost).
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings, no other message.
- Record: 5 layers at the merge base, all kept with their titles; no heading or declaration removed.
- Changes outside the folder: none besides the folders this pull request revises.

Overlap check: read MultiquadraticPartII, NumberFieldArithmetic, GlobalQuadraticForms, ClassFieldTheory; nothing shared. The new remark of 5.2 states no target; MultiquadraticPartII mentions units of norm −1 only in its own examples.

Source independence: changed passages only. 5 passages compared with 1 source (the 5.2 remark against [St] p. 6 and p. 25, the 5.2 route against the proof of Theorem 10.1, the `m = 1` sentence of 4.4, the dyadic lemma of 3.2 against the proof of Lemma 8.1, the References entry): none shared beyond standard terms. Largest share: St, all locators. Arrangement not compared: no layer added, removed or reordered.

Research link: The symbol and its reciprocity law are those of Stevenhagen (2022), building on Rédei's symbol; the source says they underlie Smith's work on 2-power class groups and connect, through its Section 10, to Fouvry–Klüners (2010) on the negative Pell equation. Rests on the README and on St §1, §3 and §10.

Scope: mainstream mathematics — every headline is carried by Stevenhagen, Math. Proc. Cambridge Philos. Soc. (the journal reference is on the arXiv abstract page, 2021; the README gives vol. 172, 2022). The subject is the algebraic number theory of quadratic fields. The venue was verified on the arXiv abstract page.

## Not verifiable

- The journal version of [St]: not read. Every locator was checked in arXiv v3, which the README cites; whether the journal's pages agree is unchecked.

## Source issues

- none

## For the human reviewers

- none
