# PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII

The accepted design (review REV-DESIGN~2: accepted, 0 findings) is written out as `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, as the base) and `additions.json`. `design/plan.json` and `sources.toml` are unchanged.

This run starts from the earlier attempt's deliverables. That attempt was refused repeatedly on `section-needs=53`: its 53 `UNRESOLVED` lines all cited the base, EffectiveCountsOfNumberFieldsAndClassGroupTorsion, which was then only a board package. **The base is now a folder of content main** (`TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsion`, merged by #7301 as commit 25b1c841). The section check now gives 0 findings against main 1871f3a, with no edit needed for that.

What this run changed:

- **Synced the base on main.** The base's `placeOrd` now uses Tau Ceti's `Valuation.ord`. In `Suggested.lean` the repeated `placeOrd` now does the same (`Valuation.ord (v.valuation F) x`), with the import `TauCeti.RingTheory.Valuation.Discrete.Order`. `Valuation.ord_def` is `rfl` for `-WithZero.log (v f)`, so the definition, and every definition built on it, is unchanged up to definitional equality. All 11 repeated definitions are now code-identical to the base's `Suggested.lean` on main (docstrings stripped, mechanical comparison). The docstrings name the base in full instead of "Base §x". The README's Conventions, its "Formal statements" bullet and "From Tau Ceti" now name `Valuation.ord`.
- **Corrected the 7.7 Check.** It claimed "at least 36 bits to spare". At n = 0 the margin is 50 − log₂ 20052 = 35.71 bits, so it now reads "at least 35 bits".
- **10.1 route.** The bound log lcm(1, …, n) ≤ 6n now comes from Tau Ceti's `Nat.lcmUpto_le_four_pow` (lcm(1, …, n) ≤ 4^n, on Mathlib's `Nat.lcmUpto`), in place of Mathlib's Chebyshev ψ bound. That is one input instead of two, and the statement is unchanged. The overview, the scope and both supplier lists follow.
- **Wording.** In the Conventions, "are added next to the lettered ones" now reads "stand next to the lettered ones", as the base on main has it.
- **Re-checked against main.** Every base citation was checked against the base on main (table below). The sweep, the elaboration, `#check` and every gate were re-run.

## Headline theorems

All seven are statable at the pins and stated, each with `sorry`:

| README | headline | Lean | hypotheses in Lean |
|---|---|---|---|
| 9.1 | a relative minimum of small height generates K over any subfield separating w₀ from its conjugate | `exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le` | number field K, embedding φ, intermediate field k, "w₀ complex ⇒ some x ∈ k has φ(x) non-real" |
| 10.1 | root discriminant of L/K unramified outside a finite set S | `log_rootDiscr_le_of_isUnramifiedIn_of_not_mem` | number fields L/K, S a finset of `HeightOneSpectrum (𝓞 K)`, `Algebra.IsUnramifiedIn (𝓞 L) v.asIdeal` for v ∉ S |
| 11.3 | given 𝒮, U(d, m) is finite with at most A(d, n)·m^(1/n) elements | `finite_and_ncard_fieldsUnramifiedOutside_le` | `ShortTangentStatement`, A algebraically closed of characteristic 0, n, m ≥ 1 |
| 12.3 | #Cl(K)[l] ≤ l^l·#U([K:ℚ]·l, l·abs(disc K)) | `card_pow_eq_one_classGroup_le_pow_mul_ncard` | A algebraically closed of characteristic 0, K any number field, l ≥ 1 |
| 13.2 | given 𝒮, fields of given discriminant D | `finite_and_ncard_embeddedFields_discr_eq_le` | `ShortTangentStatement`, n, D ≥ 1 |
| 13.4 | given 𝒮, Malle's upper bound A(d, n)·X^(1/a+1/n) | `finite_and_ncard_satisfiesIndexCondition_le` | `ShortTangentStatement`, a, n ≥ 1, X ≥ 1 |
| 13.5 | given 𝒮, #Cl(K)[l] ≤ B(d, l, n)·abs(disc K)^(1/n) | `card_pow_eq_one_classGroup_le_fieldCountConstant` | `ShortTangentStatement`, l, n ≥ 1, [K:ℚ] ≤ d |

Not statable at the pins: none. The following are not headlines and are stated in the README only:

- 13.1, 13.3 and 13.6, which follow from 11.3, 12.2 and 12.3 in a line each;
- the steps of Layers 7 and 8;
- 10.2 and 10.3.

**Definitions in `Suggested.lean`.**

- **Repeated from the base.** A roadmap's Lean file imports no other roadmap's module, so these definitions are repeated, code-identical to the base's file on main: `placeOrd`, `placeStep`, `placeAbs`, `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt`, `HasShortFamily` and `ShortTangentStatement`. None has a fully qualified name of the base, since the namespace is this roadmap's.
- **The base's counted objects, which its file does not declare:** `embeddedFields`, `fieldsUnramifiedOutside`, `embeddedDiscr`, `embeddingIndex`, `SatisfiesIndexCondition` and `fieldCountConstant`.
- **This roadmap's own:** `IsRelativeMinimum`.

## The plan's `gaps`: `size-calculus`

The plan has one gap, `size-calculus`. It stays a section of this roadmap, §7.4 "Further rules for sizes". `additions.json` holds the own record `{"slug": "size-calculus", "supplier": "EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII", "layer": "Layer 7: Derivative minors and the velocity of a root", "id": "7.4", "title": "Further rules for sizes"}`. There is no unit file. The README names no `gap:` and no "must provide".

I considered the alternative and set it aside.

- **The case for moving it.** The plan kept these rules here because "the base is a design not on main", and that reason no longer holds. Rules (i)–(iii) and the first sentence of (iv) are general facts about the base's sizes. They would fit as an addition `### 2.10 Further rules for sizes` at the end of base Layer 2: 2.10 is the next free id, the base README does not mention it, and no other package or open PR adds to the base.
- **Why I did not.** The package's section check writes only this README over content main and applies no addition (`sections.check_overlay`, called from `lanes/package.py`). So any `*Needs:*` line citing base §2.10 is a blocking `UNRESOLVED` line until the port. I tested this on a scratch copy whose 7.7 needs line cited it: `UNRESOLVED: …:180: EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.10: not in the README`. That is the failure mode that blocked the earlier attempt.
- **Where the README stands.** The rules stay where the accepted plan puts them. 7.4 keeps its sentence saying they belong with base §2.2, in that roadmap's Layer 2. A maintainer may move them at the port, as base §2.10 with (iv)'s second sentence staying here as 7.4 (see "For the maintainer").

## What the README could not support; notions moved down

- Nothing. Every cited section of another roadmap exists on main under its number and states what is used (table below).
- No notion was moved down from a later roadmap.
- The planned third part, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII, is named only under Downstream consumers and in Scope prose. Its board package cites 9.1, 8.3, 10.1, 12.2, 12.3 and 13.1–13.6 of this roadmap. All are kept with their subjects, and none is renumbered.

## Duplication sweep (by object)

I swept by object with `roadmaps grep` over main 1871f3a and the heads of the 418 open roadmap pull requests (index of 2026-12-21; the 57 listed in the job's open-pull-requests.md are among them). I also grepped the pinned Mathlib and Tau Ceti; the pins are unchanged since the earlier attempt, and no commit since a50cc425b touched `lake-manifest.json` or `lean-toolchain`.

| object | found | outcome |
|---|---|---|
| relative minima of a number field | only relative minimal models (MMP, Néron models, genus-one fibrations) | own (8.1) |
| derivative minors, arithmetic derivation, slow sets and evaluations, rescaled dual numbers | nothing ("arithmetic derivation" matches only prose in GeometryOfNumbersAndQuadraticArithmeticPartII) | own (Layer 7) |
| counts of fields unramified outside m | only the base | own (Layers 11–13) |
| class-group torsion bounds | only the base's convention, ArithmeticStatisticsPartIV §3.1 (cited), and Tau Ceti's count of the 2-torsion of quadratic class groups (`AmbiguousClassNumber.lean`), a special case that the roadmap does not use | own (12.3, 13.5) |
| ≤ 2^[L:k] intermediate fields | Mathlib and Tau Ceti have finiteness and counts of isomorphic copies (`IntermediateField.ncard_isomorphic_mul_natCard_algEquiv`), no 2^n bound | own (10.3) |
| root-discriminant bound under restricted ramification | Tau Ceti: the tower identity (used), `IsCyclotomicExtension.rootDiscr_mem_Icc` (cyclotomic case only); PadicExtensionFamilies and SmallRamificationAndAbelianVarietyBaseCases on main: local exponents and Galois root discriminants | own (10.1) |
| log lcm(1, …, n) = O(n) | Tau Ceti `Nat.lcmUpto_le_four_pow` | cited, now the route of 10.1 |
| radicals of v-units and S-units | Tau Ceti Kummer/Ramification.lean; ArithmeticGaloisDuality §R02.3.1 | cited; 10.2 a kept variant |
| explicit Malle upper bound | nothing besides this roadmap | own (13.4) |
| counts of number fields by discriminant | EffectiveBoundsPartII on main: Couveignes's unconditional count of the fields of exact degree n with abs(disc K) ≤ H, a different bound with no 𝒮 | own (13.3, a consequence of 11.3 and 12.2 under 𝒮); the comparison with the library's counts is the third part's |
| order at a prime | Tau Ceti `Valuation.ord` | the repeated `placeOrd` now uses it |
| 𝒮, U(d, m), ind, Ind(a), A(d, n) | the base on main | cited; repeated in Lean only |

The closest open roadmap by vocabulary that shares the source's family is ExplicitConsequencesOfAbcPartII. Its §3.4 bounds a field's discriminant by the heights of its generators (the converse direction to 9.1), and its §4.1 counts elements of bounded height. No object is shared. The worker's library near-matches for the 25 declarations show no match. LeanSearch was unavailable (HTTP 500); Loogle had no hits for the roadmap's conclusions.

**Removals.**

- The from-scratch order formula of the repeated `placeOrd`, now Tau Ceti's `Valuation.ord`. The values are definitionally the same.
- The earlier attempt's removal stands: the from-scratch absolute value at a prime, which is Tau Ceti's `NumberField.FinitePlace.relativeAbsValue`.
- No design target is stated elsewhere, so no target was removed.

Ownership against open pull requests was checked through `roadmaps grep` on all open heads.

## Adversarial pass

The rows cover the statements written or changed in this run and every Lean statement and definition. The scripts are scratch `checks/run1.py`, `checks/run2.py`, `lean/Check.lean` and `lean/Names*.lean`.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `placeOrd` (now via `Valuation.ord`) | ℚ at 3, x = 12; x = 0; ℚ(i) at (1 + i), x = 2 and x = 1 + i; an infinite place; wrong model "`WithZero.log` without the minus" | 1; 0 (`Valuation.ord_zero`); 2 and 1; 0; the wrong model gives −1 at 12 | holds; `Valuation.ord_def` is `rfl` for the old body | body replaced, values unchanged |
| repeated base definitions | code comparison with the base's `Suggested.lean` on main, docstrings stripped | 11 of 11 equal | holds | `placeOrd` |
| 7.7 Check (margin) | n = 0..11 at m = 50(n+1)², g′ = 8m; n = 0, m = 1, g′ = 8 | margins 35.71, 163.42, 388.12, …, 6856.47 bits; 11 > 2^1 | "at least 36 bits" false at n = 0 | now "at least 35" |
| 7.7 route (i) | the chain 8m² + m + 2 ≤ 9m², 3k² = 48(n+1)² ≤ m, m + 1 ≤ k·2^⌊m/k⌋ | each step holds for m ≥ 50 | holds | none |
| 10.1, the bound log lcm(1, …, n) ≤ 6n by `Nat.lcmUpto_le_four_pow` | n = 1, 2, 10 | lcm 1, 2, 2520 ≤ 4, 16, 1048576; n·log 4 = 1.386n ≤ 6n | holds | route replaced |
| 10.1 (Lean) | L = K (n = 1); ℚ(ζ₈)/ℚ(i), S = {(1+i)}; ℚ(√p)/ℚ with m = 1 | lcmUpto 1 = 1, so the right side is log rd K + Σ ≥ log rd K; 1.386 ≤ 1.733; for p > e^24 = 2.6·10^10, log p/2 > 12, and ℚ(√p) is ramified at p, so the hypothesis fails | holds | none |
| 9.1 (README, Lean) | ℚ; ℚ(√2), k = ℚ; ℚ(√−5), k = ℚ and k = K; ℚ(i), k = ℚ and k = K | ℚ: α = ±1, 0 ≤ 1. ℚ(√2): Y(w₀) = e²√8 = 20.90, α = 3 + 2√2 = 5.828 with conjugate 0.172 ≤ e⁻¹; elements of norm ±2 in the box have w₀ ≥ 8.24; h = 0.881 ≤ 1.520. ℚ(√−5), k = ℚ: minima ±1 do not generate, so the hypothesis is needed; k = K: 0 ≤ 1.749. ℚ(i): Y = 3.844; k = K: 0 ≤ 1.347 | holds | none |
| 9.1 route, Minkowski | volume condition 2^(r₁)π^(r₂)e^(m₀)·abs(d)^(1/2) > 2^(r₁+r₂)·abs(d)^(1/2) | reduces to π^(r₂)·e^(m₀) > 2^(r₂), true as π > 2, e^(m₀) > 1 | holds | none |
| 11.3 (Lean) and its Checks | d = 0..60; d < 500; U(2, m) | 2·(4d+4)^(8d+8) ≤ 2^((d+1)(d+79)) exactly, least margin 62.0 bits at d = 0; (d+1)(d+79) + 1521 = (d+40)² for all d < 500; 4d + 4 ≤ 2^(⌊d/8⌋+5) for d < 2000; #U(2, m) = 1, 4, 2, 8, 16, 32 at m = 1, 2, 3, 6, 30, 210, and the formula 2^r or 2^(r+2) agrees for every m ≤ 300 (enumeration over divisors of 8·rad m) | holds | none |
| 11.1 numerics | σ = 2..199; σ = 2..59 with m = 2..499 | 32σ³(2σ + 1) ≤ σ^11 (1280 ≤ 2048 at σ = 2); log m + 14σ + 2 ≤ 32σ·log m (30.69 ≤ 44.36 at σ = m = 2) | holds | none |
| 11.4 Check | n = 0, l = d′ = 2 | 8·65536 > 65536 | n ≥ 1 needed, as stated | none |
| 7.8, 7.9, 7.11 numerics | g = 1..5; d < 40; d = 1..8 | (g+3)·2^g + g ≤ 2^(3g) fails only at g = 1; 7.9's hypotheses hold for d < 40 (1800 ≤ 7776, 87 ≤ 7776 at d = 1); 7.11: 2b = 15552 ≤ 46656, #𝒟 ≤ 1088391168 ≤ g₁ = 2176782336 at d = 1, every inequality true for d ≤ 8 | holds | none |
| 7.4(iii) Check | S = {y}, g = 0 | three values −1, 0, 1 ≤ 2^((0+2)·1) = 4 | holds | none |
| 12.3 (Lean) | ℚ, l = 1, 2; ℚ(√−5), l = 2; ℚ(√−420), l = 2 | 1 ≤ #U(1, 1) = 1 and 1 ≤ 4·#U(2, 2); h(−20) = 2 ≤ 4·#U(4, 40); h(−420) = 8 (reduced forms), Cl = (ℤ/2)³ | holds | none |
| 13.2 Checks | D = 1; abs D ≤ 10⁴ | only ℚ; at most 2 fields per abs D, the first pair at 8 | holds | none |
| 13.3 Check | fundamental discriminants | 6, 61, 607, 6086 with abs D ≤ 10, 10², 10³, 10⁴ | holds | none |
| 13.4 (Lean) | a = 0 excluded by `ha`; a = 1 | with a = 0, Lean's 1/0 = 0 would give A·X^(1/n) for all fields, false for n ≥ 2 as X grows (6086 quadratic fields at 10⁴); a = 1 is 13.3 | holds | none |
| 13.5 (Lean) and Check | l = 1; imaginary quadratic data | 1 ≤ B; first D with t = 1..5 prime factors: −3, −15, −84, −420, −5460, so #Cl[2] = 1, 2, 4, 8, 16; h(−23) = 3, h(−3299) = 27; h = 1 exactly at −3, −4, −7, −8, −11, −19, −43, −67, −163; (2l+41)² = 2025, 2209 at l = 2, 3 | holds | none |
| 12.2 Example | m = 6 | D ∈ {−24, −8, −4, −3, 8, 12, 24}, with ℚ: 8 fields | holds | none |
| `#check @name` comparison | all 25 declarations, `pp.numericTypes` | every binder of the README statement present: `IsAlgClosed A`, `CharZero A`, `NumberField K`, `1 ≤ n`, `1 ≤ m`, `1 ≤ l`, `1 ≤ a`, `1 ≤ X`, `[K:ℚ] ≤ d`; exponents `(1 : ℝ) / ↑n`; no lost section binder | holds | none |
| library names of the README | 103 backticked names; 85 checked by `#check` (Mathlib, then the Tau Ceti modules); 2 in modules without object files read in source | all resolve; the declarations lie in the files named under "From Tau Ceti" | holds | none |

The `#check @name` scratch copy was elaborated once after the last change to `Suggested.lean`, and each type was compared with its README statement. Nothing needed to change.

## Elaboration

`lake env lean packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/Suggested.lean`, run from the content checkout (pins Mathlib 9a422c5, Tau Ceti f98bd9c), gave **7 warnings, all `declaration uses 'sorry'`**, at lines 233, 248, 262, 276, 288, 299 and 312, and no other message.

- Every `TauCeti.*` import had its object file, so nothing was built.
- A copy with `#min_imports` appended printed "Imports are minimal."
- The file has no `set_option`, no sorry'd data, no `True` placeholder and no `lemma`. Every line has at most 100 characters.

## Checks

Dependency check, as the brief gives it:

```
depcheck: 55 roadmaps, 190 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

Section check, as the brief gives it:

```
sections: 0 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full gate, run as `gate <scratch clone> EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII --base origin/main`: exit 0, `OK`. The scratch clone was a `--shared` clone of content main 1871f3a with the package's README, `Suggested.lean` and `metadata.toml` committed as the roadmap's folder. Every count was 0: set_option, blob, latex, tex, prnum, sorry-data, sorry-examples, residue, private-paths, imports, no-imports, lean-lines, statement-hygiene, forbidden, dropped, readme-ids-missing, empty-sections, round-labels, long-fences, layer-ids, target-ids, depcheck, gaps, metadata, stray-files, dirty, outside-folder, source-material, section-needs and section-check.

Worker checks, run with the worker's interpreter:

- `additions.package_problems` `[]`;
- `board.file_problems` `[]` for README.md, Suggested.lean, metadata.toml, sources.toml and additions.json;
- `depgraph.sign_problems` `[]`;
- `gates.manifest_text_problems` `[]`;
- `sources check`: 0 problems.

`roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere. It did not check library names on this host; I checked those myself (last row of the adversarial table).

`roadmaps overlaps`: no open PR changes this roadmap, no cited id is dropped, and no other package or PR adds an id to the same supplier.

## Supplier citations

Every roadmap below was read on main 1871f3a. The base's cited sections are unchanged in substance from its accepted package text, apart from §2.1 now naming Tau Ceti's `Valuation.ord`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1, 12.2, 13.3, 13.4, 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, main | yes: ind(K, γ), Ind(a), (iii) Ind(1) for every K | Lean `embeddingIndex` is its "[K:ℚ] minus orbits" form |
| 8.2, 10.1, 10.2, 11.1–11.4, 12.1–12.3, 13.1–13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes: (i) the discriminant criterion, (ii) U(d, 1) = {ℚ}, finiteness for m ≥ 1, (iii) B = A(d·l + 1, n), A(d, 0) = 65536 | Lean `fieldsUnramifiedOutside` is its definition |
| 7.2, 7.11, 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes, main | yes: value group exp(step·ℤ), integrality, restriction ord_w = e(w \| q)·ord_q | — |
| 7.1, 7.4, 7.11, 7.13 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, main | yes: sizes, product and two-term sum (max + 1), renaming | — |
| 7.11, 7.12, 7.13, 8.2, 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes, main | yes: (i), (ii) for g ≥ 1, (v) | — |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.5 | yes, main | yes: (i) simple poles, with ρ = 1 | — |
| 8.3, 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.7 | yes, main | yes: R(g, C, η, H) | — |
| 11.3, 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.8 | yes, main | yes: (i), (iii) for X ≥ 2, (v) | — |
| 8.4, 11.1, 11.2, 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes, main | yes: (i)–(iv) | — |
| 8.4, 11.1–11.3, 13.1–13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes, main | yes: 𝒮 as a proposition | Lean `ShortTangentStatement`, code-identical |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §6.3 | yes, main | yes: T₄(σ(s+26))·e^(H/σ(s))·e^(Σ η) under the Layer 6 standing hypotheses #ι ≤ σ(s), g ≤ σ(s) | 8.4 checks both (1 + #𝒟 < σ(s), g = σ(s)) |
| 10.3, 12.2 | ArithmeticStatisticsPartI §0.7 | yes, main | yes: embedded number fields, finite-dimensional intermediate fields ℚ ⊆ K ⊆ A | — |
| 12.3, 13.5, 13.6 | ArithmeticStatisticsPartIV §3.1 | yes, main | yes: h_m(K) = `Nat.card {c : ClassGroup (𝓞 K) // c ^ m = 1}` | — |

Citations outside the needs lines, all on main:

- ArithmeticGaloisDuality §R02.3.1: the convention `∀ v ∉ S, Algebra.IsUnramifiedIn (𝓞 L) v.asIdeal`, and the S-unit item;
- ArithmeticStatisticsPartV §3.3;
- ImaginaryQuadraticClassNumber §§1.3 and 2.3;
- ExplicitNumberFields §0.7;
- the completed NumberFieldArithmetic.

## For the maintainer

- **Size rules (7.4).** The general rules of 7.4 (sums of 2^k terms, determinants, the count 2^((g+2)(g+1)^n), coefficients) belong at the end of the base's Layer 2, now that the base is on main. Moving them now is blocked: the package section check does not apply additions, so a needs line citing base §2.10 is `UNRESOLVED` (tested, above). If they are moved at the port, the steps are:
  - add `### 2.10 Further rules for sizes` to the base after 2.9, needing §2.2;
  - keep 7.4 here with (iv)'s second sentence (the derivatives of X − j and of Σ a_i·X^i), which is special to this roadmap;
  - re-cite the base's 2.10 items in 7.7, 7.8 and 7.9.
- **Keeping the Lean copies in step.** `Suggested.lean` repeats 11 base definitions, code-identical to the base's file on main. If the base's file changes, they should be re-synchronised.
- **Ids.** No id of this roadmap changed.
- **References.** No reference was requested; no `needs-references.toml` was written.
- **Suspicious text.** None found in the reviews, the reports or the roadmaps read.
