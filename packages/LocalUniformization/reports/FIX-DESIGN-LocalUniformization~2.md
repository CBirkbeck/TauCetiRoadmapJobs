# FIX-DESIGN-LocalUniformization~2

Repair round on the review `REV-DESIGN-LocalUniformization` of the design at d483be4 (2 findings, 6 small
corrections, 3 format notes). All eleven items were checked against the sources and applied. Files changed:
`packages/LocalUniformization/design/README.md`, `packages/LocalUniformization/design/plan.json`,
`packages/LocalUniformization/sources.toml`.

## F01 (P2) — applied

§1.2, fourth bullet: "`d − rr` over `κ_R`, equality in §0.3" → with `s` the number of positive weights,
`s − rr` over `κ(p)` and equality for `R_p`; it dominates `R`, with equality there, exactly when every
`αᵢ > 0`. New Check: `α = (0, 1)` on `ℤ_{(p)}[y]_{(p, y)}`. §§2.5 and 6.3 now say their weights are
positive. Plan mirrored.

## F02 (P2) — applied

§3.4: smooth `R`-uniformizability now asks only for a centre where `X → Spec R` is smooth, for any `R`
(KK09 §1). `R`-uniformizable (regular centre) is for Noetherian `R`; "`V` is (smoothly)
`R`-uniformizable" means `(V, ∅)`. New Check: `E = k(x, y)`, values `(1, √2)`, `R = V_E`, where
`Spec V_E` is the smooth witness. Plan 3.4 mirrored.

## C01 (small correction) — applied

§2.3, third bullet: "the local blow-up along `(a, y₁, …, y_{r+s})`" → "then for any further
`y_{r+1}, …, y_{r+s} ∈ p` the local blow-up along `(a, y₁, …, y_{r+s})`" (NS14 Lemma 2.19; NS14 line 584).
Plan 2.3 statement mirrored.

## C02 (small correction) — applied

§4.3, condition (V): "the values of the `tᵢ` occurring there" → "the values of the `tᵢ` occurring in these
monomials, numbered `t₁, …, t_δ` (so `δ ≤ dim R′`)" (KK05 (V) and Theorem 4.1; KK05 lines 354–356, 364).
Plan 4.3 mirrored.

## C03 (small correction) — applied

§3.3: the definitions keep T24's integral schemes. The comparisons now read "Prove, for Noetherian `X`",
and the class of the second bullet is "integral Noetherian schemes". The route says that every centre of
a Noetherian scheme has the finite presentation that Tag 080B needs. Plan 3.3 statement and hypotheses
mirrored.

## C04 (small correction) — applied

§0.3 route: added the case where `W` also dominates `R` (`p = m`). Then `κ_W/κ_R` is transcendental
(`V̄` is nontrivial and trivial on `κ_R`), the first reduction covers `W`, and LocalFieldsRamificationPartII
§5.3 bounds `V̄`, so the two bounds add (§0.2). The reviewer's instance is now a Check, with plan test
`coarsening_dominates`.

## C05 (small correction) — applied

§3.2 route: a new first sentence says that the lift of `V` exists and is unique by the valuative criterion.
The *Needs:* line now names Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion` and Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`. The same names went into §§3.3, 6.1 and 6.4,
the Layer 3 and 6 Dependencies, both supplier contracts and the plan.

## C06 (small correction) — applied

§5.5 route: added "If `F/k` is algebraic, it is finite and separable (`k` perfect), its only valuation
over `k` is the trivial `V = F`, and `Spec F`, étale over `k`, makes it strongly `k`-uniformizable; so let
`trdeg(F/k) ≥ 1`". The Rees step now says `dim A_q = trdeg(F/k) ≥ 1`. Plan 5.5 statement and test
`algebraic` mirrored.

## N01 (format note) — applied

§1.2: deleted the last bullet ("it is minimal …"), which repeated the defining property. Its locator moved
to the defining sentence: "(the minimality of Jonsson–Mustaţă (JM12) Proposition 3.1 (iii))". The later
citation now reads "JM12 Proposition 3.1".

## N02 (format note) — applied

Deleted the subsection "From TauCetiRoadmap.ArcTopologyAndDescent" under "Exact supplier contracts" and its
entry in the plan's `suppliers` list. The Scope sentence "a consequence of §6.1 that is not restated" →
"proved there from global resolution; no statement here uses it, and it is not restated". This matches main,
where §0.7 rests on ResolutionOfSingularitiesCharacteristicZero §§5.1–5.2. The pointer in §6.1 stays.

## N03 (format note) — applied

I re-fetched the `stacks` entry through the sources service from the Divisors chapter
(`https://stacks.math.columbia.edu/tag/080B`, new sha256 `0527740a…`, open-repository, certified). Tag 080B
is Lemma 33.14 (extraction line 3847) and Tag 080M is Lemma 35.3 (line 4077). The version note now says so.

## Checks run

**Dependency check** (after the last edit):

```
candidate: LocalUniformization is not in the merge order yet; checked as if placed after IntegralClosureOfIdealsAndReductionsPartII (the intake inserts it when its design is accepted)
depcheck: 50 roadmaps, 223 edges, 0 problem(s)
```

There are no UPWARD, CYCLE or `moved:` lines. On the unedited README the same command gives
`depcheck: 50 roadmaps, 224 edges, 0 problem(s)`. The review's run counted "48 roadmaps, 215 edges"
because the content checkout has moved since then. The one edge fewer is the deleted ArcTopologyAndDescent
contract (N02).

**`Suggested.lean`.** The design stage has none, so nothing was elaborated and no `#check` file was run.

**Citations.** `roadmaps resolve` on the edited README reports one lead,
"DefectOfValuedFields §8.1: no roadmap … on main or in an open pull request". DefectOfValuedFields is an
accepted design on the board, earlier in the merge order, and the review read it there. The new library names
were checked by hand at the pins:
- `AlgebraicGeometry.IsProper.eq_valuativeCriterion`: Mathlib `AlgebraicGeometry/ValuativeCriterion.lean`,
  line 331, in `namespace AlgebraicGeometry`.
- `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`: Tau Ceti
  `AlgebraicGeometry/Blowup/IdealSheaf.lean`, line 191, with hypothesis `∀ U : X.affineOpens, (I.ideal U).FG`.
- `TauCeti.AlgebraicGeometry.IsModification` extends `IsProper`.

**Plan and README agreement.** A script compared the Mathlib and Tau Ceti names in every *Needs:* line with
the plan's `prerequisites`. The only mismatch it reported was §1.3's `K` and `R`, which are mathematics in
backticks, not names. `plan.json` parses as JSON.

## Adversarial pass on changed and added statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.2 residue clause (new) | `α = (1, √2)`, `(1, 1)`, `(1, 0)` on `k[x, y]_{(x, y)}`; `(1, ½)`, `(0, 1)` on `ℤ_{(p)}[y]_{(p, y)}`; `α = 0`; `(1, 2, 0)` on `k[x, y, z]` | `s=2, rr=2, trdeg 0`; `s=2, rr=1, trdeg 1`; `s=1, rr=1`, residue `k(y)`, `trdeg 0`; `s=2, rr=1`, residue `𝔽_p(y²/p)`, `trdeg 1`; `s=1, rr=1`, residue `ℚ`, `trdeg 0`; `s=0`, residue `K`, `0=0`; `s=2, rr=1`, residue `k(z)(y/x²)`, `trdeg 1` | holds; `d = 0` gives `s = d = 0`, dominating `R = K` | F01 |
| §2.5 and §6.3 use of §1.2 | quasi-monomial `v` dominating `R′` | domination forces centre `m`, so every `αᵢ > 0` | holds | clause added |
| §3.4 smooth notion (new) | `R = V_E` with `(1, √2)`; `R = k = 𝔽_p(t)`, `V` at `x^p − t`; regular non-smooth `y² = x^p − t` (p odd) | `O_{X,x} = V_E`, `Spec V_E` smooth; `A¹` smooth and regular; `m = (y)` regular, Jacobian `(0, 2y) = 0` at the point, so not smooth | smooth and regular notions are distinct; third bullet (smooth ⇒ regular over regular `R`) holds | F02, Check added |
| §3.5 / §5.6 phrases `V` (smoothly) `R`-uniformizable | KK09 Lemma 3.7 (1)–(2) | uses `(P, ∅)` and all `(P, Z)` | matches new definition | none |
| §0.3 composite step, `p = m` (new) | order valuation `W` ∘ `(y/x)`-adic `V̄` on `k[x, y]_{(x, y)}` | `W`: `1 + 1 ≤ 2`; `V̄` on `k(y/x)/k`: `1 + 0 ≤ 1`; `V`: `rr 2 = 1 + 1`, `2 + 0 ≤ 2`; height `2`, `Γ ≅ ℤ²` lex, `v(y) = (1, 1)` | holds, equality, third clause applies | C04, Check added |
| §2.3 third bullet | cone `z² = xy`, `p = (x, z)`, `a = y`, `y₁ = z`, `y₂ = x` | `u = z/y`, `x/y = u²`, chart `k[y, u]`; localization `k[y, u]_{(u)}` with parameter `u`; quotient `k[y]_{(y)} ≅ R/p` | holds | C01 |
| §3.3 for Noetherian `X` | `X = Spec K`; `A²` with `D = ∅` | blow-ups are `Spec K` or empty; log ⇒ non-log with `D = ∅` | holds | C03 |
| §4.3 `δ` | no parameter occurs; all `d` occur | `δ = 0`, `A = R′[x′₁..x′_ρ, y]`; `δ = d = dim R′` | holds | C02 |
| §5.5 algebraic case (new) | `F = k`; `F = k(√2)` over `k = ℚ`; `F = k(x)` | space `{F}`, `Spec F` étale; same; closed `q`, `dim A_q = 1`, Rees valuation exists (§12.2 (a) needs `A_q` not a field) | holds | C06 |
| §3.2 lift of `V` | zero ideal; nonzero `I` on integral `X`; modification | empty blow-up, no lift (excluded by (c)); `I_η = K`, an isomorphism over the generic point, proper, unique lift; `IsModification` extends `IsProper` | holds | C05, wording |
| §2.4 union along `V` | values `(1, √2)`; order valuation | infinite chain (Euclid on `(1, √2)`); one step to the DVR `V` | the HS argument needs a Noetherian `T`; for the union along `V` it cites A56v | route split |

## Questions for the author

These are not findings, so they have no sections above. Both are answered here, one with a short edit.

- **§2.4, the union statement.** HS's proof of Theorem 14.5.2 (HS06 lines 12595–12609) shows that the union
  of an infinite chain inside `T` is a valuation ring. The argument needs `T` to be Noetherian: an
  increasing chain `a₀T ⊆ a₁T ⊆ …` that never stops is impossible only in a Noetherian ring. In a
  non-Noetherian `V` it gives nothing. The union statement along `V` is Abhyankar's. I now cite it as
  A56v Lemma 12 by locator (uncertified, not read; "Lemma 12" is the number the literature uses for
  it) in the README, the plan (2.4 locator) and the manifest. The route now separates the chain inside `T`
  from the sequence along `V`.
- **§5.6, published KK09.** Adv. Math. 221 is paywalled, so the published version was not read. The README
  statement already leaves out the residue-separability assertion, so it is correct whichever version
  carries that clause.

## Sources

- Re-fetched: `stacks` (Divisors chapter, N03). Nothing is missing, so no `needs-references.toml` was
  written.
- `A56v` (uncertified, settled): the locator is now "Theorems 1 and 3; Lemma 12", with the version note
  saying where the lemma is used. I did not request the text.

## For the maintainer

- No Lean name and no section id changed. No other roadmap cites anything this round touched.
- The ArcTopologyAndDescent supplier contract is gone: no target consumed it. The roadmap now names
  ArcTopologyAndDescent only in §6.1's pointer and in Scope.
- Ownership: no new construction was added. The new statements refine existing targets, and the two added
  library names are pinned declarations. Ownership against open pull requests was not re-searched beyond the
  review's searches, since nothing new is owned.
- No passage in the review asks for anything outside this job. Nothing suspicious was found.
