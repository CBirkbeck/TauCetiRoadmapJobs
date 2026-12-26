# FIX-DESIGN-ObstructionToMixingPartII~2

Repair of the design after REV-DESIGN-ObstructionToMixingPartII. The review is the only one, so findings are named by their plain ids (F01–F03; the review's own Summary calls them R01–R03). Edited: `packages/ObstructionToMixingPartII/design/README.md` (10 lines) and `design/plan.json` (two strings). `sources.toml` is unchanged.

## F01 (P2) — applied

Correct: the reversed law gives scalar(b)∘scalar(a) = scalar(a), scalar(a)∘scalar(b) = 0. Conventions witness: "the reversed law would ask scalar(a) = scalar(b)∘scalar(a) = 0" → what each law gives, "the two hold together only when scalar(a) = 0", plus the transpose model (scalar(a) = E₀₁ ≠ 0). Same repair in the 1.1 Check and plan test `composition_order`; no other occurrence.

## F02 (P2) — applied

Correct: 4.16(c) and 4.21(b) bound stake = sh/(2·#shares); doubling breaks Close(s^450) (log 2 > 2·s^450). Summary headline: "The share fraction … loses share fraction at most A^(−100)" → "The stake of the nodes of a board, half their share fraction, … loses stake at most A^(−100)"; first paragraph "the share fractions" → "the stakes, half share fractions".

## F03 (P2) — applied

Correct: pinned Tau Ceti has no length categories, stocks, Ready or activation problems (grep). "Formal statements" rewritten in Part I's form: no roadmap import; every headline named not statable with its missing carrier (Ready; stocks, stages, media; internal types); the file states no theorem; 1.2, 1.3(d), 4.17(a) are calculus lemmas, README only. Plan 4.21 "(in the Lean file: …)" reworded.

## C01 (small correction) — applied

The 2.10 Check title "Two colours, one cell" → "Two slots, one colour". Its body is unchanged. The plan test `shared_colour` already said this.

## C02 (small correction) — applied

The 4.16 Check "The coin from below" loses its unused supposition. It now reads: Σ_s stake(scene s) = 1/2 over at most A² boards, with stake(scene s) ≤ 2·coin, so 1/2 ≤ A²·2·coin, that is coin ≥ 1/(4A²) ≥ 1/A³ (A ≥ 4).

## N01 (format note) — applied

Two phrases about the filing are dropped:
- "and the status stays as the filing gives it" (Conventions, statuses);
- "; they are stated here as filed" (Scope and ownership).

The Scope sentence still says where 1.2 and 4.17(a) belong. The third sentence ("is to import …") went with the rewrite under F03.

## N02 (format note) — applied

Added one sentence to the Conventions bullet "Letters": a section's own binding holds there. H: tag 0, a real in 1.6, the layer count (2.8, 3.12, Layer 2 Examples); M: a pack in 1.7; N: a real in 1.7; κ: in 1.5 and 3.11; w: n^100 only in 2.9. Each use located by grep; no renaming.

## Checks run

**Dependency check** (`gate --candidate … --only ObstructionToMixingPartII`):

```
candidate: ObstructionToMixingPartII is not in the merge order yet; checked as if placed after ObstructionToMixing (the intake inserts it when its design is accepted)
depcheck: 153 roadmaps, 794 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

**Section check** (`gate --sections …`): exit 1, with 92 lines:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
sections: 90 finding(s) against a3f6194172bc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: HyperfiniteLengthCategories §2.4: no roadmap has that name
…
```

All 90 lines are "UNRESOLVED … no roadmap has that name", the same set the review counted:

| Roadmap | Lines |
| --- | --- |
| ObstructionToMixing | 47 |
| SimultaneousArithmeticRealization | 34 |
| HyperfiniteLengthCategories | 4 |
| HyperfiniteLengthCategoriesPartII | 1 |
| HyperfiniteLengthCategoriesPartIII | 4 |

These roadmaps exist only as board designs, not in the content repository, so these lines are false positives for a design and the repair adds none. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

**Plan validator** (`design.validate_plan`): `[]`. The design summary still reads "4 layers, 22 targets, 51 tests, 0 gaps".

**Lean:** a design has no `Suggested.lean`, so there is nothing to elaborate or `#check`. The README's backticked names are all Mathlib declarations (`PartialEquiv`, `finsum`, `Nat.ceil`, …), which agrees with a Lean file that declares no theorem. When the package is written, the gate refuses a file with no import line, so it must keep at least one Mathlib import.

**Sources:** nothing fetched. `sources.toml` is unchanged.

**Ownership:** the repair adds no construction, so there is nothing to check against open pull requests.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions witness, order of a product | a = E₁₀, b = E₀₀ on two slots of one colour | mul(a,b)(z,x) = a(z,0)b(0,x) = [z=1][x=0] = a; mul(b,a) = b(0,0)a(0,x) = 0 | holds | F01 |
| Stated law on (a, b) | scalar(0) = 0 by additivity at 0 + 0 | scalar(a)∘scalar(b) = scalar(a); scalar(b)∘scalar(a) = 0 | holds | F01 |
| Reversed law on (a, b) | transpose model on ℤ² | aᵀ = E₀₁, bᵀ = E₀₀; bᵀaᵀ = E₀₁ = scalar(a) ≠ 0; aᵀbᵀ = E₀₁E₀₀ = 0 | reversed law holds and scalar(a) ≠ 0; the stated law fails (needs E₀₁E₀₀ = E₀₁) | F01, Check distinguishes |
| "both hold only when scalar(a) = 0" | both laws assumed together | scalar(a) = scalar(a)∘scalar(b) = 0; conversely scalar(a) = 0 gives 0 = 0 for all four | holds | F01 |
| Summary, stakes vs 4.16(c) | stake vs share fraction 2·stake | Close(s^450, stake, scale·price) and coin/2 ≤ stake ≤ 2coin as in 4.16(c); for 2·stake: coin ≤ sh/#shares ≤ 4coin; both Close would need log 2 ≤ 2s^450 ≤ 2·10^(−2700) | headline now equals 4.16(c) | F02 |
| Summary, lost stake vs 4.21(b) | suite regular at ν(s) | stake(lost S) ≤ A^(−100), as in 4.21(b) | equal | F02 |
| 4.16 Check, coin from below | A = n^500 at n = 2^40 | 1/2 = Σ_s stake ≤ A²·2coin ⇒ coin ≥ 1/(4A²); 4A² ≤ A³ ⇔ A ≥ 4, and A = 2^20000 | holds | C02 |
| 2.10 Check title | two stage slots, same batch layer, board, grid cell | one cell ⇒ one colour (colours are cells) | title matches body | C01 |
| Letters sentence, H | grep for standalone H | H = tag 0 (lines 35, 310, 357); \|H\| ≤ 1 in 1.6 (lines 211, 229); layer count in 2.8 (288, 294, 305), 3.12 (399, 409), Examples (362) | accurate | N02 |
| Letters sentence, M, N, κ, w | grep | M a pack in 1.7, M_k in 1.3(d) route; N real with #D·N ≤ s^(−10) in 1.7(b); κ in 1.5 and 3.11; w = n^100 only in the 2.9 Checks; w a triple in 4.16(b); widths elsewhere | accurate | N02 |
| Formal statements: carriers absent at the pins | Tau Ceti grep | `LengthCategor`, `Hyperfinite`, `Stock`, `Ready`, `ActivationProblem`: 0 relevant hits (only `Filter.Germ` files) | not statable | F03 |
| Formal statements: 4.21(d) existence form | (d) gives suite(f) regular at ν(s) with lost stake ≤ A^(−100) | ∃ S regular at ν(s), stake(lost S) ≤ A^(−100), with witness suite(f) | holds | F03 |

## Beyond the filed text

- The transpose model as a witness that tells the order of a product from its reverse (Conventions, 1.1 Check).
- The Conventions sentence on letters bound inside one section.
- The rewritten plan of the Lean file: no headline is statable at the pins, and the carrier each one lacks.

## Filed text

None of the filed sections is touched. The changes are to the Summary, the Conventions, three Checks and one Scope sentence. Filed §§16 and 21 are not changed: the Summary now states them with their own quantity (the stake).

## Notes for the maintainer

- SimultaneousArithmeticRealization is cited in 19 sections. It is on neither the merge order nor the content repository's main, and its design is still under review on the board (`packages/SimultaneousArithmeticRealization/reports/REV-DESIGN-SimultaneousArithmeticRealization~2.md`). The dependency check reports 0 problems. This roadmap's place in the order should follow that design once it is accepted. This is the review's first question; nothing in this package changes for it.
- The review's second question: HyperfiniteLengthCategories §2.4(c)–(d) forms internal types as fibres over germs of type families, represented by families y(s) ∈ α(s). So ★Stock(d) over an internal environment's d is the dependent reading, and 1.1 agrees with it. No edit was needed.
- No name or section id that other roadmaps cite was changed.
- The package's `Suggested.lean` will hold only a module docstring and imports.
