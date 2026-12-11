# Review of ProjectorGeometryAndQuantumGeometricTensor (pull request #5392 at acf10fc)

**Verdict:** accepted

**Summary.** Accepted: every identity, inequality, Check and worked example of the README was recomputed and is true, the Lean file elaborates with no warning and no `sorry`, and the README and the Lean statements agree in their hypotheses. There are six small corrections (the positive-definiteness of the metric is stated in 2.1 but not in the Lean file; no section carries a source locator; padding; no named use; one sentence of the description; a broken anchor) and four format notes, none blocking. Three questions are left to the human reviewers: the main source is an unpublished manuscript that could not be read here, the Lean file already proves every target, and the proofs are adapted from an MIT-licensed repository.

## C01 — The definiteness that makes `g` a metric is a stated result of 2.1 and is the one target the Lean file does not state

Section 2.1 (lines 58–62) concludes that a null diagonal entry forces the variation to vanish, "Thus the real pairing restricts to a metric", and the supplier contracts name `Matrix.trace_conjTranspose_mul_self_eq_zero_iff` for it. The Lean file proves every other target but has no statement with this conclusion, and it is the only place where tangency is essential: at P = diag(1, 0) the self-adjoint V = diag(0, 1) has g(V,V) = Tr(PV²) = 0 with V ≠ 0, so without the tangent equation g is only semidefinite. The statement is statable at the pins; this elaborates against the file's own definitions:

```lean
theorem metric_definite (P V : Matrix n n ℂ) (hP : IsStarProjection P) (hV : Vᴴ = V)
    (hT : TangentEquation P V) (h0 : (Q P V V).re = 0) : V = 0 := sorry
```

Add it (and, if it is meant as a target, the positive semidefiniteness of the matrix of pairings of a finite family, line 58–59), and the non-tangent matrix above would make a good negative-control Check in 2.1.

## C02 — No section cites a source, and the locators that exist do not say which source they are in

The five sections 1.1–3.2 carry no locator; the only one in the README is the blanket "§§2, 4.4, 5 and 6" in the reference entry for Beasley (line 163), and the Roy and Braunstein–Caves entries are cited for no statement. The docstrings of `Suggested.lean` do cite "§2", "(2.1)", "§4.4", "Theorem 6.1" and "Corollary 6.1" (lines 52, 55, 62, 68, 96, 102, 190, 216) but never name the text they number. A reader cannot tell which statement rests on which source. Put the locator at each claim, with the source's name. One I could confirm: Roy, eq. (12) (arXiv v1, p. 3), is the bound `det g ≥ B²/4` for a single band, which is 2.2 for a rank-one projector and two directions; the general-rank statement then needs the Beasley locator (Theorem 6.1, by the docstring).

## C03 — Several declarations of the Lean file ask an implementer for nothing

`proj_mul_compl` and `compl_mul_proj` (lines 78–82) are Mathlib's `IsIdempotentElem.mul_one_sub_self` and `IsIdempotentElem.one_sub_mul_self` (`Mathlib/Algebra/Ring/Idempotent.lean`): each closes by `exact` with that lemma. `metric_control_of_isStarProjection` (line 261) closes by one `exact metric_control …`. The four `example`s of the `Checks` section (lines 275–299) and the eight private matrices they use compute the values of the README's worked examples, which the README already records. `frob_herm`, `frob_sum`, `cols` and `gram_entries` are steps of one proof, not targets the README names. The smallest repair: cite the two Mathlib lemmas instead of restating them, state the bound once (the `IsStarProjection` form is the one the Conventions announce), and leave the computed examples to the README.

## C04 — The README does not say what the roadmap is for

There is no consumer, no later statement and no result of the cited literature named as the goal, so a reader cannot test the plan against its use; I took `metric_control` and the Fisher identity of 3.2 as the statements it exists for. Scope and ownership (lines 125–127) then sets aside the one comparison that would tie it to the library: in rank one, the pairing `Q` against Tau Ceti's `fubiniStudyHermitian` (`TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`). Would you name the statements or roadmaps this serves, and either state the rank-one comparison as a target or say which roadmap would own it?

## C05 — The description says the roadmap reuses the Fubini–Study and principal-angle interfaces; the head uses neither

"The roadmap reuses the existing matrix, Fubini–Study, and principal-angle interfaces and identifies their ownership." At the head `Suggested.lean` imports only Mathlib, and the README itself says (lines 149–150) that the targets "use Mathlib's finite matrix declarations directly". Text that would be right: "The roadmap is stated on Mathlib's matrices; it names the Fubini–Study and principal-angle interfaces of Tau Ceti as neighbouring work and states no comparison with them."

## C06 — The link to ComplexKahlerGeometry §7.2 points at an anchor that is not there

The heading on main is "7.2 Tautological bundles and the Fubini–Study form (K7.2)"; its anchor drops the en dash, so it ends `…the-fubinistudy-form-k72`, while line 126 links `…the-fubini-study-form-k72`. The link opens the README at its top. Use the anchor without the hyphen.

## N01 — Form of the Lean file

The module docstring (lines 37–40) does not say which headline theorems the file states, and the file is a set of finished proofs rather than `sorry`-stated targets. Nine declarations have no docstring (`offDiagonalPart_double_bracket`, `proj_mul_compl`, `compl_mul_proj`, `proj_mul_offDiagonalPart`, `offDiagonalPart_mul_proj`, `tangent_blocks_zero`, `tangent_split`, `gram_entries`, `metric_control_of_isStarProjection`). The docstring "The offDiagonalPartribution operator" (lines 68, 96) is a damaged word. The matrix H of 3.1 is called `Ω` in Lean, the README's letter for the curvature. No Lean name appears in the README, so a section cannot be matched to its declaration.

## N02 — "its imaginary part bounds the curvature" (Summary, line 6)

By the Conventions the imaginary part is the curvature up to the factor 2, and the metric bounds it. Would read correctly as "its imaginary part is half the curvature, which the Gram determinant bounds by the metric".

## N03 — Two library citations are web links to a moving branch

The Fubini–Study and principal-angle entries (lines 154–157) link files on the library's main branch and name no declaration. Name the declarations and files (`fubiniStudyHermitian` in `TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`), as for Mathlib.

## N04 — Hypotheses and a possible Check in 3.2

The identities of 3.2 use neither k > 0, nor Tr P = k, nor V† = V: the Lean statements `sld_projector` and `fisher_projector` hold without them (and at k = 0 by 0 = 0). Say that these hypotheses only make ρ a density matrix. A Check worth adding: every solution of Lρ + ρL = 2δρ is 2V + P⊥XP⊥, and Re Tr(ρL²) is the same for all of them, so the Fisher information does not depend on the choice.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 tangent ⇔ PVP = 0 and P⊥VP⊥ = 0 | general ring; P = 0; P = 1; P = diag(1,0), V = diag(0,1) | PVP = 2PVP ⇒ 0; P⊥VP⊥ = V − (PV+VP) + PVP; P=1: V = 2V ⇒ 0; diag(0,1): PVP = 0, P⊥VP⊥ = V ≠ 0, PV+VP = 0 ≠ V | true, Checks true | none |
| 1.1 −V tangent at P⊥ | general ring | P⊥(−V) + (−V)P⊥ = −2V + (PV+VP) = −V | true | none |
| 2.1 Tr(PVW) = Tr((VP)†(WP)) | P† = P = P², V† = V, W arbitrary | (VP)† = PV; Tr(PVWP) = Tr(P²VW) = Tr(PVW) | true; Lean `Q_eq` same hypotheses | none |
| 2.1 definiteness on tangents | tangent V with g = 0; non-tangent V = diag(0,1) at diag(1,0) | g = ‖VP‖² = 0 ⇒ VP = 0 ⇒ PV = 0 ⇒ V = 0; non-tangent: g = 0, V ≠ 0 | true; absent in Lean | C01 |
| 2.2 (Im Q)² ≤ g(V,V)g(W,W) − g(V,W)² | σx, σy at diag(1,0); E12+E21, E13+E31 at diag(1,0,0) | Q = 1, 1, i: 1 ≤ 1·1 − 0, equality; Q = 1, 1, 0: 0 < 1 | true; examples true | none |
| 2.2 Gram matrix singular in example 1 | VP = E21, WP = iE21 | det [[1, i], [−i, 1]] = 1 − 1 = 0 | true | none |
| 3.1 F = [[H,P],P], tangent, F = 0 ⇔ HP = PH | general ring, P² = P | both sides HP + PH − 2PHP; PF = PHP⊥, FP = P⊥HP; F = 0 ⇒ PH = PHP = HP | true | none |
| 3.2 L = 2V solves Lρ + ρL = 2δρ | k > 0; k = 0 in Lean | 2(VP + PV)/k = 2V/k; k = 0: 0 = 0 | true | N04 |
| 3.2 Re Tr(ρL²) = (4/k) g(V,V) | P = diag(1,1,0), V = E13+E31, k = 2; k = 1 | V² = E11+E33, Tr(PV²) = 1; left 4·1/2 = 2, right (4/2)·1 = 2; k = 1 gives 4g | true | none |
| 3.2 complement-block freedom | D = P⊥XP⊥ | Dρ = ρD = 0; conversely DP + PD = 0 ⇒ PDP = 0 ⇒ DP = PD = 0; Tr(ρ(L+D)²) = Tr(ρL²) | true | N04 |
| Conventions Ω = 2 Im Q, sign | example 1 | Q(V,W) = i, Q(W,V) = −i; Ω² = 4 either sign | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | ComplexKahlerGeometry §7.2 | yes, on main (heading "7.2 Tautological bundles and the Fubini–Study form (K7.2)") | yes: the normalized Fubini–Study form | anchor of the link wrong (C06) |
| Exact supplier contracts, From Tau Ceti | QuantumFoundations (no section) | yes, on main | yes as context only: its Conventions define projections and density operators; no statement is consumed | none |


Downstream use: `metric_control` (the metric–curvature bound), 5 clauses: complex square matrices → Mathlib `Matrix`; orthogonal projector → Mathlib `IsStarProjection`; self-adjoint V, W → `conjTranspose`; Q, g, Ω → Conventions and `Q`; Gram nonnegativity → Mathlib `Matrix.posSemidef_conjTranspose_mul_self`, `Matrix.PosSemidef.det_nonneg`.

Downstream use: the Fisher identity of 3.2, 4 clauses: ρ = P/k → `scaledMatrix`; tangent V → §1.1 `TangentEquation`; L = 2V and the anticommutator equation → `sld_projector`; Re Tr(ρL²) = (4/k)g → `fisher_projector` and `Q`. The README names no consumer (C04).
- Source locators checked against the text: 1 (Roy, eq. (12), arXiv v1 p. 3, read for 2.2); the README's own locators are all into the Beasley manuscript, not readable here.
- Library declarations opened at the pin: `IsIdempotentElem.mul_one_sub_self`, `IsIdempotentElem.one_sub_mul_self` (`Mathlib/Algebra/Ring/Idempotent.lean`); `Matrix.posSemidef_conjTranspose_mul_self`, `Matrix.trace_conjTranspose_mul_self_eq_zero_iff` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`); `Matrix.trace_conjTranspose` (`Mathlib/LinearAlgebra/Matrix/Trace.lean`); `Matrix.toMatrixInnerProductSpace` (`Mathlib/Analysis/Matrix/Order.lean`, a different pairing, no duplication); `fubiniStudyHermitian` (`TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`); `TauCeti/Analysis/InnerProductSpace/Projection/PrincipalAngle.lean` exists.
- Cross-roadmap citations resolved: 2 of 2 (table above). Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with no warning and no `sorry`; no `set_option`, no sorry'd data. Signatures compared with the README for all 34 declarations: the only binders dropped are `[DecidableEq n]` and `[Fintype n]` where unused; nothing changed. One-tactic probe on a scratch copy: three declarations close by one `exact` (C03); the scratch statements of C01 and of 3.2 with the README's hypotheses elaborate.
- Automatic checks: all passed on this head; nothing outside the folder is changed (three files, all in the folder).

Overlap check: read CoboundaryExpansion, StokesReciprocity (the only roadmaps listed as close), and ComplexKahlerGeometry, QuantumFoundations, OperatorMonotoneFunctionsAndMatrixMeans and OptimalTransport for the objects; nothing shared. No roadmap on main states the tangent equation of a projector, the trace pairing Tr(PVW), a symmetric logarithmic derivative or a quantum Fisher information; ComplexKahlerGeometry §7.2 owns the Fubini–Study form on projective space, which this roadmap cites and does not restate. Ownership against the 30 open pull requests given: searched by object, none found.

Source independence: 3 passages (Conventions, 2.2, worked example 1) compared with 1 source (Roy), none shared; largest share Beasley, 1 of 1 README locators and all 8 docstring locators; contents compared with Beasley: not possible, text and table of contents unread.

Research link: 2.2 is, for projectors of any rank, the inequality det g ≥ B²/4 between the Fubini–Study metric and the Berry curvature of a band (Roy 2014, eq. (12), read); 3.2 extends the pure-state relation between Fisher information and the Fubini–Study metric that the README attributes to Braunstein–Caves 1994 (README references, unread).

## Not verifiable

- Beasley, *Intrinsic Quantum Geometric Tensor on the Grassmannian…* (§§2, 4.4, 5, 6; Theorem 6.1, Corollary 6.1): the DOI resolves to a repository page the sources service does not classify, so the text was not read; the sampled sections 1.1, 2.1, 2.2, 3.1 and 3.2 were checked by computation and by the elaborated proofs, not against it.
- Braunstein–Caves, Phys. Rev. Lett. 72 (1994): the publisher's page refuses access; the README cites it for no specific statement.

## Source issues

- none

## For the human reviewers

- Scope: the main source is a 2026 manuscript on Zenodo by one author, not a refereed publication; the two refereed references (Roy 2014, Braunstein–Caves 1994) are cited for no specific statement (README lines 161–169).
- Scope: `Suggested.lean` proves every statement it makes (303 lines, no `sorry`); each README target is a few lines of matrix algebra. Whether this is a roadmap or a library contribution is yours to decide.
- Licence: the proofs are adapted from `github.com/dicipler-pixel/iqgt-grassmannian-lean` (MIT; its text is reproduced in `Suggested.lean` lines 1–25, copyright Jeromie Beasley). The repository's owner login is the pull request's author.
- Not tested: the Beasley manuscript holds every locator and could not be read, so wording and arrangement were not compared with it.
