# FIX-PKG-ArithmeticTensorProductFormulaPartIX~3

This round answers the review REV-PKG-ArithmeticTensorProductFormulaPartIX~2 of the package at 0fe475d. The review has one finding, F01 (P2), which its summary also calls R01. It also has two small corrections, C01 and C02, and no format note.

Only `packages/ArithmeticTensorProductFormulaPartIX/README.md` changed, by one sentence (the first Check of 4.4, for C02). `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, `additions/` and `design/plan.json` are unchanged. C01 asks for no change before the port, and none was made.

## F01 (P2) — not actionable in this package: it needs ArithmeticTensorProductFormulaPartV placed before this roadmap in the merge order, or the family's ownership of three of its proofs moved; both are the maintainers' decisions

No file changed for F01. The *Needs:* line of 2.2 and the Dependencies of Layer 2 keep `ArithmeticTensorProductFormulaPartV 6.4`, `7.3` and `10.1` unsigned. The route, the Status line and the supplier contracts keep the signed forms §6.4(e), §7.3(iii) and §10.1. The review's line "Re-raised: F01" refers to the F01 of the first review, which the last repair marked "applied differently".

No edit of this package settles it, for four reasons.

- **Signing blocks the package, and nothing here can clear it.** I made a scratch copy with `ArithmeticTensorProductFormulaPartV §§6.4, 7.3 and 10.1` on both lines and ran the section check against main e3bd347.
  - It prints `UNRESOLVED: …README.md:219: ArithmeticTensorProductFormulaPartV §10.1: no roadmap has that name`, the same line for §6.4 and §7.3, and `sections: 3 finding(s)`. This reproduces the review's probe.
  - The worker's gate blocks on these lines (`section-needs`).
  - The check reads only main and the heads of open roadmap pull requests. Part V is neither: `roadmaps list` shows no roadmap pull request for it, and its design is board pull request 42388 (head 26bb703, label needs-review).
  - No wording of this README can make those three lines resolve.
- **Admitting Part V settles it by itself.** I made a throwaway clone of main e3bd347 with Part V's design README added as `TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md`.
  - On the same signed copy, the section check gives `sections: 0 finding(s)`.
  - Control: with `§10.9` in place of `§10.1` it gives `ArithmeticTensorProductFormulaPartV §10.9: not in the README`. So in the clone the check really reads Part V's ids.
  - I inserted Part V after ArithmeticTensorProductFormulaPartIV, its last supplier in the merge order, in a scratch copy of the order. The dependency check then gives `depcheck: 90 roadmaps, 379 edges, 0 problem(s)`.
  - Part V's *Needs:* lines cite no section of this roadmap. It names this roadmap only in its Downstream consumers and its Scope. So there is no cycle.
  - The clone has been deleted.
- **The in-package alternative would re-plan a sibling.** The review's other way is to state the three statements here, each in a section of its own. That would plan again what ArithmeticTensorProductFormulaPartV plans, against the binding principle that what another roadmap plans is imported by name and section, never planned again.
  - They are not supplier gaps. Part V's design states all three at head 26bb703 (table below), and none is special to this roadmap.
  - The filed text gives Part V as their route. Filed §2 reads "Route: Part V §10" for (B), "Part V §6(e)" behind (F) and "Part V §7(iii)" behind (S).
  - The siblings assign the same ownership:
    - ArithmeticTensorProductFormulaPartIV states (B) and names Part V as the place of its proof.
    - ArithmeticTensorProductFormulaPartVI leaves to Part V the meshes behind its hypothesis (M).
    - ArithmeticTensorProductFormulaPartVIII takes as a hypothesis the orientation class that Part V proves.
  - Moving the three proofs here would change ownership across five roadmaps, which is a decision about scope.
- **The review leaves the choice to people.** It names both ways and says that "which one is taken is not mine to prescribe". Its section "For the human reviewers" puts the order to them. Both design reviews and the first package review did the same.

When ArithmeticTensorProductFormulaPartV has a roadmap pull request (or is on main), sign the three citations on lines 219 and 260 as `ArithmeticTensorProductFormulaPartV §§6.4, 7.3 and 10.1`. The simulation shows that nothing else needs to change.

The cited ids, read at the head of Part V's design:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | ArithmeticTensorProductFormulaPartV 6.4 | board design, head 26bb703 | yes | "Meshes exist", (e): for k ≥ 1 with no flat over ℚ on ℝ^k, 𝒞_ℚ-meshes with 2^e ports and d routes, d^r ≤ 2^e, e ≥ s₀. Used at k + 1 where (F_(k+1)) fails, for (F) at k ≥ 1; status T1 there |
| 2.2 | ArithmeticTensorProductFormulaPartV 7.3 | board design, head 26bb703 | yes | "Valid frames", (iii): for k ≥ 1 with no flat over ℚ on ℝ^(k+1), η-valid frames of dimension k for every η > 0, which is the orientation class of ArithmeticTensorProductFormulaPartVIII §0.7. Used for (S) at k ≥ 2; T1 |
| 2.2 | ArithmeticTensorProductFormulaPartV 10.1 | board design, head 26bb703 | yes | "No trip at any scale given a flat": no trip at any scale of dimension k given (F_k); for k ≥ 2 the barrier class (B) of ArithmeticTensorProductFormulaPartIV §8.1. T1 given its 9.3 and ArithmeticTensorProductFormulaPartIII §§7.2(b) and 14.1 |

## C02 (small correction) — applied

Old (first Check of 4.4): "… to be at most P(2) = λ·ln|2|₂ = −λ·ln 2 < 0, for every price P at C: no lower reduction of C exists."

New: "… to be at most P(2) = λ·ln|2|₂ = −λ·ln 2 < 0. So clause (1) fails at every price P on Site at C, and C has a lower reduction only if it has no price on Site."

This takes the review's second wording. "Only if" is exact. If C has no price on Site, it has no law either, since a law is a probability measure on the prices. The empty maps then meet clauses (1)–(4).

The first wording would have named a price at C. That needs 3.1 at K = ℚ on Site, together with a matching of the scale λ, which the Check does not need. No other Check of the README draws a conclusion about existence from a clause that fails at every price (searched: "exists", "no price", "no lower").

## Adversarial pass on the changed text and on F01

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.4 Check, clause (1) at T = 2 (changed) | (ℚ, \|·\|₃), so O = ℤ_(3) and κ = 𝔽₃; C with \|·\|₂ at λ = 1 and λ = 1/2; one point, score 0 | ‖2‖₃ = 1 ≤ 1; 2̄ = 2 ≠ 0 in 𝔽₃; P↓(2̄) = 1·ln 1 + P↓(1) = 0; P(2) = λ·ln(1/2) = −0.693147 and −0.346574; 0 ≤ −0.693147 and 0 ≤ −0.346574 are both false | clause (1) fails at every price P on Site at C | conclusion reworded |
| same, the vacuous case | C with no price on Site | no price, hence no law; the maps P ↦ P↓ and L ↦ L↓ are empty, and clauses (1)–(4) hold vacuously | "only if no price on Site" is exact; it is in fact an iff | stated |
| same, control with the norm hypothesis | C with \|·\|₃, T = 2 | P(2) = λ·ln\|2\|₃ = 0; 0 ≤ 0 | holds, consistent with 4.4(i) | none |
| same, against 4.4(i) | the hypothesis of (i) at this C | \|·\|₂ is not the 3-adic norm of K, so (i) does not apply | no conflict with (i) | none |
| same, second sentence (unchanged) | T = 3 | \|3\|₂ = 1 although 3̄ = 0; near-end rate λ·ln\|3\|₂/a = 0, not −∞; in Lean the clause requires `red ∘ T ≠ 0` | the construction fails, as the Check says | none |
| 2.2 Needs, Part V signed (probe, not applied) | scratch copy at main e3bd347 | 3 UNRESOLVED "no roadmap has that name"; 3 findings. The README as it stands: 0 findings, and Part V is not in the list of roadmaps read | signing blocks the package | none (F01) |
| same, admission simulated | clone of e3bd347 plus Part V's design README; scratch order with Part V after Part IV | sections 0 findings; control §10.9 gives 1 finding ("not in the README"); depcheck 90 roadmaps, 379 edges, 0 problems | admission alone resolves the citations; no cycle | none (F01) |
| 2.2(c) route against Part V's clauses | (F) at k ≥ 1; (S) at k ≥ 2; (B) at k ≥ 2; k = 0 | 6.4(e) asks k′ ≥ 1, used at k′ = k + 1 ≥ 2; 7.3(iii) asks k ≥ 1, used at k ≥ 2; 10.1 holds at every scale of every dimension, used at k ≥ 2; at k = 0 no scale exists (10.1, Checks) | each hypothesis covers its use | none |

## Checks

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartIX/Suggested.lean`, run from the content checkout, exits with code 0. It prints exactly ten warnings `declaration uses 'sorry'`, at lines 700, 810, 828, 854, 966, 973, 981, 1020, 1028 and 1034 (the ten theorems). The file is unchanged this round.

**Binder check.** The file is unchanged, so I used the elaborated types the worker generated from it (its signature listing, from `#check @name` on all 94 declarations) and compared them with the README.
- The four declarations flagged are the same as last round: `pad`, `groupAlong`, `placeAlong` and the top-level `mapCoeff`, each with `[Field A]` dropped. They are reindexings of coordinate tensors and a map of coefficients, they need no field, and no README statement asks for one. Nothing changed.
- The one "elaboration error" in that transcript, the unknown identifier `TauCetiRoadmap.ArithmeticTensorProductFormulaPartIX.at` at line 1064, does not come from the file. The extraction tool reads the docstring words "class at each site" (line 295) as a declaration. The file itself elaborates with exit code 0.

**Dependency check** (the brief's command), on the edited README:

```text
depcheck: 90 roadmaps, 378 edges, 0 problem(s)
```

The output has no UPWARD, CYCLE or moved line.

**Section check** (the brief's command), on the edited README:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); ArithmeticTensorProductFormulaPartVII (#8104 at bb06fbe); ArithmeticTensorProductFormulaPartVIII (#8092 at e7bb34d); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against e3bd3471b15a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Supplier additions.** `additions.package_problems` on the package gives `[]`.

**Leads.** The citation tool reports 13 leads.
- One cross-roadmap citation is found nowhere: ArithmeticTensorProductFormulaPartV §6.4, at line 206. This is true, and it is the subject of F01.
- Twelve Lean names are found nowhere: `CoeffFamily.DenseAtInfinity`, `Law.isGood_of_arch_eq_false` and the rest. All of them are namespaced declarations of this roadmap's own `Suggested.lean`.

The overlap tool's lead that ArithmeticTensorPrices §8.6 is defined "only by an open revision" is the collision of C01. The §8.6 cited here is this package's own unit.

## For the maintainer

- **Order.** The headline 2.2(c) uses ArithmeticTensorProductFormulaPartV §§6.4(e), 7.3(iii) and 10.1. Part V is a board design (board pull request 42388, head 26bb703) and is in no merge order. Placed after its last supplier, ArithmeticTensorProductFormulaPartIV, it would come before this roadmap. Once it has a roadmap pull request, sign the three citations on lines 219 and 260; the simulation above shows that nothing else changes. The alternative is to move the three proofs into this roadmap, which would change ownership across Parts IV, V, VI, VIII and IX. Either way, it is your decision.
- **C01.** If ArithmeticTensorProductFormula (roadmap pull request 7719, which adds §§8.6–8.7 to ArithmeticTensorPrices) merges first, the Hölder unit becomes §8.8 at the port. Its citations here (lines 32, 468, 519, 744 and 853) follow it then.
- **Names and ids.** No Lean name and no section id changed.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §4 reduction at a nonarchimedean tariff | 4.4, first Check | same statement; one Check, beyond the filed text, reworded (C02) |

Filed §2 is not touched. Its citations of Part V ("Part V §10", "§6(e)", "§7(iii)") stand at 10.1, 6.4(e) and 7.3(iii), signed in the route, the Status line and the contracts. On the *Needs:* line and in the Dependencies they are unsigned, because the section check refuses the signed form while Part V has no roadmap pull request (F01).

## Beyond the filed text

- The reworded conclusion of the first Check of 4.4: clause (1) fails at every price on Site at C, and C has a lower reduction only if it has no price on Site.

## Doubts about the filed text

None new.
