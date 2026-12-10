# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `b1afaa5`. The change replaces four declared supplier gaps by citations of FunctionFieldArithmetic §6.9 (determinant pushforward), §6.8 (generation of SL₂(A)), §7.7 (automorphy of Eisenstein constituents) and §0.4 (rational theta characteristic). I read those four sections at this head, recomputed their key identities, and checked them against what §§8.5, 10.5 and 11.1 consume and against Dor23 (p. 39, Propositions 4.16 and 4.19, Appendix A) and Dor21 (Theorems C.5.1 and C.5.4). Each section states what is consumed under hypotheses the global context satisfies, so there is no finding. There is one small correction and two format notes, none blocking, and nothing for a human to decide.

## C01 — §8.5 still tells an implementer to construct the determinant pushforward that its *Needs* line now imports

A reader of §8.5 would build p and its compact-support property a second time. The *Needs* line of §8.5 now cites FunctionFieldArithmetic §6.9, whose items 3 and 4 give p(f) ∈ C_c^∞(C_K), its support inside det(supp f), and p(f) ≠ 0 for nonzero f ≥ 0. The proof route of §8.5 (line 974) still begins "Define the determinant pushforward and prove that it preserves compact quotient support". Likewise the third paragraph of Scope and ownership (line 1429) lists FunctionFieldArithmetic §§0.1–0.3, 2.1–2.3, 4.8–4.10, 5.8 and 6.1–6.4 as what that roadmap owns, and omits §§0.4, 6.8–6.9 and 7.7, which this roadmap now consumes.

The smallest repair: let the route begin "Import the determinant pushforward, its compact quotient support and its disintegration from FunctionFieldArithmetic §6.9", and add to the scope sentence that §§0.4, 6.8–6.9 and 7.7 of that roadmap own the rational theta characteristic, the generation of SL₂(A) by U(A) and GL₂(F), the determinant pushforward and the automorphy of Eisenstein constituents.

## N01 — The rewritten §0.4 contract keeps a line number of a private text extraction

The last sentence of the FunctionFieldArithmetic contract (line 1485), which this change rewrites, still ends "Dor23 line 2512". A reader holding the published paper cannot find that place; "Dor23, Remark A.2, p. 50", which stands beside it, suffices.

## N02 — Untouched text: README, locator parentheses throughout the layers

About 65 further locators of the same kind ("Dor23 line 2350", "Dor21 line 2486", …) stand in text this change does not touch, for example in §§8.4–8.7, 10.5–10.6 and 11.1–11.3. Each sits beside a theorem number and printed page that already locate the passage. Removing them is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Layer 8 intro (changed): im(e_A) = kernel I of p | Dor23 p. 39; Prop. 4.19; nonnegative patch indicator | Dor23 defines I = ker p; Poincaré sum: ∫_{A/F} θ = 0 so p = 0; patch: p = fibre volume > 0 | agree | none |
| §8.5 with FunctionFieldArithmetic §6.9 (Needs changed) | f ≥ 0 nonzero; z = b·1₂; dh ↦ c·dh | ∫f = ∫p(f) > 0 so f ∉ I; p(f(·z))(a) = p(f)(ab²); p ↦ c·p, ker p unchanged (Dor23 p. 39 says the same) | §6.9 items 3–4 give what §8.5 uses | C01 |
| §8.5 reverse inclusion with §6.8 | g = 1; general (a′ b′; c′ d′), c′ invertible; diag(π_v,1) | u(x)u⁻(c)u(y) = (1+xc, x+y(1+xc); c, 1+cy), so x=(a′−1)/c′, y=(d′−1)/c′, b′=(a′d′−1)/c′ ✓; g=1: u⁻(−1)u(0)u⁻(1)u(0); det π_v ∉ F× | SL₂(A) ⊆ ⟨U(A),GL₂(F)⟩, proper in GL₂(A); matches Dor23 proof p. 48 | none |
| §10.5 route with §7.7 (changed) | μ=(\|·\|^(−1/2),\|·\|^(1/2)); μ⁰=1, ζ₀=±1; odd p | μδ^(1/2)=1, constants realise 1∘det; βζ⁻¹−αζ has derivative −2α at its zeros, simple zero; context A has odd characteristic | every constituent, normalized or not, covered; p ≠ 2 met | none |
| §11.1 with §0.4 (Needs changed) | ℙ¹/𝔽_q; y²=x³+x+1 over 𝔽₅; pointless real conic | K=−2∞, D=−∞, deg −1 = g−1; point count 2+0+2+2+2+1 = 9 odd so D=0 unique; conic: all degrees even, none −1 | §0.4 gives L, L⊗L ≅ Ω for finite exact constants, odd p | N01 |
| §11.1 even orders, lattice | ω = η(s⊗s); s ↦ as | ord_v ω = 2·ord_v s; ord 2k gives Λ_v = π⁻ᵏO; a·s gives a²ω and a⁻¹Λ | agrees with Dor23 p. 50 (even valuation, unique self-dual lattice) | none |
| 8.4 (sample; feeds 8.5) | Dor23 Prop. 4.16, Cor. 4.18, p. 46; end of proof | ∫_{A/F} e(x(q·det ξ − 1))dx = 1 iff q·det ξ = 1, else 0 | statement, locator and Check agree | none |
| 8.7 (sample; rests on 8.5–8.6) | Dor23 Cor. 4.25 (p. 47), Cor. 4.26, Remark 4.27 (p. 48) | m(I⊛S) ⊆ S; S an I-module; triality respects it by surjectivity of the unit | agree | none |
| 10.5 (changed) | Dor21 Thm C.5.1, Lemma C.5.2 pp. 53–54, Remark C.5.3 p. 54 | Eisenstein case: constituent of induced automorphic character, source cites [Lan79], here §7.7; St⊛St ≅ St; St⊛(St over triv) ≅ St, other extension 0 | agree | none |
| 10.6 (sample; needs 10.5) | Dor21 Thm C.5.4 p. 54, Remark C.5.5 p. 55; cuspidal; Eisenstein | cuspidal: 0; local pieces χ_v, χ_v(w_v) or extension; I_T free of rank 2 over I_T^{w=1}, so dim ≤ 2 | agree | none |
| 11.3 (sample; rests on 11.1–11.2) | Dor23 Constr. A.7 p. 51; §1.3 p. 6 | I_{SL₂(O_A)} = Hom(E_A, I), quasi-unital commutative over the centre, for ordinary ⊗; differs from pointwise product | agree | none |

- Previous review (same head, accepted): its small correction and its format note are not repaired, since the head has not moved; both are verified again here as C01 and N01. Its remark on extraction line numbers in untouched text is N02.
- The record: 13 layers and all headings at `b1afaa5` and at this head are the same; the 12 replaced lines are one layer intro sentence, three *Needs* lines, three Dependencies lines, one route sentence and four contract sentences. No item, Check or example is removed, and none of the four closed gap tokens remains in the README; twelve other contracts stay declared.
- Source locators checked against the text: 13. Dor23: p. 39 (p and I); Prop. 4.16, Cor. 4.18 p. 46; Prop. 4.19 p. 46; Remark 4.20, Cor. 4.21–4.22, Remarks 4.23–4.24, Cor. 4.25 p. 47; Cor. 4.26, Remark 4.27, proof of 4.19 p. 48; Def. A.1, Remarks A.2–A.3 p. 50; Def. A.4–Constr. A.7 p. 51; §1.3 p. 6; reference [1]. Dor21: Thm C.5.1, Lemma C.5.2, Remark C.5.3, Thm C.5.4 pp. 53–55.
- Cross-roadmap citations resolved at this head: FunctionFieldArithmetic §§0.3, 0.4, 6.1, 6.2, 6.3, 6.8, 6.9, 7.2 and 7.7, and its Downstream consumers entry for this roadmap, which names the same four uses. FunctionFieldArithmetic is on `main` and earlier in the merge order; §§0.4, 6.8, 6.9 and 7.7 are added by this pull request.
- Library declarations opened: none; the change cites no library declaration and `Suggested.lean` is unchanged.
- Automatic checks: all passed at this head (the only note is the bare `import Mathlib`, which gets no remark). Dependency check output: `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing (its docstring names every headline as not statable, and the pins have not changed), so there is no signature to compare and nothing to probe for padding.
- Other open pull request changing this roadmap: one, conflicting in this README; it closes other gaps, and the description states the order (whichever merges later merges `main` in). The pull request's text agrees with the folder's change: four gaps of this roadmap become citations of the four new FunctionFieldArithmetic units it lists. Seeded targets 0.2, 0.3, 2.5, 4.2, 4.3, 5.6, 6.5, 9.4, 10.1, 10.2 and 12.2 lie in untouched, unaffected text and were not rechecked; the downstream-use check belongs to a full review.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups and AutomorphicLFunctionsAndLocalFactors; none states the determinant pushforward, the generation of SL₂(A), function-field Eisenstein-constituent automorphy or the rational theta characteristic, which FunctionFieldArithmetic §§6.9, 6.8, 7.7 and 0.4 own; nothing shared.

Source independence: changed passages only; 6 passages compared with 2 sources (Dor23, Dor21), none shared beyond formulas and standard names; largest share Dor23, 45 of 59 locator parentheses; the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layers 0–5, 7–9 and 11–12 state the results of Dor, Forum Math. Pi 11 (2023) (Dor23 §§2–4 and Appendix A), and Layers 6 and 10 those of Dor's 2021 preprint on global parabolic induction (Dor21 Appendices B–C); rests on the README's summary and references and on both texts as read.

## Not verifiable

- Arm67 (recorded as uncertified, cited by locator alone): the existence statement of FunctionFieldArithmetic §0.4, consumed by §11.1, rests on it through Dor23 Remark A.2, which was read.

## Source issues

- none

## For the human reviewers

- none
