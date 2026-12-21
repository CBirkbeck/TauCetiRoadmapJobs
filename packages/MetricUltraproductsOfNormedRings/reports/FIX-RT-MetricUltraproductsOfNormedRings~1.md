# FIX-RT-MetricUltraproductsOfNormedRings~1

Two red-team reviews of the package, `RT-MetricUltraproductsOfNormedRings~1a` and `~1b`, raise one
finding each (both P2). The two findings do not overlap, and both are right and applied. The
reviews also make nine small corrections (1a C01–C04, 1b C01–C05) and five format notes (1a
N01–N03, 1b N01–N02). All of them are applied, a few in a different form, as listed under "Small
corrections and format notes".

Only `README.md` and `Suggested.lean` changed, and the Lean changes are docstrings only.
`metadata.toml`, `sources.toml`, `additions.json` (still `{"additions": []}`) and `design/plan.json`
are unchanged. No Lean name changed.

## RT-MetricUltraproductsOfNormedRings~1a/F01 (P2) — applied

Conventions, "Countably incomplete filters". After "every principal ultrafilter is countably
complete", a new sentence: every ultrafilter on a countable set that is not principal is
countably incomplete (LengthSpacesAndPointedLimitsDictionary §1.7), with a one-line route. The §1.7
contract now lists this fact. The §5.3 Check "A new vector" now says why its `U` is countably
incomplete (`n = id`).

**Verification.** The finding is right. The filed §6(a) states the sentence and says that its route
is repeated here. The package stated it nowhere, and its own §5.3 Check relied on it silently. The
supplier states it: LengthSpacesAndPointedLimitsDictionary §1.7, paragraph "Countably incomplete
ultrafilters", at the head 53b7c0e of its open pull request ("A principal ultrafilter is not
countably incomplete; every other ultrafilter on a countable set is …").

**Route, checked at the pin.** Such an ultrafilter is finer than the cofinite filter, by Mathlib
`Ultrafilter.le_cofinite_or_eq_pure` (`Order/Filter/Ultrafilter/Basic.lean:65`). An injection
`n : I → ℕ` exists by `exists_injective_nat`. It tends to infinity along the cofinite filter, by
`Function.Injective.tendsto_cofinite` (`Order/Filter/Cofinite.lean:254`) and
`Nat.cofinite_eq_atTop`. Each name was elaborated with `#check`.

**Same pattern elsewhere.** No other Check applies a theorem that needs countable incompleteness to
"an ultrafilter on `ℕ` that is not principal". The Checks of §§1.1, 3.1–3.3, 3.5, 3.7, 4.3 and 6.4
use only the fact that such an ultrafilter contains the cofinite filter. The new §5.3 Check (1a C04)
uses the same justification as "A new vector". The remaining Checks name `Filter.hyperfilter ℕ`
(§§3.6, 6.3) or "a countably incomplete ultrafilter" (§§6.2, 6.5), and the Conventions witness both.

## RT-MetricUltraproductsOfNormedRings~1b/F01 (P2) — applied

§6.2(b): "the converse holds" → "the converse holds for every real `r > 0`". The route now adds that
the family built is bounded by `r + 1`, has a class (§1.3) of norm `lim_U ‖x_i‖ = r` (§3.1), and
that this class is nonzero because `r > 0`. New negative-control Check: `ℚ_p`,
`Filter.hyperfilter ℕ`, `r = 0`. §1.3 was added to the Needs line and to the Dependencies.

**Verification.** The finding is right. With `r = 0`, the hypothesis of the converse holds for
`K_i = ℚ_p` at every index, because `p^(−n) ∈ (−ε, ε)`. But `0` is never the norm of a nonzero
element. The filed §9(b) has "a real `r > 0`", so the repair restores the filed statement.

**Pattern.** The following were checked and are correct as they stand:
- §6.2(a) begins "If `r ∈ |K^×|`", which forces `r > 0`.
- §6.2(c) and §6.3(a) use (b) only at `r > 0`.
- §6.2(e) has `r > 0`.
- The §6.2 Checks use `r = p^(√2) > 0`.
- The §3.1 API on exact norms is stated for positive reals.
- `ultraproduct_isField_sphericallyComplete` has `0 < r`.

No Lean statement carries (b).

## Small corrections and format notes

- **1a C01, 1b C01 (end goal and consumers): applied.**
  - The Summary now opens with the filed end goals, in its own words. Through
    ResolutionInPositiveCharacteristic, it serves DivisorClassesOnSurfacesOverFiniteFields: the
    Tate conjecture for divisors in dimension at most 2 over finite fields, and Ш with the rank and
    leading-coefficient formula over global function fields. Through PressureLawsAndTaggedPackets,
    it serves the zeros, rank and Ш of TentSums…, RankAndOrderOfVanishing… and TorsorPoints…. These
    end goals are stated given named inputs, as filed.
  - "Downstream consumers" gains a line for planned parts of PressureLawsAndTaggedPackets, which are
    to use Layer 4.
  - On 1b's point about names: the three ResolutionInPositiveCharacteristic parts are open board
    targets. The README now says they are "named below as they are planned". ResolutionInPositiveCharacteristic
    itself is a board package with no README yet, so the sections it is to use cannot be checked
    against a head.
  - The added sentences would have taken the overview to 585 words. So the existing layer guide
    paragraph was moved, word for word, under `## How to read the build` directly after the
    overview, the place the brief gives a long guide. The overview is now 497 words.
- **1a C02, 1b N02 (Layer 4 not stated): applied.**
  - The module docstring of `Suggested.lean` no longer claims that every headline theorem is
    statable. It now says the compactness theorem of §4.3 is not stated, and names the missing
    carriers: the reduced product of a family of seminormed algebras over a seminormed ring of
    scalars, with its induced operators, and the words of Layer 4. Mathlib's `lp` takes
    `NormedAddCommGroup` factors (`Analysis/Normed/Lp/lpSpace.lean:378`).
  - The README's "Formal statements" convention says the same.
  - §6.4 stays under the docstring's "specified there only".
  - The p-basis transfer was not added to the overview's headline list, which is at its length
    limit. The layer guide names p-bases, and the convention lists §6.5(c), so the two lists match.
- **1a C03 (filed §1(c), last sentence): applied.** §1.3 gains a sentence: `∏_F E_i` is also the
  quotient of the families bounded on a member of `F` by those whose norms tend to `0` along `F`.
  The proof is `‖[x] − [y]‖ = limsup_F ‖x_i − y_i‖` (§1.2).
- **1a C04, 1b C02 (comparisons the filed Checks make): applied.**
  - §6.3 Check: `ℂ_p` is not spherically complete (LocallyAnalyticDistributions §0.3) and is
    algebraically closed (Mathlib, and DefectOfValuedFields §9.2, Checks). So (a) fails along
    principal ultrafilters, while the ultrapower along `Filter.hyperfilter ℕ` is spherically
    complete.
  - New §3.6 Check: the finite part properly coarsens the ultraproduct of the valuation rings of
    `ℂ_p`, which has rank above one (ArcTopologyAndDescent §3.6, Checks).
  - New §5.3 Check: relative commutants in the `A_ω` of CStarClassification §5.1, with parameters.
  - Each of these sections is listed "for a Check" on its Needs line, in the form SiegelModularForms
    uses on main.
- **1b C03 (FHS10 attribution): applied.** The docstring of `exists_forall_limsup_le_zero` now reads
  "for ultrafilters on `ℕ` that are not principal". FHS10, Proposition 4.11, p. 12 (FHS10 line 527)
  assumes a nonprincipal ultrafilter.
- **1b C05 (§5.4): applied.** A new bullet says that a pseudometric space that is centre-nested
  complete for decreasing radii is complete. The route: the balls `B̄(u_N, 2^(−N))` of a controlled
  sequence (Mathlib `Metric.complete_of_convergent_controlled_sequences`). The Needs line and the
  Dependencies were updated.
- **1a N01, 1b N01 (name shared with Mathlib): applied differently, in 1b's second form.**
  - §1.1 and the docstring of `nullAddSubgroup` now say that Mathlib's root namespace has a
    declaration of the same name for another object (`Analysis/Normed/Group/NullSubmodule.lean:26`).
  - Renaming was not chosen: it would change three declared names and the README's uses of them,
    for a clash the namespace already resolves. `#check @nullAddSubgroup` inside the namespace
    elaborates to this roadmap's declaration.
- **1a N02, 1b C04 (unlisted needs): applied, and the pattern repaired.** A mechanical scan
  compared every § reference in each section's text with its Needs line.
  - Added as needs: §1.3 to §§3.4, 3.6 and 6.2; §1.1 to §1.5 (its route cites it).
  - Added "for a Check": §1.6 to §§1.4 and 3.1; §2.5 to §§3.2, 3.3 and 6.1; §3.7 to §§5.3 and 6.4;
    §5.2 to §6.5; §2.4 (the diagonal used in Checks) to §§3.3 and 5.3.
  - The Dependencies of Layers 1, 3, 5 and 6 follow.
  - Two scan hits are not needs and were left alone: §2.4's forward pointer to §3.4, and §5.5's
    remark citing §1.4.
- **1a N03: applied.** `Filter.limsup_le_limsup` was added to the §1.1 Needs line and to the Mathlib
  contract.

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Conventions: nonprincipal on countable ⇒ countably incomplete | `I = ℕ`, `U` not principal; `I = ℤ`; `I` finite; `U = pure 3` | `U ≤ cofinite`, `n = id`, `{n ≥ m} = {i ≥ m}` cofinite, so in `U`; on `ℤ`, `n(k) = 2k` for `k ≥ 0` and `−2k − 1` for `k < 0` is injective; on a finite `I` every ultrafilter is principal (`Ultrafilter.eq_pure_of_finite`), so the claim is vacuous; for `pure 3`, `n(3)` is fixed and `{n ≥ n(3) + 1} ∉ U` | holds; the principal case stays excluded |
| §6.2(b), `r > 0` | `ℚ_p` with hyperfilter, `r = 0`; `r = 1`; `r = p^(1/2)`; `ℚ` with `\|·\|_p^(1/(i+1))`, `r = p^(√2)` | `r = 0`: hypothesis true, `0 ∉ \|K^×\|` (now excluded); `r = 1 ∈ p^ℤ`: both sides true; `r = p^(1/2)`: distance to `p^ℤ` is at least `p^(1/2) − 1 > 0`, so the hypothesis fails for small `ε`, consistent with (d); `r = p^(√2)`: hypothesis holds for large `i`, and the class has norm `p^(√2)` | holds |
| §6.2(b), route | the family `x_i ∈ P_m(i)` | `‖x_i‖ < r + 1` (case `m = 0`); `\|‖x_i‖ − r\| < 1/(m+1)` for `U`-most `i`, every `m`, so `lim_U ‖x_i‖ = r > 0` and `[x] ≠ 0` | holds |
| §1.3, quotient of families bounded on a member | cofinite on `ℕ`: `x = (i·[i ≤ 10])`, `y = 0`; `x = (1,0,1,0,…)`, `y = 0`; same `x` along `U ∋` odds | differences tend to `0`: same class (the class-`0` Check); `limsup = 1`: classes differ; along `U` the limit is `0`: same class, norm `0` as in the Conventions witness | holds |
| §3.6 Check | `R_i = ℂ_p`, `p = 2` and `p = 3`, `U` not principal | `\|1/p\| = p`: bounded, not `≤ 1`; `\|p^i\| = p^(−i) → 0`; `v(p^i) = i > n = n·v(p)` for `i > n`, a cofinite set | proper coarsening; `O*` of rank ≥ 2 |
| §5.3 Check (relative commutants) | `A = B = M_2(ℂ)`; `A = ℂ`; no norm condition | `M_2(ℂ)^U = M_2(ℂ)` (proper, §3.7); its relative commutant is `ℂ·1`, and `ξ = 1` solves everything with norm `1`; for `ℂ` the same; without `1 − ‖ξ‖ ≤ 0`, `ξ = 0` is a solution | consistent; the Check tests the norm condition |
| §5.3 Check, conditions as in §5.3 | `Φ_0 = 1 − ‖y‖`, `Φ_(l+1) = ‖y b_l − b_l y‖`, `C = 1` | uniform on `R`-balls with bounds `1 + R` and `2R‖b_l‖`, and Lipschitz constants `1` and `2‖b_l‖`; `Φ_0 ≤ ε` gives `‖ξ‖ ≥ 1 − ε`; the conclusion `‖ξ‖ ≤ 1` and `1 − ‖ξ‖ ≤ 0` gives `‖ξ‖ = 1` | holds |
| §6.3 Check | `ℂ_p`, principal `U`; hyperfilter | `ℂ_p^U = ℂ_p` (§1.6), not spherically complete, value group `p^ℚ`; along the hyperfilter, §5.5(a) and (a) give spherical completeness and `ℝ_{>0}` | consistent with (a) and §5.5 |
| §5.4, decreasing radii ⇒ complete | `ℚ`, truncations `q_n` of `√2`; `ℝ`; `ℝ²` with `\|a\|` | `\|q_n − q_m\| < 2^(−N)` for `n, m ≥ N`, with no rational common point (`ℚ` is incomplete, as the Check says); `√2` in `ℝ`; in `ℝ²` every `y` with first coordinate the limit works | holds in pseudometric spaces |
| Lean docstring and convention on §4.3 | Mathlib `lp`; `BoundedContinuousFunction` | `lp` asks `NormedAddCommGroup` (`lpSpace.lean:378`); `I →ᵇ A` takes seminormed `A` but only a constant family, and its algebra structure needs a normed field | the claimed missing carrier is missing |

## Checks run

- **Elaboration.** `lake env lean packages/MetricUltraproductsOfNormedRings/Suggested.lean`, run
  from the content checkout, exits 0. There are no errors. The warnings are 11 `declaration uses
  'sorry'`, at lines 84, 91, 156, 171, 186, 203, 213, 224, 235, 251 and 263.
- **Binder check.** I put `#check @name` for all 16 named declarations at the end of a scratch copy
  of the file and elaborated it (exit 0). Every elaborated type is unchanged from `signatures.md`,
  and no binder was lost. Only docstrings changed, so no README statement and Lean statement
  diverged.
- **Dependency check** (`gate --depcheck … --movable`):

  ```text
  depcheck: 66 roadmaps, 239 edges, 0 problem(s)
  ```

  The four new edges are to ArcTopologyAndDescent, CStarClassification, DefectOfValuedFields and
  LocallyAnalyticDistributions, all on main. There is no UPWARD and no CYCLE line.
- **Sections check** (`gate --sections`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
  sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Full gate on a scratch copy** of the three package files: every check is 0 (readme-ids-missing,
  latex, tex, residue, statement-hygiene, imports, layer-ids, target-ids, depcheck, metadata, and
  the rest). The one exception is `git=1`, which is an artefact of the scratch copy not being a git
  repository.
- **Citations.** `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name
  that is found nowhere. The new Mathlib names were checked at the pin with `#check`:
  `Filter.limsup_le_limsup`, `Ultrafilter.le_cofinite_or_eq_pure`,
  `Function.Injective.tendsto_cofinite`, `Nat.cofinite_eq_atTop`, `exists_injective_nat` and
  `Metric.complete_of_convergent_controlled_sequences`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions; contract | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the open head 53b7c0e | yes | "every other ultrafilter on a countable set is" countably incomplete |
| §3.6 (Check) | ArcTopologyAndDescent §3.6 | yes, on main | yes | third Check: ultraproduct of `O_(C_p)`, `b = [p^i]`, `v(b) > n v(a)` |
| §5.3 (Check) | CStarClassification §5.1 | yes, on main | yes | `Aω` along a free ultrafilter on `ℕ`, with relative commutants |
| §6.3 (Check) | DefectOfValuedFields §9.2 | yes, on main | yes | Checks: `ℂ_p` algebraically closed of characteristic `0` and height one |
| §6.3 (Check) | LocallyAnalyticDistributions §0.3 | yes, on main | yes | "For K = C_p … although K is not spherically complete" |

## For the maintainer

- No Lean name changed, and no name that other roadmaps cite changed. No section id changed. The
  only new heading is `## How to read the build`, which holds the existing layer-guide paragraph
  word for word.
- The README states ResolutionInPositiveCharacteristicPartIV, PartVI and PartVII as planned names.
  They exist only as board targets. PressureLawsAndTaggedPackets stands earlier in the merge order,
  and its open head cites none of this roadmap's sections. Its consumer line is a statement of the
  filed intent, like the three lines for ResolutionInPositiveCharacteristic.
- No supplier gap, no addition, and no `needs-references.toml` were needed.

## Beyond the filed text

- The route of the countable-set sentence through `Ultrafilter.le_cofinite_or_eq_pure` and an
  injection into `ℕ`. The filed route enumerates the set.
- §5.4: centre-nested completeness for decreasing radii (the filed (i′)) gives completeness in every
  pseudometric space. The filed §8(d) has this only for (i).
- The negative-control Check `r = 0` of §6.2, and the §5.3 Check stated with the norm condition
  `1 − ‖ξ‖ ≤ 0`.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §1(c), last sentence | §1.3, second bullet | same: now stated in one sentence (1a C03) |
| §3, Check (ArcTopologyAndDescent §3.6) | §3.6, Checks | same: comparison carried (1a C04) |
| §6(a) | Conventions, "Countably incomplete filters"; contract of LengthSpacesAndPointedLimitsDictionary §1.7 | cited: LengthSpacesAndPointedLimitsDictionary §1.7, with the route repeated as filed (1a F01); the cited statement is the filed one |
| §7(b), comparison (CStarClassification §5.1) | §5.3, Checks | same: relative commutants cut out by countably many conditions (1a C04) |
| §8 and §9, Checks (LocallyAnalyticDistributions §0.3, DefectOfValuedFields §9.2) | §6.3, Checks | same: `ℂ_p` not spherically complete, so countable incompleteness is needed (1a C04, 1b C02) |
| §8(d) | §5.4 | same; the decreasing-radii clause added beyond it (1b C05) |
| §9(b) | §6.2(a)–(b) | same: the filed `r > 0` restored in the converse (1b F01) |
| Why it matters (end goal) | Summary, first two sentences | carried in the README's own words (1a C01, 1b C01) |
