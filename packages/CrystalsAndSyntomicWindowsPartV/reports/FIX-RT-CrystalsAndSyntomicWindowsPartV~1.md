# FIX-RT-CrystalsAndSyntomicWindowsPartV~1

Repair of red-team round 1 (passes a and b) of CrystalsAndSyntomicWindowsPartV. Two findings (one per
pass) and eight small corrections and notes; one correction is shared by both passes. Every item has its
section below; the evidence follows under headings of its own.

## RT-CrystalsAndSyntomicWindowsPartV~1a/F01 (P2) — applied

(Mod): "models exist over a reduction of a weakly complete dagger-finite ring onto a field" →
"for every `R` weakly complete and dagger-finite at `p` on which `p` is a non-zero-divisor and every
reduction `π : R → k` at `p` onto a field, every group over `k` with a universal vector extension has a
model over `π`". Docstring likewise.

## RT-CrystalsAndSyntomicWindowsPartV~1b/F01 (P2) — applied

New `charpoly_eq_scaleRoots_of_degree_dvd_det` states §2.2 (f) without (FP), (Det), (Isog), with
`IsFittedToCounts`, `pointOver`, `transportHom` restated from NeronModelsAndHeightsPartII §1.1. Docstring:
second "Not statable" bullet → "Stated" bullet; trace-identity bullet drops "Frobenius traces". README:
§2.2 (f) paragraph "Without the inputs", Acceptance-test bullet, Needs, Dependencies, Scope, contracts.

## RT-CrystalsAndSyntomicWindowsPartV~1a/C01 (small correction) — applied differently

Summary: "through FunctionFieldLeadingTermsPartIII, which applies" → "through the planned roadmaps
FunctionFieldLeadingTermsPartIII, whose filed target applies". Downstream consumers: both marked "a planned
roadmap", Part III "by its filed target". Part IV now has an accepted board design (merge order, after this
roadmap) listing §2.2 (e) among its assembly's inputs, so its present tense stays.

## RT-CrystalsAndSyntomicWindowsPartV~1a/C02 (small correction) — applied

"for a commutative bialgebra" → "for a commutative Hopf algebra", in the Tau Ceti contract entry of
`TauCeti.derivationLinearEquivTangentKer` and in step (iii) of the unit
`additions/height-one-finite-group-schemes.md`. At the pin it stands in section `Hopf` with
`[CommSemiring A] [HopfAlgebra R A]`.

## RT-CrystalsAndSyntomicWindowsPartV~1a/C03 (small correction) — applied

Layer 0 Example: "the hypothesis of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19 without its
conjugating matrix" → "the invariance that the proof of FiniteFlatGroupsAndIntegralPadicHodgeTheory
§R07.2.19 derives from its conjugation hypothesis".

## RT-CrystalsAndSyntomicWindowsPartV~1a/C04, RT-CrystalsAndSyntomicWindowsPartV~1b/C03 (small correction) — applied

Layer 1, second Example: "as the divisibility of (e) has it for homomorphisms between points of models" →
"`det(P · E) = det P · p^(dim A)` with `P` invertible, in agreement with the divisibility of (e)".

## RT-CrystalsAndSyntomicWindowsPartV~1a/N01 (format note) — applied

Summary sentence on §0.4 rewritten: "Let `P` be a monic polynomial … fixed by it, and `Q` a monic rational
polynomial of the same degree such that every nonzero resultant … divides …; then `Q` has `p`-integral
coefficients and `P` is its image". The degree is a hypothesis and integrality a conclusion, as in §0.4.

## RT-CrystalsAndSyntomicWindowsPartV~1a/N02 (format note) — disputed

No change. The dual-number tangent space needs a `k`-module structure whose law `(c + d)·v = c·v + d·v` is a
theorem about the group law, not a definitional fact; a `Module` instance would carry proofs the
acceptance-test rules forbid to leave as `sorry`. The note itself calls the docstring true of the pins.

## RT-CrystalsAndSyntomicWindowsPartV~1b/C01 (small correction) — applied

§0.4 gains the filed comparison: the two-sided integer-test form over `ℤ_p` is
AbelianSchemesAndArithmeticModuliPartII §F2.3 (Tau Ceti's
`Polynomial.Monic.eq_of_forall_valuation_resultant_eq`); the route needs the one-sided form. Scope: "compared
at the end of §2.2" → "compared in §0.4 and at the end of §2.2". Tau Ceti contracts list the declaration.

## RT-CrystalsAndSyntomicWindowsPartV~1b/C02 (small correction) — applied

§0.3 gains: "§0.3 is the general form of the bound and stands on its own: the sections below use only its
local case, through Tau Ceti's `Matrix.pow_finrank_residueKer_dvd_det` in §1.1 (a)." The theorem stays in
`Suggested.lean` (the review calls it not padding).

## Evidence for the items above

**1a/F01.** AbelianDualityAndLiftingPartII §3.5 (e) (board main, accepted design) defines a model with "`p` is
a nonzerodivisor of `R`", and its (Mod) assumes "`R` weakly complete at `p` with `p` a nonzerodivisor, `R`
dagger-finite at `p`, and `π : R → k` a reduction at `p`"; its (field) clause gives a model of `(A, U)` for
`k` a field and `A` with a universal vector extension `U`. The reviewer's instance `R = k = 𝔽_p`, `π = id`
satisfies every clause of the old gloss and admits no model. Pattern search for other glosses of (Mod) and
of models: the Summary (states the hypothesis directly), the Conventions bullet on models (has it), §2.2 (c)
(checks it), Scope and contracts (name the section only); the docstring's first "Not statable" bullet was
the one other place, repaired.

**1b/F01.** The fitted predicate, `pointOver` and `transportHom` were taken from the NeronModelsAndHeightsPartII
package at its board pull-request head (b8c6103), bodies unchanged, under this roadmap's namespace. The carriers
at the pin: `TauCeti.AlgebraicGeometry.AbelianVariety.End` with `instRing` (`End/Basic.lean`, `toHom (x * y) =
toHom y ≫ toHom x`), `AbelianVariety.mulBy`, `AbelianVariety.Hom.toOverHom`, Mathlib `Polynomial.scaleRoots`
(`∑ i ∈ p.support, monomial i (p.coeff i * s ^ (p.natDegree - i))`) and `Polynomial.nextCoeff`. The condition
on `v` is written `x ≫ v = τ_*(x) ≫ [q]` rather than `(τ_* x)^q`: in the scope where the group of points has
its `^`, Mathlib's scoped notation `ι` (for `GrpObj.inv`) takes the binder name of `ι : ℤ_p → R`; the two
forms agree because composition with `[q] = (𝟙)^q` is the `q`-th power in the group of points. The three
inputs hold for every abelian variety over a finite field: (FP) is NeronModelsAndHeightsPartII §1.6 (on the
board's main, accepted design, and at the package head); (Det) follows from AbelianSchemesAndArithmeticModuli
§§A4.1 (rank `2g`), A6.1 (`deg = 0` off isogenies), A6.10 (constant coefficient of `P_α` is `deg α`) and A6.11
(`P_α = det(X − V_ℓ α)`), with `det V_ℓ α = P_α(0)` as `2g` is even; (Isog) is AbelianDualityAndLifting §2.3.
The README's statement of (f) and its status are unchanged; the form without the inputs is a new paragraph
with its own needs. A choice: keeping the inputs as Lean hypotheses would have restated the rational Tate
module and the six clauses of the isogeny theory; the review's repair and the true unconditional statement
were preferred.

**1a/C01.** Board main: FunctionFieldLeadingTermsPartIII has a filed target and a design under review only;
FunctionFieldLeadingTermsPartIV has an accepted design, listed in the merge order after this roadmap, whose
assembly list cites "CrystalTrace (CrystalsAndSyntomicWindowsPartV §2.2 (e))".

**1b/C01.** AbelianSchemesAndArithmeticModuliPartII §F2.3 on main: "For prime p and monic P,Q∈Z_p[X], equality
of v_p Res(P,ψ) and v_p Res(Q,ψ) for all monic ψ∈Z[X] with both resultants nonzero implies P=Q" (quoted for the
check, as a statement); the pinned `Polynomial.Monic.eq_of_forall_valuation_resultant_eq`
(`NumberTheory/Padics/ResultantRecognition.lean`) has the same hypotheses. The filed addition (1) gives this
comparison in a parenthesis, so the sentence restores filed text.

**1a/N02.** Tau Ceti's own tangent kernel with a module structure (`TauCeti.tangentKer` with
`derivationLinearEquivTangentKer`) is for a commutative Hopf algebra, that is an affine group scheme; the
groups of §1.1 (b) need not be affine, and the Hopf algebra of the kernel of `f` is itself a construction from
a group object in schemes over `Spec k`.

## Adversarial pass on the new and changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| (Mod), new gloss | `R = k = 𝔽_p`, `π = id`; `R = W(𝔽_q)`, `π_W` | `p = 0` is a zero divisor of `𝔽_p`: hypothesis fails, nothing claimed; `W(𝔽_q)` a domain of characteristic `0`, weakly complete, dagger-finite (finite residue ring), so models exist, as §2.2 (c) uses | true | gloss repaired |
| Lean (f), `g = 0` | `G = Spec k`, `I = ∅`, `P = 1` | counts `1/1 = 1 = ∏ over no roots`; `charpoly = 1 = scaleRoots 1 q`; `Q₀ = 1`; `trace = 0 = −q·nextCoeff 1 = 0` | true | none |
| Lean (f), elliptic curve | `E : y² = x³ + x + 1`, `k = 𝔽_5`, `v = π̂_E` | `P = X² + (3/5)X + 1/5` fitted (`|α|² = 1/5`, `P(1) = 9/5 = 9/5`); `scaleRoots P 5 = X² + 3X + 5`; `trace = −3 = −5·(3/5)`; wrong variant without `q`: `−3/5` | true | none |
| Lean (f), condition on `v` | `v = π_E`; `v = π̂_E` | `π_E(x) = φ_*x`, while `[5](τ_* x) = π̂_E(π_E(τ_* x)) = π̂_E(x)`: only `π̂_E` satisfies it, and it pins `v` on all geometric points | true, not vacuous | none |
| Lean (f), `hτ` | `τ(z)^q = z` for all `z` | for `c ∈ k`, `τ(i c)^q = i c = (i c)^q` and the `q`-power map of `Ω` is injective, so `τ ∘ i = i`: `hτ` removes no `τ` | true | docstring and README say so |
| Lean (f), `p` prime to `#k` | `p = 2`, `k = 𝔽_5`, `R = ℤ_2`, `s = id`, `ρ` the realisation on `T_2` | `det T_2(f) = deg f` (AbelianSchemesAndArithmeticModuli §A6.11) gives the hypothesis; conclusion `χ = X² + 3X + 5 ∈ ℤ_2[X]` | true | none |
| Lean (f), zero ring `S` | `S = 0` | both sides `0` | true | none |
| `scaleRoots` convention | `P = X − 1/q` (degree 1); `P_E` above | `scaleRoots P q = X − 1 = q·P(X/q)`; `X² + 3X + 5 = 25·P_E(X/5)` | true | none |
| Layer 1 Example | `dim A = 1`, `E = diag(1, p)`; `dim A = 0` | `det(P·E) = det P · p`; empty matrices, `det = 1 = p^0` | true | none |
| Summary on §0.4 | `P = X − 1`, `Q = X`, `F = X + p`; `Q = X − 1/p`, `F = X` | `p ∤ 1 + p`: hypothesis fails; `Res(Q, X) = 1/p` not an integer: hypothesis fails; no integrality is assumed | true | none |
| §0.4 comparison | `P = X + p`, `Q = X`, `ψ = X + p²` | two-sided: `v_p(p² − p) = 1 ≠ 2 = v_p(p²)`; one-sided: `p⁻¹ > p⁻²` | both exclude `P ≠ Q` | none |
| §R07.1.45 "Hopf" | `α_p`: `Λ = k[X]/(X^p)` | antipode `X ↦ −X`, `(−X)^p = 0` in characteristic `p`; the coordinate ring of every group scheme has an antipode | true | wording |
| §0.3 sentence | Needs lines of every section | no section cites §0.3; §1.1 (a) cites `Matrix.pow_finrank_residueKer_dvd_det` | true | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | AbelianSchemesAndArithmeticModuli §A6.44 (Layer A6) | the unit of this package; A6.43 last on main | yes | unchanged |
| 0.4 | AbelianSchemesAndArithmeticModuliPartII §F2.3 | yes, main | yes | comparison only, not on the Needs line |
| Layer 0 Example | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19 | yes, main | yes | proof sketch derives the `σ`-invariance of the characteristic polynomial |
| Layer 1 Example | AbelianDualityAndLifting §3.5 (c) | yes, board main design | yes | Verschiebung of degree `(pⁿ)^(dim A)`, `n = 1` |
| Layer 1 Example | CrystalsAndSyntomicWindowsPartIV §3.4 (e) | yes, board main design | yes | `V = P·E`, as both passes found |
| 2.2 | AbelianSchemesAndArithmeticModuli §A4.1 | yes, main | yes | `T_ℓ` free of rank `2g`, `V_ℓ = T_ℓ ⊗ ℚ_ℓ` |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.1 | yes, main | yes | `Hom.deg`, `0` off isogenies |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.9 | yes, main | yes | second lemma; unchanged |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.10 | yes, main | yes | constant coefficient of `P_α` is `deg α` |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.11 | yes, main | yes | `P_α = det(X − V_ℓ α)` for `ℓ` prime to the characteristic |
| 2.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | yes, main | yes | unchanged |
| 2.2 | NeronModelsAndHeightsPartII §1.6 | yes, board main design and package head | yes | the theorem for every good commutative group over every finite field |
| 2.2 | NeronModelsAndHeightsPartII §1.1 (a), (b), (c) | yes, package head | yes | fitted polynomial, theorem for `G`, (FP); bodies of the restated definitions read there |
| 2.2 | AbelianDualityAndLifting §2.3 | yes, board main design | yes | the clauses of (Isog), proved or cited there |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1 (a), 1.2 (e), 3.5 (e) | yes, board main design | yes | (iv) of 1.1 (a); (UV); (Mod) with `p` a nonzerodivisor |
| 2.2 | CrystalsAndSyntomicWindows §§1.1 (c), (e), (f), 2.3 (b) | headings re-found on board main design | yes | unchanged citations, as both passes' tables |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §§3.4 (e), (g) | heading re-found on board main design | yes | unchanged citations, as both passes' tables |
| R07.1.45 (added) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1; SchemeAndStackFoundations §0.29 | yes, main | yes | unchanged; only the word "Hopf" changed |

## Checks

- Elaboration: `lake env lean packages/CrystalsAndSyntomicWindowsPartV/Suggested.lean` from the content
  checkout: four warnings "declaration uses `sorry`" (lines 95, 111, 139, 206), no error, about 10 s.
- `#check @name` for all seven declarations in one scratch copy: the three old theorems print exactly the
  types of the worker's `signatures.md`; `pointOver`, `transportHom` and `IsFittedToCounts` carry only their
  own binders; `charpoly_eq_scaleRoots_of_degree_dvd_det` has every hypothesis as its own binder (no
  `variable` block) and matches the README paragraph "Without the inputs".
- `#min_imports`: the header was normalised as it printed (three modules it found re-exported were dropped).
- Dependency check: `depcheck: 157 roadmaps, 1032 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line); the
  same command on the README before this round, run back to back, gives the same totals (the reviews' 160/1041
  came from another board checkout).
- Section check: `sections: 0 finding(s) against f9538e99ca08 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
  UNSECTIONED (a roadmap new to main) block)`.
- The full gate on a scratch clone of the content checkout with this folder: every count `0`, `OK`. The
  worker's `package_problems` and `readme_gaps` on the package: `[]`.
- `roadmaps resolve`: six leads, the five board-only family suppliers and the two additions' ids, as before.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Owned elsewhere: AbelianDualityAndLiftingPartII, models and their existence (§5(e)) | Conventions, (Mod) | reworded: the hypothesis "`p` regular in `R`" of the filed Notation restored to the gloss (1a/F01) |
| §2 (b) and the recovery lemma | §2.2 (b), (f), §0.4 | same; (f) gains its form without the inputs and a Lean statement (beyond the filed text) |
| §1, addition (1), its parenthesis on AbelianSchemesAndArithmeticModuliPartII §F2.3 | §0.4, comparison sentence | reworded (1b/C01) |
| Why it matters (end goal and the two consumers) | Summary, Downstream consumers | same end goal; the consumers called planned roadmaps (1a/C01) |

## Beyond the filed text

The form of §2.2 (f) without (FP), (Det) and (Isog), with its Lean statement and the three restated
definitions; its new needs (NeronModelsAndHeightsPartII §1.6, AbelianSchemesAndArithmeticModuli §§A4.1, A6.1,
A6.10, A6.11).

## Doubts about the filed text

None.

## For the maintainer

- §2.2 now needs NeronModelsAndHeightsPartII §1.6 (in the Dependencies paragraph, like every family id) and
  AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.10 and A6.11 (on the Needs line; on main). No supplier
  order changes: both roadmaps were suppliers already.
- `Suggested.lean` restates three definitions of NeronModelsAndHeightsPartII's `Suggested.lean`
  (`IsFittedToCounts`, `pointOver`, `transportHom`) with their bodies, under this roadmap's namespace; if that
  package changes them, these should follow.
- No name that other roadmaps cite changed; the additions keep their ids (A6.44, R07.1.45).
- Ownership against the open pull requests: the restated definitions were compared with the
  NeronModelsAndHeightsPartII package head only; no other open head was searched for them.
