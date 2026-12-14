# Review of RedeiReciprocityAndEightRanks (pull request #6271 at 1f09007)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the five layers was recomputed against Stevenhagen's text (arXiv v3) and on instances, including the arguments the README marks as its own (the dyadic lemma of 3.2, the case `D > 0` of 4.3, the basis-free eight-rank formula of 4.4, and 5.1 through Kronecker–Weber); `Suggested.lean` elaborates with `sorry` as its only warning and no theorem closes in one tactic. There are three small corrections (four page locators, the triple with `m = 1` in the route of 4.4, and the name "negative Pell criterion" for a statement that never mentions the Pell equation) and three format notes, none blocking. For the humans: the roadmap rests on one article, and several proofs are the roadmap's own.

## C01 — Four page locators in the References do not match the pages of the cited arXiv v3

A reader who opens the cited page does not find the result. In the References entry (lines 612–615): Corollary 7.4 is on p. 17, not p. 18 (Lemma 7.7 is on p. 18); Theorem 7.9 is on p. 19, not p. 18 (Definition 7.8 is on p. 18); equation (48) is on p. 20, so the range of (44)–(48) is pp. 18–20; Theorem 1.1 is stated on p. 2 and only its proof is on p. 23, beside Corollary 8.2. The other locators of that entry are right.

The pull-request description repeats one of them: "Definition 7.8, Theorem 7.9, pp. 17–18" should end at p. 19.

## C02 — In the route of 4.4 the triple `(rad(e), rad(D/e), m)` is not admissible for `m = 1`, which belongs to `W`

`W` always contains `m = 1` (the unit ideal has a square class), and the route says "First `(rad(e), rad(D/e), m)` is admissible: `m > 0`; …" for every `m ∈ W`. Admissibility as defined in the Conventions requires `c ≠ 1`, so for `m = 1` the appeal to 3.4 is not available as written. The statement is unaffected: `redeiValue F 1 = 0` for every `F` (3.1), so the row of `1` is zero whatever `F_e` is. Saying so ("for `m ≠ 1` the triple is admissible …; the row of `m = 1` is zero by 3.1") closes the step.

## C03 — "The negative Pell criterion" names a statement about total reality, and the link to `x² − dy² = −1` is stated nowhere

The Summary, the heading of 5.2 and the docstring of `isTotallyReal_iff` call the theorem the negative Pell criterion, but its conclusion is that the unramified conic field `F` is totally real, and no sentence of the README relates that to the equation. A reader takes it to decide solubility; it does not. By (20) of [St], p. 6, the equation is soluble exactly when the whole narrow Hilbert class field is totally real, so the condition of 5.2 (for every decomposition of the second kind) is necessary, and [St], p. 25, records that it is sufficient when the eight-rank is zero. The Check at `D = 205` and the instance `D = 136` (`quarticSymbol 2 17 + quarticSymbol 17 2 = 1 + 0`, and `x² − 34y² = −1` has no solution) both use the necessary direction only.

The smallest change is one sentence in 5.2 saying that the criterion is a necessary condition for the solubility of `x² − dy² = −1`, with the locator (20), p. 6, and that the equivalence of solubility with total reality of the narrow Hilbert class field is not a target here; or state that equivalence as a target if it is wanted.

## N01 — 5.2 lists 3.5 without using it

The step `[d₁, d₂, D] = [d₁, d₂, d₁] + [d₁, d₂, d₂]` is linearity in the third argument (3.1); linearity in the middle argument (3.5) enters neither the route nor the statement. Drop 3.5 from the `*Needs:*` line and from "linearity in `c` and §3.5", or say where it is used.

## N02 — The dyadic lemma in the route of 3.2 reuses the letter `c`

In `N(1 + cη) = 1 − 2c − c²π³s` the letter `c` is a local parameter, two lines after `c` is the third argument of the symbol and one line before "`b`, `c`, which lie in `1 + 4ℤ₂`". Another letter would avoid the clash.

## N03 — The "Prior formalization" paragraph of the scope section reports a search

"every Lean "Rédei" declaration found is about tournaments …" describes what a search returned on one day and will go out of date; the description of the pull request already carries it.

<details>
<summary>What was checked</summary>

The automatic checks passed on this head (text scanners, dependency check, targeted build); none was set aside. The check that every supplier comes earlier in the merge order than its consumer, which matters here because this roadmap is not yet listed in that order, read 25 roadmaps and 101 edges and reported 0 problems: no upward citation and no cycle. `Suggested.lean` was elaborated again: 13 `sorry` warnings and nothing else. There is no earlier review. Ownership was searched by object ("Rédei", eight-rank, second kind, minimal ramification, rational quartic symbol) on main, in the pinned libraries and at the heads of the open roadmap pull requests whose files were available.

</details>

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 conic fields | `(−1,2;1,1,1)`; `(2,2;2,1,1)`; `z = 0` | `1+1−2 = 0`; `4−2−2 = 0`; `z=0 ⇒ x²=ay² ⇒ x=y=0` | Checks true; `β ≠ 0` | none |
| 1.2 Galois structure | `a = b`; `a ≠ b`; swapped point | `N(β)=az²` non-square ⇒ degree 4, `σ²(r) = −r`; `(2x)²−b(2z)²−a(2y)² = 0`; `(r+r′)² = 2x+2z√b` | holds, both cases | none |
| 2.1 minimal ramification | `(−1,5;1,2,1)`; `−β`; `a=b`; St Def. 7.5–7.6 | `1+4−5=0`, `β=1+2i` (`u=0,v=1`); `−β`: `u=v=−1`; `U⁽²⁾=U⁽³⁾·squares` since `(1+π)²∈(1+π²)U⁽³⁾` | agrees with source | none |
| 2.2 odd twists | `p∣a`; `p∤a`; `a=b` | `ord β + ord β′ = 2e·ord_p z`; ramified: each `= 2ord_p z`; unramified: equal parity, `p*` flips | St Prop. 7.2; `a=b` route valid | none |
| 2.3 dyadic twists | `(41,5;13,2,1)`; `a` even, `b≡5 (8)`; `a=b` | `ρ≡3,5 (8)`: `13+2ρ≡3,7`; `t=−1`: `5,1`; `(2,5)₂=−1`; `a=b` forces case 1 | exactly one twist, `t=−1` | none |
| 2.4 existence | `a≡3 (4)`, `b≡5 (8)` | `ττ̄=((1−a)/2)²`; `2=(1+√a)²/τ`; `βτ̄≡a≡1 mod 2` | route closes | none |
| 3.1 Rédei value | `(−5,41,5)`; `c=−1`; `c=1`; `cc′` | `144+20−164=0`; `tβ≡2t mod 𝔭₅`: `±2` non-squares, `±4` squares; units squared mod 4 are `±1`; value 1 | matches St Example 5.5 | none |
| 3.2 local comparison | `p=∞` three sign cases; `a≡3 (4)`, `b≡c≡5 (8)` | `N(1+cη)=1−2c−c²π³s` hits `U⁽²⁾/U⁽³⁾`, `U⁽³⁾/U⁽⁴⁾`, `U⁽⁴⁾/U⁽⁵⁾`; `U⁽⁵⁾` squares | St Lemma 8.1; own lemma valid | N02 |
| 3.3 reciprocity | `(41,5,−1)` | `−13∓2√41 < 0` at both places ⇒ `[41,5,−1]=1`; 5.2 at 205 gives `1+0=1` | consistent | none |
| 3.4 independence | `(−5,41,5)`, `t=±1` | both twists give `splitDefect 5 = 1` | St Cor. 8.2 | none |
| 3.5 linearity | `b≡b′≡1 (4)`; gcd | `bb′/g²≡1 (4)` so `Δ(b″)` odd; prime of `Δ(b″)` divides `Δ(b)` or `Δ(b′)` | admissible, route closes | none |
| 4.1 second kind | `−820=−20·41`; `−4·205`; `D=−4`; `1` | `41≡1 (8)`, `41≡1 (5)`, `12²=144≡21≡−20 (41)`; `205≡5 (8)`; no divisor; `1` fundamental, excluded | Checks true | none |
| 4.2 unramified fields | both discriminants negative; `−4·205` | finite symbols 1 and `(d₁,d₂)_∞=−1` contradict product formula; `9+196−205=0` yet not second kind | iff holds both ways | none |
| 4.3 `[d₁,d₂,−d]=0` | `D<0`; `D>0`, `H⁺=H` and `≠H`; `d=−1` | `(d₁,−d₁d₂)_p=(d₁,d₂)_p(d₁,−d₁)_p=1`; `Art((√D))=Art(∞)` in `Gal(H⁺/H)`; `D=−4` vacuous | St Prop. 7.10 | none |
| 4.4 eight-rank formula | `D=−68`; `D=−820`; `D=−4`; `m=1` | `(1+4i)·5⁻¹≡5+4i≡1+4(i−1) (8)`; rows `(1,1),(0,0),(1,1)`, rank `1=1−0`; `(qu,qw)_q=(−uw/q)`; empty index, rank 0 | holds | C02 |
| 5.1 `[a,a,c]=(c/a)₄` | `(17,2)`, `(73,2)`, `(2,17)`, `(2,41)`, `(2,−7)` real and complex twist | `2⁴≡−1 (17)`; `2⁹=512≡1 (73)`; `41≡9 (16)`; `c=−7`: `1+0` and `0+1`, symbol 1 | holds, sign included | none |
| 5.2 total reality | `D=205`; `D=136`; sign of `dᵢ` | `5¹⁰≡−1 (41)`, `41≡1 (5)`: `1+0`; `2⁴≡−1 (17)`, `17≡1 (16)`: `1+0`; `dᵢ>0` forced | St Thm 10.1 | C03, N01 |
| `twoPowRank` vs supplier | `k=2,3`; `k=0` | `log₂ #(C[2]∩2^(k−1)C)`; `k=0` reads `C[2]` (truncated subtraction), as the Conventions say | equals supplier's rank | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | ArithmeticStatisticsPartIV §3.10 | yes, on main | yes: `rk_{p^k}(A) = log_p #((A^{p^{k−1}})[p])` | no Lean declaration there; written out as `twoPowRank` |
| 1.1 (Check), scope | ArithmeticStatisticsPartV §3.30 | yes, on main | yes: `E = ℚ(ζ₈, √(1+i))`, governing-field interface | neighbour, not a supplier |
| scope | ArithmeticStatisticsPartV §3.22 | yes, on main | yes: four-rank conic formula | not restated |
| scope | ArithmeticStatisticsPartV §3.31 | yes, on main | yes: restricted radicands, Pell bounds | not restated |
| scope | ClassicalArithmeticCompletion §1.68 | yes, on main | yes: biquadratic reciprocity | different object from 5.1 |

- Source locators checked against the text: 22 (all of the README's, one source, arXiv v3); 4 wrong pages (C01).
- Library declarations opened at the pins: 31 (all names of the supplier contracts exist in the files named; `Rat.squarefreePart : ℚ → ℤ`, `fundamentalDiscriminant d = if d % 4 = 1 then d else 4 * d`, `conicSymbol`, `hilbertSymbol : Kˣ → Kˣ → ℤˣ`, `Ideal.ramificationIdxIn`, `Ideal.inertiaDegIn`, `Int.IsFundamentalDiscr`).
- Cross-roadmap citations resolved: 5 of 5.
- Elaboration: `Suggested.lean` at the head, 13 `sorry` warnings, no error. No `variable` line in the file, so no declaration can lose a binder; the 26 elaborated types were read against the README statements, no difference.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`) on the 13 theorems: none closes.
- Duplication: no Rédei symbol, eight-rank or rational biquadratic symbol in pinned Mathlib or Tau Ceti (the Tau Ceti quartic symbol with rational entries lives in `ℤ[i]` and is identically 1 on coprime integers), none in a roadmap on main or at an open head.
- Downstream use: Rédei reciprocity (3.3), 3 clauses: admissible triple → Conventions and 3.1 with `TauCeti.conicSymbol`; minimally ramified fields → 2.1, existence 2.4; value → 3.1.
- Downstream use: eight-rank formula (4.4), 5 clauses: `Cl⁺(K)` → Tau Ceti `NumberField.NarrowClassGroup`; ranks → ArithmeticStatisticsPartIV §3.10; `W` → `NarrowClassGroup.mk0`; second kind → 4.1; rows → 2.1, 3.1, fields from 2.4 and 4.2.
- Downstream use: total reality of the unramified quartic field (5.2), 4 clauses: `𝒟` → Conventions; second kind → 4.1; unramified conic field → 1.1, Conventions; symbols → 5.1; Mathlib `NumberField.IsTotallyReal`.

Overlap check: read MultiquadraticPartII, NumberFieldArithmetic, GlobalQuadraticForms, ClassFieldTheory, and ArithmeticStatisticsPartIV and PartV; nothing shared (PartV §3.30 owns the governing field `ℚ(ζ₈, √(1+i))` for `d = −4`, which this roadmap cites and does not restate).

Source independence: 9 passages compared with 1 source (statements of 2.2, 2.3, 3.1, 4.1, 5.2, routes of 2.2, 2.3, 3.2, 4.3), none copied, longest shared run 9 words in a statement the mathematics forces; largest share St, 22 of 22 locators; contents compared with St: independent (Layers 1–5 draw on its §5, §7, §§7–8, §4 with Prop. 7.10, Def. 7.1 with §10, not in its order; 4.4 after Layer 3 is forced by its use of 3.4, 5.2 after 4.3).

Research link: The symbol and its reciprocity are those of Stevenhagen (2022), after Rédei (1939) and Corsman (2007); the source says they underlie Smith's work on 2^∞-class groups and the results of Fouvry–Klüners (2010) and Chan–Koymans–Milovic–Pagano on negative Pell. Rests on the source's introduction and §10.

## Not verifiable

- The published version (Math. Proc. Cambridge Philos. Soc. 172, 2022): not read; every locator was checked in arXiv v3, which the README cites as the text read. Whether the journal's numbering and pages agree is unchecked.
- The scope section's claim that no public Lean development defines the Rédei symbol: checked only in the pinned Mathlib and Tau Ceti and in the roadmaps.
- The numerical experiments reported in the pull-request description: not rerun.

## Source issues

- **Misprint** in St at (25), printed p. 10: the source says the second generator is `2(x + y√d₁)` in `ℚ(√d₁)`; it should be `2(x + z√d₂)` in `ℚ(√d₂)`, as in Corollary 5.2; affects nothing.
- **Misprint** in St at §3, printed p. 5, the line before Theorem 3.1: the source says the two-rank formula `r₂ = t − 1` is "as in Theorem 3.1"; it should be Theorem 2.1; affects nothing.
- **Misprint** in St at §3, printed p. 7: the source says the fraction is taken among `(n+1 choose 2)` symmetric matrices; it should be `2^((n+1 choose 2))` of them; affects nothing.

## For the human reviewers

- **Scope.** All 22 source locators go to one article (St, published 2022, arXiv 1806.06250v3). The arguments of 1.2, 3.1, the dyadic lemma of 3.2, 4.3 for `D > 0`, 4.4 and 5.1 are the roadmap's own, as the README says; this review checked them by hand.
- **Not tested.** The journal version of St was not read; wording and arrangement were compared with arXiv v3 only.
