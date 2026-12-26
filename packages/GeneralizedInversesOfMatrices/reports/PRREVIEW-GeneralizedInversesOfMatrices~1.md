# Review of GeneralizedInversesOfMatrices (pull request #4679 at 1c5deb5)
**Verdict:** needs changes

**Summary.** Needs changes, for one reason of planning and none of mathematics: the needs lines of 4.1 and 4.2 cite each other, so neither section can be scheduled before the other; the repair moves four lines of prose and rewrites one needs line. All thirteen theorems and both definitions were recomputed on degenerate and small cases and every proof route was read as a proof, with no error found; the file elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking. No source text could be read from a legal place, so no locator was checked against its text; that, the copy of the book the description says was read, and the declared agreement of 2.1 and 2.2 with PaperLib are left to the human reviewers.

## R01 (P2) — Sections 4.1 and 4.2 each list the other as a need, so the two cannot be ordered

Work is scheduled section by section from the `*Needs:*` lines, and these two form a cycle: 4.1 says "*Needs:* 1.1, 4.2; Mathlib `Matrix.rank_mul_le`" (line 391) and 4.2 says "*Needs:* the rank facts of 4.1; …" (line 413). An implementer who takes either section is told to wait for the other.

The mathematics is not circular. 4.2 uses two facts only: that a group inverse forces `rank A² = rank A` (the first sentence of the route of 4.1, `A = A X A = X A A`), and that `rank (F G F G) = rank (G F)` when `F` has full column rank and `G` full row rank (cancelling one-sided inverses, which exist by the argument of 1.1). Neither uses 4.2, as the route of 4.2 itself remarks ("the first lines of 4.1 (which do not use 4.2)"). The existence half of 4.1 then needs 4.2.

The smallest change: put those two facts where 4.2 can cite them without citing 4.1. Either state them in the opening paragraph of Layer 4, beside the facts on ranks of powers (4.3 already cites "the rank facts at the head of the layer"), or prove them inside the route of 4.2. Then 4.2 reads "*Needs:* 1.1 (the one-sided inverses); Mathlib `Matrix.rank_mul_le`, `Matrix.isUnit_iff_isUnit_det`", 4.1 keeps "1.1, 4.2", and the route of 4.1 cites 4.2 (or the layer head) for `rank A² = rank (R L)`. No statement and no declaration of `Suggested.lean` changes.

## C01 — SchurComplementsAndInertia asks `A G A = A` in its Layer 3 only

The Summary says "SchurComplementsAndInertia states its theorems for a given `G` with `A G A = A`" (line 53). On main, Layers 1 and 2 of that roadmap do not assume it (its 1.1 says that `G` need not satisfy `A G A = A` and that the route uses only the two stated identities); the hypothesis is the standing one of its Layer 3 (Albert's criterion with a generalized inverse, 3.1). A reader looking for the use of 1.1 there should be sent to Layer 3: "SchurComplementsAndInertia Layer 3 states its theorems for a given `G` with `A G A = A`".

## C02 — `metadata.toml` lacks `core = true`

The roadmap is linear algebra with topic `math.RA`, which the project counts as core; the file has the topic line only. The other `math.RA` roadmaps on main (SchurComplementsAndInertia, AmitsurLevitzki, PeriodicNonnegativeMatrices) carry `core = true` after the topic, and workers that choose a roadmap for themselves pass over one without it.

## N01 — Two library names in the route of 5.1 lack their namespace

`IsHermitian.rank_eq_card_non_zero_eigs` and `PosSemidef.eigenvalues_nonneg` (line 507) are `Matrix.IsHermitian.rank_eq_card_non_zero_eigs` and `Matrix.PosSemidef.eigenvalues_nonneg`, as the needs line of the same section writes them.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|

No `*Needs:*` line cites another roadmap: every need is a section of this roadmap, Mathlib or Tau Ceti. The roadmaps named in the Summary and in Scope and ownership are comparisons and consumers, and were resolved on main (below).

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `exists_reflexive_and_rank_test` | `A = 0`; `A = [1 0]`, `X = [1; c]`; `A = diag(1,0)`, `X = 1`; empty index | `A=0`: (1) all `X`, (2) iff `X=0`, rank 0. `[1 0]`: `XAX = X·[1] = X`, ranks 1,1. `X=1`: `XAX = A ≠ X`, rank 2≠1 | true | none |
| 1.2 `solvable_iff_and_general_solution` | `A=[1 1]`, `B=H=1`, `C=[2]`, `G=[1;0]`; `A=0`; `Y=X` | `GC=[2;0]`, `GAY=[y₁+y₂;0]`, `X=[2−y₂; y₂]`, `AX=2`. `A=0`: criterion `0=C`. `Y=X` returns `X` | true; only ring axioms used | none |
| 2.1 `existsUnique_isMoorePenroseInverse` | `A=[1 i]` over ℂ; `0×n`; uniqueness chain | `X=[1;−i]/2`, `AX=[1]`, `XA=[1 i;−i 1]/2` Hermitian. Both chains reduce to `X A Y` using (1)–(4) only | true; existence rests on `rank(AᴴA)=rank A` over star-ordered fields (Mathlib, opened) | none |
| 2.2 `isMoorePenroseInverse_of_eq_mul` | `[1;1][1 1]`; `F=[1 0]`, `G=[1;0]` (rank 1 < 2); `k` empty; `F=1` | `[1 1;1 1]/4`. Rank-deficient: `FᴴF=diag(1,0)`, Mathlib inverse 0, formula 0 ≠ `[1]⁺=[1]`. Empty: `A=0`, `X=0` | true; rank hypotheses needed | none |
| 2.3 `eq_mul_iff_of_isMoorePenroseInverse` | `A=[1 0]`, `B=[1;1]`; `A=1`; `A=0`; both routes | `Z=[1]`, `YX=[1/2]`; `BBᴴAᴴ=[1;1]`, `XA·=[1;0]`: condition fails, equality fails. "Only if": `M(1−XA)Mᴴ=0`, `M=ABBᴴ` | iff holds both ways on instances; route correct | none |
| 3.1 `forall_norm_sub_le_iff` | `A=[1;0]`, `X=[1 c]`, `b=(0,1)`; `A=0` | `c=1`: `AXb−b=(1,−1)`, norm √2 > 1 = `‖A·0−b‖`; `AX=[1 1;0 0]` not Hermitian. `A=0`: both sides hold | true | none |
| 3.2 `forall_norm_le_of_apply_eq_iff` | `A=[1 0]`, `X=[1;c]`, `x=(1,0)`; `A=0` | `c=1`: `XAx=(1,1)`, norm √2 > 1 = `‖x‖`; `XA=[1 0;1 0]` not Hermitian | true | none |
| 3.3 `isMoorePenroseInverse_iff_forall` | `A=[1 1]`, `b=(2)`; `A=0` | least-squares set `(2−y,y)`, shortest `(1,1) = X b` with `X=[1/2;1/2]`. `A=0`: forces `Xb=0` | true | none |
| 4.1 `exists_groupInverse_iff_and_unique` | `[0 1;0 0]`; `[1 1;0 0]`; `0`; invertible | `rank A²=0<1`, none exists. Idempotent: `X=A`. Uniqueness: `E=FE=F`, then `X=EX=FX=YE=YF=Y` | true | R01 (needs line only) |
| 4.2 `exists_groupInverse_iff_isUnit_and_eq` | `[1;0][1 1]`; `[1;0][0 1]`; `k` empty | `GF=[1]`, `F(GF)⁻²G=A`. `GF=[0]`, not a unit, no group inverse. Empty: `GF` is the `0×0` unit, `X=0` | true | R01 (needs line only) |
| `index` and 4.3 `exists_drazinInverse` | invertible; `0` (`n≥1`); `J₃`; `[1 1;0 0]`; empty | index `0`, `1`, `3`, `1`, `0`. `l=0`, `A=0`: `0·Y=1` has no solution. `J₃`: `X=0`, ranks `3−l`. Uniqueness with `L=max(l,ℓ,1)`: `E=FE=F` | true; `sInf` set nonempty by Cayley–Hamilton | none |
| 5.1 `tendsto_iff_eventually_rank_eq` | `diag(1,1/k)`; `[1 1/k;0 0]`; `l=⊥`; constant | ranks 2≠1, `A_k⁺=diag(1,k)` diverges. Rank 1: `A_k⁺=[1 0;1/k 0]/(1+1/k²)`, at `k=10` `[100/101 0;10/101 0]`, difference entries `−1/(k²+1)`, `k/(k²+1)` | true | none |
| 5.2 `tendsto_inv_add_smul_mul_and_norm_sub_le` | `A=[s]`, `s>0`; `A=0`; `t<0`, complex `t` | error `1/s − s/(s²+t) = t/(s(s²+t)) ≤ t/s³`, ratio → 1. `A=0`: `(tI)⁻¹·0=0`. `0<|t|≤σ/2`: `|λ+t|≥λ/2`, bound `2|t|‖X‖³` | true | none |
| `IsMoorePenroseInverse` (definition) | wrong model `X=Aᴴ`; `{1,2}` only | `A=[2]`: `Aᴴ=[2]`, `AXA=[8]≠[2]`. `A=[1 0]`, `X=[1;1]`: (1),(2) hold, `XA=[1 0;1 0]` not Hermitian, excluded by field 4 | determines its object (2.1) | none |
| Summary: use by LowRankRandomizedAndTensorApproximation 2.3, 2.4 | 2.2 with `F=1`, real `Γ` of full row rank, written against the file | elaborates: yields `IsMoorePenroseInverse Γ (Γᵀ (Γ Γᵀ)⁻¹)`; needs `rank Γ = k` and nothing the README omits | usable | none |

- Downstream use: `Γ† = Γᵀ (Γ Γᵀ)⁻¹` and `Ω₁ Ω₁† = 1` for full row rank (LowRankRandomizedAndTensorApproximation 2.3, 2.4), 4 clauses: full row rank → hypothesis of 2.2; `F = 1` of rank `card k` → Mathlib; the formula → 2.2; identification with that roadmap's `pinv` → Tau Ceti `Matrix.isMoorePenroseInverse_toEuclideanLin_of_penrose` and `LinearMap.isMoorePenroseInverse_iff_eq_moorePenroseInverse` (Conventions).
- Downstream use: a `G` with `A G A = A` for every matrix over a field (SchurComplementsAndInertia Layer 3), 1 clause: existence → 1.1.
- Source locators checked against the text: 0 of 13 sampled targets (see Not verifiable).
- Library declarations opened at the pins: 27 Mathlib names of the supplier contracts (all found, among them `Matrix.rank_conjTranspose_mul_self` under `[Field R] [PartialOrder R] [StarRing R] [StarOrderedRing R]` in `Mathlib/LinearAlgebra/Matrix/Rank.lean`) and 16 Tau Ceti names (all found in the files the README gives; `Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm` is in the `L²` operator norm, as the route of 5.1 needs).
- Duplication by object: the pinned Tau Ceti and Mathlib have no matrix Penrose classes, group or Drazin inverse of a matrix, reverse-order law, or least-squares statement; Tau Ceti's operator Moore–Penrose inverse, `{1}`-inverse of a linear map, covariance pseudo-inverse and the monoid computation of `SpectralIdempotent.lean` are cited, not restated. No open or merged roadmap states Bjerhammar, MacDuffee, Greville, Cline or Drazin for matrices.
- Cross-roadmap sentences resolved on main: LowRankRandomizedAndTensorApproximation 2.1, 2.3, 2.4 and its `pinv`; SchurComplementsAndInertia (C01); GaussianLinearModels 1.1; RegularizationOfLinearIllPosedProblems Layers 2 and 4 (`isRegularizationScheme_tikhonov`, `norm_tikhonov_sub_le_rpow`); OperatorTheory/PolarDecomposition; MatrixFactorizationsAndSparseElimination Layer 6; LinearSystemsAndControl (no generalized inverse).
- Overlap check: read RegularizationOfLinearIllPosedProblems, NoncentralQuadraticFormsAndGeneralizedCochran, ExplicitExpLogBounds; shared object: the minimal-norm least-squares property of the Moore–Penrose inverse, owned for Hilbert-space operators by RegularizationOfLinearIllPosedProblems 2.1 and 2.3, of which 3.3 here is the matrix characterization with its converse, as Scope and ownership says; nothing else shared.
- Automatic checks: the dependency check reports `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`; the cycle of R01 was confirmed by reading the two needs lines (the section check's script is absent from this checkout, so it was not rerun); no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else; the one-tactic probe (`rfl`, `simp`, `constructor <;> simp`, `aesop`) closed 0 of 13; the elaborated signatures were compared with the README statements and none lost a binder; no `set_option`, no sorried data.
- Headline theorems: all thirteen statements of the Summary are stated in `Suggested.lean`; none is declared not statable.
- Title and description against the head: they agree (a new roadmap, 13 theorems, 2 definitions, `import Mathlib` only, no roadmap dependency).

Source independence: 0 passages compared with 0 sources, since no source text could be read legally; largest share Ben-Israel–Greville, about 20 of 26 locators; contents not compared (the publisher's contents page did not load). By chapter numbers as the README cites them the layers do not follow the book one to one: Layer 1 draws on Ch. 1 and Ch. 2, Layer 2 on Ch. 1 and Ch. 4, Layer 5 on Ch. 3 and Ch. 6, and Layer 4 reverses the order of Ch. 4 §2 and §4.

Research link: The Penrose classes and the Moore–Penrose, group and Drazin inverses as in Ben-Israel and Greville (2003) and Penrose (1955); used by the randomized range finder of LowRankRandomizedAndTensorApproximation 2.3–2.4 and by Albert's criterion in SchurComplementsAndInertia Layer 3. Rests on the README's Summary and references.

Scope: mainstream mathematics — Ben-Israel and Greville, Generalized Inverses, 2nd ed., CMS Books in Mathematics, Springer 2003; Penrose, Proc. Cambridge Philos. Soc. 51 (1955). Venues verified from the DOI records (Springer series; the journal's page on Cambridge Core). Cited repositories belong to others than the author; lowest rung is Mathlib's matrix rank.

## Not verifiable

- The locators of all thirteen sampled targets (1.1–5.2) into Ben-Israel–Greville: the book resolves only to the publisher's paywalled page.
- The locators into Penrose 1955 (Theorems 1 and 2, the remarks on p. 408) and Penrose 1956: the journal's page is on a host the sources service does not class as open, and no other legal copy was found.
- The PaperLib, numlib-auto, NLAlib and leandlra declaration names credited in Scope and ownership: those repositories were not opened.
- The section check could not be rerun here (its script is not in this checkout); R01 rests on the two needs lines themselves.

## Source issues

- none

## For the human reviewers

- Licence: the description says Ben-Israel–Greville was read from a copy on a personal university page that is not the authors'; the README itself cites the book by chapter, theorem and page only.
- Licence: by README lines 673–676, 2.1 (`existsUnique_isMoorePenroseInverse`, same declaration name) and 2.2 agree with PaperLib's statements up to variable names (google-deepmind/formal-papers, `PaperLib/LinearAlgebra/Matrix/GeneralizedInverse.lean`, Apache-2.0); not opened here.
- Not tested: Ben-Israel–Greville carries about three quarters of the locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
