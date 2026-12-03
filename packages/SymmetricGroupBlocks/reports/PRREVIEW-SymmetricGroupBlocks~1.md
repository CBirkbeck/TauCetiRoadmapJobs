# Review of SymmetricGroupBlocks (pull request #3512 at ab2bee9)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every Check, worked example and proof sketch was recomputed (abacus and residue counts, the `𝔖₃` and `𝔖₄` matrices and label dictionaries, the wreath-product Brauer computation, the ladder lemmas and the regularization argument) and each agrees with the stated theorems; `Suggested.lean` elaborates at the pins with `sorry` as its only warning, and no sorried statement closes with one tactic. There are three small corrections and three format notes, none blocking. Seven of the cited texts could not be read legally (among them both James books and James's 1976 paper), so their locators are unverified; that and a licence question on three external formalisations are left to the human reviewers.

## C01 — The scope hands work to two consumer roadmaps that have no name and exist nowhere

A reader who wants to know where residue branching, Scopes and RoCK equivalences, or the Schur-functor comparison are planned cannot find them: "The branching and block-equivalence roadmap" and "The modular Schur–Weyl roadmap" (Scope and ownership, lines 539–545; also the Summary, lines 19–20) match no roadmap on main and no open roadmap pull request. The only roadmap on main that mentions RoCK blocks is KLRAlgebras, whose scope section lists them among what it does not specify.

Either name the roadmaps, or say that these are subjects for roadmaps not yet written which will cite this one for the labelled modules, the `X_j` and the block idempotents.

## C02 — The scope does not say how the transpose duality of §1.2 differs from the sign–transpose isomorphism SchurWeyl owns

SchurWeyl §4.2 owns `S^μ ⊗ sgn ≅ S^(μᵗ)` over `ℚ` and fields of characteristic zero, citing the same James, Theorem 8.15, and its scope lists the sign-transpose intertwiner and Specht self-duality as its own. §1.2 here states `S^λ_R ≅ Hom_R(S^{λ′}_R, R) ⊗ sgn` over every commutative ring. A reader comparing the two sees two owners of "James 8.15" and no sentence relating them. They are different statements: the SchurWeyl form is false in characteristic `p`. For `p = 3`, `λ = (2,1)`, the README's own §1.4 data give `S^((2,1))` socle trivial and head sign, so `S^((2,1)) ⊗ sgn` has socle sign and is not `S^((2,1))`.

Add one clause to Scope and ownership: this roadmap keeps the dual form over a commutative ring, which composed with characteristic-zero self-duality recovers SchurWeyl §4.2. The `(2,1)`, `p = 3` instance would serve as a negative-control Check in §1.2.

## C03 — The Lean file does not say which headline theorems it leaves unstated

The Summary's headline on defect groups ("the defect groups are the conjugates of a Sylow `p`-subgroup of `𝔖_(pw)`") has no Lean statement, and the module docstring does not say why. §2.3 phrases it through the supplier's `IsDefectGroup`; the pinned Tau Ceti has no declaration of that name (searched the whole library at the pin), so it is not statable in the README's terms. Likewise absent and unmentioned: the Brauer image identity `Br_Q(e_κ(Ω)) = e_κ(F)` (only its nonvanishing corollary is stated), the Cartan identity `C = DᵀD` of §1.4, and the cell-module comparison of §1.5.

Add to the module docstring one sentence per headline that is not stated and the carrier it lacks.

## N01 — Imports
`Suggested.lean` opens with `module` and `public import` of three `Mathlib.<submodule>` files; the house form is the single line `import Mathlib` followed by the six `TauCeti.*` modules.

## N02 — Docstrings and names
Nine sorried theorems have no docstring (the core, residue, simple-label, unitriangularity, regularization-uniqueness and core-block statements), there are no layer section comments, and the README never mentions a Lean name, so a prose statement is matched to its formal one only by guessing.

## N03 — Two sentences that are not timeless or disagree
The Mathlib supplier paragraph (line 560) links an open Mathlib pull request. The reference list says the James–Kerber proof is "followed in §2.4" (line 645), while §2.4 says its argument is the restriction-side form of that proof; "adapted" would agree with §2.4.

## Questions for the author

- §1.2 says James proves Theorem 8.15 "by reduction from `ℚ`". Is that his route? The text is behind a paywall and was not read.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 0 beta numbers, core, ordered quotient | `(4,1)`, `p=3`, `r=3` and `r=6` | positions `6,2,0`; core `(1,1)`; quotient `((1),∅,∅)`; `r=6`: `{9,5,3,2,1,0}`, same quotient; `5=2+3·1` | agrees | none |
| Layer 0 `a_i − r/p = c(i) − c(i+1)` | `(4,1)`, `p=r=3`; add-a-box step incl. `p=2` | `a=(2,0,1)`, `c=(2,1,2)`; both sides `(1,−1,0)`; step changes both sides by `±1` | agrees | none |
| Layer 0 `c_λ=c_μ ↔` same core; `residueCount_eq_iff_common_core` | `p=2`: `(3)`, `(1,1,1)`, `(2,1)` | cores `(1)`, `(1)`, `(2,1)`; residue counts `(c₀,c₁)` = `(2,1)`, `(2,1)`, `(1,2)` | agrees | none |
| `existsUnique_core`, `RemovesHook`, `IsCoreOf` | `IsRimHook` at pin: nonempty, `ν ≤ μ` | empty hook excluded by `ne`; `p` cells by card equation | intended object | none |
| 1.1 sign-isotypic line | `(3,1)` over `𝔽₂`, `C_t=⟨(1 4)⟩` | invariants: dim 3 in `M^λ`; in sum-zero `S^λ` (dim 3): `{(a,b,b,a)}`, dim 2 | Check true | none |
| 1.1 `b_t v = ⟨v,e_t⟩ e_t`; `exists_standardPolytabloidBasis` | tabloid `{ct}` and a non-column tabloid; zero ring | `sgn(c)e_t` both sides; `0=0`; library has basis over `ℚ` only | true; no duplicate | none |
| 1.2 adjointness, kernel of `Θ_λ`, duality; `exists_linearEquiv_dual_transpose` | sign bookkeeping; `p=3`, `(2,1)` | `ε_t sgn(c)=ε_{ct}=ε_{ρs}=ε_s sgn(ρ)`; `Θ(gx)=sgn(g)gΘ(x)`; dual not removable in char 3 | true | C02 |
| 1.2 `p` equal rows force `D^λ=0` | row rotation on common tabloids | both column signs multiplied by `sgn(p-cycle)^m`; action free, orbits of size `p` | true | none |
| 1.3 simple labels; `nontrivial_quotient_iff`, `irreducible_quotient`, `existsUnique_simple_label` | `n=0`; `(1,1)` at `p=2`; Glaisher at pin | `S^∅=k` nonzero; self-pairing `2≡0`; `card_restricted_eq_card_countRestricted` matches the count used | true | none |
| 1.4 unitriangularity, `C=DᵀD`; `decompositionNumber_self`, `dominates_of_…` | `𝔖₃`, `p=2,3` | `DᵀD=diag(2,1)`; `[[2,1],[1,2]]`; `D^((2,1))`=sign at `p=3`; library entry `[P j:S i]` = row simple | agrees | none |
| 1.5 socle and labels; `existsUnique_irreducible_subrepresentation`, `exists_injective_signTwisted_map` | `n=3,4` at `p=3`; `p=2`, `(1,1)` | `D_((2,1))=D^((3))`, `D_((1,1,1))=D^((2,1))`; `n=4`: `(3,1),(4),(2,1,1),(2,2)` recomputed | agrees | none |
| 1.5 cell module is `S_λ`; restricted labels | cell order in TypeAHeckeAlgebras §1.2; `(2,1)`, `p=3` | dominating cells are lower there; cell = perm module mod constants: socle sign, head trivial | agrees | none |
| 2.1 `∏(T+X_j)=Σ T^cyc σ`; class-sum triangularity; content action | `l`-cycle about largest letter; transposition sum on `e_t` | unique star factorisation; coefficient of `{t}`: `+1` row, `−1` column, `0` otherwise | true; matches ryba2021 line 630 | none |
| 2.2 Nakayama; `IsCoreBlock`, `existsUnique_coreBlock` | wrong-size or non-core `κ`; `𝔖₄`, `p=2` | then `e` kills all simples, so `e=0`, excluded by `ne_zero`; one block, weight 2 | true | none |
| 2.3 `Br_Q(e_κ(Ω))=e_κ(F)`; `brauerProjection_ne_zero_iff` | `l`-cycle in `C_p≀𝔖_s`; `Q=1` | `p^(l−1)(T^p+(p−1)T)`: `T^p−T` at `l=1`, `0` for `l>1`; `Q=1`: `e≠0 ↔ |κ|≤n` | true; chuangrouquier2008 line 1583 | C03 |
| 2.3 defect groups | `𝔖₃` `p=2,3`; `𝔖₄` `p=2`; `n=0` | transposition; `M₂`; `A₃`; order `8=2^(v₂(4!))`; trivial | Checks true | C03 |
| 2.4 ladders; `ladderCount`, `IsRegularization`, `existsUnique_isRegularization` | `p=3`: `(1,1,1)`, `(2,1⁶)`; `p=2`: `(2,2)` | `(2,1)`; `(4,3,1)`; `(2,2)` misses `(1,3)` on ladder 3; residue `c−r ≡ 1−m` | agrees | none |
| 2.4 `c(λ,λʳᵉᵍ)=1`, chain bound | first-row step | ladder `≤ m+p−2` and `≡ m (mod p)` gives `≤ m` | true | none |
| 2.4 James's theorem; `decompositionNumber_of_isRegularization`, `dominates_of_isRegularization_…` | `p=3`, `μ=(2,1)`; `p=2`, `(2,1)` | sequence `(0,2,1)`: tableaux `0,1,1` for `(3),(2,1),(1³)` = column of `D`; `p=2`: `1·2!=2` | agrees | none |
| One-tactic probe | all 16 sorried theorems with `rfl`, `simp`, `infer_instance`, `decide` | 16 of 16 fail | no padding | none |

- Source locators checked against the text: 10 (ryba2021 Proposition 3.11 and Theorem 3.15; wildon2010 Theorems 3.3, 3.4 and §6; chuangrouquier2008 §7.1 and Theorem 7.8; kmr2012 introduction and Theorem 7.25; broue1986 (2.2) and (2.4) on p. 166).
- Library declarations opened at the pin: 23, among them `Nat.Partition.countRestricted` (Partition/Basic.lean:209), `Nat.Partition.Dominates` (Partition/Dominance.lean:70), `YoungDiagram.IsRimHook` (Young/RimHook.lean:111), `betaNumber` (Young/BetaNumbers.lean:67), `spechtModule` (Specht/Module.lean:383), `spechtModuleStandardBasis` (Specht/StandardBasis.lean:362, over `ℚ`), `jordanHolderMultiplicity` (CompositionSeries/Multiplicity.lean:217), `cartanMatrix_apply` (GrothendieckGroup/CartanMatrix.lean:148), `IsPrimitiveIdempotent` (Idempotents/Primitive/Basic.lean:89).
- Cross-roadmap citations resolved on main: 19 (SchurWeyl Layers 0–5 and §7.3; ModularCharactersAndBlocks §§0.2, 1.2, 1.3, 2.2, 2.4, 3.1, 4.2, 6.1, 6.2, 8.1; ModularCharactersAndBlocksPartII §6.1; GrothendieckEulerForms Layers 2 and 4; TypeAHeckeAlgebras §§1.2, 1.4, 1.6).
- Dependency check: `depcheck: 34 roadmaps, 259 edges, 0 problem(s)`; no UPWARD or CYCLE line. All five supplier roadmaps are on main.
- Elaboration: `Suggested.lean` elaborates at the pins; 16 `sorry` warnings and nothing else. Elaborated types compared with the README statements; `decompositionNumber` and `IsRegularization` do not carry the primality and characteristic instances, and neither needs them.
- Automatic checks: three hits, all on the import lines (N01). No change outside the roadmap folder.

Overlap check: read SchurWeyl, TypeAHeckeAlgebras, KLRAlgebras; the sign–transpose comparison is shared with SchurWeyl §4.2 in its characteristic-zero form, owner SchurWeyl, and this roadmap owns the dual form over a commutative ring (C02); nothing else shared. Ownership was searched on main and at the open heads available.

Source independence: 8 passages compared with 5 sources, none shared beyond standard names and formulas; largest share jameskerber1981, 7 of about 29 locators; contents not compared, the text and its table of contents could not be read.

Research link: §2.3's fixed-letter Brauer formula is the Puig–Marichal theorem that Chuang–Rouquier (2008) use toward Broué's abelian defect group conjecture for symmetric groups; the label conventions are those of Kleshchev–Mathas–Ram (2012). Rests on chuangrouquier2008 lines 1574–1593, kmr2012 lines 105–108 and the README's Conventions.

## Not verifiable

- james1978 (LNM 682; §§4, 7–8, 10–12, 17, Lemma 4.6, Theorem 8.15): publisher paywall.
- james1976 (Theorem A, p. 47): publisher paywall.
- jameskerber1981 (§2.7, 6.2.39, 6.2.45, 6.3.45–6.3.59): no legal copy found.
- murphy1983: publisher paywall; its Theorem 1.9 was read only as restated at ryba2021 line 630.
- grahamlehrer1996 (Proposition 3.6): publisher paywall.
- kleshchevnakano2001 ((2.1.1)) and hemmernakano2004 (§2.2, p. 625): the publishers' pages could not be read through the sources service.
- Puig 1987: not searched beyond the citation at chuangrouquier2008 line 2109.
- chuangrouquier2008 and kmr2012 were read as arXiv versions (v2 and v1); agreement of the numbering "Theorem 7.8" and "Theorem 7.25" with the published versions was not checked.
- The description's sentence on an independent recomputation of James's appendix matrices through degree six: nothing in the folder records it.

## Source issues

- **Misprint** in broue1986 at (2.1), p. 166: the source says the formula is named after "Murnagham" and Nakayama; it should be Murnaghan; affects nothing.

## For the human reviewers

- **Not tested.** jameskerber1981 has the largest share of locators (7 of about 29) and james1978 underlies all of Layer 1; neither text nor table of contents was readable, so wording and arrangement were not compared against them.
- **Licence.** README lines 620–629 name three external formalisations (categorification-lean, SymmetricGroupRep, ZeroFree) and say to coordinate before integrating code; their licences and any relation to `Suggested.lean` were not examined.
- **Licence.** kleshchevnakano2001 is on the journal's own site, a host the sources service does not classify; whether it counts as an open archive is undecided.
