# Review of HodgeClassesForJacquetLanglands (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 67 changed lines since `6efc72c`. The change replaces the declared gaps `gap:quaternionic-rational-model` and `gap:unitary-stable-range` with citations of GL2AutomorphicRepresentationsAndTransfer §R17.3.13 and MetaplecticAutomorphicForms §3.45. Both sections are new in this pull request. Each was checked clause by clause against the contract it replaces and against the places that use it (§§0.2, 0.5, 6.1 and 10.3–10.9). Both sections state everything those uses need, and neither adds a cycle or an upward edge. Accepted with one small correction: the Scope and ownership bullet for GL2AutomorphicRepresentationsAndTransfer does not name §R17.3.13. There are no format notes. Two facts are left for the human reviewers: this acceptance relies on the two new supplier units, and the board's design plan still lists the two closed gaps.

## C01 — The Scope and ownership bullet for GL2AutomorphicRepresentationsAndTransfer does not name §R17.3.13, which the change makes a supplier section

The README makes Scope and ownership the place that says which roadmap states what. A reader who looks there for the owner of the `L`-models of the quaternionic finite parts finds none. The bullet at line 2672 lists §§R16.4.4, R16.4.5, R16.6.3, R17.3.1, R17.3.5–R17.3.8, R17.4.2, R17.4.13 and R17.4.16. But §§0.2, 0.5, 10.3 and 10.7–10.9 and the contract at line 2947 now rest on §R17.3.13. The matching sentence for MetaplecticAutomorphicForms §3.45 (line 2657) was updated; this one was not. Two additions would complete the bullet: "rational models with trivial central character" in its list of topics, and R17.3.13 in its list of sections.

## Previous findings

- The previous report on this folder had no finding, no small correction and no format note, so there is nothing to carry over.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / supplier side | Result |
| --- | --- | --- | --- | --- |
| §0.2 Check, line 344: over `L = ℚ(√5)` the model exists by §R17.3.13 | `D` ramified at `{23, ∞}`, weight two, level `Γ₀(23)` | model over `ℚ(√5)`; `L`-rational part a line | `a₂ = (−1 ± √5)/2`, so `ℚ(Π_f) = ℚ(√5)`; central character trivial; at 23 `μ∘Nrd`, `μ` unramified quadratic, fixed by unramified `K_v^×` (norms have even valuation) | agrees |
| §0.5, lines 530–534: model of `π_{i,f}` over `L` itself by §R17.3.13 | `d = 0, 1`; split and ramified places of `B_i` | inputs: trivial central character (§0.1), `ℚ(π_{i,f}) = L` (§R17.3.7) | §R17.3.13 needs exactly: `D` over a number field, trivial central character, `L ⊇ ℚ(π′_f)`; JL keeps the central character (§R17.3.1) | agrees |
| §0.5 Check, `π₃ = χ₃∘det` | `r = 0, 1, 2`; `g = diag(−1, 1)` | no `K₁(3^r)`-invariants; model `ℚ`, action `±1` | `diag(−1,1) ∈ K₁(3^r)` (`c = 0`, `d = 1`); `χ₃(−1) = (−1/3) = −1`; `χ₃(t)² = 1`; §R17.3.13 gives values `{±1}` | agrees |
| §0.5 Check, `Q₈` (the reason the trivial central character "is used") | two-dimensional irreducible of `Q₈` | indicator `−1`, centre acts by `−1` | `g² = 1` for `±1` (2 elements), `−1` for six; `(2·2 + 6·(−2))/8 = −1` | agrees |
| §6.1, lines 1532–1536: local nonvanishing at split `B_v` by §3.45 | `E_v` a nonarchimedean field; `E_v = F_v × F_v`; `ℝ ⊂ ℂ`; `B_v` ramified | lift of `χ_v` from `U(1)` to split `W_v` nonzero; ramified `B_v` by §3.16 | §3.45: eigenvector `μf`, `μ|E¹ = νη⁻¹`; split: homogeneous distribution; `ℝ`: `x^k e^{−π|x|²}`, `x̄^k e^{−π|x|²}` give every weight | agrees; IP23 p. 57 divides places the same way |
| Contract §R17.3.13, lines 2947–2962, against the former gap | `D`; central character; every `L ⊇ ℚ(π′_f)`; homothety; `K`-invariants; three local models | the seven clauses of the former contract | §R17.3.13 states each; adds `(π′_f)^K ≠ 0` (vacuous otherwise) and values `±1` (`χ_v(z)² = 1`) | agrees |
| Contract §3.45, lines 3020–3025, against the former gap | char 0, any residue characteristic; `E_v` étale; `V_v` line; `W_v` split; any splitting characters | the clauses of the former contract | §3.45 states each, for every continuous `η`; its Needs (0.15, 3.2a, 3.3–3.6, AL.1.2.5) contain no section of this roadmap | agrees |
| Scope, lines 2656–2659: §3.9 orthogonal–symplectic, §3.45 Hermitian line | §3.9 and §3.45 at this head | §3.9 only orthogonal–symplectic | §3.9: orthogonal Witt tower with `Sp(W)`; §3.45: Hermitian line `V`, split plane `W` | agrees |
| Contract line 2959: the trivial central character "is used" at ramified places | Wal85 §II.1 and its remark, pp. 147–148 | "is used" (merge base: "cannot be dropped") | Wal85 line 838 assumes it; the remark at line 843 says the lemma fails without it; both wordings true | agrees |
| §0.1 (seeded sample; §0.5 relies on its trivial central character) | `d = 0`; `d = n` | trivial central character; `d < n` | IP23 Theorem 3.2, p. 20 (line 840): a real place ramified in both; Remark 3.1, p. 18 (line 792) | agrees |

- Source locators checked against the text (7): Wal85 Lemma I.1, p. 123 (Wal85 line 93); Lemmas I.2.1–I.2.2, p. 124 (lines 132–164, with dimension one treated separately at line 137); §II.1 and its remark, pp. 147–148 (lines 830–846); IP23 §3.2, p. 19 (lines 820–828); Lemma 9.1 and its proof, p. 57 (lines 2414–2444); Theorem 3.2, p. 20 (line 840); Remark 3.1, p. 18 (line 792).
- Cross-roadmap citations resolved at this head: GL2AutomorphicRepresentationsAndTransfer §§R17.3.1, R17.3.6–R17.3.8 and R17.3.13 (its downstream line names this roadmap's §§0.2, 0.5, 10.3 and 10.7–10.9); MetaplecticAutomorphicForms §§3.3, 3.9, 3.16 and 3.45 (its consumer paragraph names this roadmap). Neither §R17.3.13 nor §3.45 exists on main or in any other open pull request's copy of those roadmaps. This pull request adds both, and both roadmaps are on main and earlier in the merge order.
- Record: the merge base has 11 layers, and none is removed, retitled or added. No heading, item or Lean declaration is removed. No `gap:quaternionic-rational-model` or `gap:unitary-stable-range` token remains.
- The six remaining declared gaps are unchanged. None of them is supplied by a unit this pull request adds (I read the new units of ArithmeticLocallySymmetricSpaces, AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and MetaplecticAutomorphicForms by heading and statement).
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 199 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: three `sorry` warnings (lines 76, 87, 101) and nothing else. `Suggested.lean` is identical to its copies at the merge base and on main, so no headline, signature or one-tactic probe is affected.
- Changes outside the folder: none outside this pull request's own roadmap folders. Other open pull requests: #4628 and #4629 change this README only in two ClassFieldTheory citations, and a three-way merge with this folder's change is clean. #4770 merges cleanly.
- Downstream use: §0.5, `V_i` over `L`, 5 clauses: model of `π_{i,f}` over `L` → GL2AutomorphicRepresentationsAndTransfer §R17.3.13; trivial central character → §0.1 with §R17.3.1; `ℚ(π_{i,f}) = L` → §R17.3.7; multiplicity one → §R17.3.6; Matsushima comparison → gap:shimura-matsushima-comparison.

Overlap check: read MetaplecticAutomorphicForms (on main and at this head), AutomorphicLFunctionsAndLocalFactorsPartII and EndoscopicTransferAndUnitaryTraceComparison (the two vocabulary lists; the results list is empty), plus GL2AutomorphicRepresentationsAndTransfer and AutomorphicFormsOnReductiveGroups §5.7 for the rational models. Two objects are shared. The unitary stable range for a Hermitian line is owned by MetaplecticAutomorphicForms §3.45. The rational models of quaternionic finite parts with trivial central character are owned by GL2AutomorphicRepresentationsAndTransfer §R17.3.13 (AutomorphicFormsOnReductiveGroups §5.7 descends only `GL_n` representations). This roadmap cites both and states neither.

Source independence: changed passages only. 5 passages compared with 2 sources (IP23 and Wal85): the §R17.3.13 contract paragraph with Wal85 Lemmas I.1 and I.2.1–I.2.2, Wal85 §II.1 and IP23 §3.2; the §3.45 contract paragraph, the §6.1 sentence and the Scope sentence with IP23's proof of Lemma 9.1; and the §0.5 sentence with IP23 §3.2. None shares wording beyond the standard term "stable range". Largest share: IP23, about 127 of the README's 147 citations of sources. No layer is added, removed or reordered, so the contents were not compared again.

Research link: the roadmap builds toward Ichino–Prasanna (2023), Hodge classes and the Jacquet–Langlands correspondence, whose main theorem gives a Hodge class realising the correspondence on products of quaternionic Shimura varieties. The two changed citations supply the rational models of its §3.2 and the local step of the proof of its Lemma 9.1. This line rests on the README's summary and on IP23.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- This folder's acceptance relies on GL2AutomorphicRepresentationsAndTransfer §R17.3.13 and MetaplecticAutomorphicForms §3.45 as they stand at this head. Both are new in this pull request and are assessed in those folders' own reviews.
- The board's design plan for this roadmap still lists `quaternionic-rational-model` and `unitary-stable-range` among its gaps. The README at this head declares neither and cites the two sections instead.
