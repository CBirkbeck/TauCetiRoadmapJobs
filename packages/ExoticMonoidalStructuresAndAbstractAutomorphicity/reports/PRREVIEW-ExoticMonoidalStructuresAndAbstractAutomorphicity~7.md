# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `b1afaa5`. The change turns four declared supplier gaps into citations of new FunctionFieldArithmetic sections: §6.9 for the determinant pushforward, §6.8 for generation of SL₂(A), §7.7 for automorphy of Eisenstein constituents and §0.4 for a rational theta characteristic. I read each section at this head and checked it against §§8.5, 10.5 and 11.1 here, against Dor23 Proposition 4.19 and Remark A.2, and against Dor21 Theorem C.5.1. Each section states what this roadmap consumes, under hypotheses that the global context satisfies, so there is no finding. There is one small correction and one format note, neither blocking, and nothing for a human to decide.

## C01 — §8.5 still asks this roadmap to construct the determinant pushforward that it now imports from FunctionFieldArithmetic §6.9

Someone implementing §8.5 would build p and its compact-support property a second time. The *Needs* line of §8.5 now cites FunctionFieldArithmetic §6.9, whose items 3 and 4 give exactly these: p(f) lies in C_c^∞(C_K), is invariant under det(U) and is supported in det(supp f), and the disintegration gives p(f) ≠ 0 for f ≥ 0 nonzero. But the route of §8.5 (line 974) still opens with "Define the determinant pushforward and prove that it preserves compact quotient support". In the same way, the Scope and ownership paragraph (line 1429) lists FunctionFieldArithmetic §§0.1–0.3, 2.1–2.3, 4.8–4.10, 5.8 and 6.1–6.4 as what that roadmap owns. It does not mention §§0.4, 6.8–6.9 and 7.7, which this roadmap now imports.

The smallest repair has two parts. First, the route's first sentence could read: "Import the determinant pushforward, its compact quotient support and its disintegration from FunctionFieldArithmetic §6.9." Second, the scope sentence could add: "§§0.4, 6.8–6.9 and 7.7 own the rational theta characteristic, the generation of SL₂(A) by U(A) and GL₂(F), the determinant pushforward and the automorphy of Eisenstein constituents."

## N01 — The rewritten §0.4 contract keeps a line number of a private text extraction

In the FunctionFieldArithmetic contract (line 1485), the rewritten sentence still ends "Dor23 line 2512". A reader of the published paper cannot find that place. "Dor23, Remark A.2, p. 50", which stands beside it, is enough. The other such line references in the README are in untouched text, and that cleanup belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Layer 8 intro (changed): image of the Poincaré map = kernel I of p | Dor23 p. 39 (I := ker p), Prop. 4.19; a nonnegative patch indicator; a Poincaré sum | ∫_{A/F} θ = 0 kills p(e_A W); patch: p = fibre volume > 0, so not in I; Dor23 defines I as ker p | agree | none |
| §6.9 contract and §8.5 (Needs changed) | Haar measures with GL₂(Ô)=Ô×=1; scalar z=b·1₂; measure rescaling by c | disintegration of 1_{GL₂(Ô)}: 1 = 1·vol SL₂(Ô); p(f(·z))(a)=p(f)(ab²); p↦c·p, ker p unchanged (Dor23 p. 39) | §6.9 items 3–4 cover the contract and the §8.5 Checks | C01 (route wording) |
| §6.8 contract and §8.5 reverse inclusion | g=1; g=diag(π_v,π_v⁻¹) at one place; diag(π_v,1) | 1=u⁻(−1)u(0)u⁻(1)u(0); for diag(π,π⁻¹), x=(π−1)/π, y=(π⁻¹−1)/π, entries π, 0, π, π⁻¹; det π_v ∉ F×, so it is excluded | SL₂(A)⊆⟨U(A),GL₂(F)⟩ holds, strictly smaller than GL₂(A) | none |
| §7.7 contract and §10.5 route (changed) | μ=(\|·\|^(−1/2),\|·\|^(1/2)); μ⁰=1 at ζ₀=±1; char p ≠ 2 | μδ^(1/2)=1, 1∘det realized by constants; ζ⁻¹−ζ has derivative −2 at ±1, so pole order ≤1 in the a-equation; global context has odd p | covers every constituent, normalized or not; hypothesis met | none |
| §0.4 contract and §11.1 (Needs changed) | ℙ¹/𝔽_q; y²=x³+x+1 over 𝔽₅; ℝ-conic | K=−2∞, D=−∞, O(−1)²=O(−2), deg D=−1=g−1; #E(𝔽₅)=2+0+2+2+2+1=9 odd, D=0 unique; conic: no degree −1 divisor | §0.4 gives L with L⊗L≅Ω_{X/k} for finite exact constants and odd p, as consumed | N01 (line locator) |
| §11.1 evenness of orders | ω=η(s⊗s), s↦as | ord_v ω = 2 ord_v s, even; Λ_v=π^(−k)O for ord 2k; a·s gives a⁻¹Λ | consistent with §0.4 data | none |
| 8.3 (sample; cited by changed intro) | Dor23 Constr. 4.13, Claim 4.14, Constr. 4.15, p. 45 | source sums over U₂(F)\GL₂(F), README over U(F)\Γ; θ trivial on U(F) | statement and locator agree | none |
| 8.4 (sample) | Dor23 Prop. 4.16, Cor. 4.18, p. 46 | inner ∫_{A/F} e(x(q det ξ−1))dx = 1 iff q det ξ = 1, else 0: the README Check | agree | none |
| 8.5 (sample; changed) | Dor23 Prop. 4.19 p. 46, Remark 4.20 p. 47, proof p. 48 | proof: W_φ=0 ⇒ U(A)-invariance ⇒ ⟨U(A),GL₂(F)⟩ ⊇ SL₂(A) invariance; exact sequence 1→S→S(A×/F×)→0 | statement and locators agree | none |
| 8.6 (sample; depends on 8.5) | Dor23 Cor. 4.21–4.22, Remarks 4.23–4.24, p. 47 | unit surjective ⇒ m(I⊛I)⊆I; ⟨x,yz⟩=⟨xy,z⟩; I→Ĩ not an isomorphism | agree | none |
| 11.1 (sample; changed) | Dor23 Def. A.1, Remarks A.2–A.3, p. 50 | spin structure L⊗L≅Ω; existence cites [1] = Armitage, Invent. Math. 2 (1967) 238–246 | agree with Arm67 entry | none |
| 11.2 (sample; depends on 11.1) | Dor23 Def. A.4, Constr. A.5, Claim A.6 p. 51; Remark 3.47 p. 33 | E_A=c-Ind from SL₂(O_A); distribution 1_{M₂(Λ)}δ₁; h with hKh⁻¹∩U = ker θ | agree | none |
| 10.5 (changed) | Dor21 Thm C.5.1, Lemma C.5.2, pp. 53–54; Remark C.5.3, p. 54 | Eisenstein case via constituents of induced automorphic characters ([Lan79] in Dor21; FunctionFieldArithmetic §7.7 here); St⊛St≅St | agree | none |

- Previous review: it reviewed the other open pull request that changes this roadmap (it closes six other gaps) and had no finding. Its small correction and first format note concern that pull request's description and its AutomorphicLFunctionsAndLocalFactors contract, which are not in this head. Its untouched-text note about extraction line numbers still applies (N01 covers the one rewritten line).
- The record: at `b1afaa5` and at this head the README has the same 13 layers and headings, and no item, Check or example is removed. The 12 replaced lines are seven *Needs*, Dependencies or route lines, one intro sentence and four contract sentences. None of the four removed gap tokens (3, 3, 4 and 1 uses at the base) remains.
- Source locators checked against the text: 14. Dor23: p. 39 definition of p and I; Constr. 4.10 p. 43; Constr. 4.13, Claim 4.14, Constr. 4.15 p. 45; Prop. 4.16, Cor. 4.18 p. 46; Prop. 4.19 p. 46; Remark 4.20, Cor. 4.21–4.22, Remarks 4.23–4.24 p. 47; proof of 4.19 p. 48; Def. A.1, Remarks A.2–A.3 p. 50; Def. A.4–Claim A.6 p. 51; Remark 3.47 p. 33; reference [1]. Dor21: Thm C.5.1, Lemma C.5.2, Remark C.5.3.
- Cross-roadmap citations resolved at this head: FunctionFieldArithmetic §§0.3, 0.4, 6.1, 6.2, 6.3, 6.8, 6.9 and 7.7 (§§0.4, 6.8, 6.9 and 7.7 are added by this pull request), and its Downstream consumers entry for this roadmap, which matches the four uses. FunctionFieldArithmetic is on `main` and earlier in the merge order. None of its supplier citations names this roadmap.
- Library declarations opened: none. The change cites no library declaration, and `Suggested.lean` is unchanged.
- Automatic checks: all passed at this head. The only note concerns the bare `import Mathlib` header, which is form and gets no remark. Dependency check: `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no output. The file declares nothing, since its docstring names every headline as not statable, so there was nothing to compare with `#check` and nothing to probe for padding.
- Other open pull request changing this roadmap: one, which conflicts on the Layer 10 Dependencies line and the §10.5 *Needs* line. It closes six disjoint gaps. The description says that whichever merges later merges `main` in, which states the order. Downstream-use check not run: this is a review of the change. Seeded targets 0.2, 0.4, 3.1, 4.3, 6.1, 6.5, 9.4 and 12.2 lie in untouched, unaffected text and were not rechecked.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups and AutomorphicLFunctionsAndLocalFactors. None of them states the four objects the change touches: determinant pushforward, SL₂(A) generation, function-field Eisenstein-constituent automorphy and rational theta characteristic. FunctionFieldArithmetic §§6.9, 6.8, 7.7 and 0.4 own them. AutomorphicLFunctionsAndLocalFactorsPartII §10.0 is the converse direction over number fields. Nothing is shared.

Source independence: changed passages only; 5 passages compared with 2 sources (Dor23, Dor21), none shared beyond formulas and standard names. The largest share is Dor23, about 46 of 63 locator citations. The diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layers 0–5 and 7–9 state the main theorems of Dor, Forum Math. Pi 11 (2023) (Dor23 §§2–4, Appendix A), and Layers 6 and 10 those of Dor's 2021 preprint on global parabolic induction (Dor21 §§B–C). This rests on the README's summary and references and on Dor23 and Dor21 as read.

## Not verifiable

- Arm67, recorded as uncertified and cited by its locator alone. The existence statement of FunctionFieldArithmetic §0.4, consumed by §11.1, rests on it through Dor23 Remark A.2.

## Source issues

- none

## For the human reviewers

- none
