# FIX-PKG-ResolutionInPositiveCharacteristicPartII~2

One review: REV-PKG-ResolutionInPositiveCharacteristicPartII (one finding, F01, called R01 in its tables; one small correction, C01; no format notes).

## F01 (P2) — applied

The finding is right. A denominator for (A, x) (§3.1) is any d ∈ K with d·C_e(f) ∈ A for all f ∈ A and all e, so d = 0 is one; 0 is homogeneous (§2.1: lead 0 = 0); and tilt_x(0) = W(0) = ⊥, so the strict inequality tilt_x(d) < W(d) fails at d = 0.

Changed, `packages/ResolutionInPositiveCharacteristicPartII/README.md`, §8.2, Check *Depth 0 is needed*: "every homogeneous denominator d for (A, (t³)) lies in (t², t³), as d = 1 fails, so x(d) < 0 and tilt_x(d) < W(d)" → "every nonzero homogeneous denominator d for (A, (t³)) is c·t^a with c ≠ 0 and a ≥ 2: d = d·C_0(1) lies in A, and a = 0 fails as C_0(t²) = t ∉ A. So x(d) = −a·ε < 0 and tilt_x(d) = a − a·ε < a = W(d)", with one sentence noting tilt_x(0) = W(0) = ⊥.

The repair the review suggests is the one made; its computation was redone (table below). Neither the definition of denominator nor the theorem of §8.2 changes: the frames of §8.2 carry nonzero denominators (§3.1, and the field `ne_zero` of `CartierFrame` in `Suggested.lean`).

**The pattern.** Searched the README for every other strict inequality or "every … denominator" claim over a class that contains 0: §3.1 (the Checks *A polynomial ring*, *A denominator is needed*: existence claims only), §3.6 (clause (b) asks a′ ∉ q, hence a′ ≠ 0; its Check names t², t³ and t² + t³), §4.2(a) ("a nonzero denominator"), §8.2 route steps 4–5 (denominators of frames, nonzero; d_F ∉ q), §8.4 (lists consist of nonzero elements), §1.2(b) (cuts, no zero issue), and the worked example (no strict inequality about denominators). None needs a change. `Suggested.lean` has no statement about possibly-zero denominators.

## Adversarial pass on the changed text

Setting of the Check: p = 2, k perfect, A = k[t², t³] ⊆ K = k(t), degree weight W, marks M = {t², t³}, p-basis (t³) of K, x = −ε·ord_t with ε a positive infinitesimal of 𝕍. Expansion f = c_0² + c_1²·t³, C_e(f) = c_e.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| depth of x | x = −ε·ord_t | x(t²) = −2ε, x(t³) = −3ε; depth = −max(−2ε, −3ε) = 2ε > 0 | Check's depth correct | none |
| d lies in A | any denominator d | 1 = 1²·(t³)⁰, so C_0(1) = 1 and d = d·C_0(1) ∈ A | holds | stated in the Check |
| homogeneous elements of A | degree grading on k[t², t³] | nonzero homogeneous: c·t^a, c ≠ 0, a ∈ {0, 2, 3, 4, …} | holds | none |
| a = 0 excluded | d = c ≠ 0 | t² = t²·1, so C_0(t²) = t; c·t ∉ A | not a denominator | stated in the Check |
| a ≥ 2 | d = t², t³ | C_e(t^m) for m ≠ 1: m even gives C_0 = t^(m/2), m odd ≥ 3 gives C_1 = t^((m−3)/2); t²·k[t] ⊆ A, t³·k[t] ⊆ A | both are denominators | none |
| strict inequality, d = c·t^a | a = 2, a = 3 | x(t²) = −2ε, tilt_x(t²) = 2 − 2ε < 2 = W(t²); x(t³) = −3ε, tilt_x(t³) = 3 − 3ε < 3 = W(t³) | holds for every nonzero homogeneous d | none |
| d = 0 (negative control) | d = 0 | 0·C_e(f) = 0 ∈ A, lead 0 = 0; tilt_x(0) = W(0) = ⊥, not ⊥ < ⊥ | excluded by "nonzero" | "nonzero" added, d = 0 named |
| non-homogeneous denominator | d = t² + t³ | lead = t³, tilt_x(d) = 3 − 3ε < 3 = W(d) | outside the Check's class (not homogeneous); §3.6 Check unchanged | none |
| depth 0 (contrast with the first Check of §8.2) | x = 0 on K^× | depth 0, x(t) = 0; tilt_x(t²) = 2 = W(t²) | equality, as §8.2 asserts at depth 0 | none |
| worked example, same frame | ((t³), t²) adapted to (tilt_x, tilt_x) | m(d) = g(d) trivially; tilt_x = (1 + x(t))·deg on A | consistent with the corrected Check | none |

## Checks run

- `lake env lean packages/ResolutionInPositiveCharacteristicPartII/Suggested.lean` from the pinned content checkout: success; three warnings, each "declaration uses `sorry`" (lines 219, 532, 557: the three headline theorems). No missing object file. `Suggested.lean` was not changed in this round, so the elaborated signatures of the scratch file `signatures.md` (42 declarations, none with a lost section binder) stand; no `#check @name` pass was needed.
- Dependency check:

```text
depcheck: 139 roadmaps, 687 edges, 0 problem(s)
```

- Sections check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## For the maintainer

- **C01 (two adders of one id).** Accepted as a remark; it asks for no edit. The ids the units carry are the next free ones on main at d72692a: DerivedDeRhamCohomology Layer 0 ends at §0.26, so §0.27; LocalFieldsRamificationPartII Layer 5 ends at the label 5.6, so 5.7; SaturationAndQuantifierElimination §3.5, DefectOfValuedFields §§2.7 and 8.5 likewise. ResolutionInPositiveCharacteristicPartV, earlier in the merge order, also adds DerivedDeRhamCohomology §0.27 (*p-bases of local rings and regularity over a perfect field*), and ValuationsOfOrderedFields adds LocalFieldsRamificationPartII §5.7 (*overrings and convex subgroups*). Whichever lands second renumbers its unit and its citations at the port. This README already cites Part V's DerivedDeRhamCohomology section by its title, never by "§0.27", so the two subjects stay apart. Citations here that follow the renumbering: every "DerivedDeRhamCohomology §0.27" (Conventions, §§3.1, 3.3, 4.2, 4.5, the Check of 6.2, the route of 8.2, the Dependencies of Layers 3, 4 and 8, the supplier contracts) and every "LocalFieldsRamificationPartII §5.7", in this README and in the DefectOfValuedFields units.
- No name that other roadmaps cite changed. No new construction was added, so ownership against open pull requests needed no new search.
- No untrusted text contained instructions.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §5(a), (b), statement | 3.5, 3.6(b), 8.2 | same: the statement of 8.2 is unchanged. The corrected Check (*Depth 0 is needed*) goes beyond the filed text and was never a filed statement. |

## Beyond the filed text

Nothing new this round. The corrected §8.2 Check was already in the package beyond the filed text.
