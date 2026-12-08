# FIX-RT-WeightedBlowUps~1: repair of red-team round 1

Reviews settled: `RT-WeightedBlowUps~1a` (F01, F02; C01–C03; N01) and `RT-WeightedBlowUps~1b` (F01;
C01–C03; N01, N02). Overlaps, each settled once: 1a/F01 = 1b/C01, 1a/F02 = 1b/F01, 1a/C02 = 1b/C02.
Files changed: `packages/WeightedBlowUps/README.md`, `packages/WeightedBlowUps/Suggested.lean`,
`packages/WeightedBlowUps/sources.toml` (one `version_note`). `design/plan.json` and `metadata.toml`
are unchanged: no supplier gap is added or removed.

## RT-WeightedBlowUps~1a/F01, RT-WeightedBlowUps~1b/C01 (P2) — applied

Verified. Brenner–Schröer's proof of the last assertion of Lemma 2.4 assumes the submonoid saturated
without argument (`brenner-schroer2003` line 334). For `A = k[x]` and `N = ⟨2, 3⟩`, the saturation
gives `k[x]`, while `A_N = k[x², x³]`.

Change (0.1 route): "Gordan's lemma makes the preimage of the saturation of `N` … finitely generated"
→ the submonoid of `ℕ^I × ℕ^J` where `(n, c) ↦ φ(n)` and `ψ(c)` agree is finitely generated (Mathlib
`AddSubmonoid.fg_eqLocusM`). Its projection `φ⁻¹(N)` gives monomial generators of `A_N`. New Check:
`⟨2, 3⟩`. *Needs:* gains two Mathlib names.

Pattern: the README takes no other step through a saturation. The 7.5 sentence about the monomial
closure making a monoid saturated is a different claim, and it is correct.

## RT-WeightedBlowUps~1a/F02, RT-WeightedBlowUps~1b/F01 (P2) — applied

Verified. For `R = 0`, and for `w = 0`, both `Proj` and both stacks are empty. "Not isomorphic for
`d ≥ 2`" therefore fails at the binders of the theorem. README 2.2 already makes the claim correctly,
over a nonempty `S` and with the positive weights of 2.1.

Change (docstring of `exists_iso_weightedProj_smul`): "the stacks … are not isomorphic for `d ≥ 2`;
the first is a `μ_d`-gerbe" → "For `R ≠ 0` and positive weights … not isomorphic when `d ≥ 2`, their
generic stabilisers being `μ_{d·gcd(w)}` and `μ_{gcd(w)}`; the first is a relative gerbe … with
relative inertia `μ_d`". The Lean statement is unchanged.

Pattern: the only other non-isomorphism claims are 2.2's last item and its `P(2, 4)` Check. Both
already assume a nonempty base (or a field) and positive weights.

## RT-WeightedBlowUps~1a/C01 (small correction) — applied

Verified. On main, HypergeometricMotives §6.3 defines its variety by two equations in tuples with
nonzero coordinates, modulo simultaneous scaling. That is a closed subvariety of the torus of
`ℙ^{r+s−1}`, and the section builds no `Proj` of a weighted ring.

Change: HypergeometricMotives §6.3 is dropped from the last Check of 2.2 and from the last bullet of
"Downstream consumers". HyperellipticCurves §0.2 and NeronModelsAndSemistableAbelianVarieties §4.8
stay.

## RT-WeightedBlowUps~1a/C02, RT-WeightedBlowUps~1b/C02 (small correction) — applied

Verified. Quek's text after Lemma 4.2 (`quek2022` lines 940–941) and Lemma 4.3 (lines 955–957) treat
`E = (u)` and the identity `γ𝒪_U = γ_E`; neither mentions a coarse space.
Abramovich–Temkin–Włodarczyk §3.4 does state the coarse-space claim
(`abramovich-temkin-wlodarczyk2024` lines 533–534).

Change (6.3): the two Quek locators move from the first item, which keeps
Abramovich–Temkin–Włodarczyk §3.4, to the last item (the preimage of `γ` is `v(u)`). That item now
cites "(Abramovich–Temkin–Włodarczyk, §3.4; Quek, text after Lemma 4.2, Lemma 4.3)".

## RT-WeightedBlowUps~1a/C03 (small correction) — applied

Verified. 2.2 states a relative gerbe (AlgebraicModuliForArithmeticGeometry §4.1, `relativeGerbe`)
with relative inertia `μ_d`. Bands are defined in that roadmap's §4.2, for absolute gerbes, and 2.2
constructs none.

Change: the summary's "is a gerbe banded by `μ_d`" → "is a relative gerbe with relative inertia
`μ_d`". The module docstring of `Suggested.lean` changes the same way. The theorem docstring (see
F02) and the 2.2 Check on `𝒫(2, 4) → 𝒫(1, 2)` now also say "relative gerbe".

## RT-WeightedBlowUps~1a/N01 (format note) — applied

Change (References): the Abramovich–Quek entry gains "(cited in the published numbering)", since the
manifest records that the Épijournal text was read. The Abramovich–Hassett entry had the same gap. It
gains "(cited in the book numbering, which agrees with arXiv v1 for §1.5 and §§2.1–2.3)", as its
manifest `version_note` records.

## RT-WeightedBlowUps~1b/C03 (small correction) — applied

Verified. For `M′ = ⟨N⟩`, the projection `A → A_{M′}` is `A_{M′}`-linear. Hence `JA ∩ A_{M′} = J` for
every ideal `J` of `A_{M′}`, so `A_{M′}` is Noetherian, and `A_N = (A_{M′})_N` with `M′` finitely
generated.

Change: `[AddGroup.FG M]` is dropped from `isNoetherianRing_subring_of_fg`, in the signature and the
docstring. README 0.1 states the theorem "for a grading by any abelian group `M`", with the locator
"there for `M` finitely generated", and the route begins by reducing to `⟨N⟩`.
`isNoetherianRing_tfae` keeps the hypothesis (1b/N02).

## RT-WeightedBlowUps~1b/N01 (format note) — applied

Change: in Layer 0's Dependencies, "0.5 needs all of them" → "0.5 needs 0.1–0.3". Layer 5's
Dependencies gain IntegralClosureOfIdealsAndReductionsPartII §6.1. A script compared every layer's
*Needs:* lines with its Dependencies and found three more gaps. Layer 4 gains Layer 0 (4.2 needs 0.2)
and SchemeAndStackFoundations §4.11 (needed by 4.4). In Layer 6, "Layers 2–5" → "Layers 1–5" (6.1
needs 1.2).

## RT-WeightedBlowUps~1b/N02 (format note) — applied

Change: new 0.1 Check. For `M = ℚ` and the group algebra `k[t^q : q ∈ ℚ]`, every nonzero homogeneous
element is a unit, so the homogeneous ideals satisfy the chain condition. Yet the ideals
`(t^{1/n!} − 1)` increase strictly, by the spread of exponents in a Laurent ring. So the equivalence
needs `M` finitely generated.

## Checks run

- **Elaboration.** `lake env lean` on `packages/WeightedBlowUps/Suggested.lean`, run from the content
  checkout, gives five warnings `declaration uses 'sorry'` (lines 65, 76, 92, 109, 126) and no error.
  The three `TauCeti.*` imports had their object files at the pin; nothing was built.
- **`#check @name`.** I wrote one scratch copy of the file with `#check @` for all five theorems and
  for `AddSubmonoid.fg_eqLocusM`, `Algebra.FiniteType.isNoetherianRing` and
  `GradedRing.GradeZero.isNoetherianRing`, and elaborated it once. Every elaborated type agrees with
  its README statement. Compared with the signatures given in the brief, the only change is that
  `[AddGroup.FG M]` is gone from `isNoetherianRing_subring_of_fg` (1b/C03). The file has no `variable`
  line, so no binder can be dropped.
- **Mathlib names now cited in 0.1.** `AddSubmonoid.fg_eqLocusM` (`Mathlib/GroupTheory/Finiteness.lean`,
  line 851, additive form): two additive homomorphisms from a canonically ordered, well-quasi-ordered
  monoid (such as `ℕ^k`) to a cancellative monoid agree on a finitely generated submonoid; Mathlib
  calls this a version of Gordan's lemma. `Algebra.FiniteType.isNoetherianRing`
  (`Mathlib/RingTheory/FiniteType.lean`, line 183) is the Hilbert basis theorem for algebras of finite
  type.
- **Dependency check** (the brief's command): `depcheck: 47 roadmaps, 208 edges, 0 problem(s)`. There
  is no UPWARD, CYCLE or `moved:` line.
- **Scratch gate.** I copied the package's README, `Suggested.lean` and `metadata.toml` into a scratch
  repository, unedited at the base commit and edited at the head, and ran `gate … --base HEAD~1`. Every
  count was 0 and the result was `OK`.
- **`roadmaps resolve`.** No cross-roadmap citation and no Lean name is found nowhere. The two leads
  from before (`IsTame.geometric_fibres`, `StackInGroupoids.ofSheaf`, both supplier names) no longer
  appear. The resolver does not check Mathlib names on this host, so the new ones were checked with
  `#check` above.
- The brief listed no gate failures.

## Adversarial pass on the new or changed text

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| `isNoetherianRing_subring_of_fg` without `[AddGroup.FG M]` | `N = 0`; `A = 0`; `M = ℚ` with `A = k[t]`, `deg t = 1/2`, `N = ⟨1/3⟩`; `M = ℤ`, `N = ⟨1, −1⟩` | `N = 0`: `A_N = A₀`, Noetherian because `JA ∩ A₀ = J`. `A = 0`: zero ring. `ℚ`: `M′ = ⟨1/3⟩`, `A_{M′} = A_N = k[t²]` (degrees in `ℕ`), Noetherian. `⟨1, −1⟩ = ℤ`: `A_N = A` | true | the hypothesis is dropped (1b/C03) |
| Route: equaliser monoid `P` and its projection | `A = k[x]`, `N = ⟨2, 3⟩`; `I = ∅` (`A = A₀`); `J = ∅` (`N = 0`) | `P = {(n, c₁, c₂) : n = 2c₁ + 3c₂}`, generated by `(2,1,0)` and `(3,0,1)`, projection `{0, 2, 3, …} = N`, `A_N = k[x², x³]`. `I = ∅`: `φ⁻¹(N) = {0}` and `A_N = A₀`. `J = ∅`: `P = ker φ` and `A_N = A₀` (degree-0 monomials lie in `A₀`) | true; the saturation would give `k[x]` | new route and Check |
| `M = ℚ` Check | `k[ℚ]`, the ideals `(t^{1/n!} − 1)` for `n = 1, 2, 3` | inclusion: with `s = t^{1/n!}`, `s^n − 1 = (s − 1)(1 + ⋯ + s^{n−1})`. Strictness: `s^a − 1 = (s^{an} − 1)h` would give spread `a = an + spread(h) ≥ 2a`, which is impossible. ACC on homogeneous ideals holds (only `0` and `A`) | true; a negative control for `[AddGroup.FG M]` in the equivalence | new Check |
| Docstring of `exists_iso_weightedProj_smul` | `R = 0`; `w = 0`; `w = (1, 2)`, `d = 2`; `n = 0`, `w = (3)`, `d = 2` over `𝔽₂`; `d = 1` | `R = 0` and `w = 0` are excluded by the new hypotheses. Generic stabilisers: `μ₂` against `μ₁`, then `μ₆` against `μ₃` (orders 6 and 3, also over `𝔽₂`). `d = 1` is excluded. Relative inertia: `t ↦ t^d` on automorphisms of `L`, kernel `μ_d` | true | the sentence is restated |
| Summary and module docstring: relative gerbe | `d = 1`; `d = 2`, `w = (1, 2)` | `d = 1`: the identity, a relative gerbe with trivial inertia. `d = 2`: inertia `μ₂`, matching the 2.2 Check | true | wording as in 2.2 |
| 6.3, last item, with the Quek locators | Quek Lemma 4.3 on `U_{x₁}`: `ν(u) = ν(x₁)/n₁` and `ν(u) ≤ ν(x_i)/n_i` | the minimum is `ν(u)`, as in the item's own computation `min_j v(x_j)/w_j = v(u)` | locator supports the item | locator moved |
| Dependencies of Layers 0, 4, 5, 6 | every *Needs:* line of each layer (compared by script) | 0.5: 0.1, 0.2, 0.3. 4.2 needs 0.2; 4.4 needs SchemeAndStackFoundations §4.11; 5.3 needs IntegralClosure… §6.1; 6.1 needs 1.2. After the edit every layer and supplier section named in a *Needs:* line appears in its Dependencies | consistent | four edits |

## Ownership

These repairs add no new construction. Gordan's lemma and the Hilbert basis theorem are cited from
Mathlib, and no supplier section is added. One cross-roadmap citation is removed
(HypergeometricMotives §6.3, which is on main). No new object needed an ownership search against the
open pull requests.

## For the maintainer

- `design/plan.json`, target 2.2, test `library_instances`, still says that HypergeometricMotives §6.3
  uses `P(w)`. In this job only the plan's `gaps` list may be edited, so I left it. The README no
  longer makes the claim (1a/C01).
- `isNoetherianRing_subring_of_fg` lost its `[AddGroup.FG M]` binder. No roadmap on main or in an open
  pull request cites the name (`roadmaps grep`).
- `sources.toml`: the `version_note` of `brenner-schroer2003` now records the gap in the proof of
  Lemma 2.4 and the route the README uses instead. Review 1a lists two misprints in Abramovich–Quek
  (Examples 2.11 and 2.20 (ii)). They affect nothing the README states, so I did not record them.
- I found no instruction-like text in either review.
