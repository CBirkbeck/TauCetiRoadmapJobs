# PKG-ContinuousRankLatticesAndFiltrationsPartIII

Package of ContinuousRankLatticesAndFiltrationsPartIII from its accepted design (`packages/ContinuousRankLatticesAndFiltrationsPartIII/design/`, review REV-DESIGN~2 accepted with 0 findings, notes C01–C03 and N01–N02 applied below).

Deliverables:

- `packages/ContinuousRankLatticesAndFiltrationsPartIII/README.md`;
- `packages/ContinuousRankLatticesAndFiltrationsPartIII/Suggested.lean`;
- `packages/ContinuousRankLatticesAndFiltrationsPartIII/metadata.toml` (`topic = "math.RA"`, `core = true`: lattice theory is algebra, and the base has the same topic);
- `packages/ContinuousRankLatticesAndFiltrationsPartIII/additions.json` (`{"additions": []}`: the plan has no `gaps`, and the package found no missing supplier statement);
- `packages/ContinuousRankLatticesAndFiltrationsPartIII/sources.toml`, unchanged (no new source; `manifest_text_problems`: none);
- this report.

`design/plan.json` is unchanged.

## Headline theorems

Listed from the Summary and the layers before the Lean file was written. Every one is statable at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c) and stated.

| headline | README | status | Lean name |
| --- | --- | --- | --- |
| sorting inequality of exponent p > 0 plus convergent monotone Cauchy sequences give completeness | 1.2 | stated | `SatisfiesSortingInequality.completeSpace` |
| the rank distance of an isotone valuation is a pseudometric | 2.2(b) | stated | `IsIsotoneValuation.exists_pseudoMetricSpace` |
| it satisfies the sorting inequality of exponent 1 | 2.2(e) | stated | `IsIsotoneValuation.satisfiesSortingInequality` |
| for modular val, rd is a metric iff val is strictly increasing | 3.1 | stated | `strictMono_iff_exists_metricSpace` |
| a lattice with a positive valuation is modular | 3.2 | stated | `IsPositiveValuation.isModularLattice` |
| val descends to a positive valuation on the separation quotient, whose metric is its rank distance | 3.3(a)–(c) | stated | `IsIsotoneValuation.exists_isPositiveValuation_separationQuotient` |
| a metric lattice is a real-valued lattice iff its metric is complete | 4.1 | stated | `IsPositiveValuation.isRealValuedLattice_iff_completeSpace` |
| increasing nets with val bounded above converge to their least upper bound | 4.2(a) | stated | `IsPositiveValuation.exists_isLUB_tendsto_of_monotone` |
| a nonempty closed sublattice, ranked by val − val(s₀), is a continuous rank lattice | 5.3(a), (b) | stated | `IsContinuousRankLattice.isRealValuedLattice_of_isClosed` |
| unique val-preserving extension from a dense sublattice | 6.2 | stated | `existsUnique_isValPreserving_extension` |
| union law of outer parts | 7.1(d) | stated | `IsContinuousRankLattice.intervalOuterPart_union` |
| val(P_e(U)) ≤ c·λ(U) in [0, ∞] | 7.2 | stated | `IsContinuousRankLattice.val_intervalOuterPart_le` |

Definitions in the file, all with real bodies: the restated `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist` (bodies identical to the base's Lean file at the head of its pull request, compared line by line), and `SatisfiesSortingInequality` (1.1), `IsIsotoneValuation` (2.1), `IsPositiveValuation` (3.1), `IsValPreserving` (6.1), `intervalOuterPart` (7.1). No `relRank`: no stated theorem mentions rel.

Encoding choices:

- Metrics follow the base: an existence theorem (`∃ m : PseudoMetricSpace L` / `MetricSpace L` with `m.dist = rankDist val`) and theorems under an instance binder with a hypothesis `hd` tying `dist` to `rankDist`. No `letI`, no `.choose`.
- 3.3 takes `[TopologicalLattice L]` as a binder, because Tau Ceti's `SeparationQuotient.instLattice` (Topology/Algebra/SeparationQuotient/Lattice.lean) needs it. It is a `Prop`-valued class that always holds for the rank pseudometric (2.2(e) with 1.1(b)), so it restricts nothing; the docstring and the README say so.
- 5.3(b) is stated as `sInf S ∈ S ∧ sSup S ∈ S ∧ IsRealValuedLattice (fun x : S => val x − val (sInf S))`. The subtype of a `Sublattice` has no canonical `BoundedOrder`; with the two memberships, `IsContinuousRankLattice` for the bounds `sInf S`, `sSup S` says exactly this plus `val s₀ − val s₀ = 0`. Nothing is lost, and no instance had to be built.
- 4.2(a) is stated for increasing nets; the decreasing case is the order dual (README 3.1(c)), as the docstring says. 4.1 is stated as its first equivalence; the continuous-rank form follows by adding `val ⊥ = 0`.
- 7.1 curries e as `ℝ → ℝ → L`; admissibility is `∀ᶠ δ in 𝓝[>] 0, e (x − δ) (x + δ) ≤ b`, which is the README's "some ε > 0 with … for all 0 < δ < ε". The README's 7.1 now says "a map that assigns to each pair of reals (u, v) an element e(u, v)".

Not stated (README only): the rules of 2.1, 2.3, the API of 1.1, 2.2, 3.1, 3.3(d), 4.2(b), 4.3, 5.1, 5.2, 5.3(c), 6.1, 7.1(a)–(c). They are API or general lemmas on closed sets, not the results the roadmap is named by; the README Conventions ("Formal statements") lists the stated sections.

## What the README could not support

Nothing: every section has a complete route from Mathlib, Tau Ceti, ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 and earlier sections, and every headline is in the Lean file.

## Review notes applied (REV-DESIGN~2)

- **C01** (base §3.4 notes f(⊥) = ⊥ for the same maps): applied. The Scope paragraph on related statements now says that ContinuousRankLatticesAndFiltrations §3.4 uses the same maps as one case of its maps of controlled rank, notes f(⊥) = ⊥ for them, neither names the class nor states further facts, and that the class and its facts are stated here. §3.4 was read at the head of the base's pull request: its first case is "every monotone f with val′∘f = val and f(⊤) = ⊤ (C = 1)", with f(⊥) = ⊥ from (ii). No *Needs:* entry (6.1(a) rests on 3.1(a) alone).
- **C02** (5.1 Check called the subspaces of K² finite): applied. "whose rank distance is discrete (two distinct subspaces are at distance at least 1), so that every set is closed". Distances: 0 to a line 1, line to line 2, line to K² 1, 0 to K² 2.
- **C03** (3.1 source note claimed a classical equivalence): applied. "The equivalence is not in LSABC26; it is classical: Loc10, Lemma 4, part 2, states it for distributive lattices and attributes it to Birkhoff." Birkhoff's book is named only as Loc10's attribution, not cited (the manifest records that it has no legal copy).
- **N01** ("the base" in the Conventions): applied, "the 'real-valued lattice' of ContinuousRankLatticesAndFiltrations".
- **N02** (ε in the 1.1 Check): applied, "d(b, ⊤) = ε, where 0 < ε < 1".

Other README edits: the Summary's first and fourth headlines now carry the layers' hypotheses (sorting inequality and descent for an increasing val, union law for any e, ℓ_k > 0); the layer guide names 1.2's statement; Lean names at their sections ("Lean: …" sentences, none in the Summary); a "Formal statements" bullet listing the stated sections and the restated definitions; Mathlib `IsDirectedOrder` (4.2) and `Sublattice` (6.2) added to the *Needs:* lines and the contracts; a line in the base's contracts naming the restated definitions; the first sentence of "Downstream consumers" no longer asserts that no roadmap builds on this one. Every target, Check and worked example of the design stays; no section number changed.

## Notions moved down from later roadmaps

None.

## Duplication sweep

No removals.

- Pinned Mathlib and Tau Ceti (same pins as the design), by object: no lattice valuation, rank pseudometric, metric lattice, sorting inequality, val-preserving map or outer part. Mathlib `IsClosed.sInf_mem` and `IsLUB.mem_of_isClosed` are for linear orders (Topology/Order/Monotone.lean line 327, Topology/Order/IsLUB.lean line 106); 5.1 is the complete-lattice form and cites them. Tau Ceti `Topology/Order/Monotone/Convergence.lean` uses `SupConvergenceClass` only for functions on half-lines: not 4.2 or 5.1.
- Roadmaps on main and the open roadmap pull requests (`roadmaps grep -i --fixed`, main a69dec2 and 413 open heads, which include the 54 of `scratch/open-pull-requests.md`): "sorting inequality", "isotone valuation", "val-preserving", "dense sublattice", "SupConvergenceClass", "rank pseudometric": no match. "closed sublattice": only inside routes of ContinuousRankLatticesAndFiltrationsPartII §§9.3 and 10.2 (named in Scope) and lattice words in EntropyProfilesAndGaussianModelsPartII. "positive valuation", "metric lattice", "outer part": valuations of fields, "isometric/geometric lattice", and unrelated analytic outer parts. "valuation metric": the base's Loc10 comparison.
- Board packages: DimensionModulesAndDefinableSubspacesPartII's triage brief names this roadmap's 2.1, 2.2(a), (f), (h) and 3.1 as lattice theory it may use. Section numbers here are unchanged, so such citations stay valid. No other package states these objects.
- The one overlap, val-preserving maps in ContinuousRankLatticesAndFiltrations §3.4 and ContinuousRankLatticesAndFiltrationsPartII §8.2, is settled in Scope (this roadmap, earlier in the merge order than Part II, owns the class; the base mentions the maps as one case without naming the class).
- Ownership against open pull requests: checked, as above. No declaration of `Suggested.lean` has the fully qualified name of a declaration in a readable roadmap (namespace `TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII`; the three restated definitions follow the Part II practice). No declaration name is one of LSABC26's (IsSortingLattice, MetricLattice, CompleteMetricLattice, MetricLatticeHom, outerPart, val_outerPart_le, …).

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 4.1, 5.3, 6.1, 6.2, 7.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes (head of its pull request) | yes | conditions (i)–(iv), bounded with val(⊥) = 0 |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (c): rd complete for a real-valued lattice |
| 4.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b): directed join with val = supremum |
| 5.3, 7.1, Conventions | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (d): complete-lattice structure with the given order and bounds; (e) intervals |
| Checks only | ContinuousRankLatticesAndFiltrations §1.4 | yes | yes | (b): measure algebra |
| Scope | ContinuousRankLatticesAndFiltrations §3.4 | yes | yes | first case = val-preserving maps (C01) |
| Scope | ContinuousRankLatticesAndFiltrationsPartII §§8.2, 10.2 | yes | yes | not a supplier; no *Needs:* edge |

## Adversarial pass

Every Lean statement written here, and every README statement changed. Values computed by hand.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| `SatisfiesSortingInequality` (1.1) | ℝ, (x, x′, y, y′) = (0, 2, 1, 1); p = 1 and 1/2; p = 0 | p = 1: left abs(0 − 1) + abs(1 − 2) = 2, right 2 + 0 = 2; p = 1/2: left 2 > 2^(1/2) ≈ 1.414 = right; p = 0: `Real.rpow_zero` makes both sides 2 | pairs (x, x′), (y, y′) as in the README; 0^0 = 1 matches the Check "both sides equal 2" | none |
| `SatisfiesSortingInequality.completeSpace` (1.2) | atom lattice M of the 1.2 Check at p = 1 and p = 0; ℚ ∩ [0, 1]; empty and one-point X | M, p = 1: left 1 + 1 = 2, right 0 + abs(1/n − 1/m) < 1, so `h` fails; M, p = 0: every term 1, 2 ≤ 2 holds, monotone sequences converge, M not complete, so `hp` is needed; ℚ: `hmono` fails at 1/√2 | hypotheses all needed; no counterexample | none |
| `IsIsotoneValuation` (2.1) | pentagon 0, 1, 1, 1, 2; chain 0 < 1 with values 1, 0; truncated rank min(dim, 1) on subspaces of K² | pentagon (a, b): 2 + 0 = 1 + 1, monotone; chain: (V1) holds, monotone fails; truncated rank at (ℓ₁, ℓ₂): 1 + 0 ≠ 1 + 1, submodular only | equality, not ≤, is required: excludes the submodular model | none |
| `IsIsotoneValuation.exists_pseudoMetricSpace` (2.2(b)) | pentagon; chain with values 1, 0 | pentagon rd(a, c) = 1 − 1 = 0, a ≠ c (pseudometric, not metric); chain rd(0, 1) = 0 − 1 = −1 < 0, so monotonicity is needed | holds | none |
| `IsIsotoneValuation.satisfiesSortingInequality` (2.2(e)) | K², (x, x′, y, y′) = (ℓ₁, ℓ₂, ℓ₂, ℓ₁); [0, 1], (0.1, 0.3, 0.6, 0.9); pentagon | K²: left rd(0, 0) + rd(K², K²) = 0, right 2 + 2 = 4; [0, 1]: left 0.2 + 0.3 = 0.5 = right; pentagon: derivation via 2.1(h) uses (V1), (V2) only | holds, sharp | none |
| `IsPositiveValuation` (3.1) | chain 0 < 1 < 2 < 3 with 0, 1/2, 2, 3; pentagon | chain: (V1) automatic, strictly increasing; pentagon: (V1) at (a, b) and (c, b) forces val(a) = val(c) with a < c | definition separates | none |
| `strictMono_iff_exists_metricSpace` (3.1) | 𝔽₂² with dim; chain values 1, 0; constant val on 0 < 1; pentagon | 𝔽₂²: both true (lines at distance 2); chain: rd = −1, both false; constant: rd(0, 1) = 0 with 0 ≠ 1, both false; pentagon: rd(a, c) = 0, both false | iff holds in both directions | none |
| `IsPositiveValuation.isModularLattice` (3.2) | pentagon; 𝔽₂²; subgroups of ℤ with Σ_p 2^(−p)·2^(−v_p(n)) | pentagon has no positive valuation and (a ⊔ b) ⊓ c = c ≠ a = a ⊔ (b ⊓ c); 𝔽₂² modular; ℤ: per prime 2^(−min) + 2^(−max) = 2^(−v_p(n)) + 2^(−v_p(m)) | consistent | none |
| `IsIsotoneValuation.exists_isPositiveValuation_separationQuotient` (3.3) | pentagon; constant val k; quotient by equal values on K² | pentagon: classes {0}, {a, c}, {b}, {1}, v̄ = 0, 1, 1, 2, (V1) 2 + 0 = 1 + 1, dist([a], [b]) = rd(a, b) = 2; constant: one point, v̄ = k; equal values: ℓ₁ ⊓ ℓ₁ = ℓ₁ but ℓ₁ ⊓ ℓ₂ = 0, not a congruence | holds; the rd-quotient is the right one; `[TopologicalLattice L]` holds by 2.2(e), 1.1(b) | none |
| `IsPositiveValuation.isRealValuedLattice_iff_completeSpace` (4.1) | [0, 1]; ℚ ∩ [0, 1]; subgroups of ℤ; ℕ with val n; empty L | [0, 1]: both true; ℚ: (iii) fails at 1/√2, not complete; ℤ: rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4 Cauchy, limit of val Σ_(p odd) 2^(−p) > 0 = val(0), (iv) fails, not complete; ℕ: distances ≥ 1, complete, bounded monotone sequences stationary; empty: both true | iff holds | none |
| `IsPositiveValuation.exists_isLUB_tendsto_of_monotone` (4.2(a)) | measure algebra, [0, t] for t < 1/2; ℕ with val n; ℤ with val n and ι empty | [0, t]: distance to [0, 1/2] is 1/2 − t → 0; ℕ, u = id: val unbounded, no upper bound, so `hb` is needed; ℤ, ι empty: IsLUB ∅ a asks for a least element of ℤ, none, so `[Nonempty ι]` is needed | holds | none |
| `IsContinuousRankLattice.isRealValuedLattice_of_isClosed` (5.3) | S = {ℓ₁} in 𝔽₂²; ℚ ∩ [0, 1] and (1/3, 2/3] in [0, 1]; S = ∅ | {ℓ₁}: sInf = sSup = ℓ₁ ∈ S, val − 1 = 0 on a point, real-valued; ℚ: not closed, (iii) fails; (1/3, 2/3]: sInf = 1/3 ∉ S; ∅: sInf ∅ = ⊤ ∉ ∅ | closedness and nonemptiness needed; normalisation needed (val(ℓ₁) = 1 ≠ 0) | none |
| `IsValPreserving` (6.1) | identity; 𝔽₂², lines ↦ ℓ₁; [0, 1] ↪ [0, 2] | lines ↦ ℓ₁: monotone, dims kept, ⊤ ↦ ⊤, but ℓ₂ ⊔ ℓ₃ ↦ 𝔽₂² ≠ ℓ₁; inclusion: f(⊤) = 1 ≠ 2 | class wider than lattice maps, as intended; `map_top` excludes the inclusion | none |
| `existsUnique_isValPreserving_extension` (6.2) | S = [0, 1) ⊂ [0, 1] into [0, 2]; S = {0, K²}; one-point L | [0, 1) → [0, 2]: val′(⊤) = 2 > 1, `htop` fails and no val-preserving map exists; {0, K²}: not dense, identity and lines ↦ ℓ₁ both extend; one point: val′(⊤) ≤ 0 forces L′ a point, unique f | hypotheses needed | none |
| `intervalOuterPart` (7.1) | finite L; Lebesgue example; U = ∅ | finite: P_e(U) = ⨆_(x∈U) g(x); Lebesgue: P_e(ℚ) = ⊥, not admissible (e(q − δ, q + δ) ≠ ⊥); ∅: every b admissible, sInf univ = ⊥ | meet, not "least admissible element"; `∀ᶠ δ in 𝓝[>] 0` = "some ε > 0, all 0 < δ < ε" | README wording of e |
| `IsContinuousRankLattice.intervalOuterPart_union` (7.1(d)) | finite L; Lebesgue, U = [0, 1/2], V = [1/2, 1]; singletons | finite: ⨆ over U ∪ V; Lebesgue: val 1/2 + 1/2 − 0 = 1, join ⊤; singletons: P_e({x}) = ⊥ each, P_e([0, 1]) = ⊤, so only finite unions | holds; no (M) or (S) needed, Summary changed to say so | Summary |
| `IsContinuousRankLattice.val_intervalOuterPart_le` (7.2) | Lebesgue, c = 1, U = [0, 1/2] and [2, 3]; s(t) = frac(1/t) family; e ≡ ⊤ with ℓ_k = 1; c = 0 with λ(U) = ∞ | [0, 1/2]: 1/2 ≤ 1/2; [2, 3]: 0 ≤ 1; frac family: P_e({x}) = ⊤, 1 ≤ 1·0 false, so `hmono` needed; e ≡ ⊤: 1 ≤ 1·0 false, so `hℓ0` needed; c = 0: ofReal 0 · ⊤ = 0 in ENNReal and P_e(U) = ⊥, 0 ≤ 0 | holds, all hypotheses used | none |
| Summary, metric lattices (changed) | pentagon; 𝔽₂² | pentagon: increasing val, rd pseudometric, sorting holds (2.2(e)), quotient Boolean with strictly increasing v̄; 𝔽₂²: metric, modular | agrees with 2.2, 3.1–3.3 | rewritten |
| Summary, outer parts (changed) | as 7.1(d), 7.2 | union law for any e; bound under (M), (S), ℓ_k > 0, ℓ_k → 0 | agrees with 7.1, 7.2 | rewritten |
| 5.1 Check (C02) | K² over any field | distances 1, 2, 1, 2 between distinct subspaces; {ℓ₁, ℓ₂} meet 0 ∉ set | holds for every K | applied |
| 1.1 Check (N02) | Boolean {⊥, a, b, ⊤}, d(b, ⊤) = ε ∈ (0, 1) | triangle: 1 ≤ 1 + ε, ε ≤ 2; (a) fails: 1 > 0 + ε | metric; Check holds | applied |

Context: the file has no `variable`s; every binder is in its declaration's own signature. `#check @name` for all 20 declarations in one scratch file (`set_option pp.funBinderTypes` there only) printed each type; each was compared with its README statement and matched (4.2 for increasing nets and 4.1's first equivalence, as documented). Nothing changed after the comparison.

## Elaboration

`lake env lean` on `Suggested.lean`, run from the content checkout, after `lake build TauCeti.Topology.Algebra.SeparationQuotient.Lattice` (its object file was missing): **12 warnings, each "declaration uses `sorry`"** (one per theorem), no other message. Header: `module`, then seven `public import`s (six Mathlib modules: Analysis/SpecialFunctions/Pow/Real, MeasureTheory/Measure/Haar/OfBasis, Order/ModularLattice, Order/Sublattice, Topology/MetricSpace/Basic, Topology/Order/Lattice; and the Tau Ceti module). `#min_imports` suggested Haar/OfBasis (home of `Real.measureSpace`) and the Tau Ceti module; the others were kept as the modules of the named carriers. No `set_option`, no sorry'd data, no `example`.

## Checks run

Dependency check (`gate --depcheck … --movable`):

```
depcheck: 52 roadmaps, 179 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line (the roadmap is at merge-order line 7, right after ContinuousRankLatticesAndFiltrations).

Section check (`gate --sections …`):

```
sections: 0 finding(s) against cb459746b390 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full gate on a scratch copy of README.md, Suggested.lean and metadata.toml: every count 0 (`readme-ids-missing=0`, `statement-hygiene=0`, `latex=0`, `tex=0`, `residue=0`, `imports=0`, `metadata=0`, `layer-ids=0`, `depcheck=0` …) except `git=1` ("not a git repository"), an artefact of the scratch copy.

Worker checks run locally: `depgraph.sign_problems` on the README (base and Part II read at their heads): `[]`; `additions.package_problems`: `[]`; `board.file_problems` on every deliverable: `[]`; `gates.manifest_text_problems` on the manifest: `[]`. `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere (it does not check Mathlib or Tau Ceti names on this host; those were checked at the pins by file and line).

## Sources

No new source. LSABC26 and Loc10 as in the design; locators unchanged. `needs-references.toml` not written.

## Suspicious text

None found in the brief's inputs, the base and Part II READMEs, or the source files.
