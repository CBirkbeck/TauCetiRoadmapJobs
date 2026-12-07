# FIX-DESIGN-AdditivePolynomialsAndWoundUnipotentGroups~2

Repair of the design (`packages/AdditivePolynomialsAndWoundUnipotentGroups/design/README.md`,
`design/plan.json`, `sources.toml`) against the review REV-DESIGN-AdditivePolynomialsAndWoundUnipotentGroups
(four findings F01–F04, eight small corrections C01–C08, three notes N01–N03). There is one review,
so findings are named by their plain ids. The review's text names some findings R01–R04 in its
running prose; these are F01–F04.

## F01 (P1) — applied

5.6, second bullet: "with `c` acting on `W_i` by `c^(1 − pⁱ)`" → "`c ∈ k^×` acts on `W_i` by
multiplication by `c^(p(1 − pⁱ))`, an element of `kᵖ`", with the identification of classes, a
`kᵖ`-linear complement `W_0`, a three-line route from Russell's normalized action, and a new Check
(`p = 2`, `k = 𝔽_2(t)`, `W_0 = t·k²`, `c = t`) separating the two exponents. Plan 5.6 statement and
test `action_exponent` follow.

Evidence: Russell defines the action of `U_n` on normalized `τ` by `ρ·τ = ρ⁽ⁿ⁾·τ·ε(ρ)^(−pⁿ)` (Rus70,
after Theorem 2.5, p. 534; `Rus70` line 272). For `n = 1`, `ρ = c ∈ k^× = U_1`:
`cᵖ·aᵢFⁱ·c⁻ᵖ = cᵖ·c^(−p^(i+1))·aᵢFⁱ = c^(p(1 − pⁱ))·aᵢFⁱ`. The exponent printed at `Rus70` line 277 is
OCR-damaged, so the witness is this computation.

## F02 (P1) — applied

Option (a) of the review: the statement is owned here. A new bullet of 3.4, "Extensions of
subgroups of `𝔾_a`" (a commutative extension of a closed `Q ⊆ 𝔾_a` by `𝔾_a` with `V_E = 0` splits,
over any field), with a complete route. The nonsmooth converse of the Verschiebung criterion now
has its own route. Gap *witt-extensions* is deleted. A new Check covers `W_2` over `α_p`.

Why this repair: the gap had no supplier and the review found no owner. I searched by object
(`roadmaps grep` for "elementary unipotent", "zero Verschiebung", `V_G = 0` over main and the open
heads) and found none: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 supplies `F_G`, `V_G`,
`V∘F = p` and, for finite `G`, `V_G` as the Cartier dual of `F_(G^D)`, but no splitting statement.
Elementary unipotent groups are this roadmap's subject (scope, Layer 3), so it is the natural owner.
The route uses only material that is already here or supplied. Restricting the criterion to smooth `G`
(option (c)) would have narrowed a statement below what Mil15, Remark 15.47 and DG70, IV §3, 6.6
support.

Route as stated, checked step by step:
- Reduction to `k̄`: a splitting is a preimage of the coordinate under the restriction
  `P(E) → P(𝔾_a)`. That map commutes with base change (1.4), and `(k̄ ⊗ W) ∩ V = W` for subspaces.
- Dévissage: `Q = 𝔾_a` or `Q = ker(g·Fʳ)` with `g(0) ≠ 0`, filtered by `α_p ⊆ Q` with
  `Q/α_p ≅ ker(g·Fʳ⁻¹)`.
- The cases `𝔾_a` and constant `Q`: `V_E = 0` gives `p·E = 0`.
- `α_p`: an explicit cocycle computation in `k[x, x′]/(xᵖ, x′ᵖ)`. In degrees `< p` Lazard's lemma
  applies, in degree `p` the normalization removes the pure powers, and the degrees `p + 1, …, 2p − 2`
  are killed by the coefficient of `xⁱx′x″^(d−i−1)`, which gives `(d − i)aᵢ = (i + 1)aᵢ₊₁`. Then
  `V_(W_2) = (x, y) ↦ (0, x)` (Mil15, §13 j; `Mil15` lines 9112–9120).
- The converse: unipotence from `G_red` and the Cartier dual of `G/G_red`, then Milne's pushout
  induction (`Mil15` lines 10839–10859).

## F03 (P1) — applied

Option 1 of the review: the statement is owned here. 6.5 gains a bullet "General lines are
transversal": there is a dense open set of pairs of distinct points of `𝔸^d` whose line meets
`Z_K` in a finite étale scheme. Its route is a dimension count (at most `2d − 1` in the
`2d`-dimensional pair space). The general-`Z` bullet now has a route through it. Gap *bertini-lines*
is deleted from the README, the Layer 6 Dependencies and the plan.

Ownership: SchemeAndStackFoundations §4.13 (main) owns `bertini_smoothness`, for general hyperplane
sections of smooth `X ⊆ ℙⁿ` over infinite fields. It does not give lines meeting a generically
smooth `Z` étale, because iterating hyperplanes gives no open set of lines. On the review's
question: EtaleDualityAndPerverseSheaves states its Bertini lemma for hyperplane sections of smooth
`V` under unramified maps (Katz, Lemma 3.5). AlgebraicModuliForArithmeticGeometryPartII has no
Bertini statement on main. Its *bertiniForPairs* exists only in an open revision, which is never a
supplier, and is about pairs. So neither covers lines in `𝔸^d`. The statement follows the proof of
Con15, Cor. 3.9 (`Con15` lines 773–800).

## F04 (P2) — applied

6.3, fifth bullet: "A normal subgroup with (W) of a smooth unipotent group with (S) is central" → "A
smooth normal subgroup with (W) …", citing Oes84, V 4.2 b), where algebraic groups are smooth
(`Oes84` lines 1940–1945). The route now says where smoothness enters (density of `k_s`-points;
(W) over `k_s` by 6.2). A new Check, `α_p × α_p ⊂ U_3`, shows the statement fails without
smoothness. Plan 6.3 statement and test `alphap2_in_U3` follow.

## Small corrections and notes (all applied, none disputed)

- C01: in the route of 8.3, "(W) is preserved by 6.2" now reads "by 6.3, which covers every
  separable extension". 6.3 is added to the Needs line of 8.3 and to the plan's prerequisites. I
  checked the other uses of 6.2: 6.4 and 9.2 already cite 6.3, and the rest concern algebraic
  extensions.
- C02: 4.3 now says "the fourth bullet of 4.1". Con15, Exercise U.8(ii) concludes
  `Hom(U, 𝔾_a) ≠ 1` (`Con15` line 1456).
- C03: the scope now leaves only "the basic theory of pseudo-reductive groups" to ReductiveGroups
  Layer 9D, and Con15, Prop. 5.10, Cor. 5.12–5.13 and Prop. 5.14 move to the unowned paragraph. I
  checked that Layer 9D on main cites Theorem F.3.7 only as a locator. The same pattern appeared in
  Downstream consumers: ReductiveGroups Layer 9D, a supplier, was listed as consuming 6.6. That
  bullet is removed, and ReductiveGroups is removed from the plan's `consumers`.
- C04: FunctionFieldArithmetic is dropped from the consumers bullet, the Drinfeld-modules scope line
  and the plan's `consumers`. FunctionFieldArithmetic on main has neither `L{τ}` nor Drinfeld
  modules. The DrinfeldModulesAndTModulesPartII bullet now says that its Anderson `t`-modules take
  values in `Mat_d(L[τ])`, which I verified on main. FunctionFieldArithmetic §3.1 stays cited for
  Artin–Schreier theory.
- C05: 5.5 now reads `τ_1⁽ᵐ⁾ = (ρ⁽ⁿ⁾·τ + Fⁿ·σ)·c⁻¹` with `m = n − n_1` and the coefficient twist of
  the Conventions, and "For `n ≥ 1` one may take `deg ρ < n`" (degree in `F`), with the reason
  stated. The `n ≥ 1` comes from the adversarial pass: at `n = 0` no `ρ` has degree `< 0`, and
  Russell's `pⁿ⁻¹` fails there too. The plan's 5.5 statement follows.
- C06: 4.5 (Gabber's route) now uses the `k̄`-span, which is closed under multiplication by
  `(1 − γ)(1 − δ) = (1 − γ) + (1 − δ) − (1 − γδ)`. It is defined over `k_s` by density and descends by
  Galois stability. Added: Needs SchemeAndStackFoundations §1.24 and gap *separable-points-dense*;
  Layer 4 Dependencies; the plan's 4.5 prerequisites; 4.5 in the gap's `neededBy`.
- C07: the plan's `needs` for *radicals-separable* now names both `R_u,k` and `R_k`; I checked that
  ReductiveGroups on main states no separable compatibility for the solvable radical. The `needs`
  for *maximal-smooth-subgroup* now names existence and compatibility with separable extensions.
- C08: the route of Tits' bullet in 3.4 now proves that `G°` is unipotent: `G° = G°_u × T` by
  ReductiveGroups Layer 5 (`G = G_u ⋊ T` over `k̄`), and a torus killed by `p` is trivial
  (ReductiveGroups Layer 4). Layer 4 is added to the Needs line of 3.4, the Layer 3 Dependencies and
  the plan's 3.4 prerequisites.
- N01: the bold label of 8.2 is now "Extensions of split unipotent groups by groups of
  multiplicative type split". Its locator, Con15, Lemma 5.7, is kept, and both references in the
  route of 8.3 now cite "(8.2)".
- N02: "No other roadmap plans …".
- N03: 8.3 now says that for unipotent `G` its `G_split` is that of 6.4, since a unipotent group has
  no quotient `𝔾_m`; the plan's 8.3 statement follows. In 3.4, `d_n` is now defined in place: the gcd
  of the `binom(n, i)`, which is `1` or a prime `≠ p` (checked against Tau Ceti `TauCeti.lazardGcd`
  and `TauCeti.lazardCocycle`, `RingTheory/FormalGroup/SymmetricCocycle/Basic.lean`).
- Questions for the author: the Bertini question is answered under F03. For the second, 3.3 now has
  a route for exactness. `P(G″) → P(G)` is injective with image the maps vanishing on `G′`, and the
  monomorphism `G′ → G` goes to an epimorphism under the equivalence. Check: `0 → α_p → 𝔾_a → 𝔾_a → 0`
  through `F` gives `0 → k{F} → k{F} → k{F}/k{F}F → 0` (right multiplication by `F`).

## Checks

Dependency check (on the final README):

    candidate: AdditivePolynomialsAndWoundUnipotentGroups is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 250 edges, 0 problem(s)

No UPWARD or CYCLE line.

- `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name that is found
  nowhere.
- `design/plan.json` round-trips exactly as `json.dumps(indent=1, ensure_ascii=False)` with no final
  newline.
- In the plan, every `gap:` prerequisite matches a `gaps` entry and every `neededBy` item lists the
  gap. A DFS over the `target:` prerequisites finds no cycle.
- Counts: 43 targets, 84 tests (81 + 3), 6 gaps (8 − 2), all with named suppliers.
- `Suggested.lean`: a design has none, so the elaboration and `#check` comparison do not apply.
- Every line I added is at most 100 characters. The 13 longer lines that remain were in the README
  before this round.

## Adversarial pass (new or changed statements)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.6, `E(k, 1)` action | `p = 2`, `k = 𝔽_2(t)`, `c = t`, `i = 1`; `k` perfect | `cᵖaᵢc^(−p^(i+1)) = c^(p(1−pⁱ))aᵢ`; `t⁻²·t = t⁻¹ = t(t⁻¹)² ∈ W_0`; old `t⁻¹·t = 1 ∉ W_0`; perfect `k`: `W_0 = 0`, `E(k,1) = {𝔾_a}` | old false, new true | exponent, route, Check |
| 3.4, extensions of `Q ⊆ 𝔾_a` with `V = 0` | `Q = 0`; `ℤ/p` (`g = F − 1`); `α_p` with `p = 2, 3`; `α_(p²)`; `𝔾_a` | `p = 2`: only `c_2 = r·xx′`; `p = 3`: `δ(x²x′²) = 2x²x′x″ − 2xx′x″² ≠ 0` mod `(x³, x′³, x″³)`, so `a_2 = 0`; `α_(p²)/α_p ≅ α_p` via `F`; pushout of `W_2` along `s`: `V = (x, y) ↦ (0, s·x)` | true | new bullet |
| 3.4, Check `W_2` over `α_p` | `p = 2`, `p` general | `p·(x, y) = (0, xᵖ) = 0`; `C_p` coefficient at `x·x′^(p−1)` is `binom(p,1)/p = 1`; `δh` has degree `< p` (for `p = 2`, `δ(h_1x) = 0 ≠ −xx′`) | true, non-split, `V ≠ 0` | new Check |
| 3.4, nonsmooth converse | `μ_p`; `α_p`; `ℤ/p`; `α_p × ℤ/p`; `W_2` over `α_p` | `V_(μ_p)` is an iso, excluded; `α_p`: `G_red = 1`, dual algebra `k[t]/(tᵖ)` is local; `ℤ/p`: `G_red = G`; `W_2` over `α_p`: `V ≠ 0`, excluded | true | route |
| 3.4, `G°` unipotent (C08) | `G° = 𝔾_m` over `k̄` | `[p]` on `𝔾_m` has kernel `μ_p ≠ 𝔾_m`; `X* = ℤ` is torsion-free | a torus killed by `p` is trivial | route clause |
| 3.4, `d_n` (N03) | `n = 6`; `n = 4, p = 3`; `n = 9, p = 3` | `d_6 = 1`; `d_4 = 2`, invertible mod 3; `n = 9 = 3²` excluded | true | definition in place |
| 5.5, bound on `ρ` | `n = 0`; Check `(F², 1 + aF)` | at `n = 0`, `deg ρ < 0` is impossible but `ρ = 1` works; `m = 1`, `(1 + bF)⁽¹⁾ = 1 + bᵖF = τ`, `deg ρ = 0 < 2` | needs `n ≥ 1` | added `n ≥ 1` |
| 6.3, normal (W) subgroup central | `α_p × α_p ⊂ U_3`; `Z ≅ 𝔾_a`; `N = 1` | conjugate `(0, b, c + a′b)`; `N(k[x]) = 0`; `(1,0,0)(0,ε,0) = (1,ε,ε)`, `(0,ε,0)(1,0,0) = (1,ε,0)`; `Z` lacks (W) | old false, new true | smoothness, Check |
| 6.5, transversal lines | `d = 0` (`Z = ∅`); `d = 1` (`Z` finite étale); `Z = {y = xᵖ}`; `Z = {x² = 0}`; `{t² = a}`, `p = 2`, `a ∉ k²` | `(d−2)+(d−1)+2 = 2d−1 < 2d`; `{y = xᵖ}`: tangent lines are horizontal, a bad set of dimension 3; `x = αy + β` gives `αᵖyᵖ − y + βᵖ`, derivative `−1 ≠ 0`; the last two are nowhere smooth, excluded | true | new bullet |
| 4.5, Gabber's span (C06) | identity; `𝔾_a ⊂ U_2` | both sides of the identity equal `1 − γ − δ + γδ`; the span is `k̄·e_12`, defined over `k` | true | route |
| 8.3, `G_split` (N03) | `U_3`; Rosenlicht's group | both definitions give `U_3`; both give `1` | agree | clause |
| 8.3, regular extension (C01) | `k′ = k(x)` | separable and not algebraic: 6.3 applies, 6.2 does not | citation corrected | 6.2 → 6.3 |
| 3.3, exactness route | `0 → α_p → 𝔾_a → 𝔾_a → 0` (via `F`) | `0 → k{F} →(·F) k{F} → k{F}/k{F}F → 0`, exact | true | route |

## For the maintainer

- Gaps: *witt-extensions* and *bertini-lines* no longer exist. Their statements are now 3.4
  (extensions of subgroups of `𝔾_a`) and 6.5 (general lines are transversal). No other roadmap cites
  either slug: the design is not on main.
- The plan's `consumers` no longer list ReductiveGroups (a supplier) or FunctionFieldArithmetic (no
  `L{τ}` on main).
- No name that another roadmap cites changed. Layer ids, section numbers and target ids are
  unchanged.
- `sources.toml`: Mil15's locator now includes §13 j (Witt schemes and their Verschiebung), and
  *witt-extensions* is removed from its `cited_for`. No new source was needed, and no
  `needs-references.toml` was written.
- Ownership against open pull requests: I checked by object with `roadmaps grep` over main and all
  open heads, for the extension lemma, the Bertini statement for lines and the pseudo-reductive
  corollaries.
- Nothing in the review or the other roadmaps read as an instruction.
