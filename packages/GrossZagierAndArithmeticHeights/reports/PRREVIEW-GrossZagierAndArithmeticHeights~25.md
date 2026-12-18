# Review of GrossZagierAndArithmeticHeights (pull request #7167 at 01b395a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7920d6c`. I checked the rewritten Local measures paragraph of the Conventions against Cai–Shu–Tian §2 and §3.2 and against AnalyticNumberTheoryPartII §5.3j at this head. I also checked the sentences after it that the insertion affects, the dependency order, the elaboration and the pull request's text. The new comparison is correct: the local factor is `N(𝔇_v)^(−1/2)`, the real places agree, and the global factor is `|d_F|^(−1/2)` for totally real `F`. There are no findings. There are three small corrections, one of them on untouched text, and two format notes, one of them on untouched text. One question is left for the human reviewers: whether the regenerated GRH lists should travel with this pull request.

## C01 — Over ℚ, and at every place unramified over ℚ_p, the source's measure is the measure of §5.3j, which "it is not the measure" denies

A reader on the classical route over ℚ would look for a conversion factor that is in fact 1. The new sentence says that `d^×a` "is not the measure d^×x_v of AnalyticNumberTheoryPartII §5.3j". By the very next sentence the two differ only by `N(𝔇_v)^(−1/2)`. That factor is 1 whenever `F_v/ℚ_p` is unramified, so for `F = ℚ` the two measures agree at every place: Cai–Shu–Tian's `ψ_p` has conductor `ℤ_p` (cst line 807), so `da(ℤ_p) = 1` and `d^×a = (1−p^(−1))^(−1)da/|a| = d^×x_p`. They also agree on `𝔸_ℚ^×`, since `|d_ℚ|^(−1/2) = 1`.

A wording that would be true: "it differs from the measure d^×x_v of AnalyticNumberTheoryPartII §5.3j, which gives O_v^× volume 1, by the factor below; the two agree where F_v/ℚ_p is unramified, and so everywhere when F = ℚ."

## C02 — After the insertion, "Their products give the global volumes 2L(1,η) … and 2" reads as products of `d^×a` and of §5.3j's measure

The sentence now follows "so for totally real F the product of the d^×a over all places is |d_F|^(−1/2) times §5.3j's measure on 𝔸_F^×". "Their" therefore points at measures on `F_v^×` and `𝔸_F^×`. The volumes `2L(1,η)` of `K^×\K_𝔸^×/𝔸^×` and `2` of `B^×\B_𝔸^×/𝔸^×` belong to the products of the quotient measures on `K_v^×/F_v^×` and `B_v^×/F_v^×` (CST §2, p. 14, cst lines 824–827). Before the change, that was the antecedent. Either name it ("The products of the quotient measures on L^×/F_v^× give …"), or move the two new sentences after the sentence on the unramified volume `= 1`.

## C03 — Untouched text: README, Conventions (line 29) and §4.7 (line 1397): the volume normalization and Lemma 3.5 are in Cai–Shu–Tian §3.2, not §3.3

A reader who opens §3.3 (Test vector spaces) will not find them. In arXiv v2, §3.2 "Local orders of quaternions" begins at cst line 1369. The normalization `Vol(GL₂(O)) = L(2,1)⁻¹|δ|²`, `Vol(O_B^×) = L(2,1)⁻¹(q−1)⁻¹|δ|²` is at cst line 1453, and Lemma 3.5 is at cst line 1455, both on printed p. 23. §3.3 begins at cst line 1486, on p. 24, as the contents list (cst line 21) also says. Read "§3.2, p. 23" in both places. The pages are already right.

## N01 — The same paragraph uses `d^×x` for the source's measure on `L^×` and `d^×x_v` for §5.3j's measure on `F_v^×`

Only a subscript separates the two. Writing "the measure of §5.3j" in words, or giving it a mark of its own, would remove the clash.

## N02 — Untouched text: README, throughout (97 locators on 34 lines, among them "cst line 808" and "cst line 1453" on line 29): line numbers of a text extraction stand beside the printed locators

No reader can resolve them. Each stands next to a theorem, section or printed page, which is enough on its own. They could be dropped in a separate pass.

## Verified sound

Adversarial table (the statements the diff adds, the statements its insertion affects, and the Lean headline):

| statement | instances tried | values computed (roadmap side / check side) | result | change |
| --- | --- | --- | --- | --- |
| `d^×a` gives `O_v^×` volume `\|δ\|^(1/2)=N(𝔇_v)^(−1/2)` | ℚ₂; ℚ(√2) above 2 (`N𝔇_v=8`); ℚ(√5) above 5 (`N𝔇_v=5`) | ℚ₂: `2·½·1=1`; ℚ(√2): `2·½·8^(−½)=8^(−½)`; ℚ(√5): `5^(−½)` / `N(𝔇_v)^(−½)`: 1, `8^(−½)`, `5^(−½)` | agrees | none |
| `d^×a = N(𝔇_v)^(−1/2)·d^×x_v` (§5.3j) | same three places, mass of `O_v^×` | `1`, `8^(−½)`, `5^(−½)` against §5.3j's mass 1 each; ratio `N(𝔇_v)^(−½)` | agrees; ratio 1 over ℚ (C01) | C01 |
| real place: `d^×a = da/\|a\| = d^×x_v` | CST `L(1,1_ℝ)=Γ_ℝ(1)`, `ψ_∞=e^(2πia)` | `π^(−½)Γ(½)=1`; self-dual `da` is Lebesgue / §5.3j `dx/\|x\|` | agrees | none |
| global: `∏_v d^×a = \|d_F\|^(−1/2)·d^×x` (totally real `F`) | ℚ, ℚ(√2), ℚ(√5); ℚ(i) as a control | `1`, `8^(−½)`, `5^(−½)` / `\|d_F\|^(−½)`: 1, `8^(−½)`, `5^(−½)`; ℚ(i): `2^(−1)·Γ_ℂ(1)=1/(2π)`, not `\|d_F\|^(−½)=½` | agrees; "totally real" is needed | none |
| consistency with CST's `Vol(GL₂(O_v))=L(2,1_v)⁻¹\|δ\|²` | Iwasawa `dg=\|b\|dx d^×a d^×b dk`, `dk(U_v)=L(2,1_v)⁻¹\|δ\|^(½)` (cst line 884) | `\|δ\|^(½)·\|δ\|^(½)·\|δ\|^(½)·L(2)⁻¹\|δ\|^(½)=L(2)⁻¹\|δ\|²` / CST `L(2)⁻¹\|δ\|²` | agrees | none |
| global volumes `2L(1,η)` and `2` (affected by "Their") | CST §2, p. 14 | quotient measures on `K_v^×/F_v^×`, `B_v^×/F_v^×` / the sentence now reads as products of `d^×a` | statement true, antecedent displaced | C02 |
| unramified `O_(K_v)^×/O_(F_v)^×` volume 1 | `K_v/F_v` unramified, `δ`, `D` units, `q=2,3` | `(1−q^(−2))^(−1)(1−q^(−2))/((1−q^(−1))^(−1)(1−q^(−1)))=1` / 1 | agrees | none |
| Lean headline `canonicalHeightRat_exists_unique` (unchanged) | rank 0; a torsion point | rank 0: `ℚ⊗E=0`, so `q=0` is unique and `ĥ=0` on torsion; torsion `P`: `1⊗P=0`, `ĥ(P)=0=q(0)` | consistent | none |

Supplier citations of the changed passage:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, Local measures (README line 29) | AnalyticNumberTheoryPartII §5.3j (this head, line 657) | yes | yes: `d^×x_v=(1−q_v^(−1))^(−1)dx_v/\|x\|_v`, `O_v^×` mass 1, `dx/\|x\|` on ℝ, and the factors `N(𝔇_v)^(−1/2)` and `\|d_F\|^(−1/2)` | a comparison, not a consumed input; AnalyticNumberTheoryPartII is on `main` and earlier in the merge order |

Overlap check: read GrossZagierAndArithmeticHeightsPartII, RankOneConverse and MetaplecticAutomorphicForms on `main` and RationalTwoTorsionTwoConverse at its open head, and searched all roadmaps for the Cai–Shu–Tian multiplicative measure. Only this roadmap states that measure, and only as a convention. The standard multiplicative measure is owned by AnalyticNumberTheoryPartII §5.3j, which this text cites. Nothing else is shared. The other open pull requests that change this roadmap (#4629 and #5417) do not touch line 29.

- Source locators checked: Cai–Shu–Tian §2, p. 13 (cst lines 798–821: `ψ`, `da`, `d^×a`, `d^×x` on `L^×`); p. 14 (cst lines 824–827: global volumes); §1 (cst lines 168–171: completed `L(s,1_v)`); §2.1 proof (cst line 884: `U_v` volumes); §3.2, p. 23 (cst lines 1369, 1453–1455); contents list (cst line 21).
- Library declarations: none changed. `Suggested.lean` is unchanged since `7920d6c`.
- Cross-roadmap citations resolved: 1 (AnalyticNumberTheoryPartII §5.3j at this head).
- Dependency check: `depcheck: 42 roadmaps, 173 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on a copy of `Suggested.lean` with `#check @…` for its one declaration exits 0. The only warning is `declaration uses sorry`, and the elaborated type matches §0.2 and the earlier signature.
- Generated lists: the repository's generators, run in check mode at this head, report "Goals in sync: GRH (4227 items), LMFDB (1187 items)" and "Umbrellas in sync: GRH (133 members, 4069 items)".
- Added line: no hidden or bidirectional characters, no HTML comment and no gap wording.
- Pull request text: the sentence on this roadmap in the description agrees with the head. The description says that roadmaps on `main` are revised and that the GRH lists are regenerated.

Source independence: 2 changed passages (the two added sentences) compared with 1 source (Cai–Shu–Tian §2, pp. 13–14), changed passages only. They share nothing beyond formulas and the term "self-dual". The largest share of the changed line's locators is cst, 2 of 2. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the Layer 4 to Layer 8 period and height formulas are stated in the measures of Cai–Shu–Tian's explicit Gross–Zagier and Waldspurger formulae (2014). Those formulae make explicit Gross–Zagier (1986) and Yuan–Zhang–Zhang (2013), which are the roadmap's headline. This rests on the README's summary and Conventions and on Cai–Shu–Tian §2, which I read.

Scope: mainstream mathematics — Gross–Zagier, Invent. Math. 84 (1986) 225–320, verified on the source's first page; Cai–Shu–Tian, Algebra & Number Theory 8(10) (2014) 2523–2572, verified at the publisher's DOI page; the change adds no target, only a measure comparison; no cited author matches the pull request's author.

## Not verifiable

- The Yuan–Zhang–Zhang book's venue (Annals of Mathematics Studies 184, Princeton University Press, 2013) is taken from the README's reference entry. The source is settled as waived, and I did not open it.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders reported the GRH item list under `goals/` and the GRH target list under `umbrellas/`. Both are generator output, and the repository's generators report them in sync with this head.

## Source issues

- none

## For the human reviewers

- The pull request commits the regenerated `goals/GRH-items.md` and `umbrellas/GRH-targets.md`, which are in sync with the generators at this head and do not mention this roadmap. The goals workflow says authors need not regenerate them. Whether they stay in this pull request is yours to decide.
