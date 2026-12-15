# Review of BraidedFusionAndModularData (pull request #5627 at 25678e3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 52 lines changed since `994b589`: accepted. The one finding of the previous review is repaired: §3.3 now states the fusion-character identity for pre-modular categories before it assumes invertibility of `S`, and states the transparency criterion over general `k` with its route through [EGNO] Theorem 8.20.7 and §0.1 on its *Needs:* line, so both declarations of the general-field block have a README target at their generality. The new passages were recomputed on `Rep(C₂)`, the semion category and pointed `C₃`, and the two new locators were read in the source. There is one format note, not blocking; nothing is left for a human beyond the two facts listed at the end.

## N01 — §3.3 now asks twice for the same four facts

"prove independence of representatives, `S_ij=S_ji`, `S_0j=d_j`, `d_j≠0`" stands in the new pre-modular paragraph (README lines 184–185) and again, word for word, in the paragraph after "assume this actual `S` is invertible" (lines 213–214), where a reader takes them to need invertibility. The second paragraph could open with what is new there: `D=Σ_i d_i²≠0`, and that the characters `χ_a` are pairwise distinct and exhaust the `k`-algebra homomorphisms.

## Previous findings

- R01 — repaired: "Before assuming modularity, prove … the fusion-character identity"; "Also prove, over the same `k`, that `S` is invertible if and only if the tensor unit is the only transparent simple class"; *Needs:* opens with "this roadmap §0.1".
- C01 — repaired: the description states "Merge order for the README overlap: #5627 is first; #6418 is to be rebased onto main after #5627 is accepted and merged".
- C02 — repaired: §3.3 now states the transparency criterion over `k`, so the description's list of interfaces is right as it stands.
- N01 — repaired: the docstring reads "The numerical block over ℂ and the GeneralField block over k"; "The README defines the mathematical targets; this Suggested file is an illustrative, non-exhaustive set of their interfaces".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3 pre-modular identity `Σ_b N_ij^b S_ba = S_ia S_ja / d_a` / `GeneralField.verlinde_diagonalization` (no invertibility) | `Rep(C₂)`, `i=j=a=` sign class; semion `i=j=a=1`; `C₃`, `i=j=a=1` | `Rep(C₂)`: `N_ss^0 S_0s = 1`, `1·1/1 = 1`, `det S = 0`; semion: `S_01 = 1`, `(−1)(−1)/1 = 1`; `C₃`: `S_21 = ω`, `S_11² = ω⁴ = ω` | equal; holds with `S` singular; matches (8.49) with `X=a` and `S` symmetric | none |
| §3.3 criterion: `S` invertible iff unit is the only transparent simple class / `GeneralField.sMatrix_det_ne_zero_iff` | `Vec`; `Rep(C₂)`; super vector spaces; semion | `Vec`: `det = 1`, one class; `Rep(C₂)`, sVec: `det = 0`, non-unit class transparent; semion: `det = −2`, `S_11 = −1 ≠ d_1² = 1` | both sides agree in each case, both directions | none |
| §3.3 comparison `s̃_ij = S_ij/(d_i d_j)` and rank | `S = diag(d) · s̃ · diag(d)`, `d_i ≠ 0`; semion | rank `S` = rank `s̃`; semion `s̃ = S` (all `d_i = 1`), rank 2 = 2 singleton components | agrees with [EGNO] display after Definition 8.19.2 | none |
| Theorem 8.20.7 with `D = C` gives the criterion | rank `s̃` = number of `C′`-module components of `C` | `C′ = Vec`: components are the `|I|` simple classes, full rank; full rank: component of `𝟙` is a singleton and contains every simple of `C′`, so `C′ = Vec` | both directions | none |

The rows of the previous review for the untouched statements (`sMatrix_sq`, `gauss_mul`, `st_cube`, `s_fourth`, `verlinde`, `projective_action`, the inverse and the exhaustive characters) stand as in the previous review, of `994b589`; the non-comment Lean text is unchanged since that head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 | this roadmap §0.1 | yes ("Centralizer structure") | yes | transparent centre `C′` and "its characterization by transparent simple classes", over the `k` of Layer 0 |
| §3.3 | PivotalSpherical §2.1 | yes, on main ("Scalar traces over a commutative ring") | yes | unchanged citation |
| §3.3 | PivotalSpherical §6.9 | yes, on main ("Nonvanishing in characteristic zero") | yes | unchanged citation |
| §3.3 | PivotalSpherical §10.1 | yes, on main ("The spherical-to-ribbon converse") | yes | unchanged citation |

- Source locators checked against the text, 4, all in EGNO: (8.49) in Proposition 8.13.10, printed p. 225 (EGNO line 11195); Proposition 8.13.11(i), printed p. 226 (line 11220), for pre-modular categories over the field fixed at §8.13 (line 11120); Theorem 8.20.7, statement printed p. 241, proof ending p. 243 (lines 12131–12217); the normalized matrix, Definition 8.19.1 and the display after Definition 8.19.2, printed pp. 237–238 (lines 11928–11946). Of the seeded sample only 3.3 lies in a changed passage; 0.1 was read as the cited section.
- Library declarations confirmed at the pin, 5: `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`), `TauCeti.globalDim_ne_zero` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`), `TauCeti.ModularGroup.slPresentation`, `TauCeti.ModularGroup.slLift` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`), Mathlib `card_algHom_le_finrank` (`Mathlib/LinearAlgebra/FreeModule/Finite/Matrix.lean`).
- Elaboration of `Suggested.lean`: 15 `sorry` warnings, 0 errors; no `set_option`, no sorry'd data; the diff changes comments only, so signatures and the one-tactic probe stand as in the previous review. The general-field block has 8 `sorry` declarations, as its comment says.
- Dependency check: `depcheck: 32 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`, not raised).
- Pull request text against this head: title and description agree with the head (§3.3 added, original sections kept, non-comment Lean unchanged in the last commit, merge order with the Layer 4 pull request stated); no file changed outside the pull request's two folders.
- No layer added, removed or reordered; the README at the merge base keeps its 4 layers.

Overlap check: read QuantumGroupModularData, PivotalSpherical, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (main) and ModularCategoryCongruenceAndGalois (this pull request, which cites §3.3 at its §0.1 and Layer 4); the general-field identities and the transparency criterion of §3.3 are owned here only; nothing shared. BraidedFusionWittAndCores (open) was not read: its head is not among the checkouts given.

Source independence: changed passages only: 5 passages (the two new paragraphs of §3.3, the overview sentence, two comments of `Suggested.lean`) compared with 1 source (EGNO), none shared beyond formulas; largest share EGNO, all but one of the citing passages (the other is DGNO); contents not compared (no layer added, removed or reordered).

Research link: §3.3 states the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.16, at their own generality; the pull request's second roadmap uses them for the congruence and Galois theorems of Dong–Lin–Ng (its [DLN]). Rests on the README and on EGNO as read.

## Not verifiable

- The description's statements about the hosted build of this head and about the tools used concern services outside the worktree and were not checked.
- Ownership against open pull requests other than those named in the overlap line was not checked.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** All but one of the README's source locators are to one textbook (EGNO 2015), read from an author's copy; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Authorship.** The README (lines 22–25) states that drafting was AI-assisted; the description names further tools.
