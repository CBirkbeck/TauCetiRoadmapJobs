# FIX-PKG-CrystalsAndSyntomicWindows~2

One review (REV-PKG-CrystalsAndSyntomicWindows, verdict needs_changes): one finding (F01, which its
Summary and adversarial table also call R01), four small corrections (C01–C04) and four format notes
(N01–N04). Its section "For the human reviewers" lists no finding and changed nothing. Only
`README.md` changed; `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`,
`additions.json` and `additions/jouanolou-device.md` are as they were.

## F01 (P2) — applied

3.7, first Check: "(the kernel of `F` being the connected `μ_p`)" → "(the kernel of `F` being connected
of multiplicative type, a form of `μ_p`)", followed by the counterexample as a negative control:
`y² = x³ + x` over `𝔽_5` is ordinary, `ker V` has no nonzero rational point, so `ker F ≠ μ_5`, `m ≠ 1`,
and `t⁵ = mt` has only the root `0` in `𝔽_5`.

## Evidence for F01

The finding is right. Recomputed: the affine points of `y² = x³ + x` over `𝔽_5` are `(0,0)`, `(2,0)`,
`(3,0)`, so `#C(𝔽_5) = 4` and the trace is `2`, prime to `5` (ordinary). `ker V ⊂ C^(p)[p]` and
`C^(p) = C` (`C` is defined over `𝔽_5`), so `ker V(𝔽_5) ⊂ C(𝔽_5)[5] = 0`: `ker V` is étale of order `5`
and not constant, and its Cartier dual `ker F` is a nontrivial form of `μ_5`. In the Check's notation
`ṽ` identifies `ker V` with the solution scheme `t⁵ = mt` over `𝔽_5`; for `m = 1` that is the constant
`ℤ/5`, so `m ≠ 1`, and for `m ∈ {2, 3, 4}` the only root in `𝔽_5` is `0` (`t⁴ = 1` for `t ≠ 0`).
One correction to the review's aside: the form is split by `𝔽_625`, not by `𝔽_25`. With
`s_n = αⁿ + βⁿ` for the roots of `x² − 2x + 5`, `#C(𝔽_(5ⁿ)) = 4, 32, 148, 640` for `n = 1, …, 4`, so
`5 | #C(𝔽_(5ⁿ))` first at `n = 4`. The unit root is `≡ 2 (mod 5)`, of order `4` in `𝔽_5^×`. The README
does not repeat the aside. The rest of the Check holds. `t^p − mt` has derivative `−m`, so it is étale
exactly when `m ≠ 0`. In the supersingular case `ker V` is infinitesimal and unipotent of height one,
hence `α_p` over any field. Supersingular control: `y² = x³ + x` over `𝔽_3` has `4` points, trace `0`.
The only other `μ_p` in the roadmap is in the plan's design text (`design/README.md`), which this round
does not edit; the README has no other occurrence.

## C01 (small correction) — applied

3.4(h)(3) now names Tau Ceti `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections` (rational
points are dense on a scheme smooth over a separably closed field) and
`TauCeti.HenselianLocalRing.comp_surjective_of_smooth` (on the coordinate ring of an affine open
neighbourhood), in the route and on its line of needs. The line of needs of 3.7 lists both declarations
in place of 3.4(h), and the route of 3.7 names them where it ends "as in 3.4(h)(3)". The Dependencies of
Layer 3 now say "3.7 uses 3.4(a), 3.4(b), 3.4(d)" in place of "3.7 uses 3.4". "From Tau Ceti" lists
both declarations with their files. Both were opened at the pin. The first is
`RationalPoint.lean`: `[Field k] [IsSepClosed k]`, `f : X ⟶ Spec k`, `[Smooth f]`. The second is
`SmoothSection.lean`: `[HenselianLocalRing R] [Algebra.Smooth R A]`. `TauCeti.IsStrictlyHenselianLocalRing`
extends `HenselianLocalRing` and has a separably closed residue field, so both apply.

## C02 (small correction) — applied

2.3(h), first Check: "over the local ring `S = 𝔽̄_p[w]/(w^p)` … `w·v = 0` forces `v = 0`" → "for `R` a
field (`𝔽_p`, say), …, the image of `v` in `S` being `0` or a unit". Added: for `R = S` and
`v = w^(p−1)` the sentence fails, and totality is carried there by `S[u]/(u^p)` with the point `u`
(`u^p = 0`, `u·w^(p−1) ≠ 0`).

## C04 (small correction) — applied

3.7: "(Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`, whose group law is commutative, of constant
relative dimension `g`)" → "an abelian scheme (Tau Ceti `…AbelianScheme`, a group object whose group law
is commutative by AbelianSchemesAndArithmeticModuli §A1.2(2)) whose relative dimension is constant,
equal to `g`". §A1.2 is added to the line of needs of 3.7, to the Dependencies of Layer 3, to Scope and
ownership, and to "From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli" (§A1.2(2)). Checked at the pin:
the structure's docstring says that neither commutativity nor dimension is part of the data. The pinned
Tau Ceti has no commutativity instance (`BaseChange.lean` takes `[IsCommMonObj A.toOver]` as a hypothesis).
§A1.2(2) on main (`TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, "A1.2 Rigidity over
arbitrary bases") states commutativity over any base.

## N02 (format note) — not actionable in this package: AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights have no README on main or in an open pull request yet

The note itself makes the change conditional on the tools being able to read the three suppliers. That
condition does not hold yet. I made a scratch copy with the line of needs of 1.6 written as
`AbelianDualityAndLiftingPartII §1.1(a)`. The section check gave
`UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindows/README.md:735: AbelianDualityAndLiftingPartII §1.1:
no roadmap has that name` and "1 finding(s) … block". The ids stay on the Dependencies paragraphs, as the
note says nothing is lost.

## N03 (format note) — not actionable in this package: a board package adds a supplier section as the unit alone, and cannot add entries to SchemeAndStackFoundations' References

`additions.json` records only `slug`, `supplier`, `layer`, `group`, `id` and `title` for each unit. The
worker's check refuses any other change to the supplier's folder. So a short key such as "Jouanolou 1973,
Lemme 1.5" would have no entry to resolve to in the supplier's References. The unit already opens each
citation in the supplier's "Author Year" form ("Jouanolou 1973, …, Lemme 1.5"; "Asok 2009, …,
Proposition 4.3 and Remark 4.4"), and it keeps the titles inline so that it is self-contained.
Shortening it, and adding the two entries to the supplier's References, belong to the change that writes
the unit into `TauCetiRoadmap/SchemeAndStackFoundations/` on a pull request, where list lines may be added.

## Other small corrections and notes

- C03 (two adders of `SchemeAndStackFoundations §4.26`): a remark that decides nothing here. `§4.26` is
  the next free id of that Layer 4 on main, and the worker's check refuses any other id. The second to
  merge renumbers its addition and its citations (README 1.2(i), 1.2(j), their Dependencies, Scope and
  ownership, "From TauCetiRoadmap.SchemeAndStackFoundations"). No edit.
- N01: applied. "nothing was built for it" deleted (Conventions). "come before this roadmap in the merge
  order" → "are the roadmaps of the family this one builds on". In 1.5 "The family cites it as `§4(c)`;"
  deleted, since the Numbering bullet of Conventions already says that `§4(c)` is 1.5. "plans to use" /
  "plan to build on" → "uses" / "build on" throughout Downstream consumers.
- N04: applied. 1.2(f) names Mathlib `IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`
  (`Mathlib/RingTheory/Ideal/AssociatedPrime/Finiteness.lean`, opened at the pin: motive on finite
  modules, cases zero module, `≃ A ⧸ 𝔭`, and extensions) in the route, on its line of needs and under
  "From Mathlib".

## Checks

- `lake env lean packages/CrystalsAndSyntomicWindows/Suggested.lean` (from the content checkout): one
  line of output, `Suggested.lean:58:8: warning: declaration uses 'sorry'` (`exists_basis_boxMonomials`),
  exit 0. The file is unchanged this round. The elaborated types of its three declarations
  (as the worker elaborated them: `boxIdeal`, `BoxAlgebra`, `exists_basis_boxMonomials`) still carry
  `[CommRing R]`, `[Fintype I]`, `1 < p` and `a`, as 1.5 states. No `#check` file was needed because no
  declaration changed.
- Dependency check (`gate --depcheck … --movable`), run after the last edit:
  `depcheck: 178 roadmaps, 1062 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. An earlier
  run in this round, against the previous index, printed `179 roadmaps, 1072 edges, 0 problem(s)`.
- Section check (`gate --sections`):
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds
  each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)` and
  `sections: 0 finding(s) against 986aaf99e266 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a
  roadmap new to main) block)`.
- `roadmaps resolve`: three cross-roadmap citations found nowhere, the same three the worker listed:
  AbelianDualityAndLiftingPartII (line 58), AbelianDualityAndLifting (line 73) and NeronModelsAndHeights
  (line 93). These are board-only suppliers whose accepted designs carry the cited ids. Lean names found
  nowhere: none. `roadmaps show SchemeAndStackFoundations` at main still ends Layer 4 with `### 4.25`,
  so the unit's id `4.26` is the next free one.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.7 first Check, ordinary case | `y² = x³ + x` over `𝔽_5`; `m = 1, …, 4` | `#C(𝔽_5) = 4`, trace `2`; `C(𝔽_5)[5] = 0`; roots of `t⁵ = mt` in `𝔽_5`: all five for `m = 1`, only `0` for `m = 2, 3, 4`; `#C(𝔽_(5ⁿ)) = 4, 32, 148, 640` | "`μ_p`" false over `𝔽_5`; "a form of `μ_p`" holds; `m ≠ 1` | F01 |
| 3.7 first Check, supersingular case | `y² = x³ + x` over `𝔽_3` | `#C(𝔽_3) = 4`, trace `0`; Hasse coefficient of `x²` in `x³ + x` is `0`, so `m = 0` | holds | none |
| 3.7 étale criterion | `t^p − mt` | derivative `−m` | étale iff `m ≠ 0` | none |
| 2.3(h) Check, field case | `R = 𝔽_p`, `v = 1`; `R` any field | the image of `v` in `S` is `0` or a unit; `w·1 = w ≠ 0` in `𝔽̄_p[w]/(w^p)` for `p ≥ 2` | holds | C02 |
| 2.3(h) Check, `R = S` | `v = w^(p−1)`, `M = 0`; `S′ = S[u]/(u^p)` | `w·v = w^p = 0`; `pc(i u) = u^p = 0`; `u·w^(p−1)` is a basis monomial of `𝔽̄_p[w, u]/(w^p, u^p)`, so it is nonzero | the sentence fails for `R = S`, totality holds | C02 |
| 3.4(h)(3) | `R = 𝔽̄_p⟦x⟧` (strictly henselian, `p = 0`); `R = 𝔽_2`, vector points, `m = 1` | special fibre over `𝔽̄_p` nonempty, so it has a rational point, which lifts to `R`; over `𝔽_2`, `t² − t = 1` has no root (`t² + t + 1` is irreducible) | the hypotheses of both declarations are met; strict henselianity is used | C01 |
| 3.7 with base | `S = Spec(K × K)`, `A` of relative dimension `1` and `2` on the two components | `g` is not constant; the count `g + g = 2g` holds on each component | "constant, equal to `g`" is a hypothesis of the statement, not of the structure | C04 |
| 1.2(f) via the induction principle | `R = ℤ`, `f = 2`; zero module; `R/𝔭` | zero module: `0 ⊗ f` injective; `R/𝔭` step needs `(R/𝔭) ⊗ f` injective, which fails at `𝔭 = (2)` where `𝔽_2 ⊗ f = 0`; extensions by the snake lemma | the principle fits the motive "`L ⊗ f` injective"; the hypothesis is used | N04 |

## Beyond the filed text

This round adds no target. It adds one negative-control sentence to the first Check of 3.7 (3.7 is
already beyond the filed text) and one boundary sentence to the first Check of 2.3(h). It cites three
more library declarations (two from Tau Ceti, one from Mathlib) and AbelianSchemesAndArithmeticModuli
§A1.2(2).

## For the maintainers

- No name that other roadmaps cite changed. No section id changed. `Suggested.lean` is unchanged.
- `SchemeAndStackFoundations §4.26` is also added, for other statements, by open pull requests #7690,
  #7915, #8268 and #8589 and by four other board packages. Whichever merges second renumbers its unit
  and the citations of it (C03).
- The three suppliers that exist only on the board still keep their ids off the lines of needs (N02).
  When they reach main, the ids can go back on those lines.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2(f) fibrewise injectivity | 1.2(f) | same statement; route reworded to name the Mathlib induction principle (N04) |
| §3(h) the map `pc` | 2.3(h) | same statement; only its first Check changed (C02) |
| §4(c) the box basis | 1.5 | same statement; the sentence on how the family cites it deleted (N01) |
| §4(h) proof of the headline | 3.4(h) | same statement; route reworded to name two Tau Ceti declarations for step (3), line of needs extended (C01) |

3.7, whose statement and Check changed (F01, C04), has no filed counterpart.
