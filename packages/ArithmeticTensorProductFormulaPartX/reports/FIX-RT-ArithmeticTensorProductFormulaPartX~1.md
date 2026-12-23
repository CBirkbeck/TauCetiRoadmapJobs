# FIX-RT-ArithmeticTensorProductFormulaPartX~1

Repair of red-team round 1 (passes a and b). Review a has no finding (three small corrections, four format notes); review b has one finding, F01 (called R01 in its summary line), three small corrections and three format notes. The small corrections and format notes are applied except a/C03 = b/C01, disputed below.

## RT-ArithmeticTensorProductFormulaPartX~1b/F01 (P2) — applied differently

Verified. PressureLawsAndTaggedPacketsPartII (merge order: line 534 of origin/main's ORDER.txt, 535 of the job's copy; this roadmap 565/564) states in its accepted design, and in its package (board branch chris-x23/PKG-PressureLawsAndTaggedPacketsPartII, `packages/PressureLawsAndTaggedPacketsPartII/README.md`), §1.1 (sites, core, shift, site_a, Step, Mix_t, laws (i), (ii)) and §1.13 (a)–(e) (heights, pure of height k with `finprod`, mixtures, b-closeness, approximation, ⪯, respecting prices, modular tables, scenes with modular prices). Its §2.9 assumes §1.13(e). The earlier roadmap in the merge order owns them; this one recalls and cites them.

Change: 1.1(a), 1.2(b), 1.5(a), 2.1(b), 2.4 and 2.5 now say their definitions (in 2.4 also laws (i), (ii), "Prove:" → "PressureLawsAndTaggedPacketsPartII §1.1 proves") are PressureLawsAndTaggedPacketsPartII §1.13(a)–(e) / §1.1, recalled; Statuses say so. Also changed: the Summary (that roadmap is in the supplier sentence), the Layer 1 and 2 intros, the guide, Conventions "Formal statements", the "Owned here" bullets (1.1–1.2, 1.5–1.7, 2.1–2.3; the 2.4–2.5 bullet goes), a new "Owned elsewhere and recalled here" paragraph, a `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII` contract and §2.9 in "Not treated here". The first Downstream bullet now reads: that roadmap's §2.9 assumes a scene with modular prices, and 4.2 shows that the star scene is one. Seven Lean docstrings and the module docstring name §1.13. No signature changed.

Applied differently: the `*Needs:*` lines and Dependencies do not name PressureLawsAndTaggedPacketsPartII. That roadmap is neither on main nor in an open roadmap pull request, so the section check refuses every form of the citation. I tested this on a scratch copy of the README:

```
UNRESOLVED: …/README.md:63: PressureLawsAndTaggedPacketsPartII §1.13: no roadmap has that name
UNRESOLVED: …/README.md:305: PressureLawsAndTaggedPacketsPartII Layer 1: no roadmap has that name
UNRESOLVED: …/README.md:321: PressureLawsAndTaggedPacketsPartII §1.13: no roadmap has that name
UNRESOLVED: …/README.md:321: PressureLawsAndTaggedPacketsPartII §1.1: no roadmap has that name
```

The bare form (`PressureLawsAndTaggedPacketsPartII 1.13`) is refused the same way. The definitions are recalled in full, so no statement here needs that text to be read. Each recalling sentence and the contract cite the owner by section.

## RT-ArithmeticTensorProductFormulaPartX~1a/C03, RT-ArithmeticTensorProductFormulaPartX~1b/C01 (small correction) — disputed

Both ask for `CATZeroSpaces §6.4` (§6.5, §5.3) on the Needs lines of 3.1, 3.2, 3.4 and 3.10 and on the Layer 3 Dependencies. b/C01 asks for it now. a/C03 asks for it at the port, which is the right time. While the units exist only as this package's additions, the section check refuses the § form. Test on a scratch copy:

```
UNRESOLVED: …/README.md:415: CATZeroSpaces §6.4: not in the README
```

The layer form with a description passes (0 findings). The routes, Statuses, Scope and contracts already carry §§5.3, 6.4 and 6.5. At the port, the worker applies the units under these ids. The Needs lines should then switch to the § ids.

## Other corrections and notes applied

- a/C01: ArithmeticTensorProductFormulaPartIII §10.1 added to the Needs of 1.6, the Layer 1 Dependencies and the PartIII contract. At its head (#7833, 23a8442), step 2 of its route applies §8.1 to the commutative monoid of objects, tensors up to sitewise reindexing.
- a/C02 = b/C02: the route of 3.1 now proves that line_(δ,δ′) preserves distances. On each closed half-line the distance is |τ − τ′|, and across 0 the radii add (τ + (−τ′)). §6.4 is cited only for the metric clause.
- b/C03: §3.4(iii) (folding) is kept, as the filed text lists it, with "used here only through §3.5", in the contract and in Scope. ATPF II §3.5 at its head (#7877) needs §3.4.
- a/N01: Scope has a line for CATZeroSpacesPartII §3.4 (comparison in 3.1). It gets no contract heading: it is an open pull request (#7160), not in the merge order, and only a comparison.
- b/N01: `Fact (1 ≤ (2 : ℝ≥0))`, `GroveSpace` and `StarSceneSite` were moved whole into the Layer 3 section, after the tripod's origin.
- b/N02: §2.2 added to the Needs of 3.9 and to its Dependencies entry, for the rescaling by d_q(v, root). That value is ≥ 1 − ε > 0, so 2.2(iii) applies.
- b/N03: verified in OAI26lib St/Screen/Cube.lean at 25d68c0 (`amplification`, hypothesis `∀ r : ℝ`). The file was fetched from the authors' repository into a scratch manifest only. 3.6 and the docstring of `pow_card_add_one_le_sum_of_apexGain_le` now say the hypothesis is asked only for c > 0, so this statement is the stronger one.
- a/N02, a/N03, a/N04: no edit in this package. N03 is resolved by F01: the consumer bullet no longer names an earlier roadmap as a consumer. N02 is for the port (below).

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.1 route, line_(δ,δ′) isometric | τ = 2, τ′ = −3; τ = 0, τ′ = −1; τ = 1, τ′ = 3; τ = −1, τ′ = −4; δ = δ′, τ = ±1 | 2 + 3 = 5 = \|2 + 3\|; 1 = 1; \|1 − 3\| = 2; \|1 − 4\| = 3 = \|−1 + 4\|; 0 against 2 | holds for δ ≠ δ′, fails for δ = δ′ as the Check says | route sentence added |
| 3.6, hypothesis only for c > 0 | n = 0; n = 1, c < 0; the library's ∀ r | gain(c, a) = a, so M = 1 and D ≤ Σ a_i; C_c = C_\|c\|, so gain(c, ·) = gain(\|c\|, ·); ∀ r adds only gain(0, D) ≤ Σ gain(0, a_i), i.e. D ≤ Σ a_i | the route uses sup over c > 0 only, so D^(n+1)·M ≤ Σ a_i^(n+1)·M with M > 0 | remark added |
| 1.1(a) recalled, pure of height k | finite product over s₀ against `finprod` | s₀-form → `finprod` with f_s = 1 off s₀ (height 0 ≤ k); `finprod` with finite mulSupport → s₀ = that support; with infinite support `finprod` = 1 = empty product | same class | citation added |
| 2.4(i) recalled | x = (1, y), r = 2, t = 3; t = 0 | 3·shift_2(x) = (9, 3y) = shift_6(3·x); 0·x = (0, 0) = core(0) = "0" there | §1.1(i) there contains (i) here | citation added |
| 3.9 Needs 2.2 | the rescaling factor | readiness gives d(v, root) = 1 and q within ε, so d_q(v, root) ≥ 1 − ε > 0 | 2.2(iii) applies (r > 0) | Needs added |
| 1.6 Needs PartIII §10.1 | step 1 of the route | the monoid of objects of §10.1 step 2 is the one κ is defined on | used | Needs added |
| Downstream bullet | PressureLawsAndTaggedPacketsPartII §2.9 at its package | "Let S be a scene with modular prices (1.13…) and K a number field" | assumes modular prices | reworded |

The recalled definitions were compared clause by clause with PressureLawsAndTaggedPacketsPartII §1.13(a)–(e) and §1.1. There is one difference of form, the finite product against `finprod` (row 3). §1.1(i) there also has laws for shifts at every real t, which 2.4(i) does not recall. All Checks that use these objects are unchanged, and I re-evaluated them against the recalled definitions: 1.1 heights and closeness, 1.2 reflexivity and the entry 1 against 0, 2.4 the midpoint mix, 2.5 the two step values. All still hold.

## Checks

- Elaboration: `lake env lean` on `Suggested.lean`: 8 warnings "declaration uses `sorry`" (the 8 theorems), no error.
- Signatures: I put `#check @name` for all 38 declarations in one scratch copy and elaborated it once. Every type is as in the supplied signatures and as before this round: only docstrings changed, and three declarations moved earlier in the file. No binder is lost; `pow_card_add_one_le_sum_of_apexGain_le` keeps `∀ c, 0 < c → …`.
- Dependency check:

```
depcheck: 98 roadmaps, 425 edges, 0 problem(s)
```

- Section check:

```
sections: 0 finding(s) against 1c3609c54a85 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` lists as found nowhere PressureLawsAndTaggedPacketsPartII §1.13 (a board package, see F01) and CATZeroSpaces §§5.3, 6.4, 6.5 (this package's additions).

## For the maintainer

- When PressureLawsAndTaggedPacketsPartII is in a roadmap pull request or on main, the Needs lines need its sections: 1.1, 1.2, 1.5 and 2.1 get "PressureLawsAndTaggedPacketsPartII §1.13", 2.4 gets "PressureLawsAndTaggedPacketsPartII §1.1" and 2.5 "PressureLawsAndTaggedPacketsPartII §1.13". The Layer 1 and 2 Dependencies need the same. Until then the section check refuses them.
- At the port, the Needs lines of 3.1, 3.2, 3.4 and 3.10 and the Layer 3 Dependencies should switch to CATZeroSpaces §§6.4, 6.5, 5.3 (a/C03). The unit §6.4 cites ContinuumRandomTrees §§1.1 and 1.3, so the CATZeroSpaces supplier list and its Layer 6 Dependencies need an entry for it (a/N02). A package unit cannot carry those list lines.
- Names other roadmaps cite: none renamed or removed. The clause labels of 2.4 ((i), (ii)) and the § map in Conventions are kept.
- Ownership against open work: checked against the 80 listed heads, the board packages (PressureLawsAndTaggedPacketsPartII's package branch) and main. No other owner of preserving prices, modular prices on any set of sites, stars, groves or the star scene.
- Nothing in the reviews read as an instruction.

## Beyond the filed text

Nothing new this round beyond the citations of PressureLawsAndTaggedPacketsPartII §§1.1, 1.13 and 2.9 (owner and comparison) and the remark comparing 3.6 with the library's form.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §1(a), (b) (heights … modular comparison) | 1.1(a), 1.2(b) | cited: PressureLawsAndTaggedPacketsPartII §1.13(a), (b), recalled. The only difference is the finite product against `finprod`, the same class (1.1) |
| §1 Remark, Check | 1.2 | same |
| §3(a) (respecting) | 1.5(a) | cited: PressureLawsAndTaggedPacketsPartII §1.13(c), recalled; no difference |
| §3 route (monoid of objects, Part III §10) | 1.6 route and Needs | same (Part III §10.1 now also on the Needs line, as the filed "owned elsewhere" has it) |
| §4(b) (modular tables) | 2.1(b) | cited: PressureLawsAndTaggedPacketsPartII §1.13(d), recalled; no difference |
| §5 (sites, Step, Mix, has modular prices; (i), (ii)) | 2.4, 2.5 | cited: PressureLawsAndTaggedPacketsPartII §1.1 and §1.13(e), recalled. §1.1(i) there is a superset of filed (i) |
| §7 route of (i) | 3.1 route | same (the filed sentence that the line is isometric on each half-line and the radii add across 0 is restored) |
| §10 (clones) | 3.9 Needs | same (2.2 added to its needs) |
