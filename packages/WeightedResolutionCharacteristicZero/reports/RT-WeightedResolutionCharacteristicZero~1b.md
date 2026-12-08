<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27748#issuecomment-7519930184 -->
Red team round 1 pass b (claude) of e1fab60

Verdict: accepted

**Source independence:** 19 passages compared with 4 sources (Abramovich–Temkin–Włodarczyk 2024, Kollár, Quek, Temkin), none shared beyond formulas, standard names and runs of under ten words; largest share abramovich-temkin-wlodarczyk2024, 51 of 105 citation occurrences in the layers and the scope section; contents compared with abramovich-temkin-wlodarczyk2024 (§§1–8): independent. Layer 1 ↔ §4 and Layers 4–5 ↔ §6 overlap in scope, but Layer 0 has no section of the source, the source's §§2–3 are a supplier's, Layers 2 and 3 split §5 and reverse its order (admissibility before the invariant, forced by 3.4 needing 2.2), and Layer 6 gathers §1.2, the end of §6.3 and §8; the main results carry second locators in Quek and Kollár throughout.

**Research link:** The headline targets are Theorems 1.2.2, 1.2.5, 6.3.1 and 8.1.1 of Abramovich–Temkin–Włodarczyk (2024), found independently by McQuillan (2020); Quek (2022) and Abramovich–Quek (2024) build the logarithmic theory on them. Rests on the README's summary and scope and on abramovich-temkin-wlodarczyk2024 §§1.2 and 1.7.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and three format notes, none blocking. No finding (P1 or P2) survived
verification. The acceptance is conditional on the three declared supplier gaps
(`gap:wbu-stack-strict-transform`, `gap:ssf-birational-stack-morphisms`, `gap:ssf-dm-local-structure`), each
of which is in `design/plan.json` and in the README's supplier contracts under the same slug, with one
supplier and one section.

## C01 — In the Check of 5.3 on `x²yz + yz⁴`, the coordinates `y₃`, `x₃` are not defined, and the centre named is the next one on the `z`-chart, not the next centre of the sequence

A reader cannot parse `(y₃, x₃² + z)` (5.3, Checks, third item, line 985): the subscripts are the chart
coordinates `x = x₃z`, `y = y₃z` of the blow-up of the origin, which the README never introduces, and the
weak transform there, `y₃(x₃² + z)`, of invariant `(2, 2)`, is not written. Read as a statement about
`P(𝔸³, I)`, "the next reduced centre" is also not what the sequence blows up next: on the `y`-chart
(`x = x₂y`, `z = z₂y`) the total transform is `y⁴·z₂(x₂² + y z₂³)`, whose weak transform has order `3` along
`x₂ = z₂ = 0`, the strict transform of the `y`-axis (on which `yz(x² + z³)` already has order `3`), so the
maximal invariant after the first step begins with `3` and its locus does not meet the `z`-chart. The
sentence is true for the `z`-chart taken as a smooth scheme of its own, hence, by the functoriality of 5.3,
for the first non-empty step of the sequence over the `z`-chart; the conclusion of the Check (a centre tangent
to the exceptional divisor) is unaffected.

Smallest change: "on the `z`-chart (`x = x₃z`, `y = y₃z`) the weak transform is `y₃(x₃² + z)`, of invariant
`(2, 2)`, and the first centre of the sequence that meets this chart, `(y₃, x₃² + z)` reduced, is tangent to
the exceptional divisor `z = 0`".

## C02 — The `*Needs:*` line of 2.4 omits 2.2, which both of its first two items use

The README says that each `*Needs:*` line lists what the statement and its suggested route use (How to read
the build, line 59), so an implementer scheduling 2.4 from its line (line 611: "2.3; 1.2, 1.4;
WeightedBlowUps §§6.1, 6.2, 6.3") would not wait for 2.2. The derivative item's route says that `D^j(I)` is
`J^{(a₁−j)/a₁}`-admissible "(2.2)" (line 595), and the coefficient-ideal item factors `C·𝒪` by
`E_c^{a₁!w₁c}`, which needs `J^{(a₁−1)!}` to be `C(I, a₁)`-admissible, the coefficient-ideal item of 2.2. No
cycle arises (2.2 needs 2.1 and Layer 1 only). Add 2.2 to the line. In the same way the first item of 6.1
cites "(0.2, 3.1)" (line 1009) while its line lists neither; both are reached through 4.2, so there it is a
matter of the stated convention only.

## C03 — The module docstring and the README's guide name unique admissibility as stated, while the support clause of that headline is neither stated nor named as left out

The first headline bullet of the README (lines 17–19) has three clauses: maximality, uniqueness, and "near
`p` its support is the locus where `inv_I = inv_I(p)`" (3.4, fourth item). `exists_maximal_admissible_centre`
states the first two, and the docstring's own description of it is accurate; but a reader comparing the
headline with the file finds the third clause nowhere, neither as a statement nor in the list "Not statable
at the pins". Say in the docstring that the fourth item of 3.4 (the support of `J_p(I)` and the invariant at
the nearby points) is specified in the README only. If a formal statement is wanted, it can be read in the
localisations of `𝒪_{Y,p}` at its primes with the same `CentrePresentation`; that is an offer, not a request.

## N01 — 1.2, Checks, first item (line 282): "as in ResolutionOfSingularitiesCharacteristicZero §2.15, Checks" covers `D((x³)) = (x²)` and the `𝔽₃` case only; `D²((x³)) = (x)` and `D³((x³)) = (1)` are this roadmap's own (both correct). Move the pointer after the first value.

## N02 — References (lines 1387–1389): the sentence that the book numbers "the same statements 3.67, 3.92 and 3.99" does not say which lecture statement each is (Theorem 76, Theorem 92, Proposition 99); 2.4 says it for 3.67 only. Writing the three pairs would let a reader holding the book find them.

## N03 — Downstream consumers and Scope name `WeightedBlowUpsPartII`, which is neither on main, nor an open pull request, nor a package on the board. Both places already say "proposed" and "not in this roadmap", which is the required wording; no change is needed unless the name is dropped in favour of "a Part II of WeightedBlowUps", as WeightedBlowUps' own Downstream consumers puts it.

## Verified sound

Counts: 11 declarations of `Suggested.lean` read (plus the order instance and the one proved `example`); 27
targets read (0.1–6.5), every line of the README; 87 Checks read, of which every one with a numerical or
ideal-theoretic value was recomputed (table below for those that carry a convention); locators verified in
the texts: every Abramovich–Temkin–Włodarczyk 2024 locator the README uses (the whole article was read), 33
Quek locators by number and 16 of them in content, 13 of 13 Kollár, 3 of 3 Temkin, Włodarczyk 2005 Lemma
2.9.5, Stacks 06A6, Bergh 2017 Theorem 1.2, and the headings of Abramovich–Temkin–Włodarczyk 2020 §2.9.4 and
§5.3 and of Bergh–Rydh Theorem B / 7.1; sibling citations checked: the 14 cited sections of WeightedBlowUps, read in full at its open head; on main, the
11 cited sections of SchemeAndStackFoundations (§§1.19, 1.20 and 1.23 read, the others by heading) with the 15
code names cited from them, the 6 of StackPointsAndResidualGerbes (§§0.1, 0.4 and 1.3 read), the 7 sections and
the worked examples of ResolutionOfSingularitiesCharacteristicZero, and VirtualFundamentalClass §0.2; 18 pinned
declarations opened (10 Tau Ceti, 8 Mathlib), each present under the name and namespace the README gives.

Dependency check, run on the README at this head: `depcheck: 46 roadmaps, 166 edges, 0 problem(s)`; no
UPWARD, CYCLE or `moved:` line. WeightedBlowUps is the line before this roadmap in the merge order;
SchemeAndStackFoundations, StackPointsAndResidualGerbes, ResolutionOfSingularitiesCharacteristicZero and
VirtualFundamentalClass are on main.

The pull request changes only files of `packages/WeightedResolutionCharacteristicZero/` (README.md,
Suggested.lean, metadata.toml, two reports). No pull-request number, process word, machine path,
extraction line number, `lemma`, `set_option`, `#eval`, sorry'd data or `True` placeholder in the README or
the Lean file; one `import Mathlib`; every target has a locator.

**Statements of `Suggested.lean`.** The elaborated types supplied with the job were compared with the README
statement by statement; no binder is lost (each theorem carries `k`, `[Field k]`, `[CharZero k]`, `f`,
`[Smooth f]` in its own signature, and `finite_setOf_maximal_admissible_inv` its `[CompactSpace Y]`). I ran
no Lean.

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| order on `Invariant` (`s ↦ s ++ [⊤]`, lexicographic) | `(1,2,1)` vs `(1,2)`; `()` vs `(0)`; `(1)` vs `(1,2)` | `[1,2,1,⊤] < [1,2,⊤]` at index 2; `[⊤] > [0,⊤]`; `[1,⊤] > [1,2,⊤]` | prefix larger, `()` top, as 0.1 |
| `valueSet` | `n = 0`; `(5, 15/2)`; `(4,4,4)`; `(2,1)`; `(1, 1/2)` | `∅`; `4!·15/2 = 180 ∈ ℕ`; `b = (4, 24, 24·23!)`; `1!·1 = 1`; `0!·1/2 ∉ ℕ` | equals `Γ_n` of 0.2 |
| `isWF_valueSet` | `n = 0`; `n = 1`; chains `(1) > (1,1) > …`, `(1,1) > (1,1/2) > …` | `{(0), ()}` finite; `ℤ_{≥1}` with two points; first chain leaves `Γ_n`, second leaves `Γ₂` | true; both controls are README Checks |
| `CentrePresentation.ideal` | empty family, `q ≤ 0`, `q = 1`; `(y², x³)`, `q = 1`; `(x^{1/2})`, `q = 1` | `⊤`, `⊥`; `(y², x²y, x³)`; `(x)` | as 2.1; a nonempty family gives an ideal inside `𝔪` for `q > 0` |
| `exists_maximal_admissible_centre` | cusp at `0`; `(x²)` at the generic point of `V(x)`; a point of dimension `0` | `(2,3)` against `(2,2)` of `(y², x²)` and `((y+x²)², x³) = (y², x³)`; `(2)`; no nonzero proper ideal | true; vacuous in dimension `0` |
| `exists_admissible_le_stalkMap_iff` | `I = ⊥`; `I = ⊤`; `I` nonzero proper | both sides true (empty family, invariant `()`); both false (`⊤ ≰` an ideal in `𝔪`, nor `⊥`); `α ≤ inv` on both sides, equal by 3.2 | true for every ideal and every `α` |
| `isClosed_setOf_exists_admissible_le` | cusp with `α = (2,−1)`, `(−1/2)`, `(1)`, `()`; a zero stalk; a unit stalk | origin; the curve `V(I)`; the curve; `∅`; in the set for every `α`; never in the set | the set is `{inv ≥ α} ∩ Supp(𝒪/I)`, closed in each case |
| `finite_setOf_maximal_admissible_inv` | cusp; `I = 0`; `I = 𝒪` | `{(2,3), (1)}`; `{()}`; `∅` | values of `inv_I` on the support, finite |

**Conventions and worked examples recomputed.**

| Statement | Instance | Computed | Result |
|---|---|---|---|
| normalisation `(b_j − 1)!` | `x⁵ + x³y³ + y^k` on `V(x)` | orders of `D^i(I)\|_H`, `i = 0..4`: `k, k−1, k−2, 3, 2` (`k ≥ 6`); least `Σ c_i e_i` at weight `120`: `180` (`k ≥ 8`, ratio `3/2`), `168` (`k = 7`, ratio `7/5`) | `(5, 15/2)`, `(5, 7)`; `180/5! = 3/2 < 5` refutes the printed `b_j!` |
| coefficient ideals differ (1.4) | `(x⁴, y³)`, `a = 3` | `x⁷y ∈ I·D(I)·D²(I)`, weight `6`; generators of `I² + D(I)³ + D²(I)⁶` of `y`-degree `≤ 1`: `x⁸, x⁹, x¹², x¹⁰y` | as stated |
| `D(G_{s+1}) = G_s` needs `a = max-ord` | `(x²)`, `a = 1` | `D((x⁴)) = (x³) ≠ (x²)` | as stated |
| Veronese for `N = a!` (1.4) | `a = 1..7` | `a!/lcm(1..a) = 1, 1, 1, 2, 2, 12, 12` against `a − 1` | `r ≥ a − 1` for `a ≤ 2` and `a ≥ 6`; `a = 3, 4, 5` are the cases the route checks directly, as Kollár's Aside 99.10 says |
| coefficient criterion (2.2) | `1 ≤ m ≤ a₁` | `(a₁−i)/a₁ ≥ (m−i)/m ⟺ a₁ ≥ m` | as stated; fails for `m > a₁` on `(x₁x₂)`, `m = 2` |
| weak transform (2.3) | cusp, `ℓ = 6`, `7`; `(x^a)`, `ℓ < a` | `u⁶(y′² − 1)`, `u⁶(1 − x′³)`; `y²` has weight `6 < 7`; `(x^{a−ℓ})` | as stated |
| derivatives under blow-up (2.4) | cusp `j = 1, 2`; `(x², y²)`; `(x²)` | `(u³y′, u⁴) ⊆ u³·(1)`; `(1) ⊆ (1)`; `(u) ⊆ u·(1)`; `(x) ⊆ (x)` | as stated |
| exponent on the hypersurface (2.4) | cusp, `c = 1`, `c′ = 2` | `(x³)·𝒪_{H′} = (v⁶)`, `E\|_{H′} = (v)`, exponent `6/2 = 3` | as stated |
| invariants (3.1) | cusp; `(x², y²)`; Whitney umbrella; `x² − y₁y₂y₃`; `(x₁³x₂³)`; node | `(2,3)`; `(2,2)`; `b = (2,3,6)`, `(2,3,3)`; `b = (2,3,6,720)`, `(2,3,3,3)`; `b = (6,720)`, `(6,6)`; `(2,2)` | as stated |
| wrong parameter (3.2) | cusp with `y + x`, `y + x²` | `C\|_{y=−x} = (x²)`; `C\|_{y=−x²} = (x³)` | as stated |
| semicontinuity route (3.3) | `α = (a)`, `(a, α₂ ≤ 0, …)`, `α₁ ∉ ℤ`, `α₁ ≤ 0`, `()` | `{ord > a} ∪ {I_p = (x^a)}`; `{ord ≥ a}`; `V(D^{⌈α₁⌉−1}(I))`; `Y`; zero components | closed in each case |
| `inv_{C(I,m)} = (m−1)!·inv_I` (3.5) | `(x³)`, `m = 3, 2`; `(x)`, `m = 2`; cusp, `m = 2` | `(x⁶)`; `(x³)`; `𝒪`; `C(C,2)\|_{y=0} = (x³)` | as stated, with the control |
| smooth points (3.5) | `V(x, y²)`; `V(x) ∪ {(1,0)}`; `V(xy, xz)` at `0` | `c = 2`, `(1,2) ≥ (1,1)`; `(1,1)` at the point, `(1)` on the line; `c = 1`, first entry `2` | as stated |
| drop (5.1) | `k ≥ 9`, `k = 8`, `k = 7`; `x² − y₁y₂y₃`; total transform of the cusp | `x′⁵ + x′³ + v^{2k−15}`, `(3, 2k−15)`; smooth; `x′⁵ + vx′³ + 1` and `1 + uy′³ + y′⁷` smooth; `x′² − y′₁y′₂`, `(2,2,2)`; order `7` | as stated |
| chain of the route (5.1) | each step | `x₁^{a₁!} ∈ C`; `C(C′\|_H, a₁!) ⊆ C(C′, a₁!)\|_H`; `a₁!w₁c/(cc′) = b₂w₂/c′` | each step follows from the item it cites |
| number of steps (6, Examples) | `k ≥ 9` after one step | singular only at the origin of the `y`-chart; `x³·unit + v^m`, `m = 2k − 15`, is resolved by one blow-up, also when `3 ∣ m` | two steps, as stated |
| re-embedding (6.3) | cusp in `x₀ = 0` | `(1,2,3)`, weights `(6,3,2)`, `gcd(3,2) = 1` | as stated |
| one affine space (6.4) | `C₁ ⊂ 𝔸²`, `C₂ ⊂ 𝔸³` | `(2,3) > (1,2,3)`, then `(1) > (1,2,3)` on a component | sequence stops with `C₂` singular, as stated |
| stabilisers (6.5) | weights `(1,2)`, `(3,2)` | `μ₂` on `(u, x′)` by `(−1,−1)`; `μ₃` by `(ζ⁻¹, ζ²)`, `μ₂` by `(−1,−1)` | `A₁`; `1/3(1,1)` and `A₁` |

**Proof plans.** Every input of a route is a section of this roadmap listed before it, a cited section of a
named supplier that exists with the content used, a declared gap, or a pinned declaration (C02 is the one
`*Needs:*` line that misses a section). The route of 5.1 does not follow the source's proof of Theorem
6.2.1 step for step and was checked on its own terms (table). The gaps are precise and minimal:
WeightedBlowUps §4.4 defines strict transforms over a scheme only and §4.7 has none;
SchemeAndStackFoundations §1.20 has no dense open substack, birational or generically representable
morphism; its §1.23 `tame_local_structure` gives a linearly reductive group that is not identified with the
stabiliser.

**Ownership.** Searched by object (coefficient ideal, maximal contact, weak transform, admissible centre,
abelian quotient singularity, generically representable, strict transform over a stack) in the roadmaps on
main, in the 39 sibling checkouts and in the board's package index: the only other owners are
ResolutionOfSingularitiesCharacteristicZero (classical objects, cited by section, its smaller coefficient
ideal compared in 1.4) and WeightedBlowUps, whose scope section hands the invariant, maximal contact and
coefficient ideals to the resolution roadmap. No declaration of `Suggested.lean` has the name of a
declaration of another roadmap's file. The pinned libraries have no algebraic stacks, no Zariski–Riemann
space, no derivative or coefficient ideals and no public stalk of an ideal sheaf (a private `stalkIdeal`
in Tau Ceti's `AlgebraicGeometry/EffectiveCartierDivisor/Factorial.lean` is a different object).

**Padding and headlines.** Headlines: well-ordering of the values (stated), unique admissibility (stated;
C03), smooth invariance, semicontinuity and finiteness (stated), the maximal admissible centre, the drop,
principalization, embedded and non-embedded resolution, stabilisers and coarse spaces (each named in the
module docstring with the missing carrier, which is indeed absent at the pins). None of the four theorems
follows by one tactic or one library lemma; the definitions are the four the statements need; the single
proved `example` fixes the direction of the order against Mathlib's and is within the allowance.

Source independence: 19 passages compared with 4 sources (Abramovich–Temkin–Włodarczyk 2024, Kollár, Quek, Temkin), none shared beyond formulas, standard names and runs of under ten words; largest share abramovich-temkin-wlodarczyk2024, 51 of 105 citation occurrences in the layers and the scope section; contents compared with abramovich-temkin-wlodarczyk2024 (§§1–8): independent. Layer 1 ↔ §4 and Layers 4–5 ↔ §6 overlap in scope, but Layer 0 has no section of the source, the source's §§2–3 are a supplier's, Layers 2 and 3 split §5 and reverse its order (admissibility before the invariant, forced by 3.4 needing 2.2), and Layer 6 gathers §1.2, the end of §6.3 and §8; the main results carry second locators in Quek and Kollár throughout.

Research link: The headline targets are Theorems 1.2.2, 1.2.5, 6.3.1 and 8.1.1 of Abramovich–Temkin–Włodarczyk (2024), found independently by McQuillan (2020); Quek (2022) and Abramovich–Quek (2024) build the logarithmic theory on them. Rests on the README's summary and scope and on abramovich-temkin-wlodarczyk2024 §§1.2 and 1.7.

## Not verifiable

- The correspondence between the Seattle-lecture numbers of Kollár and the book's 3.67, 3.92 and 3.99
  (References; 2.4): the book is not among the texts available here. Abramovich–Temkin–Włodarczyk cite the
  book's Theorem 3.67, Theorem 3.92 and Proposition 3.99 for the same three uses, which is consistent.
- Włodarczyk's Rees-algebra chapter (2023) is recorded as uncertified and is cited only by name in the scope
  section; McQuillan (2020) and the three 2025 and torus-action preprints are likewise named without a
  locator. Abramovich–Quek, Theorems A–D, and the content of Abramovich–Temkin–Włodarczyk 2020 §2.9.4 and
  §5.3 beyond their headings were not opened; they support scope sentences only.
- Elaboration of `Suggested.lean`: not run in this pass; the comparison used the elaborated types supplied
  with the job.
- WeightedBlowUps is an open pull request: its sections were read at its current head and can still change
  before it merges.

## Source issues

- **Misprint** in abramovich-temkin-wlodarczyk2024 at Definition 5.1.1 (2), printed page 1574, and Theorem 1.2.5 (3), printed page 1560: the source says the entries are the orders divided by the product of the factorials of the earlier orders; it should be the factorials of the earlier orders minus one, as in the concatenation formula after the definition and in §7.1; affects a stated result.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 1.2.2 (3), printed page 1559: the source says the transformed pair of the pulled-back pair is the base change over the first blow-up; it should be the base change along the smooth morphism to the original ambient stack; affects nothing.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at the proof of Theorem 6.2.1, printed page 1580: the source says the next-to-last term of the displayed decomposition is the first power of the parameter times the first restricted piece; it should be times the piece of index one below the top, as in Proposition 4.4.1; affects nothing.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 6.3.1 (2)(b), printed page 1581: the source says the sequence of the pulled-back pair is that of the preimage of a primed ideal; it should be the preimage of the original ideal; affects nothing.
- **Misprint** in quek2022 at Lemma 5.4 (vi), printed page 335: the source says the first index is a multiple of the least common multiple up to an undefined letter; it should be up to the marking of the ideal, as in items (vii) and (viii); affects nothing.
- **Misprint** in kollar2007 at the proof of Claim 99.9, printed page 57: the source says the first factor is the product of the blocks with their full exponents; it should be with the chosen smaller exponents that sum to the required number; affects nothing.

## For the human reviewers

- Licence: `sources.toml` records eleven of the fifteen sources as `operator-local`, among them the three cited most (abramovich-temkin-wlodarczyk2024, quek2022, kollar2007); the first states a CC BY licence on its first page.
- Scope: the subject has refereed sources (Algebra Number Theory 2024, Geom. Funct. Anal. 2020, Algebraic Geometry 2022); one proof step of the excluded coarse resolution rests on the preprint bergh-rydh2019, which the README says.
- Not tested: nothing; the source with the largest share was read in full.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e1fab606db7913d2ce5436f3e926d25476002581", "job": "RT-WeightedResolutionCharacteristicZero~1b", "model": "fable", "worker": "chris-x26"} -->
