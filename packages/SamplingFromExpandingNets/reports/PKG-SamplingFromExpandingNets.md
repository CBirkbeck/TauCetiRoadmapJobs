# Package report: SamplingFromExpandingNets

Deliverables: `packages/SamplingFromExpandingNets/README.md`, `Suggested.lean`, `metadata.toml`
(`topic = "math.CO"`, `core = true`: what it builds is expanding permutation nets, their tower
construction and rank bounds, the area of ExpanderConstructions on main), `sources.toml` (unchanged:
its `cited_for` lists already equal the sections that name each key), `additions.json` and the
units `additions/sdfa-transform-abelian-group.md` / `.lean` and
`additions/sdfa-convolution-operator-coefficients.md` / `.lean`. `design/plan.json` is unchanged:
both of its `gaps` entries are realised as additions, and neither turned out to be stated already.

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| Supply: a fast clock, dim V ≼_d 1 and one port give, for every slim A, a site with a balanced map onto A | 3.18(e) | not statable at the pins |
| Synchrony: dim f_j(U) ≤ₐ_d the residue average over (a, b) ∈ [N]² of dim echo(a, b)(U) | 4.21 | not statable at the pins |
| The tile inequality: variance ≤ₐ_ω 12·avg price + 4,000,000·edge(move) | 3.16(d) | not statable at the pins |

What each lacks is the same: the universe of the HyperfiniteLengthCategories family (internal
types, the horizon, testable types and legal families; scales, G.R, residue averages and the
relations ≼_g, ≤ₐ_g; length categories with dim and hyperfinite products; flags; the distance and
midpoints of flags). I checked at the pins: Mathlib and Tau Ceti have no length category, no
hyperfinite universe, no testable types and no horizon (grep of both trees for `LengthCategor`,
`Hyperfinite`, `horizonN`, `internal type`: 0 files; the Tau Ceti hits for "testable" and
"hyperfinite" are adic spaces, number-field units and subfactors). Mathlib's `Hyperreal`
(`Mathlib/Analysis/Real/Hyperreal.lean`) is the ultrapower of ℝ and carries none of this.
`Suggested.lean` therefore states nothing, names the three headlines and what they lack in its
docstring, and imports `Mathlib.Analysis.Real.Hyperreal` (a file with no import is refused by the
gate's no-import scan). The classical forms of Layer 4 are statable and are stated, with `sorry`,
as declarations of the two units for the `Suggested.lean` of SamplingAndDiscreteFourierAnalysis:
`dftEnd`, `dftEnd_dftEnd`, `opConv`, `mul_finrank_map_le_finrank_map_opConv`,
`finrank_map_opConv_le_sum` (all under `TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis`).

## Supplier additions

| slug | supplier, layer | id | title |
| --- | --- | --- | --- |
| sdfa-transform-abelian-group | SamplingAndDiscreteFourierAnalysis, Layer 1: the discrete Fourier transform on ZMod N | 1.3 | The transform with values in an abelian group |
| sdfa-convolution-operator-coefficients | SamplingAndDiscreteFourierAnalysis, Layer 2: circulant matrices | 2.5 | Rank bounds for convolutions with linear-map coefficients |

- Not stated already: Mathlib's `ZMod.dft` is over ℂ; `IsPrimitiveRoot.geom_sum_eq_zero` needs a
  domain and a primitive root (an endomorphism ring is neither); no roadmap on main or at the 508
  open heads states a transform with values in an abelian group or a convolution with linear-map
  coefficients (`roadmaps grep`: MinimalRealizationsOfLinearSystems and
  PositiveDefiniteSequencesAndToeplitzForms mention operator coefficients for other objects).
- SamplingAndDiscreteFourierAnalysis is on main under `TauCetiRoadmap/` (all its layers are done in
  Tau Ceti, but it is not under `Completed/`), so the units go to it.
- Ids: `additions.accepted_ids` gives `1.3` (first of 1.3–1.8) for Layer 1 and `2.5` for Layer 2; no
  roadmap cites `SamplingAndDiscreteFourierAnalysis §1.3` or `§2.5`; the one open pull request that
  touches the supplier (#6810) leaves its README and `Suggested.lean` as on main; main at 721f996
  has the same supplier files as the checkout at 580097c.
- Lean: the declarations are appended after the supplier's `end` of its namespace, so they carry
  full names and their own binders (the supplier's `variable {N} [NeZero N]` does not reach them).
  `additions.lean_addition_problems` on the composed file: `[]`; `lean_text_hits`: none new;
  `readme_identifiers_missing` on the composed supplier README and Lean: `[]`.
- `additions.package_problems(...)`: `[]`. `additions.apply_package(...)`: no problems; the units go
  in after `### 1.2` (before `### Examples`) and after `### 2.4`, and the composed `Suggested.lean`
  is the file I elaborated.
- The units cite no source; each derives its statement from the Mathlib declarations on its
  *Needs:* line and from 1.3 (for 2.5), with the derivation in its Route.

## Duplication removals and ownership

- **1.2(a), balanced maps of types.** LogVolumesOfLabelledMatricesAndTheirModels §1.1 (open pull
  request #7653, earlier in the merge order, line 571 against 617) defines balanced maps by the same
  bijection I ≅ J × K and proves their closure under bijections, projections, composites and
  products (its (a)). These are deleted from 1.2(a) and cited there, on 1.2's *Needs:* line, in the
  Layer 1 Dependencies, in Scope and ownership and in a new supplier subsection. 1.2(a) keeps what
  LogVolumesOfLabelledMatricesAndTheirModels does not state: the existence of a balanced map between
  finite types when |J| divides |I|, the internal forms (by transfer) and the averaging laws.
- **The two classical sections.** Their full statements, routes and Checks leave this README for the
  units (SamplingAndDiscreteFourierAnalysis §§1.3 and 2.5); the README's supplier subsection now
  describes what each states, and 4.19 and 4.20 cite them by id. The Mathlib lemmas only their
  routes use (cyclotomic polynomials, Lagrange, roots, rank–nullity) moved to the units' *Needs:*
  lines.
- **Checked and kept (another object or another setting):** gossip, lazy walks, consensus, powering
  and the graph products of MetricPoincareInequalities (finite state spaces and metric targets;
  compared, and its README names this roadmap as the one stating them for flags); the scalar products
  and iterations of ExpanderConstructions (compared); "deck" in ArithmeticTensorProductFormulaPartVI
  (a choice of mixers), PressureLawsAndTaggedPacketsPartV (a class of variables) and
  SimultaneousFeasibilityOfPricesPartIV; "clock" in SimultaneousFeasibilityOfPrices (a finite type
  of places) and PressureLawsAndTaggedPacketsPartIV (a map ℕ → ℝ); "beat" in
  ActivationOfProjectedProductsPartIV (a real number); ControlledPermutationNetworks (switching
  networks). Searches: `roadmaps grep` over main and the 508 open heads for expanding nets, gossip,
  lazy walks, balanced maps, synchrony, tile moves and towers, bit budgets, operator coefficients and
  cyclotomic endomorphisms; `grep` over the board's package READMEs and designs for the same.
  Ownership against open pull requests was checked this way.
- Notions moved down from later roadmaps: none.

## The citations of the board-only family

HyperfiniteLengthCategories and its Parts II, III, IV and VI are accepted board designs, in the
merge order (lines 525–531), neither on main nor in an open pull request. With the signs on the
*Needs:* lines and in the Dependencies, the section check gave 80 `UNRESOLVED … no roadmap has that
name`; with the bare form (`HyperfiniteLengthCategoriesPartII 4.12`, the full name before every id,
on *Needs:* lines and in Dependencies only; prose keeps `§`) it gives 0. The stated edges, read with
the content reader's own `citereader` (`statement_spans`, `read_citations`, `drop_ambiguous`), are 46
for the design's signed text and 46, the same pairs, for the bare text; after the other changes they
are 47 (the new LogVolumesOfLabelledMatricesAndTheirModels §1.1; SamplingAndDiscreteFourierAnalysis
"Layers 1 and 2" became §1.3 and §2.5). Every cited id of the family is a heading of its board design
and states what is used (checked again: HyperfiniteLengthCategories 2.5, 3.6, 3.7, 3.8, 4.9, 4.10;
Part II 1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13, 5.14; Part III 3.9, 3.12, 4.15, 4.16, 4.17, 5.18, 5.19;
Part IV 1.2, 1.4, 2.6, 3.8, 3.9, 3.10, 3.11; Part VI 3.10 (its (b)), 4.12 (its (d)), 4.13 (its (a),
(b))). MetricPoincareInequalities §§1.1, 1.3, 2.4–2.7, 3.8, 3.9, 4.11, 4.12 exist at its open head.
When the family reaches main or an open pull request, the signs go back.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | LogVolumesOfLabelledMatricesAndTheirModels §1.1 | yes, at #7653 | yes: the definition and its (a) (bijections, projections, composites, products) | the internal forms by transfer here |
| 4.19 (Comparison), Layer 4 Dependencies | SamplingAndDiscreteFourierAnalysis §1.3 | added by this package | yes: the transform with values in an abelian group | compared, not a route input |
| 4.20 (Comparison), Layer 4 Dependencies | SamplingAndDiscreteFourierAnalysis §2.5 | added by this package | yes: the two rank bounds, over a field and in finite length | compared, not a route input |

## Changes to the accepted design

- The review's note N01 applied: 3.18(c)'s last clause now names the testable decks of length
  h(k + 1) over the dice, as (d) does.
- 1.2(a) cites LogVolumesOfLabelledMatricesAndTheirModels §1.1 (above).
- 4.19, 4.20, Downstream consumers, Scope and ownership and the supplier contracts cite
  SamplingAndDiscreteFourierAnalysis §1.3 and §2.5 by id; the process phrases "the section the
  package adds" are gone.
- *Needs:* lines and the four Dependencies subsections carry the family's ids in the bare form; the
  Dependencies are one line per section.
- The Summary names LogVolumesOfLabelledMatricesAndTheirModels and says what
  SamplingAndDiscreteFourierAnalysis states.

## Adversarial pass (statements written or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2(a) existence of a balanced map | \|I\| = 6, \|J\| = 3; \|J\| = 0; \|I\| = 3, \|J\| = 2 | i ↦ i mod 3 has fibres 2, 2, 2 and I ≅ J × [2]; 0 ∣ \|I\| only for I empty, and the empty map is balanced; 2 ∤ 3 and no map [3] → [2] has equal fibres | true | none |
| 1.2(a) averaging law | the onto map [3] → [2] with fibres 2, 1 (Check) | avg along it 1/3, avg over [2] 1/2 | the law needs balance, as stated | none |
| 3.18(c) with testable decks | h = 0; the data of (e) | one deck of length 0, testable; decks of length h(k + 1) ≤ 5L(2^25 + 1) ≼ q⁶ over slim dice, testable by 1.2(c) | true; matches `silent` and `expands` of SAM/Climb.lean, both under the deck instance | the clause added |
| §1.3(i) | companion matrices of Φ_6, Φ_8, Φ_12 over ℤ, all a = 1, …, N − 1 | ζ^N = 1 and every Σ_(z<N) ζ^(za) is the zero matrix | true | none |
| §1.3(i), route | N = 6, a = 2: k = 2, d = 3, Ψ = 1 + X² + X⁴ | (X² − 1)Ψ = X⁶ − 1; Ψ = Φ_3·Φ_6; Σ = 2·Ψ(ζ) | true | Mathlib lemma `Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd` named |
| §1.3(ii) inversion | N = 2, ζ = −1 on ℤ; N = 1 | transform (x₀ + x₁, x₀ − x₁), square = 2; N = 1: identity = 1·x | true | none |
| §1.3(ii) injectivity iff | A = ℤ/2, ζ = 1, constant 1 | transform (1 + 1, 1 + 1) = 0, and 2·1 = 0 | true both ways (ℤ: torsion-free, injective) | none |
| §1.3(ii) bijectivity iff | A = ℤ, N = 2 | image {(m, n) : m ≡ n mod 2}, not onto; 2 not onto on ℤ | true | none |
| §1.3, ζ^(N/2) = −1 alone | N = 6, ζ = −1 on ℤ | Φ_6(−1) = 3, Σ_(z<6) ζ^(2z) = 6 | hypothesis Φ_N(ζ) = 0 needed (Check) | none |
| §1.3(iii) | Γ = ℤ/2 × ℤ/2, N = 2, χ the first projection | image order d = 2, fibres of size 2, Σ = 2·(1 + ζ) = 2·Ψ(ζ) = 0 | true | route sentence made explicit ("a multiple of Ψ(ζ) with k = N/d") |
| §1.3(iv) | ζ = exp(−2πi/N) on ℂ | dftEnd ζ x k = Σ_j exp(−2πijk/N) x j = `ZMod.dft x k`; dftEnd ζ⁻¹ = dftEnd ζ followed by z ↦ −z, so (ii) ⟺ `ZMod.dft_dft` | true | "is its inversion" → "is equivalent to its inversion" |
| §2.5(i) | 5,100 random cases over 𝔽₂, 𝔽₃, 𝔽₅, 𝔽₇ (dim X, Z ≤ 3, up to 3 maps, delays ≤ 3, T ≤ 3, every λ) | T·dim A(λ)(U) ≤ dim C(U^T) in all | true, 0 failures | none |
| §2.5(i) Checks | λ = 1 over 𝔽₅; s³ − s over 𝔽₃ (T = 2, N = 5) | rank 2 = 2·1; dim C = 2 while A(0) = A(1) = A(2) = 0 | true | none |
| §2.5(ii) | 800 cases with v = ζ·id (𝔽₅, N = 4; 𝔽₇, N = 3, 6; 𝔽₁₃, N = 4); 600 with v the companion of Φ_N mod p, f_i polynomials in v, u = v, U a v-orbit span | dim C(U^T) ≤ Σ_z dim R(z)(U) in all | true, 0 failures | none |
| §2.5(ii) Check, v^(N/2) = −1 alone | N = 6 over 𝔽₇, f = 1, −1 at delays 0, 2, T = 4 | dim C = 4, every R(z) = 0 | the cyclotomic hypothesis is needed | none |
| §2.5, cyclic times break (i) | 𝔽₅, f = 1, −1 at delays 0, 1, N = T = 2, λ = 0 | cyclic rank 1 < T·dim A(0) = 2 | true | none |
| §2.5(iii) | length additivity | `Module.length_eq_add_of_exact` at the pin; the change of basis to powers of s − λ is unitriangular over any commutative ring | true | Mathlib name added to the route |
| §2.5(iv) | A = 1 + s, T = 2, N = 3 points of 𝔽₅ | dim C = 2, least Σ_k dim A(λ_k) = 2 | true | none |
| `dftEnd`, `dftEnd_dftEnd` (Lean) | N = 1; exponent (z·t).val against z.val·t.val; ζ⁻¹ = ζ^(N − 1) | N = 1 forces ζ = 1, transform = identity; (z·t).val ≡ z.val·t.val mod N and ζ^N = 1, so equal powers; (ζ^(N−1))^(tz)·ζ^(zs) = ζ^(z(s − t)) | elaborates; matches the unit | none |
| `opConv` (Lean) | ι empty; r + δ i ≥ N | the map is 0 and both bounds read 0 ≤ 0; such terms are dropped, excluded by N ≥ T + δ i | real body (`LinearMap.pi`), no `sorry` | none |
| `mul_finrank_map_le_finrank_map_opConv` | c = 0 with δ i = 0 (0⁰ = 1); infinite-dimensional Z | Lean's `0 ^ 0 = 1`; without `FiniteDimensional` a finite left side could face finrank 0, so both instances are binders | true | none |
| `finrank_map_opConv_le_sum` | N = 0; Φ_N over K against over ℤ | `(N : K) ≠ 0` excludes N = 0; `aeval v (cyclotomic N K)` is the image of the integer polynomial | true | none |
| Summary and `Suggested.lean` docstring headlines | each against 3.18(e), 4.21, 3.16(d) | hypotheses clause by clause: fast clock, dim V ≼_d 1, port sizes; small I, injective num ≼_q 1, u-stable U with dim U ≼_d 1; ω and families within [0, 1] | agree | none |

The `#check @name` scratch file (the composed supplier `Suggested.lean` with `#check` of the five new
declarations and of every Mathlib name the README and the units cite) elaborated; each elaborated
type agrees with its unit statement (binders `[NeZero N]`, `[FiniteDimensional K X]`,
`[FiniteDimensional K Z]`, `[Fintype ι]` explicit). Nothing changed after it.

## Elaboration

- `Suggested.lean` (`lake env lean`, from the content checkout): no output, exit 0; 0 `sorry`
  warnings (it states nothing), no other message.
- The supplier's `Suggested.lean` composed with both units: 20 warnings `declaration uses 'sorry'`
  (17 on main, 3 new), no other message.
- Gate scans, read-only: `readme_identifiers_missing` `[]`; `lean_text_hits` none; imports `[]`;
  no-imports `[]`; process residue, private paths, LaTeX, TeX residue, layer and target ids, long
  fences, pull-request numbers, `set_option`, sorry'd data and examples: none. No name of the
  never-cite list occurs in the README, the Lean file or the units.

## Dependency check and section check

    depcheck: 137 roadmaps, 678 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LogVolumesOfLabelledMatricesAndTheirModels (#7653 at 384ed7d)
    sections: 0 finding(s) against 580097cede68 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. `roadmaps resolve` lists only the board-only family (five leads)
and `SamplingAndDiscreteFourierAnalysis §2.5`, which this package adds.

The full gate, run on a scratch clone of the content checkout at 580097c with this folder added and
both units applied to SamplingAndDiscreteFourierAnalysis (`--supplier-gaps add`):

    gate SamplingFromExpandingNets: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

## What the README could not support

- No headline is statable in Lean at the pins (above).
- Its five foundational suppliers are board designs; their citations are in the bare form on
  *Needs:* lines and in Dependencies until they reach main or an open pull request.

## Sources and statements new with the collection

`## References` holds only the two texts of one collection (OAI26TSF, OAI26lib). No fact the
collection did not originate is cited to it alone: the classical inputs are cited to Mathlib
(`tendsto_pow_const_div_const_pow_of_one_lt`, `Fintype.equivOfCardEq`, `one_add_mul_le_pow`,
`ZMod.dft`, `ZMod.dft_dft`) or to roadmaps that carry their own sources (balanced maps of types,
Poincaré inequalities and CN spaces, expander products, the discrete Fourier transform). I take as
new with the collection: clocks and their orders of magnitude, beats, screens, readers, rigs,
lasers, plays, choirs and solving menus, ports and the sampling and synchrony properties, gossip
and gossip laws on families of flags with residue averages, marks, tree games, traces, casts and
runs on ranked graphs, consensus on flags, the tile move with the inequalities of 3.16, powering for
flags (3.17), the tower and the supply theorem, the transform of a beat with short convolutions in a
length category, and the synchrony theorem. The statuses as filed bear out in the cached library:
`Port.supply` at SAM/Supply.lean:90, `synchrony` at SAM/Sync.lean:146, `sampling` at
SAM/Sampling.lean:86 (OAI26lib extraction lines 94, 150, 90), with no `sorry` or `axiom` in those
files nor in SAM/Climb.lean and SAM/Zig.lean. No source was fetched; `needs-references.toml` is not
needed.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| notation paragraph ("Owned elsewhere; notation") | Conventions | reworded |
| §1 | 1.1 | same |
| §2 | 1.2 | (a): cited: LogVolumesOfLabelledMatricesAndTheirModels §1.1 for the definition of balanced maps of types and their closure under bijections, projections, composites and products (its (a), the same definition and laws; it states them for types, and 1.2(a) takes the internal forms by transfer); the existence for \|J\| dividing \|I\|, the internal forms and the averaging laws same. (b), (c) same |
| §3 | 1.3 | same |
| §4 | 1.4 | same |
| §5 | 1.5 | same |
| §6 | 1.6 | same |
| §7 | 1.7 | same; the filed "Route: Part II §19(b)" is the prose sentence after (c), no *Needs:* edge to a consumer |
| §8 | 2.8 | same |
| §9 | 2.9 | same |
| §10 | 2.10 | same |
| §11 | 2.11 | same (at any ω ∈ G.R, as the filed note on Layer 3 says) |
| §12 | 2.12 | same |
| §13 | 2.13 | same |
| §14 | 2.14 | same |
| §15 | 2.15 | same |
| §16 | 3.16 | same (the cloud net is written κ) |
| §17 | 3.17 | same |
| §18 | 3.18 | (d): corrected: REV-DESIGN-SamplingFromExpandingNets~2/F01; filed "… h ≼ L and every W_i (i ≤ h) is testable, then net_h expands on V at d", now "… h ≼ L, every W_i (i ≤ h) is testable and the decks of length h(k + 1) over the dice are testable, then …". (c): reworded, its last clause names the testable decks its average already presupposed by the standing convention on averages (review note N01). (a), (b), (e) same |
| §19 | 4.19 | same; its filed *Needs:* entries of SamplingAndDiscreteFourierAnalysis are comparisons (the filed "Known sources" says the routes are complete without them) |
| §19, the addition at SamplingAndDiscreteFourierAnalysis Layer 1 | SamplingAndDiscreteFourierAnalysis §1.3 (unit) | reworded: (i) for integers a (the Lean for a ∈ ZMod N nonzero, equivalent as ζ^N = 1); (ii), the finite abelian group form (iii), R-linearity and the identification with `ZMod.dft` (iv) and the N = 6 example (a Check) carried |
| §20 | 4.20 | same |
| §20, the addition at SamplingAndDiscreteFourierAnalysis Layer 2 | SamplingAndDiscreteFourierAnalysis §2.5 (unit) | reworded: (i)–(v) carried with every example of its Check; the filed counts of random trials are not restated, as in the accepted design (computations, not statements); my own trials above agree |
| §21 | 4.21 | same |
| "Why it matters for the library" | Summary (end goal and the chain to it) | reworded |
| "Known sources" | References; Locator lines | same works, cited by printed number and page and by file and declaration |

## Beyond the filed text

- The citation of LogVolumesOfLabelledMatricesAndTheirModels §1.1 (a supplier the filing does not
  name) in 1.2, with its supplier subsection.
- The five Lean declarations of the units, stating §1.3(i)–(ii) and §2.5(i)–(ii) for the supplier's
  `Suggested.lean`; a third Check of §1.3 (N = 1); the Mathlib names
  `Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd` and
  `Module.length_eq_add_of_exact` in the units' routes.
- `Suggested.lean` (its docstring naming the three headlines and what they lack) and
  `metadata.toml`.

## Doubts about the filed text

None. No plain slip corrected.
