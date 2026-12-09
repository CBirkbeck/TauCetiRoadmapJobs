# Review of GL2ModularityLiftingPartII (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `a0d9a08`. The folder is the same as at the head the previous review read, and that review had no finding to repair. I checked the rewritten routes of 5.2, 6.1 and 6.5, the Needs and Dependencies lines of Layers 5–6 and the three rewritten supplier contracts again, against AutomorphyLiftingBeyondTaylorWiles §§3.5 and 3.9, GlobalGaloisDeformations §§5.13–5.14 (whose README has changed since) and LocalGaloisDeformationRings §2.34 at this head, and against CG18 at seven locators. There is no finding. Accepted with three small corrections and two format notes, none blocking; the corrections are the previous review's, which this head leaves as they were. Nothing is left for a human to decide.

## C01 — The sections that narrow two contracts are cited only in the contracts, so the Needs lines that use those contracts do not show them

A reader who follows the Needs line of 6.1 (line 914) or 6.5 (line 985), or the Layer 6 Dependencies (line 1041), finds GlobalGaloisDeformations §5.13 and gap:defect-one-presentations. They do not find §5.14, which the contract at line 1330 names as the home of the tangent formula and the presentation in q − 1 variables. The routes still import "the CG18 Proposition 3.2 presentation contract" (line 899) and the imaginary-quadratic tangent bound (line 970) from GlobalGaloisDeformations §§3.3–3.7, 5.1–5.8 and 6.2–6.8, and neither statement is in those sections at this head. LocalGaloisDeformationRings §2.34 is in the same position: it appears only at line 1320, while the Needs lines of 3.5, 3.6 and 7.1 and the Layer 3 and Layer 7 Dependencies pair gap:rational-minimal-conditions with §§2.1–2.5 and 2.19 alone. In the Scope paragraph, line 1239 credits GlobalGaloisDeformations §§3.3–3.7, 5.1–5.8 and 6.2–6.8 with auxiliary-prime selection, and line 1245 names AutomorphyLiftingBeyondTaylorWiles §3.5 alone for the selected-root comparison.

The smallest repair adds citations and removes none: GlobalGaloisDeformations §5.14 beside gap:defect-one-presentations in the routes and Needs lines of 6.1 and 6.5 and in the Layer 6 Dependencies; LocalGaloisDeformationRings §2.34 beside gap:rational-minimal-conditions in 3.5, 3.6 and 7.1 and in the Layer 3 and Layer 7 Dependencies; §§5.13–5.14, §2.34 and §3.9 in the two Scope sentences.

## C02 — What is left of gap:defect-one-presentations is a fact about the local problems, which GlobalGaloisDeformations says it does not state, but the contract still asks GlobalGaloisDeformations for it

The contract at line 1330 says it now covers only "that the local problems used here have Σ_(v∈S) δ_v = 0 over ℚ and Σ_(v∈S) δ_v ≤ 2 over imaginary quadratic fields". GlobalGaloisDeformations §5.14 closes by saying these values are properties of the chosen local problems and are not proved there, and its list of consumers at this head says that the values of `Σ_{v∈S} δ_v` for this roadmap's local problems "are not stated in this roadmap". So the remaining clause is addressed to a supplier that disclaims it twice, and nobody is visibly asked for it. The values are local: with δ_v = dim L_v − h⁰(G_v, ad⁰ρ̄) they are 0 for the unramified and the minimally ramified conditions, and sum to at most 2 over v | p for the finite flat conditions (CG18, proof of Proposition 5.1, p. 370). Either address this clause to LocalGaloisDeformationRings, next to gap:rational-minimal-conditions and gap:bianchi-local-types, which already request those local conditions, or state the two sums as a target of Layer 6 deduced from those contracts.

## C03 — The description explains both narrowed contracts of this roadmap by GlobalGaloisDeformations §5.14, but gap:rational-minimal-conditions is narrowed by LocalGaloisDeformationRings §2.34

The description's bullet reads: "`GL2ModularityLiftingPartII`: `gap:rational-minimal-conditions` and `gap:defect-one-presentations`. GlobalGaloisDeformations §5.14 gives the tangent formula and presentations in terms of local defects; …". At this head, line 1320 cites LocalGaloisDeformationRings §2.34 for the first contract and leaves the ramified case where the restriction to G_ℓ is absolutely irreducible and not vexing. The bullet would be right as: "`gap:rational-minimal-conditions`: LocalGaloisDeformationRings §2.34 gives the invariant-summand and vexing-prime conditions; the ramified, absolutely irreducible, non-vexing case remains. `gap:defect-one-presentations`: GlobalGaloisDeformations §5.14 gives the tangent formula and presentations in terms of local defects; the defect values of the local problems remain."

## N01 — The three rewritten paragraphs keep locators of the form "cg18 line N"

The routes of 5.2 (line 839), 6.1 (line 899) and 6.5 (line 970) end with "cg18 line 3205", "cg18 line 1706" and "cg18 line 3333". A reader holding the published paper cannot resolve these. The lemma, proposition or theorem number and the printed page already given are enough, so the line numbers can go.

## N02 — Untouched text: README.md uses extraction line numbers as locators throughout

README.md has 73 locators of the form "cg18 line N" or "cg18 lines N–M" across the layers, and nine more of the same form for cg20, scholze15, wiese07 and wiese14. The repair is that of N01, in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.2 selected-root comparison via AutomorphyLiftingBeyondTaylorWiles §3.9 (sampled) | p=7, N(x)=29, roots 2,4; p=3, F=ℚ(i), N(x)=13, roots ±i; roots 1,1 | p=7: T≡6, 2²−6²≡3=−(2−4)², α²−1≡3. p=3: T=0, 14²≡1=−(2i)², α²−1≡1. Roots 1,1: 0 | Units under the hypotheses; repeated root excluded on both sides |
| §3.9 hypotheses against 5.2 | n, p, clause (ii), roots | §3.9: n=2, p>2, clause (i) only, distinct roots, N(x)≡1 mod p. 5.2: p≥3, m associated to ρ̄, same roots | §3.9 covers 5.2 |
| 5.2 passage to H₁ | universal coefficients with K/O | H¹(Y,K/O)=H₁(Y,O)^∨, the first line of the proof of CG18 Lemma 5.8 (p. 376; cg18 line 3213) | Matches |
| 6.1 Taylor–Wiles sets (§5.13) and count (§5.14) over ℚ | ρ̄ odd, Q=∅; q=1; roots 2,4 over 𝔽₇ | a_ℚ=1 (c on ad⁰: 1,−1,−1); Σδ=0 gives h¹_L=h¹_{L⊥}+\|Q\|−1, so q≥1; q=1: A_∞=O; Frob on ad⁰(1): 4,1,2, h⁰=1 | Matches CG18 Props 3.2–3.3, pp. 311–312 |
| 6.5 Bianchi Taylor–Wiles system (sampled): sets and tangent bound | p split or inert; F=ℚ(√−3), p=3 | a_F=3; Σ_{v∣p}δ_v≤2, so h¹≤h¹_{L⊥}+\|Q\|−1; real-place value 1 would give +\|Q\|+1; ℚ(√−3) ramified at 3, excluded | Matches CG18 Props 5.1–5.2, pp. 370–371, and the proof of Theorem 5.11, pp. 379–380 |
| Contract gap:rational-minimal-conditions with §2.34 | CG18 Def 3.1 (1)–(4); ramified, ρ̄∣G_ℓ irreducible, not vexing | §2.34 gives (3) and (4); 2.2 gives (2); remaining case: ρ̄≅ρ̄(1) forces ω̄ quadratic unramified, hence vexing, so h¹(G_ℓ,ad⁰)=0+0 | Remainder correctly named |
| Contract gap:defect-one-presentations with §5.14 | δ_v=dim L_v−h⁰(G_v,ad⁰) | ℚ: −a_ℚ+Σδ=−1+0, CG18's −1 (p. 311); imaginary quadratic: −3+2=−1, the inequality (p. 370) | Precise; addressee in C02 |
| Contract sentence for §5.13 | p=3; size; norm condition | §5.13: p=3 included, \|Q_N\|=q, Nv≡1 mod pᴺ, distinct roots, augmented dual Selmer zero; CG18 Prop 3.3 (1)–(4) and 5.2 (1)–(4) the same | Faithful |
| Contract paragraph for §3.9 | clause (ii) | §3.9 assumes no lift; Gram and Lyndon steps use T_x mod m only; CG18 Lemma 9.6 proof (p. 416) uses only ρ̄(Frob_x) | Faithful |
| Headline `minimal_weight_one_modularity` | p=3 | `IsWeightOneResidual` asks 3≤p; 6.1 draws p=3 sets from §5.13; ρ̄ unramified at p gives ρ̄∣G_ℚ(ζp) absolutely irreducible (CG18 §3.1) | Consistent; elaborates with sorry only |
| Headline `minimal_lift_finite_image` | p=3 | Same route through 6.2 and 7.2; signature unchanged | Consistent; elaborates with sorry only |

- CG18 locators read in the text: Definition 3.1 (pp. 310–311), Propositions 3.2–3.3 (pp. 311–312), Theorem 3.26 (p. 339), Propositions 5.1–5.2 (pp. 370–371), Lemma 5.8 (p. 376), Theorem 5.11 and proof (p. 379), Lemma 9.6 (p. 416): 7 locators; printed page = extraction page + 296 (cg18 lines 584, 610, 638, 1706, 2960, 2986, 3205, 3324, 4782).
- Seeded sample: of the 15 targets, 5.2 and 6.5 fall in the changed text and were verified; the other 13 lie in untouched text the change does not affect.
- Supplier sections resolved at this head: AutomorphyLiftingBeyondTaylorWiles §§3.5, 3.9; GlobalGaloisDeformations §§5.13, 5.14 and its consumer list; LocalGaloisDeformationRings §2.34 (5 sections, all three roadmaps on main and earlier in the merge order). Since the previous review GlobalGaloisDeformations changed only a Check of 5.14 (the comparison with Gee's count), the consumer bullet for this roadmap and §8.8; the statements of 5.13 and 5.14 are as before. No new library declaration is cited.
- The record is kept: no layer or heading removed, retitled or added. The two deleted paragraphs are gap declarations replaced by citations, and no other README in the tree names gap:taylor-wiles-sets or gap:selected-root-residual-only.
- Automatic checks: all passed; the one note, on the whole-Mathlib import, is not a finding.
- Dependency check: `depcheck: 36 roadmaps, 171 edges, 0 problem(s)`. Outside this folder the pull request changes only the README files of its other listed folders.
- Elaboration: `lake env lean` on TauCetiRoadmap/GL2ModularityLiftingPartII/Suggested.lean gives two `declaration uses sorry` warnings (lines 142 and 180) and nothing else. The diff does not touch the file; the nine elaborated signatures show no dropped binder.
- Previous findings: none to repair (the previous review accepted). Its three small corrections and two format notes stand unrepaired in unchanged text and are restated above.

Overlap check: read GSp4NonregularModularityLifting, GL2ModularityLifting, SerreWeightAndLevelOptimisation, CompletedCohomologyAndLocalGlobalCompatibility; owners: Taylor–Wiles sets and generator counts, GlobalGaloisDeformations (GSp4NonregularModularityLifting asks it for its own symplectic sets); local minimal conditions, LocalGaloisDeformationRings; selected-root comparison, AutomorphyLiftingBeyondTaylorWiles; nothing else shared. Another open pull request (#4856) also rewrites the Layer 5 Dependencies line; the description says the later of the two merges main first.

Downstream use (changed clauses only): minimal weight-one R = T (6.2), behind `minimal_weight_one_modularity`, 2 clauses: Taylor–Wiles sets of size q including p = 3 → GlobalGaloisDeformations §5.13; presentation in q − 1 variables with augmentation quotient → GlobalGaloisDeformations §5.14 with gap:defect-one-presentations for the defect values. Conditional Bianchi R = T (6.6), 2 clauses: selected-root comparison → 5.2 via AutomorphyLiftingBeyondTaylorWiles §3.9; Taylor–Wiles sets → GlobalGaloisDeformations §5.13.

Source independence: changed passages only; 7 passages compared with 1 source (cg18), nothing shared beyond formulas and standard names; largest share cg18, 73 of 82 line-numbered locators; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 3 and 6–7 are the minimal weight-one R = T and finite-image theorems of Calegari–Geraghty 2018 (Theorem 3.26, Corollaries 1.5–1.6); Layers 4–7 their conditional minimal Bianchi R = T (Theorem 5.11). Rests on the README Summary and References and on cg18 §§3 and 5.

## Not verifiable

- CG22 (the published correction) is recorded as uncertified and was not opened; the changed text does not cite it.

## Source issues

- **Misprint** in cg18 at proof of Theorem 5.11, p. 379: the source says q is the dimension of the Selmer group of ad⁰ρ̄; it should be the dual Selmer group of ad⁰ρ̄(1), as in Proposition 5.2, which the same proof invokes for q ≥ 1; affects nothing.
- **Misprint** in cg18 at proof of Lemma 9.6, p. 416: the source says the displayed matrix with diagonal N(x)+1 and off-diagonal T_x has determinant T_x² − (1+N(x))²; it should be (1+N(x))² − T_x²; affects nothing.

## For the human reviewers

- none
