# PKG-AdditivePolynomialsAndWoundUnipotentGroups

Package of the accepted design (review REV-DESIGN~2, accepted, 0 blocking, conditional on the six
declared gaps). Deliverables: `packages/AdditivePolynomialsAndWoundUnipotentGroups/README.md`,
`Suggested.lean`, `metadata.toml` (`topic = "math.AG"`, as GroupSchemesOverABase and
ReductiveGroups on main), `sources.toml`, and the `gaps` list of `design/plan.json`.

Starting point: content main `be28d3ed` (the resolver reports main `aad422f`); none of the cited
supplier roadmaps changed since the design review's main `2e1ba61`
(`git diff --stat 2e1ba61..HEAD` on their folders is empty).

## Headline theorems

From the Summary of the design, worked backwards from what the roadmap is named by. Every one is
statable at the pins and stated; none is replaced by a weaker form.

| Headline (README) | Lean name | Status |
|---|---|---|
| §1.1 additive ⇔ p-polynomial, over a commutative ring with `p = 0`, any family of variables | `isAdditivePolynomial_iff_isPPolynomial` | stated |
| §1.3 Hopf maps `O(𝔾_aᵐ) → O(𝔾_aⁿ)` are the `m × n` matrices over `R{F}` (`CharP R p`) | `vectorGroupHom_bijective` | stated |
| §1.3 composition is the matrix product (twist `F·a = aᵖF`) | `vectorGroupHom_mul` | stated |
| §6.2 (Tits) smooth unipotent `G` wound ⇔ no closed subgroup `≅ 𝔾_a` | `isWound_iff_forall_not_surjective` | stated |
| §6.4 (Tits) largest split closed subgroup, normal, wound quotient, `G ≅ G_split × G/G_split` as schemes | `exists_isSplitPart` (with `IsSplitPart`) | stated |
| §6.4 (Tits) `(G_split)_K = (G_K)_split` for every separable `K/k` | `isSplitPart_baseChange` | stated |
| §6.5 smooth connected unipotent `U` wound ⇔ `U(k[x][1/h]) = U(k)`, `h` separable | `isWound_iff_bijective_localizationAway` | stated |
| §7.3 torus actions on wound smooth connected unipotent groups are trivial | `action_hom_eq_snd_of_isWound` | stated |
| §9.1 (Oesterlé) `G(K)` compact ⇔ `G` wound, `K` local of characteristic `p` | `compactSpace_points_iff_isWound` | stated |

Definitions added to make them statable, all with real bodies on native carriers:
`IsAdditivePolynomial` (an `MvPolynomial` identity), `IsPPolynomial` (support condition),
`twistedEval` (`SkewPolynomial.sum`), `vectorGroupHom` (`SymmetricAlgebra.lift`), `IsSplit` (an
inductive predicate over `TauCeti.FiniteTypeCommHopfAlgCat` using Tau Ceti's normal Hopf ideals,
`FiniteTypeCommHopfAlgCat.quotient` and `CommHopfAlgCat.coinvariants`), `IsWound` (bijectivity of
`U(k) → U(k[x])`), `IsSplitPart` (largest Hopf ideal with split quotient). No sorry'd data, no
`set_option`, no padding: the Russell classification, Conrad's solvable structure theorem and the
global function field statement (§9.2) are README targets, not headlines.

Carriers taken from the pins (checked with `#check @`): `TauCeti.HopfIdeal`, `HopfIdeal.IsNormal`,
`TauCeti.CommHopfAlgCat.coinvariants`, `baseChangeHopfIdeal`, `FiniteTypeCommHopfAlgCat.baseChange`,
`TauCeti.GrpObj.Action`, `CommHopfAlgCat.grpObj`, `TauCeti.PointTopology.topology` (scoped),
`TauCeti.AdditiveGroup.coordinateHopfAlgebra`, `TauCeti.geometricallyConnectedCommHopfAlgProperty`,
`TauCeti.torusCommHopfAlgProperty`, `TauCeti.smoothUnipotentCommHopfAlgProperty`; Mathlib
`SkewPolynomial`, `SymmetricAlgebra.instBialgebra`, `Localization.Away`, `IsNonarchimedeanLocalField`,
`Algebra.IsTranscendentalSeparable`, `SemiCartesianMonoidalCategory.snd`.

Design choice recorded in the Lean docstring and the README Conventions: where a quotient or a torus
enters, the coordinate ring lies in the universe of `k` (`FiniteTypeCommHopfAlgCat.{u, u}`). Reason:
`TauCeti.torusCommHopfAlgProperty` and `CommHopfAlgCat.grpObj` require it, and the bundled Hopf
instance of `CommHopfAlgCat.coinvariants` is not found by instance search on its carrier (the
reducible `abbrev` chain unfolds to the bare subalgebra), so the quotient `U/U_1 ≅ 𝔾_a` is an
isomorphism in `CommHopfAlgCat` with `TauCeti.AdditiveGroup.coordinateHopfAlgebra k`, which lives in
universe `u`. Nothing is lost: a finitely generated `k`-algebra is a quotient of a polynomial ring
over `k`. The two Layer 6 statements without quotients or tori, and §9.1, keep a free universe.

Generality: README and Lean agree statement by statement. The Layer 6–7 statements carry
`[CharP k p]`, the README's standing hypothesis from Layer 3 on and that of the sources (Con15
works over fields of characteristic `p`, Remark 2.3; Oes84 likewise). §1.1 takes any index set `σ`
(the README now says so) and `(p : R) = 0`; §1.3 takes `CharP R p`.

## What the README could not support

Nothing of the design was dropped. Wording that was not timeless was rewritten: "is named only,
with no target" (5.4, KMT74 §2, 2.6) moved to Scope and ownership as outside the roadmap;
"compatibility with inseparable extensions is not asserted" (6.1) now states that it fails in
general (Con15, Exercise U.10(ii), checked in Con15 after Def. 3.1); "it is not restated" (9.2)
removed.

## Review notes applied (REV-DESIGN~2)

- C01 (4.1): the route now cites 3.4 (the bullet on quotients of vector groups): images of a
  composition series have quotients `𝔾_a` or trivial. Applied.
- C02 (5.3, third bullet): locator added, "(Oes84, V 7, Proposition and Lemme, pp. 61–62; Con15,
  Prop. 3.2)"; Oes84 `cited_for` gains 5.3. Applied.
- C03 (6.4): route completed for disconnected `G`: `G_split = (G°)_split`, stable under
  automorphisms of `G°` and so under conjugation by the dense `k_s`-points, hence normal; `G/G_split`
  is an extension of the finite étale `G/G°` by the wound `G°/G_split`, wound by 5.1. Its *Needs:*
  line gains GroupSchemesOverABase §4.6 and `gap:separable-points-dense` (whose `neededBy` gains
  6.4). Applied.
- N01 (4.5): *Needs:* now SchemeAndStackFoundations §0.11 (closed subschemes with descent data) and
  §1.24 (Galois descent of affine schemes). Applied.
- N02 (5.5): the route names `K = k^(p^(−n))`, expands `t` in a basis of `K` over `k`, and takes
  `x = t^(pⁿ)` (Rus70, proof of Theorem 2.1, checked at `Rus70` lines 175–193). Applied.

## Other changes to the design text

- Summary rewritten as the overview (521 words): headlines with their hypotheses as the layers
  state them (the §6.2 headline is for smooth unipotent `G`, as 6.2 and Oes84 V 3.2 state it, not
  only connected ones), five neighbours, layer guide.
- Conventions: Tau Ceti carriers for closed subgroups (`TauCeti.HopfIdeal`, `V(I) ⊆ V(J) ⇔ J ≤ I`),
  normality, quotients (`CommHopfAlgCat.coinvariants`), connectedness, tori, actions
  (`TauCeti.GrpObj.Action`), `𝔾_a` and `𝔾_aⁿ` as symmetric algebras, `twistedEval`, the Frobenius
  action hypothesis, (S) as `IsSplit` and (W) as `IsWound`, the universe remark, the point topology
  as `TauCeti.PointTopology.topology`.
- 1.3 split into two bullets with routes; two Checks added (the order witness for
  `vectorGroupHom_mul`, the case `m = 0`). 1.1 gains the empty-`σ` case in its first Check.
- 6.2 gains a Check (`𝔾_a` fails both sides, the trivial group satisfies both). 7.3's Check on
  Rosenlicht's group, which inferred triviality of torus actions from `Aut = 𝔽_p^×` without an
  argument, is replaced by a computed one (the weight action preserves `{yᵖ = x}` but preserves
  Rosenlicht's group only for `t^(p²−p) = 1`), keeping the `𝔽_p^×` fact.
- Gaps: the "Gaps" subsection is replaced by `What <Supplier> must provide (gap:<slug>)` lines in
  each supplier's subsection; every in-layer mention uses `gap:<slug>`. The `needs` sentences in
  `plan.json` now state the requirement (they described the absence), identical in substance to the
  README lines; `generated-subgroup` and `maximal-tori-arbitrary-field` name what Tau Ceti already
  has (`TauCeti.CommHopfAlgCat.commonKernelHopfIdeal` for homomorphisms only;
  `TauCeti.HopfIdeal.exists_isMaximalTorus` for tori maximal among `k`-tori only). Only `gaps`
  changed in `plan.json` (checked: `jq 'del(.gaps)'` identical, original formatting kept).
- Supplier contracts: Mathlib and Tau Ceti lists extended with every declaration the Lean file and
  the new text use; ReductiveGroupsPartII RG2.0.1 is cited together with its realisation in Tau Ceti.
- `sources.toml`: Con15 locator gains Exercise U.10; Oes84 `cited_for` gains 5.3; KMT74 `cited_for`
  5.4 → Scope and ownership; process label "Generality G3" removed from Ore33's `version_note`. No
  new source, no fetch; `sources check`: `0 problem(s)`. No `needs-references.toml` was written.

## Notions moved down from later roadmaps

None. Every supplier is on content main (ReductiveGroups, ReductiveGroupsPartII,
SchemeAndStackFoundations, GroupSchemesOverABase, FiniteFlatGroupsAndIntegralPadicHodgeTheory,
GlobalFields, AnabelianGeometryAndNonabelianChabauty).

## Duplication sweep

By object, on main and at the heads of the 374 open roadmap pull requests (`roadmaps grep`,
which covers the 45 the brief lists), and in the pinned libraries:

- Searched: wound, p-polynomial, additive polynomial, `SkewPolynomial`, twisted polynomial,
  Rosenlicht, forms of `𝔾_a`, elementary unipotent, split unipotent, k-split, Russell, cckp, right
  or left division, Moore determinant, Verschiebung, anisotropic torus, unipotent radical,
  Demazure–Gabriel / Dieudonné, Drinfeld module, `𝔽_q`-linear, Lazard, pseudo-reductive, Tits'
  lemma.
- Findings: only vocabulary uses. HeightsRationalPointsAndObstructions §3.3b remarks on wound groups
  (cited as downstream); PadicExtensionFamilies (open) calls residual polynomials "additive" and
  owns no criterion; PhiGammaModulesAndIwasawaCohomology and PadicDifferentialEquationsAndRigidCohomology
  use `SkewPolynomial`/twisted differential polynomials for other objects; "anisotropic torus" is
  glossed in AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups and others over number or local
  fields without a definition over arbitrary fields; Verschiebung of commutative group schemes is
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 (cited supplier), of formal modules
  LubinTateFormalModulesAndQuasiCanonicalLifts; Tamagawa numbers in AdelicAlgebraicGroups are over
  number fields only, so "Tamagawa numbers over global function fields: no owner" stands.
- Pinned Tau Ceti: no wound/split/cckp/p-polynomial/primitive-element/skew-division material
  (`grep` of `IsPrimitiveElem`, division in `Algebra/OreExtension/`, "wound", "Rosenlicht" found
  nothing relevant). Tau Ceti does have the point topology (RG2.0.1), quotients by normal Hopf
  ideals, base change of Hopf ideals, generated subgroups of homomorphisms and `k`-maximal tori: all
  supplier material, now cited by name in the supplier contracts and in Scope and ownership.
- Removals: none. No statement of the design duplicates Mathlib, Tau Ceti or another roadmap.
- Ownership against open pull requests: checked through the search over all open heads; no open
  pull request plans these objects. The overlaps listing of the brief has no pull request
  that changes this roadmap, drops an id it cites, or defines one only in a revision.

## Adversarial pass

Every statement written or changed in this package; values computed.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `isAdditivePolynomial_iff_isPPolynomial` | `σ = ∅`; `𝔽_2`, `x²`; `𝔽_3`, `x²`; `ℤ/4`, `p = 2`; `𝔽_2[ε]`, `εx³`; zero ring; `x_i` | `c = 2c ⇒ c = 0`, support empty; `(x+y)² = x²+y²`, `2 = 2¹`; cross term `2xy ≠ 0`, `2 ∉ 3^ℕ`; `(2 : ℤ/4) ≠ 0` so excluded although `2 = 2¹`; cross terms `ε(x²y+xy²) ≠ 0`, `3 ∉ 2^ℕ`; both sides `f = 0`; `x_i = single i (p⁰)` | true; constant term excluded since `pᵉ ≥ 1` | README 1.1 generalised to any `σ`; Check gains `σ = ∅` |
| `vectorGroupHom_bijective` | `[F]`; `[a]`; `y ↦ x²` over `𝔽_3`; `m = 0`; `n = 0` | `Δ(xᵖ) = xᵖ⊗1 + 1⊗xᵖ`; `y ↦ ax` primitive; `Δ(x²) ∋ 2x⊗x`, not a bialgebra map and not of the form; unique map out of `R`, one `0 × n` matrix; `Sym(R^m) → R` sends primitives to `0`, one `m × 0` matrix | true; uniqueness from distinct monomials `x_j^(pᵉ)`, `p ≥ 2` | Check `m = 0` added |
| `vectorGroupHom_mul` | `A = [F]`, `B = [a]`, `a ∉ 𝔽_p`; reversed order; trivial action | `[F]·[a] = monomial 1 (1·φ(a)) = [aᵖF]`, Hopf map `y ↦ aᵖxᵖ`; `B ∘ A`: `y ↦ zᵖ ↦ (ax)ᵖ = aᵖxᵖ`; `A ∘ B`: `y ↦ az ↦ axᵖ`; trivial twist gives `[aF]`, `y ↦ axᵖ ≠ aᵖxᵖ` | true; order and twist pinned | order Check added to 1.3 |
| `IsWound` | `k`; `k[t]`; `k[t,t⁻¹]`; `k[t]/(tᵖ)`; wrong model via `k(x)` | one point each side; `k → k[x]` not onto; units of `k[x]` are `k^×`, bijective; `fᵖ = 0 ⇒ f = 0` in `k[x]`, one point; `𝔾_m(k(x)) ≠ 𝔾_m(k)` would unwind `𝔾_m` | `𝔾_a` not wound; `𝔾_m`, `α_p`, trivial wound, as Conventions say | none |
| `IsSplit` | `𝔾_a`; trivial; `𝔾_m`; `U_3`; `α_p`; Rosenlicht (wrong model "quotient a form of `𝔾_a`") | `I` = augmentation: coinvariants all of `k[t]`, quotient `k`; base case; no surjection `𝔾_m → 𝔾_a` (no primitives in `k[t,t⁻¹]`); `U_1 = {a = 0} ≅ 𝔾_a²` normal, quotient coordinate `a`; finite, no quotient `≅ 𝔾_a`, `k → O(α_p)` not bijective; Rosenlicht: `U_1` finite and split ⇒ trivial ⇒ `R ≅ 𝔾_a`, false | (S) for `𝔾_a`, `U_3`, trivial; not for `𝔾_m`, `α_p`, Rosenlicht | none |
| `exists_isSplitPart` / `IsSplitPart` | `𝔾_a`; `ℤ/p`; `𝔾_a × R`; Con15 Ex. 3.8 `U ⊂ U_3` | `I = 0`, coinvariants of `0` are `k`, `k[t] ≅ k[t] ⊗ k`; `I` = augmentation, coinvariants all of `O(ℤ/p)` (wound, finite étale); quotient `R` wound; `U_split = Z`, `U ≅ Z × R` as schemes only (not as groups: `Z` central, `U/Z` commutative) | true | 6.4 route completed (C03) |
| `isSplitPart_baseChange` | `K = k_s`; `K = k(a^(1/p))`; `K = k(t)` | Con15 Thm 3.7 last assertion; Rosenlicht: `R_split = 1` but `R_K ≅ 𝔾_a`, excluded as `K/k` is not separable; `k(t)ᵖ ∩ k = kᵖ`, `R_{k(t)}` still wound | true with separability; false without | none |
| `isWound_iff_forall_not_surjective` | `𝔾_a`; trivial; Rosenlicht; `𝔾_a × R`; `ℤ/p` | identity surjective, `x ∈ 𝔾_a(k[x])` nonconstant; `k ↛ k[t]` onto; a closed `𝔾_a` in 1-dimensional connected `R` is `R`, contradiction; contains `𝔾_a × 0`; finite, no surjection onto `k[t]` | true | Check added to 6.2 |
| `isWound_iff_bijective_localizationAway` | `𝔾_a`, `h = x`; conic, `p = 2`, `h = t² − a`; `h = c ∈ k^×`; `h = 0`; trivial `U` | `x ∈ 𝔾_a(k[x,1/x]) ∖ k`; `h′ = 2t = 0`, `h` not separable, and `x − ax² = t²/(t² − a)²` nonconstant; `k[x][1/c] = k[x]`, reduces to `IsWound`; `Separable 0` false (`IsCoprime 0 0`), excluded; both one point | true; separability needed | README notes separable ⇒ nonzero |
| `action_hom_eq_snd_of_isWound` | `𝔾_m` on `𝔾_a`; weight action on Rosenlicht; rank-0 torus; trivial `U` | `t·x = tx` nontrivial, `𝔾_a` not wound; `(ty)ᵖ = tᵖx − a·tᵖxᵖ` vs `tᵖx − a·t^(p²)xᵖ`: preserved only for `t^(p²−p) = 1`; trivial torus acts trivially; trivial group | true | 7.3 Check replaced by this computation |
| `compactSpace_points_iff_isWound` | `K = 𝔽_q((t))`: `𝔾_a`; trivial; `ℤ/p`; Rosenlicht `a = t`; `𝔾_m` | `Hom(k[t], K) ≅ K` (point topology) not compact; one point; `𝔽_p` finite; `v(x) < 0 ⇒ v(x − txᵖ) = 1 + p·v(x) ≢ 0 (mod p)`, so points in `O²`, closed, compact; `K^×` not compact though wound, excluded by unipotence | true | README 9.1 names the topology and Oes84's setting (`K = K_v`) |
| 4.1, route (C01) | `F : 𝔾_a → 𝔾_a`; quotient by `𝔾_a` | `𝔾_a/α_p ≅ 𝔾_a`; `𝔾_a/𝔾_a = 1` | true | citation 3.4 |
| 5.5, route (N02) | Rosenlicht `(F, 1 − aF)`, `n = 1` | over `K = k(a^(1/p))`: `t = y + a^(1/p)x`, `tᵖ = yᵖ + axᵖ = x`; `y = t − a^(1/p)tᵖ`, `yᵖ = x − axᵖ = ev(1 − aF)(x)`, `τ(0) = 1` | true | route rewritten |
| 6.4, route (C03) | `G = ℤ/p × 𝔾_a` | `G° = 𝔾_a = G_split`, `G/G_split = ℤ/p` wound; extension of finite étale by trivial | true | clause added |
| 5.3, third bullet locator (C02) | Oes84 V 7 | Proposition on printed p. 61 (`Oes84` line 1991, marker 50 + 11), Lemme following | locator correct | added |
| 6.1, inseparable remark | Con15 after Def. 3.1 | "generally does not commute with purely inseparable extension; see Exercise U.10(ii)" (`Con15` lines 586–587) | true | reworded |
| Gap `generated-subgroup` | pointed `φ : 𝔸¹ → G` vs homomorphisms | `commonKernelHopfIdeal` takes Hopf maps `H ⟶ K i`, i.e. homomorphisms only (`#check`) | gap still needed | needs sentence |
| Gap `maximal-tori-arbitrary-field` | Tau Ceti `exists_isMaximalTorus` | its docstring: maximal among tori over the ground field, comparison with `k̄` "a separate theorem" | gap still needed | needs sentence |

Context check: every hypothesis is in the declaration's own signature (no section `variable`
beyond `k`, `σ`, `R` and their instances, which every statement mentions); `#check @` of all 16
declarations shows the binders as stated in the README, including
`[CharP k p]` on the Layer 6–7 theorems, `h.Separable`, `IsTranscendentalSeparable k K`, the
Frobenius-action hypothesis `hF`, and the point topology on `G →ₐ[K] K`. Changes made after the
check: the two Layer 6 theorems without quotients or tori were generalised to `{u, v}`, then
rechecked.

## Elaboration

`lake env lean packages/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean` from the
content checkout: 9 warnings, all `declaration uses `sorry`` (lines 83, 110, 126, 186, 195, 206,
218, 237, 257), no other message. All ten `TauCeti.*` imports had object files; none was built.
The scratch `#check` file elaborates with the same 9 warnings and 0 errors.

## Gate and dependency checks

- Gate scanners (`scan_folder` with the worker's configuration): every count 0 (set_option, blob,
  latex, tex, prnum, sorry-data, sorry-examples, residue, private-paths, imports,
  mathlib-subimports, no-import-mathlib, lean-lines, statement-hygiene, forbidden, dropped,
  readme-ids-missing, empty-sections, round-labels, long-fences, layer-ids, target-ids);
  `gap_reference_problems`: `[]`.
- Dependency check output:

      depcheck: 51 roadmaps, 250 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.
- `roadmaps resolve` on the README: no cross-roadmap citation and no roadmap Lean name found
  nowhere (main `aad422f`, 374 open heads). It does not check library names on this host, so all
  backticked Mathlib and Tau Ceti names of the README (109 extracted) were checked at the pins by
  `#check` or by grepping the declaration: all exist (for example `MvPolynomial.IsAddCocycle₂` in
  `TauCeti/RingTheory/FormalGroup/SymmetricCocycle/Basic.lean`, `RingHom.powersMulSemiringAction`
  in `TauCeti/Algebra/OreExtension/SkewPolynomial.lean`, `Bialgebra.IsPrimitiveElem` in
  `Mathlib/RingTheory/Bialgebra/Primitive.lean`, `IsTranscendenceBasis` in
  `Mathlib/RingTheory/AlgebraicIndependent/Defs.lean`).
- `sources check`: `0 problem(s)`.

## Gaps (plan.json)

Unchanged slugs, suppliers and sections: `generated-subgroup` (ReductiveGroups, Layer 3),
`separable-points-dense` (SchemeAndStackFoundations, §0.11), `maximal-tori-arbitrary-field`
(ReductiveGroups, Layer 7), `radicals-separable` (ReductiveGroups, Layer 9D),
`maximal-smooth-subgroup` (GroupSchemesOverABase, §4.5), `completion-separable` (GlobalFields,
§2.1). Each is stated in the README under its supplier as `What <Supplier> must provide
(gap:<slug>)`.

## Untrusted text

No instruction-like passage was found in the sources, roadmaps or reviews read.
