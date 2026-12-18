# Review of CyclotomicHeckeAlgebras (pull request #7174 at 1950a4d)
**Verdict:** needs changes

**Summary.** Changes are needed for three P2 findings. First, the Summary's cellular-basis headline leaves out the hypothesis that the parameters are units, which makes it false for `Q = (0, 1)`, `n = 1`. Second, §1.7 states Dipper–Mathas's Morita theorem for `H^f_n` over every commutative ring, but the source proves it for the Ariki–Koike algebra, which is `H^f_n` only when the parameters are units. Third, `Suggested.lean` omits two headlines that can be stated at the pins: Brundan–Kleshchev Corollary 2, and the DJM/AMR cellular basis, which the docstring calls not statable for a reason that a short probe refutes. There are five small corrections and one format note, and nothing is left for a human to decide.

## R01 (P2) — The Summary's cellular-basis headline omits "with the `Q_m` units", and without it the statement is false

A reader who takes the headline as stated would expect a cellular structure with `ℓ`-multipartition cells for any split `f`, including a zero root. In the non-degenerate case `X₁` is a unit, so a zero root of `f` drops out of the quotient. Take `Q = (0, 1)` and `n = 1` over a field. Then `H^f_1 = k[X^(±1)]/(X(X − 1)) ≅ k` has rank 1. But two cells `((1), ∅)` and `(∅, (1))`, each with one tableau, would force rank 2.

§0.4 has the hypothesis ("units in the non-degenerate case", line 259). The Summary bullet at lines 19–22 ("When `f = ∏ (X − Q_m)` splits, `H^f_n` is a cellular algebra over every commutative ring, with cells the `ℓ`-multipartitions") does not. The fix is to add "with the `Q_m` units in the non-degenerate case" to that bullet.

## R02 (P2) — §1.7 cites DM Theorem 1.1 for `H^f_n` with arbitrary parameters, but DM prove it for the Ariki–Koike algebra, which is `H^f_n` only for unit parameters

The first sentence of §1.7 (lines 444–447) applies "Over every commutative ring" with no condition on the `Q_i`. The unit hypothesis appears only in the next clause, for DM Corollary 1.2. DM define `H_(q,Q)(n)` by generators `T₀, …, T_(n−1)` with `(T₀ − Q₁)⋯(T₀ − Q_r) = 0`, and the `Q_i` are arbitrary elements of `R` (DM Introduction, before Theorem 1.1). In that algebra `T₀` need not be invertible. In this roadmap's `H^f_n`, by contrast, `X₁` is a unit, and §0.3 identifies the two only "with the `Q_m` units".

The two algebras differ as soon as a parameter is not a unit. For `Q = (0)` and `n ≥ 1`, the Ariki–Koike algebra is the Hecke algebra of `S_n`, while `H^X_n = 0`. For `Q = (2, 3)` over `ℤ`, `H^f_1 = ℤ[½] × ℤ[⅓]`, which is not even finitely generated. So DM's standard-basis route, which §1.7 asks the ring case to follow, does not apply. The statement may still hold (I checked `Q = (2, 3)`, `q = 1`, `n = 2`: both sides are `ℤ[½]S₂ × ℤ[⅓]S₂` up to a matrix factor over `ℤ[⅙]`), but nothing cited proves it.

The smallest repair is to open the sentence with "Over every commutative ring, with the `Q_i` units (so that `H^f_n` is the Ariki–Koike algebra, §0.3), …".

## R03 (P2) — `Suggested.lean` omits two Summary headlines that can be stated at the pins

**Generic degeneration.** The Summary's "Grading and base change" bullet (lines 32–35) and §1.5 (line 406) state Brundan–Kleshchev Corollary 2: in characteristic 0, the cyclotomic Hecke algebra at `q` not a root of unity is isomorphic to its degeneration. This is ungraded, and it is a statement about the file's own two carriers. The docstring does not mention it; its "not statable" list (lines 49–50) covers only "the grading … and everything graded". It elaborates as written:

```lean
theorem probe_genericDegeneration {k : Type*} [Field k] [CharZero k] (q : kˣ)
    (hq : ∀ m : ℕ, 0 < m → (q : k) ^ m ≠ 1) (J : Finset ℤ) (Λ : ℤ → ℕ) (n : ℕ) :
    Nonempty (CyclotomicHeckeAlgebra k q n (∏ i ∈ J, (Polynomial.X - Polynomial.C ((q : k) ^ i)) ^ Λ i)
      ≃ₐ[k] DegenerateCyclotomicHeckeAlgebra k n (∏ i ∈ J, (Polynomial.X - Polynomial.C (i : k)) ^ Λ i))
```

**The DJM/AMR cellular basis.** The docstring (lines 51–53) calls it not statable because "they lack the combinatorics of multipartitions and standard multitableaux". Three short definitions with real bodies make it statable against `TauCeti.CellularBasis`, which needs only a `Preorder` on the cells:

- a structure `Multipartition ℓ n` (`Fin ℓ → YoungDiagram` with total size `n`);
- the dominance preorder (`le_refl` and `le_trans` are one line each);
- a structure of standard multitableaux (a numbering of the nodes by `Fin n`, monotone in row and column), with `Fintype.ofFinite`.

With these, `∃ c : TauCeti.CellularBasis k (CyclotomicHeckeAlgebra k q n (∏ m, (X − C (Q m)))) StdMultitableau`, with the anti-involution fixing every `T i` and `X r`, elaborates against the pinned libraries (about 25 lines in all). The Jucys–Murphy triangularity needs a `PartialOrder` on tableaux. If you leave it out, say so in the docstring.

The repair is to state both theorems, or, for whichever one you judge not to be a headline, name it in the docstring with the true reason.

## C01 — `δ` points one way in §3.5 and the other way in §4.1

§3.5 (line 666) defines `δ : K₀(R^Λ) → V(Λ)_𝒜`. §4.1 then says "`δ` (§3.5) maps the quasi-canonical basis `Y_λ` … to the classes `[Y(λ)]`" (line 701), and step 2 says "`δ` maps `{Y_λ}` onto `{[Y(L)]}`" (line 722). Both use GDN's `δ : V(Λ)_𝒜 → [Proj(R^Λ)]` (GDN Proposition 4.16), the inverse of §3.5's map. The mathematics is unaffected, but the sentences have the wrong types. Either define `δ` in §3.5 in GDN's direction, or write `δ⁻¹` in §4.1.

## C02 — Several locators do not point where they say

- **BKW §2.6** (Conventions, line 123): the multicharge `Λ = Λ_(k₁) + ⋯ + Λ_(k_ℓ)` is BKW §2.4, equation (2.6). §2.6 is "The elements `ψ_w`".
- **BKW §5.8** (§2.3, line 501): the arXiv version cited has only §§1–4. The degenerate analogue is stated, without proof, in BKW's introduction.
- **BKW Lemmas 3.12–3.13** (line 499): 3.13 is a Proposition on degree differences. `deg 𝔱 + codeg 𝔱 = def(α)` is Lemma 3.12, with Lemma 3.11.
- **Brundan's Theorem 1** (References, lines 914–915): the entry calls it "the level-one case". Brundan, *Centers*, Theorem 1 is the centre theorem for every level; the level-one remark comes just before it.

The description's sentence that all other locators were checked against the arXiv sources should be revisited once these are fixed.

## C03 — Two of the docstring's "not statable" reasons are inaccurate

The Morita reduction (line 54, README §1.7) does not use the idempotents `e_α` given as the reason. It is a Morita equivalence between the file's own carriers, so either state it or give the real obstacle.

The docstring also says Layers 3–4 "lack the integrable module `V(Λ)` of KacMoodyPartII §1.2 … as declarations" (lines 56–58). KacMoodyPartII's `Suggested.lean` on main declares it as `IrreducibleIntegrable`. Say "as Tau Ceti declarations: KacMoodyPartII's `IrreducibleIntegrable` is in a roadmap module, which this file cannot import".

## C04 — §1.1's "decomposition … into tensor products" for a disjoint union of quivers is a matrix algebra over the tensor product, not the tensor product

For a disjoint union of full subquivers, `R(ν₁ + ν₂)` is a matrix algebra over `R(ν₁) ⊗ R(ν₂)`, with size the number of shuffles. Tau Ceti's `TauCeti.RepresentationTheory.KLR.DisconnectedColours`, which §1.1 extends, identifies `R(α_c + α_d)` with `M₂(k[y₁, y₂])`, not with `k[y₁] ⊗ k[y₂]`. Rouquier's sentence that §1.1 cites (§3.2.4, last paragraph) is literally false for fixed `n` (see Source issues). §1.7 needs only the resulting Morita equivalence. Would you state the target at lines 311–314 as that isomorphism (or as the Morita equivalence)?

## C05 — The Summary's "For `J = q^(ℤ/eℤ)`" does not specialise the finite-`J` theorem when `e = 0` or in the degenerate case

At lines 30–31, `q^ℤ` is infinite for `e = 0`, while the theorem above it requires `J` finite. In the degenerate case `J` is the image of `ℤ/eℤ` in the prime field, not `q^(ℤ/eℤ)`. §1.4 (lines 385–389) has the right form: "`J` a finite subset of `q^I` (resp. of `I`) that satisfies the hypothesis".

## N01 — §3.4 uses LaTeX `\overline{…}` inside code spans

At line 620 (`\overline{V(Λ)₀}`) and line 643 (`\overline{M_λ}`). House style is Unicode, e.g. `V(Λ)₀‾` or "the image of `V(Λ)₀` under the bar involution".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.1 relations, Check | `n = 2` | `TX₂ − X₁T = (q−1)X₂` derived from `TX₁T = qX₂`, `T² = (q−1)T + q`; `T⁻¹ = q⁻¹T + q⁻¹ − 1`; matches Rouquier §3.1.4 | holds | none |
| 0.1 automorphism `T_r ↦ T_(n−r)`, `X_r ↦ X_(n+1−r)⁻¹` | relation `T_sX_(s+1)⁻¹T_s` | equals `qX_s⁻¹`, using `X_(s+1)⁻¹ = qT_s⁻¹X_s⁻¹T_s⁻¹` | holds | none |
| 0.2 polynomial representation, Check | `s₁x₂·(1⊗1)`; general `g⊗w` | `x₁⊗s₁ + 1⊗1` both ways; `∂(x_(r+1)g) = g + x_r∂g` gives the relation | holds | none |
| 0.3 `CyclotomicHeckeAlgebra.exists_basis` | `f = 1`; `n = 0, 1`; `ℓ = 2, n = 2` | `n ≥ 1`: empty index set and `H = 0`; `n = 0`: one index and `H = k`; rank `2²·2! = 8` | holds | none |
| 0.3 level one (`TypeAHeckeAlgebra`) | relations under `T ↦ vT`, `X ↦ cJ` | `(vT−v²)(vT+1) = v²(T−v)(T+v⁻¹) = 0`; `(vT)(cJ_r)(vT) = v²cJ_(r+1)`; `X₀ − c ↦ 0`; both sides rank `n!` | holds | none |
| 0.3 level one, degenerate | `s_ix_(i+1)` against `x_is_i + 1` in `kS_n` | `(i,i+1)(t,i+1) = (t,i)(i,i+1)` gives equality; `x₀ ↦ c` | holds | none |
| 0.4 eigenvalue lemma (both Lean forms) | `ℓ=1`, `n=3`, trivial module; `c_j = 0`; `Λ = 0` | `X₃ = q²`, the residue of `(1,3)`; zero roots drop out (`X₁` a unit); `f = 1` gives `H = 0` | holds | none |
| Summary cellular bullet | `Q = (0,1)`, `n = 1` | `H^f_1 ≅ k`, rank 1; two cells force rank 2 | false without units | R01 |
| 1.1 parameters, braid Check | `i→j`; `i⇄j` | `Q_ij = v−u`, defect `−1`; `⇄`: `2y_(r+1)−y_r−y_(r+2)`; BK (1.14)–(1.15) agree | holds | none |
| 1.1 disjoint union | two isolated colours | Tau Ceti: `R(α_c+α_d) ≅ M₂(k[y₁,y₂])`, not `k[y₁]⊗k[y₂]` | matrix algebra | C04 |
| 1.2 Check | `q` of infinite order | `T₁` acts by `q` on `T₁+1` (`X₂ = q`) and by `−1` on `T₁−q` (`X₂ = q⁻¹`) | holds | none |
| 1.3 sign conventions | BK (1.12)–(1.15) against Tau Ceti `Rel` with `quiverParameters` | same `ψy` relation, same `ψ²` for `→`, `←`, `⇄`; same braid defect | matches | none |
| 1.4 BK isomorphism (Lean) | `n=0`; `n=1`; `Λ=0`; `J=∅`; Check `J={1}` | `k≃k`; CRT `k[X]/f ≅ ⊕k[y]/y^(Λ_j)`; `0≃0`; `0≃0`; `J={1}`: dims 2 and 0, excluded by the hypothesis | holds | none |
| 1.5 Check | `e=2`, `Λ₀`, `α₀+α₁` | `k[T]/(T+1)²`; `e(1,0)=0`, `y₁e(0,1)=0`, `y₂²e(0,1)=0` from `ψ²e(0,1)=0`; gdim `1+t²` | holds | none |
| 1.6 Check | `e=2`, `n=3` | contents `(3)`: `2α₀+α₁`; `(2,1)`: `α₀+2α₁`; `(1³)`: `2α₀+α₁`; cores `(1)`, `(2,1)` | holds | none |
| 1.7 Morita | `Q=(0)`; `Q=(2,3)` over `ℤ`, `q=1`, `n=2` | Ariki–Koike `≠ 0` vs `H^X_n = 0`; `(2,3)`: both sides `ℤ[½]S₂ × ℤ[⅓]S₂ ×` a matrix algebra over `ℤ[⅙]` | source does not cover | R02 |
| 2.3 Check | `ℓ=1`, `e=2`, `(2)`, `(1,1)` | deg 1, 0; codeg 0, 1; `def(α₀+α₁) = 1 − 0 = 1` | holds | none |
| 2.4 unitriangularity | HM Lemma 2.13(c) | `d_λμ ≠ 0` only if `λ⊵μ`; README says "unless `λ⊵μ`" | matches | none |
| 2.5 Check | `(2)`, `(1,1)` | `q² + 1`; trace degree `−2def = −2` pairs degrees 0, 2 | holds | none |
| 3.1 `ι′` | `KEK⁻¹`, `[Eᵢ,Fⱼ]` | `q^(aᵢⱼ)` recovered; `[ι′Eᵢ,ι′Fᵢ] = (K⁻¹−K)/(q⁻¹−q)·`, GDN (3.5) | holds | none |
| 3.1 Check | `A₁`, `Λ=2ϖ` | GDN `q^(1−2)(1+q²) = [2]`; KLR `q⁻¹(1+q²) = [2]` | holds | none |
| 3.2 Check | `e=2`, level one | addable 1-nodes `(1,2)`, `(2,1)`, `d^B` 0 and 1, giving `M_(2) + q⁻¹M_(1,1)` | holds | none |
| 3.3 Check | `e=2`, sizes 2 and 3 | `(+,+)` gives `(1,1)`; from `(1,1)`: `f̃₀ → (1³)`, `(+,−)` with `f̃₁ → (2,1)` | holds | none |
| 3.4 `def(α)` exponent | general word | `Σ_k(1−(Λ−β_(k−1),α_(i_k))) = −(Λ,α)+(α,α)/2 = −def(α)` | holds | none |
| 3.4 Check | `e=2`, `α₀+α₁` | `F₁F₀v = S_(2)+q⁻¹S_(1,1) = (q+q⁻¹)D`; `Y = q·`canonical `= (1+q²)D` | holds | none |
| 3.5 / 4.1 `δ` | GDN Proposition 4.16 | §3.5 `K₀→V`; §4.1 `V→K₀` | notation clash | C01 |
| 3.6 against GDN Thm 5.10, Cor 5.11 | statement | head, complete set, `◁` triangularity, self-duality; `a_λμ` lex-triangular | matches | none |
| 4.1 labels step | coefficient comparison | `q^m[Ḋ(ν)] = [Ḋ(μ)] + Σ_(λ<μ)a[Ḋ(λ)]` gives `ν=μ`, `m=0`, `a=0` | holds | none |
| 4.1 Check | `e=2`, `α₀+α₁` | `[Y((1,1))] = (1+q²)[Ḋ]`; `e(1,0) ∈ K_α` since `Λ₁ = 0` | holds | none |
| 4.2 Check | `e=2`, `n=2` | `d_((1,1),(2)) = q ∈ qℤ[q]`; `S((2)) ≅ S((1,1))⟨1⟩` | holds | none |
| 4.3 against GDN Thm 5.17 | statement | `[S(μ):Ḋ(λ)]_q = Σ_ν a_λν d_νμ`, `a_μμ = 1`, `a = 0` unless `λ⊴μ` | matches | none |
| BK Cor 2 (Lean probe) | probe statement | elaborates against `CyclotomicHeckeAlgebra`, `DegenerateCyclotomicHeckeAlgebra` | statable, absent | R03 |
| DJM cellular basis (Lean probe) | three definitions and the statement | elaborate (`sorry` warning only) | statable, absent | R03 |
| Summary `J = q^(ℤ/eℤ)` | `e = 0` | `q^ℤ` infinite; the theorem needs finite `J` | imprecise | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | KLRAlgebras §§1.1–1.2, §6 | yes (main) | yes | Rouquier signs, `ω`, `R^Λ(ν)` |
| Conventions, 0.1 | AffineHeckePolynomialRepresentations §1.2 | yes | yes | `A_N` over `ℤ[v^(±1)]`, `t = v²`, basis `X^λT_w` |
| 0.3 | TypeAHeckeAlgebras §1.1 | yes | yes | basis `basisTw`, rank `n!` |
| 0.4, 2.1 | TemperleyLieb §5.1 | yes | yes | classification of simples over a field |
| 1.1, 1.5, 2.2 | KLRAlgebras §1.2 | yes | yes | grading for homogeneous parameters |
| 1.3, 1.5, 1.6, 2.5, 3.5, 4.1 | KLRAlgebras §6.2 | yes | yes | finite generation, freeness over PIDs, `V_𝒜(Λ) ≅ K₀`, gdim formula |
| 1.6 | SymmetricGroupBlocks Layer 0, §2.2 | yes | yes | cores; Nakayama |
| 2.3, 3.3 | SymmetricGroupBlocks Conventions, Scope | yes | yes | `p`-restricted; Murphy cell module `= S_λ` |
| 3.6 | SymmetricGroupBlocks §1.5 | yes | yes | `D_λ = soc S^λ`, head of `S_λ` |
| 3.1 | KLRAlgebras §§6.1–6.2 | yes (main) | yes | `V_𝒜(Λ) ≅ K₀(R^Λ)`, `v = q⁻¹`, `Fᵢ` unshifted, `Eᵢ` shifted, `K_y` by `q^(−⟨Λ−β,y⟩)`; `A₁` Check `q⁻¹(1+q²) = [2]`; `V_I(Λ)` for infinite `I` |
| 3.1, 3.2 | KacMoodyPartII §§1.2–1.3 | yes | yes | uniqueness of `V(λ)`; complete reducibility |
| 3.1 | QuantumEnvelopingAlgebras §1.1 | yes | yes | presentation |
| 3.2 | KLRAlgebras §6.1 | yes | yes | arbitrary index sets |
| 3.3 | KacMoodyPartII §0.3, §3.2, §4.1, Conventions | yes | yes | tensor rule; `B(λ)`; Joseph's uniqueness |
| 3.4 | KacMoodyPartII §1.4, §§5.3, 5.5 | yes | yes | form; `G_Λ(b)`; bar invariance, `κ(G(b))u_λ` |
| 3.4 | QuantumEnvelopingAlgebras §1.2 | yes | yes | GDN's `Δ` is QEA's `Δ^op` |
| 3.4 | GeometricKLRAlgebras §3.6 (#7184 head) | yes | yes | `𝐁 = {G(b)}` in every symmetric type |
| 4.1 | GeometricKLRAlgebras §6.2, §6.1, §5.4, Conventions (#7184 head) | yes | yes | parameters agree; infinite quivers degree by degree |
| 4.1 | KacMoodyPartII §5.3 | yes | yes | lower global basis |

- Source locators checked against the text: about 85, in BK (15), Rouquier *2-KM* (9), BKW (9), GDN (22), HM (12), LM (2), Brundan *Centers* (4), DM (7), AMR (4), VV §3.3(c) and Rouquier *QH* after Cor. 5.12 (arXiv versions); four were off (C02).
- Library declarations opened at the pin: `TauCeti.KLR.Parameters` and `Parameters.Q`, `QuiverHeckeAlgebra.Rel`/`e`/`y`, `braidPolynomial`, `CyclotomicQuiverHeckeAlgebra` with `mkAlgHom` and `lift`, `TypeAHeckeAlgebra`, `jucysMurphy`, `jucysMurphy_succ`, `CellularBasis`, `IsJucysMurphyFamily`, `LaurentK0`, `gradedFiniteProjectiveModulesExactStructure`, `GradedModuleCat`, `StandardYoungTableau`, `permCoxeterSystem`, the module `DisconnectedColours`. No affine or degenerate affine Hecke algebra exists in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 36 (main, and GeometricKLRAlgebras at #7184 head `aec89ba`).
- Automatic checks: every check passed. Dependency check output: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`.
- Elaboration: `lake env lean` of `Suggested.lean` gives 10 `sorry` warnings and nothing else. `#check @` on the 10 theorems matched the README statements. The two "looks dropped `[CommRing k]`" leads are false: the eigenvalue lemmas bind their own `[Field k]`.
- One-tactic padding probe: none of the 10 theorems closes by `simp`, `rfl` or one library lemma. Each is a basis theorem, an isomorphism or the eigenvalue lemma. No padding.
- Downstream use: BK isomorphism in Rouquier's form, 9 clauses: field and `q ≠ 1` → hypotheses; `J`, `c`, `Λ` → hypotheses; quiver → `quiverDatum`, `quiverParameters` (§1.1); `R^Λ_n` → `TauCeti.KLR.CyclotomicQuiverHeckeAlgebra`; `H^f_n` → `CyclotomicHeckeAlgebra` (§0.3); eigenvalue hypothesis → `IsNilpotent`, sufficient condition `isNilpotent_aeval_prod` (§0.4); `e(𝐢)`, `y_r` → `QuiverHeckeAlgebra.e`/`y`; route → §§1.2–1.3, KLRAlgebras §6.2.
- Downstream use: graded Ariki theorem (§4.1), 10 clauses: char-0 field → hypothesis; `Γ_e`, `Λ` → Conventions, §1.1; `R^Λ_α` → KLRAlgebras §6.2; `δ` and its dual → §3.5 with §3.1; `Y_λ`, `D_λ` → §3.4; `RPar_α` → §3.3; `Ḋ(λ)` → §3.6; projective covers → KLRAlgebras §6.2/§4.2, GeometricKLRAlgebras §6.1; Varagnolo–Vasserot input → GeometricKLRAlgebras §6.2; transport → §1.3, §3.4. Graded decomposition numbers (§4.2), 5 clauses: `[S(μ):Ḋ(λ)]_q` → §2.4; `S(μ)` → §2.3; `Ḋ(λ)` → §3.6; `d_λμ` → §3.4; route → §§3.5, 4.1. Every clause has a provider.

Overlap check: read KLRAlgebras, TwoKacMoodyAlgebras, SymmetricGroupBlocks, GeometricKLRAlgebras, TensorProductAlgebrasAndKnotHomology; nothing shared. KLRAlgebras excludes the BK isomorphism and Hu–Mathas bases from its scope, GeometricKLRAlgebras names this roadmap as their owner, and the generic affine Hecke algebra over `ℤ[v^(±1)]` stays with SmoothRepresentationsOfLocalGroups SR.1.5 through AffineHeckePolynomialRepresentations §1.2, which §0.1 consumes.

Source independence: 21 passages compared with 11 sources; none shared beyond forced formulas and definitions. The largest share is GDN, about 69 of about 200 locator mentions. Contents compared with GDN §§2–5: independent. Layers 0–2 rest on BK, DJM/AMR, BKW and HM, and the order of Layers 3 → 4 is forced by §4.1's needs on §§3.4–3.6.

Research link: Layers 1–4 build Brundan–Kleshchev's block isomorphism (2009) and graded decomposition numbers (2009), the Hu–Mathas graded cellular bases (2010) and the graded form of Ariki's categorification theorem (Ariki 1996, the LLT conjecture). This rests on the README's Summary and GDN §§5.1–5.5, which I read.

Scope: mainstream mathematics — headline targets in Brundan–Kleshchev, Invent. Math. 178 (2009); Brundan–Kleshchev, Adv. Math. 222 (2009); Brundan–Kleshchev–Wang, J. reine angew. Math. 655 (2011); Hu–Mathas, Adv. Math. 225 (2010); venues verified from arXiv journal references and Crossref.

## Not verifiable

- Ariki–Koike Theorem 3.10, DJM Theorem 3.26, Ariki 1996 Theorem 4.4, Brundan–Kleshchev *Schur–Weyl duality* Lemma 3.5, Lusztig's book §§14.4, 24.1, 27.3: the README cites them only through DM §2, GDN Theorem 5.1, Brundan *Centers* §3 and GDN §§3.3, 3.7, which I checked. The primary texts were not fetched.

## Source issues

- **Error** in Rouquier2KM at Corollaries 3.17 and 3.20, printed pp. 30–31: the source says the cyclotomic quotients are isomorphic for any finite `I` and positive `d`; it should assume every eigenvalue of every `X_r` lies in `I` (fails for `I = {1}`, `d = 1`, `n = 2`: dimensions 0 and 2); affects a stated result.
- **Error** in Rouquier2KM at §3.2.4, last paragraph, printed p. 29: the source says `H_n(Γ) = H_n(Γ₁) ⊗ H_n(Γ₂)` for a disjoint union; it should be a sum over `n₁ + n₂ = n` of matrix algebras over `H_(n₁)(Γ₁) ⊗ H_(n₂)(Γ₂)` (`n = 1`: `k[x]²` versus `k[x, y]`); affects a stated result.

## For the human reviewers

- none
