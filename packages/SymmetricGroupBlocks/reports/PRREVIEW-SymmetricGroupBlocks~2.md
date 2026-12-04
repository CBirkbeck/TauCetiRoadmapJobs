# Review of SymmetricGroupBlocks (pull request #3512 at 7abd935)

**Verdict:** accepted

**Summary.** Accepted: no finding. The whole roadmap was reviewed again, not only the changed passages: every Check and proof sketch was recomputed (abacus and residue counts, the `𝔖₃` and `𝔖₄` matrices and label dictionaries, the new characteristic-three Check of §1.2, the cell-module comparison against the supplier's cell order, the wreath-product Brauer computation, the ladder lemmas and the regularization argument) and agrees with the stated theorems; `Suggested.lean` elaborates at the pins with `sorry` as its only warning and no sorried statement closes in one tactic. The previous review's three small corrections are repaired, one of them partly. There are three small corrections and two format notes, none blocking. Both James books, James's 1976 paper and four other texts could not be read, so their locators are unverified; that and two licence questions are left to the human reviewers.

## C01 — One of the two consumer roadmaps named in the Summary and in the scope exists only on a personal fork

A reader who looks for `SymmetricGroupBranchingAndEquivalences` (Summary, line 19; Scope and ownership, lines 565–571) finds no roadmap of that name on main and none among the open roadmap pull requests; the only pointer is a link to a commit of a personal fork. The scope sentence hands it "categorical branching, the Mullineux involution, the graded Hecke/KLR comparison and the Scopes and RoCK equivalences", and §1.5 says the Mullineux combinatorics "is not part of this roadmap", so at present those subjects have no owner a reader can open. `ModularSchurWeyl`, the other consumer, is an open roadmap pull request and its text agrees with what is said of it here (it takes §§1.1–1.5 and sends `∇(λ)`, `Δ(λ)`, `L(λ)` to `S^λ`, `S_λ`, `D_λ`).

Say that the branching roadmap is planned and outside this roadmap, and what it will take from here; cite both consumers by name and drop the two fork links, which name a commit outside the project.

## C02 — `Nat.Partition.Dominates` is listed under "From Mathlib", but at the pins it is a Tau Ceti declaration

The Mathlib supplier paragraph (lines 583–587) describes `Nat.Partition.Dominates μ λ` and links a file of a Mathlib branch under the text "Dominance relation in mathlib4#42725". The pinned Mathlib has no such declaration (nothing named `Dominates` under `Mathlib/Combinatorics/Enumerative/Partition/`); it is declared in `TauCeti/Combinatorics/Enumerative/Partition/Dominance.lean`, which `Suggested.lean` imports. An implementer who looks in Mathlib finds nothing. The convention stated is right: `Dominates μ ν` there says each partial sum of `ν` is at most that of `μ`, which is how §1.4 and the Lean statements use it.

Move the sentence to the Tau Ceti paragraph (the one headed "From SchurWeyl and the symmetric-group library"), and drop the link to the Mathlib branch and its pull-request number.

## C03 — The cellular composition-factor bound used in §1.5 has no supplier, only a literature citation

§1.5 (lines 320–322) says "Apply the cellular composition-factor bound (Graham–Lehrer, Proposition 3.6)", and the TypeAHeckeAlgebras contract repeats it. No roadmap states this bound: TemperleyLieb Layer 5, which owns the general theory of cellular algebras over a field, states the classification of simples and the semisimplicity criterion only, TypeAHeckeAlgebras §§1.2 and 1.4 consume exactly those, and the pinned cellular library (`TauCeti/Algebra/Cellular/`) has no statement on composition multiplicities. So the identification of the cell-form quotients with the `D_λ` rests on a step nobody is asked to prove. The mathematics is sound and short: the span of the cells at or below `μ` is an ideal acting nontrivially on `L_μ`, and it acts by zero on the cell module of `λ` unless `λ` is at or below `μ`; with the supplier's order (strictly dominating shapes are lower) this is `[C_λ : L_μ] ≠ 0 → μ ⊴ λ`, as written. The `(2,1)`, `p = 3` Check agrees (factors `L_((2,1))` trivial and `L_((1,1,1))` sign).

Change "Apply" to "Prove, for a cellular algebra over a field," so that the bound is a target of §1.5, with the citation as its locator.

## N01 — The module docstring does not say that its four headlines are unstated

The docstring of `Suggested.lean` lists the Cartan identity, the cell-module comparison, the Brauer image identity and the defect-group formula as "specified in prose" and names the supplier sections they use. One clause would make it plain that they are not stated because their carriers (the Brauer projection and `IsDefectGroup` of ModularCharactersAndBlocks §§6.1–6.2, Murphy's cellular basis of the Hecke algebra) are not declarations of the pinned Tau Ceti; none of the three was found there.

## N02 — Most Lean names are still absent from the README

The README now names `exists_linearEquiv_dual_transpose`, `decompositionNumber`, `IsCoreBlock` and `IsRegularization`; the other theorems (for example `existsUnique_simple_label` in §1.3, `existsUnique_coreBlock` in §2.2, `brauerProjection_ne_zero_iff` in §2.3) are matched to their prose only through the section numbers in their docstrings.

## Verified sound

Previous review (head ab2bee9), finding by finding: it had no finding. Its small corrections: C01 (unnamed consumer roadmaps) partly repaired: "SymmetricGroupBranchingAndEquivalences takes the labelled modules …" and "ModularSchurWeyl identifies …" now name them, one of which exists nowhere in the project (C01 above). C02 (relation to SchurWeyl §4.2) repaired: "Over a characteristic-zero field, tensoring by `sgn` and using the tabloid-form self-duality of `S^{λ′}` gives `S^λ ⊗ sgn ≅ S^{λ′}`", with the negative-control Check added to §1.2. C03 (unstated headlines) repaired: the docstring lists the four (N01 above). N01 (imports) repaired. N02 (docstrings, names) repaired in part (N02 above). N03: "followed" is now "adapts"; the Mathlib link is changed but still points outside the pins (C02 above). Its question on James's route for Theorem 8.15 was answered by a rewritten paragraph citing Theorem 6.7 and Lemma 8.14, which could not be read.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 0 beta numbers, core, quotient | `(4,1)`, `p=r=3`; `p=2`: `(3)`, `(1³)`, `(2,1)` | positions `6,2,0`; packed `3,2,0` gives `(1,1)`; quotient `((1),∅,∅)`; cores `(1)`, `(1)`, `(2,1)` | agrees | none |
| Layer 0 `a_i − r/p = c(i) − c(i+1)`; `residueCount_eq_iff_common_core` | add a box of residue `i`, `p ∣ r` | bead `β → β+1`, content `≡ β+1`; runner `i` up, `i−1` down; both sides change by `±1` | true | none |
| `existsUnique_core`, `RemovesHook`, `IsCoreOf` | `IsRimHook` at the pin | fields `le`, `ne` exclude the empty hook; card equation gives `p` cells | intended object | none |
| 1.1 line `R e_t`; Check `(3,1)` over `𝔽₂` | `C_t = ⟨(1 4)⟩` | `|C_t| v_t = ⟨v,e_t⟩`; invariants: dim 3 in `M`, `{(a,b,b,a)}` dim 2 in `S` | Check true | none |
| 1.1 `exists_standardPolytabloidBasis` | empty shape; library | one tableau, one polytabloid; pinned basis is over `ℚ` only | true; no duplicate | none |
| 1.2 duality; `exists_linearEquiv_dual_transpose` | kernel of `Θ_λ` by adjointness; `p=3`, `(2,1)` | `Θx=0 ⇔ x ⊥ S^{λ′}`; restriction to dual onto since leading coefficients are 1 | true | none |
| 1.2 new Check, `W = S^((2,1))`, `p=3` | `−1`-eigenspaces of `(12)`, `(23)` | `k(1,−1,0)`, `k(0,1,−1)`, intersection 0; `W⊗sgn`: socle sign; `W*`: socle sign | Check true | none |
| 1.2 `p` equal rows force `D^λ=0` | row rotation on common tabloids | free, orbits of size `p`; both signs times `sgn(p-cycle)^(λ_i)` | true | none |
| 1.3 labels; `nontrivial_quotient_iff`, `irreducible_quotient`, `existsUnique_simple_label` | `n=0`; `(1,1)`, `p=2`; Glaisher at pin | `S^∅=k`; self-pairing `2≡0`; `#restricted(¬ m ∣ ·) = #countRestricted n m` | true | none |
| 1.4 `decompositionNumber_self`, `dominates_of_…`; `C=DᵀD` | `𝔖₃`, `p=2,3` | `diag(2,1)`; `[[2,1],[1,2]]`; pinned `cartanMatrix i j = [P j : S i]` | agrees | none |
| 1.5 `existsUnique_irreducible_subrepresentation`, `exists_injective_signTwisted_map` | `n=3,4`, `p=3`; `(1,1)`, `p=2` | `D_((2,1))=D^((3))`; `n=4`: `(3,1),(4),(2,1,1),(2,2)`; `[S^λ:D_ν]=d_(λ′,ν′)`: `d_((2,1),(3))=1` | agrees | none |
| 1.5 cell module is `S_λ`; cell-form quotients | kernel under `b_t`; order in TypeAHeckeAlgebras §1.2; `(2,1)`, `(3)` at `p=3` | `b_t a x_ν = a b_(a⁻¹t) x_ν = 0`; `[C_λ:L_μ]≠0 → μ ⊴ λ`; `x_(3)² = 6x_(3) = 0` | agrees | C03 |
| 2.1 `∏(T+X_j)=Σ T^cyc σ`; `∏_(|c|<n)(X_j−c)=0` | insertion of last letter; rational eigenvalues | new cycle `T`, else `X_n`; contents lie in `(−n,n)` | true; ryba2021 line 630 | none |
| 2.2 `IsCoreBlock`, `existsUnique_coreBlock` | inadmissible `κ`; `n=0` | `e` kills every `D^μ`, so `e=0`, excluded by `ne_zero`; `e=1` | true | none |
| 2.3 `Br_Q(e_κ(Ω))=e_κ(F)`; `brauerProjection_ne_zero_iff` | `l`-cycle in `C_p≀𝔖_s`; `Q=1` | `p^(l−1)(T^p+(p−1)T)`: `T^p−T` at `l=1`, `0` else; `Q=1`: `e≠0 ⇔ |κ|≤n` | true; chuangrouquier2008 line 1583 | N01 |
| 2.3 defect groups | `𝔖₃` `p=2,3`; `𝔖₄` `p=2`; `n=0` | transposition; `M₂`; `A₃`; `8=2^(v₂(4!))`; trivial | Checks true | N01 |
| 2.4 `ladderCount`, `IsRegularization`, `existsUnique_isRegularization` | `p=3`: `(1³)`, `(2,1⁶)`; `p=2`: `(2,2)`, `(3,1)` | `(2,1)`; `(4,3,1)`; `(2,2)` misses `(1,3)`; Lean `a+1+(p−1)b` = prose `r+(p−1)(c−1)` | agrees | none |
| 2.4 ladder lemmas | first-row and lower-row steps | ladder `≤ m+p−2` and `≡ m (mod p)` gives `≤ m`; truncations are diagrams | true | none |
| 2.4 `decompositionNumber_of_isRegularization`, `dominates_of_isRegularization_…` | `p=3`, `μ=(2,1)`; `p=2`, `(2,1)` | sequence `(0,2,1)`: tableaux `0,1,1` for `(3),(2,1),(1³)` = column of `D`; `(0,1,1)`: `1·2!=2` | agrees | none |
| Scope: char-zero form and SchurWeyl | compose duality with self-duality | `S^λ⊗sgn ≅ (S^{λ′})* ≅ S^{λ′}`; SchurWeyl §§4.2, 4.3 exist on main | true | none |
| One-tactic probe | 16 sorried theorems with `rfl`, `simp`, `infer_instance`, `decide` | 16 of 16 fail | no padding | none |

Downstream use: James's regularization theorem, 5 clauses: `S^λ` over `k` → pinned `TauCeti.spechtModule`; `D^μ` → `formRadical` and its quotient (§1.2); multiplicity → pinned `TauCeti.jordanHolderMultiplicity` via `decompositionNumber`; `λʳᵉᵍ` → `IsRegularization` (§2.4); dominance → pinned `Nat.Partition.Dominates`.
Downstream use: the lower labels consumed by ModularSchurWeyl, 4 clauses: restricted `λ` → transposed shape of a member of `Nat.Partition.countRestricted`; `D_λ = soc S^λ` → `existsUnique_irreducible_subrepresentation`; `D_λ ≅ D^{λ′} ⊗ sgn` → `exists_injective_signTwisted_map` with pinned `TauCeti.signLinearCharacter`; exhaustion → §1.5 with `existsUnique_simple_label`.
Downstream use: blocks and defect groups, 4 clauses: `e_κ(n)` → `IsCoreBlock`, `existsUnique_coreBlock`; core → `IsCoreOf`; Brauer image → coefficients on `Subgroup.centralizer` (`brauerProjection_ne_zero_iff`); defect group → ModularCharactersAndBlocks §6.2 `IsDefectGroup` (on main, not at the pin).

- Source locators checked against the text: 10 (ryba2021 Proposition 3.11 at line 630 and Theorem 3.15 at line 731; wildon2010 Theorems 3.3 and 3.4 at lines 276 and 290, §6 at line 409; chuangrouquier2008 §7.1 and Theorem 7.8 at lines 1474 and 1583; kmr2012 introduction at line 105 and Theorem 7.25 at line 1742; broue1986 (2.2) and (2.4) at lines 291 and 303, printed page 166).
- Library declarations opened at the pin: 20, among them `Nat.Partition.countRestricted` (Mathlib, Partition/Basic.lean), `Nat.Partition.card_restricted_eq_card_countRestricted` (Mathlib, Partition/Glaisher.lean), `Subrepresentation.quotient`, `Representation.IsIrreducible` (Mathlib), `Nat.Partition.Dominates`, `YoungDiagram.IsRimHook`, `YoungDiagram.cellContent`, `YoungDiagram.betaNumber`, `TauCeti.spechtModule`, `TauCeti.spechtModuleStandardBasis` (over `ℚ`), `TauCeti.spechtSubrepresentation_le_or_le_orthogonal` (over `ℚ`), `TauCeti.jordanHolderMultiplicity`, `TauCeti.cartanMatrix_apply`, `TauCeti.IsPrimitiveIdempotent`, `TauCeti.TypeAHeckeAlgebra.groupAlgebraEquiv` (Tau Ceti).
- Cross-roadmap citations resolved on main: 21 (SchurWeyl Layers 0–5, §§4.2, 4.3, 7.3; ModularCharactersAndBlocks §§0.2, 1.2, 1.3, 2.2, 2.4, 3.1, 4.2, 6.1, 6.2, 8.1; ModularCharactersAndBlocksPartII §6.1; GrothendieckEulerForms Layers 2 and 4; TypeAHeckeAlgebras §§1.1, 1.2, 1.4, 1.6). ModularSchurWeyl read at its open head.
- Dependency check: `depcheck: 22 roadmaps, 98 edges, 0 problem(s)`; no UPWARD or CYCLE line. All five supplier roadmaps are on main.
- Elaboration: `Suggested.lean` elaborates at the pins; 16 `sorry` warnings and nothing else. Elaborated types compared with the README statements for all 25 declarations: `decompositionNumber` does not carry the primality and characteristic instances and `IsRegularization` not the primality instance; neither definition needs them and every theorem about them carries them. Nothing changed.
- Automatic checks: all passed on this head. No change outside the roadmap folder. The pull request's title and description agree with the head.

Overlap check: read ModularSchurWeyl, SchurWeyl, KLRAlgebras, TypeAHeckeAlgebras; ModularSchurWeyl consumes §§1.1–1.5 and owns the Schur functor; the sign–transpose isomorphism in characteristic zero is SchurWeyl §4.2's and the dual form over a commutative ring is this roadmap's, as the scope now says; the cell modules are TypeAHeckeAlgebras §1.2's and their identification with `S_λ` is this roadmap's; nothing has two owners. Ownership was searched on main and at the open heads by object (Nakayama's theorem, cores and abaci, regularization, Mullineux, Jucys–Murphy elements).

Source independence: 7 passages compared with 5 sources (ryba2021 lines 630–640 and 733–736, wildon2010 lines 267–279 and 290–291, chuangrouquier2008 lines 1575–1587, kmr2012 lines 105–107, broue1986 lines 303–310), none shared beyond standard names and formulas; largest share jameskerber1981, 7 of about 33 locators; contents not compared, the text and its table of contents could not be read. By the README's own reference list, §§1.1–1.4 draw on james1978 §§7–8, then 4 and 8, then 17 and 10–11, then 12, which is not that book's order.

Research link: §2.3's fixed-letter Brauer formula is the Puig–Marichal theorem that Chuang–Rouquier (2008) use in proving Broué's abelian defect group conjecture for symmetric groups; the two labellings are those of Kleshchev–Nakano (2001) and Kleshchev–Mathas–Ram (2012). Rests on chuangrouquier2008 lines 1574–1593, kmr2012 lines 105–107 and the README's Conventions.

## Not verifiable

- james1978 (LNM 682; §§4, 7–8, 10–12, 17, Lemma 4.6, Theorem 6.7, Lemma 8.14 on p. 32, Theorem 8.15 on p. 33, and the new paragraph of §1.2 on James's route): publisher paywall.
- james1976 (Theorem A, p. 47): publisher paywall.
- jameskerber1981 (§2.7, 6.2.39, 6.2.45, 6.3.45–6.3.59, and the two chapter links added at this head): no legal copy.
- murphy1983: publisher paywall; its Theorem 1.9 was read only as restated at ryba2021 line 630.
- grahamlehrer1996 (Proposition 3.6): publisher paywall; the bound itself was rederived (C03).
- Kleshchev–Nakano 2001 ((2.1.1)) and Hemmer–Nakano 2004 (§2.2, p. 625): not in the sources cache.
- Puig 1987: known only from the citation at chuangrouquier2008 line 2109.
- chuangrouquier2008 and kmr2012 were read as arXiv versions (v2 and v1); agreement of "Theorem 7.8" and "Theorem 7.25" with the published numbering was not checked.
- The description's sentence on an independent recomputation of James's appendix matrices through degree six: nothing in the folder records it.

## Source issues

- **Misprint** in broue1986 at (2.1), p. 166: the source says the formula is named after "Murnagham" and Nakayama; it should be Murnaghan; affects nothing.

## For the human reviewers

- **Not tested.** jameskerber1981 has the largest share of locators (7 of about 33) and james1978 underlies all of Layer 1; neither text nor table of contents was readable, so wording and arrangement were not compared against them.
- **Licence.** `TauCetiRoadmap/SymmetricGroupBlocks/README.md` lines 649–656 name three external formalisations (categorification-lean, SymmetricGroupRep, ZeroFree) and say to coordinate before integrating code; their licences and any relation to `Suggested.lean` were not examined.
- **Licence.** The same README, lines 571–572, links two roadmap drafts at a commit of the author's personal fork; one of them is not a pull request in the project (C01).
