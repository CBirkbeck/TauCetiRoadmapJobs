# Review of PadicHodgeTheory (pull request #4656 at d71f6a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `2a76a4a`. The one finding of the previous report is repaired: §2.5 now inverts only the periods of local generators of the rational Tate local system, and its negative control is the right one. The other changed passages (the narrowed PadicPeriodRings citations, the branch comparison of §0.5, and the import of the stable-period-line classification into §3.1) agree with the supplier at this head and, where readable, with Brinon–Conrad. No finding remains; one small correction and one format note, neither blocking. One movement of ownership is noted for the human reviewers.

## C01 — §3.1 now uses `P₀` without saying what it is

The rewritten sentence of §3.1 (README line 577) says a period in `B_cris` or `B_st` "has `a∈P₀ˣ` and is a crystalline unit", and the Check four lines below ends "b belongs to P₀" (line 584). The sentence that defined `P₀=W(k̄)[1/p]` was removed with the proof route, and `P₀` occurs nowhere else in this README, so a reader of §3.1 has to open PadicPeriodRings §7.2 to read the statement, and could take `P₀` for `K₀`. With `K₀` the statement is false: in the Check's own example (`K=ℚ₃`, `η` unramified with Frobenius value 4) the period `b∈W(F̄₃)ˣ` has infinite orbit and is not in `K₀=ℚ₃`. A clause restores it: "with `a∈P₀ˣ`, where `P₀=W(k̄)[1/p]` is the completed maximal unramified extension of `K₀`".

## N01 — Three slips of wording in the changed text

In §0.5 (line 215) "its image of `u_π`" has no clear antecedent; "the image of `u_π` under the embedding for that branch" says it. In §3.1 (line 577) two consecutive sentences each begin "Import … from PadicPeriodRings §7.2" for the same package; one would do. In §5 (line 940) completed unramified descent is still cited as PadicPeriodRings §§2.1–2.8; it is §2.5, as §0.1 and the supplier contracts now say.

## Previous findings

- R01 — repaired: line 475 now reads "invert the periods of local generators of the rational Tate local system, equivalently the nowhere-zero local Tate periods or any local basis period", with the `a(1/n)=pⁿ`, `a(0)=0` control.
- C01 — repaired: lines 39, 97, 257, 1527 now cite §§1.1–1.9 for general-base Tate–Sen, §2.8 for the character criterion and §2.1 for the comparison with `ℂ_p`. Line 940 keeps the wide range (N01).
- C02 — repaired: line 215 now reads "The supplied branch interface takes only the constant `c=log_K(p)∈K`; compare the full logarithm extension just constructed by `log_K(π)=(c+log(v))/e`"; the supplier's §5.5 says the same.
- N01 — repaired: line 608 reads "BC §6.1"; line 114 reads "proposed canonical ideal-based `ACris` carrier".
- Question on §3.1 — answered by the head: the classification is owned by PadicPeriodRings §7.2 and imported; this leaves C01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §2.5 (line 475): invert periods of local generators ⇔ nowhere-zero periods ⇔ a basis period | `U=Ũ×S`, `S={0}∪{1/n}`; `a(1/n)=pⁿ`, `a(0)=0`; `a` nowhere zero | first: `a·t≠0`, zero on fibre over 0, not a generator, excluded; second: `a,a⁻¹:S→ℚ_p` continuous, `a·t` unit multiple of `t` | holds; the control is true |
| §0.5 (line 215): `log_K(π)=(c+log v)/e` for `π^e=p·v` | `K=ℚ_p(√p)`, `v=1`; `K=ℚ₃(ζ₃)`, `π=1−ζ₃`; `p=2`, `π=√2` | `log_K(√p)=c/2`; `π²=−3ζ₃`, `v=−ζ₃`, `log v=0`, so `log_K(π)=c/2`, and directly `2log(1−ζ₃)=log 3=c`; same at `p=2` | agrees with homomorphism property and supplier's `ℓ_c(π)` |
| §0.5 (line 215): image of `u_π` is `log_dR([π^♭]/π)+log_K(π)` | multiply by `e`, compare with `u↦ℓ_p+c` | `e·image(u_π)=ℓ_p+c+log[v^♭]`, differing from image of `u` by a crystalline unit logarithm; `N` kills it, so `N(u_π)=−1/e` | consistent with lines 207, 237 and supplier §5.5 |
| §3.1 (line 577): stable de Rham lines are `ℚ_p·a·t^i`, `a` algebraic over `P₀`; inside `B_cris`/`B_st`, `a∈P₀ˣ` | `b=t` in `B_dR⁺`; `b=√p`, `K=ℚ_p`; `b` of line 584 | `t`: `i=1`, `a=1`, unit of `B_cris`, not of `B_dR⁺`; `√p`: stable line (sign character), algebraic over `P₀`, not in `B_cris` since `ℚ_p(√p)⊗B_cris→B_dR` is injective; `b∈W(F̄₃)ˣ=P₀ˣ∖K₀` | holds; agrees with supplier §7.2 and the proof of BC Prop. 9.1.6 |
| §0.1, §0.3, Dependencies of Layer 0, supplier contracts (lines 39, 97, 257, 1515, 1527): citations under the new numbers | supplier §§1.9, 2.1, 2.5, 2.8, 7.2 at this head | §1.9 states `H⁰`,`H¹` of `C_K(i)` at the general base; §2.1 the `ℂ_p` comparison; §2.8 the character criterion; §7.2 the classification and unit statements | each points to the section that states what is cited |
| Supply direction of the §3.1 import | supplier §7.2 route and its Needs | needs its own §§2.5, 2.8, 5.1–5.6, 6.1, 7.1 and Mathlib; names this roadmap only as consumer | no cycle |

The rows for untouched statements stand as in the previous review, of `2a76a4a`.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; the stable-period-line classification and unit statements are now owned by PadicPeriodRings §7.2 alone and imported by §3.1 here; the full logarithm on `K̄ˣ` is owned by §0.5 here and the supplier's §5.5 takes only the constant `c`; the relative crystalline localization is owned by §2.5 here, as the supplier's §5.1 says; nothing else shared.

Dependency check output: `depcheck: 47 roadmaps, 222 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: changed passages only; 3 passages compared with 1 source (Brinon–Conrad, Lemma 9.2.6, Theorem 9.2.10 with the text before it, Proposition 9.1.6 with its proof), none shared; largest share BC, about 33 of the README's locators, FO next with about 28 and not readable; contents not compared, since no layer is added, removed or reordered.

Research link: The README's summary and sources place the roadmap in Fontaine's period-ring theory and the comparison theorems: Scholze's de Rham comparison for rigid spaces, the crystalline and semistable comparisons (Tsuji; Colmez–Nizioł), Colmez–Fontaine's weakly admissible ⇒ admissible, and Coleman–Iovita's criterion for good reduction of abelian varieties. Rests on the README.

- Source locators checked against the text: 3 in the changed passages (BC Theorem 9.2.10, printed p. 143, `BC` lines 6044–6059, which itself sends the transcendence proof to Fontaine's §§4.3.2–4.3.3; BC Lemma 9.2.6, line 5882; BC Prop. 9.1.6 and proof, pp. 131–132, lines 5532–5558); all support the text. The seeded sample falls in no changed passage.
- Library declarations opened: none; no Lean changed.
- Cross-roadmap citations resolved: PadicPeriodRings §§1.9, 2.1, 2.8, 4.3, 5.1, 5.5, 7.2 read at this head.
- Merge base against head: 10 layers at both, no heading removed or added, no Lean declaration changed; §3.1's classification compared item by item (see the human reviewers' section).
- Automatic checks: all passed on this head; elaboration of `Suggested.lean` exits 0 with `sorry` (line 70) the only warning.
- Changes outside the folder since `2a76a4a`: PadicPeriodRings only, a folder this pull request itself revises.
- Pull request text: read against this head; its sentences on §7.2, on nowhere-zero local Tate generators and on the branch parameter `c∈K` match the head; no sentence contradicted.

## Not verifiable

- Fontaine, *Le corps des périodes p-adiques* (Astérisque 223), Theorem 4.2.4, p. 86, and §§4.3.2–4.3.3, pp. 87–89, newly cited in §0.5: no legal copy found through the sources service. Brinon–Conrad's proof of Theorem 9.2.10 confirms the section numbers 4.3.2–4.3.3; the theorem number and pages were not checked.
- Fontaine–Ouyang, *Theory of p-adic Galois representations* (Thm. 6.14(1), Prop. 6.28(2), equation (6.9) beside the changed passages): no legal copy found; not checked.

## Source issues

- **Misprint** in BC at the proof of Theorem 9.2.10, printed p. 143: the source says the displayed series is the de Rham logarithm of the Teichmüller lift of a symbol π over p; it should be the lift of the chosen compatible system of roots of p; affects nothing.
- **Misprint** in BC at the proof of Lemma 9.2.13, printed p. 145: the source says the filtration structure is on `K⊗_{K₀}B_st)` with an unmatched closing bracket; it should be `K⊗_{K₀}B_st`; affects nothing.

## For the human reviewers

- **Decision applied.** The citations of PadicPeriodRings in the changed passages were checked against its new numbers (decision of 2026-12-08): each points to the section that states what is cited; no old number was asked back.
- **Scope of the record.** At the merge base §3.1 proved the stable-period-line classification, §3.5 semistable ⇒ de Rham and §0.5 the tensor injectivity; at this head (README lines 577, 656, 223) all three are imported from PadicPeriodRings §§7.2, 7.3, 5.5, which this pull request also writes. The statements stay; their routes moved.
- **Not tested.** Fontaine–Ouyang, the second most cited source (about 28 locators against Brinon–Conrad's 33), could not be read legally; wording was compared with Brinon–Conrad only.
