# Review of KTheoryFiniteLocalFields (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** An incremental re-review of one changed line since `13af304`. Accepted: no finding. The folder's only change is the line `core = true` in `metadata.toml`, which is right for a roadmap in algebraic K-theory and number theory and is the line `main` already has; the README and `Suggested.lean` are as the previous review read them. The pull request's fingerprint-change record, new at this head, classifies §3.0a as strengthened and the other 102 changed units of this roadmap as editorial, and both kinds are right. The two supplier roadmaps revised since the previous head still state what §§3.0a–3.0b take from them. One small correction is carried, in untouched text, and there is no format note. Two questions stay with the human reviewers.

## C01 — Untouched text: README §3.2, Needs line: the bare §3.0 after ClassicalArithmeticCompletion's name reads as a section of that roadmap

The Needs line of §3.2 (line 570) reads "ClassicalArithmeticCompletion §1.14, §3.0 and AlgebraicKTheory A5". The §3.0 meant is this roadmap's own, but standing after the other roadmap's name it continues that roadmap's list, so the edge from §3.2 to this roadmap's §3.0 is lost when the order of work is computed. Would read: "ClassicalArithmeticCompletion §1.14; §3.0; AlgebraicKTheory A5". The pull request did not write this line; the fix belongs in a separate one.

## Previous findings

The previous report, of `13af304`, had no finding (no R item); its one small correction is accounted for here.

- C01 (untouched Needs line of §3.2): not repaired, in untouched text; it is C01 above. Line 570 still reads "ClassicalArithmeticCompletion §1.14, §3.0 and AlgebraicKTheory A5".

## Verified sound

| Statement | Instances | Left side (computed) | Right side (computed) | Result; change |
|---|---|---|---|---|
| §3.0b comparison, cited by the record's note for the 102 editorial units | F=𝔽_q, m prime to q, i=1, p=1 and p=2 | p=1: F×/F×ᵐ cyclic of order gcd(m,q−1). p=2: H²(𝔽_q,ℤ/m(1))=Pic/m=0 | p=1: H¹(Ẑ,μ_m)=μ_m/(Frob−1), order gcd(m,q−1). p=2: 0, since cd(𝔽_q)=1 | Holds: iso at p≤i, injective at p=i+1; none |
| §3.0b against NormResidueIsomorphism §7.3 as revised | F=ℝ, m=2, n=3; F local, n=3 | K₃ᴹ(ℝ)/2=ℤ/2·{−1,−1,−1}; K₃ᴹ(E)/m=0 by divisibility | H³(ℝ,ℤ/2)=ℤ/2; H³(E,μ_m^⊗3)=0, cd 2: the supplier's own Checks give the same values | Agrees; none |
| Record kind, §3.0a strengthened | base text against head | base: complexes, diagonal, tower, comparison | head: adds coniveau spectral sequence, Gersten resolution, cycle class map, homotopy invariance of étale cohomology; comparison moves to §3.0b | Requires more: strengthened is right |
| Record kind, §§3.4, 6.5a, 6.6, 6.10, 6.12a and Layer 3 editorial | each unit's own text, base against head | base: K₂(E)/p^ν≃H²(E,μ_(p^ν)^⊗2) and ℤ/m(i)≃τ≤i Rε_*μ_m^⊗i taken from §3.0a | head: the same two statements, same hypotheses (m invertible, every field), taken from SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 and §3.0b | Statement and hypotheses unchanged, the result rested on still supplied: editorial is right |
| Record kind, the other 96 units editorial | part changed, per unit | 91: opening material only; 5: opening and Layer 3 Dependencies | the opening gains one sentence naming two suppliers; the Dependencies paragraph names the same results by their new owners | No requirement changes: editorial is right |

The rows of the previous review for untouched statements stand as in that review, of `13af304`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0a | SeveriBrauerVarietiesAndMerkurjevSuslin §1.2 | yes, at this head | yes: Kummer map and the Galois symbol in every degree | supplier revised since `13af304`; heading and statement kept |
| 3.0b | NormResidueIsomorphism §7.3 | yes, at this head | yes: every field, m≥1 invertible, n≥0, symbol {a₁,…,aₙ}↦(a₁)∪⋯∪(aₙ) | supplier revised since `13af304`; statement kept |
| 3.0b | NormResidueIsomorphism §7.4 | yes, at this head | yes: iso for p≤q, injective for p=q+1 over every field; quasi-isomorphism with transfers over perfect fields | |
| 3.0b, 3.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes, at this head | yes: every field, m>0 invertible | |
| 3.0b | MotivesAndAlgebraicCycles §§0.5a–0.5b, 4.17 | yes, on main | yes, as in the previous review; the folder is unchanged since `13af304` | |
| 3.0a, 3.0b | EtaleCohomologyFoundations §§F.0.3, F.0.4, F.2.2, 0.7, 0.9, 0.10, F.6 | yes, on main | yes, as in the previous review; the folder is unchanged since `13af304` | |
| 6.10 | SchemeKTheoryOperations §7.3a | yes, at this head | yes; the revision since `13af304` touches §6.9 only | |

- Changed lines read: 1 (`metadata.toml`, `core = true`); the head's file equals the one on `main`. Core is right: the roadmap builds K-groups of finite and local fields, algebra and number theory.
- Changes outside the folders the pull request owns: none (the diff against the merge base, less its roadmap folders and its record file, is empty).
- Fingerprint record: 103 transitions of this roadmap, 1 strengthened (§3.0a) and 102 editorial; the seven units whose own text changed were read at the merge base and at the head, the rest by the part reported as changed. The record is read as it says.
- Cross-roadmap citations resolved again: the 7 rows above; SchemeAndStackFoundations §2.11 and the sections of EtaleCohomologyFoundations and MotivesAndAlgebraicCycles keep their headings at this head.
- Automatic checks: all passed in the worker's run. Dependency check: `depcheck: 55 roadmaps, 202 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on TauCetiRoadmap/KTheoryFiniteLocalFields/Suggested.lean, unchanged by the pull request, gives 5 `sorry` warnings and nothing else.
- Seeded sample: none of the fifteen sampled targets lies in a changed passage; §3.0 and §3.1 stand as reviewed before.
- The pull request's text: the paragraph on this roadmap and the sentence on the record (two sections strengthened, every other changed section editorial) agree with this head.
- Overlap check: read SchemeKTheoryOperations, ArithmeticKTheory, K2SymbolsBrauer; nothing shared. One other open pull request (#2772) changes this roadmap and merges cleanly with this head.

Source independence: changed passages only. The change adds no prose (one line of `metadata.toml`), so no passage was compared at this head; the six passages of the previous review stand, none shared. No layer was added, removed or reordered, so the contents were not compared.

Research link: §3.0b is the Beilinson–Lichtenbaum comparison on Bloch's complexes that Geisser–Levine (2001) derive from the Bloch–Kato conjecture, now the Rost–Voevodsky theorem; the K-book (Proposition VI.7.1) uses it for the K-groups of local fields, as §6.10 does. This rests on the README and on GeisserSurvey §1.2.9 as read.

Scope: mainstream mathematics — the change adds §3.0b, Geisser–Levine's theorem (J. reine angew. Math. 530, 2001, pp. 55–103; venue read on both authors' publication pages and in GeisserSurvey's bibliography, Handbook of K-theory, Springer, 2005) combined with the Rost–Voevodsky theorem; otherwise it repairs ownership.

## Not verifiable

- GL01 (Theorem 1.1; §3 with the map (3.3) in §3.9 and the end of §3.7; §§4–5): no legal copy was readable; untouched since the previous review.
- K-book and MVW printed pages cited in §3.0a: not re-read in this round; the text is unchanged.

## Source issues

- none

## For the human reviewers

- Supply direction: §3.0b's Needs line cites MotivesAndAlgebraicCycles §§0.5a–0.5b and 4.17, while MotivesAndAlgebraicCycles §§4.7–4.8 take this roadmap's §3.0a. The two roadmaps cite each other; the sections stay acyclic and both automatic checks pass.
- Licence: the GL01 entry (README line 1859) links a web.archive.org copy of the K-theory Preprint Archive, a host in no licence class; the roadmap's numbering of GL01 is that preprint's.
