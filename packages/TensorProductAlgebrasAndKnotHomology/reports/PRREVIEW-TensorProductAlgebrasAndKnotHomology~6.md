# Review of TensorProductAlgebrasAndKnotHomology (pull request #4041 at 89d53f1)

**Verdict:** accepted

**Summary.** Accepted: no finding. The move of `Suggested.lean` to Tau Ceti's KLR data was checked relation by relation against the library's quiver Hecke presentation and the README, and the worked examples of Layers 0–8 and 10 were recomputed and agree. The four remarks of the previous review are repaired. There are two small corrections (a sentence of 9.4 that names the whole parabolic category `O` where the source has a sum of blocks, and the Snyder–Tingley structure of 8.1, which an open roadmap and the library name another way) and two format notes, none blocking; two points are left for the human reviewers.

## C01 — In 9.4, the tensor product categorification is a sum of blocks of parabolic category `O`, not the whole category

The sentence "parabolic category `O` for `gl_N` is a tensor product categorification of `⋀^{m₁}ℂ^m ⊗ ⋯ ⊗ ⋀^{m_ℓ}ℂ^m`" (9.4, line 826) reads as a statement about all of `O^𝔭`, and `m`, `m₁, …, m_ℓ` are not introduced. An implementer who takes it literally has a category with infinitely many blocks and a Grothendieck group of infinite rank on one side and a finite-dimensional `sl_m`-module on the other.

Losev–Webster, Def. 3.12 and the paragraph after it, define `𝒞(m)` as the sum of the blocks spanned by the parabolic Verma modules `Δ(λ)` with every `λᵢ ∈ {1, …, m}`, for the parabolic with blocks of sizes `m₁, …, m_ℓ` (`N = m₁ + ⋯ + m_ℓ`), and state the categorification for that sum. The first sentence of 9.4 already says "a sum of blocks". The smallest change: "the sum of the blocks of `O^𝔭` for `gl_N` spanned by the parabolic Verma modules `Δ(λ)` with all `λᵢ ∈ {1, …, m}`, for the parabolic with blocks `m₁, …, m_ℓ`, is a tensor product categorification of …".

## C02 — The Snyder–Tingley structure of 8.1 is the library's twist of a pivotal structure by a character, which an open roadmap already names that way

8.1 (lines 712–720) defines the structure by hand as the twist of QuantumGroupsAtRootsOfUnity §2.3 multiplied by the sign `(−1)^{⟨2ρ^∨, μ⟩}`. The Conventions of SpidersAndWebs (open, a new roadmap) introduce the same structure as the pivotal structure of `g` acted on by the character `χ_ST(μ) = (−1)^{⟨μ, 2ρ^∨⟩}`, through Tau Ceti's action of the monoidal automorphisms of the identity functor on pivotal structures (`TauCeti.PivotalCategory.instMulAction`, `TauCeti/CategoryTheory/Monoidal/Pivotal/Torsor.lean`). A reader of both roadmaps cannot tell from the texts that the two are one object, and the part of "prove that this is a ribbon structure" that says the sign is monoidal is what that library action already provides.

Nothing stated is wrong, and the ribbon property and Webster's Prop. 8.8 are stated only here. One sentence in 8.1 would join them: that under the correspondence between twists and pivotal structures on a braided rigid category (`TauCeti.balancedOfBraidedPivotal`, `TauCeti.pivotalOfBalanced`) this is the pivotal structure twisted by `χ_ST` under `TauCeti.PivotalCategory.instMulAction`, so that what remains to prove is compatibility with duals (`TauCeti.RibbonCategory`).

## N01 — One declaration of `Suggested.lean` has no docstring

`isIdempotentElem_cyclotomicBlockIdempotent` (line 354) is proved but carries no docstring; one line saying that the block idempotent `e(ν)` is idempotent, so that the corner `R^Λ(ν)` is defined, would do.

## N02 — The route of the basis theorem in 1.3 skips the step that carries independence from the black-only words to all words

The route (lines 329–334) cites Webster's Prop. 4.16 and Cor. 4.15 for linear independence over a field. Cor. 4.15 gives independence only for the words with all red letters first; the passage to arbitrary top and bottom words is Webster's Lemma 4.17 (multiply by the diagrams moving all red strands to the left and compare leading terms). Naming Lemma 4.17 in the route would make it complete.

## Previous findings

The review of `88fce6b` had no finding. Its other remarks, at this head:

- C01 (the description said Tau Ceti lacks the KLR definitions) — repaired: the branch now pins Tau Ceti at `f98bd9c`, the file uses the library's data, and the description reads "The KLR data its statements use are Tau Ceti's: the Cartan datum `TauCeti.SymmetrizableDatum`, the parameters `TauCeti.KLR.Parameters` …".
- C02 (canonical bases "in symmetric type" without hypotheses) — repaired in both places: the description has "for symmetric Cartan matrices in characteristic `0` (with the parameters of Webster's *Canonical bases* …, eq. (8.21), or with any parameters in finite simply-laced type)", and the overview (lines 39–42) "with Webster's parameters (and with any parameters in finite simply-laced type) … which are Lusztig's when `𝔤` is finite-dimensional or `ℓ = 1`".
- N01 (two sentences close to their sources) — repaired: the route of Losev–Webster's Prop. 3.2 in 5.1 (lines 577–585) is reordered and in the roadmap's words, and 9.1 gives the regrading as the formula `(i, j) ↦ (i + j, j)`.
- N02 (the dependency line of 0.3) — repaired: the line now lists KacMoodyPartII §3.2 and marks Layer 3 and Layer 10 as forward references (lines 240–243).

## Verified sound

| Statement | Instances tried | README / Lean side | Computed, library or source side | Result |
| --- | --- | --- | --- | --- |
| 0.2 the form; Check | `sl₂`, `(ω, ω)`, weight 0 | `⟨Fx,Fx⟩ = 1 + q²`, `⟨Fx, Fv⊗v⟩ = q`, `⟨v⊗Fv, Fv⊗v⟩ = q − q⁻¹`, `⟨Fv⊗v, v⊗Fv⟩ = 0` | from (a)–(c): `q[2] = 1 + q²`; `q`; `q − q⁻¹`; `0`; `⟨v⊗Fv, v⊗Fv⟩ = 1`; Webster Prop. 4.33, (3.30) | agree |
| 1.1 presentation; `StendhalRel` | triples `(i, r, i)`, `(i, r, j)`, `(r, s, i)`; pairs `(i, r)`, `(r, i)`, `(r, s)`, `(i, i)` | cost `y_p^λ`, `y_{p+1}^λ`; red triple `+Σ y_p^a y_{p+2}^b`; others `0` | `pairQ` gives `X₀^λ`, `X₁^λ`, `0`, `Q_ii = 0`; `firstDividedDifference (X₀^λ)` at `(y_p, y_{p+2}, y_{p+1})` is `Σ_{a<λ} y_{p+2}^a y_p^{λ−1−a}` | agree; same shape as `TauCeti.KLR.QuiverHeckeAlgebra.Rel` |
| 1.1 sign Check (polynomial representation) | `e(i, r, i)`, `f(x, z)` | left side acts by `+Σ x^a z^b` | `−z^λ∂f + ∂(x^λ f) = ((x^λ − z^λ)/(x − z)) f` | agree |
| 1.2 degrees; `genDegree` | cost and red triple relations | dot `2dᵢ`, black crossing `−dᵢaᵢⱼ`, red crossing `dᵢλ_r(i)` | `2dᵢλ = deg y^λ`; `2dᵢλ − 2dᵢ = deg Σ y^a y^b`; Webster Def. 4.4 | homogeneous |
| 1.3 basis theorem; `basis_theorem`, `BasisIndex` | `ν = αᵢ`, `ℓ = 1`; `ν = 0`, `ℓ = 2`; `ν = 0`, `ℓ = 0` | basis `y^a e(w)`, `σ₁y^a e(w)`, two words; `k`; `k` | 2 words × 2 admissible permutations × dots on the black position; 1 word, identity only; 1 element | agree; Webster Lemma 4.11, Prop. 4.16 |
| 1.4 `T^{(Λ)}(ν) ≅ R^Λ(ν)`; `nonempty_cyclotomicEquiv` | `ν = αᵢ`, `Λ(i) = 0, 1, 2`; `ν = 0` | `k[y]/(y^{Λ(i)})`; `k` | library ideal: `y₁^{Λ(i₁)}e(𝐢)`, first strand; corner on `supp ν`: `0`, `k`, `k[y]/(y²)`; zero strands: no relation, `k` | agree; Webster Thm. 4.18 |
| 1.4 Checks | `sl₂` `(ω, ω)`, `ν = α`, `2α`; `sl₃` `(ω₁, ω₂)`, weight 0 | dimension 5, `gdim = 2 + 2q + q²`; `Mat₃`; 19 | `e(a)`, `e(b)`, two crossings, `ye(b)`, `y²e(b) = 0`; ranks `1 + 2 + 0`; `‖3A + 3B + C‖² = 19` at `q = 1` | agree |
| 2.2 the 2-representation | locators | Thm. 4.31 via Def. 4.26, Thm. 4.28, Lemma 4.29, Thm. 4.30; Prop. 4.32 shift `⟨dᵢλ_ℓ(i)⟩` | Webster: same numbers; proof of 4.32 gives the degree of the red-black crossing | supported |
| Layer 3 `K₀ ≅ V_𝒜(λ)`; Check | `sl₂` `(ω, ω)` weight 0; `(2ω)`, `2α` | Gram `[[1, q], [q, 1 + q²]]`; `[P(1,i,i)] = [2][P]` | `gdim` of `e(a)Te(a)`, `e(a)Te(b)`, `e(b)Te(b)`: `1`, `q`, `1 + q²`; `NH₂/(y₁²) ≅ Mat₂(𝕜)` | agree; Webster Lemma 4.36, Thm. 4.38 |
| 4.1–4.2 standard modules, stratification; Checks | `sl₂` `(ω, ω)` weight 0; `(2ω)`; `sl₄`, `ω₂`, `α₁+α₂+α₃` | `S(a) = P(a)` of dim 2, `S(b)` simple, `P(b)` dim 3; `𝕜[y]/(y²)` not quasi-hereditary; `Mat₂(𝕜)` | `α_b < α_a` by partial sums; `U(b) ∋ σe(b), ye(b)`; two words `(2,1,3)`, `(2,3,1)`, each corner 1-dimensional | agree; Webster Def. 5.1, Thm. 5.8, Cor. 5.22–5.23, Lemma 5.25, Prop. 8.3 |
| 4.4 `C^↑`; Check | `𝕜[y]/(y²)` | `N = 1`, `M = −1`; class `[A]/(1 + q²)` | `A⟨2n⟩` in degrees `2n, 2n+2`, `i + j ∈ {n, n+2}`; `Σ(−1)ⁿq^{2n}` | agree |
| 5.1–5.2 uniqueness | hypotheses | artinian and noetherian; (1)–(3); infinite field; (TPC1)–(TPC3); Thm. 6.1, Cor. 6.3–6.5 | Losev–Webster Def. 2.1, Def. 3.1, Prop. 3.2, §3.2, Thm. 3.11, Prop. 3.9, Thm. 6.1, Cor. 6.3–6.5: same hypotheses | supported |
| 5.3 crystals; Check | `sl₂`, `(ω, ω)` | `f̃(b₊, b₊) = (b₊, b₋)`, factors reversed | `𝔉𝕜 = P(1, 2, i)`, head with root function `(0, 0, α)`; rightmost uncrossed `+` (Losev–Webster Def. 7.1, Thm. 7.2) | agree |
| Layers 6–7 Checks | `sl₂`, `ω` | eigenvalues `v^{1/2}`, `−v^{−3/2}`; ribbon scalar `−v^{3/2}` | R-matrix on `V(2ω)`, `V(0)`; `[1]⟨−3/2⟩` with `(ω, ρ) = (ω, ω) = 1/2`, `2ρ^∨(ω) = 1` | agree |
| 8.1 Snyder–Tingley structure (C02) | `sl₂`, `ω`, `wr = 0` | sign `(−1)^{2ρ^∨(λ)(wr − 1)} = −1` | Webster Prop. 8.8: same exponent; unknot `−[2]` | agree |
| 8.2 tangle functor; Checks | unknot, `2ω` | `φ` at `t = 1` is `[3]` | `q⁻² + 1 + q² + 0`; Webster Thm. 8.2, Prop. 8.3, 8.4, Thm. 8.6 | agree |
| 9.1 Khovanov homology | unknot | `(i, j) ↦ (i + j, j)`; `(0, ±1)` | Grassmannian paper Thm. 1.1: internal gradings agree, Bar-Natan's homological is the sum; `(∓1, ±1) ↦ (0, ±1)` | agree; Thm. 4.9, 4.10, 3.7 located |
| 9.4 parabolic category `O` (C01) | Losev–Webster Def. 3.12 | "parabolic category `O` for `gl_N` is a tensor product categorification" | source: the sum `𝒞(m)` of blocks with `λᵢ ∈ {1, …, m}`; Webster Cor. 9.10, Prop. 9.11, 9.14, Cor. 9.15, Prop. 9.18, 9.20, 9.21; BLW Thm. 2.12, 5.12 | imprecise sentence (C01); rest supported |
| Layer 10 canonical bases; Check | `sl₂` `(ω, ω)` | `ψ(v⊗Fv) = v⊗Fv + (q − q⁻¹)Fv⊗v`; basis `{Fv⊗v, v⊗Fv + qFv⊗v}` | `ψ(Fx) = Fx`, `Fx = qFv⊗v + v⊗Fv`; Gram `δ` mod `qℤ[[q]]`; *Canonical bases* Def. 1.1, 1.7, Prop. 1.10, Thm. 7.4, 8.7, Cor. 8.10, (8.21), Ex. 7.9 | agree |
| `finite_tensorProductAlgebra`, `free_finite_laurentK0` | `ℓ = 0`, `ν ≠ 0`; `ν = 0`; `ν = αᵢ` | finite; free of finite rank | `0`; `K`; `K[y]/(y^{λ₁(i)})`, one indecomposable projective up to shift | hold on the instances |
| Module docstring "not at the pins" | Tau Ceti `f98bd9c` | no `V_𝒜(λ)`, no stratification predicates, no `𝒰(𝔤)` | `QuantumGroups/QuantizedEnvelopingAlgebra/` has the integral form and no highest weight modules; no stratified or quasi-hereditary predicate; no Kac–Moody 2-category | true |

- Downstream use: `K₀(T^λ) ≅ V_𝒜(λ₁) ⊗ ⋯ ⊗ V_𝒜(λ_ℓ)` (overview, second headline), 6 clauses: `T^λ(ν)` and its grading → 1.1–1.2, `TensorProductAlgebra`, `tensorGrading`; `K₀` → Layer 3, `TauCeti.LaurentK0`; `V_𝒜(λ)` → 0.1, KLRAlgebras §6.1, KacMoodyPartII §5.2; the action of the divided-power form → 2.1–2.2, QuantumEnvelopingAlgebras §3.1; Euler form and `⟨−, −⟩_λ` → 0.2, Layer 3; field and homogeneous parameters → Conventions 3–4. Not statable in Lean: `V_𝒜(λ)` is absent at the pin, as the docstring says.
- Downstream use: the functor of a framed tangle is an isotopy invariant categorifying the Reshetikhin–Turaev map (8.2), 5 clauses: framed oriented tangles and Morse words → DiagrammaticCoherence §§1.5, 7.1; slab functors → Layers 6–7; the categories `C^↑` → 4.4; the ribbon category → 8.1, QuantumGroupsAtRootsOfUnity §§2.2–2.3; evaluation → DiagrammaticCoherence §8.1. Not statable in Lean, as the docstring says.
- Downstream use: the comparison with colored `gl(n)` homology over `ℂ` (9.3; EquivariantGlNLinkHomology's Scope names this roadmap for it), 4 clauses: Webster's homology → 8.2; `KhR_n(L; φ)` with `P_φ = xⁿ` → EquivariantGlNLinkHomology §2.3; the regrading → Mackaay–Webster Thm. 5.10; skew Howe duality and Rickard complexes → TwoKacMoodyAlgebras §§3.4, 5.1–5.3.
- Source locators: every numbered statement the sampled targets cite was found under its number in Webster's memoir (arXiv v3), Losev–Webster (v3), the Grassmannian paper (v2), *Canonical bases* (v5) and Brundan–Losev–Webster (v3), and about 25 of them were read in full against the README's wording and hypotheses; seven statements of Mackaay–Webster (v1) were located only.
- Library declarations opened at the pin `f98bd9c`: `TauCeti.SymmetrizableDatum`, `TauCeti.KLR.Parameters`, `Parameters.Q`, `Parameters.IsHomogeneous`, `Parameters.restrict`, `QuiverHeckeAlgebra.Rel`, `Parameters.braidPolynomial`, `MvPolynomial.firstDividedDifference`, `TauCeti.orderedProdEval`, `QuiverHeckeAlgebra.cyclotomicIdeal`, `TauCeti.permCoxeterSystem`, `TauCeti.gradedFiniteProjectiveModulesExactStructure`, `TauCeti.PivotalCategory.instMulAction`, `TauCeti.RibbonCategory`.
- Cross-roadmap citations resolved: every cited section of KLRAlgebras, KacMoody, KacMoodyPartII, QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity, StratifiedAlgebras, DiagrammaticCoherence, KhovanovHomology, Foams, DGAInfinity and LocallyAnalyticRepresentationsOfLocalGroups on main, and of TwoKacMoodyAlgebras, KhovanovArcAlgebras, EquivariantGlNLinkHomology and GlNLinkHomologyFunctoriality at their open heads, exists under the cited number; no open pull request drops a cited id.
- Dependency check: `depcheck: 37 roadmaps, 166 edges, 0 problem(s)`; no upward or cyclic supplier. The pull request changes nothing outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TensorProductAlgebrasAndKnotHomology/Suggested.lean` gives eight `sorry` warnings and nothing else; no `set_option`, no sorry'd data. The elaborated type of each of the 34 declarations was compared with its README statement: two lose an unused `[DecidableEq ι]`, nothing else changes.
- One-tactic probe on a copy of the file: `simp` and `infer_instance` close none of the eight sorried statements; the two boundary cases are already marked in their docstrings as sanity checks.
- The pull request's text: title, summary block and prose read against the head; no sentence is contradicted, and the suppliers, the unwritten roadmaps, the imports and the use of the library's KLR data are stated.
- Automatic checks: all passed at this head.

Overlap check: read TwoKacMoodyAlgebras, KLRAlgebras (main and its open revisions), EquivariantGlNLinkHomology, KhovanovArcAlgebras, SpidersAndWebs (open), KacMoodyPartII, GenericQuantumGroupTensorCategories (main); the KLR parameters, `R(ν)`, `R^Λ(ν)`: KLRAlgebras and Tau Ceti (used, not redeclared); `𝒰(𝔤)` and its 2-representations: TwoKacMoodyAlgebras; `KhR_n`: EquivariantGlNLinkHomology; the tensor product algebras and Webster's invariants: this roadmap, named so by all three; the Snyder–Tingley sign: used as a convention by SpidersAndWebs, its ribbon property stated only here (C02); nothing owned twice.

Source independence: 25 passages compared with 4 sources, none shared beyond hypothesis lists; largest share Webster's memoir, about 135 of 192 locators; contents compared with its sections 4–9: Layers 6, 7, 8 run parallel to §§6, 7, 8, an order the dependency lines of Layer 7 (Layers 4–6) and 8.2 (Layers 6–7) force, while §4 is divided among Layers 1–3 and Layers 0, 5, 9, 10 rest on other sources: independent.

Research link: the headline targets are Webster's categorification of Reshetikhin–Turaev invariants (Webster, Mem. AMS 2017) and Losev–Webster's uniqueness theorem (Selecta 2015), used by Brundan–Losev–Webster (IMRN 2017) for super category `O` and by Mackaay–Webster (Adv. Math. 2018) to compare type A homologies; rests on the README's references and the texts read.

## Not verifiable

- Lusztig, *Introduction to quantum groups*, 27.3.1–27.3.2 (0.3, Layer 10): no legal copy read; the statement was checked only through *Canonical bases*, Thm. 7.4.
- Mackaay–Webster, Thm. 5.10 (9.3): the theorem was located, its regrading formula was not compared with the README's.
- Stroppel–Webster, Thm. 5.17; Bao–Wang, the paragraph before Thm. 4.26; *Weighted Khovanov–Lauda–Rouquier algebras*, Cor. 4.12 and Thm. 4.5; Snyder–Tingley; Elias–Williamson, Cor. 1.18: outside the sample, not opened.
- The public formalization named under Provenance was not compared with `Suggested.lean`.

## Source issues

- **Misprint** in Webster, *Knot invariants and higher representation theory* (arXiv:1309.3796v3) at the proof of Proposition 9.11, p. 91: the source says the embedding comes from "Lemma 4.21"; it should be Proposition 4.21 (splitting red strands); affects nothing.
- **Misprint** in Webster, *Knot invariants and higher representation theory* (arXiv:1309.3796v3) at §5.3, first paragraph, p. 55: the source says "Proposition 5.8" for the classification of simple modules; it should be Theorem 5.8; affects nothing.

## For the human reviewers

- Scope of supply: 9.4 and the symmetric-type item of Layer 10 rest on three roadmaps the README lists as not yet written (category `O` functors and Koszul grading, the Brundan–Kleshchev isomorphism, geometric KLR algebras); README, "From roadmaps not yet written".
- Licence: the Provenance section names a public Apache-2.0 formalization, `apellis/categorification-lean`, with `Stendhal.TensorProductAlgebra`; `Suggested.lean` declares `TensorProductAlgebra` by a `RingQuot` presentation. The two were not compared.
