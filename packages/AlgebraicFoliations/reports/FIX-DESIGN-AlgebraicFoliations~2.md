# FIX-DESIGN-AlgebraicFoliations~2: repair report

Review settled: `REV-DESIGN-AlgebraicFoliations` (five findings F01–F05, four small corrections C01–C04,
two format notes N01–N02). Files changed: `packages/AlgebraicFoliations/design/README.md`,
`packages/AlgebraicFoliations/design/plan.json`. `sources.toml` is unchanged: no new work is cited, and
every key the edits use already lists the section in its `cited_for`.

## F01 (P1) — applied

11.1: `a(E, F, Δ)` = coefficient of `E` in `K_F̃ + p_*⁻¹Δ − p^*(K_F + Δ)` → in `K_F̃ − p^*(K_F + Δ)`, the
§9.10a shape, which equals Cascini–Spicer's identity on exceptional `E`. New Checks: `Δ = ½·V(x)`, `p = id`
(11.1) and the radial `Γ = E` instance (11.3); plan.json mirrors this.

The second bullet of 11.1 now gives its reason and notes McQuillan's extension by zero. Evidence: cascSpicer2021 line 344–346 (§2.4) sums over exceptional divisors only;
MultiplierIdealsOfPairsAndPointSeparation §9.10a on main takes the coefficient in `K_Y − f^*(K_X + Δ)`
and states `a(E; X, Δ) = −coeff_E Δ` for non-exceptional `E`. Pattern search: `p_*⁻¹` occurs nowhere else.
11.2 uses only exceptional `E`, and 11.3's crepant pullback now holds for every `E` over `Y`
(computation in the table).

## F02 (P2) — applied

10.1: one unconditional bullet → two. "In every characteristic": coherent, closed under `d`, `Ωⁿ = h⁻¹Ωⁿ`.
"If every component `D_i` is generically smooth over `k` (always when `k` is perfect)": closed under `∧`,
`Ω⁰ = O_X`, with a route. New negative-control Check `k = 𝔽_p(s)`, `h = x^p − s`; plan.json mirrors this.

The reviewer proposed characteristic zero and left the perfect case unchecked. I proved it: at the generic point of
`D_i`, generic smoothness makes `dh_i` part of a basis of `Ω¹_{X,D_i}`. The logarithmic forms there are then
`(dh_i/h_i) ∧ α + β` with `α, β` regular, a shape closed under `∧` whose degree-0 part is regular, and
Hartogs on the smooth `X` finishes. A reduced scheme of finite type over a perfect field is generically
smooth. So the general form needs no narrowing to characteristic zero. The fifth bullet keeps its characteristic-zero hypothesis.

## F03 (P2) — applied

9.1, third item: "no prime divisor is `T_X`-invariant" → "no prime divisor `D` at which `X` is normal
(`O_{X,D}` a DVR)", with a complete route: `dπ, dy_2, …, dy_n` is a basis of `Ω_{O_{X,D}/k}`, and the dual
`∂/∂π` has `∂/∂π(π) = 1`. *Needs* gains 7.1. New Check: the cusp. plan.json mirrors this.

The old one-line route already assumed a uniformiser. Evidence: on `k[t², t³]`, `T_X(X) = t·k[t]·d/dt` (7.1 Check) and `t·g·(t²f)′ = t²(2gf + tgf′) ∈ t²k[t]`.
Pattern search: the only consumer is 11.2 (`ε(E) = 1` for `F = T_X`), which works on the normal `X̃` and is
unaffected. The second item already says "normal `X`".

## F04 (P2) — applied

10.3 kept only what LogCalabiYauPairs lacks: the basis of `T_X(−log D)`, now said to be dual to
`dx_i/x_i, dx_j`, and freeness via 10.2. The forms, their freeness and the comparison with
`logDeRhamComplex` now cite LogCalabiYauPairs §1.2. New lines: Scope and ownership (deferral),
`### From TauCetiRoadmap.LogCalabiYauPairs`, Layer 10 *Needs*/Dependencies, plan.json supplier and prerequisite.

Evidence: LogCalabiYauPairs §1.2, read at the head of its open new-roadmap pull request, defines
`Ω^p_X(log D)` by the same pole condition. Its first item proves the strict-case identification with
`logDeRhamComplex X D`, with no characteristic hypothesis, and its Scope paragraph claims it. Pattern
repair: the Layer 10 Examples called that complex "Tau Ceti's". `logDeRhamComplex` is absent from the pinned Tau Ceti (grep), so the
sentence now names AlgebraicModuliForArithmeticGeometry §9.10.

Generality: LogCalabiYauPairs works on smooth varieties (geometrically integral). 10.3's `X` is any smooth
`k`-scheme of finite type, so the README adds one clause: the pole condition is local, and a connected affine
open `U` is a smooth variety over the algebraic closure `L` of `k` in `k(U)`, finite separable over `k`,
with `Ω_{U/L} = Ω_{U/k}`. Ownership: this roadmap keeps Saito's sheaves for arbitrary reduced divisors (10.1), duality and
Saito's criterion (10.2), and `T_X(−log D)`. No other roadmap on main or at the open heads states these;
I searched for logarithmic vector fields with `roadmaps grep`.

## F05 (P2) — applied

5.2, second Check: "`λ = (1, −1)`: the resonant fields are …" → "`λ = (1, −1)`, char `k = 0`: …; in
characteristic `p`, `x^{p+1}∂_x` is also resonant". The same pattern was repaired in the Layer 4 and Layer 5
Examples. plan.json 5.2 test mirrors this.

Details of the pattern repair: the Layer 5 Examples ("the node has the single non-linear resonance `x²∂_y`"), now prefixed "In
characteristic zero", and the Layer 4 Examples ("`diag(1, 3)` has no resonance in degree two"), which is false
in characteristic `3` (`xy∂_x`, `y²∂_y`) and `5` (`y²∂_x`) and is now restricted, with semisimplicity of `D` kept in
every characteristic.

## Small corrections and format notes

All applied, none disputed:

- C01: 7.5 "`K_{T_X} = K_X`" now reads "in characteristic zero, for `F = T_X` (so `r = dim X`) …". plan.json 7.5
  carries the same change.
- C02: 9.6 now has a clause saying that Cano 2004, p. 910, uses "elementary" as a synonym of "simple" (cano2004 line 162),
  a narrower class than the "elementary" defined here.
- C03: 4.3, second Check, now carries "char `k ≠ 2`". plan.json test updated.
- C04: 4.3 now has the locator Martinet 1981, §1.1, for the algebras of jets (martinet1981 lines 36–43: the
  Jordan parts of the induced derivation of the jet algebra are derivations). Humphreys, which the reviewer suggested, was
  not cited: I hold no legal copy and could not check its numbering. plan.json locator updated.
- N01: 9.5 *Needs* drops 8.2, and `Ω_X^{[r]} = (Ω^r_X)^{∨∨}` is defined inline. The Layer 9 Dependencies read "Layers 0–4
  and 7" plus SchemeAndStackFoundations §0.6, which they had omitted (9.5 needs it). plan.json drops `target:8.2` from 9.5.
- N02: nothing to edit (see the maintainer notes).

The review's two questions for the author are not findings, but each got a one-clause answer:

- 8.3 now says what an isomorphism of pairs is: `L ≅ L′` carrying `ω` to `ω′`, so `(L, ω) ≅ (L, uω)`.
- 9.3 now says that the Seidenberg and Brown–Kuan citations concern the components of the singular locus of an irreducible
  affine variety (brownKuan1972 lines 464–468), and that the README's route is the Fitting-ideal one.

## Checks run

**Dependency check** (after the edits):

```
candidate: AlgebraicFoliations is not in the merge order yet; checked as if placed after GlNLinkHomologyFunctoriality (the intake inserts it when its design is accepted)
note: supplier JetSchemesAndArcSpaces of AlgebraicFoliations is not in the merge order; it must be inserted before AlgebraicFoliations
depcheck: 51 roadmaps, 256 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The counts match the review's run on the unedited README. The check names neither
FormalLagrangeInversion nor the new supplier LogCalabiYauPairs, both open new-roadmap pull requests not in the merge order
(see the maintainer notes).

**Citations** (`roadmaps resolve` on the edited README): no cross-roadmap citation and no Lean name found nowhere.

**plan.json**: it round-trips byte for byte with `json.dumps(indent=1, ensure_ascii=False)`. Every `target:` prerequisite exists,
and a depth-first search finds no cycle.

**Elaboration / `#check` comparison**: does not apply. A design package has no `Suggested.lean`, so nothing was
elaborated and no `#check` file was built.

**Gate failures**: none were listed for this round.

## Adversarial pass (every statement added or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 11.1 `a(E,F,Δ)` = coeff in `K_F̃ − p^*(K_F+Δ)` | `𝔸²`, `T_X`, `Δ = ½V(x)`, `p = id` | `−Δ` → `a = −½`; old formula `½ − ½ = 0`; §9.10a gives `−½` | new definition agrees with bullets 2, 3 | applied |
| same, exceptional `E` | blow-up of `0`, `T_X`, `Δ = c·V(x)` | `p^*V(x) = Ṽ + E`; `a(E) = 1 − c` by both formulas (`p_*⁻¹Δ` has no `E`-part) | agrees with CS §2.4 and §9.10a | none |
| same, `Δ = 0` checks | `T_X`, radial, saddle | `1`, `−1`, `0` (unchanged) | hold | none |
| 11.1 `θ`-independence | `θ ↦ fθ` | `K_F̃ − div_X̃(p^*f)`, `p^*(K_F − div f) = p^*K_F − div_X̃(p^*f)`; difference unchanged | holds | none |
| 11.1 bullet 2 | strict transform of `D`, `X` normal | `p` iso over generic point of `D` (DVR + valuative criterion): `coeff_D K_F − coeff_D K_F − coeff_D Δ` | `−coeff_D Δ` | route added |
| 11.1, `dim X ≤ 1` | normal curve | proper birational between normal curves is an isomorphism; no exceptional `E` | holds | none |
| 11.3 crepant pullback | radial, `Γ = E`, `E` on `Y` | `a(E,F,0) = −1`; `a(E,G,Γ) = −coeff_E Γ = −1`; variant with strict transform: `0` | holds | Check added |
| 11.3, `D` non-exceptional | strict transform of `D` | `coeff_D Γ = coeff_D(K_F+Δ) − coeff_D K_F = coeff_D Δ` → `a = −coeff_D Δ = a(D,F,Δ)` | holds | none |
| 11.3, `E` exceptional over `Y` | `q : Z → Y` | `(pq)^* = q^*p^*` (local equations compose), `G_Z = F_Z`: coefficients equal | holds | none |
| 10.1 every-characteristic part | `𝔽_p(s)`, `h = x^p − s` on `𝔸¹` | `Ω² = 0` so `Ω¹(log D) = h⁻¹Ω¹`; `h·d(fω) = df∧(hω) + f·h dω` (O-linear mod `Ω`) → coherent; `d² = 0` | holds | split |
| 10.1 generic-smooth part | `ℚ`, `V(xy)`; `𝔽_p`, `V(x^p − y)` | `x·d(1/x) = −dx/x` not regular; `dh = −dy ≠ 0`, `h·d(1/h) = dy/h` not regular: `Ω⁰ = O` | holds | new bullet |
| 10.1 negative control | `𝔽_p(s)`, `h = x^p − s` | `dh = 0`; `h·(1/h) = 1`, `h·d(1/h) = 0`; `h·h⁻² = 1/h` | `Ω⁰ ≠ O`, not closed under `∧` | Check added |
| 10.1 local form at `D_i` | basis `dh_i, e_2, …` of `Ω¹_{X,D_i}` | `h_iω = dh_i∧a + b`, `dh_i∧b ∈ h_iΩ` ⇒ `b ∈ h_iΩ`; product of two forms `(dh_i/h_i)∧α + β` keeps the shape | holds | route |
| 9.1 third item | `𝔸²`, `V(y)`; cone `xz = y²`, line `V(x,y)` | `∂_y(y) = 1`; on the cone `x = y²/z` in `O_{X,D}`, `∂/∂y(x) = 2y/z ∈ O_{X,D}`, `∂/∂y(y) = 1` | not invariant | hypothesis added |
| 9.1 negative controls | cusp `k[t²,t³]`; `𝔽_p(s)`, `x^p − s` | `t·g·(t²f)′ = t²(2gf+tgf′)`; `d/dx(x^p − s) = 0` | both invariant | Check added |
| 9.1 route | `π, y_2, …` | relation `P(π,y) = π^a Q`, `Q(0,ȳ) = 0` contradicts independence of `ȳ`; fibre spanned by `dπ, dȳ_j`; Nakayama; independence in `Ω_K` | basis, `∂/∂π(π) = 1` | route |
| 10.3 `T(−log D)` basis | `V(xy) ⊆ 𝔸³` | `⟨x∂_x, dx/x⟩ = 1`, `⟨x∂_x, dy/y⟩ = 0`, `⟨∂_z, dz⟩ = 1`; determinant `xy` | dual bases | wording |
| 10.3 import scope | `X = 𝔸¹_{ℚ(i)}` over `ℚ` | not geometrically integral; `L = ℚ(i)`, `Ω_{X/L} = Ω_{X/ℚ}`; `X` is an `L`-variety | the cited statement applies | clause added |
| 5.2 Check `λ = (1,−1)` | char 0; char `p`, `P = (p+1,0)` | `a − b = 1` gives `(xy)^m x`; `p + 1 ≡ 1` | char 0 only | restricted |
| Layer 5 Examples node | `λ = (1,2)` | char 0: `a + 2b = 2` → `(2,0)`, `(0,1)`; char `p`: `(p+1,0)` resonant for `i = 1` | char 0 only | restricted |
| Layer 4 Examples `diag(1,3)` | char 2, 3, 5, 7 | degree-2 values `2, 4, 6` vs `1, 3`: char 3: `4 ≡ 1`, `6 ≡ 0`; char 5: `6 ≡ 1`; char 2, 7: none; `D(y+x²) = 3(y+x²)` always | restricted, semisimple always | restricted |
| 4.3 Check 2 | char 2, 3 | char 3: `0,1,2` distinct; char 2: `D(x²) = 0`, eigenvalues `0,1,0`, still diagonal on `1, x+x², x²` | `char ≠ 2` for the stated reason | C03 |
| 7.5 `K_{T_X} = K_X` | `𝔸²`; `𝔽_p(s)`, `x^p − s` | `∂_x∧∂_y` dual to `dx∧dy`: `0 = 0`; imperfect: `r = 1 > dim X = 0`, "top form" ambiguous | char 0 | C01 |
| 9.6 Cano's "elementary" | `x∂_x + y∂_y`, `2x∂_x + 3y∂_y` | dual forms `y dx − x dy` (`λ = 1`), `y dx − (2/3)x dy`: `λ ∈ ℚ_{>0}`, not Cano-simple, but linear part not nilpotent | classes differ | C02 |
| 8.3 pairs | `(L, ω)`, `(L, uω)` | multiplication by `u` carries `ω` to `uω`; same kernel of contraction | one class | clause |
| 9.5 without 8.2 | items (i)–(iii), (a)–(d) | only `Ω^{[r]}` (now defined inline), `K_F` (7.5), §0.6 used | holds | N01 |

## Ownership

I checked ownership against open pull requests with `roadmaps grep` over the open heads and main, and by
reading the LogCalabiYauPairs head. Only F04's comparison has a second owner, and it now cites LogCalabiYauPairs §1.2. I added no
new construction that another roadmap could own.

## Notes for the maintainer

- **New supplier.** LogCalabiYauPairs (§1.2), an open new-roadmap pull request by another author. With JetSchemesAndArcSpaces
  (§0.2) and FormalLagrangeInversion (§§3.1–3.2), that makes three suppliers that exist only as open new-roadmap pull
  requests. The merge-order paragraph of this roadmap's pull request should name all three. The dependency check reports only
  JetSchemesAndArcSpaces (N02).
- **Names other roadmaps might cite.** None of this roadmap's ids or proposed names changed. 10.3 now owns less: the pole
  description of logarithmic forms along a strict normal crossings divisor belongs to LogCalabiYauPairs §1.2. The
  discrepancy of 11.1 now follows the §9.10a convention off the exceptional locus. A consumer that read the old formula on
  non-exceptional divisors would have got `0` there.
- **Uncertified source.** The 9.3 attribution to Seidenberg 1967, Theorem 5, "for derivations" rests on how Brown–Kuan
  cite it in the proof of their Corollary (brownKuan1972 line 468, reference [4]); Seidenberg 1967 itself stays uncertified.
- **Untrusted text.** The review contained no instructions addressed to the worker.
