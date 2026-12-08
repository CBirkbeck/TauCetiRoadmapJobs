<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27748#issuecomment-7521493184 -->
Red team round 2 pass a (claude) of 7a07241

Verdict: accepted

**Source independence:** 27 passages compared with 4 sources (`abramovich-temkin-wlodarczyk2024`, `quek2022`, `kollar2007`, `temkin2023`), none shared beyond formulas, standard names and runs of at most five words (the closest are the third items of 5.3 and 6.2 beside `abramovich-temkin-wlodarczyk2024` lines 133–135, and N04); largest share `abramovich-temkin-wlodarczyk2024`, 48 of 92 locators in the layers; contents compared with `abramovich-temkin-wlodarczyk2024` (§§1–8): independent (Layer 0 has no section of it; its §§2–3 are a supplier's; Layer 1 adds 1.1–1.2 and takes its §4.1 and §4.2 in the opposite order; Layers 2 and 3 split its §5 with §5.2 before §5.1, forced by the `*Needs:*` line of 3.4; Layers 4 and 5 split its §6; Layer 6 gathers its §1.2, the end of §6.3 and §8).

**Research link:** The headline targets are Theorems 1.2.2, 1.2.5, 5.3.1, 6.2.1, 6.3.1 and 8.1.1 of Abramovich–Temkin–Włodarczyk (2024), found independently by McQuillan (2020); Quek (2022) and Abramovich–Quek (2024) build the logarithmic theory on the same invariant and centres. Rests on the README's summary and scope and on `abramovich-temkin-wlodarczyk2024` §§1.2, 1.7, 5, 6, 8, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted, conditional on the three declared supplier gaps (`gap:wbu-stack-strict-transform`,
`gap:ssf-birational-stack-morphisms`, `gap:ssf-dm-local-structure`); one small correction and four format
notes, none blocking. This is the second round. Every remark of the first round is repaired at this head
(table below), no repair introduced an error, and the full pass, run again on every statement, Check and
Lean declaration, produced no finding (no S-numbered remark).

Source independence: 27 passages compared with 4 sources (`abramovich-temkin-wlodarczyk2024`, `quek2022`, `kollar2007`, `temkin2023`), none shared beyond formulas, standard names and runs of at most five words (the closest are the third items of 5.3 and 6.2 beside `abramovich-temkin-wlodarczyk2024` lines 133–135, and N04); largest share `abramovich-temkin-wlodarczyk2024`, 48 of 92 locators in the layers; contents compared with `abramovich-temkin-wlodarczyk2024` (§§1–8): independent (Layer 0 has no section of it; its §§2–3 are a supplier's; Layer 1 adds 1.1–1.2 and takes its §4.1 and §4.2 in the opposite order; Layers 2 and 3 split its §5 with §5.2 before §5.1, forced by the `*Needs:*` line of 3.4; Layers 4 and 5 split its §6; Layer 6 gathers its §1.2, the end of §6.3 and §8).

Research link: The headline targets are Theorems 1.2.2, 1.2.5, 5.3.1, 6.2.1, 6.3.1 and 8.1.1 of Abramovich–Temkin–Włodarczyk (2024), found independently by McQuillan (2020); Quek (2022) and Abramovich–Quek (2024) build the logarithmic theory on the same invariant and centres. Rests on the README's summary and scope and on `abramovich-temkin-wlodarczyk2024` §§1.2, 1.7, 5, 6, 8, which I read.

## C01 — The route of 3.4 derives the fourth item from inputs that give only one of its two inclusions

An implementer proving the fourth item of 3.4 from its route (README, lines 748–749: "follows from the
second at the points `q`, with 3.3") gets `inv_I ≤ inv_I(p)` on a neighbourhood `U` (3.3 and the
well-ordering) and `V(J) ∩ U ⊆ {inv_I = inv_I(p)}` (the second item at `q`, `J` being an admissible centre
at `q` of invariant `inv_I(p)`), and then is stuck: neither the second item nor the closedness of
`{inv_I ≥ α}` says that a point `q ∈ U` with `inv_I(q) = inv_I(p)` lies on `V(x₁, …, x_k)`. The statement
is true, and this inclusion is the "only if" half of the `↔` of
`exists_maximal_admissible_centre_nhds`. What proves it is the induction of 3.1: `inv_I(q) = inv_I(p)`
gives `ord_q(I) = a₁`, so `q ∈ V(D^{a₁−1}(I)) ⊆ V(x₁)` (1.3, second item), `x₁` is a maximal contact
element at `q` with the same `I[2]`, and the concatenation of 3.1 reduces to `I[2]` on `V(x₁)`; the base
case is `I = (x₁^{a₁})` near `p`, where `ord_q(I) = a₁` exactly on `V(x₁)`. This is how the source argues
(`abramovich-temkin-wlodarczyk2024` lines 826–827). Checked on the cusp: `inv = (2, 3)` forces
`ord = 2`, so `q ∈ V(y, x²)`, the origin. Smallest change: add to the route "for the inclusion of
`{inv_I = inv_I(p)}` in `V(J)`, by induction on `k` with 1.3 (a hypersurface of maximal contact contains
`{ord ≥ a₁}`) and the concatenation of 3.1".

## N01 — Two letters carry two meanings where they meet: `n` is the dimension in `Γ̄_n` and the number of steps in `𝒴_n`, `X_n` (5.3, lines 978–986; 6.1–6.2, lines 1024, 1058, 1078), and `k` is the base field and the length of the invariant in one sentence of the docstring of `exists_maximal_admissible_centre` ("`Γ_k`, `k` the number of parameters") and of 3.4 (line 754). Another letter for the length of the tower, and "`Γ_m`, `m` the number of parameters", would remove the clash.

## N02 — 1.1 (line 225) and 1.5 (line 399) use that the `K₀`-coefficient field is unique; the pinned declaration that says so is `TauCeti.eq_residueFieldSection` (it needs the residue field formally unramified over `K₀`, which holds as `κ(p)` is finite separable over `K₀`), while the README names only `TauCeti.residueFieldSection`, which gives existence. Naming it in the route and in the Tau Ceti contract would let a reader find the uniqueness.

## N03 — The contract of `gap:wbu-stack-strict-transform` (lines 1355–1359) does not end with its section as the two SchemeAndStackFoundations contracts do ("Section: §1.20", "Section: §1.23"); the plan records §4.7, and the bullet mentions §4.7 only as what the strict transform is obtained from. "Section: §4.7" would make the three uniform.

## N04 — The witness chain `(1, 1, 1) < (1, 1, 2) < (1, 2, 1) < (1, 2) < (2, 2, 1)` of the Conventions (line 100) and of 0.1, Checks, is the source's own instance (`abramovich-temkin-wlodarczyk2024` line 685, in §5.1), cited in 0.1 and not in the Conventions. It is one formula and it is cited; a chain of the roadmap's own (for instance `(2, 2) < (2, 3) < (2) < (3, 1)`) would serve as well, if the author prefers.

## Round 1: each remark at this head

| Round-1 remark | Repaired passage at this head | Status |
|---|---|---|
| pass a, C01 (docstring said algebraic spaces are absent from the pins) | `Suggested.lean`, lines 40–42: "they need stacks, automorphism groups of their points and coarse moduli spaces, none of which is at the pins" | repaired; no algebraic-stack or Deligne–Mumford declaration exists in the pinned Mathlib or Tau Ceti (searched) |
| pass a, C02 (1.1 cited a Cohen surjection with an unspecified section) | README, lines 226–229: "`MvPowerSeries.exists_surjective_ringHom_of_isAdicComplete`, applied to `s` and the `x_i`, gives a surjection … that is `s` on constants and sends `X_i` to `x_i`"; the `*Needs:*` line (239) and the contract (1328–1331) name it | repaired; the declaration, in `TauCeti/RingTheory/MvPowerSeries/Evaluation.lean`, takes a prescribed `s : A →+* R` surjective modulo `I` and a finite family spanning `I`, which is what the route supplies (`A = κ(p)`, `I = 𝔪`) |
| pass a, C03 (6.1's second Check used an undefined step) | lines 1044–1046: "The definition of `F₁` above, made for `X` nowhere dense, extends to such pairs by taking as centre the zero Rees algebra over those components and the unit centre elsewhere" | repaired; agrees with WeightedBlowUps §4.1 (zero Rees algebra, empty blow-up) and §6.5, last Check |
| pass a, N01 and pass b, C02 (`*Needs:*` lines) | 2.4 (line 614) lists 2.2; 3.1 (664) lists 2.1; 4.2 (880) lists 3.2; 6.1 (1036) lists 3.1 and 0.2; 3.2 (690–691) and 3.3 (704–706) say "3.4 enters only that reading, not the statement or the route" | repaired; no cycle (2.2 needs 2.1 and Layer 1; 3.4 needs 3.1–3.3) |
| pass a, N02 (6.2's first sentence kept the source's shape) | lines 1056–1058: "start from `(X₀, 𝒴₀) = (X, 𝒴)` and put `(X_{i+1}, 𝒴_{i+1}) = F₁(X_i, 𝒴_i)` for as long as the support of `J̄(X_i, 𝒴_i)` is nowhere dense in `X_i`" | repaired; a step is taken only when the centre is nowhere dense, so `X_{i+1}`, the closure of `X_i` off the centre, is never empty and `F₁` stays defined |
| pass b, C01 (5.3's Check on `x²yz + yz⁴`) | lines 993–1001: the `z`-chart coordinates, the weak transform `y₃(x₃² + z)`, "the first centre of the sequence that meets this chart", and the `y`-chart with order `3` along `x₂ = z₂ = 0` | repaired; recomputed (table below) |
| pass b, C03 (support clause of 3.4 neither stated nor named) | applied differently: `exists_maximal_admissible_centre_nhds` (`Suggested.lean`, lines 158–180), named in 3.4 (lines 757–763), in the guide (62–65) and in the module docstring | repaired; the new statement is true as typed (table below); its source locator, Theorem 5.3.1 (4), exists and says this (`abramovich-temkin-wlodarczyk2024` line 804) |
| pass b, N01 (pointer in 1.2's first Check) | lines 284–286: the pointer follows `D((x³)) = (x²)` and mentions the `𝔽₃` case | repaired; both values are in the Checks of ResolutionOfSingularitiesCharacteristicZero §2.15 on main |
| pass b, N02 (Kollár's book numbers) | References, lines 1406–1409: Theorem 3.67, Theorem 3.92, Proposition 3.99 paired with Theorem 76, Theorem 92, Proposition 99 | repaired, as far as the lecture and the source's citations show (the book was not read) |
| pass b, N03 (`WeightedBlowUpsPartII`) | no edit, with the reason that both places already say "proposed" and "not in this roadmap" | settled; the reason holds (lines 1248, 1295) |

## Verified sound

**Counts.** Declarations read: 12 of 12 in `Suggested.lean`, with the order instance and the one proved
`example`; each elaborated type was compared with its README statement (no Lean was run in this pass):
no binder lost, generality equal. Targets read: 27 of 27 numbered sections, with the Conventions, scope
and contracts, every line. Source locators opened and compared with the claim: 68 (19 in
`abramovich-temkin-wlodarczyk2024`, 40 in `quek2022`, 5 in `kollar2007`, 2 in `temkin2023`, 2 in
`abramovich-temkin-wlodarczyk2020`, and Stacks Tag 06A6 and `wlodarczyk2005` Lemma 2.9.5 counted with
them); a further 19 confirmed under the cited number by their first lines. Checks: 27 blocks, 87 items,
each recomputed or read against its source; none false, none vacuous. Sibling citations checked at this
round's copies: the 14 cited sections of WeightedBlowUps at its open head (§§1.5, 3.1, 3.5, 4.1, 4.4, 4.7,
5.1–5.4, 6.1–6.3, 6.5 read in full); SchemeAndStackFoundations §§1.3–1.8, 1.19–1.23 on main (§§1.19, 1.20,
1.23 read; the 14 code names found, and found again with the same numbering at the head of its open
revision); StackPointsAndResidualGerbes §§0.1–0.5, 1.3 and VirtualFundamentalClass §0.2 on main;
ResolutionOfSingularitiesCharacteristicZero §§1.1, 1.2, 1.10, 2.1, 2.15, 4.1, 5.1 and worked examples on
main (read). Library names: 10 Tau Ceti and 9 Mathlib declarations opened at the pins, each under the
name and namespace the README gives, with the hypotheses the routes use.

**Dependency check.** Output: `depcheck: 47 roadmaps, 176 edges, 0 problem(s)`. No UPWARD, CYCLE or
`moved:` line. WeightedBlowUps is the line before this roadmap in the merge order; the other four
suppliers are on main; no excluded roadmap is cited.

**Declared gaps.** The three slugs are in the plan and in the README with one supplier and one section
each (N03). Each asks for what its supplier lacks today: WeightedBlowUps §4.4 defines strict transforms
over a scheme and §4.7 has none; SchemeAndStackFoundations §1.20 has no dense open substack, birational
or generically representable morphism; §1.23's `tame_local_structure` gives a linearly reductive group
that is not identified with the stabiliser. `keel_mori` there has exactly the hypotheses 6.5 uses
(locally of finite presentation, finite inertia, no separatedness) and the flat base change 6.5 quotes.

**Ownership and duplication.** Searched by object in the roadmaps on main, at the open heads and in the
board's package index: "maximal admissible centre", "abelian quotient singularities" and "generically
representable" occur nowhere else; coefficient ideals, maximal contact and weak transforms occur in
ResolutionOfSingularitiesCharacteristicZero (ordinary blow-ups, marked ideals; cited by section, its
smaller coefficient ideal compared in 1.4) and, for multi-weighted blow-ups of affine space only, in
WeightedBlowUps §7.3, whose scope section hands the invariant, maximal contact and coefficient ideals to
this roadmap. No declaration of `Suggested.lean` has the name of a declaration of another roadmap's
file; the pinned libraries have no derivative ideal, coefficient ideal of this kind, Zariski–Riemann
space or algebraic stack, and their only `stalkIdeal` is a private helper for another ideal.

**Policy.** The pull request changes only the package folder (README.md, Suggested.lean, metadata.toml,
three reports). No pull-request number, process narrative, machine path, extraction line number, `lemma`,
`set_option`, `#eval` or sorry'd data in the README or the Lean file; one `import Mathlib`; every target
has a locator.

**Headline theorems and padding.** Statable and stated: well-ordering of `Γ̄_n` (0.2); unique
admissibility with the support of the centre (3.4, two theorems); smooth invariance (3.2);
semicontinuity and finiteness (3.3). Not statable and named in the module docstring with the missing
carrier, which is absent at the pins: the maximal admissible centre (4.1–4.2), the drop and
principalization (5.1–5.3), embedded and non-embedded resolution (6.2, 6.4), stabilisers and coarse
spaces (6.5). None of the six theorems follows by one tactic or one library lemma; the five definitions
are those the statements need; the one proved `example` fixes the direction of the order against
Mathlib's.

### Record of the adversarial pass: `Suggested.lean`

| Declaration | Context | Instances tried, values on each side | Result |
|---|---|---|---|
| `Invariant`, order | none | `(1,2,1)` ↦ `[1,2,1,⊤]`, `(1,2)` ↦ `[1,2,⊤]`: `1 < ⊤` at the third place, so `(1,2,1) < (1,2)`; `()` ↦ `[⊤]` above `[0,⊤]`; `(0,5)` ↦ `[0,5,⊤] < [0,⊤]` | prefix larger, `()` top, as 0.1 |
| `valueSet` | none | `n = 0`: `∅`; `n = 1`: `{(b) : b ≥ 1}`; `(5, 15/2)`: `4!·15/2 = 180`; `(4,4,4)`: tail `3!·(4,4) = (24,24)`, then `23!·24`; `(2,1)`: `1!·1 = 1`, in; `(1, 1/2)`: `0!·1/2`, out; recursion against the closed form: `b′₁ = a₂(b₁−1)! = b₂`, `b′₂ = a₃(b₁−1)!(b₂−1)! = b₃` | equals `Γ_n` |
| `isWF_valueSet` | `n` | `n = 0`: `{(0), ()}`; in general `a ↦ b` preserves the order (same factor on a common prefix) onto integer sequences of length `1..n`, compared with `⊤` appended, a lexicographic product of `n + 1` well-orders; controls `(1) > (1,1) > ⋯` and `(1,1) > (1,1/2) > ⋯` leave the set | true |
| `CentrePresentation`, `.ideal`, `.invariant` | local ring | empty family: `ideal 1 = ⊥`, `ideal q = ⊤` for `q ≤ 0`; `(y, x; 2, 3)`, `q = 1`: `(y², x²y, x³)`; `(x; 1/2)`, `q = 1`: `2b ≥ 1`, `(x)`; a presentation in `𝒪_{Y,p}` spreads to weighted regular parameters near `p` (the `dx_i` stay independent) | the carrier of 2.1 |
| `stalkIdeal` | scheme | supremum over affine opens through `p`; for a quasi-coherent ideal each term is already the stalk | the stalk |
| `exists_maximal_admissible_centre` | `CharZero`, `f` smooth, `I ≠ ⊥, ⊤` | cusp: `(2,3)` against `(y², x²)` with `(2,2)`, `((y+x²)², x³)` with the same ideals; node `(xy)`: `1/a + 1/b ≥ 1` with `a ≤ b`, maximum `(2,2)`, `(3/2, 3) < (2,2)`; `(x)` in `𝔸²`: `(x^a, y^b)` with `a ≤ 1` is below `(1)`; `a′₁ = a₁` forces the linear part of `x₁` into the span of the `x′_j` with `a′_j = a₁`; dimension `0`: no nonzero proper ideal | true |
| `exists_maximal_admissible_centre_nhds` | adds an ideal sheaf, stalk at `p` nonzero and proper | cusp at `0`: off the curve the stalk is `⊤`, no admissible presentation, and `y, x` do not both vanish; on the curve minus `0`, `(1) < (2,3)`; zero stalks, which would give `()` above `c.invariant`, do not occur on the component of `p` (`I_p ≠ 0` in a domain gives `I_η ≠ 0`), so `U` is taken inside it; `(x²y)` at the generic point of `V(x)`: `(2)`, with `U` avoiding the origin, where the order is `3`; without `hI′`: false | true |
| `exists_admissible_le_stalkMap_iff` | `g` smooth, any `I`, any `α` | `I = ⊥`: empty family on both sides, `α ≤ ()`; `I = ⊤`: both sides false, the stalks being nonzero rings; otherwise `I·𝒪` is proper (local map) and nonzero (flat local map), and both sides read `α ≤ inv` | true |
| `isClosed_setOf_exists_admissible_le` | ideal sheaf, any `α` | the set is the zero components (open and closed) together with `{I_p ≠ 0, 𝒪 : inv ≥ α}`; cusp: `(2,3)` origin, `(1)`, `(1/2)`, `(0)`, `(0,5)`, `(−1)` the curve, `(2,−1)` origin | closed |
| `finite_setOf_maximal_admissible_inv` | adds `CompactSpace Y` | cusp `{(2,3), (1)}`; zero ideal `{()}`; unit ideal `∅` | finite |

### Record of the adversarial pass: README targets

| Target | Instances tried, values computed | Result |
|---|---|---|
| Conventions | `x⁵+x³y³+y^k` on `x = 0`: orders of `D^i(I)`, `i = 0..4`: `k, k−1, k−2, 3, 2` against weights `5..1`; least ratio `3/2` (`k ≥ 8`), `7/5` (`k = 7`): `180`, `168`; `180/4! = 15/2`, `180/5! = 3/2 < 5`; line with infinitely many origins: quasi-compact opens meet finitely many origins | as stated |
| 0.1, 0.2 | scaling, `(a,s) < (a)`, `(0) <` positive; order type `Σ_a (Γ_{n−1} + 1)` | true |
| 1.1 | generic point of `V(x) ⊂ 𝔸²`: any two elements `xu, xv` of `𝔪` have differentials `u dx, v dx` modulo `𝔪`, rank one, so no coordinates; a root `α` of a separable `P` over `K₀` has `P′(α)∂_iα = 0`, and `∂_jα = −P^{∂_j}(α)/P′(α)` stays in the coefficient field | true |
| 1.2 | `D((x²y)) = (x²y, xy, x²)` at the generic point of `V(x)`: order `2 → 1`; `(xy+y³)`: `(y²) ⊊ (y)`; `ord ≥ a ⟺ p ∈ V(D^{a−1})`, zero and unit stalks included | true |
| 1.3 | `x_i ↦ x_i + λb` has Jacobian `1 + λ∂_ib(0)`, invertible off one `λ`; `b₁ = −x₁` is no automorphism, and the statement quantifies over automorphisms only; cusp `MC·D(I) = (y², x²y, x⁴)` | true |
| 1.4 | weight exactly `j` against `≥ j`: lowering one factor from `D^i T^{a−i}` to `D^{i+1}T^{a−i−1}` shows the two agree; Veronese `a = 3`, `N = 6`: each of the 21 minimal exponent vectors of weight `≥ 12` splits into two of weight `≥ 6`; `a!/lcm = 1, 2, 2, 12, 12, 48` for `a = 3..8` against `a − 1`; `(x⁴,y³)`: `x⁷y` | true |
| 1.5 | `φ*x₁ = x₁⊗1 = 1⊗x′₁ = φ′*x′₁`; the criterion of 1.3 with `B = MC`: `MC·D(G_j) = G₁G_{j−1} ⊆ G_j`; cusp `y ↦ y + x²`; surface `{x = x̃(1+ỹ), y = ỹ}` | true |
| 1.6 | cusp: `C₁ = (x²)`, `C₂ = (x³)`, `C̃₁² = (x⁴) ⊆ C̃₂` | true |
| 2.1, 2.2 | rounding `(x^{1/2})`; derivative step lowers `Σ b_i/a_i` by at most `1/a₁`; `(a₁−i)/a₁ ≥ (m−i)/m ⟺ a₁ ≥ m`; adding `x_j` with `a_j ≤ a_i` to `x_i`: `a_iv(x_i + λx_j) ≥ min(a_iv(x_i), a_jv(x_j))`, symmetric; cusp: `x ↦ x + y` allowed, `y ↦ y + x` not | true |
| 2.3, 2.4 | cusp charts; `∂_{x′_m}(π^*f) = u^{cw_m}π^*(∂_{x_m}f)`; exponents `ℓc − cw₁ = (a₁−1)w₁c`, `ℓ(a₁−1)! = a₁!w₁`; hypersurface: `m = 6`, `cc′ = 2`, exponent `3` | true |
| 3.1 | umbrella: `C\|_{x=0} = (y²z, y⁴)`, order `3`; then `(z⁶)` or `(y⁶)` with either contact element, `a₃ = 6/(1!·2!) = 3`; `a_{i+1} ≥ a_i` from `b_{i+1} ≥ b_i!`; `(a)` exactly for `(x^a)` | true |
| 3.2 | `x_i + t_ix₁`: `x′₁ = Σ c_ix_i` lies in their span exactly when `c₁ = Σ_{i≥2} c_it_i`; take `t = 0` if `c₁ ≠ 0`, one `t_i = 1` otherwise | true |
| 3.3 | each case of the route on the cusp; `{inv > α} = {inv ≥ α⁺}` with `α⁺` the successor in the well-ordered `Γ̄_n` | true |
| 3.4 | `(x₁³x₂³)`: `D³, D⁴, D⁵` restrict to `x₂³, x₂², x₂`, `b₂ = 720`, `a₂ = 720/5! = 6`; fourth item: C01 | true |
| 3.5 | `(x³)`: `C(I,3) = (x⁶)`, `C(I,2) = (x³)`; `(x)`, `m = 2`: unit; smooth points: `c = 0` excluded by `c ≥ 1`; a proper prefix of `(1,…,1)` would give codimension below `c`; `V(x) ∪ {pt}`: `(1,1) < (1)` | true |
| 4.1, 4.2 | overlap of `J_p(I)` with the unit centre off `V(x)`: some `x_i` is a unit, `min a_iv(x_i) = 0`; family `(1,…,1)` with the same exponents is WeightedBlowUps §6.5's presentation of `0`; punctured plane; compatibility in both cases of the maxima | true |
| 5.1 | `inv_p(C) = (a₁−1)!·(a₁, inv(I[2])/(a₁−1)!) = (a₁!, inv(C\|_H))`; `ℓ_Hcc′ = b₂w₂c = a₁!w₁c`; `k ≥ 9`: `x′³·unit + v^m`, ratios `m/3 ≤ (m−1)/2 ≤ m−2` for `m ≥ 3`, `a₂ = 2m/2! = m`; `k = 7`: `x′⁵ + vx′³ + 1` and `1 + uy′³ + y′⁷`, each with a nonvanishing partial on its zero locus | true |
| 5.3 | `x²yz + yz⁴`: `z`-chart `z⁴·y₃(x₃² + z)`, `(2,2)` along `y₃ = x₃² + z = 0`; `y`-chart `y⁴·z₂(x₂² + yz₂³)`, order `3` exactly on `x₂ = z₂ = 0` (the partials `2x₂`, `z₂³` of the second factor); `x`-chart `x⁴·y₁z₁(1 + xz₁³)`, order `≤ 2` | true |
| 6.1, 6.2 | `V(x²)`: `(x)^m𝒪_X = 0` for `m ≥ 2`, empty strict transform; `E^ℓI₁ ⊆ I_{X₁}` and `E` a nonzerodivisor; constant codimension at every point is the same as every component of `X_U` having codimension `c`, which a blow-up off a nowhere dense centre preserves; birationality by intersecting dense opens step by step | true |
| 6.3, 6.4 | weights `(ℓ_H, w)`, `gcd = 1`; `R_{J̄(X,𝒴)}𝒪_X = R_{J̄(X,H)}𝒪_X` since `x₀ = 0` on `X`; the step of `X` matching a step of `X′` is fixed by the invariant padded to equal codimension, so the local comparisons glue; `D(g) ≅ {gt = 1}`; `C₁ ⊔ C₂` | true |
| 6.5 | root stack: `β^c` is the action on `𝒪(E)`, so `(g, β)` determines the automorphism; `(3,2)`: `μ₃` by `(ζ⁻¹, ζ²) = (ζ², ζ²)`, `μ₂` by `(−1, −1)`; relative inertia a base change of the proper relative diagonal; `[𝔸²/S₃]`: one step, origin untouched | true |

## Not verifiable

- The 19 locators confirmed by their first lines only: `abramovich-temkin-wlodarczyk2024` Definition 1.2.1,
  Remarks 1.2.4, 1.3.1, 2.4.5, 5.2.3, Lemmas 2.4.4, 3.4.1, 5.2.6–5.2.10, Proposition 4.4.1, Corollary 4.4.2,
  Definition 5.2.2, Theorems 6.2.1, 6.3.1 (their statements were read in round 1); `kollar2007` 51.2, 53,
  Theorems 76 and 92, Definition 98, Aside 99.10; `temkin2023` §7.2.2. `bergh2017` Theorem 1.2,
  `bergh-rydh2019` Theorem (7.1) and Abramovich–Quek, Theorems A–D, support scope sentences only and were
  not opened.
- Kollár's book numbering (3.67, 3.92, 3.99) and `wlodarczyk2023`: no text available; cited by locator.
- Elaboration of `Suggested.lean`, including the `example` proved by `decide`: no Lean was run in this
  pass; the comparison used the elaborated types supplied with the job.
- WeightedBlowUps is an open pull request: its sections were read at its current head and can change
  before it merges.

## Source issues

- **Misprint** in abramovich-temkin-wlodarczyk2024 at Definition 5.1.1 (2), printed page 1574, and Theorem 1.2.5 (3), printed page 1560: the source says each entry is the order divided by the product of the factorials of the earlier orders; it should be the factorials of the earlier orders minus one, as in the concatenation formula after the definition and in §7.1; affects a stated result.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 1.2.2 (3), printed page 1559: the source says the transformed pair of the pulled-back pair is the fibre product with the first blow-up; it should be the fibre product with the source of the smooth morphism; affects nothing.
- **Gap** in abramovich-temkin-wlodarczyk2024 at the proof of Theorem 5.3.1 (2)–(3), printed page 1578: the source restricts the competing centre to the hypersurface without treating a competing centre of length one; it should note that then the ideal is a power of the parameter and the centres agree; affects the proof.
- **Misprint** in quek2022 at Lemma 5.4 (vi), printed page 335: the source says the first index is a multiple of the least common multiple up to an undefined letter; it should be up to the marking of the ideal, as in items (vii) and (viii); affects nothing.

## For the human reviewers

- Licence: the manifest records eleven of the fifteen sources as `operator-local`, among them the three cited most (`abramovich-temkin-wlodarczyk2024`, `quek2022`, `kollar2007`); one (`wlodarczyk2023`) is uncertified and cited by name only (README, line 1298).
- Scope: the headline theorems are in refereed articles (Algebra Number Theory 2024, Geom. Funct. Anal. 2020, Algebraic Geometry 2022); the excluded coarse resolution rests on the preprint `bergh-rydh2019`, which the README says (line 1293).
- Not tested: nothing; the source with the largest share was read at every locator compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7a07241c1c8490bdbb85ffee2f16a5383d18e314", "job": "RT-WeightedResolutionCharacteristicZero~2a", "model": "fable", "worker": "chris-x29"} -->
