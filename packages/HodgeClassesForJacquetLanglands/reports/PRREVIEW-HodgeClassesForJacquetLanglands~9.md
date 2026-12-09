# Review of HodgeClassesForJacquetLanglands (pull request #4856 at 0383a67)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 67 changed lines since `6efc72c`. The folder is identical to the head the previous review read; the change replaces the declared gaps `gap:quaternionic-rational-model` and `gap:unitary-stable-range` with citations of GL2AutomorphicRepresentationsAndTransfer §R17.3.13 and MetaplecticAutomorphicForms §3.45, both new in this pull request. Both sections were read again at this head (§R17.3.13 changed since the previous review only in code-span markup, §3.45 not at all) and compared clause by clause with the contracts they replace and with the passages that use them (§§0.2, 0.5, 6.1, 10.3–10.9); they state what those passages need, and the dependency check shows no cycle or upward edge. Accepted with one small correction, carried over unrepaired from the previous review, and no format note. Two facts are left for the human reviewers.

## C01 — The Scope and ownership bullet for GL2AutomorphicRepresentationsAndTransfer still does not name §R17.3.13

Scope and ownership is where the README says which roadmap states what, and a reader who looks there for the owner of the `L`-models of the quaternionic finite parts finds none. The bullet at line 2672 lists §§R16.4.4, R16.4.5, R16.6.3, R17.3.1, R17.3.5–R17.3.8, R17.4.2, R17.4.13 and R17.4.16, while §§0.2, 0.5, 10.3 and 10.7–10.9 and the contract at line 2947 now rest on §R17.3.13. The matching sentence for MetaplecticAutomorphicForms §3.45 (line 2657) was updated; this one was not. Adding "rational models with trivial central character" to the bullet's topics and R17.3.13 to its sections completes it.

## Previous findings

- The previous report had no finding. Its one small correction (the Scope and ownership bullet without §R17.3.13) is not repaired: the folder has not changed since that head, and the bullet at line 2672 reads as before. It is C01 above and does not block.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / supplier side | Result |
| --- | --- | --- | --- | --- |
| §0.2 Check, line 344 (seeded sample): over `L = ℚ(√5)` the model exists by §R17.3.13 | `D` ramified at `{23, ∞}`, weight two | model over `ℚ(√5)`, `L`-rational part a line; no `ℚ`-structure | `a₂` root of `x² + x − 1`, `(−1 ± √5)/2`; `−r·a` irrational for `r ≥ 1`; §R17.3.13 needs only trivial central character and `L ⊇ ℚ(π′_f)` | agrees |
| §0.5, lines 530–534: model of `π_{i,f}` over `L` itself | `d = 0, 1`; split and ramified places | inputs: trivial central character (§0.1), `ℚ(π_{i,f}) = L` (§R17.3.7) | §R17.3.13 hypotheses: `D` over a number field, trivial central character, `L ⊇ ℚ(π′_f)`; no enlargement of `L`, unlike §R17.3.8(ii) | agrees |
| §0.5 Check, `π₃ = χ₃∘det` | `r = 0, 1, 2`; `g = diag(−1, 1)` | no `K₁(3^r)`-invariants; model `ℚ`, action `±1` | `diag(−1,1) ∈ K₁(3^r)` for all `r`; `χ₃(−1) = −1` (−1 not a square mod 3); §R17.3.13 gives values in `{±1}` | agrees |
| §0.5 Check, `Q₈` | the two-dimensional irreducible | Frobenius–Schur indicator `−1`, centre acts by `−1` | `(2·2 + 6·(−2))/8 = −1` | agrees |
| §6.1, lines 1532–1536: local nonvanishing at split `B_v` by §3.45 | `E_v` field; `E_v = F_v × F_v`; `ℝ ⊂ ℂ`; `B_v` ramified | lift of `χ_v` to the split `W_v` nonzero; ramified `B_v` by §3.16 | §3.45: `h·(μf) = ν(h)μ(h)⁻¹·μf = η(h)·μf` for `μ|E¹ = νη⁻¹`; split case by an eigendistribution; IP23 p. 57 divides places the same way | agrees |
| Contract §R17.3.13, lines 2947–2962 | each clause against the supplier at this head | global model, homothety, `K`-invariants, three local models | supplier states each; adds `(π′_f)^K ≠ 0` and values `±1` (`χ_v(z)² = 1` from the trivial central character) | agrees |
| Contract §3.45, lines 3020–3025 | char 0, any residue characteristic; `E_v` étale; `V_v` a line; `W_v` split; any splitting characters | lift of every character nonzero | supplier states it for every continuous `η`, any nontrivial `ψ`; its Needs name no section of this roadmap | agrees |
| Scope, lines 2656–2659 | §§3.9 and 3.45 at this head | §3.9 orthogonal–symplectic only; §3.45 Hermitian line | §3.9: orthogonal Witt tower paired with `Sp(W)`; §3.45: Hermitian line, split skew-Hermitian plane | agrees |
| Contract line 2959: trivial central character "is used" at ramified places | Wal85 §II.1 and its remark | "is used" | Wal85 line 838 assumes it; the remark at line 843 says the lemma fails without it | agrees |

- Source locators checked against the text (5): Wal85 Lemma I.1, p. 123 (Wal85 line 93); Lemma I.2.1, p. 124, dimension one treated separately (lines 132–139); §II.1 and its remark, pp. 147–148 (lines 830–846); IP23 §3.2, p. 19 (lines 820–828); IP23 Lemma 9.1 and its proof, p. 57 (lines 2414–2444).
- Cross-roadmap citations resolved at this head: GL2AutomorphicRepresentationsAndTransfer §§R17.3.1, R17.3.6–R17.3.8, R17.3.13 (its consumer line names this roadmap's §§0.2, 0.5, 10.3, 10.7–10.9); MetaplecticAutomorphicForms §§3.3, 3.9, 3.16, 3.45. Both roadmaps are on main and earlier in the merge order; this pull request adds the two sections.
- Record: 11 layers at the merge base, none removed, retitled or added; no heading, item or Lean declaration removed. No token of the two closed gaps remains; the six other declared gaps are unchanged.
- Dependency check: `depcheck: 47 roadmaps, 196 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: three `sorry` warnings (lines 76, 87, 101), nothing else. `Suggested.lean` is unchanged from the merge base, so headlines, signatures and the one-tactic probe are unaffected.
- Changes outside the folder: only this pull request's own roadmap folders (37 README files in all). The description does not contradict this folder's change: READMEs only, no section or declaration removed, no supplier added or dropped for this roadmap.
- Other open pull requests: the conflicts of #4628 and #4629 with this pull request lie in other folders; #4770 merges cleanly.
- Downstream use: §0.5, `V_i` over `L`, 5 clauses: model of `π_{i,f}` over `L` → GL2AutomorphicRepresentationsAndTransfer §R17.3.13; trivial central character → §0.1 with §R17.3.1; `ℚ(π_{i,f}) = L` → §R17.3.7; multiplicity one → §R17.3.6; Matsushima comparison → gap:shimura-matsushima-comparison.

Overlap check: read MetaplecticAutomorphicForms, AutomorphicLFunctionsAndLocalFactorsPartII, EndoscopicTransferAndUnitaryTraceComparison (the results list is empty) and GL2AutomorphicRepresentationsAndTransfer; the unitary stable range for a Hermitian line is owned by MetaplecticAutomorphicForms §3.45 and the rational models with trivial central character by GL2AutomorphicRepresentationsAndTransfer §R17.3.13; this roadmap cites both and states neither.

Source independence: changed passages only; 5 passages compared with 2 sources (IP23, Wal85): the two contract paragraphs, the §6.1 sentence, the Scope sentence and the §0.5 sentence; none shared beyond the standard term "stable range"; largest share IP23, about 127 of 147 locators; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds toward Ichino–Prasanna (2023), Hodge classes and the Jacquet–Langlands correspondence, whose main theorem gives a Hodge class realising the correspondence on products of quaternionic Shimura varieties; the changed citations supply the rational models of its §3.2 and the local step of its Lemma 9.1. Rests on the README's summary and IP23.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- This acceptance relies on GL2AutomorphicRepresentationsAndTransfer §R17.3.13 and MetaplecticAutomorphicForms §3.45 as they stand at this head; both are new in this pull request and are assessed in those folders' own reviews.
- The board's design plan for this roadmap still lists `quaternionic-rational-model` and `unitary-stable-range` among its gaps; the README at this head declares neither and cites the two sections instead.
