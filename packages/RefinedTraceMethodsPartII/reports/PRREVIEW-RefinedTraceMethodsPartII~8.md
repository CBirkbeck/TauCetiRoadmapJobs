# Review of RefinedTraceMethodsPartII (pull request #5313 at 405d8d2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `75279ac`, with the pull request's title and description read against this head. The change completes the scope section's list of imports with SchemeKTheoryOperations §5.17 and replaces the extraction line numbers in §4.3 and §6.2 by the sources' own locators, each of which was found at the place now cited; SchemeKTheoryOperations §5.17, restated since for smooth algebras over a perfect 𝔽_p-algebra, still covers the use made of it here. No finding; two small corrections carried over from the previous review (the inherited Witt-vector gap, and line-number locators in untouched text), none blocking, and no format note. Nothing is left for a human to decide.

## C01 — The inherited gap `bigwitt-ptypical-decomposition` is still declared

This gap was on `main` before the change and does not block. §§6.2 and 7.2 pass from the p-typical answers to `W_{T(a,b,r)}(k)` and `W_{re}(R)/V_eW_r(R)` through a splitting `W_S(R) ≅ ∏_{d ∈ S ∩ J_p} W_{s_S(d)}(R)` that no section states: the token stands in the overview, in §6.2 (lines 510, 512), in §7.2, in the Layer 6 and Layer 7 Dependencies (lines 526, 564) and in the contract at line 893. QWittVectors §1.5 on `main` compares `W_{Div(p^a)}` with truncated p-typical vectors and has no product over the d prime to p. Either repair works: state the contract's statement in QWittVectors as a new unit at the end of its Layer 1, with a needs line citing its §§1.3–1.5, and cite that unit in place of the token; or state it in Layer 1 here, with a sentence saying that it belongs in QWittVectors Layer 1.

## C02 — Untouched text still cites sources by line numbers of a text extraction

Outside the two sentences this change rewrote, the README has 93 locators of the form "<source> line N" (for example "hesselholt-axes line 100" in §5.3's Check, line 480, and "akn24 Corollary 5.5, line 2084", line 776), and Suggested.lean has two in the docstrings of `cuspCount` and `cuspTruncationSet` ("hn-cusp line 20", "hesselholt-cusp-polytopes line 384"). A reader holding the published or arXiv text cannot resolve them. Each would be replaced by the source's own theorem, section or printed page, as §4.3 and §6.2 now do; for the two docstrings: hn-cusp, Introduction, the paragraph before Theorem A, and the corresponding definition in hesselholt-cusp-polytopes.

## Previous findings

The previous report (at `75279ac`) had no finding; its four small corrections stand as follows.

- C01 (scope imports omit SchemeKTheoryOperations §5.17) — repaired: line 825 now reads "Homotopy invariance of nonconnective K-theory for perfect 𝔽_p-algebras: SchemeKTheoryOperations §5.17."
- C02 (extraction line numbers in the rewritten sentences of §4.3 and §6.2) — repaired: §4.3 cites "speirs-axes §2 and hesselholt-axes, Introduction, p. 2", "amm-perfectoid Proposition 5.1; hn-cusp §1, p. 3", and riggenbach-cusp §2 for the p-adic perfectoid analogue; §6.2 cites "hn-cusp Theorem A".
- C03 (inherited gap `bigwitt-ptypical-decomposition`) — not repaired: the token and its contract stand as before; C01 above.
- C04 (line-number locators in untouched text) — not repaired: 93 in the README, two in Suggested.lean; C02 above.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| §4.3, regular case locators (changed) | speirs-axes §2; hesselholt-axes Introduction p. 2 | speirs-axes line 128, under heading "2." at line 109: "k is regular" gives birelative ≃ relative; hesselholt-axes line 55, arXiv page 2: lower map an equivalence since k regular | support the sentence |
| §4.3, perfect case locators (changed) | amm-perfectoid Prop 5.1; hn-cusp §1 p. 3 | hn-cusp line 101, after heading "1." at line 66, running head "3": K(k[t]) → K(k) an equivalence, k perfect 𝔽_p-algebra (line 11) | support the sentence |
| §4.3, riggenbach-cusp clause (changed) | riggenbach-cusp §2 | line 152, in §2 (heading line 113): R perfectoid over a perfectoid valuation ring, K(R; ℤ_p) → K(R[t]; ℤ_p) isomorphism | README says "p-adic analogue ... perfectoid algebras over a perfectoid valuation ring": agrees |
| §4.3 hypothesis via SchemeKTheoryOperations §5.17 at this head | R = A; k = 𝔽_p[x^{1/p^∞}]; 𝔽_p[ε]/ε² | §5.17 now: R smooth over perfect A, "for instance A itself", NK_n(Spec R) = 0 all n. Perfection: not noetherian, covered. Dual numbers: not perfect (ε^p = 0), NK_1 ≠ 0 from unit 1+εT | holds |
| §6.2 vs hn-cusp Theorem A (changed locator, sampled) | hypotheses; (a,b,r) = (2,3,0) | source lines 27–30: k perfect 𝔽_p-algebra, a, b ≥ 2 coprime, j = 2r ≥ 0, others zero; README the same. S(2,3,0) = {1,2,3,4,6}, T = {1}, group W_{1}(k) = k = Pic of the cusp | holds |
| Scope bullet, line 825 (changed) | against §§4.3, 6.2 and the contract at line 913 | all three cite §5.17 for perfect 𝔽_p-algebras; SchemeKTheoryOperations line 1964 states it | holds |
| `ncard_cuspCoprimeSet` (cited by §6.2) | (2,3,0) | 2·\|T\| = 2; (2r+1)(a−1)(b−1) = 1·1·2 = 2 | holds |

The rows of the other statements stand as in the previous review, of `75279ac`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | SchemeKTheoryOperations §5.2 | yes, `main` and head | yes: NK_n = 0 for regular noetherian rings, every n | unchanged citation |
| §4.3 | GeneralAlgebraicKTheory §10.5 | yes, `main` | yes: fundamental theorem with NK terms | unchanged citation |
| §4.3 | SchemeKTheoryOperations §5.17 | yes, added by this pull request | yes: NK_n(Spec R) = 0 for R smooth over a perfect 𝔽_p-algebra A, A itself included | restated since `75279ac`; still covers the use |
| §6.2 | SchemeKTheoryOperations §§5.2, 5.17 | yes | yes, through §4.3 | |
| Scope and ownership, imports | SchemeKTheoryOperations §5.17 | yes | yes | new bullet clause |

- Source locators checked against the text: 5 in 5 sources (speirs-axes §2; hesselholt-axes Introduction, p. 2 of the arXiv version the References name; hn-cusp §1, p. 3; hn-cusp Theorem A; riggenbach-cusp §2); amm-perfectoid Proposition 5.1 stands as read in the previous review.
- Seeded sample: of the fifteen sampled targets only §6.2 lies in a changed passage; its locator and hypotheses were compared (row above).
- Cross-roadmap citations resolved: 5 (table). SchemeKTheoryOperations' consumer sentence for this roadmap names §§4.3 and 6.2, which is right.
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: Suggested.lean gives three `sorry` warnings (lines 63, 71, 79) and nothing else; the file is unchanged since the merge base, so no signature changed and no one-tactic probe was rerun.
- Automatic checks: all pass at this head; one inherited gap reported (C01) and a bare `import Mathlib` (no remark).
- Pull request text: the title and description were read against this head. For this folder they say that SchemeKTheoryOperations §5.17 closes its gap, that §5.17 "is stated for every smooth algebra over a perfect 𝔽_p-algebra" and that this roadmap "uses it for the perfect 𝔽_p-algebras themselves": all three agree with the head. "README files only (8)" and "7 new units in 5 supplier roadmaps" agree with the diff against `main` (8 README files, nothing outside the pull request's own eight folders). No heading, layer or Lean declaration of this folder is removed or added, and the description claims none. No sentence found that the head contradicts.

Overlap check: read RefinedTraceMethods, PrismaticCohomologyPartIII and PrismaticCohomologyPartII (`main`); the third list is empty and no other open pull request changes this folder. The one object the change touches, homotopy invariance of nonconnective K-theory over perfect 𝔽_p-algebras, is owned by SchemeKTheoryOperations §5.17; nothing else shared.

Source independence: changed passages only; 3 passages compared with 5 sources (amm-perfectoid, hn-cusp, riggenbach-cusp, speirs-axes, hesselholt-axes), none shared beyond forced wording (the Theorem A formula); largest share akn24; contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 5–7 and 9 are the computations of Hesselholt (2005), Speirs (2019), Hesselholt–Nikolaus (2019), Riggenbach (2022) and Antieau–Krause–Nikolaus (2024); the comparison of §4.3 that the change re-sources is Antieau–Mathew–Morrow (2022), Proposition 5.1. Rests on the README summary and References, and on amm-perfectoid §5.1 as read.

## Not verifiable

- larsen-mixed and bach-hypersurfaces (§2.6): settled as uncertified; the change does not touch them.

## Source issues

- none

## For the human reviewers

- none
