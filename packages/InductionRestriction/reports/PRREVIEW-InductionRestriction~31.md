# Review of InductionRestriction (pull request #6847 at 7b31adc)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 145 lines changed since `4176a8a`. The two small corrections and the format notes of the previous review are repaired in §§7.9–7.10: each target now says whether it needs `ρ` invariant, the ordinary case is marked as a remark, and the needs lines name declarations that exist at the pins; the repairs were recomputed and introduce no false statement. The rest of the diff (§6.2, the renamed library declarations, the restated `cliffordObstruction_eq_native`) is the text of `main`, merged in. Accepted, with one small correction and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The description does not say that InductionRestriction gains a supplier

The description says of this folder only that "Two generic projective scalar-block dimension and induction-trace targets are added to RepresentationTheory/InductionRestriction as its §§7.9–7.10". The change also makes SemisimpleAlgebras a supplier of this roadmap: §7.9 needs its §§1.1–1.3 and 2.1–2.4, and the README has a new contract `### From SemisimpleAlgebras` (line 1644). A reader of the description should learn it; one clause is enough, for example "§7.9 takes the Wedderburn decomposition and the dimension count from SemisimpleAlgebras §§1.1–1.3 and 2.1–2.4, a new supplier of InductionRestriction".

## N01 — The blank line before `## References` is gone

The previous head had two blank lines there and `main` has one; this head has none, so the heading (line 1778) follows the last line of the Layer 7 supplier list directly. Restore one blank line, as on `main`.

## N02 — "for every `ρ`" on the semisimplicity target says nothing

In the sixth target of §7.9 (line 1438), "`k_α[F]` is split semisimple, by averaging over `F` and algebraic closedness, for every `ρ`" qualifies a statement in which `ρ` does not occur. "`k_α[F]` is split semisimple …; for invariant `ρ`, the block …" would say the same.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: the fourth and seventh targets open "for invariant `ρ`", the fifth "for every `ρ`", and the sixth separates semisimplicity of `k_α[F]` from "for invariant `ρ`, the block `k_α[F] e_ρ` is a product of matrix algebras".
- C02 — repaired: "**Ordinary case (remark).** For `α = 1` and invariant `ρ`, …"; nothing is asked of an implementer, so the needs line rightly stays without `FDRep.LiesOver`.
- N01 — repaired: the needs lines name `TauCeti.TwistedMonoidAlgebra.equivOfCoboundary`, `equivOfCoboundary_of`, `TensorProduct.mk`, `Submodule.mkQ`, `Module.compHom`, `DirectSum.lof`, `DirectSum.toModule`; a paragraph says what the tensor product over `k_α[E]` is.
- N02 — repaired for the journal ("Int. Math. Res. Not. 2009, no. 22, 4183–4219"); for the blank lines, one too many was removed (N01 above).
- N03 — repaired, by `main`: `cliffordObstruction_eq_native` carries `[Nontrivial V]` as a binder and the file elaborates with no linter warning; the file at this head is the file of `main`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.9, projection `x ↦ x e_ρ` is an algebra map, now "for invariant `ρ`" | twisted `C₂ × C₂`, `E = ⟨a⟩`, `ρ(e_a) = 1` (not invariant); `Q₈ ⊃ {±1}` | not invariant: `e_b² = 1 ↦ e_ρ`, but `(e_b e_ρ)² = e_b² (1 − e_a)(1 + e_a)/4 = 0`; invariant: `e_ρ` central, multiplicative | clause needed and present | none |
| §7.9, `Ind_E^F k_ρ ≅ k_α[F] e_ρ`, now "for every `ρ`" | twisted `C₂ × C₂`, `ρ(e_a) = 1`; `S₃ ⊃ C₃`, `ρ(r) = ω` (both not invariant) | `[F : E] = 2` against `M₂(k)·(rank 1) = 2`; `2` against `0 + 0 + 2·1 = 2`; `x b ⊗ 1` and `x ⊗ ρ(b)` both go to `ρ(b) x e_ρ` | true for every `ρ` | none |
| §7.9, split semisimple; block a product of matrix algebras for invariant `ρ` | twisted `C₂ × C₂`; `Q₈ ⊃ {±1}`, `ρ(−1) = −1` | `k_α[F] = M₂(k)` whatever `ρ`; block `M₂(k)`, dimension `4 = [Q₈ : Z]` | true | N02 |
| §7.9, sum of squares, now "for invariant `ρ`" | `Q₈ ⊃ {±1}`; twisted `C₂ × C₂` (not invariant) | `2² = 4 = 4`; `0 ≠ 2`, excluded by the clause | true as stated | none |
| §7.9, balanced tensor product | relation on `k_ρ` | `x e_a ⊗ v = x ⊗ ρ(e_a) v`; the relations are stable under left multiplication, so the quotient is a left `k_α[F]`-module | true | none |
| §7.9, gauge: `e_{ρ'} ↦ e_ρ`, left ideal to left ideal for every `ρ`, block for invariant `ρ` | `α' = α · c(g) c(h) c(gh)⁻¹` | `|E|⁻¹ ∑ c(a)⁻¹ ρ(e_a)⁻¹ c(a) e_a = e_ρ`; image of `k_{α'}[F] e_{ρ'}` is `k_α[F] e_ρ`; `equivOfCoboundary_of`: `of g ↦ c g • of g` under `β g h * c (g h) = α g h * (c g * c h)` | true; the direction and convention are the library's | none |
| §6.2 (text of `main`), first Check | `S₃`, classes `1`, transpositions, 3-cycles | `Ind_{A₃} ω − Ind_{A₃} 1 = (2,0,−1) − (2,0,2) = (0,0,−3)`; `Ind sign − Ind 1 = (3,−1,0) − (3,1,0) = (0,−2,0)`; sum `(0,−2,−3) = ψ − 2` | true | none |

The rows of the previous review for the untouched statements of §§7.9–7.10 stand as in the previous review, of `4176a8a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9 | SemisimpleAlgebras §§1.1–1.3 | yes, on `main` (Schur's lemma, isotypic components, simple modules as minimal left ideals) | yes | unchanged since `4176a8a` |
| §7.9 | SemisimpleAlgebras §§2.1–2.4 | yes, on `main` (existence, block dictionary, intrinsic invariants, dimension counts) | yes | unchanged since `4176a8a` |

- What the pull request itself changed since `4176a8a`: the clauses on `ρ`, the tensor-product paragraph, the remark label, the gauge sentence, two needs lines, the reference entry and two blank lines. §6.2, the reference to Deligne, the renamed `*In Tau Ceti:*` names and the change to `Suggested.lean` are identical to `main` (the folder's diff against `main` has no such hunk).
- Library declarations opened at the pin: `TauCeti.TwistedMonoidAlgebra.equivOfCoboundary` and `equivOfCoboundary_of` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`), `TensorProduct.mk` (`Mathlib/LinearAlgebra/TensorProduct/Defs.lean`), `Submodule.mkQ` (`Mathlib/LinearAlgebra/Quotient/Defs.lean`), `Module.compHom` (`Mathlib/Algebra/Module/RingHom.lean`), `DirectSum.lof`, `DirectSum.toModule` (`Mathlib/Algebra/DirectSum/Module.lean`); of the names `main` brought, `FDRep.character_sub_finrank_mem_indLinearCharacterDiffSpanInt`, `Subgroup.indClassFun_mem_indLinearCharacterDiffSpanInt`, `TauCeti.IsElementary.subgroup`, `FDRep.character_baseChange`, `TauCeti.ClassFunction.linearIndependent_ofFDRep`, `Representation.finrank_indV`, `Representation.indVEquivPi` were found in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 2 (table); the consumer line's "its §0.3 and §3.3 cite them" agrees with FiniteGroupDoubleSubcategories at this head (the needs lines of its §0.3 and §3.3).
- Record: no layer or item of the README at the merge base is removed or retitled (146 insertions, 2 deletions: one line extended, one blank line removed). Fingerprint record: 10 units, all `editorial`; right, since only Layer 7's opening and Dependencies changed for §§7.1–7.8.
- Dependency check: `depcheck: 96 roadmaps, 414 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The other automatic checks passed; no change outside the pull request's own folders and its record file.
- Elaboration of `Suggested.lean` at the pins: succeeds, 13 `sorry` warnings and nothing else. The pull request does not change the file.
- Pull request text read against this head: "exactly five changed files (+517/−2)" and the base `8321726` agree with the diff; one omission (C01).
- Filed text: none found.

Overlap check: read ModularCharactersAndBlocksPartII, ModularInduction, ArtinRepresentations, FiniteGroupInvariants, CharacterTheory, ModularRepresentationSemisimplification; nothing shared. The two other open revisions of this roadmap by the same author merge cleanly with this head.

Source independence: changed passages only; 4 passages compared with 1 source (as read in the previous review), none shared: the changed sentences are the roadmap's own qualifications and a description of a quotient, with no counterpart in the paper; the arrangement was not compared, since the pull request adds, removes or reorders no layer.

Research link: The roadmap is the induction, Mackey and Clifford theory of Serre, Isaacs and Curtis–Reiner; the new sections are Lemma 5.8 of Naidu–Nikshych–Witherspoon (2009), used there for the dimensions and Gauss sums of fusion subcategories of twisted quantum doubles. Rests on the README's references and the paper as read.

Scope: mainstream mathematics — the added statements are Lemmas 3.9 and 5.8 and the character computation of Proposition 4.8 of Naidu–Nikshych–Witherspoon, Int. Math. Res. Not. 2009, no. 22, 4183–4219 (journal reference from the arXiv record of 0810.0032); none of its authors is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Deligne, Proposition 1.5 and Scholie 1.6, p. 510 (§6.2, in the seeded sample): the text is not legally readable here; the section is the text of `main`, not of this pull request, and its statement and first Check were recomputed.
- The locators into Naidu–Nikshych–Witherspoon (Lemmas 3.9 and 5.8, Propositions 4.8 and 6.8) were not opened again: the change alters none of them, and the previous review read all four.
- The description's "preserving its 55 existing section ids": not counted; no heading of the README on `main` is removed or renamed at this head.
- Karpilovsky, Theorem 7.8.1 and Proposition 7.4.8: not opened, as before; cited only as the paper's attribution.

## Source issues

- none

## For the human reviewers

- none
