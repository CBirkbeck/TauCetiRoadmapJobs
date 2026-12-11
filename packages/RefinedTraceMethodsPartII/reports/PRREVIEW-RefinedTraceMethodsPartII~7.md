# Review of RefinedTraceMethodsPartII (pull request #5313 at 75279ac)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `8671a3a`. The change replaces the declared gap for homotopy invariance over perfect 𝔽_p-algebras by citations of the new SchemeKTheoryOperations §5.17 in the overview, §4.3, §6.2, the Layer 4 and Layer 6 dependencies and the supplier contracts; this folder and SchemeKTheoryOperations are textually the same as at the head the previous review read. §5.17 states what §4.3 and §6.2 use, and it agrees with amm-perfectoid Proposition 5.1 taken with R = A, where K is nonconnective K-theory. No finding; four small corrections (the same four as in the previous review, none repaired, none blocking) and no format note. Nothing is left for a human to decide.

## C01 — The import list under Scope and ownership does not name SchemeKTheoryOperations §5.17, which §§4.3 and 6.2 now import

A reader who takes the scope section's list of imports as complete does not learn that NK-vanishing for perfect 𝔽_p-algebras that are not noetherian now comes from a supplier. The bullet (line 825) reads "Vanishing of NK and of negative K-groups for regular noetherian rings: SchemeKTheoryOperations §5.2", while §4.3 (line 390) and the supplier contracts (line 913) cite §5.17. On `main` the statement was a declared gap, so its absence from the imports was right; this change made it an import. A clause such as "; homotopy invariance of nonconnective K-theory for perfect 𝔽_p-algebras: SchemeKTheoryOperations §5.17" would complete the bullet.

## C02 — The rewritten sentences of §4.3 and §6.2 keep locators that only a text extraction can resolve

A reader holding the arXiv versions cannot find "hn-cusp line 101". The parenthesis of the §4.3 sentence the change rewrote (line 388) reads "amm-perfectoid Proposition 5.1, line 558; hn-cusp line 101; riggenbach-cusp line 152; speirs-axes line 128; hesselholt-axes line 55", and §6.2 (line 510) has "hn-cusp Theorem A, line 27". In the sources' own numbering these are: amm-perfectoid Proposition 5.1 (§5.1); hn-cusp, Introduction, the paragraph after the cartesian square of K and TC; riggenbach-cusp §2, the paragraph after its first pullback square; speirs-axes, the paragraph after the birelative square for `A_d`; hesselholt-axes, Introduction, the paragraph after the square of K-theory spectra; hn-cusp Theorem A.

The speirs-axes and hesselholt-axes passages use only that k is regular, and the riggenbach-cusp passage concerns perfectoid algebras over a perfectoid valuation ring with p-adic coefficients. They would sit better after the sentence on regular noetherian rings (the first two) and in Layer 7 or §6.2's perfectoid remarks (the third) than after the sentence that now cites §5.17, which only amm-perfectoid Proposition 5.1 and the hn-cusp passage support for perfect 𝔽_p-algebras.

## C03 — The inherited gap `bigwitt-ptypical-decomposition` is still declared

This gap was on `main` before the change and does not block. §§6.2 and 7.2 pass from the p-typical answers to `W_{T(a,b,r)}(k)` and `W_{re}(R)/V_eW_r(R)` through a splitting `W_S(R) ≅ ∏_{d ∈ S ∩ J_p} W_{s_S(d)}(R)` that no section states: the token stands in the overview (line 15), §6.2 (lines 510, 512), §7.2 (lines 546, 550), the Layer 6 and Layer 7 Dependencies and the contract at line 893. QWittVectors on `main` has in Layer 1 the units §§1.1–1.6 and 1.8; its §1.5 compares `W_{Div(p^a)}` with truncated p-typical vectors and has no product over the d prime to p. Either repair works: state the contract's statement in QWittVectors as a new unit at the end of its Layer 1, after §1.8, with a needs line citing its §§1.3–1.5, and cite that unit in place of the token; or state it in Layer 1 here, with a sentence saying that it belongs in QWittVectors Layer 1.

## C04 — Untouched text: README throughout, and the Suggested.lean docstrings of `cuspCount` and `cuspTruncationSet` (lines 47 and 52): locators give line numbers of a text extraction

The README cites sources by "<source> line N" in about 145 places, at `main` as at this head, and Suggested.lean in two more ("hn-cusp line 20", "hesselholt-cusp-polytopes line 384"). A reader holding the published or arXiv text cannot resolve them. A separate pull request would replace each by the source's own theorem, section or printed page, as C02 asks for the two changed sentences.

## Verified sound

Previous review (at cf484cd): no finding to repair; its four small corrections are unrepaired and are C01–C04 above. `git diff cf484cd 75279ac` is empty for this folder and for SchemeKTheoryOperations.

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| §4.3, hypothesis via SchemeKTheoryOperations §5.17 (changed) | k = 𝔽_p; 𝔽_p[x^{1/p^∞}]; 𝔽_p[ε]/ε² | 𝔽_p: regular noetherian, §5.2. 𝔽_p[x^{1/p^∞}]: perfect, ideal (x^{1/p^m})_m not finitely generated, §5.17. Dual numbers: ε^p = 0 ≠ ε, unit 1+εt nonconstant, NK_1 ≠ 0 | holds |
| §4.3 identifications | the difference terms | K(A_d,I_d) vs birelative: ∏_d fib(IK(k[x])→IK(k)), homotopy NK_n(k)^d; cusp: fib(IK(k[t])→IK(k)) | vanish exactly when NK_*(k) = 0 |
| §4.3 Check on perfect fields (changed) | 𝔽_p; perfection of 𝔽_p[x,y]/(xy) | field: dimension 0, regular noetherian, §5.2 suffices; the perfection is perfect, not noetherian: needs §5.17 | holds |
| §6.2 route (changed) | 𝔽_3×𝔽_3; perfection of 𝔽_3[t]; (2,5), r = 0 | product of fields: §5.2; perfection: §5.17. S(2,5,0) has 8 elements, T = {1,3}, s_T(1) = 2, group ℤ/9 over 𝔽_3 | holds |
| §6.2 vs hn-cusp Theorem A | hypotheses, degrees | source (hn-cusp lines 27–30): k perfect 𝔽_p-algebra, a, b ≥ 2 coprime, j = 2r ≥ 0, other groups zero; README the same | holds |
| Contract §5.17 and SchemeKTheoryOperations §5.17 vs amm-perfectoid Prop 5.1 | R = A | K nonconnective (amm line 81); proof shows K(R) → K(R[T]) equivalence (lines 565–569); hence NK_n(A) = 0, n ∈ ℤ | holds |
| §4.3 parenthesis, other sources | four passages | hn-cusp 101: K(k[t]) → K(k) equivalence; speirs-axes 128 and hesselholt-axes 55: "k regular"; riggenbach-cusp 152: perfectoid over perfectoid valuation ring, ℤ_p-coefficients | support, in their own regimes (C02) |
| Overview sentence on SchemeKTheoryOperations (changed) | §5.2, §5.17 at head | §5.2 (its line 1752) regular noetherian; §5.17 (line 1964) perfect 𝔽_p-algebras | holds |
| `ncard_cuspTruncationSet` (headline, unchanged) | (2,3,0), (2,3,1), (2,5,0), (3,4,2) | \|S\| = 5, 11, 8, 33; 2\|S\|+2 = 12, 24, 18, 68 = (a+1)(b+1)+2rab | holds |
| `ncard_cuspCoprimeSet` | (2,3,1), (2,3,2), (2,5,0), (3,4,2) | 2\|T\| = 6, 10, 4, 30 = (2r+1)(a−1)(b−1) | holds |
| `card_noCyclicRepetition` | (d,m) = (3,2), (3,1), (0,1), (1,1), (2,4), (4,3) | counts 6, 0, 0, 0, 2, 24; formula 6, 0, 0, 0, 2, 24 | holds |
| C03: p-typical splitting used in §6.2 | QWittVectors Layer 1 on `main` | units 1.1–1.6, 1.8; §1.5 is W_{Div(p^a)} only; no product over d ∈ S ∩ J_p | not provided (inherited gap) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | SchemeKTheoryOperations §5.2 | yes, `main` and head | yes: NK_n = 0 for regular noetherian, every n | unchanged citation |
| §4.3 | GeneralAlgebraicKTheory §10.5 | yes, `main` | yes: fundamental theorem with NK terms | unchanged citation |
| §4.3 | SchemeKTheoryOperations §5.17 | yes, added by this pull request | yes: NK_n(Spec A) = 0 for every n, every perfect 𝔽_p-algebra A; ring form through its §2.5 | agrees with amm-perfectoid Prop 5.1 |
| §6.2 | SchemeKTheoryOperations §5.2 | yes | yes, through §4.3 | |
| §6.2 | SchemeKTheoryOperations §5.17 | yes | yes, through §4.3 | |

- Seeded sample: none of the fifteen sampled targets lies in a passage the diff changes; §§5.2 and 5.3 cite §4.3 only for the regular noetherian case, which the change leaves as it was. Checked in the change instead: §4.3 and §6.2.
- Source locators checked against the text: 7 in 5 sources (amm-perfectoid Proposition 5.1 and its notation paragraph; hn-cusp Theorem A and Introduction; riggenbach-cusp §2; speirs-axes; hesselholt-axes Introduction).
- Cross-roadmap citations resolved: 5 (table above). Every `§5.17` of SchemeKTheoryOperations in the README (lines 388, 390, 395, 406, 510, 512, 526, 913) is in §4.3, §6.2, their Dependencies or the contract; the other occurrences of "§5.17" cite KTheoryFiniteLocalFields and are untouched. No passage still names the closed gap. SchemeKTheoryOperations' consumer line for this roadmap (its line 3176) names §§4.3 and 6.2, which is right.
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; SchemeKTheoryOperations is at line 41 of the merge order, QWittVectors at 216, this roadmap at 362.
- Elaboration: `lake env lean` on Suggested.lean gives three `sorry` warnings (lines 63, 71, 79) and nothing else; the file is unchanged since the merge base, so no signature changed. No one-tactic probe was rerun (no declaration changed).
- Automatic checks: all pass for this folder at this head; one inherited gap reported (C03) and a bare `import Mathlib` (no remark).
- Pull request text: the description's row for this roadmap (§5.17 closes its gap), its counts (7 units in 5 suppliers, 3 consumers, 8 README files) and "no local copy was at hand" for §5.17's locator are consistent with the head; the locator is compared here. Nothing outside the pull request's own eight folders changes.
- Downstream use: §6.2, 8 clauses: k perfect → Mathlib `PerfectRing`; a, b coprime → `Nat.Coprime`; S(a,b,r) → `cuspTruncationSet`; relative K → GeneralAlgebraicKTheory §8.1; NK_*(k) = 0 → SchemeKTheoryOperations §5.2 / §5.17; birelative = TC fibre → §4.2 and RefinedTraceMethods §4.18; F → §6.1; ∏W_h(k) ≅ W_T(k) → no provider (inherited gap, C03).

Overlap check: read RefinedTraceMethods, PrismaticCohomologyPartIII and PrismaticCohomologyPartII (`main`; the open revisions of RefinedTraceMethods change nothing this change touches); the third list is empty. The one object the change touches, homotopy invariance of nonconnective K-theory over perfect 𝔽_p-algebras, is owned by SchemeKTheoryOperations §5.17; nothing else shared.

Source independence: changed passages only; 6 passages compared with 5 sources (amm-perfectoid, hn-cusp, riggenbach-cusp, speirs-axes, hesselholt-axes), none shared beyond forced wording (the Theorem A formula; "smooth algebras over perfect 𝔽_p-algebras", 5 words); largest share akn24; contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 5–7 and 9 are the computations of Hesselholt (2005), Speirs (2019), Hesselholt–Nikolaus (2019), Riggenbach (2022) and Antieau–Krause–Nikolaus (2024); the comparison of §4.3 that the change re-sources is Antieau–Mathew–Morrow (2022), Proposition 5.1. Rests on the README summary and References, and on amm-perfectoid §5.1 as read.

## Not verifiable

- larsen-mixed and bach-hypersurfaces (§2.6): settled as uncertified; the change does not touch them.

Automatic checks set aside as false positives: a full re-run of the checks on this folder alone reported the edits to existing lines of CohomologyOfGroups, SpectralSequencesAndConvergencePartII and SymplecticReidemeisterTorsionModSquares as changes to another roadmap that are not additions of new units. The rule protects a supplier's old text from a consumer's pull request; here all three folders are roadmaps this pull request itself revises, and each has a review of its own.

## Source issues

- none

## For the human reviewers

- none
