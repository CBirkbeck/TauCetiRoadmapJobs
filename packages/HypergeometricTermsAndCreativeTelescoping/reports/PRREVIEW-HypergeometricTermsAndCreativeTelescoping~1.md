# Review of HypergeometricTermsAndCreativeTelescoping (pull request #4337 at 008fa3a)

**Verdict:** accepted

**Summary.** Accepted: every theorem, definition and Check was recomputed and none is false, vacuous or unowned; the Lean file elaborates at the pins and states all three headline groups (Gosper, Sister Celine–Zeilberger with specialization, Wilf–Zeilberger). There are four small corrections (one about what "realizes the data" excludes, one about four statements that close in one tactic) and two format notes, none blocking. Neither cited book could be read legally, so no locator was checked against its text and the wording and arrangement were not compared with the sources: that is left to the human reviewers.

## C01 — Every function that realizes the data of `(n + k)!` vanishes where `n + k ≥ 0`, so "realizes" excludes the classical term; no Check says so

A reader of 4.3 ("A function `F : ℕ → ℤ → K` realizes the data when …", line 571) will expect the usual proper term to realize its own data, and will then try to apply 5.4 to it. For numerator `(1, 1, 0)`, no denominator, `P = 1`, `z = 1`, the shift ratios are `ρ(1, 0) = ρ(0, 1) = n + k + 1`, already reduced, so the relations are `F(n, k + 1) = (n + k + 1) F(n, k)` and `F(n + 1, k) = (n + k + 1) F(n, k)` at every `(n, k) ∈ ℕ × ℤ`. At `k = −n − 1` the first gives `F(n, −n) = 0`, and then `F(n, k) = 0` for all `k ≥ −n`. The function equal to `(n + k)!` for `n + k ≥ 0` and `0` elsewhere fails the relation at `k = −n − 1` (`1 ≠ 0 · 0`). By contrast `(n + k)!/(n! k!)` extended by zero does realize its data (the `1/k!` forces the zero at `k = −1`), as the binomial Check shows for `C(n, k)`.

Nothing stated is false; the definition is narrower than its name suggests whenever a numerator factorial has a boundary that no denominator factorial cancels. A negative-control Check in 4.3 with this computation, and one clause saying that for such terms the value identity of 5.5 is supplied directly (as that section already allows), would tell the reader where the boundary is.

## C02 — Four admitted statements of `Suggested.lean` close in one tactic and ask an implementer for nothing

On a scratch copy elaborated at the pins: `gosperOp_apply` closes by `simp [gosperOp, taylor_apply]`; `isHypergeometricTerm_pow` by `exact ⟨1, C z, one_ne_zero, fun k => by simp [pow_succ, mul_comm]⟩`; `isHypergeometricTerm_factorial` by `exact ⟨1, X + 1, one_ne_zero, fun k => by simp [Nat.factorial_succ]⟩`; `isHypergeometricTerm_ascPochhammer_eval` by the same shape with `ascPochhammer_succ_eval`. (`RatFunc₂.shift_zero_zero` and `factorialRatio_ne_zero` did not close under one `simp`.) If these four are kept as sanity checks of `gosperOp` and `IsHypergeometricTerm`, the docstring would say so; otherwise they stay in the README as the API bullets of 1.3 and 3.3 and leave the Lean file.

## C03 — The `*Needs:*` lines of 6.1 and 6.2 put Layer 6 behind Layer 5, but its definition and theorems use none of it

6.1 lists "5.3, 5.4" (line 722), 6.2 lists "5.5" (line 743), the layer's Dependencies say "Layer 5", and the guide says "Layer 6 uses 5". `IsWZPair` is a definition on functions into an additive commutative group; the symmetric, unconditional and one-sided forms and the companion identity are proved by telescoping and uniqueness of limits in a Hausdorff topological additive group (I checked each route: the partial sums telescope to `G(n, N + 1) − G(n, −N)`, to `G(n, N) − G(n, 0)`, and to `g(k) − g(−L)`). Only the remark after the definition in 6.1 and the sentence "this is the case `J = 1` of 5.5" use Layer 5. An implementer reading the lines would wait for Zeilberger's theorem before starting on WZ pairs. Mark the Layer 5 entries as used by those remarks only, as 5.5 already does for its own paragraph ("for the paragraph after the theorem").

## C04 — The scope paragraph and the module docstring call the unstated one-step corollaries "the other headlines"

"… the other headlines are targets of the same standing, stated in prose" (Scope and ownership, line 808; the same phrase in the module docstring of `Suggested.lean`, lines 26–28). Every headline of the Summary is stated in the Lean file; what is left in prose is the list the docstring then gives (scalar multiples and quotients, invariance under eventual equality, the resultant form, the additive group of WZ pairs, and so on), each one step from a stated declaration. As written, a reader concludes that some deep result is missing from the acceptance test. "The other targets" would be accurate.

## N01 — `Suggested.lean` opens with `module` and sixteen `public import Mathlib.<submodule>` lines

The house form is the single line `import Mathlib` (then `TauCeti.*` modules, of which none is needed here). The file elaborates as it stands.

## N02 — "P-recursive sequences in general" are listed as not owned without an owner

Scope and ownership, line 836. The open roadmap HadamardProductsAndDFiniteSeries defines P-recursive sequences in its 5.1 and, in its own scope section, leaves hypergeometric terms and the Gosper, Zeilberger and WZ theory to another roadmap; the two could name each other there. Nothing is consumed either way.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 uniqueness of shift quotient | general; `p = p' = 0` | `(pq' − p'q)(k) t(k) = 0` all `k`; with `p = p' = 0`, `q = q' = 0` forced, `0 = 0` | true | none |
| 1.2 products, reciprocals, dilations | `u = 0`; `t` eventually zero | dilation pair `∏_{i<u} p(uX+v+i)` nonzero for `u ≥ 1`; `u = 0` constant; `t⁻¹` eventually zero | true | none |
| 1.2 sum iff similar | `s = −t`; `s = 1_{0}`, `t = 1`; `k! + 1` | `s = −t`: sum `0`, `P = 1, Q = −1`; indicator: `Q = 0` forced; `k!+1`: `q = (X+1)p`, then `p = 0` | true; hypotheses needed | none |
| 1.3 standard terms | each pair | `z·zᵏ`; `P(k)P(k+1)` both sides; `(k+1)k!`; `(a)ₖ(a+k)`; `(k+1)C(n,k+1) = (n−k)C(n,k)`, `0 = 0` for `k ≥ n` | true | none |
| 1.4 dimension of recurrence kernel | `(X,1)`, `(X−2,X−1)`, `(X,X)`, `(X(X−2),1)` | dims `1`, `2`, `2`, `1`; `s + 1 = 2, 2, 2, 3` | bound true; equality under `q(nᵢ) = 0` | none |
| 2.1 `nextCoeff` of a shift; Gosper forms | `f = X³+2X²+5`, `r = 3`; `f = 7`; `(X+3)/(X(X+1))` | `2 + 3·3·1 = 11`; `0 = 0`; `(X+3)X(X+1)(X+2)` both sides | true over every field | none |
| 2.2 existence over every field | `X/(X+1)` in characteristic `ℓ`; `q = 0` | bad shift `h = ℓ−1`: `a = b = 1`, `c = ∏_{j=1}^{ℓ−1}(X−j)`, ratio `X/(X+1)`; `(0,1,1)` | true; lexicographic minimum has all three coprimalities | none |
| 2.3 divisibility, uniqueness | `b = 0`, `a₁ = 0`, `c₁ = 0`; `k = 4` family member | degenerate cases make `c` a unit or `c₁ = 0`; ratio of `(X−4, X(X−3), (X+1)(X+2)(X−4))` is `(X+3)/(X(X+1))` | true in char 0 | none |
| 3.2 rationality | `t = 1_{0}` | `(q−p)(k)z(k) = p(k)t(k)`; indicator forces `v = 0` | true; hypothesis needed | none |
| 3.3 `gosperOp`, Theorem 5.2.1 form | `a = 0`; `b = 0` | `a = 0`: `−βf = cg`, `g ∣ f`; `b = 0`: `g(X+1) ∣ f(X+1)`; general: `u(X+1)` divides `a` and `b(X+N)` | true | none |
| 3.4 soundness | `k·k!`; Example 5.2.1; `t = k−5` at `k = 4` | `z = k!`, sum `719`; `z(0..3) = −2, −1, −1/6, −1/60`; junk `z(5) = 0` gives `14 ≠ −1` | true over every field | none |
| 3.4 Gosper's theorem | `b = 0`; `a = 0`; `(−1)ᵏC(1/2,k)` | `b = 0` contradicts `p a c(X+1) ≠ 0`; `a = 0` gives `q = 0`; sum `35/128 = z(5) − z(0)` | true | none |
| 3.5 cases, bound, kernel | `deg a = 0`; char `ℓ ∣ deg x`; five Checks | coefficient of `X^{d+e−1}` is `(λe + A − B)ξ`; values `X³+X²+1`, `X²+3X+1`, `1`, `−2`; kernels `X`, `X(X+1)` | true; Case 2 holds in every characteristic | none |
| 4.1 shifts, `k`-invariants | `polyShift 2 (−1) (n²+k)` | `n²+4n+k+3`; `f(n,k)g(n,m) − f(n,m)g(n,k)` vanishes at `k = m+i` | true | none |
| 4.2 shift quotients, compatibility | `C(n,k)` at `k = −1, n, n+1`; `F = 0` | relations read `0 = 0` or `0·1 = (n+1)·0`; cleared compatibility polynomial times `F(n,k)` is `0` everywhere | true; density needed | none |
| 4.3 factorial and shift ratios | binomial data; `ℓ = −1`; `P = 0`; `z = 0`; `(a,b) = (0,0)`; `(n+k)!` | `ρ(1,0) = (n+1)/(n−k+1)`, `ρ(0,1) = (n−k)/(k+1)`; `(0)₁ = 0`; `d = 0` gives ratio `1`; realizations vanish on `n+k ≥ 0` | true | C01 |
| 5.1 Sister Celine | bounds; no factorials; `z = 0` | `(I+1)(J+1) = (2α+2)(J+1) > (2α+1)J + 2 = M + 1`; `2(δ+1) > δ+1`; `c₁₀ = 1` | true with the stated `I`, `J` | none |
| 5.2 annihilator to telescoper | `ρ(0,1) = 0`; `A = 0`, `h ≠ 0` | trivial `R = −∑aⱼρ(j,0)`; `w = h(n+1,k)ρ(1,0)/h` is `k`-invariant by the cocycle | true | none |
| 5.3 Zeilberger | binomial: `a = (2,−1)`, `R = k/(n−k+1)` | `2 − u = (n−2k+1)/(n−k+1) = R(n,k+1)v − R` | true, not vacuous (`J = 0` not always solvable) | none |
| 5.4 specialization | `C(n,k)`, junk `G` at `k = n, n+1` | `k = n`: `1−n` vs `−n`; `k = n+1`: `−1` vs `0`; both on `V(n,k)V(n,k+1) = 0` | true | none |
| 5.5 recurrence of a definite sum | Vandermonde at `(0,0),(0,1),(1,0),(1,1)`; Franel `n = 0` | `−1, 1, −4, 2` both sides; `4·10 = 16·2 + 8·1` | true | none |
| 6.1 WZ pairs | Example 7.1.1 at `(0,0)`; `C(n,k)/2ⁿ`; `(C(n,k), C(n,k−1))` | `−1/2 = −1/2`; both sides `(C(n,k−1) − C(n,k))/2^{n+1}`; `0 ≠ 1` at `(0,0)` | true | none |
| 6.2 certification, three forms | shifted pair | `S'(n) = 1 − 2^{−n}`, difference `2^{−n−1} = −G'(n,0)` | true | C03 |
| 6.3 companion identity | Example 7.1.1, `k = 1` | `f(k) − F(0,k) = g(k+1) − g(k)`; partial sums `−0.5, −0.833, −0.95, −0.986, −0.996` | true | none |

- Downstream use: value identity of a telescoper for a function realizing proper data (Summary, second headline), 6 clauses: data → 4.3; realizes → 4.2 with the shift ratios of 4.3; `aⱼ`, `R` → 5.3; `ρ(j,0)` as a product of shifts of `ρ(1,0)` → cocycle of 4.3; `R = U/V` → Mathlib `IsFractionRing.div_surjective`; identity off `D = 0` → 5.4. A scratch statement combining them elaborated with `[Field K] [CharZero K]` and no further hypothesis.
- Downstream use: WZ certification as SpecialFunctionsGeneralizedHypergeometric 4.4 and 6.4 would call it, 3 clauses: the pair → 6.1; limits of `G` and convergence → hypotheses of 6.2; sums over `k ≥ 0` with a boundary term → one-sided form of 6.2.
- Source locators checked against the text: 0 of the seeded sample of 15 targets (see Not verifiable); all 15 were checked mathematically, as in the table.
- Library declarations opened at the pin: the 24 pinned by `#check` in `Suggested.lean` (all resolve); no `nextCoeff` lemma for `comp` or `taylor` in Mathlib; no Gosper, Zeilberger, WZ or hypergeometric-term declaration in Mathlib or Tau Ceti; `PowerSeries.IsDFinite` exists in `TauCeti/RingTheory/PowerSeries/DFinite.lean`, as the scope section says.
- Cross-roadmap citations resolved on main: SpecialFunctionsHypergeometric 4.2 (Chu–Vandermonde, same formula and hypothesis), SpecialFunctionsGeneralizedHypergeometric 4.3, 4.4, 4.5, 5.1, 6.4, ClassicalArithmeticCompletion 2.59: 7 of 7.
- Elaboration: `Suggested.lean` at the pins, `sorry` the only warning; 50 theorems (49 admitted, 1 proved), 21 definitions with real bodies, no `set_option`, no admitted data. Elaborated types compared with the README statements: no lost binder, generalities agree.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no change outside the roadmap folder.
- Pull request text: counts (49 admitted, one proved helper, 21 definitions), the pins and the cited sections agree with the head.

Overlap check: read HadamardProductsAndDFiniteSeries, StirlingLahAndBellNumbers, SymbolicMethodAndCombinatorialClasses, SpecialFunctionsGeneralizedHypergeometric; nothing shared (HadamardProductsAndDFiniteSeries owns P-recursive sequences and hands hypergeometric terms away; SpecialFunctionsGeneralizedHypergeometric owns the named sums and their WZ pairs).

Source independence: 0 passages compared with 0 sources, because neither text could be read; largest share Petkovšek–Wilf–Zeilberger, 31 of 52 named citations; contents not compared with the text. By the README's own locators the layers do not follow that book's order (Layer 2 ↔ §5.3, Layer 3 ↔ §§5.1, 5.2, 5.4, Layer 4 ↔ §4.4, Layer 5 ↔ §§4.4, 6.1, 6.2, Layer 6 ↔ §7.1; Layer 1 is Kauers–Paule §§5.2–5.3).

Research link: the headline targets are Gosper's decision theorem, Zeilberger's existence of telescopers for proper hypergeometric terms and the Wilf–Zeilberger certification theorem, as given by Petkovšek–Wilf–Zeilberger 1996 and Kauers–Paule 2011; SpecialFunctionsGeneralizedHypergeometric proves named sums by these methods. Rests on the README; the sources were not read.

## Not verifiable

- Petkovšek–Wilf–Zeilberger, *A = B* (all 31 citations, including the sampled 2.1, 2.3, 3.2, 3.3, 4.3, 5.1, 5.2, 5.5, 6.1, 6.2): the copy on one author's university page answered HTTP 403 and no other legal copy was found; a request for the text is filed.
- Kauers–Paule, *The Concrete Tetrahedron* (all 21 citations, including the sampled 1.2, 1.3, 1.4, 4.1–4.3): the publisher's page is paywalled; cited by locator only.
- Seeded targets 4.1 and 5.4 carry no source locator (their routes are the roadmap's own); checked mathematically.

Automatic checks set aside as false positives: the report of a section comment in `Suggested.lean` with no declaration under it — the comment heads the `#check` lines that pin the Mathlib names the README uses, which the form rules allow.

## Source issues

- none

## For the human reviewers

- **Not tested.** Neither cited book could be read, so no page or theorem number was checked against the text, and wording and arrangement were not compared with Petkovšek–Wilf–Zeilberger (31 of 52 citations).
- **Licence.** Several `Suggested.lean` names coincide with the author's own Apache-2.0 project lean-COMB (`COMB/Hypergeometric/`), which the README's "Prior formalization" section lists, for example `exists_telescoper_of_annihilator`, `shiftRatio_add`, `IsWZPair.hasSum_symmetricIcc_eq`.
- **Scope.** The README cites two books and no primary papers (Gosper, Zeilberger, Wilf–Zeilberger); whether textbook locators suffice for these headline theorems is for you to decide.
