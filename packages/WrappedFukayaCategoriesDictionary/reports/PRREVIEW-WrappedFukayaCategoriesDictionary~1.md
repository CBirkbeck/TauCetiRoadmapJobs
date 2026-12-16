# Review of WrappedFukayaCategoriesDictionary (pull request #6552 at 45a2268)

**Verdict:** needs changes

**Summary.** The mathematics I sampled holds up. That covers fifteen sections read against their sources, every recomputed Check, the three Weinstein theorems including their "every metric" claims, and the inertia-index and microstalk normalizations. Two things block. First, §5.3 and §10.2 build stable normal polarizations and the microsheaf category of a contact manifold from a contact embedding into `ℝ^(2N+1)` and the symplectic normal bundle of a contact submanifold, and no target or citation covers either. Second, the Scope sentence saying that no roadmap states `U/O` is false. Two small ownership corrections follow.

## R01 (P2) — §5.3 and §10.2 rest on contact embeddings and contact normal bundles that nothing states or cites

§5.3 (README lines 797–802) defines a stable normal polarization of a co-oriented contact `V` as a section of the Lagrangian Grassmannian of "the stable symplectic normal bundle of `V` in some `ℝ^(2N+1)`". §10.2 (lines 1548–1551) then says "Embed `V` in the standard contact `ℝ^(2N+1)` … and thicken along `σ` to `V^σ`", and defines `μsh_(V;σ) = μsh_(V^σ)|_V` from that thickening. Three inputs are used here as if supplied:
- the existence of a contact embedding `V ↪ ℝ^(2N+1)` for large `N`;
- the symplectic normal bundle of a contact submanifold;
- the identification of a neighbourhood of `V` with a neighbourhood of the zero section of that bundle.

The only supplier §5.3 names is ContactGeometry §5.1, and that section states the conformal symplectic normal bundle of *isotropic* submanifolds only. ContactGeometry Layers 4–5, which §10.2 cites, have neighbourhood theorems for isotropic and Legendrian submanifolds (§§5.2, 5.4) but none for contact submanifolds and no embedding theorem. NS20 §9.1 gets the embeddings from Gromov's h-principle for contact embeddings. The README cites NS20 §9.1 for independence of the embedding, but never for existence or for the normal-bundle identification.

As written, a reader cannot build `V^σ`, so `μsh_(V;σ)` and the Prove item of §10.2 have no defined object under them. This is exactly what the "No gaps" rule of the repository README forbids.

Smallest repair:
- Add to §5.3 a target defining the symplectic normal bundle of a contact submanifold `V ⊆ (Y, ξ)`. It is the `dα`-orthogonal of `ξ_V` in `ξ|_V`, with the same independence of the defining form as ContactGeometry §5.1. Alternatively, add it as a supplier section at the end of ContactGeometry Layer 5.
- Add two cited facts: contact embeddings into `ℝ^(2N+1)` exist and form an arbitrarily highly connected space as `N` grows (NS20 §9.1, the h-principle); and a neighbourhood of a contact submanifold is contactomorphic to a neighbourhood of the zero section of its normal bundle.
- Alternatively, take the intrinsic form as the definition: a section of `LGr(ker η ⊕ ℝ^(2n))`, which NS20 Lemma 9.1 shows equivalent. The embedding description and the thickening then become cited remarks, and §10.2's construction states them as cited facts.

## R02 (P2) — The Scope claim that "No roadmap states" `U/O` is false

Scope and ownership (lines 1786–1789) says that `U/O`, `B(U/O)`, `Pic(C)`, its deloopings and the Maslov map are stated here and that "No roadmap states them". On main, HomotopySpheres §4B.1 constructs the stable homogeneous spaces of the real Bott chain, `U/O` among them, with their finite-dimensional comparison maps.

A reader who trusts the sentence will not know that a second construction of the space exists, and the sentence misreports the repository. Neither HomotopySpheres nor any other roadmap states `B(U/O)`, the infinite loop structure on `U/O`, `Pic(C)` or the Maslov map, so a narrower sentence is true.

Repair: say that no roadmap states `B(U/O)`, the infinite loop structure on `U/O`, `Pic(C)`, its deloopings or the Maslov map, and say nothing about the space `U/O` itself, or name HomotopySpheres §4B.1 as its other construction.

## C01 — §1.5 lacks the canonical largest critical part that stop removal needs

GPS24a Definition 1.7 (printed p. 9) records that a mostly Legendrian `𝔣` has a canonical largest `𝔣^crit`, its smooth Legendrian locus. Theorem 1.20 (stop removal), named in §6.6 and in Downstream consumers, localizes at the linking disks of `(𝔤 ∖ 𝔣)^crit` for that choice. §1.5 (lines 235–240) defines only the existence of some decomposition.

Add a Prove item. If `𝔣` is mostly Legendrian, the set of points near which `𝔣` is a Legendrian submanifold is open in `𝔣` and contains `𝔣^crit` for every decomposition. Its complement is then closed and lies in every `𝔣^subcrit`, so the pair is the largest decomposition. The proof is three lines.

## C02 — The complexification `c : ko → ku` belongs in GeneralizedCohomology

§5.4 (lines 845–850) builds `c` from the bipermutative functor `O(r) ⊂ U(r)` through the Γ-space machine, and Scope (lines 1775–1776) records it as built here. GeneralizedCohomology §5.4 builds `ko` and `ku`, and it already uses `Σ⁴c` in `kspComplexForget` (its line 3583) without constructing `c`.

The repository README says that what is missing and belongs to another roadmap is added there in the same pull request and cited. Move the construction into a supplier section at the end of GeneralizedCohomology's Layer 5 and cite it from §5.4. The definition of `B(U/O)` stays here.

## Verified sound

| target | test | computed value | verdict |
|---|---|---|---|
| §1.2 ideal boundary | HS26 §2.3 p. 10; line `{y = 1}` in `ℂ` | `λ` restricts to `−½dx`; `Z` has `∂_y`-component `½`, so not cylindrical | holds |
| §3.5 convex completion | GPS20 Prop. 2.25, Remark 2.30, Lemmas 2.31–2.32; GPS24a §1.1 | `α = 1` completion of `T*Bⁿ` is `T*ℝⁿ`, an open sector, as cited | holds |
| §4.3 product stops | GPS24a (1.5), (1.9) | product stop and relative cores match; core of product is product of relative cores | holds |
| §5.1 Maslov coverings | Sei00 §2b, Lemmas 2.2–2.3; `S²` | `2c₁ = 4`: 4-fold covering exists, `∞`-fold does not | holds |
| §5.2 grading data | GPS24b §5.3; Klein-bottle zero section | `2w₁ = 0`, so ℤ-graded; torsor over `S¹` is `ℤ ⊕ ℤ/2` | holds |
| §5.3 polarizations | `S²`; contact elements `ℝ² × ℝP¹` | `2c₁ = 4 ≠ 0`; `g(θ+π) = −g(θ)` impossible for nowhere-zero `g` | holds (see R01) |
| §6.4 wrapping categories | GPS20 Def. 3.25, Lemma 3.26; GPS24a Lemma-Def. 2.28; AS10 Lemma 3.12 | `c(L_t)∘c(L′_t) ∈ HF(L′₁, L₀)`; `m₂(a, c) ∈ HF(L₁, K)` | holds |
| §6.6 linking disks | GPS24a §§5.2–5.3; `(ℂ, {±1})` | ends `e^(±iε)` slide to `±i` avoiding stop; disk isotopic to `iℝ` | holds |
| §6.8 open sectors | GPS24b §5.2 poset relabelling | `p < p′`, `HF⁰(L_(p′), L_p)`, isotopy inside `X_(p′)`: consistent | holds |
| §8.1 Lefschetz fibrations | Sei01 §(2a)–(2b); GiP17 Defs. 1.4, 1.8, 1.9, 6.3, Prop. 6.2; GPS24a fn. 5 | `z²`: cycle `{±1}`, thimble `[−1, 1]`; `Σz_j²`: fibre `T*S^(n−1)`, real sphere | holds |
| §8.2 Fukaya–Seidel | GPS24a Def. 8.19, Prop. 8.20, Cors. 1.17, 1.27; `z³ − 3z` | critical values `∓2`; cycles `{0, √3}`, `{−√3, 0}` share `0`: directed `A₂` | holds |
| §9.1 sections with supports | Gui23 §1.1, (1.1.5) and triangle after it | `(RΓ_{0} k_ℝ)₀ = fib(k → k²) = k[−1]`; `H⁰_Z = 0`, `H¹_Z = k` | holds |
| §9.2 microsupport | Gui23 Def. 1.2.1, Ex. 1.2.3; GPS24b §4.3, fn. 8 | `k_[0,∞)`: `ξ ≥ 0` (inward); `k_(0,∞)`: `ξ ≤ 0` (outward) | holds |
| §9.3 prescribed microsupport | Gui23 Notation 1.2.2; NS20 §6, Remark 6.1 | empty subset of `T*M` gives `0`; of `S*M` gives `Sh_(0_M) ∋ k_M` | holds |
| §9.4 inertia index | Gui23 (1.4.3); `φ = ∓x²/2` | `ab + bc − ca`: eigenvalues `½, ½, −1`, `τ = +1`; `ab − bc − ca`: `1, −½, −½`, `τ = −1` | holds |
| §10.3 complex microstalks | CKNS Defs. 2.1, 2.3, 6.12, Ex. 2.2, Lemma 3.7, Def. 3.8, Cors. 1.2–1.3, 5.11, Prop. 6.9 | `ω⁻¹(k₀) = k[1]`; line in `ℂ²`: `ω⁻¹(k_N[1])[−2] = k`, perverse | holds |
| `IsWeinstein.skeleton_eq` | `ω`-limit argument, pointwise metric | `φ` strictly increases off zeros for any inner-product family; limit set is one zero | holds |
| `IsWeinstein.exists_isotropic_immersion` | continuous metric gives `HA + AᵀH ≻ 0` | linearization hyperbolic, stable dimension = Morse index; `T*S¹`: indices `0, 1` | holds |
| `IsWeinstein.isClosed_subcritical` | index bound and exit-point route, no continuity | eigenvalues `½ ± μ` give `dim V₊ ≥ n`, so index `≤ n`; exit limit lies on cocore | holds |
| `inertiaIndex_modEq` | radical map `(a, b, c) ↦ (b + c, a + c, a + b)` | inverse `½(x₂ + x₃ − x₁, …)` checked; signature ≡ rank = `3n − dim rad` | holds |
| `inertiaIndex_eq_signature_lerayForm` | Tau Ceti `lerayGraphForm = ½B(y, Ty)`, `T = −proj` | `(ℝe₀, ℝe₁, ℝ(e₀+e₁))`: `τ = −1`, Leray `−c²/2`; swapped: `+1`, `+c²/2` | holds |
| §9.5 integral shift | `k_N`, `n = 2`, `c = 1`, `φ₀` of Gui23 Ex. 1.4.5 | `τ(ℝ∂_ξ, ℝ∂_x, ℝ(∂_x + 2∂_ξ))`: eigenvalues `−2, 1 ± √3`, so `−1`; `τ = c − n`, shift `0` | holds |
| §9.5 zero-section stalk | `φ = Σx_i²/2`; `k_ℝ` with `−x²/2` | `τ = −n`, `d_p = 0`, shift `0`; `k[−1][1] = k` | holds |
| DGAInfinity §2.5 (added) | DG functor out of `A ⊗ B`; Lyu15 §0.25, (0.10) | `(id⊗g)(f⊗id) = (−1)^(|f||g|)(f⊗id)(id⊗g)`; odd degrees differ by `2f⊗g` | holds |
| EnhancedDerivedSheaves E2.10 (added) | HTT A.3.7.6, 5.5.3.6; two-point discrete space | empty open set gives `Δ[0]`; core alone misses equivalences (2 vs 3 arrows) | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§1.1, 1.3, 3.1, 3.5, 8.1 | DGFloer §§6.0, 6.2, 6.3 | yes | yes | `ι_X ω = df`; completion of an abstract Liouville domain; cotangent structure |
| §§1.2–1.4, 2.2, 2.3, 4.1, 6.6, 8.1, 10.3 | ContactGeometry §1.2, Layer 2, §§2.2, 3.2, 4.1, 4.3, 5.3, 5.4, 5.6, 6.4 | yes | yes | §6.4 is the `ω = −dλ` sign adapter |
| §1.3 | ContactGeometry §2.2 | yes | yes | a vector field whose flow preserves `ξ` is `X_(α(X))`: the correspondence of `1`-linear functions with contact vector fields |
| §§5.3, 10.2 | ContactGeometry §5.1, Layers 4–5 | yes | no | isotropic submanifolds only; no contact normal bundle or embedding (R01) |
| §§1.5, 5.1, 6.1, 8.1, 9.5 | CotangentLagrangian §§1.2, 2.2, 2.3 | yes | yes | |
| §§2.1, 6.1–6.3 | HeegaardFloer §§1.0a, 4.1, 5.1, 5.2 | yes | yes | stable manifolds of hyperbolic zeros; cylindrical exact pairs |
| §6.2 | HeegaardFloer §§4.1, 5.1, 5.2 | yes | yes | compatible `J` (§4.1); cylindrical `J` with `dρ∘J = −λ` on the end (§5.1); exact strips (§5.2) |
| §§5.2, 6.2, 6.3, 6.5, 8.2 | FukayaTheory Conventions, FK1.1, FK2.1, FK2.1a, Layer 9 | yes | yes | input order and `ι_(X_H) ω = −dH` recorded |
| §6.2 | HamiltonianFloerOperations §2.2 | yes | yes | |
| §2.1 | MorseTheory §§1.2, 3.2 | yes | yes | |
| §§2.1, 2.2 | CerfTheory §§3.1, 3.2 | yes | yes | |
| §§2.2, 3.5 | GeometricTopology §1.3 | yes | yes | |
| §§5.1, 5.2, 5.4 | CharacteristicClasses §3.2; AlgebraicTopology §8.8c | yes | yes | |
| §5.4 | CalibratedGeometry §5.2 | yes | yes | `U(n)/O(n)` and the unoriented comparison |
| §5.4 | TopologicalKTheory T1.6a | yes | yes | stable Grassmannians `BO`, `BU` |
| §§5.4, 10.1, 10.2 | GeneralizedCohomology §§2.4, 2.8, 2.11, 4.0, 4.5, 5.4 | yes | yes | `ko`, `ku` there; `c` built here (C02) |
| §9.1 | TopologicalSheafCohomology §0.1; Hyperfunctions §0.1 | yes | yes | |
| §§9.1, 10.1, 10.2 | EnhancedDerivedSheaves E0.5, E0.8, E1.3, E1.4, Layer E2 | yes | yes | essential smallness rests on the HTT remark cited beside E0.8 |
| §10.1 | EnhancedDerivedSheaves E2.10 (added) | yes | yes | sheafification through E3.2; E3 does not depend on E2, no cycle |
| §§6.5, 6.7, 6.8, 8.2 | DGAInfinity §§2.3, 2.4, 5.2, 5.5, 7.3 | yes | yes | |
| §7.1 | DGAInfinity §2.5 (added) | yes | yes | Lyu15 locators already in this README |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | yes | hearts |
| Scope | SchemeAndStackFoundations §1.18; LogicAndDefinabilityInNumberTheory §6.3 | yes | yes | non-ownership statements accurate |

- 40 sections in 10 layers; 9 Lean declarations: 4 definitions or structures, 5 theorems.
- Elaboration of `Suggested.lean`: exit 0, five `sorry` warnings and nothing else.
- One-tactic probe (`rfl`, `trivial`, `simp`, `aesop`, `omega`, `decide`): none of the five theorems closes.
- Sample: 15 sections read at their locators. I also checked GPS24b §§4.3–4.4, Gui23 §§1.2–1.4, NS20 §9.1, Eli18 (L1) and HTT 5.3.4.15, 5.3.5.4–5.3.5.5 and 5.4.2.11.
- Supplier citations: 21 roadmaps, every cited section found on main or in this pull request.
- Locator mentions: 331 across 17 references (GPS24a 82, GPS20 68, CKNS 36, Gui23 29, NS20 27).
- Both supplier additions are new final sections of their layers and cite only locators already in a README. I recomputed their Checks; neither has a record line.

Downstream use: GPS24b Theorem 1.1 (`Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`). `T*M` and `S*M = ∂∞T*M` come from §§1.1–1.2 and DGFloer §6.3. `W(T*M, Λ)` is §6.5, with §6.8 for open `M`. `Perf` is DGAInfinity §5.5, `Sh_Λ(M)` is §9.3 and compact objects are EnhancedDerivedSheaves E0.8. Linking disks, microstalks and stalks are §§6.6, 9.5 and 9.1, and isotropic stratification is §1.5. Only "subanalytic" is missing, and Scope declares it out of scope.

Downstream use: GPS24a Theorem 1.20 (stop removal). The sector is §§1.1 and 3.1, the stops `𝔣 ⊆ 𝔤 ⊆ (∂∞X)°` are §4.1 and mostly Legendrian is §1.5. Linking disks are §6.6, pushforward is §6.7, and the quotient `W/D` and quasi-equivalence are DGAInfinity §7.3. The canonical `(𝔤 ∖ 𝔣)^crit` is missing (C01).

```
depcheck: 34 roadmaps, 132 edges, 0 problem(s)
```

Overlap check: no roadmap on main and none of the 36 open roadmap pull requests states Liouville sectors, stops, wrapped Fukaya categories, microsupport, microstalks, the Kashiwara–Schapira stack, `Pic(C)` of a symmetric monoidal ∞-category or Maslov data. FukayaTheory's Scope puts wrapped categories outside it. The only shared object is the space `U/O`, which HomotopySpheres §4B.1 also constructs (R02).

Source independence: of 331 locator mentions over 17 references, the largest share is GPS24a's (82, about a quarter), then GPS20's (68). The ten layers follow the mathematics, not GPS24a's results-ordered table of contents. A nine-word n-gram scan against GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, HS26, Sei00, Sei01, GiP17, AS10 and Lyu15 finds only bibliography entries, formulas and stock phrases of at most 11 words.

Research link: the vocabulary is the one in which several research results are stated: GPS24a Theorems 1.5, 1.10, 1.13, 1.20 and 1.35; GPS24b Theorem 1.1; NS20 Theorem 1.3; CKNS Theorems 1.1, 6.13 and 6.17; GS26 §§1 and 8.3; and HS26 §§1 and 2.3–2.4. Downstream consumers names these, and no repository roadmap consumes them yet.

## Not verifiable

- KS90 (Definition 5.1.2, §A.3, Theorem A.3.2, Proposition 7.5.3, Theorem 6.1.2): no certified copy. Each is cited beside a Gui23 or GPS24b restatement, which I checked.

Automatic checks set aside as false positives: the declaration `about` (and the fragment `),`), parsed from the docstring phrase "theorem about them" at `Suggested.lean` line 59; and the names `IsWeinstein.skeleton_eq`, `IsWeinstein.exists_isotropic_immersion` and `IsWeinstein.isClosed_subcritical`, reported as found nowhere although `Suggested.lean` declares them.

## Source issues

- **Error** in HS26 at §2.3, printed p. 10: the source says the boundary of every Weinstein manifold is connected; it should be restricted to dimension at least 4, since `T*S¹` has two boundary circles; affects nothing.
- **Misprint** in Sei00 at Example 2.7, printed p. 7: the source says a point of the two-fold covering is an orientation of `Λ ⊗ ξ_x`, which for even `n` ignores `ξ`; it should be an orientation of `det Λ ⊗ ξ_x`; affects a stated result.
- **Misprint** in CKNS at §5.2, the setup before Corollary 5.11 and its proof, printed pp. 24–25: the source says `N` has complex codimension `n − ℓ` and is `ℝ^(2ℓ) × {0}`; it should be codimension `ℓ` and `ℝ^(2n−2ℓ) × {0}`, matching the statement and Proposition 6.9; affects the proof.

## For the human reviewers

- HomotopySpheres §4B.1 also constructs `U/O`, as a space of the real Bott chain, and §5.4 restates it instead of citing it. Whether HomotopySpheres may serve as a supplier is a project decision. R02 asks only that the Scope sentence stop saying no roadmap states `U/O`.
- C02 touches GeneralizedCohomology §5.4, which already uses `Σ⁴c` without building `c`. Moving the construction there is a supplier addition to a roadmap on main.
