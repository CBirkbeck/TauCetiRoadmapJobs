# FIX-PKG-SeveralComplexVariablesDictionary~2: repair of the package review

One review was settled: `REV-PKG-SeveralComplexVariablesDictionary`. It has two findings (F01, F02), seven small corrections (C01–C07) and one format note (N01). All small corrections and the format note are applied. C01 is applied in words only, because the § form it asks for is refused by the section check (see the C01 section). The files changed are:

- `packages/SeveralComplexVariablesDictionary/README.md`
- `packages/SeveralComplexVariablesDictionary/sources.toml`
- the three units under `packages/SeveralComplexVariablesDictionary/additions/`

`Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged.

## F01 (P2) — applied differently

The review is right, checked with an instance. Take `f = id_ℂ`, `F = O`, `q = 0`, `W = D(0, 2)` and `W' = D(0, 1)`. Restriction `O(W) → O(W')` misses `1/(z − 3/2)`, so it is not an isomorphism. Both spaces are infinite-dimensional over `ℂ`, while `R⁰f_*O = O` is coherent, so a ℂ-codimension statement cannot be what the base case needs.

Change in `additions/proper-direct-image-coherence.md`, *Route*. Old: Schwartz "applied over shrinking … neighbourhoods … gives the finite generation". New:
- the point case is spelled out as the proof of `cartanSerreFiniteness`;
- the text says why it fails over a base;
- the passage to a base is named as a relative finiteness theorem for complexes of Fréchet modules over `O(W)`, `W` a polydisc, which is part of this target and is not `schwartzFiniteness`;
- the known proofs are cited (SY25, the first paragraph after Theorem 0.1; GR84 Chapter 10), and the Shen–Yu route that avoids it is kept.

Two departures from the review's suggested wording:
- "`f⁻¹(W)` is not compact" became "need not be compact". When `X` is compact and maps to a point of `W`, `f⁻¹(W) = X` is compact.
- The review's description of GR84 Chapter 10's method was not copied. GR84 is uncertified and unread, so the unit says only what SY25 line 73 says: most proofs use nuclear spaces and the homological algebra of Fréchet complexes.

The unit's statement and *Needs:* line are unchanged.

## F02 (P2) — applied

The counterexample was rechecked:
- `E = c₀`, `E* = ℓ¹`, `v = (1, 1, …) ∈ ℓ^∞ ∖ c₀`.
- `f ↦ v ∘ Df` is a `ℂ`-linear derivation of `TauCeti.holomorphicStructureSheaf`, which is declared for any `NormedSpace ℂ E` (`Geometry/Manifold/Complex/StructureSheaf/Basic.lean`, line 81).
- On a linear `f = ℓ` it would force `v` to be the image of `V(x) ∈ c₀`.

Mathlib's own module docstring (`Geometry/Manifold/Submersion.lean`, lines 20–22) says that the equivalence of `IsSubmersion` with surjectivity of the differential holds for finite-dimensional manifolds. This confirms the third bullet needs finite dimension too.

Changes in `additions/holomorphic-vector-fields-submersions.md`:
- Old: "On a complex manifold `Y`, … modelled on `𝓘(ℂ, E)`". New: "On a finite-dimensional complex manifold `Y`, … with `E` a finite-dimensional complex normed space".
- "finite-dimensional" is added to all three "Prove" bullets.
- New Check: the `c₀` derivation, so the hypothesis is tested.

Pattern search:
- The README needs nothing: its Conventions 1 already fix `finrank ℂ E = n`.
- In the unit §C0.8, `Ṽ` is biholomorphic over the regular locus of a finite-dimensional space, so the question does not arise there.

## C01 — disputed (applied in words)

The § form was tested on a scratch copy of the README:
- With the four *Needs:* lines written as `ComplexComparisonPartII §C-1.6`, `§C0.8` and `§C1.10`, the section check gave 5 blocking findings, `UNRESOLVED: … ComplexComparisonPartII §C-1.6: not in the README` (lines 622, 650, 743), and the same for §C0.8 (1305) and §C1.10 (1306).
- A negative control with the made-up id `§C0.99` was refused in exactly the same way. The check reads the supplier on main without the package's units.

The review itself makes the change conditional ("Once the three units stand in the supplier"), and the worker makes the citations follow the units' ids at the port. So the lines keep the layer form but now name the single section: "ComplexComparisonPartII Layer C-1 (its section on holomorphic vector fields …)", "Layer C0 (its section on the resolution …)" and "Layer C1 (its section on Grauert's direct image theorem)".

The prose, the Dependencies paragraphs and the supplier contracts already cite §C-1.6, §C0.8 and §C1.10.

## Small corrections applied (no dispute)

- **C02.** The §4.6 Finiteness bullet now cites SY25 Theorem 0.1, with the two paragraphs after it, and GR84 Chapter 10. These are the locators the unit §C1.10 uses. The SY25 manifest locator was adjusted to match.
- **C03.** "PP16 Theorem 2.40 and the paragraph after it" became "… and the remark after Definition 2.41". This was changed in §4.6, in the unit §C0.8 and in the PP16 manifest locator (PP16 line 716). `design/plan.json` keeps the accepted wording, as the brief requires.
- **C04.** The unit §C-1.6 now cites Kus24 "Definition 2.1, the paragraph after Definition 2.2 and Definition 3.1" (Kus24 lines 166–189).
- **C05.** In the ComplexManifolds contract, §1.1 → §2.1 and 7.x → §§1.1, 1.2, 2.3, checked against the Needs lines at 175, 223, 624 and 674.
- **C06.** "third bullet" → "fourth bullet" in §3.5. The other bullet references (lines 404, 512, 761, 832, 840, 845) were checked and are right.
- **C07.** EntireCurvesAndGeneralType exists only as a board package (`target.md`, `reports/`, `sources.toml`; no README). The bullet is reworded like the others, as a roadmap that would compare.
- **N01.** "records the first bullet" → "records the pseudodistance laws of the first bullet". The Lean set states `δ x x = 0`, symmetry, the triangle inequality and disc contraction, not finiteness on components.

## Checks

- **Lean.** `lake env lean packages/SeveralComplexVariablesDictionary/Suggested.lean`, run from the content checkout, gave 7 warnings, all `declaration uses 'sorry'` (lines 112, 125, 135, 154, 177, 191, 205), and nothing else. The file is unchanged this round, and none of its declarations' README statements changed. The elaborated signatures supplied with the job show 0 lost binders, so no new `#check` comparison was needed.
- **Depcheck.** `depcheck: 118 roadmaps, 532 edges, 0 problem(s)`. This is the same count the review recorded; no UPWARD, CYCLE or moved line.
- **Section check.**
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610)
  sections: 0 finding(s) against b412228eab4d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Tool scans, read-only.** `additions.package_problems` gave `[]`. `gates.scan_process_residue` gave `[]` for the README and the three units, and `scan_private_paths` gave `[]`. `readme_identifiers_missing` gave `[]`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §C-1.6, bullet 1 (bijection) | `Y = ℂ`; `dim Y = 0`; `Y = c₀` | ℂ: `D(z) = g`, `f = f(p) + (z − p)h`, so `Df(p) = g(p)h(p) = g(p)f′(p)` and `D = g∂_z`. dim 0: derivations kill the locally constant functions, so both sides are `0`. c₀: `v = (1,1,…)` gives `v ∘ Df`, and `ℓ(V(x)) = v(ℓ)` for all `ℓ ∈ ℓ¹` forces `v ∈ c₀`, a contradiction | true for finite dimension, false on c₀ | finite dimension assumed; Check added |
| §C-1.6, bullet 2 | brackets on `ℂ`; projection `ℂ² → ℂ` | `[∂_z, z∂_z] = ∂_z`, `[z∂_z, z²∂_z] = z²∂_z`, `[∂_z, z²∂_z] = 2z∂_z`; the vertical fields are the kernel of `V ↦ V(z₂)`, which are the `f∂_{z₁}` | true | finite dimension assumed |
| §C-1.6, bullet 3 | `z ↦ z²` at `0`; projection `ℂ² → ℂ` | differential `0`, and the fibres have 2 points against 1 point at `0`; the complement is `ℂ^{2−1}`, of constant dimension, so Mathlib's single global complement exists | true for finite dimension | finite dimension assumed |
| §C1.10 route | `Y` a point; `f = id_ℂ`, `W = D(0,2)`, `W' = D(0,1)`; `X` compact over a point of `W` | the point case is `cartanSerreFiniteness`; `1/(z − 3/2) ∈ O(W′)` is not in the image of `O(W)`, so restriction is not an isomorphism; `f⁻¹(W) = X` is compact in the last case | the old route fails; the new one names the relative theorem | route rewritten |
| §C1.10 statement and Checks | `P¹ → pt`, `O(−2)`; `z ↦ z²` | `h¹(O(−2)) = h⁰(O) = 1` by Serre duality, `h⁰ = 0`; `f_*O = O·1 ⊕ O·z` | unchanged, true | none |
| §4.6 citation of SY25/GR84 | SY25 lines 66–80 | Theorem 0.1 states coherence of `R^p f_*F` for proper `f`; lines 69–74 list the earlier proofs, with GR84 Ch. 10; lines 75–80 give superconnections and Hironaka | locators agree | C02 |
| §4.6 / §C0.8 citation of PP16 | PP16 lines 696, 703, 716 | Theorem 2.40 is about algebraic varieties; Definition 2.41 at 703; the remark about germs at 716, after Definition 2.41 and the subspace remark | corrected locator | C03 |
| §C-1.6 citation of Kus24 | Kus24 lines 166–189 | Definition 2.1 is π-sprays; Definition 2.2 is convex ellipticity; the Oka property is at 180–187 | corrected | C04 |
| §3.5 bullet reference | `φ(z) = (z − a)/(1 − āz)`, `a = 1/2`, `z = 1` | `φ(1) = (1/2)/(1/2) = 1`, `|φ(e^{iθ})| = 1`; the homeomorphism statement is bullet 4 | corrected reference | C06 |
| §3.1 N01 | Lean set of `isGreatest_kobayashiPseudodist`; `ℂ`; a two-point 0-dimensional manifold | the set has 3 laws plus contraction and no finiteness clause; `d_ℂ ≡ 0`; `d = ∞` between the two points | wording corrected | N01 |

## Beyond the filed text

- A Check in the unit §C-1.6: the `c₀` derivation that is not a vector field.
- In the route of the unit §C1.10: the relative finiteness theorem for Fréchet complexes over `O(W)`, named as part of that target.

No new sources were added.

## Notes for the maintainer

- No Lean name changed, and no id changed. Other roadmaps cite nothing that this round altered.
- The review's "Questions for the author" (MilSVI Theorem 1.3 for the third Check of §3.3) is a question, not a finding, and was not acted on.
- Ownership against open pull requests needed no new check this round: no new construction was introduced.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Complete holomorphic vector field | §2.1 | same (only the wording of the *Needs:* citation changed) |
| Density property | §2.2 | same (only the wording of the *Needs:* citation changed) |
| Oka property of a holomorphic submersion | §2.6 | same (only the wording of the *Needs:* citation changed) |
| Kobayashi pseudodistance | §3.1 | same (wording of the remark on the Lean theorem) |
| Shilov boundary | §3.5 | same (Check's bullet reference) |
| Geometric genus of a normal surface singularity | §4.6 | same (citations added and corrected) |
| Builds on: ComplexComparisonPartII "new units Holomorphic submersion and Holomorphic vector field" | ComplexComparisonPartII §C-1.6 | carried. The filer named the unit without a statement; the unit now assumes finite-dimensional manifolds after F02 |
| Builds on: ComplexComparisonPartII C0–C1 | §4.6 via §§C0.8, C1.10 | carried; route of §C1.10 corrected after F01 |
