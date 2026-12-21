# PORT-MetricUltraproductsOfNormedRings

- Branch: `roadmap/metric-ultraproducts-of-normed-rings`, from `784cd2cc`.
- Head commit: `7fcc2379cd0d39e66a8c0f93635184768f4018e8`, the one commit on the branch,
  `MetricUltraproductsOfNormedRings: roadmap (README, Suggested.lean, metadata)`.
- Files: `TauCetiRoadmap/MetricUltraproductsOfNormedRings/README.md` (1735 lines), `Suggested.lean`
  (323 lines), `metadata.toml` (`topic = "math.FA"`, `core = true`: functional analysis, a core
  area, and the roadmap builds analysis). Nothing outside the folder is touched. The commit was not
  pushed.

## Build

`lake build TauCetiRoadmap.MetricUltraproductsOfNormedRings.Suggested`:

```
Build completed successfully (5296 jobs).
```

There are 12 warnings, all `declaration uses 'sorry'`: one for each of the 12 admitted theorems, at
`Suggested.lean` lines 89, 96, 161, 176, 214, 228, 245, 255, 266, 277, 293 and 305. There are 0
errors. The build ran on the committed `Suggested.lean`. The last amend changed one sentence of the
README Summary and nothing in the Lean file.

## Gate

```
gate MetricUltraproductsOfNormedRings: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
```

This was run at the head commit above, with `--base origin/main --supplier-gaps add`.

## Draft pull request body

The Tate conjecture for divisors on smooth projective schemes of dimension at most 2 over finite
fields, with the finiteness of Ш and the rank and leading-coefficient formula for abelian varieties
over global function fields, is stated by DivisorClassesOnSurfacesOverFiniteFields given the inputs
it names. It is reached through ResolutionInPositiveCharacteristic, which uses the metric
ultrapowers built here. The statements on zeros of elliptic L-functions, on rank and order of
vanishing and on Tate–Shafarevich groups are stated by
TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions,
RankAndOrderOfVanishingForRationalEllipticCurves and
TorsorPointsAndPairingIncrementsForTateShafarevichClasses, again given the inputs they name. They
are reached through PressureLawsAndTaggedPackets, which uses the compactness of norm profiles proved
here. This roadmap is general mathematics in its own right. It builds what both routes use: the
reduced product `∏_F E_i = ℓ∞(E)/N_F` of seminormed groups, rings, modules and algebras along an
arbitrary proper filter, normed by `limsup_F ‖x_i‖`, and its case along an ultrafilter, the metric
ultraproduct.

The layers:
1. The construction: the norm formula, representatives and change of filter, completeness for
   complete factors, maps induced by uniform families, and the comparison with `ℓ∞/c₀`.
2. Rings, modules, algebras, operator norms and the diagonal. It also covers the norm properties
   that pass along every filter (ultrametric, power-multiplicative, C*-identity) and the units of a
   reduced product of complete normed rings.
3. Ultraproducts: closed norm conditions, inner products, normed division rings and fields with
   their characteristic, countably complete ultrafilters, the algebraic ultraproduct, and the link
   to pointed ultralimits.
4. Compactness of the sets of norm profiles of classes of normed algebras closed under
   ultraproducts.
5. Countably incomplete filters: a diagonal choice, countable saturation for norm conditions, and
   spherical completeness of every reduced product.
6. Ultraproducts of normed fields:
   - algebraic closedness and value groups;
   - every valued field embeds isometrically in a spherically complete algebraically closed field
     with value group `ℝ_{>0}`;
   - polynomial norms at finite tuples of an ultrapower;
   - finite p-bases of bounded distortion pass to the ultraproduct.

`Suggested.lean` states the headline results against the pinned Mathlib and Tau Ceti as 12
theorems with `sorry`. The definitions they need are the null subgroup and null ideal (closed, so
the quotients are normed), a ring structure on `lp B ∞`, and the words of the profile layer. The
build completes with the 12 expected `sorry` warnings and no other warning.

The one dependency still in a pull request is LengthSpacesAndPointedLimitsDictionary (ultralimits
of pointed pseudometric spaces, §1.7, which the Conventions and §§3.7 and 5.5 need). The merge order
lists this roadmap directly after it.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

## Dependencies still in pull requests

- LengthSpacesAndPointedLimitsDictionary. It is cited in the Conventions and in the *Needs:* lines
  of §§3.7 and 5.5, and is read at the head of its open pull request. It is at merge-order line
  507; this roadmap is at 508.
- Roadmaps cited only in Scope and ownership, which are not dependencies:
  - ContinuousRankLatticesAndFiltrations;
  - ContinuousRankLatticesAndFiltrationsPartII (merge-order line 522, after this roadmap; depcheck
    does not count scope citations);
  - RationalTwoTorsionTwoConverse (not in the merge order).
- Consumers named in the Summary and Downstream consumers are not dependencies. Their state:
  - PressureLawsAndTaggedPackets: open pull request.
  - ResolutionInPositiveCharacteristic: merge-order line 461.
  - The three elliptic-curve roadmaps: open pull requests under their earlier names (see
    Unresolved).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean rules:
- no `set_option`;
- no sorry'd data;
- `theorem` throughout;
- one proved `example`, by `rfl`;
- the remaining sections specified in the README only, as its docstring says.

The only change to the Lean file adds two direct imports for names it uses that came in only
transitively:
- `TauCeti.FieldTheory.Frobenius.PIndependent`, for `TauCeti.pMonomial`;
- `TauCeti.RingTheory.TwoSidedIdeal.Quotient`, for `TwoSidedIdeal.Quotient.mk` and `.ring`.

## Supplier replacements and duplication removals

- **Removals: none.** The duplication sweep (`roadmaps grep`) covered:
  - metric ultraproduct and ultrapower; reduced product; `ℓ∞/c₀`;
  - centre-nested, norm profile and countable saturation;
  - spherically complete with algebraically closed; value group `ℝ_{>0}`;
  - p-basis distortion; spherical completion and maximally complete;
  - ultraproduct and ultrapower in general.

  Neither main nor the open heads has another owner of reduced or metric ultraproducts of
  seminormed groups. The hits checked are listed in the Overlap check of the ownership notes.
- **One overlap recorded, not removed.** RationalTwoTorsionTwoConverse §2.6, "The outer discrete
  valuation ring" (open pull request, at head `b0ef9fd`), builds the ultraproduct of discrete
  valuation rings modulo the families whose valuations tend to infinity, and states that it is a
  discrete valuation ring. That ring is this roadmap's metric ultraproduct of the `O_j` normed by
  `c^(v_j)` (§§1.2, 3.1). This roadmap owns the general construction; the DVR statement is specific
  to that roadmap and stays there. Scope and ownership now has a sentence saying so.
- **Library names corrected**, both checked by `#check` at the pin. These two names had been
  rewritten with a `Filter.` prefix in the package; the filed text has the correct `limsup_max`.
  - `Filter.limsup_max` → `limsup_max`, a root-namespace lemma in
    `Mathlib/Order/LiminfLimsup.lean`. Changed in §1.5 (twice), §2.5 (twice) and the supplier
    contracts.
  - `Filter.countable_iInter_mem` → `countable_iInter_mem`, a root-namespace lemma in
    `Mathlib/Order/Filter/CountableInter.lean`. Changed in §3.5 (twice) and the supplier contracts.
- **Supplier additions: none** (`additions.json` is empty), and there are no gaps.

## Unresolved

- **Consumer names.** The filed text names ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and
  TateShafarevichFiniteness. The board renamed these packages to
  TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions,
  RankAndOrderOfVanishingForRationalEllipticCurves and
  TorsorPointsAndPairingIncrementsForTateShafarevichClasses: the Summaries are the same, the
  old-name package folders hold only `reports`, and the merge order lists the new names (lines 290,
  228 and 170). The README uses the new names. The open pull requests that add these roadmaps still
  add folders under the old names. If they merge under the old names, the three names in this
  Summary need to follow them.
- **Consumer citations.** Neither consumer (ResolutionInPositiveCharacteristic,
  PressureLawsAndTaggedPackets) cites this roadmap yet. The ResolutionInPositiveCharacteristic parts
  named in Downstream consumers (PartIV, PartVI, PartVII) are board targets, not yet roadmaps.
- **Summary length.** The overview (Summary paragraph to the end of the neighbours paragraph) is 538
  words. The four headline bullets are already compact, and I did not cut further.
- **RationalTwoTorsionTwoConverse.** It is cited in Scope only, and is in an open pull request not in
  the merge order. If that pull request closes, drop the sentence.
- **BBHU08** is uncertified, as the accepted review recorded: paywalled, with its statement numbers
  cited as filed.

## Filed text

The filed text (board issue #40681) has ten numbered sections and these unnumbered paragraphs:
Scope, Neighbours, What the statuses mean, Owned elsewhere, Notation and conventions, Not in this
roadmap, Why it matters and Known sources. The port changed none of the mathematics. The status
column gives the state of each part in the ported roadmap.

| filed | where in the roadmap | status |
|---|---|---|
| Scope | Summary; How to read the build; layer headings | carried; the filed Layers 1–4 (§§1–10) are Layers 1–6 here |
| Neighbours | Summary (last paragraph); Scope and ownership | carried; LengthSpacesAndPointedLimitsDictionary §1.7 cited, not restated |
| What the statuses mean | not carried as a paragraph | the README uses no status words; every section writes its route in full, which is what the filed T1 asserted |
| Owned elsewhere | Exact supplier contracts; *Needs:* lines | carried; `limsup_max` and `countable_iInter_mem` corrected to their root-namespace names |
| Notation and conventions | Conventions; §§2.2, 4.1 | same; scalars `k` a seminormed commutative ring with `‖1‖ ≤ 1` |
| §1 | §§1.1–1.4, 1.6, 3.1, 3.7 | reworded |
| §2 | §§2.1–2.3 | carried; (d) for every proper filter with `limsup`, the filed case being `F = U` with §3.1 |
| §3 | §§1.6, 2.4, 3.1, 3.5, 3.6, 3.7 | carried; the measurable-cardinal sentence cited: MeasurableCardinalsAndUltrapowers §1.1 |
| §4 | §§2.5, 2.6, 3.1–3.4, 6.2(e) | carried; (c) along every proper filter |
| §5 | §§4.1–4.4 | carried; constants `c` written as `c·1` |
| §6 | Conventions, §5.1 | (a) cited: LengthSpacesAndPointedLimitsDictionary §1.7; (b) same |
| §7 | §5.3 | carried, for filters and uniform families |
| §8 | §§1.4, 5.2, 5.4, 5.5 | carried; (ii), (iii) cited: Tau Ceti `SphericallyCompleteSpace` |
| §9 | §§6.1–6.3 | carried; the embedding extended to trivially valued fields |
| §10 | §§6.4, 6.5 | carried; §6.5(c) is an addition |
| Not in this roadmap | Scope and ownership | carried |
| Why it matters | Summary; Downstream consumers | carried; the three elliptic-curve consumers under their board names (see Unresolved) |
| Known sources | References; source lines of each section | carried; two page-only citations of BBHU08 left out with the reason the review accepted |

## Beyond the filed text

From the package (accepted by review):
- §2(d) and §4(c) stated along every proper filter;
- §6.3(b): the embedding extended to trivially valued fields;
- §6.5(c): generator bounds for the p-basis transfer;
- the Checks of each section.

Added by this port:
- the Summary now opens with the end goals and the chain to them;
- the RationalTwoTorsionTwoConverse §2.6 sentence in Scope and ownership;
- in Downstream consumers, "the class of §5.4" was made precise as "the centre-nested completeness
  for decreasing radii of §5.4". The package's target text says PartIV follows condition (i′),
  which is this condition;
- the two Mathlib name corrections;
- the two direct imports in `Suggested.lean`;
- the blank line in the §2.3 Checks list removed (review note N02);
- review note N01 was already met: §1.1 names `isClosed_nullAddSubgroup` and §2.1 names
  `isClosed_nullIdeal`.

## Doubts about the filed text

None. Both library names the port corrected are spelled correctly in the filed text; the package
had introduced the prefix. The GLG22 source issues the review recorded concern the printed source,
not the filed text.

## depcheck

```
depcheck: 67 roadmaps, 246 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

## sections check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve`:
- cross-roadmap citations found nowhere: none;
- Lean names found nowhere: none;
- the tool did not check Lean names outside `TauCetiRoadmap` (no pinned Lake packages on this
  host). Those were checked by the `#check` build below.

## Adversarial pass

| target | instance | computed value | verdict |
|---|---|---|---|
| `norm_mk_nullAddSubgroup` | `F = ⊥` | every family tends to `0` along `⊥`, so the quotient is `0` and its norm is `0`; the real `limsup` along `⊥` is `sInf ℝ = 0` | holds; both sides `0` |
| `isUnit_mk_nullIdeal_iff` | `F = ⊥`; the zero ring | both sides true: the quotient is the zero ring, and every eventual statement holds along `⊥`; the inverse in the zero ring is `0` | holds |
| `isUnit_mk_nullIdeal_iff`, inverse bound | `‖t‖ ≤ 1/2` in a complete normed ring with `‖1‖ ≤ 1` | `‖(1 − t)⁻¹‖ ≤ ‖1‖ − 1 + 2 ≤ 2`, so the local inverses are bounded by `C = 2‖b‖` | the bounded-inverse clause is reached |
| §2.6 Check | `ℝ[t]` with the sup norm on `[0, 1]`, constant family `1 − t/2`, cofinite filter | `‖(t/2)^n‖ = 2^(−n)`, partial sums `b_n` with `‖b_n‖ < 2`, no polynomial inverse at any index | completeness in (b) is needed |
| `exists_forall_limsup_le_zero` | `C < 0` with `d ≥ 1`; `F = ⊥` | a norm `≤ C/2 < 0` is impossible, so the hypothesis fails; along `⊥` the hypothesis forces `C ≥ 0` | holds; the form without `C ≥ 0` is still true |
| `exists_forall_dist_le_of_dist_le` | `F = ⊥` | the hypothesis at `n = m` gives `r n ≥ 0`; the space is one point | holds |
| §5.4 | ultrametric route with `s_n = min_(j≤n) r_j` | `d(c_n, c_m) ≤ max(d(c_k, c_n), d(c_k, c_m)) ≤ r_k = s_n` | the three conditions agree on ultrametric spaces |
| §5.5(b) | a countably complete `U` | a failing inclusion at `U`-most `i` gives `[y]` in ball `n+1` and, by attainment, outside ball `n` | the contradiction closes |
| `exists_isRoot_ultraproduct` | `p = 0` | `degree 0 = ⊥ ≠ 0`, so `p = 0` is admitted and every element is a root | holds |
| `ultraproduct_isField_sphericallyComplete` | algebraically closed, nontrivially valued `K_i` | `|c|^(1/n) → 1` for `|c| ≠ 1` gives a dense value group in each factor, and the ultraproduct takes every value in `ℝ_{>0}` | hypotheses as needed |
| §3.4 Checks | `ℚ_p` over the primes; `ℚ` with `|·|_p^(i+1)` along a nonprincipal `U` on `ℕ` | a bounded `|x_p| ∈ {0} ∪ p^ℤ` is `≤ 1/p` or `= 1` for `p` beyond the bound, so every nonzero class has norm `1`; `‖[p]‖ = lim_U p^(−(i+1)) = 0`, so the ultraproduct has characteristic `p` | nontriviality and characteristic `0` do not pass, as the section says |
| §3.7 | infinite-dimensional Hilbert `H` | the diagonal `Δ` is not onto | "onto only for proper spaces" is as stated |
| §4.1 Check | `𝔽₂[t]` with `‖f‖ = 2^(deg f)`, `φ(t^n) = t^(n²)` | `φ` is continuous (discrete topology); ratios `2^(n²−n)` are unbounded | continuity is not the condition, as the Check says |
| `exists_isPBasis_ultraproduct` | bounded distortion; `r = 0` | coefficients bounded through `c^(r(p−1))`; `r = 0` gives a perfect field with the empty p-basis | holds |
| §6.5 Check | `K = 𝔽_p(t, s)` with p-basis `(t, s)` | distortion `∞`; the generator bounds hold with `C = 2` | the finite `a` in (c) is needed |
| §6.2(d) Check | `ℚ` with `|·|_p^(1/(i+1))`, countably incomplete `U` on `ℕ` | value groups `p^(ℤ/(i+1))`; for real `a`, `m_i = ⌊a(i+1)⌋` gives `p^(m_i/(i+1)) → p^a`, so every `r > 0` is a value | one `ρ` is needed in (d) |

## `#check @name` comparison

Done. A temporary file (`public import Mathlib` and the eight Tau Ceti modules) ran `#check @`
on:
- the 19 declarations of this roadmap;
- 135 library names named in the README.

Every binder is carried in each declaration's own signature; the only section variable is `ι`. The
elaborated types match the README statements, and `nullAddSubgroup` resolves to this roadmap's
declaration inside the namespace.

Two library names failed: `Filter.limsup_max` and `Filter.countable_iInter_mem`. They are corrected
in the README as above. Nothing in the Lean changed as a result. The temporary file was removed, and
`Suggested.lean` was compared byte-for-byte with the package before the imports were added.

## Ownership notes

**This roadmap owns:**
- reduced products and metric ultraproducts of seminormed groups, rings, modules and algebras along
  an arbitrary filter or ultrafilter;
- the norm properties that pass to them;
- the compactness of norm profiles;
- what countable incompleteness adds (diagonal choice, countable saturation for norm conditions,
  spherical completeness);
- ultraproducts of normed fields (algebraic closedness, value groups, spherically complete
  extensions, p-bases).

**Owned elsewhere and cited:**
- LengthSpacesAndPointedLimitsDictionary §1.7: pointed ultralimits and their completeness.
- CStarClassification §5.1 and CStarAlgebras §5.4: C*-sequence algebras and `ℓ∞/c₀`.
- SaturationAndQuantifierElimination §0.4: first-order saturation.
- MeasurableCardinalsAndUltrapowers §1.1: countably complete ultrafilters.
- VonNeumannAlgebras Layer 12: tracial ultrapowers.
- ContinuousRankLatticesAndFiltrations and its PartII: ultraproducts of rank lattices and
  rescaled ultralimits.
- RationalTwoTorsionTwoConverse §2.6: the outer discrete valuation ring.
- Tau Ceti `lp.norm_mk_c0Ideal`: the cofinite case of §1.2 for normed rings, cited as a special
  case.

**Overlap check.** These hits of the sweep were read, and each is another object or a hypothesis
only:
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII §1.6 (rank lattices);
- LocallyCompactGroupsAndGleasonYamabe;
- LogicAndDefinabilityInNumberTheory (first-order);
- ModularRepresentationSemisimplification;
- RelativeFarguesFontainePartII §11.5 (Hahn fields);
- DiamondSixOperations;
- TropicalAndBerkovich;
- HabiroRings;
- VectorBundlesAndIsocrystalsPartII;
- PrismaticCohomologyPartIII;
- PadicDifferentialEquationsAndRigidCohomology: its route step "embed K into a spherically complete
  K′" is a possible later consumer of §6.3(b).

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.7, 5.5 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the head of its open pull request (`53b7c0e`) | yes | the ultralimit as the metric quotient; representatives bounded at every index; completeness; the forms of countable incompleteness; nonprincipal ultrafilters on countable sets; constant families onto for proper spaces, and only for them along a countably incomplete ultrafilter |
| Conventions, 6.5 | DerivedDeRhamCohomology §0.23 | yes, on main | yes | p-monomials form a `k^p`-basis; finite exactly when `[k : k^p]` is |
| 6.5 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main | yes | valuation p-bases of a valued field of characteristic `p` |
| 5.3 (Check) | CStarClassification §5.1 | yes, on main | yes | `A∞`, `Aω` and relative commutants |
| 3.6 (Check) | ArcTopologyAndDescent §3.6 | yes, on main | yes | the Check `v(b) > n·v(a)` on algebraic ultraproducts of valuation domains |
| 6.3 (Check) | DefectOfValuedFields §9.2 | yes, on main | yes | `ℂ_p` is algebraically closed |
| 6.3 (Check) | LocallyAnalyticDistributions §0.3 | yes, on main | yes | `ℂ_p` is not spherically complete |


Pull request: #7675 (roadmap/metric-ultraproducts-of-normed-rings at 7fcc237)
