<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27748#issuecomment-7521649238 -->
Red team round 2 pass b (claude) of 7a07241

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (3.4, the route of 3.2, 4.1, 3.5, 6.3, 6.5, the 5.3 Check and the docstring of `exists_maximal_admissible_centre` with abramovich-temkin-wlodarczyk2024 Theorems 5.3.1, 5.1.3, 6.1.1, Corollary 5.3.3, §§8.1–8.3 and Theorem 1.2.5; 2.2 and 1.4 with quek2022 Lemmas 3.10 and 5.4; 1.3 and the route of 6.4 with kollar2007 Proposition 94 and Lemma 41), none shared beyond formulas, standard names and runs under ten words; largest share abramovich-temkin-wlodarczyk2024, 48 of 93 source mentions in the layers; contents compared with abramovich-temkin-wlodarczyk2024 (§§1–8): independent (Layer 0 has no section there, its §§2–3 are a supplier's, Layers 2 and 3 divide its §5 with admissibility first as 3.4's needs force, Layers 4 and 5 divide its §6, Layer 6 gathers §1.2 and §8; the headings of 1.6 and 5.1 coincide with those of its §4.4 and §6.2).

**Research link:** The headline targets are Theorems 1.2.2, 1.2.5, 6.3.1 and 8.1.1 of Abramovich–Temkin–Włodarczyk (2024), obtained independently by McQuillan (2020); Quek (2022) and Abramovich–Quek (2024) build the logarithmic theory on the same invariant and centres. Rests on the README's summary and scope and on abramovich-temkin-wlodarczyk2024 §§1.2, 1.6 and 8, read here.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and one format note, neither blocking. No finding (P1 or P2) survived
verification in this second pass. The acceptance is conditional on the three declared supplier gaps
(`gap:wbu-stack-strict-transform`, `gap:ssf-birational-stack-morphisms`, `gap:ssf-dm-local-structure`): each
has the same slug in `design/plan.json` and in the README's supplier contracts, one named supplier and one
section, and asks for something its supplier does not state today (checked again at the suppliers' current
texts, below).

## Round 1 remarks at this head

Round 1 raised no finding; its six small corrections and five format notes are settled as follows.

| Round-1 remark | State | Witness at this head |
|---|---|---|
| pass a, C01 (docstring said algebraic spaces are absent from the pins) | repaired | `Suggested.lean`, last "Not statable" bullet: "they need stacks, automorphism groups of their points and coarse moduli spaces, none of which is at the pins". True at the pin: the only stack file of Tau Ceti, `TauCeti/AlgebraicGeometry/Stack/Basic.lean`, declares the carrier `SchPseudofunctor` and nothing else. |
| pass a, C02 (Cohen surjection for a prescribed coefficient field) | repaired | 1.1, third item, its `*Needs:*` line and the Tau Ceti contract cite `MvPowerSeries.exists_surjective_ringHom_of_isAdicComplete`, whose statement at the pin takes `s` and `x` and returns `φ` with `φ.comp C = s` and `φ (X i) = x i`. |
| pass a, C03 (the step on pairs with a component of `𝒴` inside `X`) | repaired | 6.1, Checks, second item: "The definition of `F₁` above, made for `X` nowhere dense, extends to such pairs by taking as centre the zero Rees algebra over those components and the unit centre elsewhere". Consistent with WeightedBlowUps §4.1 (zero Rees algebra gives the empty stack). |
| pass a, N01 and pass b, C02 (`*Needs:*` lines) | repaired | 2.4: "2.2, 2.3; 1.2, 1.4"; 3.1 lists 2.1; 4.2 lists 3.2; 6.1 lists 3.1 and 0.2; 3.2 and 3.3 say "3.4 enters only that reading"; Layer 6 Dependencies: "Layers 0 and 2–5". No new edge goes upward (dependency check below). |
| pass a, N02 (first sentence of 6.2) | repaired | "start from `(X₀, 𝒴₀) = (X, 𝒴)` and put `(X_{i+1}, 𝒴_{i+1}) = F₁(X_i, 𝒴_i)` for as long as the support of `J̄(X_i, 𝒴_i)` is nowhere dense in `X_i`". The rule never produces an empty `X_{i+1}`: a nowhere dense centre leaves a dense nonempty open of `X_i`. |
| pass b, C01 (5.3 Check on `x²yz + yz⁴`) | repaired | The Check names the charts and says the centre `(y₃, x₃² + z)` is the first one meeting the `z`-chart, not the second centre. Recomputed: `z`-chart `z⁴·y₃(x₃² + z)`; `y`-chart `y⁴·z₂(x₂² + yz₂³)`, of order 3 along `x₂ = z₂ = 0`; `x`-chart `x⁴·y₁z₁(1 + xz₁³)`, of order at most 2. |
| pass b, C03 (support clause of the first headline) | repaired, applied differently | `exists_maximal_admissible_centre_nhds` now states it; tested below, true as typed. The README (3.4, *In the local ring*) says which clause is left to the README. |
| pass b, N01 (pointer in 1.2, Checks) | repaired | "`D((x³)) = (x²)` (as in ResolutionOfSingularitiesCharacteristicZero §2.15, Checks, which also has the `𝔽₃` case)"; that section on main has both values. |
| pass b, N02 (Kollár's two numberings) | repaired | References: "Theorem 3.67, Theorem 3.92 and Proposition 3.99, for the statements that are Theorem 76, Theorem 92 and Proposition 99 of the lecture". |
| pass b, N03 (the proposed Part II of WeightedBlowUps) | no edit, as the note allowed | Both places still say "proposed" and "not in this roadmap"; WeightedBlowUps' own scope names the same Part II. |

No repair introduced an error: the changed passages were each recomputed or re-resolved (table and lists below).

## C01 — In 1.1, "the local rings with separable residue field over `k`, which are the closed points" names a condition that every point satisfies

The closing paragraph of 1.1 (README, line 235) says Tau Ceti's `TauCeti.exists_coordinates` covers the local
rings with separable residue field over `k`, and that these are the closed points. In characteristic zero every
residue field `κ(p)` is separable over `k` in the usual sense for arbitrary field extensions (1.1 itself uses a
separating transcendence basis of `κ(p)` at a point that is not closed), so a reader would take the cited
theorem to apply at every point, against the first Check of the same section. The hypothesis of the declaration
at the pin (`TauCeti/RingTheory/LocalRing/Coordinates.lean`) is `[Algebra.FormallyEtale K (ResidueField Q)]`,
which for these local rings means `κ(p)` finite (and separable) over `k`; the supplier contract at the end of
the README already says "formally étale residue field". Smallest change: "the local rings whose residue field
is finite over `k` (formally étale, as the declaration asks), which are those of the closed points".

## N01 — In the docstring of `exists_maximal_admissible_centre` the letter `k` is the base field and, in "`Γ_k`, `k` the number of parameters", also the length of the centre; another letter for the length (the Lean term is `c.length`) would remove the clash.

## Verified sound

**Counts.** Declarations read: 12 of 12 in `Suggested.lean` (4 definitions, 1 structure, 1 instance, 6
theorems) and the one proved `example`. Targets read: 27 of 27 (0.1–6.5), with Conventions, scope and
contracts; every line of both files. Source locators opened in this pass and compared with the claim: 32
(15 in abramovich-temkin-wlodarczyk2024, 13 in quek2022, 4 in kollar2007; list under the source-independence
line). Checks recomputed in this pass: those entered in the two tables below, about half of the 87 items;
none false, none vacuous; the others were read and not recomputed. Sibling citations resolved again: the 14
cited sections of WeightedBlowUps read in full at its current open head (every cited statement is there);
SchemeAndStackFoundations §1.23 read and the 14 code names cited from §§1.19–1.23 found on main (its open
revision keeps the section numbers and the five names looked up there); StackPointsAndResidualGerbes §§0.4,
1.3; VirtualFundamentalClass
§0.2; ResolutionOfSingularitiesCharacteristicZero §§1.1, 1.2, 1.10, 2.1, 2.15, 4.1, 5.1 and the worked
examples. Pinned declarations opened: 10 of Tau Ceti and 5 of Mathlib, each under the name and namespace the
README gives.

**Dependency check**, run on the README at this head:

    depcheck: 47 roadmaps, 176 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. WeightedBlowUps is the line before this roadmap in the merge order; the
other four suppliers are on main; no excluded roadmap is cited.

**Policy.** The pull request changes only files of `packages/WeightedResolutionCharacteristicZero/`. No
pull-request number, process word, machine path, extraction line number, `lemma`, `set_option`, `#eval`,
sorry'd data or `True` placeholder in the README or the Lean file; one `import Mathlib`; every target has a
locator; no line of the Lean file is longer than 100 characters.

**Statements of `Suggested.lean`** (no Lean was run; the elaborated types supplied with the pass were compared
with the README, binder by binder: every theorem carries `k`, `[Field k]`, `[CharZero k]`, `f`, `[Smooth f]`,
and the finiteness statement `[CompactSpace Y]`; nothing is lost and the generality is the README's).

| Declaration | Context | Instances tried and values on each side | Result |
|---|---|---|---|
| `Invariant` with its order | none | `(1,2,1)` against `(1,2)`: `[1,2,1,⊤] < [1,2,⊤]` as `1 < ⊤`; `()` is `[⊤]`, the top; `(0) = [0,⊤]` against `(0,5) = [0,5,⊤]`: `(0)` larger; `α > (0)` exactly when `α₁ > 0` or `α = ()` | the order of 0.1 |
| `valueSet` | none | `n = 0`: empty; `(5, 15/2)`: `4!·15/2 = 180`; `(4,4,4)`: `3!·(4,4) = (24,24)`, then `23!·24 = 24!`; `(1,1/2)`: `0!·1/2` not an integer; `(2,1)`: in | `Γ_n` of 0.2 |
| `isWF_valueSet` | `n` | `a ↦ b` is order preserving (equal prefixes give equal factors) onto integer sequences of length `1..n`, well-ordered when padded with `∞`; `n = 0`: `{(0), ()}` | true |
| `CentrePresentation.ideal` | local ring | empty family: `⊥` for `q > 0`, `⊤` for `q ≤ 0`; a nonempty family and `q > 0`: every generator has some `b_i > 0`, so the ideal lies in `𝔪`; `(x; 1/2)`, `q = 1`: `(x)` | as 2.1 |
| `stalkIdeal` | scheme | supremum of germ images over affine opens through `p` | the stalk |
| `exists_maximal_admissible_centre` | `I ≠ ⊥, ⊤` | `(x)` in `𝔸²`: maximum `(1)`; `(1, a₂) < (1)`. `(x²)`: `(y, x; a₁ ≤ a₂ ≤ 2)` gives at most `(2,2) < (2)`. `𝔪²`: `(2,2)` with `b = (2,2)`. A point of dimension 0: no nonzero proper ideal. Uniqueness for `q ≤ 0`: both sides `⊤` | true |
| `exists_maximal_admissible_centre_nhds` | `I_p ≠ 0, 𝒪` | `(x²y)` at the origin: `D²(I) = (x,y)`, `C\|_{x=0} = (y⁶)`, `inv = (3,3)`, `U = 𝔸²`; on `V(x)` off the origin `(2)`, on `V(y)` `(1)`, both below `(3,3)`, and `x, y` do not both vanish. Unit stalk at `q`: no admissible family, and `V(x) ⊆ V(I)` makes the right side false. Zero stalk at `q ∈ U`: excluded by taking `U` irreducible. `q = p`: right side true, so `c.invariant = inv_I(p)` | true |
| `exists_admissible_le_stalkMap_iff` | `g` smooth, any `I`, any `α` | `I = ⊥`: both sides true through the empty family; `I = ⊤`: both false; `g(p′)` generic and `p′` not: the stalk below is a field, covered by the two cases; nonzero proper: the stalk map is flat and local, so `I·𝒪` is nonzero proper and both sides say `α ≤ inv` | true |
| `isClosed_setOf_exists_admissible_le` | any `α` | `α = ()`: the union of the components where `I = 0`, open and closed; `α ≤ (0)`: `V(I)`; `α₁ > 0`: `{inv ≥ α}`; cusp with `(2,−1)`: the origin | closed |
| `finite_setOf_maximal_admissible_inv` | quasi-compact | cusp `{(2,3), (1)}`; `I = 0`: `{()}`; `I = 𝒪`: empty | finite |

**README targets: values computed in this pass.**

| Target | Instances and values | Result |
|---|---|---|
| 0.1, 0.2 | chain `(1,1,1) < (1,1,2) < (1,2,1) < (1,2) < (2,2,1)`; `(a,s) < (a)`; the two descending chains of 0.2 leave `Γ_n` | true |
| 1.2 | `D((x²y)) = (xy, x²)`, order `2 → 1` at the generic point of `V(x)`; `(xy+y³)`: `D_H = (y²) ⊊ (y)`; `ord ≥ a+1 ⟺ p ∈ V(D^a)` | true |
| 1.3 | cusp `MC·D(I) = (y,x²)² ∌ y² − x³`; `B·D(I) ⊆ I ⟹ B²·D²(I) ⊆ I` by the product rule | true |
| 1.4 | weight-`≥ j` and weight-`= j` products agree (lower one index, or drop a factor of weight 1); `G_j(I,1) = I^j`; cusp `G₂ = (y², x²y, x³)`; `C((x₁x₂),2) = 𝔪²`; `D⁴(x⁵+x³y³+y^k) = (x, y²)` | true |
| 1.5 | fibre over `(p,p)` is `Spec(κ(p) ⊗_{K₀} κ(p))`; the difference `φ*h − φ′*h` is multiplicative in `h` up to the ideal, so generators suffice | true |
| 1.6 | `G_{N−i}^N ⊆ G_N^{N−i}` restricted to `x₁ = 0` gives the third item; cusp `C̃₁² = (x⁴) ⊆ (x³)` | true |
| 2.1, 2.2 | `(x^{1/2})`: `I_J = (x)`; coefficient criterion `(a₁−i)/a₁ ≥ (m−i)/m ⟺ a₁ ≥ m`; converse from `I^{(m−1)!} ⊆ C(I,m)`; exchange `((x+y²)², y³) = (x², y³)` (weights 6, 7, 8), and `x + y` not allowed (`2/3 < 1`); `x_i + λx_j`, `a_j ≤ a_i`, keeps the monomial valuation | true |
| 2.3, 2.4 | cusp `u⁶(y′²−1)`, `u⁶(1−x′³)`; `C·𝒪 ⊆ E^{a₁!w₁c}·G_{a₁!}(I′)` term by term; hypersurface exponent `6/2 = 3` | true |
| 3.1 | `a_{i+1} ≥ a_i` from `b_{i+1} ≥ b_i!`; umbrella: `C\|_{x=0} = (y²z, y⁴)`, then `(z⁶)`, `inv = (2,3,3)`; `(x²y)`: `(3,3)`; `𝔪²`: `(2,2)` | true |
| 3.2 | a choice of `t_i ∈ k` with `c − Σc_it_i ≠ 0` exists as `k` is infinite | true |
| 3.5 | `(x³)`: `C(I,2) = (x³)`, `C(I,3) = (x⁶)`; `V(x,y²)`: `(1,2) ≥ (1,1)`; `V(xy,xz)`: first entry 2 at the origin, `(1,1)` on the line; a proper prefix of `(1,…,1)` would lower the codimension | true |
| 4.1, 4.2 | the unit centre presented by `(1,…,1)` is a centre of WeightedBlowUps §6.5; the punctured cusp | true |
| 5.1 | `k ≥ 9`: `x′⁵+x′³+v^m`, `m = 2k−15`, least weight `2m ≤ 3(m−1)`, so `(3, m)`; `x²−y₁y₂y₃`: chart `u⁶(x′²−y′₁y′₂)`; the chain of the route line by line, with the case `C′\|_{H′} = 0` (both sides `(a₁!)`); `a₁!w₁ = b₂w₂` | true |
| 5.3 | cusp: two steps; `x²yz+yz⁴` on three charts (above) | true |
| 6.1, 6.2 | `E^ℓ·I₁ ⊆ I_{X₁}` with `E` regular on `X₁`; steps before the last have maximum above `(1,…,1)`, so their centres miss the smooth locus; plane with cuspidal curve: `(1) > (1,2,3)` | true |
| 6.3 | `(1, inv_H)` with `0! = 1`; weights `(ℓ_H, w)`, gcd 1; the strict transform of `X` lies in `V(x′₀)` | true |
| 6.4 | Kollár's Lemma 41 gives the hypersurface of an open subset of `𝔸^{m+d+1}` in its proof; `C₁ ⊔ C₂`: `(2,3) > (1,2,3)`, then `(1) > (1,2,3)` | true |
| 6.5 | weights `(3,2)`: `μ₃` by `(−1,2) ≡ (2,2)`, `μ₂` by `(−1,−1)`; inertia of `𝒴_n` equals the relative inertia over a scheme; `[𝔸²/S₃]` with a free orbit: one ordinary blow-up, the origin untouched | true |

**Proof plans and suppliers.** Every input of a route is an earlier section, a cited supplier section that
exists with the content used, a declared gap or a pinned declaration. Statements relied on in the suppliers,
read at their current texts: WeightedBlowUps §6.5 defines centres on regular Noetherian schemes and on regular
locally Noetherian Deligne–Mumford stacks, with the unit centre presented by a family of units, as Conventions
and 4.1 use it; §6.3 gives the strict transform of `V(x₁)`; §5.4 gives `R_{g⁻¹J} = R_J·𝒪` for smooth `g`; §4.4
has strict transforms over a scheme only and §4.7 none, so the first gap asks for nothing already provided.
SchemeAndStackFoundations §1.23's `keel_mori` asks for local finite presentation and finite inertia and
includes flat base change, as 6.5 uses it; a search of that roadmap (on main and at its open revision), of
StackPointsAndResidualGerbes, VirtualFundamentalClass and WeightedBlowUps finds no dense open substack and no
generically representable morphism of stacks; `tame_local_structure`
gives a linearly reductive group not identified with the stabiliser. ResolutionOfSingularitiesCharacteristicZero
§4.1 defines `T(I) = D^{μ−1}(I)` and its worked examples the smaller coefficient ideal, as 1.3 and 1.4 say.

**Ownership.** No other roadmap on main or at an open head states the invariant, the coefficient algebra
`G(I, a)`, weak transforms for weighted blow-ups, the maximal admissible centre or abelian quotient
singularities as targets; WeightedBlowUps' scope hands them to this roadmap. No `Suggested.lean` on main or at
the open heads supplied declares any of this file's names. The pinned libraries have no derivative or
coefficient ideals, no public stalk of an ideal sheaf and no algebraic stacks.

**Headlines and padding.** Headlines: well-ordering of the values, unique admissibility with the support
clause, smooth invariance, semicontinuity and finiteness (all stated); the maximal admissible centre, the
drop, principalization, embedded and non-embedded resolution, stabilisers and coarse spaces (each named in the
module docstring with the missing carrier, absent at the pins). No statable headline is missing and none is
forced through a stand-in. No declaration follows by one tactic or one library lemma; the one proved `example`
fixes the direction of the order against Mathlib's.

Source independence: 12 passages compared with 3 sources (3.4, the route of 3.2, 4.1, 3.5, 6.3, 6.5, the 5.3 Check and the docstring of `exists_maximal_admissible_centre` with abramovich-temkin-wlodarczyk2024 Theorems 5.3.1, 5.1.3, 6.1.1, Corollary 5.3.3, §§8.1–8.3 and Theorem 1.2.5; 2.2 and 1.4 with quek2022 Lemmas 3.10 and 5.4; 1.3 and the route of 6.4 with kollar2007 Proposition 94 and Lemma 41), none shared beyond formulas, standard names and runs under ten words; largest share abramovich-temkin-wlodarczyk2024, 48 of 93 source mentions in the layers; contents compared with abramovich-temkin-wlodarczyk2024 (§§1–8): independent (Layer 0 has no section there, its §§2–3 are a supplier's, Layers 2 and 3 divide its §5 with admissibility first as 3.4's needs force, Layers 4 and 5 divide its §6, Layer 6 gathers §1.2 and §8; the headings of 1.6 and 5.1 coincide with those of its §4.4 and §6.2).

Research link: The headline targets are Theorems 1.2.2, 1.2.5, 6.3.1 and 8.1.1 of Abramovich–Temkin–Włodarczyk (2024), obtained independently by McQuillan (2020); Quek (2022) and Abramovich–Quek (2024) build the logarithmic theory on the same invariant and centres. Rests on the README's summary and scope and on abramovich-temkin-wlodarczyk2024 §§1.2, 1.6 and 8, read here.

## Not verifiable

- The correspondence of Kollár's lecture numbers with the book's 3.67, 3.92 and 3.99: the book is not among
  the texts available; the README cites the lecture's own numbering.
- wlodarczyk2023 (uncertified), mcquillan2020, the 2025 preprints, bergh2017 and bergh-rydh2019 support scope
  sentences only and were not opened in this pass; the remaining locators of quek2022, kollar2007 and
  temkin2023 not listed above were taken from the first round's record, not reopened.
- Elaboration of `Suggested.lean`: not run in this pass; the comparison used the elaborated types supplied
  with it.
- WeightedBlowUps is an open pull request; its sections were read at its head of today and can still change.
- Ownership against open pull requests was checked on the 40 heads supplied and with the search tool, whose
  output for multi-roadmap pull requests could not be read item by item.

## Source issues

- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 1.2.5 (3), printed page 1560: the source says the integers are the entries times the product of the factorials of the earlier integers; it should be the factorials of the earlier integers minus one, as in its §5.1 recursion and §7.1; affects a stated result.
- **Error** in abramovich-temkin-wlodarczyk2024 at Theorem 8.1.1, printed page 1583: the source says the non-embedded resolution functor is compatible with every smooth morphism to the stack; it should require a pure-dimensional source, which a smooth morphism need not have; affects a stated result.
- **Misprint** in quek2022 at Lemma 5.4 (vi): the source says the first index is a multiple of the least common multiple up to an undefined letter; it should be up to the marking of the ideal, as in items (vii) and (viii); affects nothing.

## For the human reviewers

- Licence: `sources.toml` records eleven of the fifteen sources as `operator-local`, among them the three cited most (abramovich-temkin-wlodarczyk2024, quek2022, kollar2007).
- Scope: the main sources are refereed (Algebra Number Theory 2024, Algebraic Geometry 2022, Geom. Funct. Anal. 2020); the excluded coarse resolution rests in one step on the preprint bergh-rydh2019, as the README says.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7a07241c1c8490bdbb85ffee2f16a5383d18e314", "job": "RT-WeightedResolutionCharacteristicZero~2b", "model": "fable", "worker": "chris-x26"} -->
