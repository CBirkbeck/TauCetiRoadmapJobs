# Review of ModularDataClassificationCertificates (pull request #4815 at c923202)

**Verdict:** needs changes

**Summary.** Needs changes, for two reasons, both in the new section 3.3. Section 3.3.3 says that a fixed fusion key may have continuously many raw solutions and that a finite fusion key does not imply finiteness of its fibre; for FullAdmissible data this is false, since the key determines S up to at most r^r choices and 3.3.1 leaves finitely many T (R01). The order bound of 3.3.1, which the summary announces as a result, is statable on Mathlib's carriers and is absent from `Suggested.lean` (R02). The arithmetic of 3.3.1 (the constant, the 5376 divisors, all twelve rows of the budget table) was recomputed and is correct. There are three small corrections and two format notes, none blocking; the scope questions stay with the human reviewers.

## R01 (P2) — For FullAdmissible data a fixed fusion key has a finite fibre, so the two non-finiteness sentences of 3.3.3 are false

Section 3.3.3 (lines 517–520) says "Each fixed fusion key may still have multiple or continuously many raw solutions" and "Neither fixed level, finite model multiplicities, normalized unitarity nor a finite fusion key implies that finiteness." A reader takes from this that the fibre reduction of 3.3.4 is a second open problem beside the fusion bound, and the whole compatible-basis apparatus of 3.3.2 is set up to serve it. It is not open.

Let a satisfy the four spectral conditions of 1.2 and have Verlinde coefficients N. With `SS†=D²I` and S symmetric, `Σ_k N_ij^k S_mk = D⁻² Σ_l S_li S_lj/d_l · (SS†)_ml = (S_mi/d_m) S_mj`. So each row `w_m=(S_mk)_k` is a joint eigenvector of the fusion matrices `N_i=(N_ij^k)_jk` with eigenvalues `S_mi/d_m`; the rows are independent, so the tuple `λ^(m)=(S_mi/d_m)_i` is one of the at most r joint eigenvalue tuples of the commuting matrices N_i, a set fixed by the key. Then `d_m=S_0m=λ^(0)_m` and `S_mi=λ^(0)_m·λ^(m)_i`: S is determined by the map m ↦ λ^(m), at most r^r matrices. The duality is read off S², and by 3.3.1 every twist is a root of unity of order dividing C, at most C^(r−1) tuples. A fixed key therefore has at most `r^r·C^(r−1)` FullAdmissible raw inputs, and under the bound H of 3.3.3 there are at most `(H+1)^(r³)·r^r·C^(r−1)` FullAdmissible inputs of rank r in all. The rank-two table of 3.1 shows the count at work: the two keys (ℤ/2 and Fibonacci) have eigenvalue tuples (1,±1) and (1,(1±√5)/2), which give exactly the four S-matrices listed.

Replace the two sentences by this statement as a target of 3.3.3 (needs 1.2 and 3.3.1), and say in 3.3.4 that, given a fusion bound H, hypotheses 1 and 2 hold with one branch whose parameter space is this finite set, so the only input 3.3.4 lacks for 3 ≤ r ≤ 12 is the bound H. Sections 3.3.2 and 3.3.4 may keep their text as a second route; "A branch parameter space may be continuous" stays true of parameters, not of raw images.

## R02 (P2) — The order bound of 3.3.1 is statable at the pins and is not in `Suggested.lean`

The README's summary gives "the explicit finite order bound for ranks one through twelve" as what 3.3 adds, and 3.3.1 states it for "an actual rank-r linear representation of SL₂(ℤ/n) with exact translation order n", with no use of FullAdmissible. The module docstring nevertheless says "no full-predicate statement is introduced here", as if the bound needed the norm, indicator and Galois carriers. It does not: the following elaborates against the pinned Mathlib with `sorry` as its only warning.

```lean
open Matrix in
theorem level_dvd (n r : ℕ) [NeZero n] (hr : r ≤ 12)
    (ρ : SpecialLinearGroup (Fin 2) (ZMod n) →* GL (Fin r) ℂ)
    (hn : orderOf (ρ ⟨!![1, 1; 0, 1], by simp [Matrix.det_fin_two]⟩) = n) :
    n ∣ 2 ^ 6 * 3 ^ 3 * 5 ^ 2 * 7 * 11 * 13 * 17 * 19 * 23 := by
  sorry
```

State this (or the sharper form: for every prime power p^e dividing n the number of squares among the units modulo p^e is at most r, or the additive budget `Σ c_p(e) ≤ r`) in `Suggested.lean` under Layer 3, and correct the docstring sentence to say that only the finite-list equivalence of 3.3.4 is not stated.

## C01 — Equation (17) of the source has the conjugate phase too; the README says it prints the positive one

In 2.1 (lines 157–159): "equation (16) has the conjugate ζ₄ phase and agrees with equation (39); equation (17) prints the conflicting positive phase." On page 10 of the cited version both (16) and (17) carry the overbar: (17) reads ρ_α(s) = P·conj(ζ₄)^α·e^(2πic/8)·S/p₊·Pᵀ, which with p₊ = D e^(2πic/8) is ζ₄^(−α) S/D, the formula of (39) and of this README. (A plain-text extraction of the page drops the overbars, which is where the supposed conflict comes from.) Replace the two sentences by "equations (16), (17) and (39) agree on the phase ζ₄^(−α)"; the Lean docstring needs no change.

## C02 — The theorem of 3.3.4 holds by unfolding its hypotheses

Hypotheses 1–3 of 3.3.4, with the invariance of 4, are together equivalent to the conclusion: given `∀a, FullAdmissible a ↔ ∃b∈L, RawEquivalent a b`, take one branch with X the inputs, f the identity and Z = L. The proof given in the text (lines 539–540) is three lines of transitivity. As a target it asks an implementer for nothing; say that it is the bookkeeping lemma that assembles a classification from branch statements, and keep as the targets the statements that carry content: invariance of FullAdmissible under relabeling (hypothesis 4, which is provable and is not a hypothesis), and, after R01, finiteness given a fusion bound.

## C03 — The description repeats the claim of R01

The description says "a finite fusion key is not a finite raw-data list" and "The conditional theorem does not assert that finite raw-fiber reductions exist for every rank." After R01 the right text is: "for FullAdmissible data each fusion key has finitely many raw inputs; the open input is a bound on the fusion coefficients."

## N01 — A few sentences of 3.3 and 2.1 still describe the work's history rather than mathematics

"External exact arithmetic has been crosschecked; the representation/orbit assembly and kernel verification remain obligations" (lines 467–468), "The original conductor/model proof owner is retained" (line 477), "These remain source-qualification gates" (lines 178–179), "This is a derived spectral bound, not the published complete modular-data list" and the instruction to prove the table "by exact enumeration or the nine-prime, thirteen-budget recurrence" (a procedure; the table and the definition of cost are the statement). A reader a year on needs only: the table is a finite arithmetic statement, and no member of the set is asserted to occur as a level.

## N02 — The definition of K in 3.3.1 is a code span broken over two lines

Lines 412–413 put `K={… ∏_{p∈…}p^(ε_p) | …}` in one inline code span across a line break; some renderers and scanners read the first line as raw text with TeX subscripts. An indented code block, or the span on one line, avoids it.

## Questions for the author

- Is a bound H on the fusion coefficients of FullAdmissible rank-r data available without realization? The Cauchy clause of II.1(7) makes each d_i²/D² a unit outside the primes of C, positive and summing to 1, which is the shape of the unit-equation argument in the rank-finiteness theorem of Bruillard–Ng–Rowell–Wang; I did not read that paper, so this is a question, not a claim.

## Previous findings

- R01 of the review of `ff16016` (the target of 3.3 not determinate for 3 ≤ r ≤ 12) — repaired: 3.3.4 now defines "`L={f_i(z) | i∈I, z∈Z_i}`" over specified collections and "makes no assertion that suitable finite Z_i exist for every r"; 3.3.1 gives K explicitly with a proof route; 3.3.2 names the complete-model theorem as "a separate premise". What is left is C02 and the new R01.
- R02 (certificate format and checker) — repaired: the subsection is gone; "No data format or checking procedure is part of these statements." One residual sentence is in N01.
- C01 (summary and module docstring silent on 3.3) — repaired: summary lines 13–15 and the docstring's sentence on "README §3.3"; the docstring's reason is now too broad (R02).
- N01 (process vocabulary) — partly: "OPEN", "UNRUN", "hosted build", `checker_sound` are gone from the README; the sentences in N01 above remain.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | BraidedFusionAndModularData §1.1 | yes (open new-roadmap pull request, named in the description) | yes: trace S-matrix, symmetry, unit row | |
| 1.3 | BraidedFusionAndModularData §2.2 | yes | yes: Verlinde formula for modular C | |
| 1.3 | BraidedFusionAndModularData §§3.1–3.2 | yes | yes: Gauss sums τ±; `(ST)³=τ⁻S²` in its inverse-twist convention | 1.3 conjugates it, as it says |
| 1.3 | PivotalSpherical Layer 10 | yes (main) | yes: balanced and ribbon structure, the twist | |
| 2.1 | BraidedFusionAndModularData §3.2 | yes | yes: the presentation `⟨s,t | (st)³=s², s⁴=1⟩` is a target there | |
| 3.2 | BraidedFusionAndModularData §§1.1, 2.2, 3.1–3.2 | yes | yes, and 3.2 says they supply nothing more | |
| 1.1 adapters, 3.3.1–3.3.4 | no other roadmap | — | — | Needs lines name §§1.1–1.2, 2.1, 3.1–3.3 of this README only |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.3.1 constant C and K | product; divisor count | 64·27·25·7·11·13·17·19·23 = 321253732800; 7·4·3·2⁶ = 5376 | as stated | none |
| 3.3.1 square-unit sizes | 2^e, e=1..7; 3^e; 5^e; 7²; 29 | 1,1,1,2,4,8,16; 1,3,9,27; 2,10,50; 21; 14 | max exponents 6,3,2,1; p ≤ 23 | none |
| 3.3.1 conjugation identity | diag(u,u⁻¹)·t·diag(u⁻¹,u) | `[[1,u²],[0,1]]` = t^(u²) | spectrum of ρ(t) stable under λ ↦ λ^(u²) | none |
| 3.3.1 budget table | enumeration of all 5376 divisors with costs 2:0,0,0,0,2,4,8; 3:0,0,3,9; 5:0,2,10; 3,5,6,8,9,11 | (8,24),(18,120),(30,168),(34,240),(57,840),(71,840),(87,1680),(124,2520),(155,3360),(196,9240),(263,10920),(298,18480) | all twelve rows agree | none |
| Budget against known data | Fibonacci N=5; PSU(2)₅ N=7, r=3; Ising N=16, lift 48; rank one | costs 2 ≤ 2; 3 ≤ 3; 2 ≤ 3; scalar lifts have order dividing 12, set keeps 8, 24 | consistent; bound sharp at r=2,3 | none |
| 3.3.3 fibre of a fusion key | joint eigenvectors of N_i; rank two | `Σ_k N_ij^k S_mk=(S_mi/d_m)S_mj`; ≤ r^r·C^(r−1); rank two: 2 keys × 2 tuples = 4 S-matrices of 3.1 | text's non-finiteness false | R01 |
| 3.3.4 iff | one branch, X = inputs, f = id, Z = L | hypotheses 1–3 ⇔ conclusion | formal | C02 |
| 3.3.1 in Lean | probe theorem on `SpecialLinearGroup (Fin 2) (ZMod n) →* GL (Fin r) ℂ` | elaborates, `sorry` only | statable, absent | R02 |
| 1.1 adapters, `D²=1/\|s_uu\|²` | unitary row u, d_j=s_uj/s_uu real; rank one s_uu=−i | Σ\|s_uj\|²=1 ⇒ D²\|s_uu\|²=1; −1/(−i)² = 1 = D² | true, sign needed | none |
| 2.1 / `lift_relations` | phases for general α | ρs²=(−1)^α S²/D²; (ρsρt)³ phase e^(−2πi·3α/4)e^(2πi·3α/12)e^(−2πi·3c/24)·p⁺/D³ = (−1)^α/D² | holds | none |
| 2.1 phase against the source | page 10, equations (16), (17) rendered | both print conj(ζ₄)^α | README's "(17) prints the positive phase" wrong | C01 |
| 1.3 Check | ℤ/3 | p⁺=1+2ω=i√3; balancing S₁₁=ω·ω/ω=ω | as stated | none |
| 3.1 / `rank_one_classification` | N=0, any N | twists⁰=1; unique permutation of Fin 1; (ST)³=1=p⁺S² | iff holds | none (marked sanity check) |
| 3.1 / `rank_two_classification` | member d=−1, h=1/4 | S²=2I, p⁺=1+i, (ST)³=(2+2i)I | member satisfies core | none |
| 1.2 bullets against II.1 | items 1–10, footnote 4, equations (9)–(12) | ten items; norm = product of distinct conjugates; (9) conjecture, (10),(12) observations, (11) cited | as stated | none |
| 2.2 | Prop 4.1, Lemma 5.3, Props 5.2, 5.4; ring of dimension 143 | found at ABPP2023 lines 428, 504, 492, 515, 494–495; count 10628 at line 59 | as stated | none |
| 3.2 | §VI lemmas, Table VII, (152)–(153), Appendix G numbering | Lemma VI.1, Prop VI.2, Lemmas VI.3–VI.4 on pp. 39–47; Appendix G §1 = Rank 2, §2 = Rank 3 | as stated | none |

- Downstream use: rank-two classification (3.1, `rank_two_classification`), 4 clauses: raw input → `NumericalInput`; core → `CoreConditions`; integer Verlinde and balancing → `verlinde`, `SourceBalancing`; list → `rankTwoMembers`. All provided.
- Downstream use: level bound for rank ≤ 12 (3.3.1), 3 clauses: representation of `SL₂(ℤ/n)` → Mathlib `Matrix.SpecialLinearGroup`, `ZMod`; exact translation order → `orderOf`; bound → numeral. All provided by Mathlib; not stated (R02).
- Downstream use: conditional exhaustiveness for ranks 3–11 (3.2), clauses: FullAdmissible → 1.2 with 2.1; lists L_r → Appendix G as a README target; MTC realization and the §VI inputs → explicit hypotheses, with BraidedFusionAndModularData §§1.1, 2.2, 3.1–3.2 for the interfaces. Not statable at the pins, as the docstring says.
- Source locators checked against the text: Ng–Rowell–Wen Propositions II.1 (pp. 7–9) and II.4 (pp. 10–12), equations (14)–(17), (24)–(29), (39), (41), Definition II.5, §VI lemmas, Appendix G §1 (pp. 208–209, the eight members (1,1)–(3,2)); ABPP2023 six locators.
- Library: `Matrix.SpecialLinearGroup`, `ZMod`, `Matrix.GeneralLinearGroup`, `orderOf` used in the probe statement; one-tactic probes of `rawEquivalent_equivalence` and `rank_one_classification` did not close.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else; `#check` of the 18 declarations compared with the README: `chargeMatrix` has no `[NeZero r]` binder and needs none.
- Dependency check: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the folder.
- Pull request text: adds a new roadmap; the description's account of 3.3 and 1.1 matches the head except C03; the supplier still open is named.
- Overlap check: read BraidedFusionAndModularData, ConcreteFusionCategories, ModularRepresentationCertificates (no roadmap on main is close); the categorical S-matrix, Verlinde formula, Gauss sums, projective relations and the `SL₂(ℤ)` presentation are owned by BraidedFusionAndModularData and cited; ModularRepresentationCertificates owns generator-level witnesses and no level bound; numerical admissibility, raw equivalence, the lifts, the level bound and the lists are this roadmap's; nothing else shared.
- Source independence: 9 passages compared with 2 sources (the bullets of 1.2 and the paragraphs of 2.1 with Propositions II.1 and II.4; 3.1's table and 3.2's first two paragraphs with Appendix G and §VI.B; 2.2 with ABPP2023 §§4–5; 3.3.1 and 3.3.4 have no source text), none shared beyond formulas and lists of hypotheses; largest share Ng–Rowell–Wen, roughly 35 of 60 locators; contents compared with Ng–Rowell–Wen (§§I–VI, appendices A–G): independent, the layers are admissibility, reductions and lists, and 3.3 has no counterpart there.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023, modular data up to rank 12); 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 2.1 uses Ng–Wang–Wilson (2023) for symmetric bases; rests on the README and the two texts read. The bound of 3.3.1 is the roadmap's own derivation.

## Not verifiable

- Nobs–Wolfart (Hauptsatz 1 and 2, §6, Satz 8): not read; the README cites it through Ng–Wang–Wilson and owns the statements.
- EGNO Proposition 8.13.8 and the Ng–Wang–Wilson locators of 2.1: not reopened this round; the earlier rounds read them.
- The published numbering of Ng–Wang–Wilson against arXiv v1; the README ties its locators to v1.
- Table VII against every case of §VI.B, and Appendix G for ranks 3–12: only §1 and the opening of §2 were read.
- Whether a fusion bound H holds for numerical data (the question above).
- Ng–Rowell–Wen and Ng–Wang–Wilson are not in the roadmap's source manifest.

Automatic checks set aside as false positives: the TeX scanner's hit on the definition of K in 3.3.1, which is inside an inline code span that runs over a line break (N02 offers a form that avoids it).

## Source issues

- none

## For the human reviewers

- Scope: the lists come from a computer search; Ng–Rowell–Wen v2 is an 828-page arXiv preprint, mostly tables, and states completeness in its abstract and §I.C, not as a numbered theorem.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe several hundred pages of tables. The preprint's licence was not examined.
- Scope: 3.3.1 (level bound, budget table) and 3.3.4 are the roadmap's own derivations; no source in the README states them. The argument of 3.3.1 was checked here by hand and by enumeration.
- Scope: 2.1 owns irreducibility and invariance of the selected Weil models, which its source takes from Nobs–Wolfart; that text was read by neither the author nor this review.
- Scope: the credits line (README line 606) and the description name machine assistance in drafting and source review.
