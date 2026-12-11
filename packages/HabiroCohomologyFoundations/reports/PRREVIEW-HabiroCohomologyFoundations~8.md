# Review of HabiroCohomologyFoundations (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `88b1f7a`. The two sentences appended to the contracts `gap:finite-projective-nygaard` and `gap:finite-projective-filtered-decalage` were read clause by clause against PrismaticCohomologyPartII §3.27 and AInfCohomology §AI.1.8 as they stand at this head and describe them accurately; both suppliers are earlier in the merge order, no layer, item or Lean declaration of the record changes, and the previous review left no finding to re-check. Accepted, with four small corrections and one format note, none blocking; the main one is that what the two narrowed contracts still ask of the suppliers concerns twisted complexes only this roadmap defines, so it belongs here. Nothing is left for a human beyond the scope and licence notes at the end.

## C01 — The seven supplier gaps inherited from `main` remain, and the remainder of the two narrowed contracts is about this roadmap's own objects, so it should be stated here

After the appended sentences, the contract on PrismaticCohomologyPartII (line 2493) asks for "the same statement on the glued twisted inputs of §§3.15 and 3.22 and its compatibility with the divisor maps", and the one on AInfCohomology (line 2495) for "the same compatibilities on the twisted inputs of §4.26, with their Adams twists and divisor transitions". An implementer of §§4.26–4.28 waits on suppliers that cannot state this: the twisted complexes `qΩ^(m)` (§3.15), their prismatic Nygaard filtration (§3.22) and the twisted q-Hodge filtrations (§§4.9, 4.12) are defined only in this roadmap. In the READMEs of the two suppliers the only mentions of a twisted q-Hodge or q-de Rham object are the consumer entries this pull request adds, and both suppliers precede this roadmap in the merge order, so neither can cite §§3.15 or 3.22.

The remainder also looks derivable from the two new sections. For a finite projective Λ-map `f:A→B`:
- `f∘ψ^d=ψ^d∘f` gives `(M⊗_{A[q],ψ^d}A[q])⊗_{A[q]}B[q] ≃ (M⊗_{A[q]}B[q])⊗_{B[q],ψ^d}B[q]`.
- `Lη_{[m/d]_q}` and each step of its décalage filtration commute with the flat base change, and completions with `−⊗_A B` (§AI.1.8; §3.27(d)).
- The gluing of §3.15 over the divisors of `m` and the Frobenius preimage of §3.22 are finite limits, which `−⊗_A B` preserves.
- The relative Frobenius and Nygaard data on the overlaps base-change by §3.27(a)–(b).

The smallest repair is a section of this roadmap (at the end of Layer 4, or inside §4.26) that states the base change of the twisted inputs and of their divisor maps, needing PrismaticCohomologyPartII §§3.16 and 3.27, AInfCohomology §AI.1.8 and §§3.15, 3.22, 4.9, 4.12 here; the two tokens and contracts then go. The other five gaps (`relative-witt-factorization`, `unbounded-derived-commutative`, `filtered-graded-derived-commutative`, `fully-faithful-pushout`, `oplax-dual-fibration`) are inherited unchanged; each is repaired by stating it in its supplier (CrystallineCohomology, EnhancedDerivedSheaves) as a new section at the end of the layer it extends and citing it, or by stating it here where it is special to this roadmap.

## C02 — §4.26 does not cite PrismaticCohomologyPartII §3.27, although the contract it is conditional on now rests on it

A reader of §4.26 is not told where the general base change of the relative Nygaard filtration is stated: its sentence (line 1512) and its uses line (line 1516) stop at "PrismaticCohomologyPartII §§3.13–3.16", while the consumer entry this pull request adds to PrismaticCohomologyPartII says that §4.26 "also uses the coherent completed base change of the relative Nygaard filtration of §3.27". §AI.1.8 is covered by the layer citation "AInfCohomology AI.1". Add "PrismaticCohomologyPartII §3.27" to the uses line of §4.26; if the repair of C01 is made, the new section carries the citation instead.

## C03 — In the sentence appended at line 2493, "§§3.15 and 3.22" reads as sections of PrismaticCohomologyPartII

The reference follows a citation of PrismaticCohomologyPartII directly, and that roadmap has a §3.15 (graded pieces of the relative Nygaard filtration) and a §3.22 of its own on the same subject. The sections meant are this roadmap's twisted complexes: write "this roadmap's §§3.15 and 3.22".

## C04 — The description says a `Suggested.lean` docstring changes, and the head changes no Lean file

The description's sentence "besides these, one sentence of the module docstring of DeligneWeightsAndPurityPartII's `Suggested.lean`" is not what the head shows: every file the pull request changes against `main` is a `README.md`, and in `TauCetiRoadmap/DeligneWeightsAndPurityPartII/` only the README differs (9 lines each way). Drop the clause, or restore the docstring change if it was meant. The description's two rows for this roadmap (one sentence added to each of the two contracts, citing §AI.1.8 and §3.27) agree with the head.

## N01 — Untouched text: three citations in `TauCetiRoadmap/HabiroCohomologyFoundations/README.md` give line ranges of a text extraction

The citation in §1.20 (line 475), the Check of §3.22 (line 991) and the `gap:oplax-dual-fibration` contract (line 2503) add "QH lines …" after the paragraph and printed page. A reader holding the arXiv version cannot use these ranges; the paragraph and page already stand beside each, so the "QH lines …" part can go.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 2493, appended: §3.27 gives coherent completed Nygaard base change along bounded-prism maps, with products, graded pieces, Frobenii; uncompleted if finite projective | Each clause against §3.27 (a)–(d) | (a) graded pieces, `Fil^i⊗Fil^j→Fil^(i+j)`, `φ_rel`, filtered Frobenius; (b) `β_id=id`, `β_{g∘f}=β_g∘(β_f⊗̂C)`; (c) natural in R; (d) finite projective | Agrees | C03 (wording) |
| Line 2495, appended: §AI.1.8 gives each décalage step under flat pullback, with identity, composition, monoidality, completion if finite projective | Each clause against §AI.1.8 | flat `g`; natural in K; identity at `g=id`; `(g∘h)^*≃h^*g^*`; lax monoidal; `B⊗M^∧_J≃(B⊗M)^∧_{JB}` for `B` a summand of `Aⁿ` | Agrees | none |
| §AI.1.8 completion clause needs finiteness | `A=ℤ[t]`, `B=ℚ[t]`, `J=(t)`, `M=A`; `B=A²` | `ℚ⊗ℤ[[t]]∌Σtⁿ/n!` while `(B⊗M)^∧=ℚ[[t]]`; `A²⊗M^∧=(M^∧)²=(M²)^∧` | Flat fails, finite projective holds | none |
| §AI.1.8 on a torsion input | `K=ℤ/p²`, `I=(p)`, `ℤ→ℤ[x]` | `Lη_p(ℤ/p²)=(ℤ/p²)/(pℤ/p²)=ℤ/p`; both sides `𝔽_p[x]` | True | none |
| Remainder of the two contracts (C01) | `m=1`; `ψ^d`-twist under a Λ-map `f` | `qΩ^(1)=qΩ`, no divisor map; `M⊗_{ψ^d}A[q]⊗B[q]=M⊗_{f∘ψ^d}B[q]=M⊗_{ψ^d∘f}B[q]` | Objects are §§3.15, 3.22 here; suppliers define none | C01 |
| §4.26 `E_fF_{A,m}≃F_{B,m}` (affected) | `f=id`; `ℤ→ℚ` (flat, not finite) | identity; `ℤ[[t]]⊗ℚ≠ℚ[[t]]`, so the finite-projective hypothesis is used | Consistent with the narrowed contracts | C02 |
| §4.26 locator, QH paragraph 3.38 | QH line 1873 | 3.38 is "the twisted q-Hodge filtration (globally)", assembled from factors over `N` divisible by `m` | Supports the cited construction | none |
| `torusScaleHom_action` | `a=0`; `a+b`; probe `simp [torusScaleHom]` | `q^{Σ0·m_i}=1`; `q^{Σ(a_i+b_i)m_i}=q^{Σa_im_i}·q^{Σb_im_i}`; probe leaves the `AlgHom` goal open | True; not one tactic | none |
| `torusScale_exists_unique` | `d=0`; `d=1`, `B=ℤ`, `q=−1`, `a=1`; probe `simp` | one exponent, `e=id`; `Tᵐ↦(−1)ᵐTᵐ`, an involution; `simp` made no progress | True; not one tactic | none |
| `cyclotomic_prime_decomposition` | `p=2`, `p=3`, general `p`; probe `simp` | `q+1=2·1+(q−1)`; `q²+q+1−(q−1)²=3q`, `u=q`; `u=Σ_{k<p−1}(C(p,k+1)/p)(q−1)ᵏ`, `u(1)=1`; probe leaves goal | True; not one tactic | none |
| Description, rows for this roadmap | head lines 2493, 2495 | one sentence added to each contract, citing §3.27 and §AI.1.8; tokens kept | Agrees | C04 (another clause) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Contract `gap:finite-projective-nygaard` (line 2493) | PrismaticCohomologyPartII §3.27 | yes, at this head (that README, line 586), added by this pull request | yes: clauses (a)–(d) cover the sentence | the remainder is this roadmap's own (C01) |
| Contract `gap:finite-projective-nygaard` (line 2493) | PrismaticCohomologyPartII §§3.13–3.16 | yes | yes: relative Nygaard filtration, graded pieces, `Lη_I` factorisation | untouched clause |
| Contract `gap:finite-projective-filtered-decalage` (line 2495) | AInfCohomology §AI.1.8 | yes, at this head (that README, line 1193), added by this pull request | yes: every clause of the sentence | the remainder is this roadmap's own (C01) |
| §4.26 (affected) | PrismaticCohomologyPartII §§3.13–3.16 | yes | Frobenius and Nygaard, not their base change | §3.27 not cited (C02) |
| §4.26 (affected) | AInfCohomology AI.1 | yes; the layer contains §AI.1.8 | yes | none |

- Previous review (at `bcc3230`): accepted with no finding, so none to re-check; this folder and the two cited supplier folders are unchanged since that head, and its small corrections C01–C03 and N01 stand as above.
- Source locators checked against the text: 1 (QH paragraph 3.38, cited by the affected §4.26). None of the seeded targets (§§1.8, 2.10, 3.3, 3.6, 3.16, 3.17, 3.24, 3.31, 4.8, 4.15, 4.16, 4.23, 5.13, 5.26, 6.3) lies in a changed or affected passage, and the README flags no locator as unverified.
- Record: the headings of the README at the merge base and at the head are identical (9 layers, none removed, retitled or added); `Suggested.lean` unchanged; every file the pull request changes is a README of one of its listed folders.
- Cross-roadmap citations resolved: 5 (table above). Supplier READMEs searched for the twisted objects: 2 (only the added consumer entries mention them).
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: AInfCohomology (89) and PrismaticCohomologyPartII (91) before HabiroCohomologyFoundations (217).
- Elaboration of `TauCetiRoadmap/HabiroCohomologyFoundations/Suggested.lean` with `lake env lean`: three `declaration uses sorry` warnings (lines 65, 76, 91) and nothing else; `#check @` of the four declarations matches the recorded signatures, no binder lost; the three one-tactic probes all fail.
- Automatic checks: the worker's run passed every check; on rerun all text, Lean-form, gap and dependency checks are clean, with 7 inherited gaps (C01).
- Overlap check: read HabiroCohomologyFoundationsPartII, QWittVectors, RefinedTraceMethods, PrismaticCohomologyPartII; owners of what the change touches: PrismaticCohomologyPartII §3.27 (Nygaard base change), AInfCohomology §AI.1.8 (flat base change of décalage), this roadmap §§3.15, 3.22, 4.26 (twisted complexes and filtrations; RefinedTraceMethods §6.13 compares with them and does not define them); nothing else shared. The open pull requests that also change this pull request's files conflict in other folders only.
- Downstream use: not run (a review of a change that touches no headline statement); the three `Suggested.lean` theorems are unchanged and elaborate.

Source independence: changed passages only — 2 passages (the two appended sentences) compared with 3 texts (the two supplier sections they summarise and QH paragraph 3.38), none shared beyond standard terms; largest share QH, about 145 of 207 locators by pattern count; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 4–5 are the descent theorem and algebraic Habiro cohomology of Wagner, q-Hodge complexes over the Habiro ring (QH, 2025), building on the Habiro ring of a number field of Garoufalidis–Scholze–Wheeler–Zagier (GSWZ, 2024) and Scholze's Habiro cohomology lectures (Sch25, 2025); rests on the README summary and References.

## Not verifiable

- The description's counts over the whole batch (98 requests, 44 not closed, 46 units, 32 citations): they concern other roadmaps, each reviewed on its own.
- The derivation sketched in C01 was checked step by step against the statements of §§3.15, 3.22, §3.27 and §AI.1.8 only, not carried out in full; it is offered as a route, not asserted as a proof.

Automatic checks set aside as false positives: rerun without the list of this pull request's own folders, the check of changes outside the folder reports 25 changes in other roadmap folders (AdicSpacesPartII, AdicSpacesPartIII, AlgebraicVectorBundles and others). Each of those folders is one of this pull request's own and has its own review; the pull request changes nothing outside its listed folders.

## Source issues

- none

## For the human reviewers

- **Scope.** About 145 of 207 README locators cite QH, a 2025 arXiv preprint by one author; QW, TC and KU are 2024–2025 preprints by the same author (TC with a coauthor). Refereed publication was not checked.
- **Scope.** Layer 6 poses an open analytic comparison problem whose only source, Sch25, is a 2025 lecture course.
- **Licence.** DAGVIII is an unpublished text read from its author's page; Sch25 is an unpublished lecture-course record.
