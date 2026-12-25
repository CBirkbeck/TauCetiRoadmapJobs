# FIX-RT-RestrictionSpacesOfStations~1

Repair of red-team round 1 (passes a and b) on `packages/RestrictionSpacesOfStations`. Files changed: `README.md` (1.1, 1.2(c) and its Check, 1.5, 1.6, Layer 1 Dependencies, the classical half of 2.9 and one Check of 2.9) and `Suggested.lean` (one docstring). `additions.json`, the unit `additions/torsion-lengths-type-bm.md`, `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged.

## RT-RestrictionSpacesOfStations~1a/F01 (P2) — not actionable in this package: HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are accepted board designs with no pull request in the roadmap repository, and the signed form fails the section check with 62 blocking UNRESOLVED lines until they have one

No edit. The finding asks for `HyperfiniteLengthCategoriesPartIII §3.12` on the *Needs:* lines and in the Dependencies paragraphs.

- *State of the suppliers.* `roadmaps list` (index of 2026-12-25T23:29Z, 508 open pull requests) has no roadmap with these names, main has no such folder, and the board has only `design/` for each of them (no package). ORDER.txt lists them at lines 524, 526 and 527, above this roadmap (618).
- *Signing blocks.* A scratch copy with a sign before each of the 125 bare ids on the *Needs:* lines and in the Dependencies paragraphs (nothing else changed) gives `sections: 62 finding(s)`: 10 for HyperfiniteLengthCategories, 13 for Part II and 39 for Part III, all of the form `UNRESOLVED: …:170: HyperfiniteLengthCategories §2.4: no roadmap has that name`. The brief counts UNRESOLVED as a defect of the README, and the worker refuses the package for it. So whether to hold the package back until the three suppliers are pull requests is a merge-order decision outside this package.
- *Two claims of the finding do not hold.*
  - The supplier edges are not invisible to the order. On a scratch ORDER.txt with this roadmap moved above HyperfiniteLengthCategoriesPartII, `gate --depcheck --movable` reports `moved: … (HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartIII, PressureLawsAndTaggedPacketsPartV also came after it)`. The dependency check sees all three suppliers.
  - The bare ids are not read as this roadmap's own. Control: a scratch copy with an own `§3.12` added to the *Needs:* line of 3.11 gives `CYCLE: RestrictionSpacesOfStations.3.11 -> RestrictionSpacesOfStations.3.12 -> RestrictionSpacesOfStations.3.11`. The same line already carries `HyperfiniteLengthCategoriesPartIII 3.12` and `HyperfiniteLengthCategoriesPartIII 3.13`, and the README as it stands gives 0 findings, so those ids are not taken as 3.12 or 3.13 of this roadmap. Pass b of the review found the same: once a name is known, its ids are read item by item.
- The Conventions sentence that announces the bare form stays, because the form stays. When the three suppliers have pull requests, signing the ids on those two kinds of lines is a mechanical repair.

## RT-RestrictionSpacesOfStations~1b/F01 (P2) — applied

Classical half of 2.9: "on a module of finite length over a principal ideal domain R with prime π" → "on a finitely generated module M killed by a power of π, over a principal ideal domain R with prime π". The witness holds: for M = ℤ/p ⊕ ℤ/q, depth_M(1) = 2 − 1 = 1, while the count of Con25PID Example 5.32 is 2 (`Con25PID` line 1435–1440: ω is summed over all primes). The hypothesis is now that of ClassicalArithmeticCompletion §3.68 and of its contract.

Other places checked for the same hypothesis, all already right: the Layer 2 introduction (a discrete valuation ring); the 2.8 Check (ℤ/p³ over ℤ_p); the 2.9 Checks on (ℤ/p³)², ℤ/p ⊕ ℤ/p⁵ and ℤ/p ⊕ ℤ/p³; the 2.10 Checks; the Summary; Scope; downstream consumers; the contract under `From TauCetiRoadmap.ClassicalArithmeticCompletion`; and the unit §3.68 (its hypothesis line and source note).

## RT-RestrictionSpacesOfStations~1a/C01, RT-RestrictionSpacesOfStations~1b/C02 (small correction) — disputed

Both ask to write `ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68` on the *Needs:* line of 2.9. At the package stage the section check writes the README over a clone of main and does not apply the unit, so ClassicalArithmeticCompletion has no 3.68 there. A scratch copy with exactly that line gives `UNRESOLVED: TauCetiRoadmap/RestrictionSpacesOfStations/README.md:338: ClassicalArithmeticCompletion §3.68: not in the README` (1 finding, blocking).

The line therefore keeps "ClassicalArithmeticCompletion Layer 3 (its section on torsion lengths and modules of type (B^m) over a principal ideal domain)". That names one section by its title. The exact id §3.68 stands in the Layer 2 Dependencies paragraph, the classical half, the Locators of 2.10, Scope and the contracts. The worker applies the unit and makes the citations follow its id at the port.

## Small corrections and notes applied

- 1a/C02: §1.1 added to the *Needs:* line of 1.5 and to its Dependencies entry. "PressureLawsAndTaggedPackets Conventions" added to the *Needs:* lines of 1.1 (Arch K) and 1.6 (bands) and to their Dependencies entries. At the head 4300cfd, the Conventions of PressureLawsAndTaggedPackets define Arch K ("Embeddings") and bands with 0 < a < b ("Bands"). This also brings back the filed citations: "PL Conventions" for §1 and "PL §3" for the band of §6.
- 1a/C03: `[Nonempty α]` kept, matching the README and the filed "finite and nonempty". 1.2(c) gains one sentence: only the lower bound by 0 needs α nonempty, and for α empty the set is ℝ, commonPrice = 0, the condition on b is vacuous, and the termwise laws read 0 ≤ 1, 0 = 0 and 0 ≤ 0. The Check "The empty family" now ends "this is why the lower bound of (c) asks α nonempty".
- 1b/C01: the Nakayama Check of 2.9 used ℚ_p/ℤ_p, which has infinite length. It now uses ℤ/q over ℤ with ρ_t = p^t (q ≠ p): length 1, pM = M ≠ 0, no power of p kills it. It adds that this module shows why the classical half needs its hypothesis: depth_M(1) = 0, but there is one cyclic summand.
- 1a/N01: the docstring of `rowSumSize` now cites `Matrix.linfty_opNorm_def`, as 1.20 and the Mathlib contract do. Both declarations exist at the pin (Mathlib/Analysis/Matrix/Normed.lean, lines 311 and 316).

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.9 classical half, depth(1) = number of cyclic summands | ℤ/p ⊕ ℤ/p³ (in scope); ℤ/p ⊕ ℤ/q and k[x]/(x²) ⊕ k[x]/(x − 1) with π = x (excluded); M = 0 | 2 = 2; 1 against 2 and 1 against 2 (now excluded); 0 = 0 | true under the new hypothesis | hypothesis added |
| 2.9 classical half, increments = number of summands of order ≥ π^t | ℤ/p ⊕ ℤ/p³ | depth 0, 2, 3, 4, 4: increments 2, 1, 1, 0; summands R/π^e with e ≥ t: 2, 1, 1, 0 | true | none |
| 2.9 classical half, free bars = type (B^m) | (ℤ/p³)²; ℤ/p² at B = 1 and B = 2 | ℓ(p^t X) = 2(3 − t): free (3, 2) = type (3²); at B = 1, ℓ(pM) = 1 ≠ 0, so not free; free (2, 1) = type (2¹) | true | none |
| 2.9 Check, Nakayama, M = ℤ/q | p = 2, q = 3 | ℓ(M) = 1; 2M = M since 2 is a unit mod 3; ρ_s(M) = M ≥ M; ρ_B(M) = M ≠ 0 for every B; depth_M(1) = ℓ(M/2M) = 0, ω_ℤ(ℤ/3) = 1 | Check true; the hypothesis ρ_B(U) = 0 of 2.9(c) is needed | new witness |
| 1.2(c), sentence on α empty | α = ∅; α = Unit, A = (1/2); α = ℕ, A_n = (1/n) | ∅: set = ℝ (b = 1), −1 in the set, sInf = 0; commonPrice ≥ 0 reads 0 ≥ 0; a b exists vacuously; 0 ≤ 0 + 0 + 1, 0 = 0, 0 ≤ 0 + 0. Unit: set [log 2, ∞), bounded below by 0. ℕ: set empty, so finiteness is needed (unchanged) | true | sentence added |
| `exists_clears_of_commonPrice_lt`, `commonPrice_mul_le` with `[Nonempty α]` | elaborated types (below) | binders `[Finite α] [Nonempty α]` present, as in 1.2(c) | agree with the README | none |
| 1.1, 1.6 *Needs:* PressureLawsAndTaggedPackets Conventions | Arch K in 1.1, band (a, b) in 1.6 | "Arch K is the set of ring maps K → ℂ"; "A band is a pair (a, b) with 0 < a < b" | states what is used | added |
| 1.5 *Needs:* §1.1 | home(x) = ★logHouse(x), ht(A) = ★rowHt(A) | 1.1 needs 1.20 and PressureLawsAndTaggedPackets only: no cycle (section check: 0 findings) | correct | added |

## Supplier citations of the changed *Needs:* lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets Conventions | yes (head 4300cfd) | yes | "Embeddings": Arch K, the ring maps K → ℂ |
| 1.6 | PressureLawsAndTaggedPackets Conventions | yes (head 4300cfd) | yes | "Bands": 0 < a < b |
| 2.9 | ClassicalArithmeticCompletion §§3.4 and 3.41 | yes (main, lines 4890 and 5964 of its README) | yes | line not changed |
| 2.9 | ClassicalArithmeticCompletion Layer 3 (its section on torsion lengths …) | the unit 3.68 (Layer 3 ends at §3.67 on main) | yes | line not changed; see the dispute above |

## Checks

**Elaboration.** `lake env lean packages/RestrictionSpacesOfStations/Suggested.lean`, run from the content checkout: four warnings `declaration uses 'sorry'` (lines 75, 82, 90, 98), no errors. No `TauCeti.*` import, so nothing had to be built first.

**Binders.** A scratch copy of the file with `#check @name` for all nine declarations elaborated once. The types are unchanged and agree with the README:
- `rowSumSize`, `rowHt` and `Clears`: `[Field K] [NumberField K]`, with `[Fintype m] [Fintype n]`.
- `commonPrice`: the same, with α arbitrary.
- `rowHt_mul_le` and `rowHt_add_le`: `Fintype` on every index type.
- `exists_clears_of_commonPrice_lt` and `commonPrice_mul_le`: `[Finite α] [Nonempty α]`.

Only a docstring changed.

**Dependency check:**

```
depcheck: 139 roadmaps, 688 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The roadmap and edge counts move with the open-pull-request index between runs. Run at the same moment, the README before this round and after it give the same line.

**Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)
sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Gate failures listed in the brief: none.

## For the maintainer

- Once HyperfiniteLengthCategories and its Parts II and III have pull requests in the roadmap repository, a round should sign their ids on the *Needs:* lines and in the Dependencies paragraphs, and drop the Conventions sentence that announces the bare form. The edges then resolve (1a/F01).
- No name that another roadmap cites changed: no section id, Lean name or heading moved.
- Ownership against open pull requests was not re-examined beyond the changed citations. No new construction was added.

## Beyond the filed text

- 1.2(c): one sentence saying which statement needs α nonempty. The filed statement is unchanged.
- 2.9: the ℤ/q witness in the Nakayama Check, with its value of depth(1).

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §1 (Needs) | 1.1 *Needs:* line | same: the filed "PL Conventions" is carried as PressureLawsAndTaggedPackets Conventions |
| §2(c) | 1.2(c) | same: "α finite and nonempty" is kept, and the added sentence is listed above |
| §5 (Needs) | 1.5 *Needs:* line | same: the filed "§§2, 4" are 1.2 and 1.4; §1.1, which the statement uses, is added |
| §6 (Needs) | 1.6 *Needs:* line | same: the filed "PL §3" for the band is carried as PressureLawsAndTaggedPackets Conventions, where bands are defined |
| §9 (Classification) | 2.9, the classical half | corrected: RT-RestrictionSpacesOfStations~1b/F01. Filed: depth is d_M and free bars of length B are the modules of type (B^m), for M of the addition (finitely generated, π^n M = 0). The package wrote "a module of finite length". Now: "a finitely generated module M killed by a power of π", which is the filed hypothesis |
