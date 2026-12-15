# Review of GroupTheoreticMatrixMultiplication (pull request #3129 at 9ef17f3)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the embedding theorem 2.2 is stated for square realizations `⟨n, n, n⟩` only, although its source (Cohn–Umans, Theorem 2.3) is the rectangular statement and the rectangular tensor `⟨a, b, c⟩` is now on main in BilinearComplexityAndBorderRank 1.1. No statement, Check or route step was found false apart from one sentence about zero blocks, and all five remarks of the previous review are repaired. There are three small corrections and three format notes, none blocking; Bläser's survey could again not be read and is left to the human reviewers.

## R01 (P2) — The embedding 2.2 is narrowed to square realizations, below its source and below what is statable against main

A reader who has a realization of `⟨n, m, p⟩` with `n, m, p` not all equal gets no restriction `⟨n, m, p⟩ ≤ F[G]` from this roadmap, only `⟨nmp, nmp, nmp⟩ ≤ F[G³]` inside the route of 2.4; the square statement does not imply the rectangular one (a group realizing `⟨n, m, p⟩` need not realize any useful `⟨k, k, k⟩`). The README cites "Cohn–Umans, Theorem 2.3, p. 4, for any field and rectangular sizes" for 2.2 (`TauCetiRoadmap/GroupTheoreticMatrixMultiplication/README.md`, lines 281–282), and the scope section gives as the reason for the square form "(the square form and 1.1 suffice)" (line 541), which is a reason about the route of 2.4, not about the theorem. The source statement is the rectangular one (CohnUmans2003 lines 321–325).

The missing carrier exists: BilinearComplexityAndBorderRank, on main, defines `mmRect F a b c` in 1.1 in the same cyclic convention (dimensions `a b`, `b c`, `c a`, coordinate `1` at `((i, j), (j, k), (k, i))`) and proves `⟨a, a, a⟩ ≈ mmTensor F a` there. With `mmRect` copied as `mmTensor` is, the statement

    theorem restrictLE_mmRect_groupTensor (F : Type*) [Field F] {G : Type*} [Group G] [Fintype G]
        [DecidableEq G] {n m p : ℕ} (h : Realizes G n m p) :
        restrictLE (mmRect F n m p) (groupTensor F G)

elaborates against the pins and Tau Ceti's `CoordTensor`. The route of 2.2 proves it unchanged, with `(i, j) ↦ s_i⁻¹ t_j` on `Fin n × Fin m`, `(j, k) ↦ t_j⁻¹ u_k` on `Fin m × Fin p`, `(k, i) ↦ u_k⁻¹ s_i` on `Fin p × Fin n`: the coordinate identity holds on all 9666 triples of nonempty subsets of `S₃` of size at most 3 with the property (0 failures), rectangular ones included.

The smallest change: state 2.2 for `Realizes G n m p` with `mmRect` (BilinearComplexityAndBorderRank 1.1 in the *Needs:* line and the supplier contracts), keep the square form as its case `n = m = p` through that roadmap's `⟨a, a, a⟩ ≈ mmTensor F a`, and drop "rectangular matrix multiplication tensors and the rectangular form of the embedding" from "Not treated here".

## C01 — The scope section does not name BilinearComplexityAndBorderRank, which states two facts the route of 2.4 proves again

The scope section says the square lower bound `N^ω ≤ R(⟨N⟩)` and the product of matrix multiplication tensors "are route steps of 2.4 here" (README lines 516–517) and names only AsymptoticSpectra. On main, BilinearComplexityAndBorderRank 1.1 (`mmRect_spec`) states `⟨a, b, c⟩ ⊗ ⟨a', b', c'⟩ ≈ ⟨aa', bb', cc'⟩` with `⟨a, a, a⟩ ≈ mmTensor F a`, and its 2.4 (`rpow_le_borderRank_mmRect`) says that with `R̲ ≤ R` its first clause contains `n^ω ≤ R(⟨n, n, n⟩)`. A reader of the scope section cannot tell that these have an owner.

Would the author either cite those two sections in the route and *Needs:* of 2.4 in place of the items "Square lower bound" and the product clause of "Rank calculus", or keep the direct argument and add one sentence to the scope section saying where the two facts are stated and that the route proves the square case directly so that 2.4 does not rest on border rank?

## C02 — The Check of 2.4 on abelian groups ignores blocks of size `0`

"all blocks have size `1` (3.1 with `A = G`), the right side is the number `|G|` of blocks" (README lines 401–402). The Conventions allow blocks of size `0`, and `F[C₂] ≃ F × F × Mat₀(F)` is a presentation with three blocks of sizes `1, 1, 0`; 3.1 gives `d i ≤ 1`, not `d i = 1`. The conclusion stands, because `∑ d i ^ ω` counts the blocks of size `1` and there are `|G|` of them by the sum of squares. Write "all blocks have size at most `1`, and the right side is the number `|G|` of blocks of size `1`"; since 3.1 is stated over an algebraically closed field, say so here, or point to the base-change sentence of 3.1.

## C03 — The Summary lists the block-size statements as headline theorems, while Layer 3 and the scope section say they are not targets

The Summary's list "The headline theorems are these" has "*Block sizes.*" as its third item; 3.1 and 3.2 each open with "a consequence of Tau Ceti and not a target" and `Suggested.lean` proves both. A reader of the Summary expects work in Layer 3 that the layer then says is done. One clause in the Summary item ("both follow from Tau Ceti's bound for irreducible representations and are proved in `Suggested.lean`") would settle it.

## N01 — The page numbers into the two papers are positions in the arXiv PDF, not the numbers printed on its pages

The arXiv files carry the proceedings' page numbers at the foot: Cohn–Umans "p. 3, 4, 5" are printed pages 440, 441, 442 (CohnUmans2003 lines 306, 404, 488), and Cohn–Kleinberg–Szegedy–Umans "p. 2, 3" are 380, 381 (CKSU2005 lines 199, 295). The References say "pages of the arXiv PDF", so nothing is wrong; the printed numbers, or the theorem numbers alone, would serve a reader holding the proceedings.

## N02 — `Fin.divNat` and `Fin.modNat` are listed under Mathlib but are Batteries declarations

They are defined in `Batteries/Data/Fin/Basic.lean` (reached through Mathlib's imports). The *Needs:* lines of 2.1 and 2.2 and "From Mathlib" call them Mathlib's.

## N03 — The docstrings of `mmTensor` and `matMulExponent` say "to be replaced by that declaration"

This describes a future edit of the file (`Suggested.lean`, lines 130 and 139); "copied verbatim from AsymptoticSpectra 3.3" alone states the fact.

## Verified sound

Previous review's remarks at this head: C01 (form of Cohn–Umans Theorem 4.1) repaired: "in the form `|G|^(ω/α) ≤ ∑ dᵢ^ω` for the pseudo-exponent of the Remarks" (README line 342). C02 (`IsAlgClosed` not needed) repaired by the offered second option: "also holds over a field `F` that is not algebraically closed, by base change … that generality is not stated" (3.1). N01 repaired: the product law cites "Cohn–Umans, after Lemma 2.2, p. 4; Cohn–Kleinberg–Szegedy–Umans, Lemma 1.5, p. 3". N02 repaired: heading "The cube sum of the block sizes for the second construction". N03 repaired: "(main)" is gone.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `IsTPP`, right quotients | `S₃`: `S={1}`, `T={1,(2 3)}`, `U={(1 2),(1 2 3)}` | `(1 2 3)(1 2)⁻¹=(1 3)`, `Q(U)={1,(1 3)}`, holds; left quotient `(1 2)⁻¹(1 2 3)=(2 3)∈Q(T)`, fails | Check true | none |
| 1.1 `realizes_spec`, rotation, transposition | all `22³=10648` triples of subsets of `S₃` of size ≤ 2 | `6301` with the property; `(T,U,S)` and `(U,T,S)` have it in all `6301` | true | none |
| 1.1 counting and abelian clauses | trivial group; `C₂`: `{1},{g},{1,g}`; `S₃` sets of size ≤ 3 | `1<1` false, so `nmp>1` needed; `s⁻¹t=g∈Q(U)`; max `nmp=8`, `64<216`, `8>6` | true; route by translates correct | none |
| 1.1 `realizes_of_normal` | route by hand; empty sets; infinite `G` | mod `N`: `t'ᵢ=tᵢ`; then `s'₁s₁⁻¹s'₂s₂⁻¹s'₃s₃⁻¹=1` in `N` | true; agrees with Cohn–Umans Lemma 2.2 | none |
| 1.2 `fixCoord_isTPP` | `n=0,1,2,3`; control `(H₀,H₀,H₁)` | points `0,1,3,6`; orders `1,1,2,12`; property holds; control fails at `n=2,3` | true | none |
| 1.3 `cksuSet_isTPP` | `n=0,1,2,3,4`; `a=0` allowed at `n=2` | orders `0,2,128,1458,8192`; sizes `0,0,4,12,24`; property holds; control (sizes `8`) fails | true | none |
| 1.3 route, two `z` | `(1,1,0)`, `(1,0,1)`, `(0,1,1)` by hand | `x₀+y₁+x₂`, `y₀+x₁+x₂`, `x₀+x₁+y₂`; lone coordinates `a'₀`, `a'₂`, `a'₁` | route correct | none |
| 2.1 `groupTensor`, `mmTensor` | index reading; `[ab=c]` in `S₃` at `s=a,t=1,u=c` | `mmTensor`: `((i,j),(j,k),(k,i))`; `a·c=ac≠ca=u⁻¹s`, so `[ab=c]` gives `0` where `mmTensor` has `1` | Check true | none |
| 2.2 `restrictLE_mmTensor_groupTensor` (R01) | all 9666 triples with the property, nonempty subsets of `S₃` of size ≤ 3; `n=0` | `[s_i⁻¹t_j·t_j'⁻¹u_k·u_k'⁻¹s_i'=1]` equals `[j=j',k=k',i=i']`: 0 failures, rectangular included | true; narrower than source | R01 |
| 2.3 `groupTensor_equiv_sum` | `q=0`; `d i=0`; change of basis | `q=0` vacuous (`F[G]≠0`); zero block adds dimension `0`; `T_A=(Mᵀ,Mᵀ,M⁻¹)·T_B` rederived | true | none |
| 2.4 `rpow_le_sum_rpow` | `nmp=0`; `d i=0`; `S₃` `⟨2,2,2⟩`; `C₂` with a zero block | `0^(ω/3)=0`; `2^ω≤2+2^ω`; `r^k=r·(N^(k−1))^(log_N r)`; blocks `1,1,0`: sum `2=\|G\|` | true; Check wording (C02) | C02 |
| 3.1 `le_index_of_isMulCommutative` | `S₃`, `A=A₃`; `A=S₃`; `d i=0` | `2≤2`; `2≤1` false; `0≤index`; proof elaborates | true | none |
| 3.2 `sum_cube_lt` | `n=2,3,4,5`; `H≀C₂` class counts | `240≤256`; `2862≤2916`; `13824<16384`; `62500<64000`; `m(m+3)/2=44,405`; `2m=16,54` | true; proof elaborates | none |
| Remark of 3.2 | `n=5` | `40^ω≤2^(ω−1)·5⁶`; `20^ω≤7812.5<8000` | true | none |
| Transport to Tau Ceti's tensors (2.4, Conventions) | AsymptoticSpectra's definitions copied beside `TauCeti.CoordTensor` | `0`, `1`, `+`, `*`, `restrictLE`, `tensorRank` agree under `s ↦ ⟨s.dim, s.coeff⟩` by `rfl` (six `example`s elaborate) | claim true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1 | AsymptoticSpectra §3.3 | yes, on main | yes: `mmTensor`, `matMulExponent`, bodies identical to the copies | on its own `CoordTensor` |
| Conventions, 2.4 | AsymptoticSpectra §3.3 `matMulExponent_spec` | yes | yes: `2 ≤ ω ≤ Real.logb 2 7`, every field | |
| 2.4 | AsymptoticSpectra §3.1 `isStrassenPreorder_restrictLE` | yes | yes: `2 ≤ Fintype.card ι`, used at `Fin 3` | transported; `rfl` checked |
| Scope | RepresentationTheory/CharacterTheory §2.1 | yes, on main | named as not used | |

Downstream use: the Cohn–Umans bound (Summary, first headline), 6 clauses: field `F` → Mathlib; group `G` → Mathlib; presentation `e` → Mathlib `MonoidAlgebra`, `AlgEquiv`, `Matrix`; `Realizes G n m p` → 1.1; `ω` → AsymptoticSpectra §3.3 (copied) on `TauCeti.CoordTensor.tensorRank`; real powers → Mathlib `Real.rpow`. Stated as `rpow_le_sum_rpow`.
Downstream use: the embedding of Cohn–Umans, Theorem 2.3, 4 clauses: field → Mathlib; `Realizes G n m p` → 1.1; group tensor → 2.1; rectangular `⟨n, m, p⟩` → no provider here, BilinearComplexityAndBorderRank 1.1 `mmRect` on main (R01).
Downstream use: `ω < 3` from groups (remark of 3.2), 4 clauses: `cksuGroup 5` and its sets → 1.3; a presentation → `TauCeti.exists_algEquiv_pi_matrix`; block sizes → 3.2; the bound → 2.4. Kept as a remark, with the stated reason that it is weaker than `ω ≤ log₂ 7`.

- Source locators checked against the text: 19 (10 into Cohn–Umans, 9 into Cohn–Kleinberg–Szegedy–Umans), all correct in number and content; 10 into Bläser not read.
- Library declarations opened at the pins: 12 Tau Ceti (the contracts' names with the stated instance hypotheses, `TauCeti.IsStrassenPreorder` with `AntisymmRel` fields and no instance for `restrictLE`, `productOneTriples` with `z * y * x = 1`) and 13 Mathlib names by `#check`; no matrix multiplication tensor, exponent or triple product property in either library.
- Cross-roadmap citations resolved: AsymptoticSpectra §3.1, §3.3 on main; RepresentationTheory/CharacterTheory §2.1 on main.
- Dependency check: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 7 `sorry` warnings, nothing else; no `set_option`, no sorry'd data; the 19 elaborated signatures compared with the README statements, all agree.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `decide`, `aesop`) on a copy: none of the seven sorried theorems closes.
- Automatic checks: all passed at this head; no change outside the roadmap folder.
- Headline theorems (2.4, 2.2, 2.3, 1.2, 1.3, with 1.1; 3.1, 3.2 proved): all stated; 2.2 in the square form only (R01).

Overlap check: read BilinearComplexityAndBorderRank, AsymptoticSpectra, LowRankRandomizedAndTensorApproximation; BilinearComplexityAndBorderRank owns the rectangular tensor `mmRect`, the product law and (inside its 2.4) the square lower bound, which this roadmap leaves out (R01) or proves again in a route (C01); AsymptoticSpectra owns `mmTensor`, `ω` and the Strassen preorder, cited; the triple product property, group tensors and the Cohn–Umans bound have no other owner on main or at the open heads (BilinearComplexityAndBorderRank lists the group-theoretic approach as not treated).

Source independence: 12 passages compared with 2 sources (CohnUmans2003, CKSU2005), none shared beyond phrases the mathematics forces; largest share CohnUmans2003 and Bläser, 10 of 29 locators each; contents compared with CohnUmans2003: independent (Layer 1 draws on its §2, §3 and on CKSU2005 §2, Layer 2 on its §2 and §4, Layer 3 on CKSU2005 §1.1 and §2); Bläser's text and table of contents could not be read.

Research link: Layers 1–2 are the framework and bound of Cohn–Umans (2003, Theorems 2.3 and 4.1); 1.3 and Layer 3 are the first group giving `ω < 3`, from Cohn–Kleinberg–Szegedy–Umans (2005, §2), whose later sections (simultaneous triple product property, `ω < 2.41`) build on it. Rests on the two papers as read.

## Not verifiable

- The ten locators into Bläser, *Fast matrix multiplication* (Definition 10.1, Lemmas 10.2 and 10.5, Theorems 10.3 and 10.7, Examples 10.6 and 10.10): the sources service found no copy on a host it can classify (it tried the DOI's landing page at the journal). Every statement they support also has a locator into the two papers read.
- The scope section's sentence about the preprint *The matrix multiplication exponent is nine fourths* and its repository: not opened; the roadmap states none of its results.

## Source issues

- **Error** in CohnUmans2003 at the proof of Lemma 3.1, printed page 441: the source says the image of `(x, y) ↦ x⁻¹y` on `S₁ × S₂` meets `Q(S₃)` only in the identity; it should be that the translates `x⁻¹ q y`, for a fixed `q ≠ 1` in `Q(S₃)`, avoid that image (in `C₂ = {1, g}` with `S₁ = {1}`, `S₂ = {g}`, `S₃ = C₂` the image is `{g} ⊆ Q(S₃)`); affects the proof.

## For the human reviewers

- **Not tested.** Bläser's survey carries 10 of the 29 source locators (tied with Cohn–Umans for the largest share); its text and table of contents were not read, so wording and arrangement were not compared with it.
- **Licence.** The scope section (README lines 547–550) names an unpublished 2026 preprint and its public repository as recalling this background and says nothing rests on it; neither was opened.
