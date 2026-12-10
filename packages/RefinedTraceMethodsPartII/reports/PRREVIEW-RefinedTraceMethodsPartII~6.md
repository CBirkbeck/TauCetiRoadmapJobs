# Review of RefinedTraceMethodsPartII (pull request #5313 at cf484cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `8671a3a`. The change replaces the declared gap for homotopy invariance over perfect 𝔽_p-algebras with citations of the new SchemeKTheoryOperations §5.17 in the overview, §4.3, §6.2, the Layer 4 and Layer 6 dependencies and the supplier contracts. §5.17 states exactly what §4.3 and §6.2 use, and it agrees with amm-perfectoid Proposition 5.1 applied with R = A, where K denotes nonconnective K-theory. So the cusp theorem over perfect 𝔽_p-algebras that are not noetherian now rests on a supplier section. No finding; four small corrections and no format notes, none blocking. Nothing new is left for a human to decide.

## C01 — The import list under Scope and ownership does not name SchemeKTheoryOperations §5.17, which §§4.3 and 6.2 now import

A reader who takes the scope section's list of imports as complete does not learn that the perfect, non-noetherian case of NK-vanishing now comes from a supplier. The list (line 825) names only "Vanishing of NK and of negative K-groups for regular noetherian rings: SchemeKTheoryOperations §5.2". The supplier contracts (line 913) and §4.3 (line 390) cite §5.17. On `main` the statement was a declared gap, so its absence there was right; this change turned it into an import. The bullet would be complete with a clause such as "; homotopy invariance of nonconnective K-theory for perfect 𝔽_p-algebras: SchemeKTheoryOperations §5.17".

## C02 — The rewritten sentences of §4.3 and §6.2 keep locators that only a text extraction can resolve

A reader holding the arXiv versions cannot find "hn-cusp line 101". The §4.3 parenthetical (line 388) reads "amm-perfectoid Proposition 5.1, line 558; hn-cusp line 101; riggenbach-cusp line 152; speirs-axes line 128; hesselholt-axes line 55", and §6.2 (line 510) cites "hn-cusp Theorem A, line 27". The places in the sources themselves are:
- amm-perfectoid Proposition 5.1, p. 13;
- hn-cusp §1, p. 3 (the sentence after the cartesian square);
- riggenbach-cusp §2, p. 4;
- speirs-axes §2, p. 3;
- hesselholt-axes, Introduction, p. 2;
- hn-cusp Theorem A, p. 1.

The speirs-axes and hesselholt-axes passages use only that k is regular. They would sit better after the regular-noetherian sentence than after the sentence that now cites §5.17.

## C03 — The inherited gap `bigwitt-ptypical-decomposition` is still declared

This gap was already on `main`; it does not block. §§6.2 and 7.2 pass from p-typical answers to `W_{T(a,b,r)}(k)` and `W_{re}(R)/V_eW_r(R)` through a splitting that no section states. The token appears in the overview (line 15), §6.2 (lines 510, 512), §7.2 (lines 546, 550), the Layer 6 and Layer 7 Dependencies, and the contract at line 893. QWittVectors on `main` has, in §1.5, only the comparison of `W_{Div(p^a)}` with truncated p-typical vectors, with no product over the d ∈ S prime to p, and no other roadmap on `main` states it. Two repairs would work:
- State the contract's statement in QWittVectors as §1.9 at the end of Layer 1, after §1.8 (the next free id there), with a needs line citing §§1.3–1.5, and cite QWittVectors §1.9 in place of the token.
- State it in Layer 1 here, with a sentence saying that it belongs in QWittVectors Layer 1.

## C04 — Untouched text: README throughout, and the Suggested.lean docstrings of `cuspCount` and `cuspTruncationSet` (lines 47 and 52): about 200 more locators give line numbers of a text extraction

The README has 205 locators of the form "<source> line N", at `main` as at this head. Suggested.lean has two more. A reader holding the published or arXiv text cannot resolve them. A separate pull request would replace each one with the source's own theorem, section or printed page, as C02 does for the two changed sentences.

## Verified sound

Previous review: it accepted the pull request that added this roadmap and left no open finding, so there was nothing to repair. The worker reported no change since the head that review read.

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| §4.3, hypothesis from SchemeKTheoryOperations §5.17 (changed) | k = 𝔽_p; k = 𝔽_p[x^{1/p^∞}]; k = 𝔽_p[ε]/ε² | 𝔽_p: §5.2. 𝔽_p[x^{1/p^∞}]: perfect, chain (x^{1/p^m}) strictly increasing, §5.17. Dual numbers: ε^p = 0, det[1+εt] ≠ 1, NK_1 ≠ 0 | holds |
| §4.3 identifications | difference term | K(A_d,I_d) vs K(A_d,B_d,I_d) differ by ∏_d fib(IK(k[x])→IK(k)), homotopy NK_n(k)^d; cusp: by fib(IK(k[t])→IK(k)) | vanish exactly when NK_*(k) = 0 |
| §4.3 Check (changed) | 𝔽_p, 𝔽_{p²}; perfection of 𝔽_p[x,y]/(xy) | fields: dimension 0, regular noetherian, §5.2 suffices; the perfection is perfect, not noetherian, so it needs §5.17 | holds |
| §6.2 route (changed) | 𝔽_3×𝔽_3; perfection of 𝔽_3[t]; (2,5), r = 0 | 𝔽_3×𝔽_3 regular noetherian → §5.2; perf(𝔽_3[t]) → §5.17, which the §6.2 Check needs. S(2,5,0) = {1,2,3,4,5,6,8,10}, T = {1,3}, s_T(1) = 2: ℤ/9 | holds |
| §6.2 vs hn-cusp Theorem A (sample) | hypotheses and degrees | source: k perfect 𝔽_p-algebra, a, b ≥ 2 coprime, j = 2r ≥ 0, other groups zero (hn-cusp lines 27–30); README the same | holds |
| §4.3 locators (sample) | five sources | amm Prop 5.1 (lines 558–569); hn-cusp line 101 (K(k[t]) ≃ K(k)); riggenbach-cusp line 152; speirs-axes lines 128–132; hesselholt-axes lines 55–57 (k regular) | support the sentence (C02) |
| Contract §5.17 and SchemeKTheoryOperations §5.17 | R = A in amm Prop 5.1 | K nonconnective (amm line 81); K(A) ≃ KH(A); the proof shows K(A) → K(A[T]) is an equivalence (lines 565–569), so NK_n(A) = 0 for n ∈ ℤ | holds |
| Overview sentence on SchemeKTheoryOperations (changed) | §5.2, §5.17 at head | §5.2 (SKTO line 1752): regular noetherian NK = 0; §5.17 (line 1964): perfect 𝔽_p-algebras | holds |
| `ncard_cuspTruncationSet` (headline, unchanged) | (2,3,0), (2,3,1), (2,5,0) | \|S\| = 5, 11, 8; 2\|S\|+2 = 12, 24, 18 = (a+1)(b+1)+2rab | holds |
| `ncard_cuspCoprimeSet` | (2,3,1), (2,3,2), (2,5,0) | T = {1,5,7}, {1,5,7,11,13}, {1,3}; 2\|T\| = 6, 10, 4 = (2r+1)(a−1)(b−1) | holds |
| `card_noCyclicRepetition` | (d,m) = (3,2), (3,1), (0,1), (2,4) | counts 6, 0, 0, 2; formula 4+2, 2−2, −1+1, 1+1 | holds |
| C03: the p-typical splitting in §6.2 | QWittVectors §§1.1–1.8 on `main` | §1.5 covers W_{Div(p^a)} only; no product over d ∈ S ∩ J_p | not provided (inherited gap) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | SchemeKTheoryOperations §5.2 | yes, `main` and head, unchanged | yes: NK_n(X) = 0 for regular noetherian X, every n | ring form through its §5.6 and §2.5 |
| §4.3 | GeneralAlgebraicKTheory §10.5 | yes, `main` | yes: fundamental theorem with NK_j(R) in every degree | |
| §4.3 | SchemeKTheoryOperations §5.17 | yes, added by this pull request | yes: NK_n(Spec A) = 0 for every n and every perfect 𝔽_p-algebra A, and the ring form through §2.5 | agrees with amm Prop 5.1 |
| §6.2 | SchemeKTheoryOperations §5.2 | yes | yes, through §4.3 | |
| §6.2 | SchemeKTheoryOperations §5.17 | yes | yes, through §4.3 | |

- Downstream use: §6.2, 8 clauses: k perfect → Mathlib `PerfectRing`; a, b coprime → `Nat.Coprime`; conductor → `frobeniusNumber_pair`; relative K → GeneralAlgebraicKTheory §8.1; NK_*(k) = 0 → SchemeKTheoryOperations §5.2 / §5.17; birelative = TC fibre → §4.2 and RefinedTraceMethods §4.18; F → §6.1; ∏W_h(k) ≅ W_T(k) → no provider (inherited gap, C03).
- Source locators checked against the text in the changed passages: 7 in 5 sources (amm-perfectoid Proposition 5.1; hn-cusp Theorem A and p. 3; riggenbach-cusp §2; speirs-axes §2; hesselholt-axes Introduction; the amm-perfectoid conventions on K). Seeded targets in the change: §4.3 and §6.2. The other sampled targets lie in untouched text that the change does not affect.
- Library declarations opened at the pin: `PerfectRing` in `Mathlib/FieldTheory/Perfect.lean`; `frobeniusNumber_pair` in `Mathlib/NumberTheory/FrobeniusNumber.lean`.
- Cross-roadmap citations resolved: 5 (table above). Every `§5.17` in the README (lines 388, 390, 395, 406, 510, 512, 526, 913) is in §4.3, §6.2, their Dependencies or the contract, as the contract says. No passage still names the closed gap.
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`. SchemeKTheoryOperations is at position 41 of the merge order, this roadmap at 362. Nothing changed outside the pull request's own folders.
- Elaboration: Suggested.lean is unchanged since the merge base. `lake env lean` gives three `sorry` warnings (lines 63, 71, 79) and nothing else. The elaborated signatures of the six declarations match their README statements.
- Pull request text: this head (cf484cd) and the pull request's later head 3ce0a57 have identical text in this folder. The description's counts (8 units, 6 suppliers, 5 gaps) and its DerivedModuleAlgebra §0.26 describe 3ce0a57. Its row for this roadmap (§5.17 closes this roadmap's gap) is right.

Overlap check: read RefinedTraceMethods (`main` and the open revisions #5304, #4186, #4189, #4349, #4355), PrismaticCohomologyPartIII and PrismaticCohomologyPartII (`main`); the third list is empty. The one object this change touches, homotopy invariance of nonconnective K-theory over perfect 𝔽_p-algebras, is owned by SchemeKTheoryOperations §5.17; a search by object of `main` and the open heads finds no other statement of it.

Source independence: changed passages only; 6 passages compared with 5 sources (amm-perfectoid, hn-cusp, riggenbach-cusp, speirs-axes, hesselholt-axes), none shared beyond forced wording (longest run: "smooth algebras over perfect 𝔽_p-algebras", 5 words, and the Theorem A formula); largest share akn24, 52 of 235 source-id occurrences; contents not compared again, since the diff adds, removes and reorders no layer.

Research link: Layers 5–7 and 9 are the computations of Hesselholt (2005), Speirs (2019), Hesselholt–Nikolaus (2019), Riggenbach (2022) and Antieau–Krause–Nikolaus (2024). The comparison in §4.3 that the change re-sources rests on Antieau–Mathew–Morrow (2022), Proposition 5.1. Based on the README summary and References, and on amm-perfectoid §5.1 as read.

## Not verifiable

- larsen-mixed and bach-hypersurfaces (§2.6): settled as uncertified; the change does not touch them.

Automatic checks set aside as false positives: a re-run of the full check from the command line, which is not told this pull request's own folders, reported the edits to CohomologyOfGroups and SymplecticReidemeisterTorsionModSquares as changes outside the roadmap folder that are not supplier additions. Both are consumer folders that this pull request owns, and each has its own review; the worker's own run passed.

## Source issues

- none

## For the human reviewers

- none
