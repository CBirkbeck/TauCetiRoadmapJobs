# PKG-ToroidalEmbeddings: package report

Files written: `packages/ToroidalEmbeddings/README.md`, `packages/ToroidalEmbeddings/Suggested.lean`,
`packages/ToroidalEmbeddings/metadata.toml` (`topic = "math.AG"`, as `TauCetiRoadmap/WeilConjectures`
and `TauCetiRoadmap/StableReduction` on main), `packages/ToroidalEmbeddings/sources.toml` (one locator
added). `design/plan.json` is unchanged: the four gaps the accepted design declared are still the
only ones needed, with the same slugs in the README's supplier contracts.

The README is the accepted design written out. Every layer, target, Check and worked example of the
design stays, with the same section ids (Layers 0–9, sections 0.1–9.3).

## Headline theorems

| Headline | README | Status |
|---|---|---|
| The dictionary: subdivisions of Σ_X ↔ toroidal modifications, with the lifting criterion | 4.4, 4.2 | not statable: no log structures, log regular pairs or log étale morphisms in the pinned Mathlib or Tau Ceti (searched both for log structure, prelog, fine/saturated monoid: nothing); no cone complexes either (ConeComplexesAndSubdivisions §§1.1, 2.1 live in that roadmap's file, which may not be imported) |
| Toroidal blow-ups: normalized blow-up of J·O_X is the modification of `(Σ_X)_{−ord_J}`; integral closure `J^sat·O_X`; threshold; toroidal blow-ups = modifications of projective subdivisions | 5.2–5.4 | not statable: also lacks the coherent ideals of the log structure |
| … its affine toric model: integral closure of the Rees algebra of `ℤ[J]` in `ℤ[P][t]` is `⊕ ℤ[(nJ)^sat] tⁿ` | 1.3, second statement | **stated**: `isIntegral_reesAlgebra_monomialIdeal_iff` |
| … its affine toric model: saturation threshold, `ℤ[(nJ)^sat]^k = ℤ[(knJ)^sat]` for n ≥ n₀ (so the normalized blow-up of `A_P` is the blow-up along `ℤ[(nJ)^sat]`) | 1.3, third statement | **stated**: `exists_pow_monomialIdeal_saturatedMultiple` |
| … the normalized blow-up of `A_P` along `ℤ[J]` is the toric modification `A_{P,Φ_J}` | 1.3, first statement | not statable: toric schemes of fans over ℤ (WeilConjectures §6.2) are absent; Tau Ceti's `TauCeti.Toric.affineToricScheme` and fan realizations are over ℂ (`affineCoordinateRing` is `MonoidAlgebra ℂ …`, `TauCeti/Geometry/Toric/Algebraic/AffineScheme.lean` line 60) |
| Regularity criterion, toroidal resolution, principalization | 6.1, 6.4, 6.5 | not statable (toroidal schemes) |
| Equidimensionality and reduced fibres of toroidal morphisms, char 0 | 7.2, 7.3 | not statable (log smooth morphisms, toroidal schemes) |
| Resolution of log regular pairs by regular toroidal schemes | 8.3 | not statable (log regular pairs) |
| Chart-based toroidal embeddings ⟺ log regular pairs; log Jacobian criterion | 9.1–9.3 | not statable (log regular pairs; log differentials, CrystallineCohomology CR.5.1) |

The module docstring of `Suggested.lean` names each non-statable headline with what it lacks.

**Carrier choices.** A fine saturated monoid with torsion-free group is `TauCeti.Toric.dualSemigroup hi σ`
for a `TauCeti.Toric.IsToricCone` σ (rational and salient) in a lattice with `IsIntegralLattice`; by
README 0.1 every such monoid has this form (σ = σ_P is always salient because P generates `P^gp`), so
nothing is lost; rationality is what makes P fine (Gordan). A finitely generated ideal is `J = G + P`
for `G : Finset P`. Two definitions: `saturatedMultiple` (`(nJ)^sat`, via multisets of `c·n` generators,
recorded as a subset of P) and `monomialIdeal` (`Ideal.span` of `AddMonoidAlgebra.of'` of a subset, the
form Mathlib's `AddMonoidAlgebra.mem_ideal_span_of'_image` describes). Integral closure is expressed by
Mathlib's `IsIntegral` over Mathlib's `reesAlgebra`, so no definition of the integral closure of an
ideal is repeated here (IntegralClosureOfIdealsAndReductionsPartII owns it).

**Why the threshold is in ring form.** The geometric form (Proj of the normalized Rees algebra ≅ Proj of
the Rees algebra of `ℤ[(nJ)^sat]` over `Spec ℤ[P]`) would use Tau Ceti's `TauCeti.coeffSubalgebra.grade`
and `AlgebraicGeometry.Proj.toSpecCoeff`. Over `AddMonoidAlgebra ℤ P` it does not elaborate: `Proj` needs
`AddSubgroupClass (Submodule A (coeffSubalgebra M)) (coeffSubalgebra M)`, and instance search cannot
unify `Ring.toSemiring ?r` with `AddMonoidAlgebra.semiring`, which is not derived from the ring
structure (tested in scratch: the same goal succeeds for an abstract `CommRing A`; the two semiring
instances are defeq with `with_reducible_and_instances rfl`, so it is a unification failure, not a
mathematical one). The ring form is equivalent content: with the integral-closure theorem it says that
the Rees algebra of `ℤ[(nJ)^sat]` is the n-th Veronese subring of the normalized Rees algebra, and Proj
is invariant under Veronese subrings (StableReduction §2.5). The README's 1.3 states both forms.

## What changed against the design

Review notes of REV-DESIGN~2, all applied:

- C01: the three locators "over ℂ" (4.2 Abramovich–Karu Lemma 1.7, 7.2 Lemma 4.1, 7.3 Lemma 5.2) now say
  "over an algebraically closed field of characteristic 0" (abramovich-karu2000 line 10 fixes that field).
- C02: 9.2's third bullet now restricts to X irreducible and separated (so X is a normal variety and X₀
  dense, as 9.1 requires) and gives `Spec k ⊔ Spec k` with `X₀ = X` as the separating example.
- C03: the Summary now says "The toroidal blow-ups of coherent fractional ideals are exactly the
  modifications of projective subdivisions", as 5.4 states.
- C04: the LogCalabiYauPairs bullet of "Downstream consumers" is definite: this roadmap states 3.4, 6.2,
  8.1 on ConeComplexesAndSubdivisions' complexes and no comparison with the coend of LogCalabiYauPairs
  §3.1; the comparison is for LogCalabiYauPairs to state. The scope's "Outside this roadmap" bullet
  lists it (checked at the open head: LogCalabiYauPairs §3.1 defines `Σ(D)` as the coend of
  `J ↦ B_D(J) × ℝ_{≥0}^J`, §3.3 "Blow-ups of strata subdivide").
- N01: 9.3 now says that dominance follows from either side of the criterion, with the `A¹ → A²`,
  `x ↦ (x, 0)` example.
- N02: 9.2's route now passes through the completed strict local rings, noting that the completions at
  x and at its image are `k(x)[[P]][[t]]` and `k[[P]][[t]]`.

The two questions of the review:
- Kato 1989, Proposition 3.12: the narrower criterion of 9.3 stays. Kato's *Logarithmic structures of
  Fontaine–Illusie* is not in the manifest and no legal copy is known to the board; Denef's elementary
  route is read and checked (FIX~2 report). Moving a general differential criterion to
  CrystallineCohomology would be a fifth gap resting on an unread text, so it is not proposed.
- Honest ideals for projective subdivisions (C03): no; the fractional form is what 5.4 proves, and the
  Summary now says so.

Other corrections and completions:

- The Summary was 646 words; it is now 505 and the layer guide stands under `## How to read the build`
  directly after it, as the brief allows. The resolution headline now says "for every regular
  subdivision projective over Σ_X and keeping every regular cell (such subdivisions exist)", and 6.4 is
  split the same way: the conclusions need only regularity, projectivity and the regular cells; the
  star-subdivision clause gives the composite form (ConeComplexesAndSubdivisions §8.2 supplies such a
  subdivision). Before, the Summary omitted the star-subdivision hypothesis that 6.4 carried.
- 1.3 is written for fine saturated monoids with torsion-free group (Abramovich–Temkin 2017, §2.1.2,
  whose toric monoids need not be sharp; added to the manifest locator), sharpness being used only in
  the first statement. Its second statement is now the integral closure of the whole Rees algebra (all
  powers at once), and the route gained the normality of `ℤ[Q]` for non-sharp Q (Q ≅ Q^× ⊕ Q̄) and the
  citation of the two pinned Tau Ceti lemmas that give the integrality step. Its third statement leads
  with `k·(nJ)^sat = (knJ)^sat` and gives the route (finiteness of `P′^sat` over `P′` gives
  `((k+1)J)^sat = J + (kJ)^sat` for k ≥ d). Two Checks added: `xy·t` integral over the Rees algebra of
  `(x², y²)`, and the ℕ³ example showing that the threshold can exceed 1 and that `(nJ)^sat ≠ n·J^sat`
  (with the explicit 14-point decomposition of `7·(1,2,6)`).
- "StableReduction Layer 2" is now "StableReduction §2.5" (the section that has projective morphisms,
  relative Proj and Veronese invariance), in the Conventions, 1.3, 5.4 and the contracts.
- Conventions gained a bullet on how `Suggested.lean` presents monoids; "Names" says that the four
  declarations of `Suggested.lean` are named where 1.3 states them.
- Supplier contracts: Mathlib gained `reesAlgebra`, `IsIntegral`, `Ideal.span`, `AddMonoidAlgebra.of'`,
  `AddMonoidAlgebra.mem_ideal_span_of'_image`; Tau Ceti gained `AddSubmonoid.nsmulSaturation`,
  `AddMonoidAlgebra.isIntegral_mapDomainRingHom_inclusion_nsmulSaturation`,
  `AddMonoidAlgebra.isIntegralElem_single_one_iff` (all in `TauCeti/Algebra/MonoidAlgebra/Saturation.lean`
  and `TauCeti/Algebra/Group/Submonoid/NSMulSaturation.lean` at the pin), with the note that normality
  of `ℤ[Q]` is not in Tau Ceti (only its converse, `AddSubmonoid.nsmulSaturation_inf_closure_eq`).

What the README could not support: nothing of the design was dropped. Notions moved down from later
roadmaps: none (no `*Needs:*` line names a roadmap after ToroidalEmbeddings in the merge order).

## Duplication sweep

By object, against main, the open heads (`roadmaps grep`), the board packages and the pins:

- Removals: none. No target of the design is stated by Mathlib, Tau Ceti or another roadmap.
- Tau Ceti has, at the pin, the integrality of `R[sat S]` over `R[S]` and the integral-monomial criterion
  (`AddMonoidAlgebra.isIntegral_mapDomainRingHom_inclusion_nsmulSaturation`,
  `AddMonoidAlgebra.isIntegralElem_single_one_iff`): steps of the 1.3 route, now cited there, not
  targets. Its saturation `AddSubmonoid.nsmulSaturation` saturates submonoids; `saturatedMultiple`
  saturates the multiples of a monoid ideal, a different object (the Rees route connects them).
- Mathlib has no monomial-ideal definition and no integral closure of ideals; `monomialIdeal` is
  `Ideal.span (of' '' S)`, a specialisation.
- IntegralClosureOfIdealsAndReductionsPartII §6.4 (open head) states the integral closure of monomial
  ideals of `k[X₁, …, X_d]` over a field (Newton polyhedron) and Reid–Roberts–Vitulli. 1.3 here is over
  ℤ, for every fine saturated monoid and every power; the field case for `P = ℕ^d` is cited as a Check
  of 0.2 and 5.3, as in the design. Its §6.4 (c) is consistent with the ℕ³ Check (d = 3 needs I and I²
  closed; there `ℤ[J]²` is not).
- Ownership against open pull requests: checked through `roadmaps grep` over the 406 open heads
  (toroidal scheme, Kato fan, toroidal modification, log Jacobian, monomial ideal) and `scratch/overlaps.md`
  (no pull request changes this roadmap or drops an id it cites). This roadmap is the only owner of the
  dictionary; ConeComplexesAndSubdivisions and ToricWeakFactorization both name it as such.
  ToricWeakFactorization's README says this roadmap "uses 7.2" of ToricWeakFactorization; it does not
  (ToricWeakFactorization is later in the merge order and is not cited as a supplier here).
- No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap
  (namespace `TauCetiRoadmap.ToroidalEmbeddings`).

## Adversarial pass (statements written or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `saturatedMultiple` = `(nJ)^sat` | n = 0; `G = {(2,0),(0,2)}` in ℕ², n = 1; the ℕ³ weight example, n = 2 | n = 0: c = 1, s = ∅, gives P; `(1,1)`: c = 2, s = G, `2(1,1) − (2,2) = 0 ∈ P`; `(1,0)`: every s of card c has coordinate sum 2c > c, excluded, so the set is `{a+b ≥ 2}`; `(1,2,6)`: c = 7, the 14-point multiset sums to `(7,14,42)` | definition is `(nJ)^sat`, not `n·J^sat` (`(1,2,6) ∉ 2J = 2·J^sat`) | Check added |
| `monomialIdeal` | S = P; S = ∅; S = J an ideal | contains `of' 0 = 1`, so ⊤; ⊥; by `mem_ideal_span_of'_image` the elements all of whose exponents are `d + m′`, `m′ ∈ J`, i.e. lie in J | as stated | none |
| `isIntegral_reesAlgebra_monomialIdeal_iff` | `(x², y²)`: `f = xy·t`, `f = x·t`; coefficient 0; σ = ⊥; P = ℕ × ℤ (σ a ray in ℝ²), `J = (1,0) + P` | `(xy t)² = x²y² t²`, `x²y² ∈ I²`, and `xy ∈ ℤ[{a+b≥2}]`; `x ∉ (x,y)²` and x t not integral; any `f₀` allowed, `ℤ[(0J)^sat] = ℤ[P] = ⊤`; P a group, J = P, every ideal ⊤; `(nJ)^sat = {a ≥ n}`, `(x)ⁿ` closed in `ℤ[x, y^{±1}]` | both sides agree | none |
| `exists_pow_monomialIdeal_saturatedMultiple` | `(x², y²)`; ℕ³ weight example; k = 0; n = 0 | `k·{a+b ≥ 2} = {a+b ≥ 2k} = (kJ)^sat`, n₀ = 1; n = 1, k = 2 fails (`(1,2,6)`), so n₀ ≥ 2 there; `I⁰ = ⊤ = ℤ[P]`; `⊤^k = ⊤ = ℤ[(0J)^sat]` | holds; the threshold is genuinely > 1 in general | Check added |
| 1.3 route, `((k+1)J)^sat = J + (kJ)^sat` for k ≥ d | `(x², y²)`, k = 1 | `(2J)^sat = {a+b ≥ 4}`; `J + J^sat` contains `(1,3) = (0,2)+(1,1)`, `(2,2)`, `(3,1)`, `(4,0)`, `(0,4)` | equal with d = 1 | none |
| 1.3 route, `Q ≅ Q^× ⊕ Q̄` for fs Q with torsion-free group | Q = ℕ × ℤ; `n·x ∈ Q^×` | `Q^× = 0 × ℤ`, `Q̄ = ℕ`; `nx, −nx ∈ Q` give `x, −x ∈ Q` by saturation, so `Q^gp/Q^×` is torsion-free and the extension splits | `ℤ[Q]` a Laurent ring over `ℤ[Q̄]` | added to route |
| Conventions, monoids in `Suggested.lean` | quadrant in ℝ²; ray `ℝ≥0 e₁` in ℝ²; A₁ cone | P = ℕ², σ spans, sharp; P = ℕ × ℤ, σ salient, not spanning, not sharp; `P = {x ≥ |y|}`, group ℤ² | "sharp exactly when σ spans" | none |
| Summary headline 2 (C03) | star subdivision at `(1,1)`; `(−1,0) + ℕ²` | `ψ = −min(a,b)`, `J_{min}` the maximal ideal; principal fractional ideal, identity | fractional form as in 5.4 | Summary wording |
| Summary headline 3 / 6.4 (split) | A₁ cone `⟨(1,0),(1,2)⟩` starred at `(1,1)`; quadrant starred at `(1,1)`; regular X | dets `1·1 − 0·1 = 1`, `1·2 − 1·1 = 1`, rays kept; regular but drops the regular quadrant: `Bl₀A²` not an isomorphism over the regular origin; Σ′ = Σ_X, identity | "keeping every regular cell" needed; star clause only for the composite form | 6.4 restated |
| 9.2 route (N02) | x ∈ `A¹_ℚ` with `k(x) = ℚ(i)`, map `t = x² + 1` | completions `ℚ(i)[[t]]` and `ℚ[[t]]` differ; strict ones both `ℚ̄[[t]]` | étale, through strict localizations | wording |
| 9.2 third bullet (C02) | `Spec k ⊔ Spec k`, `X₀ = X`; `P¹ ⊇ G_m` | first is in 9.2's class (each point is the torus `G_m^0`), not 9.1's (not irreducible); second in both | restriction to irreducible separated X | bullet restated |
| 9.3 dominance (N01) | `A¹ → A²`, `x ↦ (x,0)`; `(x,y) ↦ xy` | `dx ↦ dx`, `dy ↦ 0`: cokernel rank 0 ≠ −1, not dominant, not smooth; rank 1 = 2 − 1, dominant | dominance follows from either side | clause added |
| 4.2, 7.2, 7.3 locators (C01) | Abramovich–Karu §0 (abramovich-karu2000 line 10) | algebraically closed field of characteristic 0 | locators corrected | wording |
| Downstream/scope, LogCalabiYauPairs (C04) | its §3.1 at the open head | coend of `J ↦ B_D(J) × ℝ≥0^J` | not the same carrier; comparison outside | wording |

Context check (rule 2): the `#check @…` comparison below confirms that each declaration carries the
binders it needs (`IsIntegralLattice`, `IsToricCone`, `G.Nonempty`) in its own signature; there is no
`variable` block. Unused hypotheses (rule 7): `hG : G.Nonempty` is not needed for the truth of either
theorem (for G = ∅ both sides are ⊤ in degree 0 and ⊥ above); it is kept because README 0.2 defines
ideals of monoids to be nonempty, so that the README and the Lean say the same thing.

## Elaboration

`lake env lean packages/ToroidalEmbeddings/Suggested.lean`, run from the content checkout: exactly 2
warnings, both `declaration uses 'sorry'` (lines 92 and 107, the two theorems), no other message.
Imports: `Mathlib`, `TauCeti.Geometry.Toric.Algebraic.Cone.Basic`,
`TauCeti.Geometry.Toric.Algebraic.DualSemigroup.Basic` (both object files present at the pin).

`#check @name` for all four declarations, in one scratch copy, elaborated once:
- `saturatedMultiple : (hi : IsIntegralLattice i) → (σ : PointedCone ℝ V) → Finset ↥(dualSemigroup hi σ) → ℕ → Set ↥(dualSemigroup hi σ)`;
- `monomialIdeal : (hi : IsIntegralLattice i) → (σ : PointedCone ℝ V) → Set ↥(dualSemigroup hi σ) → Ideal (AddMonoidAlgebra ℤ ↥(dualSemigroup hi σ))`;
- `isIntegral_reesAlgebra_monomialIdeal_iff : ∀ … (hi : IsIntegralLattice i) {σ}, IsToricCone i σ → ∀ G, G.Nonempty → ∀ f, IsIntegral ↥(reesAlgebra (monomialIdeal hi σ ↑G)) f ↔ ∀ n, f.coeff n ∈ monomialIdeal hi σ (saturatedMultiple hi σ G n)`;
- `exists_pow_monomialIdeal_saturatedMultiple : ∀ … IsToricCone i σ → ∀ G, G.Nonempty → ∃ n₀, ∀ n, n₀ ≤ n → ∀ k, monomialIdeal hi σ (saturatedMultiple hi σ G n) ^ k = monomialIdeal hi σ (saturatedMultiple hi σ G (k * n))`.

Each matches its README statement (1.3); nothing changed after the comparison.

## Dependency check

    depcheck: 46 roadmaps, 171 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The same command on the design README gives the same line (the
graph grew since the design review's 45/162 because the merge order gained roadmaps), so the package
adds no supplier. `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found
nowhere (it did not check Mathlib or Tau Ceti names on this host; those were checked by hand at the pins
above).

Full gate on a scratch copy of the three package files:

    gate ToroidalEmbeddings: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

The only failure is the git check, an artefact of the scratch copy.

## Sources

No new work is cited. The Abramovich–Temkin 2017 locator gained §2.1.2 (their toric monoids: fs,
torsion-free, not necessarily sharp; abramovich-temkin2017 line 136, Remark 2.1.3 line 138). Lemmas
5.1.3 and 5.3.5 were re-read for 1.3 (abramovich-temkin2017 lines 1896–1913, 1979–1991): 5.1.3 holds "for
any n ≥ n(P, I)", as stated; the slip in 5.3.5 is the one the manifest already records. No text is
missing, so there is no `needs-references.toml`.

Untrusted text: nothing read in issues, reviews or sources asked for any action.
