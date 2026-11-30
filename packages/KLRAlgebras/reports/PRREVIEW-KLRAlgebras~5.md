# Review of KLRAlgebras (pull request #3242 at ec59b0f)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired (the Kato statement of §0.3 is now the true one, `demazure` has a real body with its defining identity proved, and `V(λ)`, `f_A`, `V_A(λ)` are cited from KacMoodyPartII, which uses nothing from this roadmap), and the new material (Kato's theorem for `NHₙ₋ₘ ⊗ NHₘ`, the Serre decomposition through `ω`, the passage to an arbitrary index set, the rank and filtered-family arguments of §6.2) was recomputed and holds. There are two small corrections and three format notes, none blocking. Two points are left to the human reviewers: the external formalization named under Provenance, and a preprint as the source of the basis theorem for an arbitrary index set.

## C01 — The kernel of `f → V(Λ)` is listed in §6.1 under "This roadmap adds", but KacMoodyPartII §1.2 states it with the same proof

In §6.1 (README line 807) the first item after "This roadmap adds the following" is that the kernel of `x ↦ x v_Λ` is `Σᵢ f θᵢ^(Λᵢ+1)`, with a proof through the Verma module and the commutator formula, and a pointer to KacMoodyPartII §3.2 for a variant "which differs from this map by a power of `v`". An implementer would prove here what the supplier supplies. KacMoodyPartII §1.2 (third item, at its open head) states exactly this map: "the kernel of `f → V(λ)`, `x ↦ x⁻u_λ`, is `Σᵢ f θᵢ^(1+⟨λ,hᵢ⟩)`", by the same route, and its Downstream consumers paragraph lists this kernel among what KLRAlgebras consumes from its 1.2.

Smallest change: move the item above the line "This roadmap adds the following", cite KacMoodyPartII §1.2 for it (the proof sketch can go), and add "the kernel of `x ↦ x⁻u_λ`" to the §1.2 line of the supplier contract.

## C02 — The instance attributed to Khovanov–Lauda II's final section is written with general exponents, and that section is simply laced

In §1.3 (line 388): "Khovanov–Lauda II, final section, has … the instance `tᵢⱼ = τᵢⱼ`, `tⱼᵢ = −τⱼᵢ`, i.e. `Qᵢⱼ(u, v) = τᵢⱼ u^(−aᵢⱼ) − τⱼᵢ v^(−aⱼᵢ)`". The section ("Modifications in the simply-laced case", arXiv:0804.2080v1, p. 15–16) starts from a graph without multiple edges, so the source has only `Qᵢⱼ(u, v) = τᵢⱼ u − τⱼᵢ v`, which is what the quoted polynomial action `(τᵢⱼ x_(k+1) − τⱼᵢ x_k) s_k` gives. Writing "(simply laced)" after "final section" and the exponents as `1` makes the attribution exact; the next item of §1.3 already says "without multiple edges".

## N01 — Kato's theorem in §0.3 carries no locator

The item gives a full proof, so nothing is unsupported, but a reader looking for the source finds none. Khovanov–Lauda I Prop. 3.11 (p. 40–41) states the composition factors and the simple socle for parabolic restrictions; the head, the shifts and the `n = 4`, `m = 2` example are this roadmap's.

## N02 — "Demazure operator" already names a different operator in Tau Ceti

`RootPairing.demazureOperator` (`TauCeti/LinearAlgebra/RootSystem/Weyl/Demazure/Basic.lean`, line 81) is the isobaric operator on `ℤ[M]`, with `Dᵢ² = Dᵢ`; the `∂_r` of §0.1 are the divided differences, with `∂_r² = 0`. One clause in §0.1 saying so would stop a reader from taking one for the other.

## N03 — Four declarations of `Suggested.lean` have no docstring

`demazure_comp_self`, `demazure_braid`, `KLRParameters.IsHomogeneous.isFiltered` and `directSumDecomposition_klrGrading`.

## Earlier findings

- R01 (Kato's isomorphism false for `n = 2`): repaired. §0.3 now reads "`L(n) ≅ (Polₙ₋₁ ⊗_(Λₙ₋₁) k[xₙ]/(xₙⁿ))⟨−n(n−1)/2⟩`, where `Λₙ₋₁` acts … by `e_r(x₁, …, xₙ₋₁) ↦ (−xₙ)^r`" and says the restriction is not an outer tensor product for `n ≥ 2`.
- R02 (`demazure` and `Seq.swap` with `sorry` in a definition): repaired. `demazure` is built from `SymmetricAlgebra.dividedDifference`, `demazure_spec` is proved, and `Seq.swap` has its proof; the file elaborates with `sorry` on theorems only.
- R03 (two owners for `V(Λ)`, `_𝒜f`, `V_𝒜(Λ)`): repaired. Scope: "KacMoodyPartII owns the integrable modules `V(λ)` (its §1.2), the integral form `f_A` and the lattices `V_A(λ)`"; KacMoodyPartII's Scope says it "uses nothing from" this roadmap. See C01 for one leftover item.
- C01 (finite generation only under filtered parameters): repaired, `finite_cyclotomic` has no hypothesis on `P`. C02 (unstated headlines): repaired, the docstring lists each. C03 (description): repaired. C04 ("in the order of Khovanov–Lauda I"): removed. C05 ("built in Layer 2"): now "§0.2". N01 ("optional"): removed, freeness over an arbitrary ring is in Scope. N02 (dated narrative): removed.
- Question on the Serre maps: answered by the new Check of Layer 3, recomputed below.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 Demazure operators | `∂₁(x₁)`, `∂₁(x₁²)`, `∂₁(x₁x₂)`; dot relation on `f` | `1`, `x₁+x₂`, `0`; `∂(x₂f) = −f + x₁∂f`, so `x₁∂f − ∂(x₂f) = f` | holds; Lean `X_mul_demazure_sub_demazure_X` agrees | N02 |
| 0.2 Polynomials over symmetric polynomials | `n = 2`; Lean `n = 0`; zero ring | `1 + q² = q[2]`; rank `1 = 1!`; Mathlib `rank_subsingleton` gives `1`, so `k ≠ 0` needed | ok | none |
| 0.3 idempotent and shifts | `n = 2` | `1 − x₁∂₁ = −∂₁x₂`; `(x₂∂₁)² = −x₂∂₁`; `gdim P₂ = q⁻¹/(1−q²)²`, sum of two shifts `(1+q⁻²)/(1−q²)²` | ok; matches Khovanov–Lauda I §2.2 | none |
| 0.3 Kato, socle and head | `n = 2, m = 1`; `n = 4, m = 2` | top-degree gap `m(n−m)`: `1`, `4`; `[4][3]/[2] = q⁴+q²+2+q⁻²+q⁻⁴` | ok | N01 |
| 0.3 Kato, `n = 4, m = 2` not uniserial | ideals of `H*(Gr(2,4))` | `σ₂ − σ₁₁` killed by `σ₁`, sent to `σ₂₂` by `σ₂`: second socle layer has degrees 2 and 3 | ok | none |
| 0.3 Kato, `m = 1` | coinvariants | `e_r(x₁..xₙ₋₁) = −xₙe_(r−1) = (−xₙ)^r`; `e₁` acts by `−xₙ ≠ 0` vs `0` on `L(n−1)` | ok | none |
| `mem_adjoin_mulLeft_X_demazure_iff` (Lean) | `n = 0`; zero ring | adjoin is `k[x]`, `End_(k[x])(k[x]) = k[x]`; both sides everything | true | none |
| 1.1 Data and presentation | point; `aᵢⱼ = 0`; `A₂`, `t = (1, −1)` | `ψ ↦ ∂` gives `−2`; `ψ²e(ij) ↦ tE₁₁`, `ψy₂ ↦ y₂E₂₁ = y₁ψ`; defect `1`, `−1` | ok; relations match Rouquier 2-Kac–Moody 3.2.1, Kang–Kashiwara (3.2) | none |
| `Q_symm`, `braid` relation (Lean) | `i = j`; `aᵢⱼ = 0`; general | `0 = 0`; `tᵢⱼ = tⱼᵢ`; sums match by `s_symm`; variables `(u, v, u′) = (y_r, y_(r+1), y_(r+2))` | true; `aᵢⱼ = 0 ↔ aⱼᵢ = 0` follows from the symmetrizer | none |
| 1.2 Grading, anti-involution and symmetries | `ψ²` degree; reversal; `d = (1,2)` swap | `2pdᵢ + 2qdⱼ = −2dᵢaᵢⱼ`; Rouquier has `τᵢ ↦ −τₙ₋ᵢ`; degrees `2` vs `4` | ok | none |
| 1.3 Dependence on Q | rescaling on `ψ²`, dot, braid on `e(iji)`; `A₁^(1)` | `κᵢⱼκⱼᵢQ`; `μ⁻¹μ = 1`; `κκμᵢ⁻¹D_Q` both sides; `(s¹¹)²/(t₁₂t₂₁)` invariant | ok; Brundan (2.5) gives `′Q = (tᵢⱼtⱼᵢ)⁻¹Q` | C02 |
| Basis theorem, centre, rank over centre (headline, Lean) | `ν = 0`; `aᵢⱼ = 0`, `ν = αᵢ+αⱼ`; `2αᵢ` | `R(0) = k`; `Mat₂(k[y₁,y₂])` rank `4 = (2!)²`; `|Seq|·Πνᵢ!·n! = (n!)²`; `(1+qᵢ⁻²)(1+qᵢ²)` | ok | none |
| `directSumDecomposition_klrGrading` (Lean) | relations under `IsHomogeneous` | each product of coloured generators homogeneous of the stated degree; spans by `1 = Σe(𝐢)` | true | none |
| Layer 3 freeness, not graded free | `A₂`, `ν = α₁+α₂`, `ν′ = α₁` | `gdim Re(121) = (2+2q+2q⁻¹)/(1−q²)³`; ratio `(2q²+2q+2)/(q²+q)` | ok; see Source issues | none |
| Layer 3 Serre decomposition | `m = 2` all parameters; general degrees | `E₀ψ₁E₁ψ₁ψ₂E₀ = −tE₀`; `E₂ψ₂E₁ψ₂ψ₁E₂ = tE₂`; middle `= (ψ₂ψ₁ψ₂−ψ₁ψ₂ψ₁)e(iji) = t`; `d₁d₀ ∋ ψ₂² e(jii) = 0`; `c_k − c_(k+1) = dᵢ(m−1−2k)` | ok; signs match Rouquier Lemma 3.13 with `n = m+1` | none |
| 4.1 The form by counting diagrams | two and three strands | `q^(−(αᵢ,αⱼ))`; `(1+qᵢ⁻²)`; `s₂` and `(1→3,2→1,3→2)` give `q+q⁻¹` in `A₂`, inverse convention `q+q²` | ok; twist as Khovanov–Lauda II p. 1 and QuantumEnvelopingAlgebras §1.0 at `v = q⁻¹` | none |
| 4.2 Simple modules | conjugate-linearity; `ℂ ⊗_ℝ ℂ` | `Hom(P⟨1⟩,M)_d = Hom(P,M)_(d+1)` gives `q⁻¹`; `ℂ ⊕ ℂ` | ok | none |
| 4.3 Characters | `L(i)∘L(j)`; rank-one operators; self-duality shift | `ij + q^(−(αᵢ,αⱼ))ji`; `soc eᵢL(2) = kx₁` in degree 1; `NH₂/NH₂(x₁,x₂)` in degrees `−2, 0`; `t = −2s` | ok; Khovanov–Lauda I Lemma 2.20, Thm 3.17, Cor 3.19 | none |
| `finite_of_simple`, `exists_eq_smul_id_of_simple`, `linearIndependent_character` (headline, Lean) | `ν = 0`; `ν = αᵢ` | `L = k`, `End = k`, one character; `k[y]`: only simple `k`, `k[y]` itself not simple | true under `IsHomogeneous` | none |
| 5.1 The map γ | `[Res][P(ij)]`; `θᵢ^m` | `(1⊗θᵢ)(θⱼ⊗1) = q^(−(αᵢ,αⱼ))θⱼ⊗θᵢ`; `[R(mαᵢ)] = [m]ᵢ![P(i^(m))]` | ok | none |
| 5.2 The isomorphism | rank one `m = 2`; `A₂`, `2αᵢ+αⱼ` | `P₂` generated in degree `−1`, head `L(2)`; `P(iji) ≅ P(i^(2)j) ⊕ P(ji^(2))` from the Serre case `m = 2` | ok | none |
| `free_finite_laurentK0` (headline, Lean) | `ν = 0` | `K₀ = ℤ[q,q⁻¹]`, rank 1 | true over a field | none |
| 6.1 The integrable module and its integral form | kernel coefficient; `A₂`, `Λ = ϖ₁`, `J = {1}`; `sl₃ ↓ sl₂` | `[Λⱼ+1][0] = 0`; `V_J` has weights `Λ, Λ−α₁`; `2 ⊕ 1` | ok; KacMoodyPartII §§0.1, 1.2, 3.2, 5.2, 6.3, 6.4 say what is cited | C01 |
| 6.2 Cyclotomic quotients, functors | Thm 5.2 through the shifts; `A₁`, `Λ = 2ϖ` | `q_i^(1−n)(q_i⁻²FE ⊕ ⊕q_i^(2k)) = FE′ ⊕ [n]ᵢ`; `q⁻¹(1+q²) = [2]`; `Eᵢ^(2)L(2)` in degree 0 | ok | none |
| 6.2 finite generation for all parameters | general `Q` in `v`; `aᵢⱼ = 0` | leading term `tⱼᵢ v^(−aⱼᵢ)`, all others `q < −aⱼᵢ`; constant unit | Kang–Kashiwara Lemma 4.3(a)(i) applies | none |
| 6.2 filtered family from homogeneous | `B ⊗_(B₀) (M/B₊M) → M`; `M = B/(s)` | split kernel `K` has `K/B₊K = 0`; `B → B/(s)` not injective | ok | none |
| 6.2 non-filtered parameters | `(−3,−3)`, `s²²`; `(−2,−2)`; `aⱼᵢ = −1` | `4d > 3d`; `2d ≤ 2d` filtered; `q = 0`, `pdᵢ < −dᵢaᵢⱼ` filtered | ok | none |
| `finite_cyclotomic`, `projective_cyclotomic`, `rankAtStalk_cyclotomic_eq` (headline, Lean) | `ν = 0`; zero ring; `Λ_(i₁) = 0` | `R^Λ(0) = k`; no primes, vacuous; `e(𝐢) = 0` | true; rank constant since the universal ring is a domain | none |

- Source locators checked against the text: 46 (Khovanov–Lauda I 13, Kang–Kashiwara 12, Rouquier 2-Kac–Moody 9, Khovanov–Lauda II 5, Rouquier Quiver Hecke 4, Brundan 2016 2, Webster 1); all found at the stated places.
- Library declarations opened at the pins: 24, among them `TauCeti/LinearAlgebra/SymmetricAlgebra/DividedDifference.lean:85, 94, 111`, `TauCeti/GroupTheory/Perm/Coxeter.lean:195, 293`, `TauCeti/GroupTheory/Coxeter/Matsumoto.lean:136`, `TauCeti/Algebra/Category/GradedModuleCat/CartanMap/Basic.lean:533, 553, 606`, `TauCeti/Algebra/Category/GradedModuleCat/Idempotent/GradedDimension.lean:173`, `TauCeti/CategoryTheory/GrothendieckGroup/Laurent/Basic.lean:103, 176`, `Mathlib/GroupTheory/Coxeter/Basic.lean:78`, `Mathlib/LinearAlgebra/SymmetricAlgebra/Basis.lean:47`; all exist. The pin has no nilHecke algebra, no divided-difference relations and no algebra `f`.
- Cross-roadmap citations resolved: KacMoody Layer 0; QuantumEnvelopingAlgebras §§0.1, 0.3, 1.0, 1.1, 1.3, 1.3a, 2.3, 4.1 on main; GrothendieckEulerForms §§2.2, 2.6, 4.1, 4.5, 6.1 on main; KacMoodyPartII §§0.1, 1.2, 3.2, 5.2, 6.3, 6.4 at its open head; Foams, KhovanovHomology, TypeAHeckeAlgebras exist on main.
- Dependency check: `depcheck: 41 roadmaps, 335 edges, 0 problem(s)`; no UPWARD or CYCLE line. KacMoodyPartII is an open pull request adding a new roadmap, named in the description.
- Elaboration of `Suggested.lean` at the pins: 17 `sorry` warnings, all on theorems, nothing else. Elaborated types compared with the README; the six dropped `[DecidableEq ι]` binders are on declarations that do not use it.
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `simp` with the definition unfolded, `trivial`) on all 17 sorried theorems: none closes. No padding.
- Pull request title and description read against the head: consistent. No change outside `TauCetiRoadmap/KLRAlgebras/`.

Overlap check: read KacMoodyPartII, QuantumGroupsAtRootsOfUnity (open), QuantumEnvelopingAlgebras, KacMoody, HopfologicalAlgebra (main); `V(λ)`, `f_A`, `V_A(λ)` with their stability are owned by KacMoodyPartII and cited; their freeness in every symmetrizable type is owned here and KacMoodyPartII says so; `f`, `U`, Verma modules are owned by QuantumEnvelopingAlgebras and cited; nothing shared with the others. SchubertGeometry's integral Demazure operators are the isobaric ones, a different object (N02).

Source independence: 46 locators and 6 further passages (the §0.3 Kato proof, the Layer 2 proof route, the Mackey item, the §4.3 injectivity argument, the §6.2 module-structure argument, the `basis_theorem` docstring) compared with 7 sources, none shared beyond formulas and standard names; largest share Kang–Kashiwara, 18 of 48 locators; contents compared with Kang–Kashiwara (its §§2–6 against Layers 0–6): independent, only §6.2 draws on its §§4–6, and Layers 0–5 are ordered by their dependencies, not by Khovanov–Lauda I's sections.

Research link: Layers 2 and 5 are the basis and categorification theorems of Khovanov–Lauda (2009, 2011) and Rouquier (2008, 2012); Layer 6 is Kang–Kashiwara (2012); Brundan–Kleshchev (2009), Lauda–Vazirani (2011) and Webster (2017) build on them. Rests on the README's references and the sources read.

## Not verifiable

- Kashiwara–Miwa–Petersen–Yung Prop. B.1: not read; §6.2 argues without it and Kang–Kashiwara §6 cites it for the same purpose.
- Kleshchev 2005 Ch. 5, Swan 1978, Lusztig 1993: not read; cited for background and for the theorem named in Scope only.
- The two external repositories named under Provenance: not opened; the table of declarations and the statements about what they prove were not checked.
- Ownership against open pull requests was checked through the search tool over their READMEs and by reading KacMoodyPartII, not by reading each.

Automatic checks set aside as false positives: the word "TODO" in §0.1 describes Mathlib's own Coxeter file, which does list Matsumoto's theorem there; five backticked names in the Provenance table are declarations of the external formalization, labelled as such, not names this roadmap claims to declare.

## Source issues

- **Error** in Khovanov–Lauda I (arXiv:0803.4121v2) at Proposition 2.16, printed page 32: the source says the bimodule is a free graded left module, on a basis of sums over all colour sequences; it should be free, and graded projective, since those basis elements are not homogeneous and in type `A₂` the graded dimensions have a non-Laurent ratio; affects a stated result.
- **Misprint** in Khovanov–Lauda I (arXiv:0803.4121v2) at §2.2, printed page 10: the source says the relation `∂_a x_b = x_b ∂_a` holds for `|a − b| > 1`; it should be for `b ≠ a, a + 1`, which includes `b = a − 1`; affects nothing.
- **Misprint** in Khovanov–Lauda I (arXiv:0803.4121v2) at §2.2, printed page 12: the source says `L(i^m)` is nonzero in degrees `0, 2, …, m(m−1)/2`; it should be `0, 2, …, m(m−1)`; affects nothing.

## For the human reviewers

- Licence: the Provenance section maps the layers to `apellis/categorification-lean` and `apellis/lie-lean` (Apache-2.0, per the README); `Suggested.lean` shares the names `KLRAlgebra` and `Rel` with the former. Neither repository was opened.
- Scope: for an arbitrary index set the basis theorem is cited to Rouquier, *2-Kac–Moody algebras* (arXiv:0812.5023, a preprint); the published Rouquier 2012 covers the case the README reduces to.
