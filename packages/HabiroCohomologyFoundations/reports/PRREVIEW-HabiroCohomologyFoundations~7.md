# Review of HabiroCohomologyFoundations (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `88b1f7a`. The two sentences appended to the contracts `gap:finite-projective-nygaard` and `gap:finite-projective-filtered-decalage` describe PrismaticCohomologyPartII §3.27 and AInfCohomology §AI.1.8 accurately, both sections exist at this head and come earlier in the merge order, and no layer, item or Lean declaration of the record is touched; the previous review left no open finding, and there is no finding now. Accepted, with three small corrections and one format note, none blocking; the main one is that what the two narrowed contracts still request concerns only twisted complexes this roadmap itself defines, so it follows from the two new sections and belongs here rather than with an earlier supplier. Nothing new is left for a human beyond the scope and licence notes below.

## C01 — The seven supplier gaps inherited from `main` remain, and what the two narrowed contracts still request is about this roadmap's own objects, so it should be stated here

After the appended sentences, the contract on PrismaticCohomologyPartII (line 2493) asks for "the same statement on the glued twisted inputs of §§3.15 and 3.22 and its compatibility with the divisor maps", and the one on AInfCohomology (line 2495) for "the same compatibilities on the twisted inputs of §4.26, with their Adams twists and divisor transitions". An implementer of §§4.26–4.28 waits on suppliers that cannot deliver this. The twisted complexes `qΩ^(m)` (§3.15), their prismatic Nygaard filtration (§3.22) and the twisted q-Hodge filtrations of §§4.9 and 4.12 are defined in this roadmap and nowhere in either supplier (neither README mentions a twisted q-de Rham complex), and both suppliers come before this roadmap in the merge order, so neither could state the remainder without citing it. The remainder also follows from the new sections. For a finite projective Λ-map `f:A→B`:
- `(M⊗_{A[q],ψ^d}A[q])⊗_{A[q]}B[q] ≃ (M⊗_{A[q]}B[q])⊗_{B[q],ψ^d}B[q]`, because `f∘ψ^d=ψ^d∘f`.
- `Lη_{[m/d]_q}` and every step of its décalage filtration commute with this flat base change (§AI.1.8).
- Completions commute with `−⊗_A B` (§AI.1.8, last clause; §3.27(d)).
- The gluing of §3.15 and the Frobenius preimage of §3.22 are finite limits, which `−⊗_A B ≅ Hom_A(B^∨,−)` preserves.
- The relative Frobenius and Nygaard data on the overlaps base-change by §3.27(a)–(b).

The smallest repair is a section of this roadmap (at the end of Layer 4, or inside §4.26) stating the base change of the twisted inputs and of their divisor maps. It would need PrismaticCohomologyPartII §§3.16 and 3.27, AInfCohomology §AI.1.8 and §§3.15, 3.22, 4.9 and 4.12 here, and with it the two tokens and contracts go. The other five gaps (`relative-witt-factorization`, `unbounded-derived-commutative`, `filtered-graded-derived-commutative`, `fully-faithful-pushout`, `oplax-dual-fibration`) are inherited unchanged. Each is repaired by stating it in its supplier (CrystallineCohomology, EnhancedDerivedSheaves) as a new section at the end of the layer it extends and citing it, or by stating it here where it is special to this roadmap.

## C02 — §4.26 does not cite PrismaticCohomologyPartII §3.27, although the contract it is conditional on now rests on it

A reader of §4.26 is not told where the general base change of the relative Nygaard filtration is stated. Its sentence (line 1512) and its uses line (line 1516) stop at "PrismaticCohomologyPartII §§3.13–3.16", whereas the consumer entry this pull request adds to PrismaticCohomologyPartII's downstream consumers says that §4.26 uses §3.27. §AI.1.8 is covered by the layer citation "AInfCohomology AI.1". Add "PrismaticCohomologyPartII §3.27" to the uses line of §4.26, and, if wanted, to the PrismaticCohomologyPartII entries of the ownership table (line 2330) and of the supplier contracts (line 2445). If the repair of C01 is made, the new section carries the citation instead.

## C03 — In the sentence appended at line 2493, "§§3.15 and 3.22" reads as sections of PrismaticCohomologyPartII

The reference comes right after a citation of PrismaticCohomologyPartII, whose §3.15 (graded pieces of the relative Nygaard filtration) and §3.22 (prismatic cohomology as the completed colimit of the Nygaard pieces) are near the subject. The sections meant are this roadmap's twisted complexes. Write "this roadmap's §§3.15 and 3.22", or "§§3.15 and 3.22 above".

## N01 — Untouched text: three citations in the README give line ranges of a text extraction

The citation in §1.20 (README line 475), the Check of §3.22 (line 991) and the `gap:oplax-dual-fibration` contract (line 2503) add "QH lines …" after the paragraph and printed page. A reader holding the arXiv version cannot use these ranges. Each citation already gives the paragraph and page, so the "QH lines …" part can be deleted.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 2493: §3.27 gives coherent completed Nygaard base change along all bounded-prism maps, with products, graded pieces, Frobenii; uncompleted if finite projective | Each clause against §3.27 (a)–(d) | (a) graded pieces, multiplication, `φ_rel`, filtered Frobenius; (b) `β_id`, `β_{g∘f}`; (c) natural in R; (d) finite projective | Agrees | C03 (wording) |
| Line 2495, appended: §AI.1.8 gives each décalage step under flat pullback, with identity, composition, monoidality, and completion if finite projective | Each clause against §AI.1.8 | flat `g` of ringed topoi; natural in K; `g=id`; `(g∘h)^*`; lax monoidal; `J`-adic completion for finite projective `A→B` | Agrees | none |
| §3.27 base case and Check | `R=Ā`; q-de Rham prism → `(ℤ_p,(p))`, `q↦1` | `I^i⊗_A B≅(IB)^i=J^i`; `([p]_q)^i↦(p)^i`; `f(q^p)∈([p]_q)` forces `f(1)=f(ζ^p)=0`, so `φ^{-1}(I^i)⊂(q−1)↦0` | True | none |
| §AI.1.8 Checks | `K=ℤ/p²`, `I=(p)`, `ℤ→ℤ[x]`; `K=A`, `I=(f)`; `ℤ[t]→ℚ[t]` | `Lη_p(ℤ/p²)=(ℤ/p²)/(pℤ/p²)=ℤ/p`, both sides `𝔽_p[x]`; `gr^i` in degree 0 kept iff `i≥0`; `Σtⁿ/n!∉ℚ⊗ℤ[[t]]` | True | none |
| Remainder of the two contracts (C01) | `m=1`; diagonal `A→A×A`; `ψ^d`-twist | `qΩ^(1)=qΩ`, divisor maps trivial; two copies of each piece; `M⊗_{ψ^d}A[q]⊗B[q]=M⊗_{f∘ψ^d}B[q]=M⊗_{ψ^d∘f}B[q]` | Follows from §3.27, §AI.1.8 and this roadmap's §§3.15, 3.22 | C01 |
| §4.26 `E_fF_{A,m}≃F_{B,m}` | `f=id`; diagonal; `ℤ→ℚ` (flat, not finite) | identity; `F_{A,m}×F_{A,m}`; `ℤ[[t]]⊗ℚ∌Σtⁿ/(n+1)!` (§4.27 Check), so finite projectivity is needed | Consistent; hypothesis needed | C02 |
| §4.26 locator, QH paragraph 3.38, printed p.42 | QH lines 1873–1912 | 3.38 begins on printed p.42, builds the global twisted q-Hodge filtration from factors (a)–(c) on pp.42–43 | Supports the cited construction | none |
| `torusScaleHom_action` | `a=0`; `a+b`; probe `simp [torusScaleHom]` | `q^{Σ0·m_i}=1`, identity; `q^{Σ(a_i+b_i)m_i}=q^{Σa_im_i}q^{Σb_im_i}`; probe leaves the `AlgHom` equality open | True; not one tactic | none |
| `torusScale_exists_unique` | `d=0`; `d=1`, `B=ℤ`, `q=−1`, `a=1` | `Fin 0→ℤ` is a point, `e=id`; `Tᵐ↦(−1)ᵐTᵐ`, an involutive automorphism of `ℤ[T^{±1}]` | True | none |
| `cyclotomic_prime_decomposition` | `p=2`, `p=3`; probe `decide` | `q+1=2·1+(q−1)`, `u=1`; `q²+q+1−(q−1)²=3q`, `u=q`, `u(1)=1`; `decide` fails (free variable) | True; not one tactic | none |
| Description, rows for this roadmap | head lines 2493, 2495 | two gaps "stay declared with one sentence added", citing §AI.1.8 and §3.27; one sentence each in the diff | Agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Contract `gap:finite-projective-nygaard` (line 2493) | PrismaticCohomologyPartII §3.27 | yes, at this head (that README, line 586), added by this pull request | yes: the four clauses the sentence names | the remainder is this roadmap's own (C01) |
| Contract `gap:finite-projective-nygaard` (line 2493) | PrismaticCohomologyPartII §§3.13–3.16 | yes (lines 369–425) | yes: relative Nygaard filtration, graded pieces, `Lη_I` factorisation | untouched clause |
| Contract `gap:finite-projective-filtered-decalage` (line 2495) | AInfCohomology §AI.1.8 | yes, at this head (that README, line 1193), added by this pull request | yes: every clause of the sentence | the remainder is this roadmap's own (C01) |
| §4.26 (affected) | PrismaticCohomologyPartII §§3.13–3.16 | yes | Frobenius and Nygaard, not their base change | §3.27 not cited (C02) |
| §4.26 (affected) | AInfCohomology AI.1 | yes; the layer contains §AI.1.6 and §AI.1.8 | yes | none |
| §4.26 (affected) | DerivedModuleAlgebra §§1.1–1.4 | yes, on main (lines 1789–2066) | yes: derived limits, completeness, completion reflector, Koszul tower | none |

- Previous review: accepted with no open finding; nothing to re-check.
- Source locators checked against the text: 1 (QH paragraph 3.38, printed p.42) for the affected §4.26; none of the seeded targets (§§1.2, 1.5, 1.8, 1.24, 2.2, 2.5, 2.9, 3.17, 4.3, 4.11, 4.17a, 4.22, 5.6, 5.10, 5.26) falls in the changed or affected passages, and the README flags no locator as unverified.
- Record: merge base against head, 9 layers, 0 removed, retitled or added; 0 headings removed; `Suggested.lean`, `metadata.toml`, `STATUS.md`, `PROGRESS.md` unchanged; no file of the pull request lies outside its listed folders.
- Dependency check: `depcheck: 30 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: AInfCohomology (position 89) and PrismaticCohomologyPartII (91) before HabiroCohomologyFoundations (217), after QWittVectors (216).
- Elaboration of `TauCetiRoadmap/HabiroCohomologyFoundations/Suggested.lean` with `lake env lean`: three `declaration uses sorry` warnings (lines 65, 76, 91), exit 0; `#check @` of the four declarations matches the recorded signatures, no binder lost.
- Automatic checks: the worker's run passed every check; on rerun, every text scanner, the stray-file and gap checks and the dependency check are clean, with 7 inherited gaps (C01).
- Overlap check: read HabiroCohomologyFoundationsPartII, QWittVectors, RefinedTraceMethods (vocabulary lists) and PrismaticCohomologyPartII (results list). Owners of what the change touches: PrismaticCohomologyPartII §3.27 (Nygaard base change), AInfCohomology §AI.1.8 (flat base change of décalage), this roadmap §4.26 (twisted filtrations). Searching all roadmaps by object found no second owner. Nothing else shared, no dropped or renumbered id, and the open pull requests that also change this roadmap conflict with this one only in other folders.
- Downstream use: not run, since this is a review of a change that touches no headline statement; the three `Suggested.lean` headlines are unchanged and elaborate.

Source independence: changed passages only — 2 passages (the two appended sentences) compared with the supplier sections they summarise and with QH paragraph 3.38 (cited by the affected §4.26), none shared beyond standard terms; largest share QH, about 145 of 207 locators by pattern count; contents not compared again, since no layer is added, removed or reordered.

Research link: Layers 4–5 are the descent theorem and algebraic Habiro cohomology of Wagner, q-Hodge complexes over the Habiro ring (QH, 2025), which takes up the Habiro ring of a number field of Garoufalidis–Scholze–Wheeler–Zagier (GSWZ, 2024) and Scholze's Habiro cohomology (Sch25); README summary and References.

## Not verifiable

- The description's counts over the whole batch (98 requests, 45 not closed, 46 units, 32 citations): they concern other roadmaps, each reviewed on its own.
- The description's generated blocks (`depends-on`, `merge-order`): outside this check.

Automatic checks set aside as false positives: on rerun without the list of this pull request's folders, the check of changes outside the folder flagged 24 changes in 10 other folders (AdicSpacesPartII, AdmissiblePairsAndPadicHodgeStructures, AlgebraicVectorBundles, AnalyticToricGeometryPartII, ClassicalAdicEtaleCohomologyPartII, DeligneWeightsAndPurityPartII, DiamondsAndVStacksPartII, EtaleDualityAndPerverseSheavesPartII, EtaleHomotopyTypes, FunctionFieldArithmeticPartII). Every one of these folders belongs to this pull request and is reviewed on its own. The worker's run, which has the list, passed, and the diff outside the pull request's folders is empty.

## Source issues

- none

## For the human reviewers

- **Scope.** About 145 of 207 README locators cite QH, a 2025 arXiv preprint (2510.04782v2) by one author. QW, TC and KU are 2024–2025 preprints by the same author (TC with a coauthor). Refereed publication was not checked.
- **Scope.** Layer 6 poses an open analytic comparison problem. Its only source, Sch25, is a 2025 lecture course, which the README says neither defines nor proves the analytic inputs.
- **Licence.** DAG VIII is cited from the author's page and is not a published text; Sch25 is an unpublished lecture-course record.
