# Review of GL2ModularityLiftingPartII (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `a0d9a08`. I checked the rewritten routes of 5.2, 6.1 and 6.5, the Needs and Dependencies lines of Layers 5–6 and the three rewritten supplier contracts against AutomorphyLiftingBeyondTaylorWiles §§3.5 and 3.9, GlobalGaloisDeformations §§5.13–5.14 and LocalGaloisDeformationRings §§2.2, 2.8 and 2.34 at this head, and against CG18 at seven locators. There is no finding: the two closed contracts are met by sections that state what they asked for, including p = 3 and the residual-clause-only hypothesis, and the two narrowed contracts describe correctly what the new sections give and what is left. Accepted with three small corrections and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The sections that narrow two contracts are cited only in the contracts, so the Needs lines that use those contracts do not show them

A reader who follows the Needs line of 6.1 (line 914) or 6.5 (line 985), or the Layer 6 Dependencies (line 1041), finds GlobalGaloisDeformations §5.13 and gap:defect-one-presentations. They do not find §5.14, which the contract at line 1330 now names as the home of the tangent formula and the presentation in q − 1 variables. The routes still import "the CG18 Proposition 3.2 presentation contract" (line 899) and the imaginary-quadratic tangent bound (line 970) from GlobalGaloisDeformations §§3.3–3.7, 5.1–5.8 and 6.2–6.8, and neither statement is in those sections at this head. LocalGaloisDeformationRings §2.34 is in the same position. It appears only at line 1320, while the Needs lines of 3.5, 3.6 and 7.1 (lines 647, 664 and 1060) and the Layer 3 and Layer 7 Dependencies pair gap:rational-minimal-conditions with §§2.1–2.5 and 2.19 alone. The Scope paragraph has the same gap. Line 1239 credits GlobalGaloisDeformations §§3.3–3.7, 5.1–5.8 and 6.2–6.8 with auxiliary-prime selection, and LocalGaloisDeformationRings §§2.1–2.5, 2.19 and 4.1 with the local conditions. Line 1245 names AutomorphyLiftingBeyondTaylorWiles §3.5 alone for the selected-root comparison.

The smallest repair adds citations without removing any:
- GlobalGaloisDeformations §5.14 beside gap:defect-one-presentations, in the routes and Needs lines of 6.1 and 6.5 and in the Layer 6 Dependencies;
- LocalGaloisDeformationRings §2.34 beside gap:rational-minimal-conditions, in 3.5, 3.6 and 7.1 and in the Layer 3 and Layer 7 Dependencies;
- §§5.13–5.14, §2.34 and §3.9 in the two Scope sentences.

## C02 — What is left of gap:defect-one-presentations is a fact about the local problems, which GlobalGaloisDeformations §5.14 says it does not prove, but the contract still asks GlobalGaloisDeformations for it

The contract at line 1330 says it now covers only "that the local problems used here have Σ_(v∈S) δ_v = 0 over ℚ and Σ_(v∈S) δ_v ≤ 2 over imaginary quadratic fields". GlobalGaloisDeformations §5.14, in its closing paragraph, says these values are properties of the chosen local problems and are not proved there. So the remaining clause is addressed to a supplier whose own new section disclaims it, and nobody is visibly asked for it. The values are local. With δ_v = dim L_v − h⁰(G_v, ad⁰ρ̄), they are 0 for the unramified and the minimally ramified conditions (LocalGaloisDeformationRings 2.2, and 2.8 for the tangent dimension). They sum to at most 2 over v | p for the finite flat or ordinary conditions (CG18, proof of Proposition 5.1, p. 370). Two repairs would work:
- address this clause to LocalGaloisDeformationRings, next to gap:rational-minimal-conditions and gap:bianchi-local-types, which already request those local conditions;
- or state the two sums as a target of Layer 6, deduced from those contracts.

## C03 — The description explains both narrowed contracts of this roadmap by GlobalGaloisDeformations §5.14, but gap:rational-minimal-conditions is narrowed by LocalGaloisDeformationRings §2.34

The description's bullet reads: "`GL2ModularityLiftingPartII`: `gap:rational-minimal-conditions` and `gap:defect-one-presentations`. GlobalGaloisDeformations §5.14 gives the tangent formula and presentations in terms of local defects; …". At this head, line 1320 cites LocalGaloisDeformationRings §2.34 for the first contract and leaves the ramified case where the restriction to G_ℓ is absolutely irreducible and not vexing. The bullet would be right as follows. "`gap:rational-minimal-conditions`: LocalGaloisDeformationRings §2.34 gives the invariant-summand and vexing-prime conditions; the ramified, absolutely irreducible, non-vexing case remains. `gap:defect-one-presentations`: GlobalGaloisDeformations §5.14 gives the tangent formula and presentations in terms of local defects; the defect values of the local problems remain."

## N01 — The three rewritten paragraphs keep locators of the form "cg18 line N"

The routes of 5.2 (line 839), 6.1 (line 899) and 6.5 (line 970) end with "cg18 line 3205", "cg18 line 1706" and "cg18 line 3333". A reader holding the published paper cannot resolve these. The lemma, proposition or theorem number and the printed page already given are enough, so the line numbers can go.

## N02 — Untouched text: the README uses extraction line numbers as locators throughout

There are 75 locators of the form "cg18 line N" or "lines N–M" in README.md, starting at lines 28, 30 and 132 and running through every layer. The References entries also use "scholze15 line", "wiese07 line" and "wiese14 line". The repair is the same as N01, in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.2 selected-root comparison, now via AutomorphyLiftingBeyondTaylorWiles §3.9 | p=7, N(x)=29, roots 2,4; p=3, F=ℚ(i), N(x)=13, roots i,−i; roots 1,1 | p=7: T≡6, Gram 2²−6²≡3=−(2−4)², α²−1≡3. p=3: T=0, Gram 14²≡1=−(2i)², α²−1≡1. Roots 1,1: Gram 0 | Units where hypotheses hold; repeated root excluded by both |
| §3.9 hypotheses against 5.2 | n, p, clause (ii), root condition | §3.9: n=2, p>2, clause (i) only, distinct roots, N(x)≡1 mod p; 5.2: p≥3, m associated to ρ̄, same roots | §3.9 covers 5.2 |
| 5.2 passage from cohomology to H₁ | universal coefficients with K/O | H¹(Y,K/O)=Hom(H₁(Y,O),K/O) (Ext term vanishes, K/O divisible); localization commutes with colim over O/ϖᵃ | Matches CG18 Lemma 5.8 proof, p. 376 |
| 6.1 TW sets (§5.13) and count (§5.14) over ℚ | ρ̄ odd, Q=∅; q=1; x with roots 2,4 over 𝔽₇ | a_ℚ=1 (c on ad⁰: 1,−1,−1); δ_p=0; h¹_L=h¹_{L⊥}−1 so q≥1; q=1 gives A_∞=O; Frob_x on ad⁰(1): 4,1,2, h⁰=1 | Matches CG18 Props 3.2–3.3, pp. 311–312 |
| 6.5 TW sets and tangent bound over imaginary quadratic F | p split or inert; F=ℚ(√−3), p=3 | a_F=3; Σ_{v∣p}δ_v≤2 (1+1 or 2), so h¹_{L_Q}≤h¹_{L_Q⊥}+\|Q\|−1; real-place value 1 would give +\|Q\|+1; ℚ(√−3) ramified at 3, excluded | Matches CG18 Props 5.1–5.2, pp. 370–371 |
| Contract gap:rational-minimal-conditions with §2.34 | CG18 Def 3.1 (1)–(4); ramified ℓ, ρ̄∣G_ℓ abs. irreducible, not vexing | §2.34 gives (3),(4); 2.2 gives (2); remaining case: h¹(G_ℓ,ad⁰)=0+0, since ρ̄≅ρ̄(1) with ω̄≠1 forces vexing; CG18 imposes nothing there | Remainder correctly named |
| Contract gap:defect-one-presentations with §5.14 | δ_v=dim L_v−h⁰(G_v,ad⁰) | ℚ: Σδ=0 gives CG18's −1 (p. 311); imaginary quadratic: Σδ≤2 gives the inequality (p. 370) | Precise; addressee in C02 |
| Contract sentence for §5.13 | p=3; size; norm condition | §5.13: p=3 included, \|Q_N\|=q, Nv≡1 mod pᴺ, augmented dual Selmer zero; CG18 Prop 3.3 (1)–(4) the same | Faithful |
| Contract paragraph for §3.9 | clause (ii) | §3.9 assumes no lift; its Gram and Lyndon steps use eigenvalues mod m; CG18 Lemma 9.6 proof (p. 416) uses only ρ̄(Frob_x) | Faithful |
| Headline `minimal_weight_one_modularity` | p=3 | `IsWeightOneResidual` needs 3≤p; 6.1 now draws p=3 TW sets from §5.13; ρ̄ unramified at p gives ρ̄∣G_ℚ(ζp) abs. irreducible, as §5.13 needs | Consistent; elaborates with sorry only |
| Headline `minimal_lift_finite_image` | p=3 | Same route through 6.2 and 7.2; signature unchanged | Consistent; elaborates with sorry only |

- CG18 locators checked against the text: Lemma 5.8 (p. 376), Theorem 3.26 (pp. 339–340), Propositions 3.2–3.3 (pp. 311–312), Propositions 5.1–5.2 (pp. 370–371), proof of Theorem 5.11 (p. 379), Definition 3.1 (pp. 310–311) and Lemma 9.6 (p. 416): 7 locators. The printed page is the extraction page + 296 (cg18 lines 584, 610, 638, 1706, 2960, 2986, 3205, 3324, 4782).
- Seeded sample: of the 15 targets, only 5.2 falls in the changed text, and it was verified. The other 14 lie in untouched text the change does not affect.
- Supplier sections resolved at this head: AutomorphyLiftingBeyondTaylorWiles §§3.5 and 3.9; GlobalGaloisDeformations §§5.13 and 5.14; LocalGaloisDeformationRings §§2.2, 2.8 and 2.34 (7 sections). All three roadmaps are on main and earlier in the merge order. No new library declaration is cited.
- The record is kept: no layer or heading is removed, retitled or added. The two deleted paragraphs are gap declarations replaced by citations, and no other roadmap cites gap:taylor-wiles-sets or gap:selected-root-residual-only.
- Automatic checks: all passed. The one note, on the whole-Mathlib import, is not a finding.
- Dependency check: `depcheck: 48 roadmaps, 192 edges, 0 problem(s)`. Outside this folder the pull request changes only its own listed folders.
- Elaboration: `lake env lean` on Suggested.lean gives two `declaration uses sorry` warnings (lines 142 and 180) and nothing else. The diff does not change the file, so the elaborated signatures were compared from the existing list (9 declarations, no dropped binder).
- Overlap check: I read the scopes of GSp4NonregularModularityLifting, GL2ModularityLifting, SerreWeightAndLevelOptimisation and CompletedCohomologyAndLocalGlobalCompatibility. Owners: Taylor–Wiles sets, GlobalGaloisDeformations (GL2ModularityLifting and CompletedCohomologyAndLocalGlobalCompatibility cite it too); local minimal conditions, LocalGaloisDeformationRings; selected-root comparison, AutomorphyLiftingBeyondTaylorWiles. Nothing else is shared. #4856 also rewrites the Layer 5 Dependencies line (for gap:non-neat-bianchi-boundary), and the description says the later of the two merges main first.

Downstream use (changed clauses only): minimal weight-one R = T (6.2), feeding `minimal_weight_one_modularity`, 2 clauses: Taylor–Wiles sets of size q including p = 3 → GlobalGaloisDeformations §5.13; presentation in q − 1 variables with augmentation quotient → GlobalGaloisDeformations §5.14 with gap:defect-one-presentations for the defect values. Conditional Bianchi R = T (6.6), 2 clauses: selected-root comparison → 5.2 via AutomorphyLiftingBeyondTaylorWiles §3.9; Taylor–Wiles sets → GlobalGaloisDeformations §5.13.

Source independence: changed passages only; 7 passages compared with 1 source (cg18), with nothing shared beyond formulas and standard names; largest share cg18, 63 of 67 parenthesised locators; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 3 and 6–7 are the minimal weight-one R = T and finite-image theorems of Calegari–Geraghty 2018 (Theorem 3.26, Corollaries 1.5–1.6), and Layers 4–7 their conditional minimal Bianchi R = T (Theorem 5.11). This rests on the README Summary and References and on cg18 §§3 and 5.

## Not verifiable

- CG22 (the published correction) is recorded as uncertified and was not opened; the changed text does not cite it.

## Source issues

- **Misprint** in cg18 at proof of Theorem 5.11, p. 379: the source defines q as the dimension of the Selmer group of ad⁰ρ̄; it should be the dual Selmer group of ad⁰ρ̄(1), as in Proposition 5.2, which the same proof invokes for q ≥ 1; affects nothing.

## For the human reviewers

- none
