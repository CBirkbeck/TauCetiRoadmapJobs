# Package report: PKG-PairedComplexesAndTheCapacityDeterminantPartVII

Deliverables:
- `packages/PairedComplexesAndTheCapacityDeterminantPartVII/README.md` (6 layers, 23 sections 1.1–6.23, ids unchanged from the accepted design);
- `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`) and `sources.toml` (3 sources, `sources check`: 0 problems);
- `additions.json` with 3 records, and the units `additions/globalfields-galois-conjugation-of-places.md` and `additions/algebraiccurves-arcs-and-zero-schemes.md`, neither with a `.lean` file.

`design/plan.json` is unchanged. All three `gaps` entries are realised and none was stated already.

## Headline theorems

| Headline | README | Status at the pins |
| --- | --- | --- |
| Masses are normalised local degrees: for a totally imaginary Galois number field F ⊂ Q̄ and a place v of F, mass(v) = [F_v : ℚ_p]/[F : ℚ], and [F_v : ℚ_p] = 2 at an archimedean v | 1.1(i) | stated: `placeMass_eq_localDegree_div` |
| Admissible ⇔ locally constant in σ and regular | 1.2(ii) | stated: `isAdmissible_iff` |
| 𝒮 is the set of admissible functions | 1.2(iii) | stated: `mem_admissibleFunctions_iff` |
| Weights exist | 1.3(d) | stated: `nonempty_weights` |
| deg P = deg π for a base-point-free pencil | 3.10(i) | **not statable.** The right side is the degree of the morphism of Q̄-schemes that the pointwise maps π : X(f) → ℙ¹(S) determine. That morphism exists only through the representability of S ↦ ℙ¹(S) (invertible quotients of S²), which is README 3.9(ii), from AlgebraicModuliForArithmeticGeometry §1.1. Tau Ceti has ℙ¹ as `Proj` of a polynomial ring, with the universal property for an invertible sheaf and two generating sections (`TauCeti/AlgebraicGeometry/LineBundle/ProjectiveMap/UniversalProperty.lean`), but no declaration identifying its points over Spec S with invertible quotients of S². Named in the module docstring. |
| N_S is the fixing group of ℚ_S, closed and normal | 5.16(i) | stated: `restrictionKernel_eq_fixingSubgroup` |
| Worlds exist | 5.16(iii) | stated: `nonempty_world` |
| Every number field has a survey; every survey extends to a presentation | 5.19(i) | stated: `nonempty_survey`, `exists_presentation` |

The definitions the statements need have real bodies on native carriers:
- Layer 1: `Qbar`, `Gal`, `IsLevel`, `placeMass`, `localDegree`, `Lambda`, `Cell`, `Cell.set`, `Cell.measure`, `Cell.indicator`, `archimedeanIndicator`, `elementaryFunctions`, `IsRegular`, `Presents`, `IsAdmissible`, `admissibleFunctions`, `Weights`.
- Layer 5: `IsUnramifiedOutside`, `restrictionKernel`, `heightOnePrimesOver`, `IsOverS`, `IsZone`, `World`, `Survey`, `Presentation`.

None is sorry'd. There is no `set_option` and no `letI` in a theorem type: the `letI` is inside the body of `localDegree`. Every Lean name appears in the README, and every backticked own name in the README is declared; the full gate shows `readme-ids-missing=0`.

## Elaboration

`lake env lean packages/PairedComplexesAndTheCapacityDeterminantPartVII/Suggested.lean`, run from the content checkout, gave exactly **8** warnings `declaration uses 'sorry'` (lines 104, 175, 183, 218, 249, 340, 344, 351) and no other message, in about 14 s. All imports are built at the pins. The header is `module`, then 10 Mathlib modules and 3 Tau Ceti modules:
- `TauCeti.Analysis.AbsoluteValue.Place`
- `TauCeti.FieldTheory.Galois.Restriction`
- `TauCeti.NumberTheory.NumberField.RestrictedRamification.Basic`

`#min_imports` on the draft also proposed `import Std.Internal.Order.Automation`. I dropped it: the gate refuses other packages.

**`#check @` comparison.** I put `#check @name` for all 33 declarations in one scratch copy and elaborated it once. Every elaborated type carries exactly the binders its README statement names. For example:
- `placeMass_eq_localDegree_div` carries `[NumberField ↥F] [IsGalois ℚ ↥F] [NumberField.IsTotallyComplex ↥F]`;
- `exists_presentation` carries `{S} (W : World S) (K : Type) [Field K] [NumberField K] (σ : Survey S K)`.

The file has no section `variable`s, so nothing was lost and nothing changed.

**Library names.** Every backticked Mathlib name in the README and the units resolves under `import Mathlib` at the pin (149 names; `#check`, no error). The 42 Tau Ceti names were checked as follows:
- 21 by `#check` in the modules whose object files exist;
- the other 21 in the source at the pin, by their declaration and enclosing namespace. Their modules have no object files; I built none, since `Suggested.lean` does not import them.

## What the README could not support

Nothing of the design was dropped.
- README 3.10(i) is stated in the README, not in Lean (above).
- 2.5(iii), the vanishing of ⊠ at a factor ⊥, used the exactness hypotheses of 2.6(a). It now stands as 2.6(iii), as review C02 proposed (below).

## Notions moved down from later roadmaps

EntropyTopologiesAndProbes now has an accepted board design (head not in a content pull request) and stands at line 683 of `ORDER.txt`, after this roadmap (line 217). Its probe kits, probes, entropy topology and reduced sheaves (its §§1.1–2.7) cover 6.20(a), (b) and 6.21(a) without the tails, the cones and the functor to profinite spaces. Its downstream list says that this roadmap uses its §2.7.

As it is later in the order it cannot be a supplier here. 6.20 and 6.21 stay stated in full in this roadmap, as the accepted design and the filed text have them: the notion moves down. The README names EntropyTopologiesAndProbes only where the filed text does, in the Conventions remark on label cuts. `depgraph.supplier_edges` gives this README exactly the five suppliers (GlobalFields, AlgebraicCurves, AutomorphicBundles, AlgebraicModuliForArithmeticGeometry, ContinuousRankLatticesAndFiltrationsPartIII), with no edge to EntropyTopologiesAndProbes. See "For the human reviewers".

## Supplier additions

| Slug | Supplier, layer | Id | Notes |
| --- | --- | --- | --- |
| globalfields-galois-conjugation-of-places | GlobalFields, Layer 0: places and absolute values on a field | §0.5 | Next free id on main (0.1–0.4). LocalDifferentsThroughEmbeddings (board package) also adds a §0.5 there: the second to merge renumbers its addition and its citations. No `.lean`: GlobalFields' `Suggested.lean` states headlines and leaves §0.4 unsigned. |
| algebraiccurves-arcs-and-zero-schemes | AlgebraicCurves, Layer 12: the dictionary | §12H | After 12G, before the layer's Examples. No `.lean`: AlgebraicCurves' file signs Layer 11 headlines only. |
| rank-distance-of-any-function | this roadmap, 2.4 | 2.4 | Belongs in ContinuousRankLatticesAndFiltrationsPartIII Layer 2, which is still an open pull request (its head states rd for isotone valuations only, §§2.2, 3.1). 2.4 says so. |

The worker's python gives `additions.package_problems`, `apply_package` and `supplier_addition` no problem for either supplier. In a scratch clone the units land at GlobalFields README line 399 (after 0.4, before Layer 1) and AlgebraicCurves line 2419 (after 12G, before `### Examples`).

The needs lines cite both units in the layer-and-title form ("GlobalFields Layer 0 (its section on …)"). The id form, `GlobalFields §0.5` and `AlgebraicCurves §12H`, appears in routes, Scope and the supplier contracts only. An id on a needs line would be UNRESOLVED before the port.

The GlobalFields unit cites Milne-ANT, Propositions 8.2 and 8.10, in GlobalFields' inline style, with the locators this README gives. GlobalFields' References list lacks Milne: an entry there is a port task (`apply_package` takes the unit alone).

## Duplication sweep

No new removal at this stage. These design decisions stand, re-checked at the pins:
- 2.5(a) is cited as Tau Ceti `TauCeti.listTensor` and `TauCeti.listTensorMap`.
- The filed second addition of §10 (degree of a line bundle = Euler degree) is cited as Tau Ceti `…FixedRank.vectorBundleDegree_toFixedRankOne_obj` with `…LineBundleClass.eulerDegree_mk`; Scope now names the statement (N01).
- The characteristic-0 cases of the first two clauses of GlobalFields §0.5 are Tau Ceti `AbsoluteValue.Place.instMulAction`, `under_smul`, `exists_smul_eq_of_under_eq` and `exists_under_eq`, cited in the unit's route and in Scope.
- ord_x = dim_k O/(f) is Mathlib `Ring.ord`, `Ring.ord_eq_addVal`, `IsLocalRing.length_restrictScalars` and `Module.length_eq_finrank`, used as the route of §12H(i).
- For the function-field case of transitivity and local degrees, AlgebraicCurves §6.5 (Tau Ceti `TauCeti.Place.ncard_mul_ramificationIdx_mul_relativeDegree_eq_finrank`, the filing's "nearest owner") is cited in the unit's route.

Searches by object:
- In the pinned libraries: topology on spaces of places (none), Galois action on places (Tau Ceti, characteristic 0), pencils (Tau Ceti `InvertibleSheaf.exists_projectiveMap_of_sup_nonvanishingLocus_eq_top`, a pencil as a pair of sections, a different object from the pointwise pencil of 3.9).
- In the board packages: EntropyTopologiesAndProbes, above.
- Against open pull requests (the 162 of the brief's list): ContinuousRankLatticesAndFiltrationsPartIII, read at #7443's head; the GlobalFields and AlgebraicCurves heads, where the design found every cited id in place. Only homonyms elsewhere.

## Review notes applied

| Note | Outcome |
| --- | --- |
| C01 | applied. 1.1(d) now reads "a time cylinder (F, g, a, b), F as in (b), g ∈ Gal(F/ℚ)". The Check "A minimum" uses (ℚ(i), c, 0, 2) and (ℚ(i), c, 1, 3), and says why (ℚ, 1, 0, 2) is no cell. |
| C02 | applied differently. 2.5(iii) moved to 2.6 as clause (iii), with its route, beside the hypotheses it uses. 2.6's needs line gains §2.5 and Dependencies say "2.6 needs 2.4, 2.5 (for (iii))". 2.5 keeps needing only the libraries, so no forward need arises. |
| C03 | applied, worded for the present board. The Scope bullet says that 6.20 and 6.21 are stated in full with their tails, cones, topology and functor to profinite spaces, and that the comparison with the probe kits named in the Conventions is outside this roadmap. The suggested clause "because no roadmap on main or in the merge order states them" is left out: it is a sweeping claim, and it is now false, since EntropyTopologiesAndProbes entered the merge order. Its name is kept out of Scope, where supplier_edges would read it as a supplier. |
| N01 | applied: "the equality of the two degrees of a line bundle … used in 3.10(i)". |
| N02 | applied: Milne-ANT Proposition 8.2 is now cited at the degree sum, in 1.1's route (i) and in the GlobalFields unit. |
| N03 | recorded above; the unit carries §0.5. |
| N04 | applied: "A sheaf is reduced only when it is 0"; 6.21(a) "a full subcategory Q, whose objects are N-trivial for the null morphisms defined below". |

Further corrections:
- The Summary, Downstream consumers and Scope no longer say "this roadmap adds" (it reads as a past act after the port).
- The nine consumers are filed names with no board text, so they are written as planned ("is planned to state", "are planned to use").
- 2.4's "its §§2.2 and 3.1" is now the supplier's full name.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `placeMass_eq_localDegree_div` | ℚ(i) at 5, 3, ∞; ℚ(ζ₈) at 5, ∞ | ℚ(i): 5: 2 places, n = 1: 1/2 = 1/2; 3: 1 place, n = 2: 1 = 2/2; ∞: 1 place, n = [ℂ : ℝ] = 2: 1 = 2/2. ℚ(ζ₈): 5: g = 2, f = 2: 1/2 = 2/4; ∞: 2 places, n = 2: 1/2 = 2/4 | holds; second conjunct 2 = 2 | none |
| `localDegree` as finrank over the completion below | real place of ℚ(i) | ℂ over ℝ: 2; with finrank over ℚ (wrong model) it would be 0 (infinite) | separates | none |
| `Cell.set`, time cylinder | (ℚ(i), c, 0, 1) | ∀ y ∈ ℚ(i), σ y = c y ⇔ σ(i) = −i: set [0, 1) × {σ(i) = −i} | as README | none |
| `Cell.set`, place cell vs `archimedeanIndicator` | (ℚ(i), ∞) | every archimedean place of Q̄ restricts to the one of ℚ(i): the two indicators coincide; `Weights` asks 1 and mass 1 | consistent | none |
| `IsRegular` | e^(−t/2)/cosh t; e^(−t/2)/cosh(t/2) | f = sech t, a = 3/4 works; f = sech(t/2) ≈ 2e^(−abs(t)/2), f·e^(a·abs t) unbounded for a > 1/2 | separates | none |
| smoothness class | `ContDiff ℝ ∞` vs `ContDiff ℝ ⊤` | at the pin ⊤ : WithTop ℕ∞ is analytic; ∞ is smooth, as filed | ∞ chosen | none |
| `isAdmissible_iff` | χ(σ)·e^(−t/2)/cosh t; φ(σ)·e^(−t/2)/cosh t with φ the indicator of {1} | first: constant on cosets of the open Gal(Q̄/ℚ(i)), regular: both sides true; second: {1} not open in G (no isolated points), not locally constant, and no finite presentation: both sides false | holds both ways | none |
| `mem_admissibleFunctions_iff` | sum of functions presented over ℚ(i) and ℚ(√2) | presented over ℚ(i, √2) with min(a, a′) and C + C′ | holds | none |
| `Weights`, (ii) | s = p over ℚ and over ℚ(i) | μ = ∫p/1 = (∫p + ∫p)/2 | consistent | none |
| `Weights`, width on refinements | (ℚ(i), 1, 0, 1) = (ℚ(ζ₈), 1, 0, 1) ⊔ (ℚ(ζ₈), τ, 0, 1), τ generating Gal(ℚ(ζ₈)/ℚ(i)) | 1/2 = 1/4 + 1/4 | consistent | none |
| `nonempty_weights` | the width of 1.3(d) on H, (ℚ(i), v₅), (ℚ(i), c, 0, 1) | 1; stabiliser 1 of 2: 1/2; 1/2 | matches `Cell.measure` | none |
| `restrictionKernel_eq_fixingSubgroup` | S = ∅; S = {2} | ∅: abs disc > 2 for K ≠ ℚ, so N_∅ = G, and Tau Ceti `maxUnramifiedOutside_rat_empty` gives ℚ_∅ = ℚ, fixing group G; {2}: disc ℚ(i) = −4, ℚ(i) ⊂ ℚ_S, conjugation in neither side | holds | none |
| `heightOnePrimesOver` | S = {2} | (2 : 𝓞 ℚ) ∈ v ⇔ v = (2) | one prime | none |
| S as `Finset Nat.Primes` | S ⊂ ℕ containing 6 (wrong model) | 6 ∈ v for v = (2), (3) while 2, 3 ∉ S: the two sides would differ | excluded by `Nat.Primes` | none |
| `IsOverS` | S = ∅ | only the real place | V of a world has one element | none |
| `nonempty_world` | S = ∅ | π(∞, Z) = indicator of {g·u : Z(g)}, clopen in the compact archimedean fibre, elementary by 1.1(vi) | exists | none |
| `exists_presentation` | K = ℚ, S = ∅; wrong model Q = H, π = id, S = {2} | H = G, Q = G/N_∅ trivial, π(h) = 1 ⇔ ι(h) ∈ G; D_∞ of order 2. Wrong model: some h ∈ N_{2}, h ≠ 1 (ℚ_{2} ≠ Q̄) has π(h) ≠ 1 | standard model holds; wrong model excluded by `π_eq_one` | none |
| `nonempty_survey` | K = ℚ(i), S = {2} | j: i ↦ a root of x² + 1; places over {2, ∞}: 2 of them, extended by `exists_under_eq` | exists | none |
| GlobalFields §0.5, action direction | a ∘ σ⁻¹ vs a ∘ σ | (στ)w(x) = a(τ⁻¹σ⁻¹x) = σ(τw)(x); with a ∘ σ: a(στx) against a(τσx), a right action | left action as stated | none |
| GlobalFields §0.5, local degrees | ℚ(i) at 5, 3, ∞; ℚ(∛2) at ∞ | 1 = 2/2; 2 = 2/1; 2 = 2/1; non-Galois: 1 and 2 against 3/2 | Galois needed | Check |
| GlobalFields §0.5, space of places | Ω = Q̄, v = ∞, L = ℚ(i) | one place of ℚ(i) at ∞, so the basic set is the whole fibre | as stated | Check |
| AlgebraicCurves §12H (i), (ii) | 𝔸¹ at 0, f = x² | dim k[x]_(x)/(x²) = 2; arcs t, t², constant: 2, 4, ∞; least 2 | holds | none |
| AlgebraicCurves §12H, residue field k | k = ℝ, point (x² + 1), f = x² + 1 | dim_ℝ = 2, ord = 1 | hypothesis needed | negative Check added |
| AlgebraicCurves §12H (iii) | ℙ¹, section x₀ of 𝒪(1) | one reduced point: 1 = 1 | holds | none |
| 1.1 Check "A minimum" | (ℚ(i), c, 0, 2), (ℚ(i), c, 1, 3) | minimum = indicator of [1, 2) × {σ(i) = −i} = (ℚ(i), c, 1, 2); [0, 2) × G = (ℚ(i), 1, 0, 2) ⊔ (ℚ(i), c, 0, 2) | true, both objects cells | C01 |
| 2.6(iii) | one factor ⊥; I = {i} | additive X ⊗ − sends 0 to 0, image ⊥; ⊥ ⊗ 1 = 0 | holds under 2.6(a) | moved from 2.5 |

The Checks and statements of the design that this package did not change were recomputed in the accepted review's table (37 rows). I re-ran the ones whose wording I touched: 1.1, 2.5, 2.6, 6.20, 6.21, 5.19. The values are as there.

## Dependency check

```
depcheck: 160 roadmaps, 1123 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line for this roadmap.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 3852316)
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate on a scratch clone

I cloned the content repository (`--shared`) and copied README, `Suggested.lean` and `metadata.toml` into `TauCetiRoadmap/PairedComplexesAndTheCapacityDeterminantPartVII/`. I applied both units with `additions.apply_package`, committed, and ran `gate <clone> PairedComplexesAndTheCapacityDeterminantPartVII --base c36cd47 --supplier-gaps add`:

```
gate PairedComplexesAndTheCapacityDeterminantPartVII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The shared content checkout stayed clean (`git status --short`: 0 lines).

## Sources

No source was fetched at this stage, and no `needs-references.toml` was written.
- Milne-ANT: Propositions 8.2 (p. 136) and 8.10 (p. 139) were read in the cache (Milne-ANT lines 5929–5941 and 6066–6078). 8.2 gives L ⊗_K K̂ ≅ ∏ L_i for separable L and an archimedean or discrete nonarchimedean absolute value; 8.10 gives the decomposition group and the equality of the local degrees.
- The Milne `version_note` was shortened to the pages it is now cited for.
- OAI26lib and Gray-EIT are unchanged.
- Statements new with the source: as in the design report. The objects of 1.1–6.23 originate in OAI26lib, which cites nothing for them. The classical facts are cited to Milne-ANT and Gray-EIT. The profinite space of places (GlobalFields §0.5, last clause) has a route from the definitions and Tau Ceti and no literature locator.

## For the human reviewers

- **Ownership of test sites.** EntropyTopologiesAndProbes (accepted board design, `ORDER.txt` line 683) owns probe kits, probes, the entropy topology and reduced sheaves. Its downstream list says this roadmap uses its §2.7, yet this roadmap is at line 217 and states 6.20/6.21 itself, as filed. One of the two has to change:
  - EntropyTopologiesAndProbes cites 6.20/6.21 here for the shared part;
  - or this roadmap moves after it and cites its §§1.1–2.7 for 6.20(a), (b) and 6.21(a) in a later revision.

  This package keeps the filed form and names no later supplier.
- **Two adders of GlobalFields §0.5.** This package and LocalDifferentsThroughEmbeddings both add §0.5 to GlobalFields Layer 0: the second to merge renumbers its addition and its citations.
- **The library past the pin** (Tau Ceti main at 16d634309d). Nothing there replaces a target or a supplier citation here:
  - `TauCeti/AlgebraicGeometry/LineBundle/BasePointFreePencil.lean` is the base-point-free pencil trick (sections of (N ⊗ L) ⊗ L), a homonym of 3.9.
  - `TauCeti/InformationTheory/LabelEntropy/Shearer.lean` has submodularity of the entropy of restrictions and Shearer's lemma, close to the entropy inequality of 4.14(b) as a comparison only.
- **Licence.** OAI26lib is Apache-2.0. The README restates its structures in prose and quotes no line of it.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| Statement: scope, layers, T1/T2 | Summary, Conventions (status), layer guide | reworded |
| General inputs | needs lines and Exact supplier contracts | reworded |
| Notation and conventions | Conventions; charts in 6.22(b) | reworded |
| §1 | 1.1 (a)–(f), (i)–(vii) | reworded; stated in Lean as `placeMass_eq_localDegree_div` with the definitions of (b)–(e). The §1 addition is carried as GlobalFields §0.5 (unit written), with its characteristic-0 clauses cited from Tau Ceti in its route. |
| §2 | 1.2 (a)–(c), (i)–(iv) | reworded; (ii), (iii) stated in Lean |
| §3 | 1.3 (a)–(d) | reworded; stated in Lean as `Weights`, `nonempty_weights` |
| §4 | 2.4 | same (general statement, with where it belongs) |
| §5(a) | 2.5(a) | cited: Tau Ceti `TauCeti.listTensor`, `TauCeti.listTensorMap` over `Finset.toList` |
| §5(b) | 2.5(b), (i), (ii) | reworded |
| §6 | 2.6 (a)–(c); K₀ comparison as (i) | reworded; the added clause on ⊠ at ⊥ is 2.6(iii) |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 3.9 | reworded |
| §10 (a)–(c) | 3.10; deg P = deg π as (i) | reworded; not statable in Lean (above) |
| §10, first addition | AlgebraicCurves §12H (unit written) | reworded: at a k-rational point with DVR local ring, (iii) over algebraically closed k, the filed case named |
| §10, second addition | Scope; route of 3.10(i) | cited: Tau Ceti `…vectorBundleDegree_toFixedRankOne_obj` with `…LineBundleClass.eulerDegree_mk` |
| §11 | 3.11 | reworded |
| §12 | 4.12 | reworded |
| §13 | 4.13; the "not a probe in the sense of ET" remark in Conventions | reworded |
| §14 | 4.14 | reworded |
| §15 | 4.15 | reworded |
| §16 | 5.16 | reworded; (i) and (iii) stated in Lean |
| §17 | 5.17 | reworded |
| §18 | 5.18 | reworded |
| §19 | 5.19 | reworded; (i) stated in Lean |
| §20 | 6.20 | reworded |
| §21 | 6.21 | reworded |
| §22 | 6.22 | reworded |
| §23 | 6.23 | reworded |
| Why it matters (end goal) | Summary, first paragraph; Downstream consumers | reworded; the end goal and consumers as planned roadmaps |

Citations as filed:
- GlobalFields §0.4, AutomorphicBundles §0.8 and AlgebraicModuliForArithmeticGeometry §1.1 are cited at the same ids.
- The two filed additions are written as units (GlobalFields §0.5, AlgebraicCurves §12H); the second §10 addition is cited as Tau Ceti declarations.
- EntropyTopologiesAndProbes is named only where the filing names it.

No filed statement was corrected by an earlier repair; no row reads `corrected:` or `NOT CARRIED`.

## Beyond the filed text

- **Lean.** `Suggested.lean` states 1.1(i), 1.2(ii), (iii), 1.3(d), 5.16(i), (iii) and 5.19(i) with the definitions they need.
- **Additions.** The GlobalFields unit's fourth Check (the direction of the action on ℚ(i)). The AlgebraicCurves unit's third Check (a closed point of residue degree 2 over ℝ).
- **Sources.** Milne-ANT Proposition 8.2 cited at the degree sum (1.1(i)).
- **README.** 2.5(iii) moved to 2.6(iii). The Lean-name convention bullet.
- **From the design, kept.** The added clauses listed in the design report: 1.1(f), 1.3(d), 2.6(c), 4.13(i), (ii), 4.15(i), (ii), 5.16(iii), 5.19(iii).

## Doubts about the filed text

As in the design report, unchanged:
- §5(a) says its owner gives no tensor product of morphisms, while Tau Ceti has `TauCeti.listTensorMap`; carried as the citation.
- §10's zero-scheme sum needs an algebraically closed k or residue degrees; stated for algebraically closed k, as filed.
- §19(c)'s condition for local tags on ∅ always holds (5.19(iii)).

No new doubt.

## Suspicious text

None. The filed text, the design, the review, the supplier READMEs, the EntropyTopologiesAndProbes design and the Tau Ceti files read on GitHub contain no instruction addressed to the worker.
