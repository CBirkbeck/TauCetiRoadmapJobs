# Repair round FIX-RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~1

Reviews: RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~1a (needs_changes, one finding F01, corrections C01–C03, notes N01–N02) and RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~1b (accepted, no finding, corrections C01–C04, notes N01–N02). Both reviews were read at head 2a17072. Overlapping items are settled once: ~1a/C01 = ~1b/C04 and ~1a/C02 = ~1b/C02.

## RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~1a/F01 (P2) — applied

**Verified.** The supplier's board package (branch `chris-x23/PKG-LatticeSystemsAtAPlaceAndIntegralStructures`, head fac1e1152, and 0b91d7a before it) has a companion file. It declares `CalculusData.IsLatticeSystemAtPlace`, `IsBallFamily`, `window`, `condCount`, `shiftDepth`, `IsDepthRay` and `IsLimitRayOf`. So "it has no companion definitions" was false in three places, and so was the reason given for leaving 10.2 unstated. After unfolding, our `windowOf`, `IsRayOf` and `IsLimitRayOf` equal the supplier's `window`, `IsDepthRay` and `IsLimitRayOf` at π^t = Φ(−t, 1) with the balls of one arity:
- π(−s) = Φ(ofAdd(−((−s : ℤ) : ℝ)), 1) = Φ(ofAdd s, 1);
- `IsDepthRay` is `IsRayOf` up to funext.

The reviewer's repair (ii), stating 10.2, was taken.

**Changed.**
- README Conventions (Formal statements): "which has no companion definitions … not restated as a predicate" → the supplier's companion definitions are named by section. Its predicate is restated, 10.2 is stated with it, and `depthBall`/`windowOf`/`IsRayOf`/`IsLimitRayOf` are said to equal the supplier's definitions once unfolded.
- 10.2 gets a Lean line naming the new declarations.
- The supplier contracts: "It has no companion definitions" → restates `CalculusData.IsLatticeSystemAtPlace`, and the four specialisations agree once unfolded.
- `Suggested.lean`:
  - the false sentences of the module docstring are replaced;
  - `CalculusData.IsLatticeSystemAtPlace` is restated; `diff` against the supplier's block shows the body identical;
  - new theorem `ConvexLogVolumeFunction.Realisation.isLatticeSystemAtPlace`;
  - the docstrings of `windowOf`, `IsRayOf` and `IsLimitRayOf` now name the supplier's definitions;
  - 10.2 is added to the headline list and to the README's Formal statements list.

**Ownership.** The supplier's scope hands the lattice system at a place of a convex log volume to this roadmap. The predicate stays the supplier's and is cited (1.1). No declaration takes a fully qualified name of another roadmap.

## RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~1a/N01 (note) — disputed

**Claim.** Restore `§` in the supplier citations of the Needs lines and Dependencies paragraphs.

**Evidence against.** The package's section gate reads the README against content main (a47988c). None of the cited suppliers is there: LogVolumesOfLabelledMatricesAndTheirModels, LatticeSystemsAtAPlaceAndIntegralStructures, DimensionModulesAndDefinableSubspaces and its Part II are board packages, and ContinuousRankLatticesAndFiltrationsPartIII is an open pull request. A signed citation of such a supplier is reported UNRESOLVED.

**Test.** On a scratch copy of the README, I signed only the two supplier items of the Needs line of 10.3 (`LatticeSystemsAtAPlaceAndIntegralStructures §2.2; DimensionModulesAndDefinableSubspaces §3.1`). The sections gate then printed `sections: 48 finding(s)`: UNRESOLVED lines such as `README.md:453: LatticeSystemsAtAPlaceAndIntegralStructures §2.1: no roadmap has that name`. The bare form gives `sections: 0 finding(s)`.

The bare `Name x.y` form (the name repeated before each id) keeps every supplier edge (depcheck 193 edges, 0 problems). The signs are restored once the suppliers reach main.

## Small corrections and notes applied (no section required; listed for the record)

- **~1a/C01 = ~1b/C04.** The 13.1 Check "Why (d) is read through the module of rays" becomes "*(d) is weaker than 12.2.*":
  - the meet of Rays(P) lies below the depthwise meet and the join above the depthwise join (supplier §4.1(c));
  - so 12.2 gives (d), and not conversely;
  - with the supplier's example, recomputed: in arity two of P(F, 𝒪), the rays of F·(1, 0) and F·(1, ϖ) have depthwise join 𝒪·(1, 0) + ϖ𝒪² at depth 1, of value −1 (length of 𝒪²/that is 1), while their ray join is the constant ray 𝒪², of value 0.
- **~1a/C02 = ~1b/C02.** Formal statements: the six definitions `Alphabet` … `Alphabet.pathSum` are now attributed to EntropyProfilesAndGaussianModels, restated through the base. `pathTransport` and `copyPath` are the base's own, writing out notions of EntropyProfilesAndGaussianModels. The base's contract bullet gains the same sentence (EntropyProfilesAndGaussianModels §§1.1, 2.1 and 4.2, as the Lean docstrings say).
- **~1a/C03.** Checked against LSABC26 at 6b1a33c: Convexity.lean has the title "Convex dimensions force inclusions.", and Steps.lean's docstring of `step` says it "plays the event". Three rewordings:
  - Layer 9 is now "Inclusions from convexity of values in a metric lattice", with its Lean section comment;
  - the headline bullet is "*Inclusions from convex values.*", and the matching line of the Lean module docstring is reworded too;
  - 11.1 is now "Inclusions along a segment in one frame", and the Summary sentence now reads "stands for the event … for the probability".
  - Ids and subjects are unchanged. The roadmap is not on main, so no old anchor is needed.
- **~1b/C01.** Standing data now locates each object in the base: the alphabet, 𝒢 and zero in its Conventions (from EntropyProfilesAndGaussianModels), splittings in its §1.3, coefficient paths and dilations in its §3.1, and S in its §3.4. Each was checked in the base README at its latest head, 89bcffce1.
- **~1b/C03.** Three missing needs, all verified:
  - 10.1's Needs line and Dependencies gain `DimensionModulesAndDefinableSubspaces 3.2` (boxes and powers in the value formula and route (a)), and the §3.2 contract now says "used in 10.1".
  - 12.1's Needs line and Dependencies gain `LogVolumesOfLabelledMatricesAndTheirModels 4.1`. Route (b) now cites t·(c·p) = (tc)·p, which is base §4.1(a), the action of the monoid of reals c ≥ 0. The §4.1 contract adds 12.1.
  - Layer 10's "Checks also use" sentence gains `LatticeSystemsAtAPlaceAndIntegralStructures 1.2`. A contract line for §1.2 and a Scope entry were added.
  - All three use the bare form (see N01).
- **~1a/N02.** Every "§x there" in a route now names its roadmap: 10.1 (three), 10.2(c), 10.3, 10.4 (two), 11.2 (two), 12.3 (two) and 13.3, 13.4 (one each). The Conventions' "(§2.1 there)" and "(§3.1 there)" are kept: the name stands in the same clause.
- **~1b/N01.** In the route of 10.2(a), "Φ(c, φ)U(x, β) = U(φ(x), β + c) with φ = 1" → "the clause of 10.1 on Φ at the symmetry 1: Φ(c, 1)U(x, β) = U(x, β + c)". φ now means only an integer depth in 10.2, matching the supplier's notation B_φ.
- **~1b/N02.** Lines over 100 characters in `Suggested.lean` (the three named and two more that edits created) were wrapped. None remains.

## Checks run

**Elaboration.** `lake env lean packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/Suggested.lean` from the content checkout reports no error and 13 `declaration uses 'sorry'` warnings: the 12 theorems as before, plus `isLatticeSystemAtPlace`.

**Signatures.** A scratch copy of the file with `#check @…` lines was elaborated once. The type of `isLatticeSystemAtPlace` is `∀ {O} [CommRing O] {A} {τ} {f} (R : f.Realisation), R.C.IsLatticeSystemAtPlace (R.U (A.zeroLabel 0)) fun s ι [Fintype ι] X => R.Φ (Multiplicative.ofAdd (-↑s), 1) ι X`. The instance binder is kept and no section binder is lost. `Realisation.mk`, `windowOf`, `IsRayOf`, `IsLimitRayOf`, `depthBall`, `frame_inclusions_of_mem_segment` and `tendsto_vol_sub_vol_of_isWindowLimit` are unchanged apart from line breaks.

**Name agreement.** Every backticked name of this roadmap's own in the README is declared in `Suggested.lean`, and every declaration is named in the README (53 matches; the 24 other names are Mathlib's).

**Dependency check:**

    depcheck: 55 roadmaps, 193 edges, 0 problem(s)

The head before this round gave 192 edges. The new edge goes to EntropyProfilesAndGaussianModels, which the README now names for the six restated definitions. It is earlier in the merge order and a true supplier of the restated bodies.

**Sections check:**

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 10.2, `isLatticeSystemAtPlace` (A3) | s = s′ = 0; s = 1, s′ = −1 | π⁰ = Φ(ofAdd 0, 1) = Φ(1) = id by `map_one`; π¹π⁻¹ = Φ((ofAdd(−1), 1)·(ofAdd 1, 1)) = Φ(1) = π⁰ by `map_mul` | holds | new theorem |
| 10.2 (A4) and the wrong π | π¹o; π^s = Φ(s, 1) | π¹o = U(zero, −1) (`map_U`, c = −1), and zeroLabel(−1) ≤ zeroLabel 0 gives 1 ∈ hom; with Φ(1, 1): U(zero, 1) of value 1 > 0 = val o, so (P5) excludes 1 ∈ hom | holds; the wrong variant fails | none (README Checks already have it) |
| 10.2 (A5) | s = 2, ι = Fin 3; ι = ∅; s = 0 | box of three U(zero, −2): value formula with κ = ∅, v = 0, f([0 \| 1], q) = f(1, q) by (V1) both ways = −6 = −(2·3); ι = ∅: 0 = −(s·0); s = 0: val o^ι = 0, as 10.1(a) says | holds | none |
| 10.2 over the zero ring | O = 0 | no convex log volume (base §6.1(b)), so no realisation | vacuous, true | none |
| restated `IsLatticeSystemAtPlace` | supplier block at fac1e1152 | `diff`: identical | agrees | new restatement |
| `windowOf`, `IsRayOf`, `IsLimitRayOf` against the supplier's | π^t = Φ(−t, 1), B n = depthBall n | π(−s) = Φ(ofAdd s, 1) after the cast −(−s) = s; shiftDepth q X n = windowOf B q.1 n (X (q.1+n+q.2)); `IsDepthRay` is `IsRayOf` up to funext | equal once unfolded | docstrings and README say "once unfolded", not "identical" |
| 13.1 Check on (d) | arity two of P(F, 𝒪) | depthwise join at depth 1 of value −1; ray join 𝒪², value 0; −1 ≤ 0, consistent with depthwise ⊔ ≤ ray ⊔ | holds, strict | Check rewritten |
| 12.1(b) route | c = 2, t = 3; c = 0 | 3·(2·(x, β)) = (6·x, 6β) (base §3.1(c), (cc′)·x = c·(c′·x)); c = 0: {t·0} = {0} ≠ ℝ≥0, and Λ(0) = o ≠ Λ(zero, −1) = balls | holds for c > 0, as stated | need added |
| 10.2(a) route | φ = 1 in `map_U` | p′.path = 1(p.path) = p.path, shift β + c | holds | re-lettered |
| Standing data locators | base README at 89bcffce1 | alphabet, 𝒢, zero in its Conventions; splitting §1.3; coefficient paths and dilations §3.1; S §3.4 | correct | rewritten |

## For the maintainer

- **New name others may cite:** `ConvexLogVolumeFunction.Realisation.isLatticeSystemAtPlace`, and the restated `CalculusData.IsLatticeSystemAtPlace`, both in this roadmap's namespace.
- **Renamed headings:** Layer 9 and 11.1 have new titles; ids and subjects are unchanged. No roadmap cites them by title, so no anchors are needed: the roadmap is not on main.
- **Supplier heads used:**
  - LatticeSystemsAtAPlaceAndIntegralStructures at fac1e1152. Its round-2 repair keeps §§1.1–4.3 as cited.
  - LogVolumesOfLabelledMatricesAndTheirModels at 89bcffce1. Its round-3 repair changes no section we cite, and the restated bodies are unchanged.
- **Ownership against open pull requests** was checked only through the reviews' searches and the overlap report (none). No new construction is owned here: 10.2 was already this roadmap's target.
- **Bare citation form:** the bare form departs from the house sign rule only while the suppliers are not on main.
- **Out of scope here:** the scope and licence questions in both reviews' "For the human reviewers" sections are for the humans and changed nothing.
