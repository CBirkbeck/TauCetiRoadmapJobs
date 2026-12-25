# FIX-PKG-SimultaneousArithmeticRealizationPartIII~2

One review (`REV-PKG-SimultaneousArithmeticRealizationPartIII`, of ddbf61d) with one finding, F01 (P2), five small corrections C01–C05 and three format notes N01–N03. In its first paragraph the review calls the finding "R01" twice. That is the same finding as F01.

## F01 (P2) — applied

Checked against OAI26lib `ANG/Spill/Dress.lean`, private lemma `one` (extraction lines 49–95). The lemma first handles a constant coordinate (`by_cases n : ∀ u v, x u = x v`, with y = z = 0 and `g.H_zero n`). Otherwise it derives `1 ≤ w` (`bw`, lines 65–72), takes `q := ⌈w*H^2⌉₊`, and proves `w*H^2 ≤ q ≤ w*H^2 + 1 ≤ w*H^3` (lines 73–79) and `2*w < w*H^2` (line 85). `dress` applies `one` coordinate by coordinate with the side `w·e^(width i)` (lines 110–113).

The old route sentence is false at w = 0.1, η = 2: ⌈0.4⌉ = 1, which is more than 0.8. At w = 0 it gives a modulus of 0.

Change, 2.10, route of (g). Old: "Per coordinate, with the modulus ⌈w·η²⌉ ≤ w·η³, (e) and (b); …". New: coordinate by coordinate with w_i = w·e^(width i). A constant coordinate takes y_i = z_i = 0: zero is crisp (2.5) and live (ActivationOfProjectedProducts §3.8(d)), and the entropy is 0 (ActivationOfProjectedProducts §4.11(c)). Otherwise w_i ≥ 1 and q = ⌈w_i·η²⌉ satisfies 2w_i < w_i·η² ≤ q ≤ w_i·η² + 1 ≤ w_i·η³. Then (b) and (e) apply, and the entropies add over coordinates (§4.11(c)).

Both supplier citations are already in 2.10's Dependencies entry.

Pattern. 3.17, item 7 ("a modulus ⌈w·η²⌉ per split") is a comparison with the manuscript and states nothing false. As the review says, it reads with the same case split. Unchanged. No other route uses the modulus.

## Small corrections and format notes

- **C01, applied.** `credit_floor` is deleted from `Suggested.lean`, which now states nothing; its docstring names the three headlines that cannot be stated at the pins and what each lacks. Other README changes:
  - The credit floor leaves the Summary's list of headline theorems.
  - The name `credit_floor` leaves the label of 1.2(f). 1.2(f) stays a README target, unchanged.
  - The Conventions bullet "Formal statements" now says the Lean file states nothing, and that the credit floor can be stated from Mathlib alone but names none of the roadmap's objects, so it is not a headline.

  The `import Mathlib.Basic.Real.Basic` line stays, because the gate refuses a module file with no import. No roadmap on main, in an open pull request or in a board package cites `credit_floor` (`roadmaps grep --fixed credit_floor`: no match).
- **C02, not applied.** The review itself says this cannot be repaired inside the package. Rerunning `roadmaps list` confirms that ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII are still on neither main nor an open roadmap pull request. Their sections stay in the Dependencies paragraphs, in signed form. The port moves them onto the *Needs:* lines.
- **C03, applied, and the pattern repaired.** PressureLawsAndTaggedPackets §1.6 ("Reads, tests and recoverability", at #7656 4300cfd) is added in three places:
  - The *Needs:* lines and Dependencies entries of 1.3, 1.4, 2.9 and 2.10, as asked. It is also added to 2.11 (the dye property quantifies over an exact test X) and 3.15 (whose statement uses exact(0, χ) + exact(0, φ)).
  - The contract "From TauCetiRoadmap.PressureLawsAndTaggedPackets", as §1.6 (reads, exact reads at a depth, tests, retiming and pull-back).
  - The Conventions, which named solid(X) without defining it. §1.6 does not define it, so the Conventions now define it as in ActivationOfProjectedProducts' Conventions: each probe read (d, ℓ, g) is replaced by exact(d, g).
- **C04, applied.** 2.12(d) now reads "…gives a clear (K, T, r, w) letter x ∘ sym_ζ under WAPI, for F Galois; and y … gives a flake y ∘ sym_ζ on K". This matches filed §12(d) and the library: in `ANG/Paint/Seat.lean`, `Clear.seat` carries `[WAPI] [IsGalois ℚ E.K]` (line 45), and `Flake.seat` carries the traffic only (line 55). Haze passes along carrying without WAPI (2.5(b)). The other "under WAPI, for F Galois" clauses (2.7(c), (d), 2.12(c)) are scoped to their own sentence. The Conventions list "2.12(c)–(d)" stays true.
- **C05, applied with one difference.** The review says that SimultaneousArithmeticRealizationPartV, ActivationOfProjectedProductsPartIV and SimultaneousFeasibilityOfPrices have no design or roadmap text. Each in fact has a board submission: a design at board PR #45024, a design at #44439, and a package at #45183. None of them is on main or in an open roadmap pull request.
  - SimultaneousArithmeticRealizationPartV and ActivationOfProjectedProductsPartIV now read "planned": in the Summary ("stated in its planned Part V"), in Scope and ownership, and in the two Conventions sentences that name the bank arena.
  - For the wallet bank and the inventory theorem the text exists in an open pull request: SimultaneousFeasibilityOfPricesPartII §0.12(e) (wallet banks, a section that says it belongs in SimultaneousFeasibilityOfPrices Layer 3) and §5.17(e) (the inventory theorem), at #8496 2c424ca. The filed owner, SimultaneousFeasibilityOfPrices, is kept. Its board package states the wallet bank at §3.12(e), matching the filed "§12(e)". The README now adds "stated in SimultaneousFeasibilityOfPricesPartII §0.12(e)" (Words with other meanings) and "…, stated in SimultaneousFeasibilityOfPricesPartII §§0.12(e) and 5.17(e)" (Scope), so a reader can find the text.
- **N01, applied.** `Matrix.exists_nonneg_mulVec_eq_iff` in the ConvexAnalysisAndDuality contract. At the pin it is in `namespace Matrix` of `TauCeti/Geometry/Convex/Cone/Farkas.lean`.
- **N02, applied.** The contract for `geometric_hahn_banach_compact_closed` now says "real locally convex topological vector space". At the pin the section variable `[LocallyConvexSpace ℝ E]` is at `Mathlib/Analysis/LocallyConvex/Separation.lean` line 194, above the declaration at line 198.
- **N03, applied.** 3.17 items 3 and 4 now read "The paragraph after it (pp. 196–197), the domination …" and "The paragraph after that (p. 197), monotonicity for ordinary recipes …". OAI26TSF lines 9773–9786 ("Moreover, the test values in the arena dominate …", from p. 196 onto p. 197) and line 9787 ("Monotonicity for ordinary recipes extends …", p. 197) are paragraphs of their own after "Realization" (line 9769).

## Answers to the review's questions for the author

- **1.3, n = m + 2.** Yes. OAI26lib `LX/Prefix.lean` has `abbrev n := τ.rows.length + 2` (extraction line 138), and `LX/Price.lean` has `far = fast (τ.rows.length + 2)` (line 107). The README's n = m + 2, with m the number of rows, agrees.
- **2.11(a), WAPI.** `ANG/Spill/Dyed.lean` declares `variable [Spectrum.WAPI]` (extraction line 24) above `dyed` (line 89), with `[PrismAPI] [IsGalois ℚ E.K] [Nonempty ι]` at line 85. WAPI is a hypothesis of `dyed`, and it is also needed for the estate, so the README's hypothesis is right.

## Checks

- **Elaboration.** `lake env lean packages/SimultaneousArithmeticRealizationPartIII/Suggested.lean`, run from the content checkout: exit 0, no messages. The file declares nothing, so there was no `#check @name` binder check to run. `signatures.md` listed one declaration, `credit_floor`, and it is deleted.
- **Dependency check** (`gate --depcheck … --movable`):

      depcheck: 129 roadmaps, 613 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
      sections: 0 finding(s) against f285bc17e7ae (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Citations** (`roadmaps resolve`): the same four leads as before: ActivationOfProjectedProducts §4.11, ActivationOfProjectedProductsPartII §4.15, SimultaneousArithmeticRealization §3.15 and SimultaneousArithmeticRealizationPartII §2.5. Those four roadmaps exist only on the board (C02). The new citations PressureLawsAndTaggedPackets §1.6 and SimultaneousFeasibilityOfPricesPartII §§0.12(e) and 5.17(e) resolve. Lean names found nowhere: none.
- `design/plan.json`, `additions.json`, `sources.toml` and `metadata.toml` are unchanged. No gate failures were listed for this round.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.10(g), new route, constant case | w = 0; w = 0.1, η = 2, width 0; #A = 0 | w_i = 0 or 0.1: every value of x_i is 0, so y_i = z_i = 0 and H(x_i) = 0 ≤ spillage(Λ, η) = (2Λ + 8)/η ≥ 0; #A = 0: empty product, H = 0 ≤ 0 | true | route rewritten |
| 2.10(g), new route, modulus | w_i = 1, η = 2; w_i = 1.5, η = 2.5 | q = ⌈4⌉ = 4: 2 < 4 ≤ 4 ≤ 5 ≤ 8, \|x_i\| ≤ 1 = 4/4, log 4 = 1.386294 ≤ log 8 = 2.079442 ≤ Λ; q = ⌈9.375⌉ = 10: 3 < 9.375 ≤ 10 ≤ 10.375 ≤ 23.4375 | true; in general w_i·η³ − w_i·η² = w_i·η²(η − 1) ≥ 1 | route rewritten |
| 2.10(g), fit of y | w_i = 1, η = 2 | 0 ≤ minus < q = 4 ≤ w_i·η³ = 8, so y fits T with side w·η³ | true | none |
| 2.12(d), flake of a seat | traffic, no WAPI, F not Galois | haze passes along carrying (2.5(b), no WAPI); `Flake.seat` takes only `Traffic` | the flake clause needs neither hypothesis | hypotheses moved to the clear clause |
| 2.12(d), clear letter of a seat | F not Galois | lit needs the tag rule through Carries (2.7(d), under WAPI, F Galois); `Clear.seat` carries `[WAPI] [IsGalois ℚ E.K]` | the hypotheses are needed | kept on that clause |
| PressureLawsAndTaggedPackets §1.6 citations | 1.3, 1.4, 2.9, 2.10, 2.11, 3.15 | each statement uses exact(d, f), X@0 or an exact test (1.3(b), 1.4(b), 2.9 opening, 2.10(d), 2.11(b), 3.15 opening); §1.6 defines reads, exact reads at a depth, tests and retiming | citations cover the use | added |
| solid(X), Conventions | X = exact(d, g); X = a probe read (d, ℓ, g) | solid(exact(d, g)) = exact(d, g); solid((d, ℓ, g)) = exact(d, g); a definition that dropped probe reads would make solid(X) = 0 for a pure probe test, against ActivationOfProjectedProducts §3.7's validity, which asks Limit(cold, solid(T)@0, 0) | as ActivationOfProjectedProducts' Conventions | definition added |

## For the maintainer

- `credit_floor` is gone. No other roadmap or package cites it. No id of this roadmap changed. SimultaneousArithmeticRealizationPartIV (#8832) cites 1.4(a), 2.7(c), 3.13(a), (b) and 3.16, which are unchanged.
- C02 remains for the port: once ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII have text on main or in an open pull request, the Dependencies entries move onto the *Needs:* lines, and the Conventions bullet "Needs lines and Dependencies" is deleted.
- Ownership against open pull requests was checked for the new citations only: PressureLawsAndTaggedPackets §1.6, and SimultaneousFeasibilityOfPricesPartII §§0.12(e) and 5.17(e). No new construction is owned here.

## Beyond the filed text

- 2.10(g): the route case split (constant coordinates; w_i ≥ 1 otherwise) with the chain of inequalities for the modulus.
- Citations of PressureLawsAndTaggedPackets §1.6 on six *Needs:* lines, in their Dependencies entries and in the supplier contract; the definition of solid(X) in the Conventions.
- Locators SimultaneousFeasibilityOfPricesPartII §§0.12(e) and 5.17(e) beside the filed owner SimultaneousFeasibilityOfPrices.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §10 (short integer representatives), route of (g) | 2.10, route (g) | corrected: F01. Filed: "(g) T2: per coordinate, modulus ⌈wH²⌉ ≤ wH³, (e), crispness of fresh pads (§5(d)) carried by the estate's traffic". New: constant coordinates take y = z = 0; otherwise w_i ≥ 1 and q = ⌈w_i·η²⌉ ≤ w_i·η³. The statement of (g) is unchanged. |
| §10, *Needs:* | 2.10 | reworded: PressureLawsAndTaggedPackets §1.6 added (C03) |
| §§3, 4, 9, 11, 15, *Needs:* | 1.3, 1.4, 2.9, 2.11, 3.15 | reworded: PressureLawsAndTaggedPackets §1.6 added (C03); statements unchanged |
| §12(d) | 2.12(d) | same: the scoping "(under WAPI, K Galois)" on the clear-letter clause alone is restored as filed (C04) |
| §17, items 3 and 4 | 3.17, items 3 and 4 | reworded: "The paragraph after it (pp. 196–197)" and "The paragraph after that (p. 197)" for the filed "The paragraph's" and the bare "Monotonicity" (N03; slip in the locator) |
| Notation paragraph ("a bank arena is ActivationOfProjectedProductsPartIV §1(d)'s, a wallet bank SimultaneousFeasibilityOfPrices §12(e)'s") | Conventions, Words with other meanings | reworded: ActivationOfProjectedProductsPartIV "planned" (C05); SimultaneousFeasibilityOfPrices kept as owner, with the place its text now stands (SimultaneousFeasibilityOfPricesPartII §0.12(e)) |
| Opening paragraph (end goal: the realization theorem of SimultaneousArithmeticRealizationPartV) | Summary | reworded: "its planned Part V" (C05) |
