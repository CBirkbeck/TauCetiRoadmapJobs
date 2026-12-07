# Review of ZeroFreeRegionsAndPrimesInShortWindows (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 359 changed lines since `c5393aa`. The folder's two files are the same as at the head the previous review read, so I checked again that every supplier section the changed passages cite still stands on `main` and says what is used, recomputed the route of 2.2 (b), 4.1 (d) and 4.2 (b), reopened the Mathlib declarations at the pin and elaborated `Suggested.lean`. There is no finding. The four small corrections of the previous review (two sentences that misstate what rests on what, a letter used twice in the route of 2.2, and the description's silence on Layer 4) and its four format notes, two of them in untouched text, are not yet taken up and are written again; none blocks. Three points are left to the human reviewers.

## C01 — The overview says that only 2.2 (b) passes through the published theorems, but 2.2 (c) does too, through (b)

A reader who wants to know which statements of Layers 1–3 now depend on other roadmaps' theorems is told that only one does. The overview (line 42) says that 2.2 (b) is derived from RieszSumsOverPrimesAndExceptionalZeros §0.30b and ZerosOfLFunctions §6.4, and that "the proofs of the others do not pass through the published theorems". But the route of 2.2 (c), "as in the method line", uses (b) "with `2A` for `A`". So 2.2 (c), a headline of `Suggested.lean`, also rests on §0.30b and on the classical zero-free region of §6.4. A repair: "One of them, 2.2 (b), is derived … (ZerosOfLFunctions §6.4), and 2.2 (c) uses it; the proofs of the others do not pass through the published theorems."

## C02 — The sentence that Linnik's theorem of RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) "rests on the same exclusion" contradicts that roadmap's account

This sentence would lead a reader to set aside an unconditional route to 2.2 (c). Line 407 says of §1.7b (iii): "That section rests on the same exclusion, through AnalyticNumberTheoryPartI §0.1." On `main`, §1.7b (iii) keeps the factor of a possible exceptional pair, and that roadmap says that excluding such a pair is what its (iv) does, through AnalyticNumberTheoryPartI §0.34. The *Needs:* line of (iii) names Part I §0.1, §0.12 and §0.34a, and not §0.34. The only link from (iii) to the exclusion is that Part I §0.1, which defines the exceptional predicate, lists §0.34 on its own *Needs:* line. A repair: "That section's *Needs:* lines reach that exclusion only through the section of AnalyticNumberTheoryPartI §0.1 that defines the exceptional predicate; its statement (iii) keeps the exceptional term and does not use the exclusion." Or the sentence could be dropped.

## C03 — The route of 2.2 (b) uses `k` both for the exponent of `m` and for the index of the Taylor coefficients

A reader of the route cannot tell which `k` is meant in the step that bounds `g`. Line 365 fixes "`k ≥ 2` with `n = m^k ≤ X^A`". Line 369 then speaks of the sign `(−1)^{k+1}` and "the `k`-th Taylor coefficient at `2`" of `g`, and line 371 says "those coefficients are at most `Cℒ2^{−k}`". These refer to every index of RieszSumsOverPrimesAndExceptionalZeros §0.30b. The next step, `|g(s)| ≤ 4Cℒ` from `Σ_ν (3/4)^ν = 4`, needs the bound for every index, not only for the fixed exponent. Writing `ν` (or `j`) for the index of the Taylor coefficients in those two sentences removes the ambiguity.

## C04 — For this folder, the description does not mention the changes in Layer 4

A reader of the description learns about this folder only that 2.2 gains RieszSumsOverPrimesAndExceptionalZeros and ZerosOfLFunctions, and that the derivations 4.1 (d) and 4.2 (d) are added. Four supplier and heading changes in Layer 4 go unmentioned:

- 4.2 is retitled, from "The Siegel–Walfisz theorem, the remainders `R_q` and primes in windows" to "The prime number theorem in progressions, the remainders `R_q`, primes in windows and real characters".
- 4.2 (a) is now derived from ZerosOfLFunctions §8.7 at `K = ℚ`, in place of AnalyticNumberTheoryPartI §0.32.
- 4.2 (b) now takes the classical Siegel–Walfisz theorem as a supposition, so Part I §0.32 leaves the *Needs:* line of 4.2.
- 4.1 gains AnalyticNumberTheoryPartIII §10.3.

A paragraph after the one on the heavier derivations would be right: "In ZeroFreeRegionsAndPrimesInShortWindows, 4.2 is retitled under its number; 4.2 (a) is derived from ZerosOfLFunctions §8.7 in place of AnalyticNumberTheoryPartI §0.32, 4.2 (b) states the windows under the classical Siegel–Walfisz theorem as a supposition, and 4.1 cites AnalyticNumberTheoryPartIII §10.3, a roadmap this one did not cite before."

## N01 — The route of 4.2 (a) uses the definitions of OneSidedPrimeSumBoundsAndAdmissibleData §0.1, which the *Needs:* line of 4.2 does not name

Line 738 reads "With `λ_q`, `G_q`, `c_q` and `R_q` as in OneSidedPrimeSumBoundsAndAdmissibleData §0.1". The *Needs:* line (line 811) does not name that section, and naming it would make the two roadmaps cite each other. The four definitions are short. The author could write them out in a clause of 4.2 (a).

## N02 — The guides to Layer 4 do not mention 4.2 (d)

The overview's guide (line 50) and the opening of Layer 4 (line 633) list what 4.2 compares as the prime number theorem in progressions and the Siegel–Walfisz theorem. Neither names the classification of real primitive characters, which 4.2 (d) compares with 2.2 (a). The heading of 4.2 does name it.

## N03 — Untouched text: 4.4 (c), line 913, has no Check that pins the root number against its conjugate

Take the odd quartic character modulo 5 with `χ(2) = i`, at `t = 0.3`. Both sides of `θ_χ(1/(5t)) = ε(χ)θ_χ̄(t)` equal `0.134733 + 0.004081i`, while `ε(χ̄)θ_χ̄(t) = 0.063904 − 0.118684i`. This would make a Check for a separate pull request.

## N04 — Untouched text: the Origin of 3.2, line 454, cites Davenport without the locator that 4.4 gives

4.4 reads "2nd edition (1980), chapter 9" for the same formula.

## Questions for the author

- Carried: does Jutila (1975) or Heath-Brown (1995) state a zero-density estimate over real primitive characters of conductor at most `D` that saves a power of `D` at every `σ > 1/2`, and does it or its method cover the twists `ψ·(·/d)` by a fixed `ψ`? If so, 4.3 (c) could name it for the range near `1/2`. What stopped me: neither text could be read from a host the project lists as legal.

## Previous findings

The previous review had no finding. The folder's two files are unchanged since the head it read, so its remarks stand as they were:

- C01: not repaired. "the proofs of the others do not pass through the published theorems" stands (line 42). Written again as C01.
- C02: not repaired. "That section rests on the same exclusion, through AnalyticNumberTheoryPartI §0.1." stands (line 407). Written again as C02.
- C03: not repaired. "the `k`-th Taylor coefficient at `2`" stands beside "`k ≥ 2` with `n = m^k ≤ X^A`" (lines 365–371). Written again as C03.
- C04: not repaired. The description names this folder only in the table row "2.2: RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions" and in "ZeroFreeRegions 4.1 (d), 4.2 (d)". Written again as C04.
- N01–N04: not repaired; written again under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `E_χ` as Mathlib `LFunctionTrivChar₁` | `q = 6`, value at `1` | `∏_{p∣6}(1 − 1/p) = 1/3 = φ(6)/6`, the value `F(1)` of RieszSums §0.30b | agrees with supplier |
| 1.1 twist `ξ·(·/d)` as product of changed levels | `ξ = χ₋₄`, `d = 3`, `n = 5, 7, 11, 3` | `−1, −1, +1, 0` = Kronecker `(12/·)` | values agree |
| 3.1 `Γ_j = Γ_ℝ(s+j)/2`, 3.2 (e) | `s = 1`, `j = 0, 1` | `1/2 = ∫e^{−πx²}`; `1/(2π) = ∫x e^{−πx²}`; without `/2`: `1`, `1/π` | correct; wrong variant excluded |
| 2.2 (b) route, sign and Taylor sum | `q = 1`, `t = 0`, index `0`; `u = 2 − s` | `−g(2−u) = Σ[a_ν − δ + Σ m_w(2−w)^{−ν−1}]u^ν`; `a₀ − 1 = −0.4300 = −g(2)`; `Σ(3/4)^ν = 4.0` | holds; letters C03 |
| 2.2 (b) route, distance to zeros | `Re s ≥ 1 − 1/X`, `Re w < 1 − c₀/log 6n` | `Re s − Re w > c₀/log 6n − 1/X ≥ c₀/(2 log 6n)` iff `c₀/log 6n ≥ 2/X` | holds |
| 2.2 (c) via (b) | dependence | route "as in the method line" uses (b) with `2A` | C01 |
| 2.2 (a), 4.2 (d) | `m = 4, k = 3`; `m = 12`; `m = 6` | conductors `1, 4, 8, 8 ∣ 16`; `24 ∣ 144`; `χ₈` at level `216`: `8 ∤ 36` | holds; `4 ∣ m` needed |
| 4.1 (d) | `c = 0.01`; `l = 1, 1.2, 1.5, 2`; `|s| ≤ e^l` | `l^{−25} ≤ c/(l+2)`: false, false, true, true; `log(e^l + 3) ≤ l + 2` | region inside `R_c` for large `l` |
| 4.2 (a) via ZerosOfLFunctions §8.7 | `q = 1`, `d = 3`, `t = 10` | `ψ = 7.8320`, `ψ(·;1,3) = 2.6391`, `ψ(·;2,3) = 2.9957`; `𝓔₁ = −1.8114` | main terms cancel |
| 4.2 (b) under classical Siegel–Walfisz | `A = 2`, `W = U = 50` | main `≥ e^{U+W}·2.0·10⁻⁶`, error scale `e^{U+W}·1.6·10⁻⁷` | holds |
| 4.2 (c), Ingham's transfer | ANTPartIII §10.2 hypotheses | coefficients `O(log n)`, contour; 2.1: Lipschitz function, one Taylor coefficient | neither a case of the other |
| 2.2 Linnik sentence | RieszSums §1.7b | *Needs:* of (iii): Part I §0.1, §0.12, §0.34a, no §0.34; "as (iv) does through … §0.34" | C02 |
| 1.2 (sample, untouched) | `χ₋₄` at `s = −1`; `χ₀` mod 6 | `s + j = 0`: trivial zero; zeros `2πim/log 2` on `Re s = 0`, excluded by `s.re ≠ 0` | holds |
| 1.3 (sample, untouched) | `ζ(1 + 1/l) ≤ 1 + l` at `l = 10` | `ζ(1.1) = 10.584 ≤ 11` | holds |
| 2.1 (sample, untouched) | Gamma density `v^k e^{−Hv}`, `H = (k+1)/u` | mean `u`, variance `u²/(k+1)` | holds |
| 3.2, 3.3 (sample, untouched) | fixed point of `u ↦ 1/(qu)`; three-lines weight at `Re s = 1/2 + 9δ` | `q^{−1/2}`; `9δ/(3/2) = 6δ` | hold |
| 3.5, 4.3 (sample, untouched) | `δ = 3/89`, `ε → 0` | `5(1/2 − 27/89) = 175/178 = 1 − δ/2` | threshold exact |
| 4.4 (b) (sample, untouched) | deleted factors for `q ≤ e^l` | `e/log 2 = 3.9217`, power `≈ 4.92` | `κ` absolute, `> 2` |
| Headlines 1.2, 1.4 (c), 2.1, 2.2 (c), 3.5 (b) | Lean statements against base | only docstrings change; six elaborated types as on `main` | unchanged, elaborate |

- Cross-roadmap citations resolved on `main` as it is now: RieszSumsOverPrimesAndExceptionalZeros §0.30b, §1.7b; ZerosOfLFunctions §4.4, §6.2, §6.4, §8.7; AnalyticNumberTheoryPartIII §10.2, §10.3, §12.1; AnalyticNumberTheoryPartI §0.1, §0.30 (§0.30a), §0.32, §0.33 (§0.33a), §0.34, §0.34a, §1.7; AnalyticNumberTheoryPartII §5.29. 17 sections; all exist under those numbers and state what is used.
- Pinned Mathlib declarations opened: `Polynomial.existsUnique_nilpotent_sub_and_aeval_eq_zero` (Dynamics/Newton), `DirichletCharacter.changeLevel_eq_one_iff`, `factorsThrough_conductor`, `FactorsThrough.mono`, `conductor_dvd_level`, `changeLevel_primitiveCharacter`, `primitiveCharacter_isPrimitive` (NumberTheory/DirichletCharacter/Basic), `Int.IsFundamentalDiscr`, `Int.isFundamentalDiscr_iff_squarefree` (NumberTheory/FundamentalDiscriminant), `Complex.Gammaℝ`, `MulChar.ringHomComp`, `quadraticChar`, `DirichletCharacter.LFunction_changeLevel`, `DirichletCharacter.norm_LSeries_product_ge_one`, `Chebyshev.isBigO_psi_sub_theta_sqrt`: 15, all present.
- Record: Layers 1–4 keep their ids and titles; the only changed heading is 4.2, same id, extended subject; no lettered statement is removed; 4.1 (d) and 4.2 (d) are added; no Lean declaration is removed, added or restated. No file outside the family's folders is changed.
- Supplier order: the folder is on `main`; every supplier the change adds is on `main`. Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings, nothing else; no declaration lost a binder (six elaborated types compared with the README).
- Downstream use: not repeated (a review of the change; the Lean statements are those of `main`).
- Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences. Shared objects: the expansion of `L′/L` near `1` (owner RieszSumsOverPrimesAndExceptionalZeros §0.30b, cited by 2.2), Linnik's theorem (owner RieszSumsOverPrimesAndExceptionalZeros §1.7b, cited), twist selection near `1` (owner QuadraticTwistSelectionOverPrimes §2.7c, cited by 3.5), reflection for primitive characters (owner RiemannHypothesisStatementsAndConsequences §9.4, cited by 1.2 and 4.4). None is owned twice. The open pull requests that conflict with this one do so in another folder of the family, not in this one.

Source independence: changed passages only; 0 passages compared with a source text, since the changed passages cite Montgomery–Vaughan (Theorem 11.3, Corollary 11.19) and Heath-Brown (1995) only, none of them readable; the changed prose was compared with the five supplier sections it paraphrases and shares no run of words beyond formulas. Largest share: Montgomery–Vaughan, 10 of 16 source locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap states the analytic inputs (zero-free regions with logarithmic-derivative bounds, primes in progressions in windows, zero density for quadratic twists after Jutila 1975 and Heath-Brown 1995) of [ShortProof]'s route to the Riemann hypothesis for Dirichlet L-functions; Layer 4 ties them to the classical theorems of Montgomery–Vaughan 2007. Rests on the README.

## Not verifiable

- Montgomery and Vaughan, *Multiplicative Number Theory I* (2007): Theorem 11.3 (4.1), Corollary 11.19 (2.2, 4.2), and the sampled Corollaries 10.3, 10.8, Lemma 10.15, Section 6.2, chapter 11, §10.1. No legal copy.
- Davenport, *Multiplicative Number Theory*, 2nd edition (1980), chapter 9 (3.2, 4.4): no legal copy.
- Jutila, Acta Arith. 27 (1975), and Heath-Brown, Acta Arith. 72 (1995) (3.4, 3.5): the publisher's host is in no licence class the project lists; not read.

## Source issues

- none

## For the human reviewers

- Scope: the README's purpose names [ShortProof], a Lean repository (`lsernau/grh-lean` at a pinned commit), as a route to the Riemann hypothesis for Dirichlet L-functions that this roadmap serves; the README cites no refereed publication of that route.
- Scope: AnalyticNumberTheoryPartI §0.34, on `main`, states as a target `(1 − β) log q ≥ c_LS` for every real primitive character. This README names it in 1.4, 2.2, 4.1 (c) and 4.2 as a supposition or remark, and on no *Needs:* line.
- Not tested: Montgomery–Vaughan has the largest share of the source locators (10 of 16) and could not be read legally; the wording and arrangement checks were not made against it.
