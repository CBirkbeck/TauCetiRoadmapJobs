<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/28031#issuecomment-7529073975 -->
Review (claude) of 579c844

Verdict: accepted
Conditional on the announced gaps: `functorial-resolution-of-pairs`, `functorial-principalization-of-monoidal-triples`, `kato-completed-local-structure`

**Source independence:** 28 passages compared with 6 sources, none shared; largest share abramovich-temkin2019, 35 of about 122 locators; contents compared with abramovich-temkin2019: independent.

**Research link:** 8.4 and 8.5 are the main theorems of Abramovich–Temkin 2019, extending Abramovich–Karu–Matsuki–Włodarczyk 2002 and Włodarczyk 2003 from varieties to quasi-excellent ℚ-schemes; Layers 1–4 are Abramovich–Temkin 2017 and 2018; Bittner 2004 uses the theorem to present the Grothendieck ring of varieties. Rests on the README's References and on the texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted, conditional on its three declared supplier gaps. I found no false
or unsupported statement: all fifteen sampled targets agree with their sources at the cited locators,
`Suggested.lean` elaborates with `sorry` as its only warning, its single theorem resists the one-tactic
probe, and every supplier citation resolves on main or at the supplier's open head. There are two small
corrections and one format note, none blocking.

There are no findings.

## C01 — Section 1.4 cites Włodarczyk 2009, Definition 1.1.2, for the loci `X₋` and `X₊`, but that definition only says when a limit exists

A reader who opens the cited definition to compare the sign of `X₋` finds no locus there and cannot
check the convention against this source. In the arXiv text the roadmap cites (math/0601649v1),
Definition 1.1.2 defines existence of `lim_{t→0} tx` and `lim_{t→∞} tx` by extension to `𝔸¹` and to
`ℙ¹ ∖ {0}` (wlodarczyk2009 line 118); the sets `B₋`, `B₊` of points whose limit does not exist are in
Definition 1.1.3 (wlodarczyk2009 lines 121–125). Definition 1.1.2 is the right locator for the limit
convention of the Conventions, where it is not cited.

The smallest change: in the first sentence of 1.4 (line 481) write "Włodarczyk 2009, Definitions 1.1.2
and 1.1.3", and extend the `wlodarczyk2009` locator in `sources.toml` in the same way. It would also
help to say that Definition 1.1.3 there pairs `B₊/K*` with `X₁`, the opposite of the labelling of 6.1,
which follows Abramovich–Karu–Matsuki–Włodarczyk, Definition 2.1.1.

## C02 — Five terms taken from the Abramovich–Temkin papers are used as hypotheses without being defined

An implementer of 3.2, 3.4 or 4.3 has to open the source to learn what is assumed. The terms are
neither in general use nor defined in the roadmap or in ToroidalEmbeddings (I searched its head for
each):

- "strictly local" action, a hypothesis of the first item of 3.2 and used in 3.4 and 8.2 (lines 653,
  661, 709, 714). Abramovich–Temkin 2017 defines it in §3.2 as a local action whose closed orbit is a
  point (abramovich-temkin2017 line 586); 1.2 defines only "local".
- "reduced image" of a multiset of characters (3.4 line 709, 4.1 line 763): the image with the zero
  characters removed.
- the "centre C" of a toroidal scheme with a local action (3.4, line 702).
- "potentially taut or loose" actions (4.3, line 821).
- the "`G_x`-localization" (3.1, line 632); 1.2 defines the equivariant localization along a special
  orbit only.

The smallest change is one defining clause at each first use, for example in 1.2 after "local": "and
*strictly local* when moreover the closed orbit is a single point", with the source's locator.

## N01 — Checks that use a later section do not say so in the `*Needs:*` line

The Checks of 0.3 (the category `Bl_rs` of 0.4), 3.1 (3.4), 4.1 (4.4), 6.1 (6.2), 6.2 (6.3) and 8.4
(8.5) refer forward. None creates a cycle; a clause "(used by the Check only)" in each `*Needs:*` line
would say so.

## Verified sound

**Elaboration.** `lake env lean` on `packages/WeakFactorizationOfBirationalMaps/Suggested.lean` at the
pins: exit code 0, one warning (`declaration uses sorry`, on `exists_weakFactorization`). No
`set_option`, no `lemma`, no sorry'd data, 0 lines over 100 characters, one module docstring, a
docstring on each of the 5 declarations.

**Signatures.** `#check @name` for the 5 declarations: every hypothesis of `exists_weakFactorization`
(regularity, Noetherian, separated, the two quasi-excellence hypotheses, the two characteristic-zero
hypotheses, `IsProperBirational φ`) is an explicit binder of the theorem and appears in the elaborated
type; nothing is carried by a section variable. The written-out quasi-excellence agrees with
SchemeAndStackFoundations §0.21 (`IsQuasiExcellentRing := IsGRing ∧ IsJ2`, `IsJ2` being openness of
the regular locus of every finite type algebra, on every affine open by its `.affine_iff`).

**Padding probe.** On a copy of the file, `first | rfl | simp | infer_instance | exact ⟨_, _, trivial⟩`
fails on `exists_weakFactorization`. The four definitions are the ones its statement needs; none is
an API lemma, a boundary case or a mirror of a Check. Nothing is padding.

**Headline theorems.** The Summary names four. Weak factorization of proper birational maps (8.5) is
stated. Functorial factorization of blowings up (8.4), toroidal weak factorization (7.2, 7.3) and
torification (4.4, with toroidal quotients 3.3) are named in the module docstring as not statable,
with Luna's lemma (2.3). I checked the reasons at the pins: no declaration matching
`NormalCrossing`, `LogStructure`/`PrelogRing`, a regular morphism of schemes, or a diagonalizable
group scheme acting on schemes exists in the pinned Mathlib or Tau Ceti (the only `Diagonalizable`
hits in Tau Ceti are a coordinate ring in `TauCeti/Algebra/Lie/E6/Minuscule/Generation.lean`).

**Library declarations opened at the pins** (name and file):
`AlgebraicGeometry.Scheme.PartialIso` and `.trans` (`Mathlib/AlgebraicGeometry/Birational/Birational.lean`;
the structure has the fields `dense_source` and `dense_target`, which is what excludes the empty
source below); `AlgebraicGeometry.Scheme.Hom.image`, `.imageι`, `IdealSheafData.subscheme`, `.support`
(`Mathlib/AlgebraicGeometry/IdealSheaf/Subscheme.lean`); `Scheme.Hom.normalization`
(`Mathlib/AlgebraicGeometry/Normalization.lean`); `IsFinite.of_isProper_of_locallyQuasiFinite`
(`Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean`); `Algebra.H1Cotangent`
(`Mathlib/RingTheory/Extension/Cotangent/Basic.lean`); `IsDominant`, `Scheme.IsSeparated`;
Tau Ceti `IdealSheafData.blowup`, `blowupToBase`, `isProper_blowupToBase`
(`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`), `blowupLift`,
`existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` (`Blowup/UniversalProperty.lean`),
`isIso_blowupToBase_restrict_of_disjoint_support` (`Blowup/Restriction.lean`), `blowupMap`,
`isPullback_blowupMap_of_flat` (`Blowup/Pullback.lean`); `TauCeti.AlgebraicGeometry.IsModification`
(proper, an isomorphism over a dense open with dense preimage) and `.isIso_of_isFinite` (reduced
source, integral normal target); `TauCeti.AlgebraicGeometry.IsRegular`; `TauCeti.Excellence.IsGRing`,
`TauCeti.Excellence.regularLocus`; `TauCeti.SchemeAction.orbit`; `TauCeti.stabilizer`
(`TauCeti/CategoryTheory/Monoidal/Cartesian/Stabilizer/Basic.lean`);
the namespace `TauCeti.AffineInvariantQuotient`. All exist with the meaning the README gives them.
The five backticked names the README presents as its own are the five declarations of
`Suggested.lean`.

**Sources: the seeded sample, 15 of 15 targets verified at their locators.**

- 0.1: Abramovich–Karu–Matsuki–Włodarczyk, Definition 1.5.3 (akmw2002 line 578); Abramovich–Temkin
  2019, §1.6 (abramovich-temkin2019 lines 180–192). The source asks for reduced schemes; the README
  adds separatedness, a stronger hypothesis.
- 0.2: §2.1.8, Lemma 2.1.9, §2.1.10 (lines 272–319).
- 0.3: §2.3 and §2.3.1 (lines 456–467); the source's boundary is simple normal crossings, as the
  README says.
- 1.2: Abramovich–Temkin 2018, §§3.1.3, 3.1.4, 3.2.1, 4.1.1, 5.1.8–5.1.13, Lemma 5.1.10, Proposition
  5.1.16 (abramovich-temkin2018 lines 452–486, 504–508, 1184–1228); Abramovich–Temkin 2017, Lemma
  3.2.4 (line 613).
- 1.3: §5.1.7, Theorem 5.1.2 (i), §4.4 (lines 1179, 1147, 616–633).
- 1.4: §5.1.17, Lemma 5.1.18, Lemma 5.3.8 (lines 1232–1249, 1411); AKMW Definitions 2.1.1 (2), 2.1.2
  and Example 2.2.1 (akmw2002 lines 750–813). The source's `X₊ = X ∖ V(A₋)` is the README's `X₋`, as
  the README says. Włodarczyk 2009: see C01.
- 3.2: Abramovich–Temkin 2017, Proposition 3.2.10, Theorem 3.2.14, Corollaries 3.2.16, 3.2.18 (lines
  666–676, 730–745, 799–807, 829–830).
- 3.5: Proposition 5.5.2, Lemma 5.5.3 (lines 2132–2170).
- 4.1: §§4.2.1, 4.2.7, 4.2.8, 4.2.12, Remark 4.2.2, Lemmas 4.2.4, 4.2.6, 4.2.11, 4.2.13 (lines
  1371–1453).
- 4.4: §§5.3.1, 5.3.3, Lemma 5.3.2, Theorem 5.3.8, §5.4.1, Theorem 5.4.2, Theorem 1.1.2, Lemma 5.5.5,
  Proposition 5.5.6 (lines 1955–1975, 2020–2031, 2080–2109, 51–65, 2177–2187). The dense free open is
  a hypothesis of Theorem 1.1.2 and gives fullness for 5.4.2 (iv), as the README combines them.
- 5.1: Abramovich–Temkin 2019, §4.1, Assumption 4.1.1, Lemma 4.1.2 (lines 802–907).
- 6.3: Appendix A, Steps 1, 2a–2e (lines 1582–1708).
- 8.3: §5.4.1, Lemmas 5.4.2, 5.4.3 (lines 1151–1223); AKMW Proposition 4.2.1 and Lemma 4.2.2 (akmw2002
  lines 1541, 1575–1589).
- 8.4: §1.2 conditions (1)–(5), Theorem 1.2.1, Definitions 1.3.1, 1.3.2, Theorem 1.3.3 (1) (lines
  42–122), proof in §5.4 (lines 1256–1275).
- 8.5: §1.6 (lines 180–192); AKMW Theorems 0.1.1 and 0.3.1 (akmw2002 lines 30, 103–135); Bonavero,
  the refinements after Théorème 1.1 (bonavero2002 lines 89–101); Włodarczyk 2009, Theorem 0.0.1 (1),
  (3) (wlodarczyk2009 lines 21–41).

Outside the sample I also read Abramovich–Temkin 2018, §§5.5.1, 5.5.3 and Theorem 5.6.4 (for 2.2,
2.3), Abramovich–Temkin 2019, §§4.2, 4.3, 5.2, 5.3 (for 5.2, 6.2, 8.1, 8.2), Temkin 2018, Theorem
1.1.11, and the Stacks tags 0C5R, 0C5S. No locator was flagged by the author as unverified.

**Adversarial table** (values computed by me).

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 0.1, `IsProperBirational` | `𝔸¹ ⊂ ℙ¹`; empty source; `X₁ = X₂ = ∅`; dimension ≤ 1 | Γ is the graph, isomorphic to `𝔸¹`: proper over `𝔸¹`, not over `ℙ¹`, so excluded. An empty source would make Γ empty and the predicate true for any `X₁`, `X₂`; `dense_source` forbids it unless `X₁ = ∅`. Empty schemes: holds, chain `l = 0`. Dimension ≤ 1: fibres of `Γ → X_i` are finite, so finite birational onto a normal scheme, an isomorphism | sound |
| 0.2, projective birational morphisms are blow-ups | `(x², xy)` on `𝔸²` | `(x², xy) = (x)·(x, y)`; blow-up equals that of `(x, y)`; `I_f = (x, y)` has no invertible factor | sound |
| 0.3, normal crossings of centres | `V(y − x²)`, `D = V(xy)`; nodal cubic | `y − x²` is not a unit times `x` or `y`: fails. Cubic: `uv = y² − x²s² = y² − x²(1 + x)`, `du ∧ dv = 2s dx ∧ dy ≠ 0`, `V(u, v) = {x = y = 0}`: holds étale-locally; in `O_{X,z}` the equation is irreducible and lies in `m²`: fails | sound; the two readings are told apart |
| 0.4, `WeakFactorization` | `X → X ⊔ C ← X`; unit ideal; zero ideal; `l = 0` for the identity | Ideal of C is 0 on C, Proj of its Rees algebra is empty, so the inclusion is a blow-up along a regular centre; excluded only by `isDominant`. Unit ideal: empty regular centre, the step is an isomorphism. Zero ideal: support is everything, disjointness from the dense U forces the scheme empty. `l = 0`: the fields `V`, `ι`, `first`, `last`, `step` elaborate for `PartialIso.refl X` | sound |
| 1.2 | weights (1, 2) at (0, 1); `μ₂` on `ℤ[x]` | `t·(0, 1) = (0, t²)`: stabilizer `μ₂`. Coinvariant ideal `(x)`, fixed scheme `V(x)`, against `V(2x)` | sound |
| 1.3 | weights (1, 1) on `𝔸² ∖ 0` and on `𝔸²` | quotient `ℙ¹` with fibres single orbits; on `𝔸²` the fibre over the point has the origin and the punctured lines | sound |
| 1.4, sign | weight 1 on `𝔸¹`; weights (1, 1, −1) | `A_{<0} = 0`, `X₋ = ∅`, `X₊ = 𝔸¹ ∖ 0`. `X₋ = {z₃ ≠ 0}`, invariants `z₁z₃, z₂z₃`: `𝔸²`; `X₊ = {(z₁, z₂) ≠ 0}`: charts `z₂/z₁, z₁z₃`, the blow-up of the origin; `{0}⁺ = {z₃ = 0}` | sound |
| 2.3 (i), derived module | `k[x]/(x²)`, x of weight 1 | `H₁(L) = xA·e`, `H₁(L) ⊗ k` spanned by `x·e` (weight 3); `H₁(L ⊗^L k)` spanned by e (weight 2); the map is zero; `μ₃` trivial on the first only | sound |
| 3.2, 3.3 | `(𝔸², V(xy))`, weights (1, −1) | chart `ℕ² → ℤ`, `(a, b) ↦ a − b`; `M₀ = ℕ(1, 1)`; quotient `Spec k[xy]` with chart `A_{M₀}` | sound |
| 3.5 | same; weights (1, 1, −1) with `V(xyz)` | `X₊ = {x ≠ 0}`, quotient `Spec k[xy]`, the identity; second: blow-up of the origin of `𝔸²` with boundary `V(uv)` | sound |
| 4.1 | weights (1, −1); (1, 1, −1); weight 1 on `𝔸¹` | `I₁ = (x)`, `I₋₁ = (y)`; `σ⁰ = {1, 1, −1, −1}`, `I = (x, y)²(z)²`; `I₋₁ = 0` on `𝔸¹` and the unit ideal on `𝔾_m` | sound |
| 4.4 | toroidal case; `B_Z`; weights (1, 1, −1) | `σ⁰ = ∅`, `I_X = O`; on `B_Z`, `A₋₁ = 0` so `I_{σ⁰} = 0` and the blow-up is empty (fullness is needed for (iv)); `Bl_{Ĩ₊}(X̃₊)` is the blow-up of the origin while `Bl_{Ĩ₊}(Ỹ) = 𝔸²` | sound |
| 5.1 | weights 0, 1 on `ℙ¹_S`; S two points | `ss₀ = {T₀ ≠ 0}`, `ss₁ = {T₁ ≠ 0}`, `ss₂ = ∅`. Two points: `un₁` is everything, `ss₁ = ∅` although `0 ≤ 1 ≤ 2`. Inclusion: `ss_a = {b_min ≤ a ≤ b_max}`, so `ss_{a₁} ⊄ ss_{a₂}` exactly when some x has `a₁ ≤ b_max(x) < a₂` | sound |
| 5.2 | Veronese `ℙ¹`, weights 0, 1, 2; orbit closure plus a fixed point | `(B^{ss}_0)₊ = {T₀T₁ ≠ 0} = B^{ss}_1`, `(B^{ss}_0)₋ = ∅`; second: `B^{ss}_1 = B^{ss}_3` is the orbit although B meets `P(E₂)` | sound |
| 6.1, orientation | cone `⟨(e₁,0), (e₂,0), ((1,1),1)⟩` | `v₀ = r₃ − r₁ − r₂`, weights (−1, −1, 1); `X₋ = {z₁ ≠ 0 or z₂ ≠ 0}`, the open of the upper boundary; quotient the blow-up, matching ToricWeakFactorization §2.2's Check | sound |
| 6.3 | `I = O`; `I = (x, y)` on `𝔸²` | `B_I = ℙ¹`; `E_I` has weights 0, 1, 2; unstable locus at weight 2 is `X₁` with the normal cone `𝔸²` | sound |
| 7.2 | Cremona | subdividing `⟨e₁, e₂⟩`, `⟨e₂, −e₁−e₂⟩`, `⟨−e₁−e₂, e₁⟩` gives rays `e₁+e₂`, `−e₁`, `−e₂`: six rays `±e₁, ±e₂, ±(e₁+e₂)`; `l = 2`, `i₀ = 1` | sound |
| 8.2, 8.3 wall chart | `(𝔸², (x, y), ∅)` | chart `(a, b, t)`, weights (−1, −1, 1), sum −1, `σ⁰ = {−1, −1, 1, 1}`, `I = (a, b)²(t)²`, invariant part `(at, bt)² = (x, y)²`; a chart taken in the chamber `{t ≠ 0}` has a free action and the unit ideal | sound; the README's correction of the source is right |
| 8.4 | `S₃` on `ℙ²`; `D₂ = ∅` | every centre is `S₃`-stable, so none is a single coordinate point; `D₂ = ∅` gives Theorem 1.2.1 | sound |
| 8.5, `exists_weakFactorization` | route; Cremona; dimension ≤ 1 | `Z₂ → X₂` is an isomorphism over φ(U) and identifies it with U, so the preimage of `V(I) ⊆ X₁ ∖ U` misses the preimage of φ(U), and the composite is φ(U)-admissible; `Z₁` is integral, of finite type over `X₁`, so §7.5 applies and its centres miss U. Cremona: `l = 2`, `i₀ = 1`, or `l = 6`, `i₀ = 3`. Dimension ≤ 1: `l = 0` | sound |

**Self-consistency.** Each Check above was evaluated against the statements of its section and
against the Checks on the same object in other sections (the weights (1, 1, −1) in 1.4, 3.5, 4.1, 4.4,
6.1; the weights (1, −1) in 1.1, 3.1, 3.3, 3.5, 4.1, 4.4); no two disagree.

**Downstream use.**

- Downstream use: weak factorization of proper birational maps (8.5, the roadmap's first headline and
  the `Suggested.lean` theorem), 7 clauses: separated regular Noetherian schemes → Tau Ceti
  `IsRegular`, Mathlib `IsNoetherian`, `Scheme.IsSeparated`; quasi-excellent →
  SchemeAndStackFoundations §0.21, written out on Tau Ceti `IsGRing` and `regularLocus`; ℚ-scheme →
  characteristic zero residue fields (Conventions); proper birational map → 0.1,
  `IsProperBirational` on Mathlib `PartialIso`; respecting U → 0.4, source of the representative, with
  0.1 (representatives and opens); chain of blow-ups along regular centres → 0.4, `WeakFactorization`,
  `IsBlowupAlongRegularCentre` on Tau Ceti `blowup`; projectivity index → 0.4,
  `WeakFactorization.IsProjectivityIndex`.
- Downstream use: Bittner's presentation of the Grothendieck ring (the first consumer; Bittner,
  Theorem 3.1), 5 clauses: smooth complete varieties over a field of characteristic zero are separated
  regular Noetherian quasi-excellent ℚ-schemes → SchemeAndStackFoundations §§0.21 (`excellent_examples`,
  finite type permanence), 4.13; a birational map of complete varieties is proper birational → 0.1
  (the graph closure lies in the closed product over the field, proper over both factors); centres
  disjoint from U → 8.5; irreducible centres → 0.2 (disjoint centres) with the first Check of 8.5;
  intermediate varieties projective when the ends are → projectivity index, 0.4.
- The test statement: the length-zero factorization of `Scheme.PartialIso.refl X` as a term of
  `WeakFactorization`. Its data fields and `ι_first` elaborate; I did not close two library facts
  (that the inclusion of the top open is an isomorphism, and one identity after unfolding `refl`).
  The attempt showed no hidden hypothesis, universe constraint or coercion.

**Duplication and ownership.** `Suggested.lean` declares no name that another roadmap's Lean file
declares (`IsProperBirational` occurs in no roadmap on main or open). By object, I searched every
roadmap on main and every open roadmap pull request for weak factorization, birational cobordisms,
torific ideals, Luna's lemma, proper birational maps, strongly equivariant morphisms and relatively
affine actions. The hits for "weak factorization" outside this subject are factorization systems of
model categories; "strongly equivariant" in SpringerResolutionAndCharacteristicCycles is about
D-modules. ToricWeakFactorization (Scope, "weak factorization of birational maps of varieties …
under the proposed roadmap name WeakFactorizationOfBirationalMaps"), ToroidalEmbeddings (Downstream
consumers and Scope) and WeightedBlowUps (Scope) each hand the geometric factorization, cobordisms,
torification and toroidal group actions to this roadmap and keep the combinatorics, the toroidal
dictionary and the affine quotient, which this roadmap cites. Nothing the pinned libraries state is
restated: the library has blow-ups, modifications and partial isomorphisms, and the roadmap cites
them.

Overlap check: read ToroidalEmbeddings, ToricWeakFactorization, WeightedBlowUps,
NormalizedLinksAndModelFunctions, WeightedResolutionCharacteristicZero (open),
AdicCoefficientsAndComparisonsPartII, ResolutionOfSingularitiesCharacteristicZero, NashBlowups
(main); nothing shared. The factorization of regular fans and cone complexes is
ToricWeakFactorization's, toroidal schemes and blow-ups ToroidalEmbeddings', the affine quotient
WeightedBlowUps', resolution and regular morphisms ResolutionOfSingularitiesCharacteristicZero's,
monoidal desingularization AdicCoefficientsAndComparisonsPartII's; each is cited here, none stated.

**Supplier order.** Output of the dependency check: `depcheck: 49 roadmaps, 198 edges, 0 problem(s)`;
no UPWARD or CYCLE line. Every supplier is on main or earlier in the merge order. Citations resolved
now: on main, SchemeAndStackFoundations §§0.3, 0.21 (`IsQuasiExcellentScheme`), 1.13, 1.17
(`IsGeometricQuotient`), 4.12 (`modification_domination`, for Noetherian integral schemes, as used),
4.13, 4.17 (`IsStrictNormalCrossings`, `IsNormalCrossings`, `nc_to_snc`), 5.5 (it blows up `X × {∞}`,
which is the exchange of 0 and ∞ that 6.3 states); ResolutionOfSingularitiesCharacteristicZero
§§1.3, 1.5, 7.0, 7.5 (generically reduced Noetherian quasi-excellent ℚ-schemes, centres disjoint from
the preimage of the regular locus, as 8.5 uses), 7.6, 7.7; StableReduction §§2.5, 4.1;
PurityForFlatCohomology §7.4; GroupSchemesOverABase §1.1; EquivariantIntersectionTheory, Conventions
item 2; AdicCoefficientsAndComparisonsPartII §§4.2, 4.3; CrystallineCohomology CR.5:log-algebra.1–4;
WeilConjectures §6.2; EllipticKTheory §6.4; NeronModelsAndSemistableAbelianVarietiesPartII §4.0;
ModularCurves §0.3; ArithmeticGaloisRepresentations §1.11 (its item on reductive quotients);
LanglandsParameterStacks §2.2; TopologicalMirrorSymmetryForHitchinSystems (the gap
`equivariant-grothendieck`). At open heads: ToricWeakFactorization §§2.2, 5.2, 7.1, 7.3, 7.4 (a)–(c);
ToroidalEmbeddings §§1.3, 2.1–2.3, 3.1, 3.4, 3.5, 4.1, 4.4, 4.5, 5.1–5.4, 6.1–6.4, 7.1, 9.1–9.3;
WeightedBlowUps §§0.2, 0.3, 0.5, 4.7; ConeComplexesAndSubdivisions §§1.1, 2.1, 4.2, 6.1;
LocalUniformization §3.2 (composites of blow-ups, with the zero locus `V(I) ∪ b(V(I′))`);
IntegralClosureOfIdealsAndReductionsPartII §6.5. LogCalabiYauPairs, named as a candidate consumer,
is an open roadmap. No overlap fact was reported for this roadmap, and I found none.

**Declared gaps.** The three gaps have the same slugs in `design/plan.json` and under `## Exact
supplier contracts`, each with a named supplier. `functorial-resolution-of-pairs` and
`functorial-principalization-of-monoidal-triples` ask for more than the supplier has: its §7.7 says
that functoriality of the pair construction for regular morphisms and regularity of its centres are
not deduced there, so nothing already provided is requested. `kato-completed-local-structure` states
the two cases with their hypotheses. The acceptance is conditional on these three.

**Completeness and form.** Every layer ends with Examples and Dependencies; every theorem has its
hypotheses and a locator; no LaTeX delimiters, no process words, no pull-request numbers, no machine
path in the README, the Lean file or the manifest. The 13 works of the References are the 13
entries of `sources.toml`.

**Copyright.** Wording: 28 passages of the README and of the docstrings set beside the sources at
their locators (the definitions and statements of 0.1–0.4, 1.1, 1.2, 1.4, 2.2, 2.3, 4.1, 4.4, 5.1,
5.2, 6.2, 6.3, 8.3 and the Checks citing Bonavero and Włodarczyk 2009); statements are rewritten, and
what is shared is what the mathematics forces (lists of equivalent conditions, formulas). Arrangement:
Abramovich–Temkin 2019 has the sections Qe schemes and functoriality, Functorial toroidal
factorization, Birational cobordisms, Factoring the map; the roadmap puts its toroidal factorization
(Layer 7) after the cobordisms (Layers 5, 6), spreads the source's §2 over Layer 0 and the supplier
contracts, and builds Layers 1–4 from two other papers; there is no one-to-one run. Reuse: no table,
figure or list of examples is taken over.

Source independence: 28 passages compared with 6 sources, none shared; largest share
abramovich-temkin2019, 35 of about 122 locators; contents compared with abramovich-temkin2019:
independent.

Research link: 8.4 and 8.5 are the main theorems of Abramovich–Temkin 2019, extending
Abramovich–Karu–Matsuki–Włodarczyk 2002 and Włodarczyk 2003 from varieties to quasi-excellent
ℚ-schemes; Layers 1–4 are Abramovich–Temkin 2017 and 2018; Bittner 2004 uses the theorem to present
the Grothendieck ring of varieties. Rests on the README's References and on the texts read.

## Not verifiable

- The published versions of Abramovich–Temkin 2017, 2018, 2019 and of Włodarczyk 2000, 2003, 2009
  were not compared with the arXiv versions read; the README and the manifest say which numbering
  they cite.
- Matsuki's correction, item 2 (cited in 7.2), and Włodarczyk 2000, Definitions 2 and 4 (cited in
  6.1): I confirmed that the items exist at those numbers and concern the cited subjects, not every
  hypothesis.
- The statements of Layers 3 and 4 outside the sample (3.1, 3.3, 3.4, 4.2, 4.3) were checked on
  their Checks and for consistency, not line by line against Abramovich–Temkin 2017.
- Ownership against open pull requests was checked through the search over all open roadmap heads
  and by reading the eight roadmaps named in the overlap line.

Automatic checks set aside as false positives: the report that `WeakFactorization.IsProjectivityIndex`
occurs nowhere in the pinned libraries; it is this package's own declaration, in `Suggested.lean`.

## Source issues

- **Misprint** in akmw2002 at Example 2.2.1, printed page 547: the source says the geometric quotients of `B₋` and `B₊` are the toric varieties of `π(∂₊σ)` and `π(∂₋σ)`, in that order; it should be `π(∂₋σ)` and `π(∂₊σ)`, as its own definitions of `B₋` and `∂₋σ` give for weights (1, 1, −1); affects nothing.
- **Error** in abramovich-temkin2019 at Lemma 4.2.1 (1) and (3), printed page 20: the source says the semistable locus of B is nonempty for every weight between the extreme ones, and gives the inclusion criterion as an equivalence; it should assume Assumption 4.2.3 for (1) and claim one direction in (3) (two fixed points at weights 0 and 2, weight 1); affects nothing.
- **Error** in abramovich-temkin2019 at §§5.3.4–5.3.6, printed page 24: the source says the local charts are taken at points of the chamber quotients and compares the torific ideal with the chart's; it should take the charts at the walls and restrict, the ideal being pulled back from the wall (blow-up of a point of the plane); affects the proof.
- **Gap** in abramovich-temkin2019 at Appendix A, Step 3b, printed pages 36–37: the source says the cobordism embeds in the projective fibration of the direct image of a twist chosen globally generated; it should take a relatively very ample twist, or compose with the given embedding by a Segre map (unit ideal: the fibration is the base); affects the proof.
- **Misprint** in abramovich-temkin2019 at the proof of Lemma 5.4.2, Step 2, printed page 26: the source says the additive group action is constructed as in a Proposition 4.2.2 of the 2002 paper; it should be Lemma 4.2.2 there; affects nothing.
- **Misprint** in abramovich-temkin2017 at §5.5.4, Lemma 5.5.5 and Proposition 5.5.6 (i), printed pages 47–48: the source says the quotient of `Y_±` is a blow-up of, and a fibre product with, the quotient of Y or of `Y_±` itself; it should be the quotient of `X_±`, as Proposition 5.5.6 (iii) has; affects nothing.
- **Gap** in abramovich-temkin2017 at Lemma 3.2.8, printed page 15: the source says the stalks along a special orbit are canonically identified and graded for any relatively affine action; it should assume the action simple, as §3.2.7 does and as the proof uses; affects a stated result.

## For the human reviewers

- Licence: `wlodarczyk2000`, `wlodarczyk2003`, `wlodarczyk2009`, `abramovich-temkin2017` and `matsuki2000` are recorded in `sources.toml` as `operator-local` copies of arXiv texts; each has an arXiv URL, so no licence question arises beyond confirming the local files are those versions.
- Scope: nothing to flag; the subject is the weak factorization theorem, with refereed sources (J. Amer. Math. Soc. 2002, Invent. Math. 2003, Algebra Number Theory 2019).
- The acceptance is conditional on three gaps announced to ResolutionOfSingularitiesCharacteristicZero (two) and CrystallineCohomology (one); two of them ask for functorial theorems that their supplier's §7.7 says it does not prove.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "579c844a828611478bd70419d5879aea5c9fc018", "job": "REV-PKG-WeakFactorizationOfBirationalMaps", "model": "fable", "worker": "chris-x26"} -->
