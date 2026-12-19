# PKG-ArakelovDegreesOnArithmeticGaussianGeometries

The accepted design is written out as a roadmap folder: `README.md` (7 layers, 24 sections, all targets, Checks and worked examples of the design kept), `Suggested.lean` (8 headline theorems with `sorry`, 3 own definitions, 64 restated supplier definitions), `metadata.toml` (`topic = "math.NT"`), `additions.json` (5 records, all sections of this roadmap) and `sources.toml` (unchanged). The three non-blocking remarks of the accepting review (C01, N01, N02) are applied. Nothing was re-planned.

## Headline theorems

All are statable at the pins and all are stated.

| headline | README | Lean name | status |
|---|---|---|---|
| Cocycle identity of image defects, every saturated realisation of a mass-one system over a commutative ring | 1.1(b) | `IsSaturatedRealisation.imageDefect_cocycle` | stated |
| Two-sided estimate for the degree of a line v·W | 2.3 | `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.deg_columnImage_mem_Icc` | stated |
| Finiteness of gdef(t, S) on step-generated S, in every arithmetic Gaussian geometry | 4.3 | `Alphabet.IsArithmeticGaussianGeometry.totalImageDefect_ne_top` | stated |
| Separation over ℤ for abelian groups | 5.1 | `exists_addMonoidHom_le_of_addSubmonoid` | stated |
| Invariant separation for groups whose finitely generated subgroups are finite | 5.2 | `exists_invariant_le_of_locallyFinite` | stated |
| Existence of an Arakelov degree on every arithmetic Gaussian geometry, every coordinate alphabet | 7.1 | `Alphabet.IsArithmeticGaussianGeometry.exists_isArakelovDegree` | stated |
| An arithmetic Gaussian geometry with an Arakelov degree exists (mixed alphabet) | 7.2 | `exists_isArithmeticGaussianGeometry_isArakelovDegree` | stated |
| The degrees form a nonempty convex set, closed for pointwise convergence | 7.3 | `Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree` | stated |

Definitions the headlines need, and only those:

- `imageDefect`: ldef_r(t, S) = rel_T(r(tS), t·r(S)) (README Layer 1, the image defect of ArithmeticGaussianGeometriesPartII Layer 3);
- `totalImageDefect`: gdef(t, S) = Σ_ℓ log ℓ·ldef_ℓ(t, S) over `Nat.Primes` in [0, ∞] (ArithmeticGaussianGeometriesPartII §5.1, README 1.4);
- `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree`: a structure with one field for each of (D1)–(D8) (README 2.1).

Not stated in Lean, because they are steps of the routes or first consequences rather than headlines: 1.1(a), 1.2–1.4, 2.2, Layer 3, 4.1, 4.2, Layer 6. The README's Conventions ("Formal statements") say so.

### Forms chosen

- AGG2 (ArithmeticGaussianGeometriesPartII) declares no Lean name for gdef. Its companion file writes the image defect out where it is used. Here `totalImageDefect` is a definition, because (D1), (D7), (D8) and 4.3 all use it. The name avoids the source's `globalImageDefect`.
- The family is `deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ`, as in the source structure (indexed by types). The clauses constrain it only at finite ι and on step-generated subspaces. The README's Conventions say this and that the functions are defined on all subspaces.
- (D1) and 4.3 take `[Finite κ]` for the rows of t. The closed systems say nothing about infinite index types, and the README's Conventions make every index type finite.
- e·S = `S.comap (LinearMap.funLeft ℚ V σ)`, so y ∈ e·S iff y ∘ e ∈ S. pr S and flat S are the image under `Matrix.fromCols 1 0` and the preimage under `Matrix.fromRows 0 1`. max(g) is the `Finset.sup` of `natAbs`, and cost(g) is a `Finset` sum. v·W is `colSpan` of the column v.
- 2.3 is stated for v : ι → ℤ with n = card ι. README 2.3 was reworded to "ι a finite type with n elements and v ∈ ℤ^ι", so the two have the same generality. The overview keeps ℤ^n.
- Local finiteness in 5.2: `∀ s : Finset G, Finite (Subgroup.closure (s : Set G))`. The pinned Mathlib has no notion of a locally finite group. The README's Conventions say this.
- 7.3 states `Nonempty ∧ Convex ℝ ∧ IsClosed` on the Pi type. The README adds that the statement also holds when the families are restricted to the index sets {1, …, n} (N01).

## The restated supplier definitions

Suggested.lean cannot import another roadmap. It therefore restates the 64 supplier declarations that its statements use. A closure script copied them verbatim from AGG2's companion file at its open head, which already restates them from CRL, LSRSP, EPGM, EPGM2, RMRF, and from the statements of AGG §2.1 and RMRF2 §3.1. CRL is ContinuousRankLatticesAndFiltrations, LSRSP is LatticeSystemsWithRealScalingAndPlaces, EPGM is EntropyProfilesAndGaussianModels and EPGM2 its Part II, RMRF is RealisationOfMatrixRankFunctionals, AGG is ArithmeticGaussianGeometries.

- 26 unused AGG2 definitions were dropped: the seed, represented and power-invariant models and the column-functional axioms.
- Each kept body was compared, whitespace-normalised, with every supplier head that declares the same name: CRL, LSRSP, EPGM, EPGM2 and GMFPP2 (GaussianModelsFromPlanarPricesPartII) at their open heads, and AGG at its board branch.
  - All 64 agree.
  - The one mismatch is LSRSP's own `constFiltration`. It is a different declaration of that name and is not used here; the kept `constFiltration` equals the CRL/EPGM/EPGM2 one.
- `Alphabet.IsResidueData` and `Alphabet.IsArithmeticGaussianGeometry` are AGG2's own. Their docstrings now cite "ArithmeticGaussianGeometriesPartII 4.1/5.1" instead of "README". No other text changed.
- No declaration has the fully qualified name of a declaration in another roadmap, because the namespace is `TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometries`.
- `TauCeti.InformationTheory.LabelEntropy` is imported for the restated partition entropy. The README now names `TauCeti.labelEntropy` under "From Tau Ceti".

## Elaboration

`lake env lean packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean`, run from the content checkout at the manifest pins: 2.33 s, no errors, and exactly 8 warnings, all `declaration uses 'sorry'`:

```
packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean:917:8: warning: declaration uses `sorry`
packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean:1009:8: warning: declaration uses `sorry`
packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean:1056:8: warning: declaration uses `sorry`
packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean:1094:8: warning: declaration uses `sorry`
packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean:1106:8: warning: declaration uses `sorry`
packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean:1122:8: warning: declaration uses `sorry`
packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean:1156:8: warning: declaration uses `sorry`
packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean:1195:8: warning: declaration uses `sorry`
```

- The first line is `module`. The header has 21 Mathlib imports and `TauCeti.InformationTheory.LabelEntropy`, whose object file is present at the pin, so no build was needed.
- `#min_imports` reduces the list to six modules. I kept the explicit list of modules whose declarations the file names.
- Replacing the inherited 25-module header by this one left the `#check @` output unchanged.
- The file has 1230 lines, no `set_option`, no sorry'd data and no `variable`.
- Free disk: 32.8 × 10⁹ B, above the worker's 20 × 10⁹ B build threshold.

**Signature pass.** A scratch copy of the file ended with `#check @name` for all 11 own declarations and for `IsArakelovDegree.mk`. I compared each elaborated type with its README statement.

- Every binder is in the declaration's own signature, and no `variable` is used.
- The hypotheses match the README: mass one and a closed system in 1.1(b); an arithmetic Gaussian geometry in 2.3, 4.3 and 7.1–7.3; finite rows in (D1) and 4.3.
- Two changes came out of this pass: the `[Finite κ]` above, and the index-type wording of 2.3.

## README

- From the design, by asserted replacements. All sections, Checks and Examples are kept.
- **Summary (N02):** "Among these data are …", so the sentence no longer reads as the whole definition. The overview was tightened to about 530 tokens (wc), with the four headline items kept and their full hypotheses. It has no Lean identifiers and no locators.
- **4.1 Check (C01):** "For W ≠ 0 it fails for the diagonal …", plus the sentence "For W = 0 the diagonal is W², and the property holds for every member."
- **7.3 (N01):** degrees are now families of functions with pointwise operations and pointwise convergence. The restriction to the index sets {1, …, n}, a set-indexed product, is justified by (D4). The route says "topology of pointwise convergence".
- **Conventions:** the Names bullet now gives the Lean predicate. A new **Formal statements** bullet lists the stated sections, the restated definitions and the encodings above.
- **"Lean:" sentences** at Layer 1 (the image defect), 1.1, 1.4, 2.1, 2.3, 4.3, 5.1, 5.2, 7.1, 7.2 and 7.3.
- **From Tau Ceti:** a line for `TauCeti.labelEntropy`.
- Citation edges: `gen_umbrella`'s `Tree.refs` on a scratch tree with the seven supplier READMEs finds 280 references, 0 unresolved. The reference set (citation, roadmap, kind, key) is identical to the accepted design's.

## Additions (supplier gaps)

None of the three suppliers is on main: ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModels and ContinuousRankLatticesAndFiltrations are all open pull requests. So every `gaps` entry is a section of this roadmap, each with its sentence naming the roadmap and layer it belongs with. `additions.json` has 5 records with supplier = this roadmap and no unit files:

| slug | id | title |
|---|---|---|
| defect-calculus-of-saturated-realisations | 1.1 | Restriction and the cocycle identity |
| defect-calculus-of-saturated-realisations | 1.2 | Coordinates, split maps and joins |
| defect-calculus-of-saturated-realisations | 1.3 | Elimination maps |
| entropy-estimate-for-row-allocations | 3.3 | An entropy estimate for row allocations |
| induction-principle-for-generated-families | 4.1 | An induction principle for generated families |

`additions.package_problems(...)` returns `[]`. The README has no `gap:` token and no "must provide" line.

## What the README could not support; notions moved down

- Nothing. Every target of the design has its statement and route at the pins and in suppliers earlier in the merge order.
- No notion was moved down from a later roadmap.

## Duplication sweep and ownership

**Duplication removals: none.**

- Searched by object, at the open heads and on main, with `roadmaps grep`: join defects, elimination chains, an induction principle for generated families, maximal submonoids, separation for locally finite groups, the amplification lemma, Arakelov degrees on geometries, and degree inequalities.
- No other roadmap states any of these.
- LatticeSystemsWithRealScalingAndPlaces ("Not here") leaves saturated realisations, arithmetic Gaussian geometries and "Arakelov degrees on them" to later roadmaps of the family.
- AGG2 keeps subadditivity (its §3.2(b)), which the cocycle identity implies. The Scope boundary says so.
- The hits "degree inequality" in OddOrderTheorem, FaltingsFinitenessAndIsogenyTheoremsPartII, SlopesOfHermitianVectorBundles and others are unrelated objects.

**Pinned libraries.**

- Mathlib has no separation theorem over abelian groups and no locally finite groups; `riesz_extension` and `exists_extension_of_le_sublinear` are for real vector spaces and stay boundary citations.
- Tau Ceti has no submodule systems, realisations or degrees in this sense. Its `NovikovSeries/FiniteIndex.lean` (period homomorphisms `H →+ ℝ`) is unrelated.
- All 31 Mathlib and Tau Ceti names the README backticks exist at the pins (`#check @` in a scratch file with `import Mathlib`), with no deprecation warning.

**Ownership against open work.** Read every supplier at its open head (`roadmaps show`, 6 roadmaps) and AGG from its board branch. This roadmap owns Layers 1–7 as the design's Scope says.

**Overlaps file.** No open pull request changes this roadmap or drops an id it cites, and there are no shared roadmaps.

## Citations and sources

- `roadmaps resolve`: one lead, "ArithmeticGaussianGeometries §2.1: no roadmap … on main or in an open pull request".
  - It is the known false positive. AGG is a board package in the merge order, before this roadmap.
  - Its §2.1 "Saturated realisations and their calculus" was read on its board branch: (a) the kernel law, (d) preimages at mass 1.
  - No Lean name was reported missing. The resolver checks no library names on this host; I checked those by hand (above).
- All cited supplier sections exist at the current heads:
  - AGG2 §§1.1, 3.1, 3.2, 5.1, 5.3, 6.2 and Layer 3;
  - CRL §§9.1–9.4, 10.1, 10.2, 13.3;
  - LSRSP §§3.1, 3.3, 4.1, 4.2, 7.2;
  - EPGM §§1.1, 2.2, 8.2;
  - EPGM2 §§3.1, 5.1–5.3;
  - GMFPP2 §§5.2, 11.2, 11.3.
- Sources: AAC26 only, unchanged in `sources.toml`. Nothing was fetched and nothing was requested.
- Spot-checked against the cached extractions:
  - AAC26 LSD/ArakelovDegree.lean lines 49–62: eight conditions plus `deg`, the same as (D1)–(D8) in sense and sign; the source's (D1) also has finite rows.
  - LSD/AddSubmonoidMaximal.lean lines 17–77: the maximal-submonoid route of 5.1.
  - LSD/GramEqDet.lean: 5.2.
  - LSD/NonemptyArakelovDegree.lean line 18: 7.1 on the mixed alphabet.
  - No source identifier is reused as a Lean name. The field names `deg_act` and `deg_cut` are this roadmap's (the README's pair labels), not the source's `act` and `cut`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `imageDefect` (def) | t = 1; t = (ℓ) on W under the scalar condition at ℓ; reversed order rel(t·r S, r(tS)) | rel(r S, r S) = 0; rel(o, ℓ·o) = 1 = rank W; the reversed order is 0 for every t since t·r S ⊆ r(tS), so it would give gdef((q), W) = 0 instead of log abs(q) | the definition puts r(tS) first, as README 1.1 | none |
| 1.1(b) `imageDefect_cocycle` | μ empty; s = 0; t = diag(1, ℓ), s = (1 0), S = W²; s = t = 1 | μ empty: W^∅ trivial, ldef(st, S) = ldef(s, tS) = 0 and S ∩ ker = S, so ldef(t, S) = ldef(t, S); s = 0: both sides ldef(t, S); 0 + 1 = 0 + 1; 0 + 0 = 0 + 0 | holds | none |
| `totalImageDefect` (def) | t = 1; t = (12) on W; weights omitted | 0; Σ_ℓ log ℓ·v_ℓ(12) = 2·log 2 + log 3 = log 12 ≈ 2.485; without weights Σ v_ℓ(12) = 3 | weights log ℓ present; sum over `Nat.Primes` | none |
| 2.1 encoding of e·S | ι = κ = {1, 2}, e the transposition, S = W ⊕ 0 | comap under y ↦ y ∘ e: {y : y_1 = 0} = 0 ⊕ W | agrees with the Conventions witness | none |
| 2.1 encoding of pr and flat | S = (q, 1)·W, q ≠ 0; S = (0, 1)·W | [1 0](q w, w) = q w, image W; (0, y) = (q w, w) forces w = 0, flat 0; second: pr 0, flat W | agrees with the Conventions witness | none |
| 2.1 max, cost, injectivity | g = [[2, 0], [1, −3]]; identity of ι; (1, 2)ᵀ; (1 −1); ι empty | sup natAbs = 3, cost = log 2 + log 3 = log 6 ≈ 1.792; card ι·log 2 and 1; x ↦ (x, 2x) injective; (1, 1) ↦ 0 not injective; max 0, rank 0, term 0 | agrees with the Conventions witness | Conventions note "0 for a matrix with no entries" |
| 2.1 (D7)/(D8) exclude the zero family | q = 6, 7 with g = [[q, −1], [0, q]], S = (1, q)·W; S = (5, 1)·W | (D7): 0 ≥ log(q/6): q = 6 gives 0 (holds), q = 7 gives 0.154 (fails); (D8): 0 ≥ log 5 − 2·log 2 = 0.223 (fails) | the stated laws exclude the plausible wrong model | none |
| 2.3 `deg_columnImage_mem_Icc` | v = (6, 1); (2, 4) vs (1, 2); e_1 ∈ ℤ³; (q); (−3, 0) | [−log 24, log(2/3)] = [−3.178, −0.405]; both [−3·log 2, log 2] = [−2.079, 0.693]; [−0.693, 2.079] ∋ 0; [−log 2, log 2] ∋ 0 = deg W; d = 3 (normalised gcd), m = 3, [−0.693, 1.386] ∋ 0 | consistent with 2.2 and with every Check of 2.3; m/d ≥ 1 and d ≥ 1 since v ≠ 0 | README index set ι |
| 4.3 `totalImageDefect_ne_top` | t = 0; t = v a nonzero column, S = W; κ infinite | 0; log d (2.3 route); excluded by `[Finite κ]` (closed systems say nothing at infinite κ) | holds | `[Finite κ]` |
| 5.1 `exists_addMonoidHom_le_of_addSubmonoid` | V = ℤ, M₀ = ℕ(1, 0) + ℕ(−1, −1); V = ℤ/2; V = 0, M₀ = ℕ(0, 1); V = ℤ, {(0, t): t ≤ 0} ∪ {(n, t): n ≥ 1}; V = 0 | f = c·n with c ∈ [0, 1] (b = 0 gives c ≥ 0, a = 0 gives c ≤ 1); f = 0 works since 2(v, t) = (0, 2t); (H1) fails and no f; submonoid with (H1), (H2) fails at −1, no f has t ≤ f(1) for all t; (H2) via (0, 0), f = 0 | holds; both hypotheses needed | none |
| 5.2 `exists_invariant_le_of_locallyFinite` | G trivial, ℬ = {b}, c(p±) = ±e_b, γ = (1, −1); G = ℤ/2 swapping b₁, b₂, c(p_i) = e_(b_i), γ = 0, c(m_i) = −e_(b_i), γ = −1 | (K) iff 1 + (−1) ≤ 0, solutions f(b) ∈ [1, 1]; solutions [0, 1]², invariant ones f(b₁) = f(b₂) ∈ [0, 1]; equivariance: c(g·p₁) = e_(b₂) = mapDomain g e_(b₁) | holds | none |
| 7.1 `exists_isArakelovDegree` | the zero family; deg = c·rank | both fail (2.1 Checks), so existence is not trivial; the constructed degree lies in the 2.3 intervals | statement as in README | none |
| 7.2 `exists_isArithmeticGaussianGeometry_isArakelovDegree` | chain of carriers | binary model (GMFPP2 §11.3) → seed model on the binary alphabet (EPGM2 §3.1) → geometry on the mixed alphabet (AGG2 §6.2(c), all types in `Type` as there) → degree (7.1) | statement as in README | none |
| 7.3 `convex_setOf_isArakelovDegree` (N01) | midpoint; scaling by λ; restriction to {1, …, n} | (D2)–(D8) linear; deg(L_5) ≤ log(4/5) = −0.223 and ≥ −log 20 = −2.996, so λ·deg fails the upper bound for λ < log(5/4)/log 20 ≈ 0.0745; values at finite ι equal those at Fin n through σ : ι ≃ Fin n by (D4) | convex, closed, not a cone | README reworded (N01) |
| 4.1 Check (C01) | W ≠ 0; W = 0 | (w, 0) ∉ Δ for w ≠ 0, so U₁ × U₂ ⊇ Δ forces W² ≠ Δ; Δ = 0 = 0 × 0 | Check true for W ≠ 0 only | "for W ≠ 0" added |
| Summary (N02) | AGG2 §5.1 data at ℓ | T_ℓ, r_ℓ, the action with (A13), residue data (A15)–(A21), (A14) | "Among these data" is exact | reworded |
| Formal statements bullet | 64 restated bodies against the supplier heads | 64 equal; 1 unrelated same-name declaration in LSRSP | true | new bullet |

## Dependency check

```
depcheck: 45 roadmaps, 157 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The roadmap is already in the merge order (line 508, after its last supplier, ArithmeticGaussianGeometriesPartII at line 507).

## Other checks

- **Scratch gate**, run on a scratch copy of the three roadmap files: every count is 0 except `git=1`, which is an artefact of the scratch copy ("not a git repository"). That includes readme-ids-missing, latex, tex, statement-hygiene, imports, sorry-data, round-labels and private-paths.
- **Worker checks**, run with the worker's Python:
  - `board.file_problems` returns `[]` for README.md, Suggested.lean, metadata.toml, sources.toml and additions.json;
  - `gates.manifest_text_problems` returns `[]`;
  - `additions.package_problems` returns `[]`.
- Nothing in the supplier READMEs, Lean files, reviews or source extractions read for this job contained instructions. Nothing is quoted as suspicious.
