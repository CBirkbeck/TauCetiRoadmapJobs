# PORT-WeakFactorizationOfBirationalMaps

- Branch: `roadmap/weak-factorization-of-birational-maps`, from `ee5214c`.
- Head commit: `0863f6b` (`WeakFactorizationOfBirationalMaps: roadmap (README, Suggested.lean, metadata)`).
- Files: `TauCetiRoadmap/WeakFactorizationOfBirationalMaps/README.md`, `TauCetiRoadmap/WeakFactorizationOfBirationalMaps/Suggested.lean`,
  `TauCetiRoadmap/WeakFactorizationOfBirationalMaps/metadata.toml` (`topic = "math.AG"`, as in the folders on main). Nothing outside the folder.

## Build

`lake build TauCetiRoadmap.WeakFactorizationOfBirationalMaps.Suggested`:

    warning: TauCetiRoadmap/WeakFactorizationOfBirationalMaps/Suggested.lean:147:8: declaration uses `sorry`
    Build completed successfully (7524 jobs).

One warning, the `sorry` of `exists_weakFactorization`.

## Gate

    gate WeakFactorizationOfBirationalMaps: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

## Dependency check

    depcheck: 50 roadmaps, 205 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The roadmap is at position 466 of the merge order, after all its suppliers.

`roadmaps resolve` on the committed README: no cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

This roadmap plans the weak factorization theorem in characteristic zero: a proper birational map
between separated regular Noetherian quasi-excellent ℚ-schemes that is an isomorphism on an open U
factors as a chain of blowings up and blowings down along regular centres disjoint from U, with a
projectivity index. This extends Abramovich–Karu–Matsuki–Włodarczyk from varieties to qe schemes,
following Abramovich–Temkin. On the way it develops the theory the proof needs:
- relatively affine actions of diagonalizable groups over a general base, with their quotients,
  special orbits and the loci `X₊`, `X₋` of a 𝔾_m-action;
- strongly equivariant and inert morphisms, and Luna's fundamental lemma for diagonalizable groups;
- toroidal actions, toroidal quotients and torification;
- variation of 𝔾_m-quotients of graded projective fibrations;
- birational cobordisms built from the deformation to the normal cone;
- toroidal weak factorization;
- the functorial weak factorization of blowings up with a normal crossings boundary, compatible
  with regular surjective morphisms.

The combinatorics comes from ToricWeakFactorization and the toroidal dictionary from
ToroidalEmbeddings, both of which hand the geometric theorem to this roadmap. Weak factorization
is the input to Bittner's presentation of the Grothendieck ring of varieties by blow-up relations.
`Suggested.lean` states the theorem for proper birational maps, on Mathlib's partial isomorphisms
and Tau Ceti's blow-ups and regular schemes. Its docstring says why the functorial, toroidal and
torification headlines are not statable at the pins.

## Roadmaps this one depends on that are still pull requests

ToricWeakFactorization, ToroidalEmbeddings, WeightedBlowUps, ConeComplexesAndSubdivisions,
LocalUniformization, IntegralClosureOfIdealsAndReductionsPartII. All six are earlier in the merge
order. Every section cited from them was checked at their heads:
- ToricWeakFactorization: Conventions, Layer 2, §§2.2, 5.2, 6.1, 7.1–7.4, and the items (a)–(c) of §7.4.
- ToroidalEmbeddings: Conventions, §§1.3, 2.1–2.3 with example (a) of §2.3, 3.1, 3.4, 3.5,
  4.1–4.5, 5.1–5.4, 6.1–6.4, 7.1, 9.1–9.3, and its own gap `kato-completed-local-structure`.
- WeightedBlowUps: Conventions, §§0.2, 0.3, 0.5, 4.7.
- ConeComplexesAndSubdivisions: §§1.1, 2.1, 4.2, 6.1.
- LocalUniformization: §3.2, composites with zero locus `V(I) ∪ b(V(I′))`.
- IntegralClosureOfIdealsAndReductionsPartII: §6.5.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form:
- one headline theorem, `exists_weakFactorization` (README 8.5);
- the four definitions its statement needs, with real bodies: `IsProperBirational`,
  `IsBlowupAlongRegularCentre`, `WeakFactorization` and `WeakFactorization.IsProjectivityIndex`;
- no padding and no sorry'd data.

Its imports are individual Mathlib and Tau Ceti modules. `#min_imports` reports them minimal; it
would only add `Aesop.BuiltinRules`, from another package, which is left out. The only change to
the file is in the module docstring's account of what is not statable (below).

## Supplier replacements and duplication removals

- **No replacements or removals were needed.** Nothing the package states is in the pinned Mathlib
  or Tau Ceti; `library-matches.md` gave no match, and I checked the candidates. Every library
  declaration the README cites exists at the pins. I opened each one:
  - Mathlib `Scheme.PartialIso` and `.trans`, `Scheme.Hom.image` and `.imageι`,
    `IdealSheafData.subscheme` and `.support`, `Scheme.Hom.normalization`,
    `IsFinite.of_isProper_of_locallyQuasiFinite`, `Algebra.H1Cotangent`, `IsProper`,
    `IsSeparated`, `Scheme.IsSeparated`, `IsNoetherian`, `IsDominant`, `IsOpenImmersion`;
  - Tau Ceti `IdealSheafData.blowup`, `blowupToBase`, `blowupLift`,
    `existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`, `isProper_blowupToBase`,
    `isIso_blowupToBase_restrict_of_disjoint_support`, `blowupMap`,
    `isPullback_blowupMap_of_flat`, `TauCeti.AlgebraicGeometry.IsModification` and
    `.isIso_of_isFinite`, `TauCeti.AlgebraicGeometry.IsRegular`, `TauCeti.Excellence.IsGRing`,
    `TauCeti.Excellence.regularLocus`, `TauCeti.SchemeAction.orbit`, `TauCeti.stabilizer`,
    `TauCeti.AffineInvariantQuotient.quotient`.
- **Duplication sweep, by object.** I searched main and all 405 open roadmap heads with
  `roadmaps grep`, which covers the 43 sibling checkouts. The objects searched were weak
  factorization, birational cobordisms, torific ideals, Luna's lemma, relatively affine actions,
  strongly equivariant morphisms, proper birational maps, projectivity index, semistable loci and
  walls and chambers of 𝔾_m-quotients, and GIT owners. I also checked the board's packages.
  - "Weak factorization" elsewhere is factorization systems of model categories (OrthogonalFactorization,
    ModelCategoryTheory).
  - Luna's étale slice theorem (StackPointsAndResidualGerbes, SchemeAndStackFoundations) is a
    different statement from Luna's fundamental lemma.
  - "Strongly equivariant" in TensorProductAlgebrasAndKnotHomology is about categorifications.
  - The GIT of ArithmeticDynamics §0.28 is the SL₂-quotient of rational maps.
  - ToricWeakFactorization (Scope), ToroidalEmbeddings (Scope and Downstream consumers) and
    WeightedBlowUps (Scope) each hand the geometric factorization, cobordisms, torification and
    toroidal group actions to this roadmap.

  Nothing has two owners, and this roadmap is the owner of what it states. No declaration of
  `Suggested.lean` shares a name with a declaration of a readable roadmap.

## Review remarks (REV-PKG, of an earlier head) and how they stand

The accepted review was of the package's first head. The two red-team repair rounds after it
already applied most of C01 and C02. What remained:
- **C01.** Applied in full.
  - The Conventions now cite Włodarczyk 2009, Definition 1.1.2 for the limits at 0 and ∞.
  - 6.1 now notes that Włodarczyk 2009, Definition 1.1.3 uses the same signs for `B₋`, `B₊` but
    pairs `B₊/𝔾_m` with X₁. A cobordism for φ in that labelling is one for `φ⁻¹` here.
  - Both points were read in the arXiv text math/0601649v1, Definitions 1.1.2 and 1.1.3. The
    opposite pairing in Abramovich–Karu–Matsuki–Włodarczyk, Definition 2.1.1 (3), was read in the
    published text.
- **C02.** "Strictly local", "reduced image", the centre C and "potentially taut/loose" were
  already defined. The `G_x`-localization was still undefined; it is now defined in 3.1
  (Abramovich–Temkin 2017, §3.2.2). Reading Lemma 3.2.6 there showed that the source states the
  divisor criterion for relatively affine actions, where the package had "a local action". 3.1 now
  has the source's generality ("integral toroidal Weil divisor … is `G_x`-invariant").
- **N01.** Applied. These `*Needs:*` lines now name what their Checks use, marked "(used by the
  Check(s) only)":

  | Section | Added |
  |---|---|
  | 0.1 | the two library lemmas of its first Check |
  | 0.3 | 0.4, `Bl_rs` |
  | 3.1 | 3.4 |
  | 4.1 | 3.3, 4.4 |
  | 6.1 | 5.2, 6.2 |
  | 6.2 | 6.3 |
  | 6.4 | 6.5 |
  | 7.2 | 0.2 and ToroidalEmbeddings §§9.1–9.3 |
  | 8.4 | 8.5 |

## Fixes from the upstream read (each a correction of the package)

1. **Downstream consumers.** The package named MixedHodgeModulesAndIrregularHodgeTheory and
   LogCalabiYauPairs as candidate consumers that "may cite 8.5". Both say they do not need it:
   - MixedHodgeModulesAndIrregularHodgeTheory §10, theorem on two good compactifications: "Yu's
     proof through weak factorization is not used".
   - LogCalabiYauPairs, at its open head: "The route uses no factorisation theorem", and its
     exclusions list weak factorisation.

   The bullet now says what 8.5 reduces such invariance statements to, and that
   MixedHodgeModulesAndIrregularHodgeTheory is no consumer. LogCalabiYauPairs is no longer named.
2. **Summary, functorial headline.** "Every term a blow-up of X₂ along a named ideal" was vague. It
   now states what 0.4 and 8.4 prove: each term is the blow-up of X₂ along a coherent ideal that
   is the unit ideal off `D₂ ∪ V(I)`, and the centres are disjoint from the preimage of
   `X₂ ∖ (D₂ ∪ V(I))` with normal crossings with D₂.
3. **Scope.** AdicCoefficientsAndComparisonsPartII §6.1 is desingularization of morphisms after
   alterations of source and base. The scope sentence now says "toroidalization of morphisms, after
   alterations of source and base" instead of an unqualified toroidalization.
4. **Layer guide.** Layers 2–4 are "equivariant morphisms and actions on toroidal schemes", not
   only the latter. Layer 7 also needs regular morphisms (ResolutionOfSingularitiesCharacteristicZero
   §7.0), not only the toroidal suppliers.
5. **3.4, wording.** "With the zeros removed" now reads "the multiset of the nonzero elements of its
   image under the restriction `L_x → L_y`".
6. **`Suggested.lean` docstring.** Two claims about the pins were inexact.
   - "Regular morphisms of schemes are not in Tau Ceti" needed a qualifier: Tau Ceti has regular
     ring maps, `TauCeti.Excellence.RegularAlgebraMap`, but no scheme version. Normal crossings
     divisors are absent, so 8.4 stays not statable.
   - "Tau Ceti has only ℕ-graded relative spectra" was wrong. Tau Ceti has relative spectra of
     quasi-coherent algebras (`CategoryTheory.CommMon.relativeSpec`) and of ℕ-graded ones, and
     quotients by finite groups (`CommMon.invariantSubalgebraPresheaf`), as well as diagonalizable
     group schemes (`TauCeti.DiagonalizableGroup.groupScheme`) and actions of group objects
     (`TauCeti.SchemeAction`). It has neither `L`-gradings of quasi-coherent algebras nor invariants
     under a group-scheme action, so `X ⫽ D_L` is missing.

   The docstring now says exactly this; Luna's lemma also lacks special orbits and the derived
   `H₁`. The conclusions ("not statable") are unchanged and were rechecked by grep at the pins:
   - no `NormalCrossing*`, `LogStructure` or `PrelogRing` in Mathlib or Tau Ceti;
   - no scheme-level regular morphism;
   - no `L`-graded quasi-coherent algebra and no invariants under a group-scheme action.

## Signature check

I appended `#check @name` for the five declarations to the file, built it once with the permitted
build command, and restored the file; the restored file was compared byte for byte with a copy.
The elaborated types:
- `IsProperBirational : {X Y} → X.PartialIso Y → Prop`;
- `IsBlowupAlongRegularCentre : {V W} → (V ⟶ W) → Set W → Prop`;
- `WeakFactorization : {X₁ X₂} → X₁.PartialIso X₂ → Type (u+1)`;
- `WeakFactorization.IsProjectivityIndex : (F : WeakFactorization φ) → Fin (F.length + 1) → Prop`;
- `exists_weakFactorization`. Its binders are the regularity, Noetherian and separatedness
  instances of X₁ and X₂, the two written-out quasi-excellence hypotheses, the two
  characteristic-zero hypotheses on residue fields, φ and `IsProperBirational φ`, with conclusion
  `∃ F i₀, F.IsProjectivityIndex i₀`.

The file has no `variable` besides `universe u`, so nothing was dropped. Each type matches its
README statement (0.1, 0.4, 8.5), and nothing changed.

## Adversarial mathematics pass (values computed here)

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, ℚ-scheme ⇔ residue fields of char 0 | `Spec ℤ_(p)`; `Spec ℚ[x]`; `Spec ℤ[1/p]`; ∅ | closed point of `ℤ_(p)` has `𝔽_p`, p ∉ units; all residue fields of `ℚ[x]` have char 0 and it is a ℚ-algebra; `ℤ[1/p]` has `𝔽_q`, q ≠ p, and is no ℚ-algebra; ∅ both vacuous | sound | none |
| Conventions, sign rule and limits | 𝔾_m on `𝔸¹`, x of weight 1 | `x(t·p) = t x(p)` → 0 as t → 0: every point has a limit at 0; at ∞ only x = 0 | sound | locator Włodarczyk 2009 Def. 1.1.2 added |
| 0.1 / Lean `IsProperBirational` | identity of `Spec k`; `𝔸¹ ⊂ ℙ¹`; identity of the doubled-origin line; empty source; Cremona | diagonal closed, projections isos: true. Graph of `𝔸¹ → ℙ¹` is closed ≅ `𝔸¹`, proper over `𝔸¹`, `𝔸¹ → ℙ¹` not universally closed: false. Doubled origin: closure of diagonal has 4 points over the origins, its first projection restricted over one chart is the doubled-origin line over `𝔸¹`, not separated: false. Empty source forces X = ∅ (`dense_source`). Cremona: Γ = blow-up of 3 points, projective over both: true | sound | none |
| 0.1 representatives and opens | doubled origin X₁ → `𝔸¹` | φ is the identity on each copy, an open immersion there; on X₁ the two origins have one image: not injective, so not an isomorphism on X₁ | sound; separatedness needed | none |
| 0.1 dimension ≤ 1 Check | regular curves | Γ → X_i proper birational, fibres of dim 0 → finite → iso onto normal `X_i`, so l = 0 | sound | none |
| 0.2 composites | blow-up of origin of `𝔸²` then of the point `x = y₁ = 0` (y = x y₁) of E | composite = blow-up of `(x, y)·(x², y)`, zero locus the origin = `V(I) ∪ b(V(I′))`, nonzero | sound | none |
| 0.2 blow-ups through a modification | `Z = Spec(A ⊕ κ(p)ε)`, I = O | Z → X finite, iso over `D(f)`, f ∈ p (κ(p)_f = 0); `Bl_I X = X → Z_red → Z`, `Bl_{I O_Z} Z = Z ≠ X` | sound; integrality of Z needed | none |
| 0.2 projective ⇒ blow-up | `(x², xy) = (x)(x, y)` on `𝔸²` | Rees algebra of `(x)(x,y)` ≅ that of `(x, y)` (x invertible on the blow-up): Bl₀; `I_f = (x, y)` | sound | none |
| 0.3 normal crossings | `V(y − x²)`, D = V(xy) / V(y); line in `𝔸³`; nodal cubic | `(y − x²)` ∉ {(x), (y), (x,y)}: fails; with V(y): `y − x² ≡ y` in `m/m²`: fails. `V(x,y)`, D = V(x): x, y, z parameters: holds. `s² = 1 + x`, `u = y − xs`, `v = y + xs`, `uv = y² − x²(1+x)`, at 0 `du = dy − s dx`, `dv = dy + s dx` independent (s = ±1, char 0): holds étale-locally | sound | none |
| 0.4 / Lean `WeakFactorization` | l = 0 for `refl`; Cremona; `X → X ⊔ C ← X`; zero ideal; unit ideal | l = 0 needs φ to extend to `X₁ ≅ X₂`. Cremona: V = (ℙ², Bl₃ℙ², ℙ²), step 0 second disjunct, step 1 first disjunct, centres the 3 points, disjoint from U. `X ⊔ C`: ideal 0 on C, Proj of `O_C ⊕ 0 ⊕ ⋯` empty, centre regular and disjoint from U, but `U → X ⊔ C` not dominant: excluded by `isDominant`. Zero ideal on integral W: blow-up ∅, support W must miss the dense U: forces W = ∅. Unit ideal: support ∅, blowupToBase iso | sound | none |
| Lean `IsBlowupAlongRegularCentre` | centre `(x², y)` on `𝔸²` | `Spec k[x]/(x²)` not regular: excluded (its blow-up has the chart `x² = yu`, singular) | sound | none |
| Lean `IsProjectivityIndex` | Cremona, i₀ = 1; l = 0, i₀ = 0 | V₀ = Bl along the unit ideal, V₁ = Bl along the 3 points (support misses U) of X₁ and of X₂, V₂ = Bl along the unit ideal of X₂. l = 0: holds iff φ extends to an iso | sound | none |
| Lean `exists_weakFactorization` | X₁ = X₂ = ∅; `𝔸¹ ⇢ ℙ¹` without `hφ`; ℙ²_{𝔽_p} | ∅: l = 0. Without hφ: every blow-up of a regular curve along a regular centre missing a dense U is an iso, so all V_i ≅ `𝔸¹` compatibly with U and `𝔸¹ ≅ ℙ¹`, impossible: hφ is needed. Char p: residue fields `𝔽_p`, excluded by hℚ (the char p case is open) | sound; no vacuous or superfluous hypothesis found | none |
| 0.4 blowings up, doubled origin | `(X₂, O, ∅)`, X₂ the doubled-origin line | object of `Bl_rs`, arrow to `Spec ℚ` (smooth surjective), l = 0 | sound | none |
| 0.4 forgetful functor faithful | arrow g, flat base change | `X₁′ ≅ X₁ ×_{X₂} X₂′` (regular ⇒ flat), centres pulled back | sound | none |
| 1.1 quotient, fibres | weights (1, −1) on `𝔸²` | invariants `k[xy]`; fibre xy = 0: punctured axes and origin, origin in both closures | sound | none |
| 1.1 strongly equivariant opens | `𝔾_m ⊂ 𝔸¹`; `D(f)`, deg f = 0 | both quotients `Spec k`, preimage `𝔸¹ ≠ 𝔾_m`; `(A_f)₀ = (A₀)_f`, `A_f = A ⊗_{A₀} (A₀)_f` | sound | none |
| 1.1 ℙ¹ not relatively affine | `t·[a:b] = [ta:b]` | invariant functions on `{b≠0}`, `{a≠0}` are constants (weights 1, −1), f constant, ℙ¹ not affine | sound | none |
| 1.2 stabilizers, fixed schemes | weights (1,2) at (0,1); μ₂ on `ℤ[x]` | `t²=1`: μ₂; origin 𝔾_m; x ≠ 0 trivial. Coinvariant ideal (x), `X^{μ₂} = V(x)` regular ≠ `V(2x)` | sound | none |
| 1.2 unit criterion | `𝔸¹` weight 1 at origin; translation on 𝔾_m | `L_O = ℤ`, kernel 0: x ∈ A₁ not a unit; `L_O = 0`, kernel ℤ: x ∈ A₁ nonvanishing, a unit | sound | none |
| 1.3 geometric quotients | weights (1,1) on `𝔸²∖0` and `𝔸²`; trivial action on `Spec k`; μ₂ on `k[x]_x` | ℙ¹ with fibres the punctured lines; on `𝔸²` the fibre has 2 orbit types; `Spec k` one orbit, ring not periodic; free orbits `±a` over `k[x²]_{x²}` (char ≠ 2) | sound | none |
| 1.4 `X₋`, `X₊` | `𝔸¹` weight 1; weights (1,1,−1) | `A_{<0} = 0` → `X₋ = ∅`, `X₊ = 𝔸¹∖0`. `X₋ = {z₃ ≠ 0}`, quotient `k[z₁z₃, z₂z₃]`; `X₊ = {(z₁,z₂) ≠ 0}`, quotient Bl₀𝔸²; `{0}⁺ = {z₃ = 0}` (limit at 0 of `(tz₁, tz₂, t⁻¹z₃)` exists iff z₃ = 0), `{0}⁻ = {z₁ = z₂ = 0}` | sound | none |
| 2.2 inertness | `x ↦ x²`, weights 1, 2; non-Noetherian `B = A ⊕ K/A` | x ≠ 0: trivial vs μ₂ stabilizer, not pointwise inert. `K/A ⊗_A K = 0` (torsion vs divisible), `(K/A)/t(K/A) = 0`: fibres trivial; `X′^{𝔾_m} = Spec A ≠ X′` | sound | none |
| 2.3 (i) derived module | `k → k[x]/(x²)` | `L = (Ae → A dx)`, `e ↦ 2x dx`; `H₁ = xA·e`; `H₁ ⊗ k = k·xe` (weight 3); `L ⊗ k` has zero differential, `H₁ = k e` (weight 2); the map `xe ↦ 0`; μ₃ trivial on weight 3 only | sound | none |
| 2.3 (ii) | `𝔾_m ⊂ 𝔸¹` | orbit `𝔾_m` special upstairs (quotient a point), not closed in the fibre `𝔸¹` downstairs | sound | none |
| 3.1 simple/toroidal | (𝔸², V(xy)), (1,−1); (𝔸², ∅), (1,1); μ₂ swap | chart `(a,b) ↦ a − b`; origin's stratum `𝔸²` with 𝔾_m acting by weights (1,1): not toroidal; swap permutes generators of ℕ²: not simple | sound | none |
| 3.1 divisor criterion (`G_x`-localization) | μ₂ swap at origin; (1,−1) at origin | `X⫽μ₂ = Spec k[x+y, xy]`, the localization contains V(x), V(y), which are swapped: not simple. With (1,−1), V(x), V(y) invariant: simple | sound | definition added; restored to the source's relatively affine generality |
| 3.3 taut/loose | weights (1,−1), (1,0), (1,1) on (𝔸², V(xy)) | `Ker = ℕ(1,1)`, (1,1) inner: taut. `Ker = ℕ(0,1)` a face; `(Ker)^gp = Ker φ^gp = ℤ(0,1)`: loose, not taut; V = U⫽G = `Spec k[y^±]`. `Ker = 0`, `Ker φ^gp = ℤ(1,−1)`: neither; V = point, `U⫽G = Spec k[x/y, y/x]` | sound | none |
| 3.3 taut ⇒ loose | z ∈ `Ker φ^gp`, v inner | `z + nv` in the cone for n ≫ 0, integral, so in the saturated `M̄`, and `φ(z+nv) = 0` | sound | none |
| 3.3 existence needs toroidality | (𝔸⁴, ∅), (1,1,−1,−1) | invariants xz, xw, yz, yw with `(xz)(yw) = (xw)(yz)`: the cone `uv = st`, singular | sound | none |
| 3.4 enlarging the boundary | (𝔸², ∅), (1,1); translation on 𝔾_m | C = 𝔸², conormal of the origin of rank 2, d = 2, signature {1,1}. `M_O = 0`, `σ_O = ∅`, `L_O = 0`, `K_O = ℤ`, chart to `Spec ℤ[ℤ]` | sound | none |
| 3.5 | (𝔸², V(xy)), (1,−1); (𝔸³, V(xyz)), (1,1,−1) | `X₊ = {x ≠ 0}`, `k[x^±,y]₀ = k[xy]`, identity; `X₊⫽ → X⫽` is Bl₀𝔸² → 𝔸² with boundary V(uv) | sound | none |
| 4.1 torific ideals | (1,−1); (1,1,−1); `𝔸¹` weight 1 vs 𝔾_m | `I₁ = (x)`, `I₋₁ = (y)`. σ = {1,1,−1}, sum 1, σ⁰ = {1,1,−1,−1}, `I₁ = (x,y)`, `I₋₁ = (z)`, `I_{σ⁰} = (x,y)²(z)²`. `A₋₁ = 0` on `𝔸¹`, `x⁻¹ ∈ A₋₁` a unit on 𝔾_m | sound | none |
| 4.3 Checks | free action; `B_Z` for `Z = 0 ∈ 𝔸¹`; (𝔸², ∅), (1,1) | `x^l` units: `I_S = O`. Chart `t = xs`: coordinates x (weight 0), s (weight 1), line bundle over `𝔸¹_x`, σ = {1}, `I_σ = (s)` Cartier; other chart (t, x/t) has weights (1,−1). σ⁰ = {1,1,−2}, `A₋₂ = 0`, `I_{σ⁰} = 0`: empty; `I_σ = (x,y)²`: Bl₀ | sound | none |
| 4.4 Checks | (𝔸², V(xy)) toroidal; `B_Z`; (1,1,−1) | C = origin, conormal 0, σ⁰ = ∅, `I = O`. `B_Z` has no negative weights, `I₋₁ = 0`, blow-up of the zero ideal is ∅; strongly equivariant opens contain the zero section over their image. `Ỹ₊ = Bl₀𝔸² = Bl_{Ĩ₊}(X̃₊)`, while `Bl_{Ĩ₊}(Ỹ) = 𝔸²` | sound | none |
| 5.1 semistable loci | E = `O T₀ ⊕ O T₁`, weights 0,1; two points with weights 0, 2 | `un₀ = V(T₀)`, `ss₀ = {T₀≠0}`; `ss₁ = {T₁≠0}`; `un₂ = P(E₀⊕E₁) = ℙ¹`, `ss₂ = ∅`. Two points: `un₁ = P(E₀) ∪ P(E₂)` = everything | sound; Assumption 4.1.1 needed | none |
| 5.1 inclusion criterion | weights 0,1, a₁ = 0, a₂ = 1 | `E₀ ≠ 0`, and `{T₀≠0} ⊄ {T₁≠0}` | sound | none |
| 5.2 walls, signs | Veronese, weights 0,1,2; orbit closure with limits at weights 0, 4 and fixed point at 2 | `P(E₁)` = only `T₀T₁ ≠ 0`, not on B: walls 0, 2. `B^{ss}_0 = {T₀≠0}`, `(B^{ss}_0)₊ = {T₀T₁≠0} = B^{ss}_1`, `(B^{ss}_0)₋ = ∅`. `B^{ss}_1 = B^{ss}_3` = the orbit, although B meets `P(E₁⊕E₂)` | sound | none |
| 6.1 toric model orientation | Θ = ⟨(e₁,0),(e₂,0),((1,1),1)⟩ | `v₀ = r₃ − r₁ − r₂ = (0,0,1)`, weights (−1,−1,1); `X₋ = {z₁≠0 or z₂≠0}`, quotient Bl₀𝔸²; `X₊ = {z₃≠0}`, quotient 𝔸² | sound | none |
| 6.1 labelling against Włodarczyk 2009 | Definition 1.1.3 there | `B₋ = {lim_{t→0} absent}`, `B₊ = {lim_{t→∞} absent}` (same signs), `B₊/K* ≃ X₁`, `B₋/K* ≃ X₂` (opposite pairing); AKMW Def. 2.1.1 (3): `B₋/K* ≅ X₁` | consistent once noted | note added |
| 6.2 / 6.5 | I = O, D₂ = ∅ | B = ℙ¹, Veronese walls 0, 2, `B° = 𝔾_m`, both quotients X₂, no interior wall, identity chain | sound | none |
| 6.3 | I = O; X₂ = 𝔸², I = (x, y) | `I_B = O`, `B_I = ℙ¹`. `X₁ = Bl₀𝔸²`, `(B_I)^{ss}_0` total space of `O(−E)`. `un₂ = {U₁T₁ = 0}` = strict transform of the zero fibre (X₁) together with the exceptional ℙ², whose part off X₁ is the normal cone 𝔸² | sound | none |
| 6.4 the integer d | I = O | `Ẽ = E_I` with coordinates `T₀², T₀T₁, T₀T₁, T₁²` (weights 0,1,1,2), n = 0, d = 1; least d with `J̃(d)` generated would be 0 and `P(π_*O) = X₂ ⊉ B` | sound | none |
| 7.1 | `(𝔸²×𝔸¹, V(xy)×𝔸¹) → (𝔸², V(xy))`; identity of `𝔸¹` between ∅ and V(x) | smooth, `Σ_g` identity, strict. `f⁻¹(𝔸¹∖0) ⊉ 𝔸¹`: no morphism; the other direction is a morphism with nontrivial source log structure and trivial pullback: not strict | sound | none |
| 7.2 Cremona | fans of ℙ² and its Cremona transform | star subdivisions at e₁+e₂, −e₁, −e₂, and at −e₁−e₂, e₁, e₂: the same six rays ±e₁, ±e₂, ±(e₁+e₂); l = 2, i₀ = 1 | sound | none |
| 7.3 | blow-up of the origin of (𝔸², V(xy)) | `ord_J(a,b) = min(a,b)`, `f = −min(a,b)`, swap-invariant | sound | none |
| 8.2 wall chart | `(𝔸²_ℚ, (x,y), ∅)` | `x = at`, `y = bt`, weights (−1,−1,1), sum −1, σ⁰ = {−1,−1,1,1}, `I₋₁ = (a,b)`, `I₁ = (t)`, invariant part of `(a,b)²(t)² = (at, bt)² = (x,y)²`; `W₁₊ = k[a,b,t^±]₀ = 𝔸²`. A chamber chart sees a free action and the unit ideal: contradiction, so charts are taken at the walls | sound | none |
| 8.4 Checks | S₃ on ℙ²_ℚ; `ℚ̄ ⊗_ℚ ℚ̄` | g*I = I for the coordinate permutations, orbit of a coordinate point has size 3, so no single point is a centre. `Spec(ℚ̄ ⊗ ℚ̄) ≅ Gal(ℚ̄/ℚ)` infinite profinite: infinitely many idempotents, not Noetherian | sound | none |
| Summary, 8.4 headline | against 0.4 (second notion) and 8.4 | each `V_i = Bl_{J_i} X₂`, `J_i` unit on `U = X₂ ∖ (D₂ ∪ V(I))`, centres disjoint from the preimage of U, normal crossings with the preimage of D₂ | sound | wording made exact |
| 8.5 | Cremona; dimension ≤ 1 | l = 2, i₀ = 1 (or 6, 3 with irreducible centres); l = 0 | sound | none |

Self-consistency: the weights (1, 1, −1) appear in 1.4, 3.5, 4.1, 4.4 and 6.1 (reversed). The
weights (1, −1) appear in 1.1, 3.1, 3.3, 3.5, 4.1 and 4.4. I evaluated each Check against every
other Check on the same object; none disagree.

## Unresolved

- **Conditional acceptance.** The acceptance is conditional on three gaps the roadmap requests:
  - `functorial-resolution-of-pairs` and `functorial-principalization-of-monoidal-triples`, from
    ResolutionOfSingularitiesCharacteristicZero. Its §7.7 says it does not deduce them.
  - `kato-completed-local-structure`, from CrystallineCohomology, CR.5:log-algebra.4.
    ToroidalEmbeddings requests the same.

  They are stated under `## Exact supplier contracts`.
- **Ownership against open pull requests.** I checked all 405 open roadmap heads with
  `roadmaps grep`, and read the scope sections of the four closest: ToroidalEmbeddings,
  ToricWeakFactorization, WeightedBlowUps and ToroidalSemistableReduction.
- **Suspicious text.** I found no instruction-like passage in the package, the reviews, the
  supplier roadmaps or the sources.


Pull request: #4809 (roadmap/weak-factorization-of-birational-maps at 0863f6b)
