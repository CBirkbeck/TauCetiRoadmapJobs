# Review of BauerFurutaInvariants (pull request #7220 at 8e9b8ed)
**Verdict:** needs changes

**Summary.** The verdict is needs changes, on three findings. First, the stabilisation bijection of §1.3, used in §1.4 and in the comparisons of §§2.1 and 4.2, is false as stated: when the added Hilbert space carries representations that the target lacks, the set of classes grows. Second, the index bundle of §1.2 and the real index classes of §§2.1 and 4.2 live in equivariant real K-theory, which no cited supplier defines. Third, the Dependencies paragraph of Layer 2 lists SeibergWittenTheory sections without the roadmap's name. There are also five small corrections and four format notes. One question goes to the author, and the human reviewers have one point to look at: FourManifolds and this roadmap now cite each other.

## R01 (P2) — The stabilisation bijection of §1.3 needs a hypothesis on `H₁`: without one, stabilising can enlarge the set of classes.

The Stabilisation bullet of §1.3 (line 199) claims `π⁰_G(Y; l ⊕ id) ≅ π⁰_G(Y; l)` for every `G`-Hilbert space `H₁`. The Naturality bullet of §1.4 (`[f ⊕ A] = [f]`) and the comparisons in §2.1 ("The form of Bauer and Furuta") and in the route of §4.2 depend on it. As stated it cannot be proved.

Counterexample: take `G = ℤ/2`, `Y` a point, `H = ℓ²` with trivial action, `l = id`, and `H₁ = ℓ²` with the generator acting by `−1`.
- For `l`, every admissible subspace is trivial, so `π⁰_G(pt; l) = colim [S^V, S^V] = ℤ`. Every class there has total degree equal to its fixed-point degree.
- For `l ⊕ id`, the subspaces `ℝ^p ⊕ ℝ̃^q` are admissible. The pointed `G`-map `x ↦ −x` of `(ℝ̃)⁺`, suspended by `ℝ^p`, has total degree `−1` and fixed-point degree `+1`. Both degrees are unchanged by further suspension, so its class is not in the image of the suspension map from `π⁰_G(pt; l)`. The stabilised set is the Burnside ring `A(ℤ/2) ≅ ℤ²`.
- Bauer and Furuta work in a `G`-universe for this reason (BF04 p. 8, line 296). In the proof of Theorem 2.6 they note that extending the homotopy bijection to equivalences of cocycles needs further discussion of universes (BF04 line 338).

The smallest repair is to add, in both bullets, the hypothesis that every irreducible representation occurring in `H₁` occurs in `H` with infinite multiplicity. Both uses satisfy it:
- In §2.1 the added summands `ℋ¹_i ⊕ dΩ⁰` and their targets are trivial for `S¹`, and `H^{s−1}(iΛ⁺)` is an infinite sum of trivial summands.
- In §4.2 the added summands are copies of `ℝ̃`, of which `H^{s−1}(iΛ⁺)` is an infinite sum.

## R02 (P2) — The index bundle of §1.2 is a class in equivariant real K-theory, which no cited section provides.

Three places use these groups, and an implementer finds them defined nowhere:
- §1.2 (line 164) asserts that `[F(V)] − [Y × V]` "in the equivariant real K-theory of `Y`" does not depend on `V`.
- §2.1 identifies this class for the monopole map.
- §4.2 (line 662) gives the index of `l₀` "in the real representation ring of `Pin(2)`".

§1.2 cites TopologicalKTheory T6.1 and T6.5 for this, but T6 is complex equivariant K-theory:
- T6.2 defines `K_G` and the complex ring `R(G)`.
- T6.5 builds the stabilised index of a family of Fredholm maps as a class in complex `K_G`.
- T6.1's density theorem is stated for complex Banach spaces.

No roadmap on main or in an open pull request, and no Tau Ceti module at the pin, defines equivariant `KO` or a real representation ring. I searched for `KO_G`, "equivariant KO", "equivariant real K", "real representation ring" and `RO(G)`.

The smallest repair is to define `KO_G(Y)` in §1.2 as the Grothendieck group of real `G`-vector bundles over the compact space `Y`, with `RO(G) = KO_G(pt)`, citing T6.1 only for invariant metrics and splittings. An alternative is a supplier addition at the end of TopologicalKTheory T6, which this pull request already extends.

## R03 (P2) — The Dependencies paragraph of Layer 2 lists SeibergWittenTheory sections without the roadmap's name.

Lines 526–527 read "SeibergWittenTheory Layers 1 to 5 for the configuration space and the estimates, and §§7.1, 7.2, 8.2, 9.1, 9.2 for orientations, …". After "and", the repository's tools read `§§7.1–9.2` as ids of this roadmap. This roadmap has no such sections today. If it gains one, the SeibergWittenTheory supplier edge is dropped without warning. Write "…, and SeibergWittenTheory §§7.1, 7.2, 8.2, 9.1, 9.2 for …".

## C01 — §3.1 attributes to Bauer–Furuta Lemma 3.8 a more general statement than the lemma makes.

BF04 Lemma 3.8 (p. 17, line 617) assumes that the fixed-point map has degree 1; §3.1 assumes only nonzero degree. The route through `φ ∧ φ` and TopologicalKTheory T6.10 proves the general case, so the statement stands. The locator should say that the source states the case of degree 1.

## C02 — The supplier contract for `TauCeti.thomSpace` promises a comparison that no section states.

Lines 896–898 say that "§1.2 compares it with the one-point compactification of the total space over a compact base", but neither §1.2 nor §1.3 says so. At the pin, `TauCeti.thomSpace` is the quotient `D(E)/S(E)`. The Conventions define `T(E′)` as the one-point compactification, and §1.3 cites `TauCeti.thomSpace`, so the comparison is used. Either add it as a bullet of §1.2 (for a finite-rank bundle over a compact Hausdorff base, `D(E)/S(E)` is homeomorphic to the one-point compactification of `E`), or drop the sentence.

## C03 — The module docstring gives the wrong reason for not stating the stable cohomotopy sets.

Lines 25–27 of `Suggested.lean` say that the pins have "no Sobolev spaces of sections of a bundle and no Spinᶜ structures". That explains the monopole map and the Bauer–Furuta invariant, but `π⁰_G(Y; l)` needs neither. Give it its own reason: it is a colimit of equivariant pointed homotopy classes over Thom spaces of kernel bundles of Fredholm families, a heavy definition kept as a README target.

## C04 — "In Mathlib's vocabulary" points at vocabulary Mathlib does not have.

The phrase appears in the overview (line 37) and in statement 4 of §4.4 (line 779). Mathlib has neither the cup product nor the fundamental class, and statement 4 is not in `Suggested.lean`. "For simply connected X, in terms of the form" would be accurate.

## C05 — The route for statement 5 of §4.4 skips the indefinite case.

Lines 809–811 justify that the real span of a definite subgroup is "definite of the same rank" only by the rationality of the radical. That rules out a degenerate semidefinite span, not an indefinite one. Add the missing step: if `Q` were indefinite on `P ⊗ ℝ`, the open cone where it is negative would contain a rational point, hence, after scaling, a point of `P` with `Q < 0`.

## N01 — Seven of the nine declarations of `Suggested.lean` are not named in the README.

These are the properness statement of 1.1, Kuiper's theorem in both forms, the case `a = 0` of 3.1, the inequality of 4.3, `pinAct` and `intersectionForm`. Naming each in its section, as §§3.2 and 4.4 already do, would let a reader match the prose to the formal statement.

## N02 — The hypothesis `hκ` restates a Tau Ceti predicate by hand.

In `intersectionForm_self_add_finrank_le_zero`, `hκ` restates `LinearMap.BilinForm.IsCharacteristic` (`TauCeti/LinearAlgebra/BilinearForm/Characteristic.lean`, already imported through the cup-pairing module). Using the predicate would tie the statement to the library's notion; the two are equivalent.

## N03 — The docstring of `isProperMap_add_of_isFredholm` should name its case.

It says "(README 1.1)", but the declaration is the case of 1.1 where `Y` is a point and `G` is trivial.

## N04 — Several sections carry no source locator.

§§1.2, 1.3 and 4.1 cite no source. These would serve:
- BF04 pp. 8–9: the definition of the groups `π^n_{G,H}`, and Lemma 2.5, item 1, for `F₀(V)` and the index bundle.
- Bryan, §3.1, Theorem 3.1: the products and restriction map of `R(Pin(2))`.

Kuiper's theorem in §1.5 is cited by the paper's title, with no theorem number.

## Questions for the author

- §4.4 says that Furuta's Theorem 1 is stated "for every closed oriented spin four-manifold whose form is not definite". Bryan (BRY98 p. 1, line 17) describes Furuta's hypothesis as nonzero signature. Which hypothesis does Theorem 1 carry, and is the reduction to `b₁ = 0` in Furuta's §2? I could not read Furuta's paper: the publisher's page refused the request and there is no arXiv version.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 properness (BF04 Lemma 2.2) | `f = arctan` on ℝ; `l = 0` on ℓ² | preimage of `[−2,2]` is ℝ, restriction to `[−R,R]` proper; preimage under `c` contains the unit ball | holds, Checks true | none |
| 1.1 decompositions | `l = −1`, `l′ = 1` on ℝ | `l − l′ = −2` compact; path through `0`, Fredholm on ℝ | holds | none |
| 1.2 stabilised kernels | `Y` a point, `l` injective, `dim coker = b` | `dim F(V) = dim V − b`; `pr_U ∘ l` injective on `F(W) ⊖ F(V)`, rank `dim U` | holds | R02 (KO_G) |
| 1.3 stabilisation | `G = ℤ/2`, `H = ℓ²` trivial, `H₁ = ℓ²(ℝ̃)` | `π⁰(l) = ℤ` with total degree = fixed degree; `−id` on `ℝ̃⁺`: degrees `(−1, +1)` | false | R01 |
| 1.3 Checks | `G` trivial: `l = id`; `l` onto, kernel of dim 1 | `colim[Sⁿ,Sⁿ] = ℤ`; `π₁ˢ = ℤ/2`; `S¹`, `l = id`: identity ↦ 1 | true | none |
| 1.4 class (BF04 Lemmas 2.3, 2.5, Thm 2.6) | `x³ − x` with `l = ∓1`; `x² + 1`, `l = 0` | `deg f⁺ = 1 = −1·[l] = +1·[l′]`; `deg (x²+1)⁺ = 0` | true | none |
| 1.5 Kuiper | `U(n)`; real bundle over `S¹`, clutching `−1` | `π₁U(n) = ℤ`; rotation by `πt` per plane, norm-continuous; `det(−1) = −1`, odd dimension | true | text unread |
| 2.1 monopole map | K3 spin; coexact `β`, `d⁺β = 0` | `δ = 2`, `b⁺ = 3`, rank `2δ − b⁺ = 1`, `d = 0`; `∫dβ∧dβ = −‖dβ‖²` ⇒ `β = 0` | true | none |
| 2.1 residual symmetry | `u_j`, `dlog u_j = 2πiα_j` | `D_{A−2u⁻¹du}(uψ) = uD_Aψ`; lattice `4πiH¹(X;ℤ)`, as SeibergWittenTheory §4.3 | true | none |
| 2.2 boundedness (BF04 Prop 3.1) | `φ = ω = 0`; eigenvalues of `C(ω)` | `‖ψ‖² ≤ −Scal`; `‖C(ω)‖ = √2‖ω‖` gives `‖ω‖‖ψ‖²/√2`; `H^{s−2} ⊂ C⁰` iff `s ≥ 5` | true | none |
| 2.3 fibre representative (BF04 Thm 1.1, Cor 3.2) | `S⁴`; `b⁺ = 0` | `S⁴`: `l` iso, class = identity of `S⁰`; fixed map `(ℝ^a)⁺ → (ℝ^a)⁺` of degree ±1 | true | none |
| 2.4 `t_o` (BF04 Prop 3.3) | Hopf cone, `b₁ = 0`, `δ = 2`, `b⁺ = 3` | `‖φ(ψ)‖ = ‖ψ‖²`, one free orbit over `v ≠ 0`; both sides of `Λ_e` have dim `b₁ + a + 2(n+δ)` | true | none |
| 3.1 `S¹` count (BF04 Lemma 3.8) | `m > n`; `g ∧ id`, `deg g = 2` | `α·u^{m−n} = D²` fails at `t = 1`; `α = 4` | true; source states degree 1 | C01 |
| 3.2 definite manifolds (BF04 Cor 3.9) | `#ₙ(−ℂP²)`; `−E₈`; `ℂP²` | `κ·κ = −Σaᵢ² ≤ −n`; `0 + 8 > 0`, form excluded; `h² + 1 = 2 > 0` with `b⁺ = 1` | true | none |
| 3.2 Lean statement | torsion classes; `κ` modulo torsion | torsion lies in the radical, finrank = `b₂`; `Even(Qκx − Qxx)` ⇔ `IsCharacteristic` | equivalent | N02 |
| 4.1 `R(Pin(2))` | `h²`, `Λ²h`, `1 − c̃` | `h² = h₂ + 1 + c̃`: `4 = 2+1+1`, at `j`: `0 = 0+1−1`; `χ_{1−c̃}` is 0 on `S¹`, 2 on `jS¹` | true | none |
| 4.2 `Pin(2)` symmetry (BF04 §3, FK05 §10) | `J(iα·ψ)`, `q(Jψ)`, `S¹ × S³` | `J(a·ψ) = −a·Jψ`; `Q_{Jψ} = JQ_ψJ⁻¹ = −Q_ψ`; fixed `t ∈ {0, ½}`, `¼ ↔ ¾` | true | none |
| 4.3 `Pin(2)` count (Bryan §3.4, Thm 3.3) | K3 (`k = 1`, `b = 3`); `b = 0` | `χ_α(j) = 2^{b−2k}`, `α₀ = 2^{b−2k−1}`; `3 ≤ 3`; identity with `b = 0` violates | true | none |
| 4.4 Furuta (Bryan Thm 1.1, FK05 Cor 3) | K3, K3#K3, `2(−E₈)⊕2H` | `22 = 20+2`; `44 ≥ 42`; `20 < 22`; FK05 `ε ≥ 1` gives `b⁺ ≥ −σ/8 + 1` | true | none |
| 4.4 Lean, statement 5 | K3 with `P = 0`, `rank N = 19`; `ℂP²` | without `hPN`: `88 ≥ 103` fails; `ℂP²`: `x² ≠ 0`, `hspin` false | true | C05 (route) |
| headline: finite-dimensional approximation | as 1.1–1.4 | as above | true except stabilisation | R01 |
| headline: invariant and comparison | as 2.3–2.4 | as above | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | IndexTheory §1.1 | yes | yes | orthogonal normal forms |
| 1.2 | TopologicalKTheory T6.1 | yes | partly | complex Banach density only |
| 1.2 | TopologicalKTheory T6.5 | yes | no | complex `K_G`; R02 |
| 1.2 | IndexTheory §1.1 | yes | yes | normal forms |
| 1.3 | TopologicalKTheory T6.1 | yes | yes | invariant metrics |
| 1.3 | TopologicalKTheory T6.2 | yes | yes | `R(G)` |
| 1.5 | TopologicalKTheory T6.4 | yes | yes | principal bundles, topological structure group |
| 1.5 | IndexTheory §1.5 | yes | yes | `GL(H)` connected (complex) |
| 2.1 | SeibergWittenTheory §1.3 | yes | yes | `∇_{A+a} = ∇_A + a/2` |
| 2.1 | SeibergWittenTheory §2.3 | yes | yes | `q`, Sobolev bounds |
| 2.1 | SeibergWittenTheory §3.1 | yes | yes | `D_{A+a} = D_A + c(a)/2` |
| 2.1 | SeibergWittenTheory §3.3 | yes | yes | `δ = (l² − σ)/8` |
| 2.1 | SeibergWittenTheory §3.4 | yes | yes | kernel and cokernel of `(−2d*, d⁺)` |
| 2.1 | SeibergWittenTheory §4.1 | yes | yes | `s ≥ 3` |
| 2.1 | SeibergWittenTheory §4.3 | yes | yes | slice, lattice `4πiH¹` |
| 2.1 | SeibergWittenTheory §9.1 | yes | yes | Picard torus |
| 2.1 | SeibergWittenTheory §9.2 | yes | yes | Hilbert bundles of the Dirac family |
| 2.1 | ComplexKahlerGeometry §5.7 | yes | yes | Hodge theory |
| 2.2 | SeibergWittenTheory §3.2 | yes | yes | Weitzenböck with `η` |
| 2.2 | SeibergWittenTheory §5.2 | yes | yes | maximum principle, `φ = 0` |
| 2.2 | SeibergWittenTheory §5.3 | yes | yes | `W^{1,p}` estimate, bootstrap |
| 2.2 | ComplexKahlerGeometry §5.7 | yes | yes | elliptic estimates |
| 2.3 | SeibergWittenTheory §4.3 | yes | yes | slice |
| 2.3 | SeibergWittenTheory §9.1 | yes | yes | `T` |
| 2.3 | SeibergWittenTheory §9.2 | yes | yes | family index |
| 2.4 | SeibergWittenTheory §3.5 | yes | yes | `ℒ`, target order |
| 2.4 | SeibergWittenTheory §6.3 | yes | yes | regular parameters |
| 2.4 | SeibergWittenTheory §7.1 | yes | yes | `h ⊗ (e₀ ∧ e₊)*` rule |
| 2.4 | SeibergWittenTheory §7.2 | yes | yes | line `(x, v) ∼ (u·x, u(x₀)v)` |
| 2.4 | SeibergWittenTheory §8.2 | yes | yes | `SW^r`, `r = 0` |
| 2.4 | SeibergWittenTheory §8.3 | yes | yes | chambers |
| 3.1 | TopologicalKTheory T6.2 | yes | yes | `R(S¹)` |
| 3.1 | TopologicalKTheory T6.7 | yes | yes | Thom classes |
| 3.1 | TopologicalKTheory T6.10 | yes, at this head | yes | restriction identity, `e(V) = λ₋₁(V*)` |
| 3.2 | SeibergWittenTheory §3.3 | yes | yes | `δ` |
| 3.2 | FourManifolds §4.1 | yes | yes | torsor, `c₁ ≡ w₂`, change by `2x` |
| 3.2 | FourManifolds §4.2 | yes | yes | Wu, characteristic parity |
| 4.1 | CompactGroups §2.2 | yes | yes | complete reducibility |
| 4.1 | CompactGroups §6.1 | yes | yes | characters |
| 4.1 | CompactGroups §6.2 | yes | yes | orthonormality |
| 4.1 | TopologicalKTheory T6.2 | yes | yes | `R(G)` |
| 4.2 | SpinGeometry §6.7 | yes | yes | `J±`, `J⁻c(v) = c(v)J⁺`, `J⁻D⁺ = D⁺J⁺` |
| 4.2 | IndexTheory §7.5 | yes | yes | `8 ind D⁺ = −σ` |
| 4.2 | SeibergWittenTheory §1.2 | yes | yes | spinor bundles |
| 4.2 | SeibergWittenTheory §2.3 | yes | yes | `q` |
| 4.2 | SeibergWittenTheory §4.3 | yes | yes | slice |
| 4.2 | ComplexKahlerGeometry §5.7 | yes | yes | Hodge decomposition |
| 4.3 | TopologicalKTheory T6.2 | yes | yes | restriction |
| 4.3 | TopologicalKTheory T6.7 | yes | yes | Thom classes |
| 4.3 | TopologicalKTheory T6.10 | yes, at this head | yes | character formula |
| 4.4 | FourManifolds §4.1 | yes | yes | `w₂`, orientation reversal |
| 4.4 | FourManifolds §4.2 | yes | yes | Wu, even ⇒ spin without 2-torsion in `H₁` |
| 4.4 | IndexTheory §7.5 | yes | yes | Rokhlin |
| Layer 2 | SeibergWittenTheory Layers 1 to 5, §§7.1, 7.2, 8.2, 9.1, 9.2 | yes | yes | citation form, R03 |

- Source locators checked against the text: 17 (BF04 11, BRY98 4, FK05 2). FUR01 (5 locators) and KUI65 (1) could not be read.
- Library declarations opened at the pins:
  - Mathlib: `ContinuousLinearMap.IsFredholm` (`Analysis/Normed/Operator/Fredholm/Basic.lean`).
  - Tau Ceti: `TauCeti.HomologicalOrientation` and `.cupPairing`, `TopCat.singularCup`, `LinearMap.BilinForm.IsCharacteristic`, `TauCeti.thomSpace`, `ContMDiff.isMeagre_image_criticalPoints_of_isFredholm`.
  - Not at the pins: Kuiper's theorem, Spinᶜ or spin structures on a manifold, the signature of a manifold.
- Cross-roadmap citations resolved: 54 (table above). All are on main, except FourManifolds and TopologicalKTheory, which were read at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the seven `sorry` warnings. In the elaborated signatures every theorem keeps its `IsManifold` and `ConnectedSpace` binders; `intersectionForm` drops them, and its body does not need them.
- One-tactic probe (`infer_instance`; `simp`; `rfl | omega | decide`): no declaration closes.
- Dependency check with the candidate order: `depcheck: 44 roadmaps, 152 edges, 0 problem(s)`. Section-cycle check: 0 cycles, 0 unresolved.
- Copy check: 7-word runs shared with BF04, BRY98 and FK05 are titles and the phrase "the restriction of the standard representation of SU(2)" only.

Overlap check: read SeibergWittenTheory, TaubesGromov, IndexTheory, FourManifolds, TangentialBordism, HilbertSpaceManifolds (open) and HilbertModules. Two objects are shared:
- Kuiper's theorem is owned here: HilbertSpaceManifolds excludes it, and HilbertModules proves only strong-topology contractibility.
- Donaldson's theorem for arbitrary `π₁` is owned by FourManifolds §5.4, which consumes §3.2.

Downstream use: Furuta's theorem (§4.4 statement 3; `five_mul_abs_signature_add_eight_le`), 6 clauses:
- closed oriented smooth `X` → Mathlib `IsManifold`, Tau Ceti `TauCeti.HomologicalOrientation`;
- spin → SpinGeometry §6.7 (in Lean, the cup square via `TopCat.singularCup` and FourManifolds §4.2);
- `b₂` and `σ` → FourManifolds Conventions (in Lean, `P` and `N`);
- the `Pin(2)` fibre map → 4.2 (SeibergWittenTheory §§1.2, 2.3, 4.3; IndexTheory §7.5);
- the class → §§1.2–1.4;
- the count → 4.3 (TopologicalKTheory T6.10, §4.1).

Downstream use: the definite inequality (§3.2, consumed by FourManifolds §5.4), 5 clauses:
- `b⁺ = 0` → FourManifolds Conventions;
- `𝔰` and `c₁` → FourManifolds §4.1;
- the fibre → 2.3;
- the `S¹` count → 3.1;
- characteristic elements as images of `c₁` → FourManifolds §§4.1–4.2.

Downstream use: `BF(X, 𝔰)` and `t_o` (§§2.3–2.4), 6 clauses:
- the monopole map → 2.1;
- boundedness → 2.2;
- `π⁰_{S¹}(T; l)` → §§1.3, 1.5;
- the index bundle → §1.2, no provider for `KO_G` (R02);
- the Seiberg–Witten invariant → SeibergWittenTheory §8.2;
- orientations → SeibergWittenTheory §§7.1–7.2.

Source independence: 20 passages compared with 3 sources (BF04, BRY98, FK05), none shared. The largest share is BF04, with 11 of 22 locators in the layers. Contents compared with BF04: Layer 1 ↔ §2 and Layers 2–3 ↔ §3 only in coarse order, forced by the Needs lines of §§2.1, 2.3 and 3.2. The sections are independent: the admissible-subspace calculus and Kuiper's theorem are sections of their own here, and §2.4 and Layer 4 have no counterpart in BF04.

Research link: §2.3's class is the invariant of Bauer–Furuta (Invent. Math. 2004), whose Part II gluing theorem gives results on decomposable four-manifolds (BF04 abstract). Layer 4 is Furuta's 10/8 theorem (2001). Bryan (1998) sharpens it under ℤ/2^p actions, and Furuta–Kametani (2005) refine it from the same monopole map. This rests on the sources read.

Scope: mainstream mathematics — the headline targets are stated in Bauer–Furuta, Invent. Math. 155 (2004) 1–19; Furuta, Math. Res. Lett. 8 (2001) 279–291; Bryan, Math. Res. Lett. 5 (1998) 165–183; and Kuiper, Topology 3 (1965) 19–30. Venues were confirmed from Crossref records by DOI. No cited author is the pull request's author.

## Not verifiable

- FUR01, Furuta 2001 (Theorem 1; §2; Lemma 4.1; Proposition 5.1; Lemma 5.4): the publisher's page refused the request (HTTP 403), and there is no arXiv version.
- KUI65, Kuiper 1965: an Elsevier DOI, paywalled; recorded as uncertified.
- BF04 numbering was checked against arXiv v1 only, not the Inventiones printing.

Automatic checks set aside as false positives:
- The TeX scanner flagged braces inside fenced code blocks indented under list items (lines 411, 649, 669) and inside a code span that runs over a line break (lines 716–717).
- The folder-scope check flagged this pull request's own folders FourManifolds, OddUnimodularLatticesAndShadows and TopologicalKTheory.
- The merge-order check reported the roadmap missing from the project's merge-order file, while the candidate order shows no problem.

## Source issues

- **Misprint** in BF04 at References, item [9], p. 17 (arXiv v1): the source gives Furuta's 11/8 paper as Math. Res. Lett. 8, pp. 293–301; it should be pp. 279–291 (DOI 10.4310/mrl.2001.v8.n3.a5); affects nothing.

## For the human reviewers

- FourManifolds §5.4, which this pull request adds to a roadmap on main, cites BauerFurutaInvariants §3.2, while this roadmap cites FourManifolds §§4.1–4.2. The two roadmaps cite each other, though the section graph has no cycle. That edge belongs to the FourManifolds review.
