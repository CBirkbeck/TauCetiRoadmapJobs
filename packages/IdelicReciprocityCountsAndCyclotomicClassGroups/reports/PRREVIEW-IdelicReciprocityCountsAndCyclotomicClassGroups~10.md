# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3298 at c985849)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of 18 changed lines since `7660caf`, with the pull request's title and description read against this head. Accepted, with no findings: the chain of indices in 11.2 (c) and in its route is now stated "as cardinals" and holds in the instance that refuted the other reading (`ℓ ≤ ℓ ≤ ∞`), the two other changes only rejoin code spans, and the description now names this roadmap's new supplier and the new reading of 5.2 (c). One small correction (the description's list of newly cited sections omits ClassFieldTheory §13.1) and one format note, neither blocking; the scope of the family's main source is left to the human reviewers.

## C01 — The description's list of sections of existing suppliers cited for the first time omits ClassFieldTheory §13.1

The description says of this roadmap: "Its new text also cites, by number and for the first time, sections of existing suppliers: ArithmeticGaloisDuality (…) and ProfiniteCohomology (…)". The head also cites ClassFieldTheory §13.1 (the Hilbert class field) in 11.3, on its *Needs:* line and in the supplier contracts (lines 2134, 2140, 2207, 2287); the README at the merge base `30bd232` names ClassFieldTheory "Layers 10–13" but no §13.1. ClassFieldTheory is an existing supplier, so no supplier is unstated; the sentence would be complete with "…, ClassFieldTheory (§13.1, in its 11.3) and ProfiniteCohomology (…)".

## N01 — Layer 11 uses the letter `A` for unrelated objects

Unchanged since the previous review: in 11.1 (line 1990) one sentence writes `A_v` for the place of `Ω` and for the group `L_v ∩ Z¹(D_{A_v}, M)`, as 4.5 does; in 11.2 and in the table of symbols (line 138) the images of `H¹_f` are `A` and `A′`, while `A` elsewhere is a place of `Ω`. Another letter for the images (say `𝒜`, `𝒜′`) would remove the clash.

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report, of `7660caf`, had no finding (no R01). Its small corrections and format note at this head:
- C01 (chain of 11.2 (c)) — repaired: "`[S : S ∩ q(Z_f(L))] ≤ [A′ : H̄] ≤ [Z_f(L′) : H ∩ Z_f(L′)]` as cardinals" (line 2113), and "at most `[Z_f(L′) : H_f]` as cardinals" in the route (line 2080).
- C02 (SelmerBoundsForAnticyclotomicTwists §6.2 (b) restates 11.2 (a)) — not repaired: deferred (D01); that section is unchanged since `7660caf`.
- C03 (description silent on this roadmap's suppliers) — repaired: the description now has "IdelicReciprocityCountsAndCyclotomicClassGroups gains one supplier, on main: PadicHodgeRegulators (§§1.5, 1.6) … Its 5.2 (c) now reads an infinite index as `0`"; one section is missing from its list (C01 above).
- N01 (the letter `A`) — not repaired: written again as N01.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 11.2 (c) chain, "as cardinals" (changed) | `K = ℚ_ℓ`, `ℓ` odd, `L = ℤ_ℓ`, `L′ = ℤ_ℓ(1)`, `m = 1`, `H = 0`, `S = Hom(Γ, 𝔽_ℓ)` | `[S : S ∩ q(Z_f(L))] = ℓ²/ℓ = ℓ`; `[A′ : H̄] = #A′ = ℓ`; `[Z_f(L′) : 0]` infinite (rank 2): `ℓ ≤ ℓ ≤ ∞` | holds |
| 11.2 (c) chain, finite case | same, `H = Z_f(L′)` | `H̄ = A′`, so `[A′ : H̄] = 1`; `S` annihilates `A′`, classes in `A`, `S ⊂ q(Z_f(L))`: `1 ≤ 1 ≤ 1`, each divides the next | holds |
| Route of 11.2 for 5.2 (c) (changed) | general | `Z_f(L′)/H_f → A′/H̄` is onto, so `#(A′/H̄) ≤ #(Z_f(L′)/H_f)` as cardinals, also when the right side is infinite | holds |
| 5.2 (c) with 11.2 (c) | `H = 0` | last index infinite, read `0`; `ℓ` divides `0`: 5.2 (c) asserts nothing, as 11.2 (c) says; no clash with the chain, now cardinal | holds |
| 1.5 (a) (code spans rejoined) | `ℚ(√−5)`, `h = 2`, `a = ι_𝔭(ϖ)`, `𝔭 ∣ 2` | `d(a²) = 𝔭² = (2)`, so `a² ∈ 2·U^∅ ⊂ K^×·U^∅` | holds |
| 2.2 (b) (code spans rejoined) | `K = ℚ`; `x = −1`, `x = 2`; `χ(c) ≠ 0` | `Art(−1) = c`: `χ ≠ 0`, `N(−1) = −1 < 0`; `Art(2) = 1`: `χ = 0`, `N(2) > 0` | holds |
| Citations of CrystallineRepresentationsAndKisinModules §7.5 (a), (b) (changed there since `7660caf`) | 11.2, lines 2092–2096 | 7.5 (b) at this head: `0 → B¹ → Z_f(T) → H¹_f(K, T) → 0` over `ℤ_p`, rank `rk T − dim H⁰ + dim H¹_f`; equals 11.2 (c)'s `d − dim H⁰(K, V) + dim H¹_f(K, V)` | holds |

The rows for the untouched statements stand as in the previous review, of `7660caf`.

- Changed passages: 3 hunks read (1.5 (a), 2.2 (b), the route and statement (c) of 11.2); no statement of Layers 1–10 changes its content.
- Cross-roadmap citations resolved again at this head: CrystallineRepresentationsAndKisinModules §§4.1, 4.2, 7.2, 7.3, 7.5 (lines 876, 930, 1645, 1725, 1827 of its README; 7.2 and 7.5 changed since `7660caf` and still state what is cited); GaloisRepresentationsOfUnitaryEigenforms §§9.2, 10.7 (lines 1614, 2039); SelmerBoundsForAnticyclotomicTwists §6.2 (line 1612, unchanged).
- Description against the head: the supplier line for this roadmap checked item by item against the README at `30bd232` and at the head (PadicHodgeRegulators absent at the base, cited at lines 1070, 2044–2058, 2123, 2295; ArithmeticGaloisDuality §R02.5.1 alone cited at the base; ProfiniteCohomology by layers only at the base); the title's count of 22 roadmaps equals the folders the pull request changes; the summary line for Layer 11 matches the headings 11.1–11.3.
- Record: the README at `30bd232` has 10 layers; the head keeps all 10 and adds Layer 11; no heading removed.
- Library: `Suggested.lean` is unchanged and declares nothing (all five headlines are named in its docstring as not statable); `lake env lean` on it: no output, exit 0. No declaration to probe or to compare by `#check`.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`.
- Changes outside the folder: none outside the 22 roadmap folders of the family.
- Overlap check: read ArithmeticGaloisDuality, EulerSystemsCyclotomicMainConjecture, GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists; nothing shared by the changed passages; the owners stand as in the previous review (the cup criterion 11.2 (a): this roadmap, D01).

Source independence: changed passages only; the diff adds the words "as cardinals" twice and rejoins two code spans, so there is no passage to compare with a source (0 passages, 0 sources); largest share [ShortProof], 42 of about 145 locators, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 11 states the route's counts in the standard theory: the Greenberg–Wiles formula (via ArithmeticGaloisDuality §R02.5.1), the Bloch–Kato local conditions (Bloch–Kato 1990, via PadicHodgeRegulators §§1.5–1.6), local Tate duality (Milne 2006) and Hilbert class fields; the roadmap serves the family's route to the Riemann hypothesis for Dirichlet `L`-functions. Rests on the README and the cited roadmaps.

## Not verifiable

- Serre, *Galois Cohomology* (1997), II §5.2 Thm 2 and §5.7, cited for the origin of 11.2: no legal open copy; not read (untouched text; as in the previous review).
- The seeded sample of sources falls in no changed passage, so no source locator was opened in this round.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions. Layer 11 itself rests on published theory.
- Not tested: the wording and arrangement of the roadmap were not compared with [ShortProof] in this round or the previous one; the added layer has no counterpart in it.
