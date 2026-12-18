# Review of ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras (pull request #7016 at 8b9b872)
**Verdict:** needs changes

**Summary.** Changes are needed. The definition of `M(Y,B,H,ψ)` in 1.2 (keep `M₀` when `dim(Y/ker B)` is odd, take a summand when it is even) is false already for `G = C₂` with `W` a line, so the classification of 2.2 is stated about categories that are not the right ones; the Taft layer (3.1–3.3) agrees with the source and with my computations at `ℓ = 2`. Four further findings concern suppliers: a cited section that does not exist, two dependencies named only by pull-request number (one of which the cited text explicitly does not provide), super vector spaces cited to a section about hives while a roadmap on main owns them, and the supergroup Hopf superalgebra planned a second time in an open roadmap. There are six small corrections and three format notes; nothing substantive is left for a human to decide.

## R01 (P1) — The parity rule of 1.2 does not define the indecomposable module categories: it fails for `G = C₂` in both directions, and with it the "exactly when" of 2.2

1.2 says: "If `r` is odd, retain `M₀(Y,B,H,ψ)` as the indecomposable category … If `r` is even, construct its two equivalent indecomposable summands". An implementer cannot prove either half, and 2.2 then classifies by categories that are decomposable, or coincide for non-conjugate data, or are missing. The rule is taken from [EO] §4.2, p. 21, where it is stated without proof; the proof of Theorem 4.5 classifies right-simple algebras and never uses it. Take `G = ⟨u⟩ ≅ C₂`, `W = k` and `ψ = 1`:

- `H = 1`, `Y = 0` (`r = 0`, even). `M₀` is super vector spaces, acted on through the forgetful functor `Rep(W) → sVec`. The odd line `Π` of `Rep(W)` sends `k` to `Πk`, so both simple objects lie in one component: `M₀` is indecomposable, not a sum of two. The category the classification needs here has one simple object (its internal End is `Cl₁ ⊗ Λ(W∗)`, of dimension 4): it is ungraded vector spaces, which is not a summand of `M₀`.
- `H = G`, `Y = W`, `B(y,y) = b ≠ 0` (`r = 1`, odd). On every object `ε = u ∘ parity` is even and commutes with `∂` (both factors anticommute with it), and on `S ⊗ Z` it is `1 ⊗ ε_Z` because `u` is the parity on `S`. So `ε` is a module automorphism of the identity functor with both eigenvalues: `M₀ = M₀⁺ ⊕ M₀⁻`, each summand with one simple object and equivalent to `M₀(W,B,1,1)`. Thus `M(W,B,C₂,1)` is decomposable, or, if a summand is meant, equivalent to `M(W,B,1,1)` although `H ≠ H′`.
- The family misses a category. `A = k[x]/(x² − c)` with `∂x = 1`, `u(x) = −x`, `c ≠ 0` is right-simple (its two proper ideals `k(x ± √c)` are exchanged by `u`), and its modules in `Rep(W)` are the supermodules of `Cl(d, ξ) ≅ M(1|1)`: semisimple, two simple objects exchanged by `Π`. None of `sVec`, `Rep(W)`, graded `Cl(W,b)`-modules (all that the rule produces for `C₂`) is this; it is the ungraded `Cl(W,b)`-modules.

Cross-check with the roadmap's own 3.3 at `ℓ = 2` ([EO] Example 4.9): the right-simple algebras in `Rep(W)` are `k`, `Cl₁` with `∂ = 0`, `k[x]/(x² − c)` and `Cl₁ ⊗ k[x]/(x² − c)`, which are the four Taft families `d = 2, 1`, non-semisimple and semisimple with `λ = c ∈ k`; the rule of 1.2 gives three types.

Smallest change: define `M(Y,B,H,ψ)` as the right modules in `Rep(G ⋉ W,u)` over the algebra of 1.3, which is the object 2.1 classifies, and make "which graded or ungraded module category of `k_ψ[H] ⋉ Cl(Y,B)` realises it" a target stated by cases on the parity of `r` and on whether `u ∈ H`, without asserting the answer in advance. Put the `C₂` table in 4.1 as its Check: two simple objects for `(0,·,C₂)` = `sVec`, `(W,0,C₂)` = `Rep(W)`, `(W,b,C₂)` = ungraded `Cl`-modules; one simple object for `(0,·,1)` = ungraded vector spaces, `(W,0,1)` = ungraded `Λ(W)`-modules, `(W,b,1)` = graded `Cl`-modules.

## R02 (P1) — 0.3 cites `FiniteTensorAndExactModuleCategories` §2.3, which does not exist

The `*Needs:*` line of 0.3 (line 100) reads "`FiniteTensorAndExactModuleCategories` §§2.1--2.3, 3.1--3.2". Layer 2 of that roadmap on main has two sections, 2.1 (projectivity and components) and 2.2 (exactness of module functors); the next heading is Layer 3. What 0.3 uses, the equivalence `M ≌ RightMod_C([m,m])` behind [EO] Lemma 4.2, is its §3.2, which the line already lists. Write `§§2.1–2.2, 3.1–3.2`.

## R03 (P2) — Two dependencies are named only by a pull-request number, and the first is one the cited text says it does not provide

2.1 needs "ordinary finite-group classification from PR #6631" (line 172), and the conventions say that `TensorMoritaAndCentres` §4.4–§4.5 there "owns the ordinary finite-group classification by `(H,ψ)`". On main `TensorMoritaAndCentres` stops at Layer 3. At the open head of that revision, §4.4 constructs the action of `Rep_k(G)` on `Rep_ψ(L)` and proves it exact, then says the general exact classification is owned by `ConcreteFusionCategories`; §4.5 says it does not classify indecomposable module categories. So the step 2.1 actually uses, that a right-simple algebra in `Rep_k(G)` is `Ind_H^G End(V)` for an irreducible projective `V` in every characteristic ([EO] Lemma 4.3, p. 20), has no provider. It is a ten-line argument and is the `W = 0` case of this roadmap's own theorem: state it in 2.1 as a target with that locator, and let the first bullet of 4.1 compare with it.

3.1 needs "the Taft/Nichols carrier proposed in PR #6418" (line 219), which names no roadmap and no section. `HopfologicalAlgebra` §7.3 on main, already on the same line, constructs the Taft algebra as the bosonization of `k[d]/(d^N)` with the same relations and the module-algebra rule `d(ab) = d(a)b + (K·a)d(b)`. Delete the clause, or name the roadmap and section and say what §7.3 lacks.

## R04 (P2) — 0.1 cites a section on hives for super vector spaces, and plans again a category a roadmap on main owns

The `*Needs:*` line of 0.1 gives `TensorProductCombinatorics` §1.1. On main that section is "The lattice, rhombi and hives"; it has no graded vector spaces. The category 0.1 constructs (`ℤ/2`-graded spaces with the Koszul braiding, graded algebras and modules) is the case `G = ℤ/2`, `χ(i,j) = (−1)^(ij)` of `HopfologicalAlgebra` §7.3 on main, which `TannakianCategories` already consumes from there. On the Clifford side, Mathlib at the pin has the grading (`CliffordAlgebra.evenOdd`, `CliffordAlgebra.gradedAlgebra` in `Mathlib/LinearAlgebra/CliffordAlgebra/Grading.lean`) and the signed tensor product of graded algebras (`GradedTensorProduct` in `Mathlib/LinearAlgebra/TensorProduct/Graded/Internal.lean`), so "Construct the graded Clifford algebra … Identify its even/odd grading with Mathlib's" asks for an object that is Mathlib's own. Replace the citation by `HopfologicalAlgebra §7.3`, consume that category, and reduce 0.1 to what is new: parity shift, supermodules over a graded algebra, restriction along an isometric inclusion.

## R05 (P2) — The Hopf superalgebra of `G ⋉ W` and its representation category have a second planner in an open roadmap, and neither text names the other

0.2 constructs "the Hopf superalgebra representing `G ⋉ W`" and `Rep(G ⋉ W,u)`. The open roadmap `TriangularHopfClassification` constructs `k[G⋉W] = k[G]⋉ΛW` with its supermodules and tensor formula in its §0.2, and identifies the finite supergroup representation category for `(G,W,u)` in its §1.3, in characteristic zero. Its Layer 3 is the septuple classification of triangular Hopf algebras with the Chevalley property, which is the comparison 2.3 of this roadmap asks for with [EG]. This README does not mention that roadmap. Give the object one owner: either this roadmap owns the carrier over `char(k) ≠ 2` (the wider hypothesis) and says so where it states its ownership, so that the other can cite 0.2; or 0.2 imports the characteristic-zero construction by name and section and states only the extension to `char(k) ≠ 2`. In 2.3, say that the triangular classification belongs to `TriangularHopfClassification` and that this roadmap supplies the classification of fibre functors only.

## C01 — The suppliers of 2.3 are cited at the wrong sections

`TensorFibreFunctorsAndReconstruction` §§1.1–2.3 are quasi-fibre functors and quasi-Hopf reconstruction; 2.3 uses ordinary fibre functors and ordinary Hopf reconstruction, which that roadmap treats in its §0.2 (by consuming `NonsymmetricTannakaReconstruction`). `TannakianCategories` has no §4: Layer 4 is scalar extension and descent, and the super fibre functors that the uniqueness of the symmetric fibre functor rests on are its §4.4. Would `TensorFibreFunctorsAndReconstruction §0.2; TannakianCategories §4.4` be what is meant?

## C02 — 3.1 constructs a Hopf algebra its own supplier constructs

"Construct `H_ℓ` with generators `g,x`" restates `HopfologicalAlgebra` §7.3, which the same `*Needs:*` line cites. Take the algebra from there and state the dictionary (`g = K`, `x = d`, `ζ = q`, `ℓ = N`); what is new in 3.1 is the identification of right ideal objects.

## C03 — `TaftRank.d_le` asks an implementer for nothing

It is proved in the file by `Nat.le_of_dvd` alone. If it is kept as a sanity check on `TaftRank`, say so in its docstring; otherwise it can go to the README as a Check on the divisor label.

## C04 — The module docstring does not say which headline theorems are not statable

The file states no theorem of the roadmap, which is right if none is statable, but the docstring should then name them ([EO] Theorems 4.5 and 4.10, sections 2.2 and 3.3) and the carrier each lacks at the pins (a finite tensor category of superrepresentations with its exact module categories; the Taft algebra and its module categories). As it stands the three structures support no stated theorem; say in one clause what they are kept for.

## C05 — "It is not ordinary `Rep(G)`" is contradicted at `W = 0` by 0.2 and 4.1

In the conventions (line 31) the sentence is unqualified. At `W = 0` the category is `Rep(G)` as a tensor category, since `u` determines the grading; only the symmetry differs when `u ≠ 1`. That is what 0.2 ("compare the case `W=0` with ordinary `Rep(G)`") and the first bullet of 4.1 rely on. Add "as a symmetric category, when `u ≠ 1`", or "when `W ≠ 0`".

## C06 — [EO] Example 4.7 has no "parity types"

The second bullet of 4.1 says "check the two parity types in [EO] Example 4.7". The example distinguishes module categories with one simple object from those with two; the term is not the source's and, after R01, parity is exactly what should not be presumed. Write "the two kinds, with one and with two simple objects".

## N01 — Pull-request numbers and process sentences in the README

Lines 40, 46, 172, 220, 259, 288 and 289 cite suppliers by pull-request number; a reader a year on cannot resolve them (two are the subject of R03; the others should name the roadmap and section). The sentences "authorized publication", "does not claim independent expert review" (lines 18–21) and "Publication must rebase on any live supplier it cites" (lines 289–290) describe the process, not the mathematics.

## N02 — The page numbers are those of the arXiv version

The reference gives the journal pages 627–654, while every "p. 20"–"p. 25" is a page of arXiv v2. Say so in the reference entry. The proof of Theorem 4.5 is on pp. 22–23, not 22–24.

## N03 — The Lean names do not occur in the README

`FiniteSupergroupDatum`, `StableSubdatum`, `TaftRank` and `TaftSemisimpleParameter` are named nowhere in the README, so a prose convention cannot be matched to its structure.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 super spaces, graded Clifford | pin: `evenOdd`, `gradedAlgebra`, `ι_sq_scalar`, `GradedTensorProduct` | `ι m * ι m = Q m` matches `y²=B(y,y)`; grading and signed tensor exist | duplicates main and Mathlib | R04 |
| 0.2 `Rep(G ⋉ W,u)` | `W=0`, `u=1`; `W=0`, `u≠1`; `G=C₂`, `W=k` | `Rep(G)`; `Rep(G)` with other symmetry; `Rep(W)`, FPdim 4 | formula matches EO line 926 | R05, C05 |
| 0.3 right-simple internal End | `A=k[x]/(x²−c)` in `Rep(W)` | ideals `k(x±√c)` swapped by `u`; right-simple ⇒ simple, so the supplier's theorem applies | sound; one citation absent | R02 |
| 1.1 construction, exactness | `G=C₂`: `∂²` on `S⊗Z` | cross terms `(−1)^(|s|+1)+(−1)^|s| = 0`, so `∂² = b` | sound | none |
| 1.2 parity rule | `(H,Y,b)` = `(1,0,·)`, `(C₂,W,b≠0)` | `sVec` indecomposable (`Π·k=Πk`); `M₀=M₀⁺⊕M₀⁻` by `ε=u∘parity` | false | R01 |
| 1.3 internal End | `G=C₂`: `(1,0)`, `(C₂,W,b)` | dimensions 4 and 2; equal `4·d²/Σd²` for 1 and 2 simples | formula sound; it is the right definition | R01 |
| 2.1 filtration | `A=k[x]/(x²−c)`, `Cl₁⊗k[x]/(x²−c)` | `A₀=k`, `Cl₁`; `∂(x²)=x−x=0`; `A_{dim W}=A` | sound; one input unowned | R03 |
| 2.2 classification | `G=C₂`, `W=k` | four algebra types against three produced by the rule; `(W,b,1)` ≃ summand of `(W,b,C₂)` | fails as defined | R01 |
| 2.3 fibre functors | `G=C₂`: `(1,0)`, `(1,W,b≠0)` | internal End of dimension 4 = FPdim in both; `B` nondegenerate, `k[1]` simple | sound; citations | C01, R05 |
| 3.1 Taft algebra | antipode axiom, commutation | `S(x)+S(g)x = −g⁻¹x+g⁻¹x = 0`; `xg=ζ⁻¹gx` gives `∂g=ζ⁻¹g∂` | sound; restates supplier | C02, R03 |
| 3.2 normal form | `m=2`, `m=ℓ` | `∂(y²)=(1+ζ⁻¹)y`; `∂(y^ℓ)=(Σζ^(−i))y^(ℓ−1)=0`; `∂(gy)=ζ⁻¹` | sound | none |
| 3.3 Taft classification | `ℓ=2`, `d=2`, `λ=0` and `λ≠0`; `d=1` | `A#H₂ ⊇ Cl(x,y)`, `xy+yx=1` ≅ `M₂` for all `λ`; `dim A(1,λ)=ℓ²` | sound, semisimple also at `λ=0` | none |
| 4.1 checks | `W=0`; `ℓ=2`; `C₂` | `(H,ψ)` list; four families; semisimple iff `B` nondegenerate in all six `C₂` types | true; wording | C06, R01 |
| `FiniteSupergroupDatum` | `W=0`, `u=1` | `parity_action` vacuous, datum = group | matches conventions | N03 |
| `TaftRank.d_le` | `ell=0` | needs `0<ell`; closes by `Nat.le_of_dvd` | padding | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorProductCombinatorics §1.1 | yes | no (hives) | R04 |
| 0.2 | FiniteTensorAndExactModuleCategories §§0.1–0.4 | yes | yes | finite models, duality, Deligne products |
| 0.2 | HopfologicalAlgebra §§2.1, 7.1 | yes | yes | module category; exterior Hopf superalgebra `E(d)` |
| 0.3 | FiniteTensorAndExactModuleCategories §§2.1–2.3, 3.1–3.2 | §2.3 absent | 2.1, 2.2, 3.1, 3.2 yes | R02 |
| 0.3, conventions | TensorMoritaAndCentres §3.3 | yes | yes (a simple algebra object is exact) | on main |
| 1.1, 1.2, 1.3 | InductionRestriction §§0.1, 7.2, 7.3, 7.7 | yes | yes | factor sets, twisted group algebra, crossed products |
| 1.3, 3.3 | FiniteTensorAndExactModuleCategories §3.2 | yes | yes | reconstruction |
| 2.1 | "PR #6631" (TensorMoritaAndCentres §§4.4–4.5) | open revision only | no (disclaims classification) | R03 |
| 2.3 | TensorFibreFunctorsAndReconstruction §§1.1–2.3 | yes | quasi-fibre only | C01 |
| 2.3 | TannakianCategories §4 | Layer 4 | §4.4 does | C01 |
| 3.1, 4.1 | HopfologicalAlgebra §§2.1, 3.1, 7.3 | yes | yes (Taft algebra, module algebras) | C02 |
| 3.1 | "PR #6418" | no roadmap named | — | R03 |

- Source locators: 13 targets read against [EO] arXiv v2 (EO lines 849–1123, printed pp. 19–25); Lemma 4.2, Theorems 4.5 and 4.10, Examples 4.7 and 4.9, Remark 4.11 are where cited.
- Library declarations opened at the pin: `CliffordAlgebra.evenOdd`, `CliffordAlgebra.gradedAlgebra`, `CliffordAlgebra.even`, `CliffordAlgebra.ι_sq_scalar`, `GradedTensorProduct`; no Taft algebra in Tau Ceti.
- Cross-roadmap citations resolved: 12 (table above), on main and at two open heads.
- Dependency check: `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration of `Suggested.lean`: no message (it contains no `sorry`); the five elaborated types carry every binder; one-tactic probe: `d_le` is already one lemma.
- Downstream use: Theorem 4.5 (README 2.2, the summary), 5 clauses: `Rep(G ⋉ W,u)` → 0.2 (second planner, R05); exact module category → FiniteTensorAndExactModuleCategories §2.1; `M(Y,B,H,ψ)` → 1.1–1.2 (not the right object, R01); factor set up to coboundary → InductionRestriction §7.2; conjugacy witness → 2.1 (input unowned, R03).
- Downstream use: Theorem 4.10 (README 3.3), 4 clauses: `H_ℓ` → HopfologicalAlgebra §7.3; `A(d,λ)` → 3.2; semisimple with `d` simples → 3.3; independence of the simple object → 3.3 with FiniteTensorAndExactModuleCategories §3.2. Not statable in Lean at the pins (no module categories over a Hopf algebra's representations there).
- Overlap check: read TriangularHopfClassification, ExteriorBosonizationTensorCategories (scope paragraph), ConcreteFusionCategories, TensorMoritaAndCentres, FiniteTensorAndExactModuleCategories; `k[G]⋉ΛW` and its representations shared with TriangularHopfClassification, owner undecided (R05); super vector spaces owned by HopfologicalAlgebra §7.3 (R04); the `(H,ψ)` classification over `Vec_G^ω` owned by ConcreteFusionCategories §1.2, not the `Rep_k(G)` statement used here (R03).

Source independence: 9 passages compared with 1 source ([EO]), none shared beyond the wording of Theorem 4.10's conclusion that the mathematics forces; largest share EO, 13 of 14 source lines; contents compared with EO §4: independent (Layers 1–2 split §4.2 into construction and classification, Layer 0 is the roadmap's own); EGNO §7.25.1 and [EG] not opened.
Research link: The headline targets are Theorems 4.5 and 4.10 of Etingof–Ostrik (2004), the first classifications of exact module categories over non-semisimple finite tensor categories; 4.5 recovers the Etingof–Gelaki (2001) classification of triangular Hopf algebras with the Chevalley property. Rests on the source read ([EO] §4, Remark 4.8).
Scope: mainstream mathematics — P. Etingof and V. Ostrik, Finite tensor categories, Moscow Math. J. 4 (2004), no. 3, 627–654, states both headline theorems; the journal's DOI resolves to its volume 4-3 (2004) file and the text was read in arXiv v2. No cited author matches the pull request's author. Lowest rung: Clifford gradings and projective representations at the pins.

## Not verifiable

- [EGNO] §7.25.1 and [EG] (Math. Res. Lett. 8): not opened; no stated result rests on them alone.
- [CSZ] Theorem 7.1: not opened; consumed through `TensorMoritaAndCentres` §3.3, which states it.
- Whether the general case-rule for `M(Y,B,H,ψ)` (parity of `r` against `u ∈ H`) holds beyond `G = C₂`: computed only there.

## Source issues

- **Error** in EO at §4.2, the paragraph defining `M(Y,B,H,ψ)`, p. 21 of arXiv v2: the source says `M₀` is indecomposable when `dim(Y/Ker B)` is odd and a sum of two copies of the ungraded category when even; it should depend also on whether `u ∈ H` (for `G = C₂`: `H = 1`, `Y = 0` is indecomposable; `H = G`, `Y = W`, `B ≠ 0` splits); affects a stated result.

## For the human reviewers

- The README's opening (lines 18–21) says the text was developed with two AI systems and "does not claim independent expert review"; the same author's open roadmap TriangularHopfClassification plans the same supergroup carrier (R05).
