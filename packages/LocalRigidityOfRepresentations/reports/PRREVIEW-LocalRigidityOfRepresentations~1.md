# Review of LocalRigidityOfRepresentations (pull request #7194 at e2bcf6f)
**Verdict:** needs changes

**Summary.** Changes are needed. There are five findings, all P2:
- §2.2 claims that local rigidity and an open orbit are equivalent for every Lie group, and that is false for Mathlib's Lie groups, which need not be second countable.
- Two Checks say that `H¹(Γ, 𝔰𝔩₂(ℝ)) ≠ 0` for every cocompact Fuchsian group, which triangle groups refute.
- Layer 4 uses the consequences of Borel density without a supplier, although the open LatticesInLieGroups roadmap states them.
- §1.1 restates bijections that Tau Ceti already proves.
- Two headline statements that can be stated at the pins are missing from `Suggested.lean`.

There are eight small corrections and three format notes. A human must decide one thing: none of the four cited texts could be read legally, so the wording and arrangement checks were not made.

## R01 (P2) — The equivalence of local rigidity and an open orbit in §2.2 fails for Lie groups with uncountably many components

The Conventions take a Lie group to be Mathlib's `LieGroup 𝓘(ℝ, E) ∞ G`. Neither `LieGroup` nor `IsManifold` assumes second countability. So the target in §2.2 (line 264), that the two notions "are equivalent when `G` is a Lie group, or more generally locally compact, Hausdorff and second countable", is false as stated. The docstring of `IsLocallyRigid` (Suggested.lean, lines 130–133) repeats it.

A counterexample: let `G = ℝ ⋊ ℝ_d`, where `ℝ_d` is the reals with the discrete topology acting on `ℝ` by `s ↦ eᵗ s`. This is a one-dimensional Mathlib Lie group made of uncountably many lines. Take `Γ = ℤ` and `ρ(1) = (1, 0)`. Conjugating by `(s, t)` gives `(eᵗ, 0)`, so the orbit `{(x, 0) : x > 0}` is open in `Hom(ℤ, G) = G`. But for `U = (−1, 1) × {0}` one gets `U · ρ = {ρ}`, which is not a neighbourhood of `ρ`.

The proof in §2.2 breaks only at "countably many translates cover", which needs `G` to be σ-compact. The fix is to say "a Lie group with countably many components, or more generally a locally compact, Hausdorff, σ-compact group" in §2.2 and in the docstring. No later section uses this direction: §4.7(b) goes from local rigidity to an open orbit.

## R02 (P2) — The Checks of §4.5 and §4.6 assert `H¹(Γ, 𝔰𝔩₂(ℝ)) ≠ 0` for every cocompact Fuchsian group, which triangle groups refute

The Check of §4.5 (line 517) says that `H¹(Γ, 𝔰𝔩₂(ℝ)) ≠ 0` "for every cocompact Fuchsian `Γ`". The Check of §4.6 (lines 545–548) relies on the same claim for `Γ = Γ₁ × Γ₂` with `Γᵢ` cocompact Fuchsian. Both are false for groups with torsion.

Take `Γ` of signature `(g; m₁, …, m_n)` with presentation `⟨aᵢ, bᵢ, c_j | c_j^{m_j}, ∏[aᵢ, bᵢ] ∏ c_j⟩`. Each generator contributes 3 dimensions of cocycles. Each relation `c^{m} = 1` costs `dim 𝔤^{Ad c} = 1`, because an elliptic element fixes only `𝔨`. The long relation costs 3. So `dim Z¹ = 6g + 2n − 3`, `dim B¹ = 3`, and `dim H¹ = 6g − 6 + 2n`. For the `(2, 3, 7)` triangle group this is `0`, which is Weil's rigidity of triangle groups.

For a product of two such groups, Künneth gives `H¹(Γ₁ × Γ₂, 𝔤) = H¹(Γ₁, 𝔰𝔩₂) ⊕ H¹(Γ₂, 𝔰𝔩₂) = 0`, since `H⁰(Γᵢ, 𝔰𝔩₂) = 0`. So that reducible lattice does not show that the density hypothesis is needed.

Fix: in both Checks, restrict to cocompact Fuchsian groups with `6g − 6 + 2n > 0`, for instance surface groups of genus `g ≥ 2`. The triangle group could be added as a negative control: there `H¹ = 0` although the density hypothesis of §4.6 fails.

## R03 (P2) — Layer 4 uses Borel density and its consequences, and no supplier provides them

Three places rest on Borel density with only a Raghunathan locator as support, and a citation of a source is not a supplier:
- §4.1(a), lines 433–437, needs `𝔤^{Ad Γ} = 0` and that `Γ'` is a lattice in `Ad(G)` (Corollary 5.18).
- §4.6, the irreducible corollary at lines 536–537, needs that an irreducible lattice projects densely (Corollary 5.21).
- §4.7(a), lines 556–557, needs that the centraliser of `Γ` is `Z(G)` (Corollary 5.18).

The Needs lines of §§4.1, 4.6 and 4.7 name none of them.

The open pull request that adds the LatticesInLieGroups roadmap owns exactly these statements:
- its §4.2 has the centraliser of a lattice equal to `Z(G)`, `ΓZ(G)` discrete, and the image of `Γ` in `G/Z(G)` a lattice;
- its §4.3 has irreducible lattices, with dense projection to `G/N`.

Fix: cite LatticesInLieGroups §4.2 in §§4.1 and 4.7, and §4.3 in §4.6, in their Needs lines and under `## Exact supplier contracts`. Add that roadmap to the description's dependency block, since it is still open. Alternatively, state these consequences here with a sentence saying that LatticesInLieGroups owns them.

## R04 (P2) — `Suggested.lean` omits two headline statements that are statable at the pins, and its docstring gives a wrong reason for one of them

The module docstring (lines 41–43) says that §3.4's rationality theorem cannot be stated because "the pins have no … Lie group structure on the real points of an algebraic group". §3.4 needs no Lie group structure. It needs only the topology on `G(K)`, which is Tau Ceti's point topology, as §3.3 already uses. Separately, the Summary's headline vanishing theorem (lines 31–34) is stated in Lean only in its special case without three-dimensional factors (Raghunathan 7.63). The irreducible form ("for an irreducible `Γ`, provided `G` is not locally isomorphic to `SL₂(ℝ)`", Corollary 7.66) is neither stated nor named as unstatable.

Both statements elaborate against the same imports, with `sorry` as the only warning:

```lean
open TauCeti.PointTopology in
theorem rationality {k K A Γ : Type} [Field k] [NumberField k] [RCLike K] [Algebra k K]
    [CommRing A] [HopfAlgebra k A] [Algebra.FiniteType k A] [Group Γ] [Group.FG Γ]
    (ρ : Γ →* WithConv (A →ₐ[k] K))
    (hopen : @IsOpen _ (homTopology Γ (WithConv (A →ₐ[k] K)))
      (Set.range fun g : WithConv (A →ₐ[k] K) ↦ (MulAut.conj g).toMonoidHom.comp ρ)) :
    ∃ L : IntermediateField k K, FiniteDimensional k L ∧
      ∃ g : WithConv (A →ₐ[k] K), ∀ γ a, ((MulAut.conj g) (ρ γ)).ofConv a ∈ L := sorry
-- Cor. 7.66, with the Layer 4 variables of Suggested.lean:
theorem vanishing_irreducible [ConnectedSpace G] [LieAlgebra.IsSemisimple ℝ (LeftInvariantDerivation I G)]
    (hnc : ∀ J : LieIdeal ℝ (LeftInvariantDerivation I G), IsAtom J → ∃ x ∈ J, 0 < killingForm ℝ _ x x)
    (hsl : IsEmpty (LeftInvariantDerivation I G ≃ₗ⁅ℝ⁆ LieAlgebra.SpecialLinear.sl (Fin 2) ℝ))
    (Γ : Subgroup G) [DiscreteTopology Γ] [CompactSpace (G ⧸ Γ)]
    (hirr : ∀ N : Subgroup G, N.Normal → IsClosed (N : Set G) → IsConnected (N : Set G) → N ≠ ⊥ → N ≠ ⊤ →
      Dense (Set.range fun γ : Γ ↦ (QuotientGroup.mk (γ : G) : G ⧸ N))) :
    Subsingleton (H1 (Rep.of (lieAdRep (I := I) Γ.subtype))) := sorry
```

Fix: add the two statements, which need no new definitions, and remove §3.4 from the docstring's list of statements that cannot be stated. The density form of Theorem 7.65 needs the normal subgroup of an ideal, which the pins lack. If it is not stated, the docstring should name it.

## R05 (P2) — §1.1 restates bijections that the pinned Tau Ceti already proves

§1.1 (lines 102–125) asks for these as targets:
- lifts of `ρ` through a split extension with abelian kernel are in bijection with `1`-cocycles;
- conjugation by `n` adds `γ ↦ n − ρ(γ)n`;
- conjugacy classes are in bijection with `H¹`;
- the bijection is natural in `Γ`.

At the pin, `GroupTheory/CrossedCocycle/Splitting.lean` proves the semidirect-product form, which §1.1 itself invokes through `semidirectProductMulEquiv`, for any kernel:
- `TauCeti.CrossedCocycle.semidirectHomEquiv`: crossed cocycles for `β ∘ η` are equivalent to the lifts of `η` to `H ⋊[β] Q`;
- `TauCeti.CrossedCocycle.toSemidirectHom_smul`: gauge by `h` is conjugation by `inl h`;
- `TauCeti.CrossedCocycle.toSemidirectHom_comap`: naturality.

`GroupTheory/GroupExtension/NonabelianH1.lean` and `Pullback.lean` give the split-extension form:
- `GroupExtension.Splitting.cocycleEquiv`,
- `GroupExtension.Splitting.toCocycle_equiv_iff`,
- `GroupExtension.Splitting.nonabelianH1Equiv`,
- `GroupExtension.pullbackSplittingEquiv`, which says that lifts of `q` are the splittings of the pullback.

The README names none of these, so an implementer would prove them again.

Fix: cite them in §1.1, in its Needs line and in the Tau Ceti contracts. Keep as §1.1's own target only what the pin lacks: for a commutative kernel, the passage from crossed cocycles and gauge classes to Mathlib's additive `cocycles₁`, `coboundaries₁` and `H1`; the stabiliser `H⁰`; and the `k`-module structure.

## C01 — The Lean docstring and the README attribute the vanishing statement to different theorems

`subsingleton_H1_ad_of_compactSpace_quotient` cites Raghunathan, Theorem 7.65 (Suggested.lean, line 198). README §4.6 says that `Suggested.lean` states the first corollary, Theorem 7.63 (lines 534 and 539), and gives 7.65 for the density form. The docstring should cite Theorem 7.63.

## C02 — The Check that "the smoothness of `G` cannot be dropped" (§3.1, lines 352–355) does not show it

Its example `μ_p` with `Γ = ℤ/p` has `H¹ = 𝔽_p ≠ 0`, so the hypotheses of §3.1 fail and nothing is tested. An example that does show it: over `𝔽₃` take `G = μ₃ ⋊ ℤ/2`, with `ℤ/2` acting by inversion, `Γ = ℤ` and `ρ(1) = (1, −1)`. Then `Ad ρ(1) = −1` on `𝔤 = 𝔽₃`, so `H¹ = 𝔽₃/(−2)𝔽₃ = 0`. But `Hom(ℤ, G) = G` has local ring `𝔽₃[t]/(t − 1)³` at `ρ`, which is not smooth.

## C03 — The Check of §3.2 (lines 374–377) is in characteristic 2, where §3.2 does not apply

The example of `𝔾_m` over `𝔽₂` shows that an open orbit does not force `H¹ = 0` in characteristic 2. It says nothing about the characteristic-zero equivalence of §3.2. It would be better placed under §3.1 or §1.4, or replaced by an example in characteristic zero.

## C04 — Two lines of `## Downstream consumers` do not describe the roadmaps they name

Lines 606–607 say that SurfaceGroupCharacterVarieties Layer 7 and TeichmullerGeometry start from §§1.3–1.4. But SurfaceGroupCharacterVarieties lists "the tangent-space theory of character varieties" as not owned and not planned there (its Scope and ownership), and neither roadmap uses group-cohomological tangent spaces. Lines 604–605 place GeometricTopologyPartII's Check on closed hyperbolic manifolds in its §3.3, but it is in §3.1. The fix is to drop the first line, or to name it as a planned consumer outside the repository, and to correct the section number.

## C05 — The supplier contract for SurfaceGroupCharacterVarieties §4.2 overstates what that section proves

Line 687 credits §4.2 with "closedness of `Hom(Γ, H)` in `H^S` for Hausdorff `H`". §4.2 proves closedness only for `Hom(Γ, G(ℂ))`, and its §4.3 proves it only for surface groups. The general fact is one line: `Hom(Γ, H)` is the intersection of the closed sets `{w = 1}`. The Conventions already cite it to Raghunathan 6.2. Attribute it there, or prove it in §2.2.

## C06 — Layer 4 uses a different model of the symmetric space from its supplier

Layer 4 uses `X = K\G` with a right action (lines 426–428 and 454). RealSemisimpleLieGroups §§5.2 and 5.6, which §4.2 cites, build `X = G/K` with a left action. A clause saying that `gK ↦ Kg⁻¹` identifies the two would spare the reader the translation.

## C07 — §4.7(b) assumes `Γ` irreducible, and the Summary does not

§4.7(b) (lines 558–561) and the Summary's third headline (lines 35–37) state the rationality conclusion under different hypotheses. Under the hypotheses of §4.6, the route does not use irreducibility: `H¹ = 0` gives local rigidity by §2.3, hence an open orbit in `Hom(Γ, 𝐆(ℝ))`, since `G` is open in `𝐆(ℝ)`, and then §3.4 applies. Either drop the hypothesis or add it to the Summary.

## C08 — §4.8 says that Mostow's theorem implies local rigidity of the inclusion, but it needs a second input

Mostow's theorem (lines 575–577) concerns isomorphisms between lattices. To conclude local rigidity one also needs that homomorphisms near the inclusion of a uniform lattice are injective with discrete cocompact image (Weil's stability of uniform lattices). Say so in the sentence.

## N01 — Pull-request numbers appear three times in the README

`PR 3784` appears at lines 583, 604 and 644. Cite GeometricTopologyPartII by name only.

## N02 — Five definitions in `Suggested.lean` are not named in the README

`adRep`, `constPoints`, `DualNumberLifts`, `lieAdRep` and `NoCompactOrThreeDimFactors` are declared but never named in the README. Naming them in the sections that use them (§§1.2, 2.3, 4.6) would let a reader match the two files.

## N03 — The Needs line of §3.3 omits sections its route uses

The route of §3.3 uses the computation of §2.3 and the coboundary space of §1.3. Its Needs line (line 396) lists only §1.4 and §2.1.

## Questions for the author

- §3.3 assumes characteristic zero. Weil 1964 (p. 149, as the README says) states the lemma for analytic manifolds over any complete valued field, and smoothness of `G` already gives the analytic manifold. Is characteristic zero needed? I could not read Weil 1964 to check.
- §4.1(a) asserts that `π(Γ)` is a uniform lattice in `Ad(G)` before any hypothesis on compact factors. Does Raghunathan's Proposition 7.64 state it in that generality? The text was not readable.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 lifts ↔ `Z¹` | `ℝ ⋊ ℝ^×`, `ρ(1) = 2`, `σ(1) = (1, 2)` | `c(1) = 1`; conjugating by `n = 1` gives `(0, 2)`, `Δc = −1`; `H¹ = ℝ/(2−1)ℝ = 0` | holds | R05 |
| 1.1 non-split Check | `ℤ/4 → ℤ/2`, `ρ = id` | odd elements of `ℤ/4` have order 4, so there is no lift; `Z¹(ℤ/2, ℤ/2) ∋ 0` | holds | none |
| 1.2, `exists_dualNumberLifts_equiv_cocycles₁` | `𝔾_a`; `GL_n`, `Γ = ℤ`, `ρ` trivial | `𝔾_a`: `Z¹ = Hom(Γ, k)`, `B¹ = 0`; `GL_n`: `Z¹ = M_n(k) = H¹`; conjugating by `1+εX` adds `X − Ad X` | holds | none |
| 1.3 orbit tangent space | `GL₂`, `ρ(1) = diag(1, −1)` over ℚ | `X − ρXρ⁻¹ = [[0,2b],[2c,0]]`: `B¹` off-diagonal, `H⁰` diagonal, `dim H¹ = 2` | holds | none |
| 1.4 Zariski tangent space | `ℤ/2 → 𝔾_m` over `𝔽₂`; `F_m` | `𝔽₂[t]/(t−1)²`: `T` has dim 1 `= Z¹`, reduced `T = 0`; `Z¹(F_m) = 𝔤^m` | holds | none |
| 2.1 `weil_lemma` | `x²`, `x³` on ℝ; `ι` empty | `x²`: image `[0, ε)`, `M = 0 ≠ L`; `ι = ∅`: `df(a)` onto; `simp` leaves `V ⊆ f '' U` | holds, not padding | none |
| 2.2 rigid ⟺ open orbit | `ℝ ⋊ ℝ_d`, `Γ = ℤ`, `ρ(1) = (1, 0)` | orbit `{(x, 0) : x > 0}` open; `U · ρ = {ρ}` for `U = (−1, 1) × {0}` | false for Mathlib Lie groups | R01 |
| 2.2 Checks; `IsLocallyRigid` | `G = ℝ`; `G` discrete; `simp` probe | `Hom(ℤ, ℝ) = ℝ`, orbits are points, `H¹ = ℝ`; `G^S` discrete; `simp` leaves the filter goal | holds | none |
| 2.3 `isLocallyRigid_of_subsingleton_H1` | `Γ` finite; genus-`g` surface group in `PSL₂(ℝ)` | finite: `H¹ = 0`; surface: `dim Z¹ = 6g−3`, `B¹ = 3`, `H¹ = 6g−6` | holds | none |
| 3.1 algebraic form | `μ_p`, `ℤ/p`; `μ₃ ⋊ ℤ/2` over `𝔽₃`, `Γ = ℤ` | `μ_p`: `H¹ = 𝔽_p ≠ 0`; `μ₃ ⋊ ℤ/2`: `H¹ = 0`, local ring `𝔽₃[t]/(t−1)³` | theorem holds; Check misses | C02 |
| 3.2 converse | `ℤ/2 → 𝔾_m` over `𝔽₂` | orbit open, `H¹ = 𝔽₂`, nonreduced; characteristic 2 | Check outside the hypotheses | C03 |
| 3.3 `isLocallyRigid_points_of_subsingleton_H1` | ℚ_p, `GL₁`, `ℤ/2` | `Hom = {±1}` discrete, `H¹ = Hom(ℤ/2, ℚ_p) = 0` | holds | none |
| 3.4 rationality | Lean statement probe | a 13-line statement with point topology, `IntermediateField`, `NumberField` elaborates | statable | R04 |
| 4.1(c) restriction injective | `c' = c − δX`, zero on `Γ₁` | `c'(γγ₁) = c'(γ)`; averaging `Y` gives `c'(δ) = Y − Ad δ Y` | holds | none |
| 4.4 Matsushima–Murakami | `d = D + T`, `D* = −Σιᵢ Yᵢ`, `T* = Σιᵢ ρ(Yᵢ)` | cross terms `Σ(Yᵢρᵢ − ρᵢYᵢ) = 0`; `H = TT* + T*T ≥ 0` | holds | none |
| 4.5 Lemmas 7.58–7.59 | `ξ ∈ Hom(𝔭_r, 𝔤_s)`; simple algebras with abelian `𝔨` | `Tξ(Y_a, Y_b) = [Y_a, ξ(Y_b)]`, nonzero unless `ξ = 0`; only `𝔰𝔩₂(ℝ)` | holds | none |
| 4.5 Check | `(2,3,7)` triangle group | `dim H¹ = 6g − 6 + 2n = 0` | false | R02 |
| 4.6 reducible Check | product of two triangle groups | Künneth: `H¹ = 0 ⊕ 0` | false as stated | R02 |
| 4.6 `NoCompactOrThreeDimFactors` | `𝔰𝔩₃(ℝ)`, `𝔰𝔬(3)`, `𝔰𝔩₂(ℝ)` | `𝔰𝔩₃`: dim 8, `B > 0` on `𝔭`; `𝔰𝔬(3)`: `B < 0`, excluded; `𝔰𝔩₂`: dim 3, excluded | right object | R04 |
| 4.6 `SL₂(ℂ)` Check | `𝔰𝔩₂(ℂ)` as a real Lie algebra | simple, real dim 6, noncompact: no three-dimensional ideal | holds | none |
| 4.7(a) `isLocallyRigid_subtype_…` | `𝔤^{Ad Γ} = 0` | orbit dimension `dim 𝔤 − 0`; needs Borel density | holds given supplier | R03 |
| 4.7(b) | irreducibility removed | `H¹ = 0` → §2.3 → open orbit in `Hom(Γ, 𝐆(ℝ))` → §3.4 | holds without it | C07 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 Check | MappingClassGroupsAndCanonicalRepresentations §1.3 | yes | yes | constant-determinant ↔ `H¹` |
| 1.4, 3.1 | SurfaceGroupCharacterVarieties §4.1 | yes | yes | representation scheme, `conjOrbit`, nonreduced Check |
| 2.2 | SurfaceGroupCharacterVarieties §4.2 | yes | partly | `pointwiseTopology` yes; closedness only for `G(ℂ)` (C05) |
| 3.1, 3.2 | SchemeAndStackFoundations §0.7 | yes | yes | local dimension, fibre dimension |
| 4.1 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | Selberg's lemma, eigenvalue form |
| 4.2 | RealSemisimpleLieGroups §§5.2, 5.4, 5.6 | yes | yes | `G/K` contractible; maximal compacts; free quotient is the universal cover |
| 4.2 | ArithmeticLocallySymmetricSpaces ALS.F.5 | yes | yes | relative cochains = invariant forms |
| 4.2 | DifferentialGeometry Layers 6, 8 | yes | yes | Poincaré lemma, homotopy invariance, de Rham |
| 4.3 | ComplexKahlerGeometry §5.7 | yes | yes | Laplace-type systems on bundles, Hodge |
| 4.4, 4.5 | RealSemisimpleLieGroups §§0.1, 0.3 | yes | yes | Cartan decomposition; ideals and compactness |
| 4.6 | RealSemisimpleLieGroups §2.1 | yes | yes | factors and compact factors |
| 4.1, 4.6, 4.7 | (none) Borel density | no | no | LatticesInLieGroups §§4.2–4.3 owns it (R03) |
| 4.8 | GeometricTopology §7.2 | yes | yes | Mostow rigidity |
| 4.8, consumers | GeometricTopologyPartII §§3.1–3.3 (open head) | yes | yes | Check is in §3.1 (C04) |

- Downstream use: Weil's theorem (§2.3), 8 clauses: real Lie group → Mathlib `LieGroup`; `Γ` f.g. → `Group.FG`; `𝔤` → `LeftInvariantDerivation`; `Ad` → `TauCeti.Lie.Ad`; `H¹` → `groupCohomology.H1`; topology → `homTopology` (SurfaceGroupCharacterVarieties §4.2); locally rigid → `IsLocallyRigid` (§2.2); submanifold clause → none at the pin (named in docstring).
- Downstream use: vanishing for irreducible `Γ` (§4.6), 8 clauses: connected Lie group → Mathlib; semisimple → `LieAlgebra.IsSemisimple`; no compact factor → `killingForm` on atoms (RealSemisimpleLieGroups §0.3); not locally `SL₂(ℝ)` → `LieEquiv` with `sl (Fin 2) ℝ`; uniform lattice → `DiscreteTopology`, `CompactSpace`; irreducible ⇒ density → LatticesInLieGroups §4.3 (uncited, R03); `Ad`, `H¹` → Tau Ceti, Mathlib.
- Downstream use: tangent space (§1.2), 6 clauses: Hopf algebra → Mathlib `HopfAlgebra`; points → `WithConv`; dual numbers → `DualNumber`; reduction and kernel → `TauCeti.dualNumberReduction`, `TauCeti.tangentKer`; `Ad` → `Derivation.adRepresentation`; `Z¹`, `B¹` → `cocycles₁`, `coboundaries₁`.
- Overlap check: read LatticesInLieGroups (open head), SurfaceGroupCharacterVarieties (main; the open revisions only revise it), BallQuotientsAndComplexHyperbolicLattices (main) and RealSemisimpleLieGroups (main). Shared objects:
  - representation scheme and pointwise topology: owner SurfaceGroupCharacterVarieties, cited;
  - Selberg's lemma: owner BallQuotients §6.3, cited;
  - Cartan data and `Γ\X`: owner RealSemisimpleLieGroups, cited;
  - Borel density: owner LatticesInLieGroups, not cited (R03);
  - tangent-space theory: excluded by SurfaceGroupCharacterVarieties' scope, so owned here;
  - DiffeomorphismGroupsOfThreeManifolds only consumes Weil rigidity.
- Source locators checked against the text: 0. None of the four cited works is legally readable through the sources service.
- Library declarations opened at the pins:
  - Tau Ceti: `Tangent/Basic.lean`, `Tangent/Adjoint.lean`, `Deformation/FirstOrder.lean`, `Lie/Adjoint/Derivation.lean`, `PointTopology/Basic.lean`, `Group/Cocompact.lean`, `GroupCohomology/Corestriction.lean`, `CrossedCocycle/Splitting.lean`, `GroupExtension/NonabelianH1.lean`, `GroupExtension/Pullback.lean`;
  - Mathlib: `LieGroup.lean`, `IsManifold/Basic.lean`, `WithConv.lean`, `GroupExtension/Basic.lean`, `GroupCohomology/LowDegree.lean`.
- Cross-roadmap citations resolved: 19 sections in 12 roadmaps (table above).
- Automatic checks: the only failure was the pull-request-number scan (3 hits, real, N01). The dependency check printed `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`. A gate rerun's "not in order" line reflects the roadmap's absence from the packaged order, while the candidate-order check passes, so it is not a defect.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with six `sorry` warnings only. `#check @` of all 13 declarations matches the README statements, with no lost binders. One-tactic probes close nothing. The two statements of R04 elaborate.

Source independence: 0 passages compared with 0 sources (no cited text was legally readable); largest share Raghunathan, 37 of 68 source mentions in the README; contents not compared, since Raghunathan's table of contents could not be read. Layer 4 cites Chapter VII out of the book's order (7.64 in §4.1, 7.18 in §4.2 before 7.10 in §4.3), and from §4.2 on its order is forced by the Needs lines.

Research link: §§1.2–1.4 extend the first-order deformation theory that Landesman–Litt (Ann. of Math. 199, 2024) use through MappingClassGroupsAndCanonicalRepresentations §1.3, and that GeometricTopologyPartII §3.3 uses for cusped hyperbolic 3-manifolds. Layer 4 is Weil's rigidity (Ann. of Math. 80, 1964). This rests on the README and on the references of Tau Ceti's `FirstOrder.lean`.

Scope: mainstream mathematics — headline targets are in Weil, Ann. of Math. 80 (1964), and Raghunathan, *Discrete Subgroups of Lie Groups*, Springer Ergebnisse 68 (1972), with Lubotzky–Magid, Mem. AMS 58 no. 336 (1985), and Goldman, Adv. Math. 54 (1984); venues verified from Crossref's DOI records.

## Not verifiable

- Weil 1964 (Ann. of Math. 80): the DOI lands on JSTOR, a host in no licence class.
- Raghunathan 1972 (Springer, DOI prefix 10.1007): paywalled; recorded as uncertified.
- Lubotzky–Magid 1985 (Mem. AMS 336): ams.org returns HTTP 403.
- Goldman 1984 (Adv. Math. 54): Elsevier is paywalled. A copy is on the author's page under his initials, but the service would not accept a URL that does not name the author.
- Weil 1962: not cited for a statement; not looked for.

## Source issues

- none

## For the human reviewers

- Not tested: none of the four sources could be read legally, including Raghunathan, which has the largest share (37 of 68 mentions). The wording comparison and the comparison with Raghunathan's table of contents were not made.
- Licence: Goldman 1984 appears at `www.math.umd.edu/~wmg/SymplecticNature.pdf`, which looks like the author's own page under his initials. The sources service could not confirm that, so it remains unread.
