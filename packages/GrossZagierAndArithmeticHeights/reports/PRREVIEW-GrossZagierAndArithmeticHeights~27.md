# Review of GrossZagierAndArithmeticHeights (pull request #7167 at 43ce76d)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `76264a5`, both in the Local measures paragraph of the Conventions, and of the pull request's title and description. The two rewritten sentences repair the previous review's C01 and C02 and are correct: the source's measure and that of AnalyticNumberTheoryPartII §5.3j agree at the real places and wherever `F_v/ℚ_p` is unramified, and the global volumes are now attributed to the products of the quotient measures. There are no findings; one small correction and two format notes, all on untouched text and carried from the previous review, do not block. The title and description agree with the head. Nothing is left for a human to decide.

## C01 — Untouched text: README, Conventions (line 29) and §4.7 (line 1397): the volume normalization and Lemma 3.5 are in Cai–Shu–Tian §3.2, not §3.3

A reader who opens §3.3 (test vector spaces) will not find them. In arXiv v2, §3.2 on local orders of quaternions begins at cst line 1369; the normalization `Vol(GL₂(O)) = L(2,1)⁻¹|δ|²`, `Vol(O_B^×) = L(2,1)⁻¹(q−1)⁻¹|δ|²` is at cst lines 1453–1454 and Lemma 3.5 at cst line 1455, both on printed p. 23; §3.3 begins at cst line 1486, on p. 24. Read "§3.2, p. 23" in both places. The pages are already right.

## N01 — The Local measures paragraph uses `d^×x` for the source's measure on `L^×` and `d^×x_v` for §5.3j's measure on `F_v^×`

Only a subscript separates the two. Writing "the measure of §5.3j" in words, or giving it a mark of its own, would remove the clash.

## N02 — Untouched text: README, throughout (34 lines, among them "cst line 808" and "cst line 1453" on line 29): line numbers of a text extraction stand beside the printed locators

No reader can resolve them. Each stands next to a theorem, section or printed page, which is enough on its own. They could be dropped in a separate pass.

## Previous findings

The previous review, of `76264a5`, had no finding (R). Its remarks:

- C01 — repaired: "it differs from the measure d^×x_v of AnalyticNumberTheoryPartII §5.3j, which gives O_v^× volume 1, by the factor below, and the two agree at the real places and wherever F_v/ℚ_p is unramified, so everywhere when F = ℚ."
- C02 — repaired: "The products of the quotient measures on K_v^×/F_v^× and B_v^×/F_v^× give the global volumes 2L(1,η) of K_𝔸^×/K^×𝔸^× and 2 of B_𝔸^×/B^×𝔸^×."
- C03 — not repaired (untouched text): "(CST §2, p. 13, cst line 808; §3.3, p. 23, cst line 1453)"; repeated as C01 above.
- N01 — not repaired: `d^×x` on `L^×` and `d^×x_v` of §5.3j stand in the same paragraph; repeated as N01.
- N02 — not repaired: 34 lines still carry `line N` of a text extraction; repeated as N02.

The repairs introduce no new problem.

## Verified sound

Adversarial table (the two statements the diff changes, and the Lean headline as the unchanged control):

| statement | instances tried | values computed (roadmap side / check side) | result | change |
| --- | --- | --- | --- | --- |
| `d^×a` and §5.3j's `d^×x_v` agree where `F_v/ℚ_p` is unramified, and differ by `N(𝔇_v)^(−1/2)` otherwise | ℚ₃; unramified ℚ₉/ℚ₃; ℚ(√2) above 2; ℚ(√5) above 5 | mass of `O_v^×` under `d^×a`: `1`, `1`, `8^(−½)`, `5^(−½)` / under §5.3j: `1` each; ratio `N(𝔇_v)^(−½)` = `1`, `1`, `8^(−½)`, `5^(−½)` | agrees; ramified places are the only exceptions | none |
| agreement at the real places | `L(1,1_ℝ)=π^(−½)Γ(½)`, `ψ_∞=e^(2πia)` | `1·da/\|a\|`, `da` Lebesgue / §5.3j `dx/\|x\|` | agrees | none |
| "so everywhere when F = ℚ" | all primes `p`, the real place | `N(𝔇_p)=1` for every `p`, real factor 1; `\|d_ℚ\|^(−½)=1` / product of §5.3j's measures | agrees | none |
| global volumes `2L(1,η)` and `2` belong to the products of quotient measures on `K_v^×/F_v^×`, `B_v^×/F_v^×` | CST §2, p. 14 (cst lines 824–827) | source: product Haar measures of the local quotient measures, `Vol(K^×\K_𝔸^×/𝔸^×)=2L(1,η)`, `Vol(B^×\B_𝔸^×/𝔸^×)=2` / README sentence: the same | agrees | none |
| Lean headline `canonicalHeightRat_exists_unique` (unchanged) | rank 0; a torsion point | `ℚ⊗E=0`, `q=0` unique, `ĥ=0`; torsion `P`: `1⊗P=0`, `ĥ(P)=0=q(0)` | consistent | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `76264a5`.

Supplier citations of the changed passage:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, Local measures (README line 29) | AnalyticNumberTheoryPartII §5.3j (this head, README line 657) | yes | yes: `d^×x_v=(1−q_v^(−1))^(−1)dx_v/\|x\|_v` with `O_v^×` of mass 1, `dx/\|x\|` on ℝ, the self-dual variant `N(𝔇_v)^(−1/2)d^×x_v` and its product `\|d_F\|^(−1/2)d^×x` | a comparison, not a consumed input; the supplier is on `main` and earlier in the merge order |

Overlap check: read GrossZagierAndArithmeticHeightsPartII, HeegnerPointEulerSystems and ModularIwasawaMainConjectures as in the previous review; nothing shared. The change adds no object: the standard multiplicative measure stays with AnalyticNumberTheoryPartII §5.3j and the Cai–Shu–Tian measure is this roadmap's convention. The overlap report lists no dropped or revision-only id; the other open pull requests that change this roadmap either merge cleanly with this one or conflict with it only in other folders.

- Source locators checked: 2 (Cai–Shu–Tian §2, p. 13, cst lines 807–821: `ψ`, `da`, `d^×a`, `d^×x` on `L^×`; p. 14, cst lines 824–827: quotient measures and the global volumes).
- Seeded sample: none of the fifteen sampled targets lies in the changed passage or is affected by it.
- Library declarations: none changed; `Suggested.lean` is unchanged since the merge base.
- Cross-roadmap citations resolved: 1 (AnalyticNumberTheoryPartII §5.3j at this head; its line 607 and §5.21j agree with the mass-1 normalization).
- Dependency check: `depcheck: 51 roadmaps, 212 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 7920d6c0d914 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives the single warning `declaration uses sorry` (line 43). Every automatic check passed.
- Outside the folder: the pull request changes only the roadmap folders named as its own; the diff outside them is empty.
- Pull request text: the title names the supplier's change (unit mass for `O_v^×` in §5.3j). The description's sentence on this roadmap, "keeps the measure of its source, Cai–Shu–Tian, … and states it as `N(𝔇_v)^{−1/2}` times the standard measure locally and `|d_F|^{−1/2}` times it globally", agrees with line 29 of the README. No heading, layer, declaration or supplier of this folder is removed or added, and the description claims none. The merge-order block is generated and was not read against the head.

Source independence: 2 changed passages compared with 1 source (Cai–Shu–Tian §2, pp. 13–14), changed passages only; nothing shared beyond the names of the quotients and the two volumes. Largest share of the changed line's locators: cst, 2 of 2. The arrangement was not compared: no layer is added, removed or reordered.

Research link: the Layer 4 to Layer 8 period and height formulas are stated in the measures of Cai–Shu–Tian's explicit Gross–Zagier and Waldspurger formulae (2014), which make explicit Gross–Zagier (1986) and Yuan–Zhang–Zhang (2013), the roadmap's headline. This rests on the README's summary and Conventions and on Cai–Shu–Tian §2, which I read.

Scope: mainstream mathematics — Gross–Zagier, Invent. Math. 84 (1986) 225–320, verified on the source's first page; Cai–Shu–Tian, Algebra & Number Theory 8(10) (2014) 2523–2572, verified at the publisher's DOI page; the change adds no target, only a measure comparison; no cited author matches the pull request's author.

## Not verifiable

- The Yuan–Zhang–Zhang book's venue (Annals of Mathematics Studies 184, Princeton University Press, 2013) is taken from the README's reference entry; the source is settled as waived and was not opened.

## Source issues

- none

## For the human reviewers

- none
