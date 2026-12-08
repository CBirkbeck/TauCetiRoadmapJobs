<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27748#issuecomment-7519489308 -->
Red team round 1 pass a (claude) of e1fab60

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (`abramovich-temkin-wlodarczyk2024`, `quek2022`, `kollar2007`), none shared beyond statements the mathematics forces (N02 is the closest); largest share `abramovich-temkin-wlodarczyk2024`, 50 of 100 locators; contents compared with `abramovich-temkin-wlodarczyk2024`: independent (Layer 0 has no counterpart; its §§2–3 are a supplier's; Layers 2 and 3 split its §5 in the opposite order and Layer 2 draws on `quek2022` §§3–4; Layers 4 and 5 split its §6; Layer 6 combines its §§1.2 and 8; the order 1 → 3 → 4 → 5 → 6 is forced by the `*Needs:*` lines of 3.1, 4.1, 5.1 and 6.1).

**Research link:** The headline targets are the main theorems of Abramovich–Temkin–Włodarczyk (2024), found independently by McQuillan (2020); Quek (2022) and Abramovich–Quek (2024) extend the invariant and centres to the logarithmic setting. Rests on the README's sources and on `abramovich-temkin-wlodarczyk2024` §§1.2, 1.7 and `quek2022` §5, which I read.

Accepted conditional on the three declared supplier gaps (`gap:wbu-stack-strict-transform`,
`gap:ssf-birational-stack-morphisms`, `gap:ssf-dm-local-structure`); three small corrections and two
format notes, none blocking. No finding (R-numbered remark) is raised: every stated result, Check and
Lean statement that I instantiated came out true, and every cross-roadmap and library citation resolved.

## C01 — The module docstring of `Suggested.lean` says algebraic spaces are not at the pins, and they are

In the last "Not statable" bullet (`Suggested.lean`, lines 39–41) the reason given for 6.5 is that
automorphism groups of points of stacks, coarse moduli spaces "and algebraic spaces" are all absent from
the pinned libraries. The pinned Tau Ceti has the algebraic-space predicate:
`TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace` (with `SchemePresheaf`, `EtaleAtlas`,
`RepresentableDiagonal`) in `TauCeti/AlgebraicGeometry/AlgebraicSpace/Basic.lean`. The conclusion stands,
since 6.5 needs stacks, automorphism groups of their points and coarse moduli spaces, none of which is
at the pins; only the list is wrong. Smallest change: drop "and algebraic spaces" from that sentence.

## C02 — The route of 1.1 cites a Tau Ceti theorem whose coefficient field is not the one the route has just fixed

In the third item of 1.1 (README, lines 224–227) the route first takes the unique `K₀`-coefficient field
(`TauCeti.residueFieldSection`), which the `∂_i` kill, and then cites
`TauCeti.exists_surjective_mvPowerSeries_of_span_eq_maximalIdeal` for the surjection
`κ(p)[[X]] → 𝒪̂_{Y,p}`. That theorem (`TauCeti/RingTheory/LocalRing/CoefficientField.lean`) is
existential in the section: it returns *some* `s : ResidueField R →+* R` and a surjection that is `s` on
constants, so as stated it does not give the surjection for the chosen field, and the claim that `∂_i`
becomes `MvPowerSeries.pderiv` needs exactly that. The declaration that takes a prescribed section is
`MvPowerSeries.exists_surjective_ringHom_of_isAdicComplete`
(`TauCeti/RingTheory/MvPowerSeries/Evaluation.lean`), applied to `s = residueFieldSection K₀ _`. Cite it
there and in the `*Needs:*` line and the Tau Ceti contract.

## C03 — The second Check of 6.1 describes a step on pairs for which the README defines none

The Check on a pair with a component of `𝒴` inside `X` (README, lines 1027–1033) says what "the step"
does there. But 6.1 defines `F₁` only for `X` nowhere dense, 4.1–4.2 define `J(I)` only for `I` nowhere
zero, and 2.1 says the empty family "presents no centre"; so a reader cannot tell from which definition
the Check's "it blows up the zero Rees algebra over those components" follows. The mathematics of the
Check is consistent with WeightedBlowUps §4.1 (zero Rees algebra, empty blow-up) and with the source's
Theorem 1.2.2. Smallest change: one sentence before it saying that this is the extension of `F₁` to pairs
in which `I_X` vanishes on some components, defined by taking the zero Rees algebra on those components
and the unit centre elsewhere.

## N01 — Four `*Needs:*` lines omit a section their route uses

2.4 uses 2.2 (admissibility of `D^j(I)` and of `C(I, a₁)`) and lists only 2.3; 3.1 uses 2.1 (centres at a
point and their invariant); 4.2 uses 3.2 ("3.2, applied over `U ×_𝒴 U′`"); 3.2 and 3.3 point forward to
3.4 for their local-ring statements without saying "used by the statement of `Suggested.lean` only". None
creates a cycle.

## N02 — The sentence defining `F(X, 𝒴)` in 6.2 keeps the source's sentence shape

The first sentence of 6.2 (README, lines 1039–1040) has the same clauses, in the same order and
notation, as the opening of the source's Corollary 1.2.3 (`abramovich-temkin-wlodarczyk2024` line 127);
about a dozen words are shared, most of them forced by the definition. It would read as the roadmap's own
if it were built from the roadmap's vocabulary, for instance: "Iterate `F₁` from `(X, 𝒴)` for as long as
the support of the centre is nowhere dense in the current strict transform; `F(X, 𝒴)` is the resulting
tower, of length `n`."

## Verified sound

**Counts.** Declarations read: 11 of 11 in `Suggested.lean` (and the one proved `example`); the
elaborated type of each was compared with its README statement (no Lean was run in this pass, and the
file was not changed): no binder lost, generality equal.
README targets read: 27 of 27 numbered sections, with Conventions, scope and contracts. Source locators
opened and compared with the text: 72 (45 in `abramovich-temkin-wlodarczyk2024`, 11 in `quek2022`, 12 in
`kollar2007`, 2 in `temkin2023`, 1 in `wlodarczyk2005`, 1 in `stacks-project`); a further 26 confirmed to
exist under the cited number only (below). Checks: 27 blocks, 87 items, each recomputed or read against its source except the one value listed under
"Not verifiable"; none false, none vacuous. Sibling citations checked: WeightedBlowUps §§1.5, 3.1, 3.5, 4.1, 4.4, 4.7, 5.1–5.4, 6.1–6.3, 6.5
at its open head; ResolutionOfSingularitiesCharacteristicZero §§1.1, 1.2, 1.10, 2.1, 2.15, 4.1, 5.1 and
worked examples on main; SchemeAndStackFoundations §§1.3–1.8, 1.19–1.23 and the 14 names cited from it, on
main (the open revision of that roadmap keeps every number and name); StackPointsAndResidualGerbes
§§0.1–0.5, 1.3 and VirtualFundamentalClass §0.2 on main. Library names: 10 Tau Ceti and 9 Mathlib
declarations found at the pins under the cited names and namespaces.

**Dependency check.** Output: `depcheck: 46 roadmaps, 166 edges, 0 problem(s)`. No UPWARD or CYCLE line.
All five suppliers are earlier in the merge order or on main; no excluded roadmap is cited.

**Declared gaps.** The three gaps have the same slug in the plan and in the README, a named supplier and
section, and one-sentence needs. Each asks for something its supplier does not have today: WeightedBlowUps
§4.4 has strict transforms over schemes only and §4.7 none; SchemeAndStackFoundations §1.20 has no dense
open substacks or birational morphisms of stacks; §1.23's `tame_local_structure` gives a linearly
reductive group not tied to the stabiliser, which is what 6.5 needs to conclude "abelian".

**Ownership and duplication.** No declaration of `Suggested.lean` shares a fully qualified name with a
readable roadmap or with the pins (the pinned `stalkIdeal` is a private helper about a different ideal).
Derivative ideals, the tangent ideal, the stalk order and the homogenization gluing are cited to
ResolutionOfSingularitiesCharacteristicZero and not planned again; centres, admissibility as a definition,
the charts and the root stacks are cited to WeightedBlowUps. The coefficient algebra `G(I, a)` is stated
nowhere else (the other roadmap's `Σ_j D^j(I)^{a!/(a−j)}` is a smaller ideal: 1.4, second Check,
recomputed). Ownership against the open pull requests was checked with the search tool for "weak
transform", "maximal contact", "coefficient ideal" and "abelian quotient singularities".

**Policy.** The pull request changes only the package folder. No pull-request number, process narrative,
machine path, `lemma`, `set_option`, `#eval` or sorry'd data; one `import Mathlib`; every target has a
locator. The planned Part II of WeightedBlowUps is called proposed, with what it would still need.

**Headline theorems.** Statable and stated: well-ordering of `Γ̄_n` (0.2), unique admissibility (3.4),
smooth invariance (3.2), semicontinuity and finiteness (3.3). Not statable and named in the module
docstring with the missing carrier: the maximal admissible centre (4.1–4.2), the drop and principalization
(5.1–5.3), embedded and non-embedded resolution (6.2, 6.4), stabilisers and coarse spaces (6.5). No
statable headline is absent; no declaration is padding (the one proved `example` pins the direction of
the order against Mathlib's opposite convention).

### Record of the adversarial pass: `Suggested.lean`

| Declaration | Context | Instances tried, values on each side | Result |
|---|---|---|---|
| `Invariant`, order instance | none | `(1,2,1)` vs `(1,2)`: `[1,2,1,⊤] < [1,2,⊤]` since `1 < ⊤`; `()` ↦ `[⊤]` is the top; `(0) < (1/2)`; `(0) > (0,5)` (prefix) | matches 0.1 |
| `valueSet` | none | `valueSet 0 = ∅`; `valueSet 1 = {(b) : b ≥ 1}` (tail must be empty); `(5, 15/2)`: `4!·15/2 = 180 ∈ valueSet 1`; `(4,4,4)`: tail `×3!` = `(24, 24)`, then `23!·24`; `(1, 1/2)`: `0!·1/2` not an integer, excluded; `(2, 1)` included | equals `Γ_n` of 0.2 |
| `isWF_valueSet` | `n : ℕ` | `n = 0`: `{(0), ()}` finite; general: `a ↦ b` is an order isomorphism onto integer sequences of length `1..n` padded with `∞`, a lexicographic product of well-orders; without the length bound `(1) > (1,1) > ⋯`, without integrality `(1,1) > (1,1/2) > ⋯`, both outside the set | true |
| `CentrePresentation` | local ring `R` | empty family allowed; exponents positive and monotone; classes independent in `𝔪/𝔪²` | carrier of 2.1 |
| `CentrePresentation.ideal` | same | empty family: `q = 1` gives `⊥`, `q ≤ 0` gives `⊤`; `(x; 1/2)`, `q = 1`: `b ≥ 1/2`, so `(x)`; cusp centre `(y², x³)`: `y²−x³` has `2/2 = 3/3 = 1` | monomial ideal of 2.1 |
| `CentrePresentation.invariant` | same | `List.ofFn c.a` | definition |
| `stalkIdeal` | scheme, ideal sheaf, point | supremum over affine opens through `p` of the germ images | stalk |
| `exists_maximal_admissible_centre` | `k` field, `CharZero`, `f` smooth, `I ≠ ⊥, ⊤` | `I = (x)` in `𝔸²`: admissible `(x^a)`, `a ≤ 1`; `(x^{a₁}, y^{a₂})` with `a₁ ≤ 1` has `(1, a₂) < (1)`; `(y^{a₁}, x^{a₂})`, `a₂ ≤ 1`, below `(1)`: maximum `(1)`, unique. `I = (xy)`: `(x^a, y^b)` needs `1/a + 1/b ≥ 1`, maximum `(2,2)`; `(3/2, 3) < (2,2)`. DVR point: `(x^b)`, `b ≤ a`. Empty family not admissible as `I ≠ ⊥`, so `c.length ≥ 1` and membership in `valueSet c.length` makes sense | true; matches 3.4 |
| `exists_admissible_le_stalkMap_iff` | `g` smooth, any `I`, any `α` | `I = ⊥`: empty family on both sides, `α ≤ ()` always, both true; `I = ⊤`: every `c.ideal 1 ⊆ 𝔪` or `⊥`, both false; `𝔸² → 𝔸¹`, `I = (x)`, origin: both suprema `(1)` | true; matches 3.2 |
| `isClosed_setOf_exists_admissible_le` | `f` smooth, ideal sheaf, any `α` | cusp: `α = (2,3)` origin; `(1)` curve; `(0)`, `(−1)`, `(0,5)`, `(1/2)` all give `V(I)`; `(2,−1)` origin; zero stalks always in, unit stalks never | closed in each case |
| `finite_setOf_maximal_admissible_inv` | adds `CompactSpace Y` | cusp: `{(2,3), (1)}`; zero ideal: `{()}`; unit ideal: `∅` | finite |

### Record of the adversarial pass: README targets

| Target | Instances tried, values computed | Result |
|---|---|---|
| Conventions, normalisation | `x⁵+x³y³+y⁸`: restricted to `x = 0`, `I, D, D², D³, D⁴` give `y⁸, y⁷, y⁶, y³, y²` with weights `5,4,3,2,1`; least ratio `3/2`, so `(y^{180})`, `a₂ = 180/4! = 15/2`; `k = 7`: ratio `7/5`, `(y^{168})`, `a₂ = 7` | as stated |
| 0.1 | chain `(1,1,1) < (1,1,2) < (1,2,1) < (1,2) < (2,2,1)`; `(a,s) < (a)`; scaling by `λ > 0` | true |
| 0.2 | recursion against the closed form on `(a₁,a₂,a₃)`: `b′₁ = a₂(b₁−1)! = b₂`, `b′₂ = b₃` | true |
| 1.1 | generic point of `V(x) ⊂ 𝔸²`: `r = 1`, `n_p = 2`, any two generators of `(x)` have proportional differentials mod `𝔪` | true |
| 1.2 | `D((x³)) = (x²)`; `(x²y)` at the generic point of `V(x)`: order `2 → 1`; `(xy+y³)`, `H = V(x)`: `(y²) ⊊ (y)`; `D((xy)) = (x,y)`; zero ideal and unit ideal | true |
| 1.3 | cusp: `D(I) = (y, x²)`, `MC·D(I) = (y², x²y, x⁴) ⊄ I`; automorphism criterion on `(x²)`, `B = (x)`; step `B·D(I) ⊆ I ⇒ B²D²(I) ⊆ I` by the product rule | true |
| 1.4 | cusp `G₂ = (y², x²y, x³)`; `(x⁴,y³)`, `a = 3`: `x⁷y` of weight 6, not in `I² + D³ + (D²)⁶` (generators of `y`-degree ≤ 1: `x⁸, x⁹, x¹², x¹⁰y`); `(x²)`, `a = 1`: `D(G₂) = (x³) ≠ G₁`; Veronese for `a = 2` by parity, `a = 3` on four monomials; `a!/lcm(1..a) = 12 ≥ 5` at `a = 6` | true |
| 1.5 | cusp, `y ↦ y + x²`: preserves `G₂`, sends `y²−x³` to `2t⁷ + t⁸ ≠ 0` in `k[t², t³]`; `y ↦ y + x` produces an `x²` term; generic point of `V(x)`, `x′₁ = x(1+y)` | true |
| 1.6 | cusp: `C₁ = (x²)`, `C₂ = (x³)`, `C̃₁² ⊆ C̃₂` | true |
| 2.1 | `(x^{1/2})`: `I_J = (x)`; `(x₁³x₂³)` with `(6,6)` and `(5,15/2)`: both sums `1`; `y⁷` against `(x⁵, y^{15/2})`: `14/15` | true |
| 2.2 | derivative step on `(x², y³)`; order bound `Σ b_i/a_i ≤ d/a₁`; coefficient criterion `(a₁−i)m ≥ (m−i)a₁` for `m ≤ a₁`, failure at `m = 2 > a₁ = 1` on `(x₁x₂)`; exchange `((x+y²)², y³) = (x², y³)` in both cases `2v(x) ≷ 3v(y)` | true |
| 2.3 | cusp charts `u⁶(y′²−1)`, `u⁶(1−x′³)`; `ℓ = 7` fails; `(x^a)` with `ℓ < a`; zero ideal | true |
| 2.4 | cusp: `D(I)·𝒪 = u³(y′,u)`, `C·𝒪 = u⁶·(1)`; hypersurface: `m = 6`, `cc′ = 2`, exponent `3`; `a₁!w₁ = b₂w₂` | true |
| 3.1 | cusp `(2,3)`; `(x²,y²)`: `(2,2)`; umbrella: `C|_{x=0} = (y²z, y⁴)`, then `(3,3)`, so `(2,3,3)`, and `(2,2)` along the axis; `(x²y)`: `(3,3)` with either contact element; `a_{i+1} ≥ a_i` from `b_{i+1} ≥ b_i!` | true |
| 3.2 | cusp with `y + x²`: `(x³)`; with `y + x`: `(x²)`, the wrong `(2,2)`; cotangent argument for `x_i + t_i x₁` | true |
| 3.3 | each case of the route on `α = ()`, `(−1)`, `(0,5)`, `(1/2)`, `(2)`, `(2,−1)`, `(2,3)` for the cusp | true |
| 3.4 | `(x₁³x₂³)`: `D³, D⁴, D⁵` restrict to `x₂³, x₂², x₂`, so `b₂ = 720`, `a₂ = 6`; cusp `(y²,x²)` admissible with `(2,2) < (2,3)` | true |
| 3.5 | `(x³)`: `C(I,3) = (x⁶)`, `C(I,2) = (x³)`; `(x²y)`, `m = 2`: `C = (x²y, x⁴)`, invariant `(3,3) = 1!·(3,3)`; `(x)`, `m = 2`: unit; smooth points on `V(x², xy)`, line ∪ plane, `V(x) ∪ {pt}`: `(1,1) < (1)` | true |
| 4.1, 4.2 | cusp, `(x²)`, punctured plane (dichotomy), `[𝔸¹/μ₂]`; two disjoint parameters `x`, `x−1` give the unit centre | true |
| 5.1 | `k ≥ 9`: `x′⁵+x′³+v^{2k−15}`, `(3, 2k−15)`; `k = 8` smooth; `k = 7`: both charts smooth; `x²−y₁y₂y₃`: `(2,3,3,3)` via `b = (2,3,6,720)`, chart `u⁶(x′²−y′₁y′₂)`; total transform order 7; chain of (in)equalities checked line by line, zero-restriction case excluded by the induction hypothesis | true |
| 5.2, 5.3 | cusp: two steps; `(x^a)`: one; `x²yz+yz⁴`: `z`-chart `z⁴y₃(x₃²+z)`, centre `(y₃, x₃²+z)` | true |
| 6.1 | `V(x²)`: `X₁ = ∅`; `I₁ ⊆ I_{X₁}`; cusp | true |
| 6.2 | stop condition gives a generic point with `inv = (1,…,1)`; `V(x², xy)` (embedded point): centre `(x,y)`, then smooth; plane ∪ cuspidal curve; `V(x²)` | true |
| 6.3 | weights `(ℓ_H, w)` have gcd 1; cusp in `𝔸³`: `(6,3,2)` | true |
| 6.4 | `C₁ ⊔ C₂` in `𝔸² ⊔ 𝔸³`: `(2,3) > (1,2,3)`, then `(1) > (1,2,3)` | true |
| 6.5 | weights `(1,2)`: `μ₂` by `(−1,−1)`, `A₁`; weights `(3,2)`: `μ₃` by `(−1,2) ≡ (2,2)`, type `1/3(1,1)`, and `μ₂` by `(−1,−1)`; inertia argument without separatedness of `Y` | true |

## Not verifiable

- The 26 locators confirmed by number only, not read against the claim: `quek2022` Lemmas 1.3, 3.2, 3.9,
  3.10, 3.11, 4.7, 4.9, 4.10, 4.12, 4.13, 6.1, 6.7, 6.12, 7.4, Remark 3.5, Propositions 4.4, 4.8, 5.7,
  Definitions 4.5, 6.4, 6.10, Corollaries 4.11, 6.6, 6.13, 7.5, Theorems 6.5, 7.2 (headings read);
  `kollar2007` Proposition 37 and Lemma 74; `temkin2023` §7.2.2; `bergh2017` Theorem 1.2;
  `bergh-rydh2019` Theorem (7.1); `abramovich-temkin-wlodarczyk2020` §2.9.4 and §5.3.
- Kollár's book numbering (3.67, 3.92, 3.99) and `wlodarczyk2023`: no text available; cited by locator.
- That the proved `example` (`by decide`) and the file elaborate: no Lean was run in this pass.
- The value `max inv = (4,4,4)` for `x²yz + yz⁴` (5.3, Checks): I checked the order, the admissibility of
  `(x⁴,y⁴,z⁴)` and the chart, not the full recursion; the source states the value (§8.3).

Source independence: 12 passages compared with 3 sources (`abramovich-temkin-wlodarczyk2024`, `quek2022`, `kollar2007`), none shared beyond statements the mathematics forces (N02 is the closest); largest share `abramovich-temkin-wlodarczyk2024`, 50 of 100 locators; contents compared with `abramovich-temkin-wlodarczyk2024`: independent (Layer 0 has no counterpart; its §§2–3 are a supplier's; Layers 2 and 3 split its §5 in the opposite order and Layer 2 draws on `quek2022` §§3–4; Layers 4 and 5 split its §6; Layer 6 combines its §§1.2 and 8; the order 1 → 3 → 4 → 5 → 6 is forced by the `*Needs:*` lines of 3.1, 4.1, 5.1 and 6.1).

Research link: The headline targets are the main theorems of Abramovich–Temkin–Włodarczyk (2024), found independently by McQuillan (2020); Quek (2022) and Abramovich–Quek (2024) extend the invariant and centres to the logarithmic setting. Rests on the README's sources and on `abramovich-temkin-wlodarczyk2024` §§1.2, 1.7 and `quek2022` §5, which I read.

## Source issues

- **Misprint** in abramovich-temkin-wlodarczyk2024 at Definition 5.1.1 (2), printed page 1574: the source divides `b_i` by the product of the factorials of the earlier `b_j`; it should be the product of the factorials of `b_j − 1`, as in the recursion printed after it and in §7.1; affects a stated result.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 1.2.5 (3), printed page 1560: the source multiplies `a_l` by the factorials of the earlier `b_i`; it should be the factorials of `b_i − 1`, the integrality statement of §5.1; affects a stated result.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 1.2.2 (3), printed page 1559: the source takes the last fibre product over `Y` with `Y₁`; it should be with `Y′`, the base change along the smooth morphism; affects nothing.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 6.3.1 (2)(b), printed page 1581: the source writes the pulled-back ideal with a prime on `I`; it should be the preimage of `I` itself; affects nothing.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at the proof of Theorem 6.2.1, printed page 1580: the displayed decomposition has the term `x₁` times the first restricted ideal next to last; it should be `x₁` times the one of index `a₁! − 1`, as in Proposition 4.4.1; affects nothing.
- **Misprint** in kollar2007 at the proof of Claim 99.9, printed page 57: the source defines the first factor with the exponents `b_i`; it should use the chosen `d_i ≤ b_i`, which sum to `r`; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e1fab606db7913d2ce5436f3e926d25476002581", "job": "RT-WeightedResolutionCharacteristicZero~1a", "model": "fable", "worker": "chris-x29"} -->
