# Review of ModularSchurWeyl (pull request #3520 at 0290b4c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired (the tensor-centralizer comparison now has one owner, the reverse commutant is stated and proved over every commutative ring for all `d`, `n`, and `Suggested.lean` states it at that generality together with Härterich's lemma), and every statement, convention and Check I recomputed on this head is correct, including the new Smith-normal-form passage from fields to rings. There are one small correction and three format notes, none blocking. For the human reviewers: five cited sources could not be read, and the roadmap depends on the open pull request #3512.

## C01 — The description does not say that the pull request adds a new roadmap

The description opens with the mathematics and never says whether `TauCetiRoadmap/ModularSchurWeyl/` is new or a revision; a reader has to infer it from the diff. The head shows a new folder (three files, 556 added lines, nothing on main touched). One sentence would do: "This pull request adds the roadmap ModularSchurWeyl; it changes no roadmap on main."

## N01 — `Suggested.lean` opens with `module`, `public import …` and `public section`

The roadmaps on main open with the plain line `import Mathlib` followed by `import TauCeti.…` lines (for example `TauCetiRoadmap/TypeAHeckeAlgebras/Suggested.lean`). The file elaborates as it is; the plain form would match the others.

## N02 — Layer 3 has one `*Needs:*` line for two results with different needs

Härterich's lemma and the pairing lemma use only Layer 0, TypeAHeckeAlgebras §§1.1–1.2 and the pinned tableau declarations; the good filtrations of LanglandsParameterStacks §4.1, ReductiveGroups §§10B and 10D, the Layer 2 character and the Smith normal form are needed only for the reverse commutant when `d < n`. Two `*Needs:*` lines, one per result, would tell an implementer of the kernel theorem (line 254) that nothing about algebraic groups stands in the way.

## N03 — The step over `ℚ` in Layer 3 has a shorter pinned route

Lines 302–310 pass from the operators `f^(⊗n)` to `GL_d(ℚ)` and then to the commutant. The pinned `TauCeti.centralizer_span_range_map_const_eq_range_permTensorActionAlgHom` (`TauCeti/RepresentationTheory/Symmetric/TensorAction/SchurWeyl.lean`) gives the commutant of the span of the `f^(⊗n)` directly, under `NeZero (n ! : ℚ)` alone. The route written is correct; the supplier paragraph could name this declaration as an alternative.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `Φ_R` and Lean `exists_schurAlgebra_equiv_centralizer` | `d=2,n=1`; `n=0`; `d=0<n`; pinned `equivMatrix_apply` | dual of `x₁₂`: `v₂↦v₁`, `v₁↦0`; `n=0`: one monomial, `T=R`; `d=0`: both sides `0`; pin: entry `(i,j)` is `f(x_ij)` | true; transposed order gives `v₁↦v₂`, an anti-map | none |
| Check, `𝔽₂`, `d=n=2` | monomials; `GL₂(𝔽₂)≅𝔖₃` on `V⊗V` | `C(5,2)=10`; `V⊗V=P(1)⊕V` faithful: `2+4=6`; commutant `2+1=3`; reverse commutant `2` | true | none |
| Reverse commutant, `d≥n`, commutative ring | `w=(1,…,n)`; `n=0`; zero ring | counts of `(I,w)` determine `I`; `ξ·v_w=v_J`; projector onto `v_w·R𝔖_n`; coefficients read at distinct words | true | none |
| Faithful iff `d≥n` for `R≠0` | `d=1,n=2`, `ℤ` | `1−(12)` acts by `0`; pinned iff carries `[Nontrivial R]` | true | none |
| Layer 1 Check (seeded sample) | `n=3`, `π=(12)`, `v₁₃₂` | `w∘(23)=(1,3,2)`; `(12)(23)`: `1→2,2→3,3→1`, word `231`; place action: `I∘(12)=312` | true | none |
| `k𝔖_n ≅ eSe` and idempotent correspondence | `e` on words; `N=Se⊗U` | `eT` = span of `w∘σ`, right regular; `eN=U` generates, proper submodules killed by `e` | true | none |
| Minor model and induced module (Layer 2) | `d=1,λ=(1)`; upper `b`, lower `b⁻`; left action law | `F(g)=g⁻¹`, `a·F=aF`; `p(yb)=λ(b)p(y)`; `F_p(gb⁻)=λ(b⁻)⁻¹F_p(g)`; `p((aa′)ᵀy)` | agrees with ReductiveGroups §10B (`f(gb)=λ(b)⁻¹f(g)`, `a·f(g)=f(a⁻¹g)`) | none |
| Converse: `Q=det^r·p` | generic `b`; weight `λ+r(1,…,1)` | `Q(yb)=λ(b)det(b)^r Q(y)`; supplier §1.2(d) gives basis `b_i·det^e` over every ring | true | none |
| `F(∇(λ))≅S^λ`, `F(Δ(λ))≅S_λ`, any field | `n=p=3`, `λ=(2,1)` | sum-zero plane, socle constants, head sign; `(−1)`-eigenlines `(1,−1,0)`, `(0,1,−1)` differ | true | none |
| `F(L(λ))≅D_λ` or `0` | `p=3,n=3`; `L(p)`; `⋀^n` | `D_(2,1)=D^(3)`; `D_(1³)=sgn`; `(3)`: `3−0=3` not restricted, weights `p·ε_i` | true | none |
| `[∇(λ):L(μ)]=[S^λ:D_μ]=[S^(λ′):D^(μ′)]` | `p=3,n=5`, `λ=(4,1)`, `μ=(3,2)` | `S^(4,1)=D^(4,1)` (dim 4); `D_(3,2)=D^(2,2,1)⊗sgn=D^(4,1)`; `S^(2,1,1,1)=D^(2,2,1)`; four mixed forms `0` | true; equals SymmetricGroupBlocks §1.5 `d_(λ′,ν′)` | none |
| `d(t)`, `y_st`, Lean `signedMurphyElement` | `λ=(3,1)`, `t′=14/2/3`; pinned `relabelPerm_apply` | `d(t′)`: `4→2→3→4`; `d⁻¹(12)d=(14)`, pairing `1`; inverse gives `(13)`, pairing `1−1=0`; pin: `k↦t′(t⁻¹k)` | Lean product `d(s)⁻¹·y_λ·d(t)` matches README | none |
| Murphy pairing lemma | shape `(3,2)`, `u=123/45`, `s=135/24` | rows of `s` ∩ columns of `u`: `{1}`, value `1`; rows of `u` ∩ columns of `s`: `{1,(12)}`, `1−1=0` | true; direction as Doty Lemma 10(a) | none |
| Härterich's lemma, Lean `ker_…_eq_span_signedMurphy` | `ℤ,d=1,n=2`; `n=0`; `d=0<n`; minimal pair over any ring | kernel `ℤ(1−(12))`; `n=0`: `rowLen 0=0`, span `⊥`, map injective; `d=0`: all shapes, `T=0`; coefficient `±b_(s₀,t₀)≠0` | true over commutative rings; `ℓ(λ)>d` would give `y_(1,1)=1` | none |
| Rank of place image | `d=2`, `n=3,4` | `4+1=5`; `4+9+1=14` | true | none |
| Check, `GL₂(𝔽₂)` on `T`, `n=3` | `V^(⊗3)=3V⊕P(1)` | `9+2=11` | true | none |
| Field case, `0<d<n` | filtration count; `ℚ` | `dim End=Σ(T:∇(λ))²`, fixed by `ch T`; pinned `ℚ` lemmas need `Infinite`, `NeZero (n!)` | true | none |
| Ring case: `ker(D⊗R)=(ker D)⊗R`, Lean `centralizer_centralizer_range_…` | `ℤ/4`, `d=2,n=3`; `d=0`; `n=0` | 20 monomials, 64 unknowns, rank `64−5=59` over `ℚ` and every `𝔽_p`, so unit pivots; cokernel `⊗ℚ`, `⊗𝔽_p` vanish; `4⁵` elements | true | none |
| Padding probe | `simp`, `rfl`, `infer_instance`, one library lemma on the three theorems | none closes; three unsolved goals each time | not padding | none |
| C01 | description against head | 556 insertions, 0 deletions, folder absent on main | description silent | C01 |

- Previous findings: R01 repaired (StratifiedAlgebras §S8.2 at its head now cites Layers 0–2 and says "ModularSchurWeyl is a supplier, not a consumer of S8.2"; scope here matches); R02 repaired (line 279 "over every commutative ring", lines 312–328); R03 repaired (`[CommRing R]`, no hypothesis on `d`, `n`); C01–C04 and N01, N02, N04 repaired; N03 remains in another form (N01 above).
- Source locators checked against the text: 14 (Benson–Doty §3 (2), (3), proof of Theorem 4.3, Corollary 4.5, Remark 4.6(a), (c); Doty Lemmas 9, 10, Proposition 11, Corollary 12, Propositions 14, 15; Krause §8.5 pp. 279–280 with Proposition 8.5.12, Krause line 11070 of the extraction; Jiang §1.6, Jiang line 516).
- Library declarations opened at the pin: 19, all present as described (`TauCeti.SchurAlgebra.basis`, `equivMatrix` in `TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean`; `permTensorActionAlgHom`, `tensorPowerBasis`; `permTensorActionAlgHom_injective_of_le`, `_injective_iff`; `YoungTableau.relabelPerm`, `rowSubgroup`, `StandardYoungTableau.rowSuperstandard`, `subgroupCharSum`, `signLinearCharacter`; the two `ℚ` lemmas; `Submodule.smithNormalForm`; `IsIdempotentElem.cornerFunctor`; `TauCeti.jordanHolderMultiplicity`; `TauCeti.ExactK0.map`; `TauCeti.schurPolyBasis`; `TauCeti.TypeAHeckeAlgebra.groupAlgebraEquiv`). The pinned `YoungTableau.weylModule` needs `[Algebra ℚ k]`, so the Layer 2 headlines are not statable, as the docstring says.
- Cross-roadmap citations resolved: 15 sections in 7 roadmaps (ReductiveGroups §§1.1, 10B, 10D; IntegralRepresentationsOfGeneralLinearGroups §§1.1, 1.2(c),(d); SymmetricGroupBlocks §§1.1–1.5 at its open head; TypeAHeckeAlgebras §§1.1, 1.2; LanglandsParameterStacks §4.1; GrothendieckEulerForms §§2.2, 4.1; StratifiedAlgebras §S8.2 at its open head, as consumer).
- Dependency check: `depcheck: 50 roadmaps, 239 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (three theorems); the four elaborated types compared with the README statements, no binder lost.
- Automatic checks: all passed on this head.
- Downstream use: `End_{S_R(d,n)}(T) = image of R[𝔖_n]`, every commutative ring, 5 clauses: `T` → Mathlib `PiTensorProduct`; place action → `TauCeti.permTensorActionAlgHom`; Schur action as centralizer → Layer 0, `exists_schurAlgebra_equiv_centralizer`; commutant → Mathlib `Subalgebra.centralizer`; equality → Layers 0 and 3. In Lean.
- Downstream use: kernel of the place action = span of `y_st`, `λ₁>d`, 4 clauses: `y_st` → `signedMurphyElement` (pinned `relabelPerm`, `subgroupCharSum`); shape condition → `YoungDiagram.rowLen`; kernel → Mathlib `LinearMap.ker`; equality → Layer 3. In Lean.
- Downstream use: `[∇(λ):L(μ)] = [S^λ:D_μ]`, `μ` restricted, 6 clauses: `∇(λ)`, `L(μ)` → ReductiveGroups §10B; polynomial modules as `S_k(d,n)`-modules → §10D and Layer 0; `F` → Layer 1, `IsIdempotentElem.cornerFunctor`; `∇(λ)≅P_k(λ)` → Layer 2, IntegralRepresentationsOfGeneralLinearGroups §1.2; `S^λ`, `D_μ` → SymmetricGroupBlocks §§1.1, 1.5; multiplicity → `TauCeti.jordanHolderMultiplicity`. Not statable at the pins; the docstring says so.

Overlap check: read SymmetricGroupBlocks, SchurWeyl (main and both open revisions), StratifiedAlgebras, ClassicalGroups, TypeAHeckeAlgebras; Schur-functor images and decomposition-number comparison: owner ModularSchurWeyl (SymmetricGroupBlocks hands them over); tensor-centralizer comparison, weight idempotents, minor-model/induced-module identification: owner ModularSchurWeyl (StratifiedAlgebras §S8.2 cites them); Murphy's basis: owner TypeAHeckeAlgebras, cited; Specht modules and both labellings: owner SymmetricGroupBlocks, cited; characteristic-zero Schur–Weyl: SchurWeyl, its pinned lemmas cited.

Source independence: 7 passages compared with 4 sources (Benson–Doty §3; Doty Lemma 9, Lemma 10, Proposition 11, Proposition 14; Krause p. 279; Jiang §1.6), none shared beyond formulas and standard names; largest share Doty, 6 of 21 locators; contents compared with Doty (§§1–3): only Layer 3 corresponds to a section (§3), Layers 0–2 to none: independent. Green, Murphy, Härterich, Akin–Buchsbaum–Weyman and Kleshchev–Nakano could not be read.

Research link: Layers 0 and 3 are the Schur–Weyl duality of Benson–Doty (2009) and Doty (2009) with Härterich's lemma (1999); Layers 1–2 are Green's Schur functor and the comparison Kleshchev–Nakano (2001) use for cohomology of general linear and symmetric groups. Rests on the README's references and the four texts read.

## Not verifiable

- Green, *Polynomial Representations of GLₙ*, Theorem (2.6c) and §6: paywalled; corroborated only through Benson–Doty §3, which cites (2.6c) for the comparison and says the argument holds over commutative rings.
- Murphy (1995), Lemma 4.16: paywalled; corroborated through Doty's Lemma 10, which cites it with the same statement.
- Härterich (1999), Lemma 3: paywalled; corroborated through Doty's Proposition 11.
- Akin–Buchsbaum–Weyman (1982), Definition II.1.3: paywalled; the convention `L_(λ′)` is corroborated through Jiang §1.6.
- Kleshchev–Nakano (2001), §§1.2 and 2.1 and pp. 340–342: the publisher's host is one the sources service does not classify; not read. The README uses it only for the algebraically closed case and gives its own argument over the given field.

## Source issues

- **Misprint** in DotySWpos at (3.2), printed page 9: the source says strict dominance of tableaux means strict dominance of the truncated shapes for every `s ≤ r`, impossible at `s = 1`; it should be `S ⊵ T` with `S ≠ T`; affects nothing.
- **Gap** in BensonDoty at Remark 4.6(a), printed page 10: the source says surjectivity of `kS_r → End_{U_k}(V^{⊗r})` over every commutative ring follows from the integral case by right exactness; it should also show that the integral commutant surjects onto the commutant after base change; affects nothing.

## For the human reviewers

- Not tested: Green, Murphy (1995), Härterich (1999) and Akin–Buchsbaum–Weyman are paywalled and Kleshchev–Nakano's host is unclassified; their locators were checked only through Benson–Doty, Doty and Jiang, which were read.
- Scope: Layer 3's kernel argument has the same sequence of steps as Doty §3 (Lemma 9 to Proposition 15), in the README's own words and extended from integral domains and infinite fields to commutative rings.
- Merge order: the roadmap consumes SymmetricGroupBlocks §§1.1–1.5, which exists only in the open pull request #3512 (same author); it cannot merge before that one.
