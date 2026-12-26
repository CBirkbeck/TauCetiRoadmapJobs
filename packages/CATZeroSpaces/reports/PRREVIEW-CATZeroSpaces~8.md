# Review of CATZeroSpaces (pull request #9380 at 0371f12)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 74 changed lines since `2db788d`. The added 1.4 (the averaged quadrilateral inequality for commuting permutations) and its two Lean declarations are true as stated: the route checks step by step, the three Checks compute as written, the Lean types say what the README says and elaborate, and exact random tests of (i)–(iii) found no counterexample. Accepted with no finding; four small corrections (the competing §1.4 of #8409, the unclassified fingerprint unit, and two on untouched text) and three format notes, none blocking. Nothing is left for the human reviewers.

## C01 — Pull request #8409 adds a different §1.4 to this roadmap, and clause (iv) here restates it over any ordered field

#8409 (ArithmeticTensorProductFormulaPartV) appends `### 1.4 The averaged quadrilateral inequality` at the same place: translations of a finite abelian group, real values, declared as `TauCetiRoadmap.CATZeroSpaces.averaged_quadrilateral_inequality`. The two heads conflict in both files. The second to merge renumbers its addition and its citations. The description's merge-order paragraph puts #8409 first. In that case this section becomes §1.5, and every citation of CATZeroSpaces §1.4 in ExtractionOfGaussianFlagsPartIII (its README lines 107, 116, 246, 504 and 558) has to follow it. Otherwise those lines would cite the translation statement, which says nothing about commuting permutations. After that rebase, clause (iv) here restates #8409's section over a general linearly ordered field. A clause in (iv) saying that it generalises that section would leave the roadmap with one statement of the result instead of two.

## C02 — The fingerprint unit `CATZeroSpaces.0` changes and is left unclassified

The content repository's tools read the title `# Roadmap: CAT(0) spaces` as defining the id `0`, so the unit `CATZeroSpaces.0` spans the whole README (lines 1–902), together with every `Suggested.lean` signature the README names. Adding 1.4 changes its own text and its signatures. The content repository's check, run on the merge of this head into `main`, reports this transition (`1f54d1009557 → e3123b950744`) as unclassified. The pull request has no record file under `goals/fingerprint-changes/`, so the goals workflow fails on it. The repair is `tauceti-roadmap fingerprints --pr 9380 --kinds FILE`. The kind would be `strengthened`, since the unit gains two required statements.

## C03 — Untouched text: 4.1 (README lines 511–512) says that Tau Ceti has no existence theorem for Chebyshev centres

At the pin, `TauCeti.exists_isFrechetBarycenter` gives a Fréchet barycentre for every exponent `1 ≤ p` in `ℝ≥0∞`, `p = ∞` included, for a probability measure on a proper space. `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter` (for a.e.-strongly measurable distance functions) turns the barycentre at `p = ∞` into a Chebyshev centre. Both are in `TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`. A true sentence would be: Tau Ceti gives existence of Chebyshev centres for probability measures on proper spaces, and no uniqueness. This is for a separate pull request.

## C04 — Untouched text: the Mathlib supplier contracts give two files for `cauchySeq_tendsto_of_complete` (README line 814)

At the pin the declaration is in `Mathlib/Topology/UniformSpace/Cauchy.lean`, and `Mathlib/Topology/MetricSpace/Cauchy.lean` does not contain the name. Dropping the second file would fix the entry. This is for a separate pull request.

## N01 — The two new declarations sit after `end TauCetiRoadmap.CATZeroSpaces` (`Suggested.lean` line 248), so they land in the root namespace

Their full names are `averaged_quadrilateral_of_commute` and `averaged_quadrilateral_prod_le_sum`; a `#check` of `TauCetiRoadmap.CATZeroSpaces.averaged_quadrilateral_of_commute` fails. To keep them in the roadmap's namespace, either write each name in full, as #8409's addition does, or put both declarations before the `end` line.

## N02 — Layer 1's Dependencies (line 265) and the Mathlib supplier contracts do not name what 1.4 needs

Within the layer, 1.4 needs 1.3. From Mathlib it needs `Equiv.sum_comp` (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`) and `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`). Adding a sentence to the Dependencies paragraph and an entry under `### From Mathlib` would record this.

## N03 — Untouched text: some Checks and references say how they were tested

"checked on 300 rational configurations" (lines 144–145), "checked exactly on the grid of sixteenths" (393), "checked for `n ≤ 30`" (396), "checked exactly on 300 rational families" (481), "checked for integers" (632), and "not consulted" (898–899, 901) record the drafting, not the mathematics. This is for a separate pull request.

## Previous findings

The previous report (of pull request #8408 at `79e6dc6`) had no finding. Its small corrections and format notes at this head:

- C01 (two §5.3 additions) and N01 (the second Check of 5.3): not applicable, because 5.3 belongs to #8408 and is not in this head.
- C02 (4.1 on Chebyshev centres): not repaired. The sentence "Tau Ceti has no existence or uniqueness theorem for Chebyshev centres" stands; written again as C03.
- C03, deferred as D01 (two files for `cauchySeq_tendsto_of_complete`): not repaired; written again as C04.
- N02 (drafting phrases): not repaired; written again as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4(i) `E(σ⁻¹) = E(σ)` | 300 random `D`, every power of a random permutation | reindexing `x = σ y` and symmetry give equal sums; exact equality in every instance | true | none |
| 1.4(ii), commuting `g, h` | one-point `S`: `E ≡ c`; 6778 commuting pairs (powers of one permutation), squared Euclidean, squared star-tree and `d² + c` | one point: `2c ≤ 4c`, as `c ≥ 0` from `w = x = y = z`; random: 0 failures | true | none |
| 1.4(ii), route | the four points `x, gx, ghx, hx` | diagonals give `E(gh)` and `E(hg⁻¹) = E(gh⁻¹)`; sides give `E(g), E(h), E(h), E(g)` after reindexing along `g` and `h` | correct | none |
| 1.4(ii) without commutation | `g = (0 1)`, `h = (1 2)` on `{0, 1, 2} ⊂ ℝ`, `D = d²` | `E(gh) + E(gh⁻¹) = 4 > 8/3 = 2E(g) + 2E(h)` | hypothesis needed | none |
| 1.4(iii), `k ≥ 1` | 200 random lists of coordinate flips of `{0,1}^m`, `m ≤ 3`, with repeats; `l = [h, h]` | 0 failures; `[h, h]`: `E(1) ≤ 2E(h)` is (ii) with `g = h` | true | none |
| 1.4(iii), `k = 0` | `D ≡ 1`; `D(x, x) = 0` | `E(1) = 1 > 0`; with zero diagonal `E(1) = 0`, the empty sum | hypothesis needed and sufficient | none |
| 1.4(iv), translations | `ℤ/8` on the unit circle; `(ℤ/2)²` on the unit square | `E(2) + E(0) = 2 ≤ 4E(1) ≈ 2.343`; `E(2) = 2 > 2E(1)`, so `x + x = 0` is needed; square: `2 = 1 + 1` | true | none |
| 1.4(v), `D = d²` in CAT(0) | `ℝ`; circle of length 4 at `0, 1, 2, 3` (not CAT(0)) | `ℝ`: the quadrilateral inequality is `(w − x + y − z)² ≥ 0`; circle: `8 ≤ 4` fails | CAT(0) needed | none |
| Check 1 | `g = (0 1)`, `h = (1 2)` | `gh: 0↦1↦2↦0`, `E(g) = E(h) = 2/3`, `E(gh) = 2` | as stated | none |
| Check 2 | corners of the unit square, coordinate flips | `E(g) = E(h) = 1`, `E(gh) = 2`; (ii) `4 = 4` | as stated | none |
| Check 3 | `D ≡ 1` | quadrilateral `2 ≤ 4`; `E(1) = 1` | as stated | none |
| `averaged_quadrilateral_of_commute` | `#check @`; one-tactic `simp`; empty `S` | type matches (ii) (`(g * h) x = g (h x)`); `simp` leaves the goal; empty `S`: `0 ≤ 0` | faithful, not padding | N01 (namespace) |
| `averaged_quadrilateral_prod_le_sum` | `#check @`; `simp`; `l = []` | `List.Pairwise Commute`, `h * h = 1`, the `k = 0` disjunction as in README; `simp` makes no progress; `l = []`: `0 ≤ 0` | faithful, not padding | N01 |
| Fingerprint unit `0` | the content repository's unit table at this head | key `0` at line 1, span 1–902, not structural (title `CAT(0)`) | unclassified | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | this roadmap, 1.3 | yes (`### 1.3`, on `main`) | yes: the quadrilateral inequality for every CAT(0) pseudometric space, from Reshetnyak's inequality | used for (v) only; no other roadmap cited |

- Changed passages: the statement of 1.4 (five clauses), its route, three Checks, its *Needs:* line, and two Lean declarations with docstrings. The added lines hold no hidden text, no HTML and no gap. Nothing changes outside the pull request's two folders, and `metadata.toml` (`math.MG`, `core = true`) is unchanged.
- Library declarations opened at the pin: `Equiv.sum_comp` (the additive form of `Equiv.prod_comp`, `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`), `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`), `cauchySeq_tendsto_of_complete`, `TauCeti.exists_isFrechetBarycenter` and `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter`. Neither pinned library has an averaged quadrilateral or Enflo-type inequality (searched by object).
- Cross-roadmap citations: 1.4 cites no other roadmap. The consumer's citations of CATZeroSpaces §1.4 (ExtractionOfGaussianFlagsPartIII, README lines 107, 116, 246, 504, 558) meet the section, with the renumbering caveat of C01. #8409's §1.4 was read at its head.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 169 roadmaps, 965 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 2db788d5db68 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings and nothing else. `#check @` of both new declarations was compared with the README, and no binder is lost.
- Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, CATZeroSpacesPartII, MetricPoincareInequalities, LatticeSystemsWithRealScalingAndPlaces, InjectiveMetricSpacesAndTightSpans, OperatorMonotoneFunctionsAndMatrixMeans, OptimalTransport and CoarseGeometryOfGroupsDictionary. The cube inequality of ContinuousRankLatticesAndFiltrationsPartII §5.1 (open) is 1.4(iii) for the coordinate flips of `{0,1}^q` with `D = d²`. The owner is CATZeroSpaces, which is on `main`, so the open roadmap would cite it. #8409's §1.4 is (iv) over `ℝ` (C01). Nothing else is shared.
- Downstream use: ExtractionOfGaussianFlagsPartIII 1.3(c), third claim, and 1.3(d), 5 clauses. Symmetric `D` → hypothesis of 1.4, there the flag distance (HyperfiniteLengthCategoriesPartVI §4.13). Quadrilateral inequality → hypothesis of 1.4, there `quadGap ≥ 0` (HyperfiniteLengthCategoriesPartVI §4.13(c)). Commuting involution → 1.4(iii). Iteration → the list form of 1.4(iii). Average → `Finset.expect`; the consumer averages residues over a testable type, which 1.4 does not cover and which the consumer's route proves directly, as its contracts say.
- Filed text: none found.

Source independence: changed passages only. 8 passages compared (statement, route, three Checks, *Needs:* line, two docstrings): none carries a source locator, and none shares wording with openai/math's `Current/Action.lean`, which states the involution case for flags with residue averages under other names. The change adds no locator and no layer, so the largest share and the comparison of contents stand as on `main`.

Research link: 1.4(iii) on the cube is Enflo type 2 with constant 1 for spaces with the quadrilateral inequality (ContinuousRankLatticesAndFiltrationsPartII §5.1), and openai/math proves its flag form (`cost_enflo`) on the way to the Tate–Shafarevich preprint the consumer cites (OAI26TSF, 2026). Layers 1, 3 and 4 are Sturm (2003), Sato (2009) and Bruhat–Tits (1972). This rests on the READMEs and on `Action.lean`.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published mathematics for the added 1.4: openai/math carries (i) and the involution case (iii) as `cost_inv` and `cost_enflo` (`Current/Action.lean` at 25d68c0, read); (ii) is their common general form, proved by the same averaging of 1.3's quadrilateral inequality (Sato, Arch. Math. 93, 2009). Field: mathematics. No cited author is CBirkbeck.

## Not verifiable

- The seeded sample's targets other than 1.4 lie in untouched text that the change does not affect, and 1.4 cites no source locator, so no locator was reopened this round.
- Enflo's cube inequality for spaces of roundness 2 (Ark. Mat. 8, 1969): the sources service found only a paywalled page. The README does not cite it.
- Sato's venue was not re-verified this round; the previous review verified it through Crossref.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
