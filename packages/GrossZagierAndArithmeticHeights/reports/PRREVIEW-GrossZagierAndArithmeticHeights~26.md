# Review of GrossZagierAndArithmeticHeights (pull request #7167 at 76264a5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7920d6c`. The folder is unchanged since the head the previous review read, so I recomputed the comparison in the rewritten Local measures paragraph of the Conventions against Cai–Shu–Tian §2 and §3.2 and against AnalyticNumberTheoryPartII §5.3j at this head, and re-ran the dependency check and the elaboration. The comparison is correct: the local factor is `N(𝔇_v)^(−1/2)`, the real places agree, and the global factor is `|d_F|^(−1/2)` for totally real `F`. There are no findings. The previous review's three small corrections (one on untouched text) and two format notes (one on untouched text) are not taken up at this head and are repeated below; none blocks. Nothing is left for a human to decide: the generated GRH lists no longer travel with this pull request.

## C01 — Over ℚ, and at every place unramified over ℚ_p, the source's measure is the measure of §5.3j, which "it is not the measure" denies

A reader on the classical route over ℚ would look for a conversion factor that is in fact 1. The added sentence in the Conventions (line 29) says that `d^×a` "is not the measure d^×x_v of AnalyticNumberTheoryPartII §5.3j". By the next sentence the two differ only by `N(𝔇_v)^(−1/2)`, which is 1 whenever `F_v/ℚ_p` is unramified. For `F = ℚ` Cai–Shu–Tian's `ψ_p` has conductor `ℤ_p` (cst line 807), so `da(ℤ_p) = 1` and `d^×a = (1−p^(−1))^(−1)da/|a| = d^×x_p` at every prime, and `|d_ℚ|^(−1/2) = 1` globally.

A wording that would be true: "it differs from the measure d^×x_v of AnalyticNumberTheoryPartII §5.3j, which gives O_v^× volume 1, by the factor below; the two agree where F_v/ℚ_p is unramified, and so everywhere when F = ℚ."

## C02 — After the insertion, "Their products give the global volumes 2L(1,η) … and 2" reads as products of `d^×a` and of §5.3j's measure

The sentence now follows "so for totally real F the product of the d^×a over all places is |d_F|^(−1/2) times §5.3j's measure on 𝔸_F^×", so "Their" points at measures on `F_v^×` and `𝔸_F^×`. The volumes `2L(1,η)` of `K^×\K_𝔸^×/𝔸^×` and `2` of `B^×\B_𝔸^×/𝔸^×` belong to the products of the quotient measures on `K_v^×/F_v^×` and `B_v^×/F_v^×` (CST §2, p. 14, cst lines 824–827), which was the antecedent before the change. Either name it ("The products of the quotient measures on L^×/F_v^× give …"), or move the two added sentences after the sentence on the unramified volume `= 1`.

## C03 — Untouched text: README, Conventions (line 29) and §4.7 (line 1397): the volume normalization and Lemma 3.5 are in Cai–Shu–Tian §3.2, not §3.3

A reader who opens §3.3 (test vector spaces) will not find them. In arXiv v2, §3.2 on local orders of quaternions begins at cst line 1369; the normalization `Vol(GL₂(O)) = L(2,1)⁻¹|δ|²`, `Vol(O_B^×) = L(2,1)⁻¹(q−1)⁻¹|δ|²` is at cst lines 1453–1454 and Lemma 3.5 at cst line 1455, both on printed p. 23; §3.3 begins at cst line 1486, on p. 24. Read "§3.2, p. 23" in both places. The pages are already right.

## N01 — The same paragraph uses `d^×x` for the source's measure on `L^×` and `d^×x_v` for §5.3j's measure on `F_v^×`

Only a subscript separates the two. Writing "the measure of §5.3j" in words, or giving it a mark of its own, would remove the clash.

## N02 — Untouched text: README, throughout (34 lines, among them "cst line 808" and "cst line 1453" on line 29): line numbers of a text extraction stand beside the printed locators

No reader can resolve them. Each stands next to a theorem, section or printed page, which is enough on its own. They could be dropped in a separate pass.

## Verified sound

Earlier findings: the previous review had none. Its remarks C01, C02, C03, N01 and N02 are not repaired (the folder has not changed since the head it read) and are repeated above.

Adversarial table (the statements the diff adds, the statements its insertion affects, and the Lean headline):

| statement | instances tried | values computed (roadmap side / check side) | result | change |
| --- | --- | --- | --- | --- |
| `d^×a` gives `O_v^×` volume `\|δ\|^(1/2)=N(𝔇_v)^(−1/2)` | ℚ₃; ℚ(√2) above 2 (`N𝔇_v=8`); ℚ(√5) above 5 (`N𝔇_v=5`) | `L(1,1_v)(1−q^(−1))·da(O_v)`: `1`, `8^(−½)`, `5^(−½)` / `N(𝔇_v)^(−½)`: `1`, `8^(−½)`, `5^(−½)` | agrees | none |
| `d^×a = N(𝔇_v)^(−1/2)·d^×x_v` (§5.3j) | the same three places, mass of `O_v^×` | `1`, `8^(−½)`, `5^(−½)` against §5.3j's mass 1 each | agrees; ratio 1 over ℚ | C01 |
| real place: `d^×a = da/\|a\| = d^×x_v` | CST `L(1,1_ℝ)=Γ_ℝ(1)`, `ψ_∞=e^(2πia)` | `π^(−½)Γ(½)=1`, self-dual `da` Lebesgue / §5.3j `dx/\|x\|` | agrees | none |
| global: `∏_v d^×a = \|d_F\|^(−1/2)·d^×x` (totally real `F`) | ℚ, ℚ(√2), ℚ(√5); a complex place as a control | `1`, `8^(−½)`, `5^(−½)` on both sides; complex place: `Γ_ℂ(1)·2dxdy/\|z\|=(1/π)·`§5.3j's, not 1 | agrees; "totally real" is needed | none |
| consistency with CST's `Vol(GL₂(O_v))=L(2,1_v)⁻¹\|δ\|²` | Iwasawa `dg=\|b\|dx d^×a d^×b dk`, `dk(U_v)=L(2,1_v)⁻¹\|δ\|^(½)` (cst line 884) | `\|δ\|^(½)·\|δ\|^(½)·\|δ\|^(½)·L(2)⁻¹\|δ\|^(½)=L(2)⁻¹\|δ\|²` / CST `L(2)⁻¹\|δ\|²` | agrees | none |
| global volumes `2L(1,η)` and `2` (affected by "Their") | CST §2, p. 14 | products of quotient measures on `K_v^×/F_v^×`, `B_v^×/F_v^×` / the sentence now reads as products of `d^×a` | statement true, antecedent displaced | C02 |
| unramified `O_(K_v)^×/O_(F_v)^×` volume 1 | `K_v/F_v` unramified, `δ`, `D` units, `q=2,3` | `(1−q^(−2))^(−1)(1−q^(−2))/((1−q^(−1))^(−1)(1−q^(−1)))=1` / 1 | agrees | none |
| Lean headline `canonicalHeightRat_exists_unique` (unchanged) | rank 0; a torsion point | rank 0: `ℚ⊗E=0`, `q=0` unique, `ĥ=0` on torsion; torsion `P`: `1⊗P=0`, `ĥ(P)=0=q(0)` | consistent | none |

Supplier citations of the changed passage:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, Local measures (README line 29) | AnalyticNumberTheoryPartII §5.3j (this head, line 657) | yes | yes: `d^×x_v=(1−q_v^(−1))^(−1)dx_v/\|x\|_v`, `O_v^×` mass 1, `dx/\|x\|` on ℝ, and the factors `N(𝔇_v)^(−1/2)` and `\|d_F\|^(−1/2)` | a comparison, not a consumed input; AnalyticNumberTheoryPartII is on `main` and earlier in the merge order |

Overlap check: read GrossZagierAndArithmeticHeightsPartII (its scope and ownership), HeegnerPointEulerSystems and ModularIwasawaMainConjectures on `main` for local measures, and searched every roadmap on `main` and at the open heads (RankOneConverse, RationalTwoTorsionTwoConverse and MetaplecticAutomorphicForms among them) for the formula `d^×a=L(1,1_v)da/|a|`; only this roadmap states the Cai–Shu–Tian measure, as a convention, and the standard measure is owned by AnalyticNumberTheoryPartII §5.3j, which this text cites. Nothing else is shared. The other open pull request that changes this roadmap (#4629) conflicts with this one only in other folders.

- Source locators checked: Cai–Shu–Tian §1 (cst lines 168–172: completed `L(s,1_v)`, the different); §2, p. 13 (cst lines 798–821: `ψ`, `da`, `d^×a`, `d^×x` on `L^×`); p. 14 (cst lines 824–827: global volumes); §2.1 (cst lines 883–886: `U_v` volumes); §3.2, p. 23 (cst lines 1369, 1453–1455); §3.3 heading (cst line 1486).
- Seeded sample: none of the fifteen sampled targets lies in the changed passage or is affected by it.
- Library declarations: none changed; `Suggested.lean` is unchanged since `7920d6c`.
- Cross-roadmap citations resolved: 1 (AnalyticNumberTheoryPartII §5.3j at this head).
- Dependency check: `depcheck: 47 roadmaps, 191 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with the single warning `declaration uses sorry` (line 43); the elaborated type of its one declaration matches §0.2. Every automatic check passed.
- Outside the folder: the pull request changes only its own roadmap folders; the generated GRH lists are no longer in its diff.
- Pull request text: the description's sentence on this roadmap ("keeps the measure of its source … `N(𝔇_v)^{−1/2}` times the standard measure locally and `|d_F|^{−1/2}` times it globally") agrees with the head; no heading, layer or declaration is removed.

Source independence: 2 changed passages (the two added sentences) compared with 1 source (Cai–Shu–Tian §2, pp. 13–14), changed passages only; nothing shared beyond formulas and the term "self-dual". Largest share of the changed line's locators: cst, 2 of 2. The arrangement was not compared: no layer is added, removed or reordered.

Research link: the Layer 4 to Layer 8 period and height formulas are stated in the measures of Cai–Shu–Tian's explicit Gross–Zagier and Waldspurger formulae (2014), which make explicit Gross–Zagier (1986) and Yuan–Zhang–Zhang (2013), the roadmap's headline. This rests on the README's summary and Conventions and on Cai–Shu–Tian §2, which I read.

Scope: mainstream mathematics — Gross–Zagier, Invent. Math. 84 (1986) 225–320, verified on the source's first page; Cai–Shu–Tian, Algebra & Number Theory 8(10) (2014) 2523–2572, verified at the publisher's DOI page; the change adds no target, only a measure comparison; no cited author matches the pull request's author.

## Not verifiable

- The Yuan–Zhang–Zhang book's venue (Annals of Mathematics Studies 184, Princeton University Press, 2013) is taken from the README's reference entry; the source is settled as waived and was not opened.

## Source issues

- none

## For the human reviewers

- none
