# Repair report: FIX-RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1

Both red-team passes (~1a and ~1b) accepted the roadmap with no finding. Between them they give seven small corrections and three format notes. One pair overlaps (~1a/C02 = ~1b/C03), so nine items remain. Each one was checked against the package, the roadmaps on main and the pinned libraries, and all nine are applied. Only `README.md` and `Suggested.lean` changed. `additions.json`, `design/plan.json`, `sources.toml` and `metadata.toml` are untouched.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1a/C01 (small correction) — applied

Layer 7 `### Examples`, two sentences added. The bound holds trivially here: X_(a_0) + 2 (size 2) and z_(a_1) = 0 force u_(a_0) = u_(a_1) = 0, so δ = 0. Over ℚ, u_(a_i) ≠ 0 needs μ_i = p/q with abs(p) + abs(q) > 2^(g_d), because of the relation q·X_(a_i) − p.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1a/C02, RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1b/C03 (small correction) — applied

7.4 Checks: "Over a one-element set S = {y}" → "In R = ℤ[y], over the one-element set S = {y}". The second Check now says "in R = ℤ, over S = ∅", and adds that in characteristic 2 or 3, 2 has size 0 (checked in 𝔽₂ and 𝔽₃).

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1a/C03 (small correction) — applied

The reviewer's second option. The ArithmeticGaloisDuality contract: "used in Layer 10 for extensions L/K" → "with which the notion of Layer 10 … agrees; it is cited for comparison only, as Layer 10 writes that notion directly with Mathlib's predicate and uses nothing of the section". No Needs edge: it would hold 10.1 back behind all of §R02.3.1.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1a/C04 (small correction) — applied

The reviewer's second option: 13.2 stays in `Suggested.lean`. The module docstring and the README's "Formal statements" paragraph now say that 13.2 follows from 11.3 in a few lines (fields with abs(disc K) = D lie in U(d, D)) and is stated for itself. They also say how 13.1, 13.3 (13.4 at a = 1) and 13.6 follow.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1a/N01 (format note) — applied

The "Formal statements" paragraph now names 9.1, 11.3, 12.3, 13.4 and 13.5 as "the headline theorems of the Summary", and 10.1 and 13.2 as "two further end theorems". The docstring heading of the Lean list says the same. The Summary itself is unchanged: at 568 words it is already above the guideline, so it was not lengthened.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1a/N02 (format note) — applied

Scope and ownership: "(10.2, a kept variant of Tau Ceti's statement" → "(10.2, a variant of Tau Ceti's statement".

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1b/C01 (small correction) — applied

Verified: base §2.1 (on main) has no product rule. In the route of 7.2(i), "(EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1)" → "(at a prime, Tau Ceti `Valuation.ord_mul`, the valuation at the prime vanishing only at 0)". `Valuation.ord_mul` is added to 7.2's *Needs:* line, to Layer 7 Dependencies ("§2.1 with Tau Ceti") and to the Tau Ceti contracts. No other passage cites §2.1 for additivity.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1b/C02 (small correction) — applied

Verified: ImaginaryQuadraticClassNumber §1.3 has no 2-torsion formula. The Check of 13.5 now cites Tau Ceti `TauCeti.Multiquadratic.natCard_classGroup_sq_eq_one_eq_two_pow` for #Cl(K)[2] = 2^(t−1), and keeps §1.3 for the forms data. The same sentence had the same fault: "class number 1 exactly at …" is now attributed to ImaginaryQuadraticClassNumber §3.6. Both are listed under "Used in Checks only".

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1b/N01 (format note) — applied

The Layer 12 section comment of `Suggested.lean` is rebroken, so that its second line reads "and class-group torsion -/". The signature tool had read the old line as a declaration ("class, line 270", its 26th entry, with an elaboration error at its line 342). The file has 25 declarations.

## Checks

- Elaboration: `lake env lean packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/Suggested.lean`, run from the content checkout, gives exit 0. The output is the seven warnings "declaration uses `sorry`" at lines 237, 252, 266, 280, 292, 303 and 316, and nothing else. The four `TauCeti.*` imports already had their object files.
- Binders: I put a `#check @…` for each of the 25 declarations in one scratch copy and elaborated it once (exit 0). Against the original, `Suggested.lean` differs only in docstring lines 29–30 and 42–48 and in comment lines 273–274. No declaration changed, so every elaborated type equals the one in the signature file, which was compared with its README statement. Nothing changed.
- Dependency check, output:

      depcheck: 55 roadmaps, 190 edges, 0 problem(s)

- Section check, output:

      sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` on the README finds no unresolved cross-roadmap citation and no unresolved Lean name. It does not check names outside the roadmap repository, so I checked the two new Tau Ceti names at the pin. `Valuation.ord_mul` is at TauCeti/RingTheory/Valuation/Discrete/Order.lean line 156, with hypotheses v f ≠ 0 and v g ≠ 0. `TauCeti.Multiquadratic.natCard_classGroup_sq_eq_one_eq_two_pow` is at TauCeti/NumberTheory/Multiquadratic/Quadratic/AmbiguousClassNumber.lean line 93, for ℚ(√d) with d < 0 squarefree and t the number of ramified primes.
- Full package gate, run in a scratch repository with the original files as the base commit: every counter is 0 and the result is `OK`. The section check is skipped there because that checkout lacks its script; it is run directly above.
- No gate failures were listed for this round.

## The adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 7 example, u_(a_0) = u_(a_1) = 0 at x = √2 | d = 2, k = ℚ, g_2 = 8^16 = 2^48 | X_(a_0) + 2: degree 1, coefficients 1 + 2 = 3 ≤ 2² → size 2 ≤ g_2, derivative along u is u_(a_0); z_(a_1) = 0 → u_(a_1) = 0 (base §2.3(ii), g ≥ 1); δ = −4·(u_0 + √2·u_1 + 2u_2)/(2√2) = 0 | true | added |
| Layer 7 example, "u_(a_i) ≠ 0 only if abs(p) + abs(q) > 2^(g_d)" | μ_i = 0 (p = 0, q = 1); μ_i = −2; μ_i = 1/3; d = 0 (g_0 = 4^8 ≥ 1, so a degree-1 relation is allowed) | qX − p vanishes at p/q, derivative q·u_(a_i) with q ≠ 0; sums 1, 3 and 4, all ≤ 2^(g_d), so u = 0 in each case, as base §2.3(ii) and the 7.11 Check (x = 3) also give | true (contrapositive) | added |
| 7.4 Check 1 | R = ℤ[y], S = {y}, g = 0; R = 𝔽₂ | size-0 elements −1, 0, 1: three distinct in ℤ[y], two in 𝔽₂; bound 2^((0+2)·(0+1)^1) = 4 | true as scoped | scoped |
| 7.4 Check 2 | R = ℤ, S = ∅; 𝔽₂; 𝔽₃ | ℤ: 2 = constant polynomial 2, sum 2 ≤ 2^1, 2 > 2^0 → size 1 and not size 0; 𝔽₂: 2 = 0 has size 0; 𝔽₃: 2 = −1 has size 0 | true as scoped | scoped, negative note added |
| 7.2(i) with `Valuation.ord_mul` | ℚ at 2: a = 4, b = 3/2; a = 0 | ord(6) = 1 = 2 + (−1); a = 0: v(0) = 0, so the hypothesis fails, as it must (ord(0·b) = 0 ≠ ord b for b = 2), and the route treats a or b = 0 separately ([0]_c = 0 on both sides) | true | citation |
| 13.5 Check, #Cl(K)[2] = 2^(t−1) | disc −15, −84, −420, −5460 | reduced-form count (scratch script, Dirichlet composition): #Cl[2] = 2, 4, 8, 16, with t = 2, 3, 4, 5; the first negative fundamental discriminants with t = 2, 3, 4, 5 prime divisors are −15, −84, −420, −5460 (scan of abs(D) < 6000) | true | citation |
| 13.5 Check, 3-torsion | disc −23, −3299, and −4027 for contrast | h(−23) = 3, #Cl[3] = 3; h(−3299) = 27, #Cl[3] = 9, #Cl[9] = 27, so Cl ≅ ℤ/3 × ℤ/9; h(−4027) = 9 with #Cl[3] = 9 (ℤ/3 × ℤ/3) | true | none (now recomputed; pass ~1b had listed it as not verifiable) |
| 13.5 Check, class number one | the nine values; −163 | ImaginaryQuadraticClassNumber §3.6 exports `classNumber_eq_one_iff_discr_mem` with −disc K ∈ {3, 4, 7, 8, 11, 19, 43, 67, 163}; h(−163) = 1 by the script | true | citation |
| AGD §R02.3.1 is not a need of 10.1 | the hypothesis of `log_rootDiscr_le_of_isUnramifiedIn_of_not_mem` | `∀ v, v ∉ S → Algebra.IsUnramifiedIn (𝓞 L) v.asIdeal` is AGD's convention word for word; AGD defines no wrapper ("no wrapper predicate is defined"); 10.1 holds for any `[Algebra K L]`, not only L ⊆ K^s | true | wording |
| "13.2 follows from 11.3 in a few lines" | D = 1; D = 8, d = 2; general D | p ∤ D ⇒ p ∤ disc K ⇒ (p) unramified (Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`), so the set ⊆ U(d, D); D = 1: {ℚ} = U(d, 1); D = 8: ℚ(√2), ℚ(√−2) ∈ U(2, 8), whose size is 4 | true | docstring |
| "13.3 is 13.4 at a = 1" | a = 1 | X^(1/1 + 1/n) = X^(1+1/n); every field satisfies Ind(1), as ind is 0 or ≥ 1 (base §1.1(iii)) | true | docstring |
| "13.6 is 13.1–13.5 at an n with 1/n < ε" | X = 1; ε = 1/2, n = 3; (e′) | X^(1/n) ≤ X^ε for X ≥ 1 (equality at X = 1); C = A(d, n) for (a′)–(d′), independent of a; C = B(d, l, n) for (e′), with abs(disc K) ≥ 1 | true | docstring |
| "13.1 is 11.3 read through the primes dividing the discriminant" | m = 1; m = 6 | base §1.2(i) for m ≥ 1; U(2, 1) = {ℚ}; U(2, 6) has 8 elements (the Layer 12 Example) | true | docstring |

## Supplier citations changed in this round

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes, on main | yes for the value group exp(step·ℤ) and integers of absolute value ≤ 1; additivity is not there, so it is now cited to Tau Ceti `Valuation.ord_mul` | Needs line keeps §2.1 |
| Check of 13.5 | ImaginaryQuadraticClassNumber §1.3 | yes, on main | yes for reduced forms, class numbers and composition; no longer cited for the 2-torsion formula | Checks only |
| Check of 13.5 | ImaginaryQuadraticClassNumber §3.6 | yes, on main | yes: the nine fundamental discriminants of class number one | new, Checks only |
| Contracts, Layer 10 opening | ArithmeticGaloisDuality §R02.3.1 | yes, on main | the convention with `Algebra.IsUnramifiedIn`; cited for comparison only | on no Needs line, as intended |

## For the maintainer

- No Lean name changed and no declaration was added or removed. No other roadmap cites a name of this package.
- No supplier addition changed. The planned gap `size-calculus` remains 7.4, a section of this roadmap, as recorded in `additions.json`.
- No new statement or construction was added, so no ownership question arises. The new citations are two pinned Tau Ceti declarations and ImaginaryQuadraticClassNumber §3.6 on main. No open pull request carries ImaginaryQuadraticClassNumber, and the overlap report lists no dropped id.
- No source was fetched and no reference is requested.
- The tooling false positive behind ~1b/N01 is worth knowing. The signature tool counts a line beginning with `class` inside a block comment as a declaration and elaborates it with an error.
