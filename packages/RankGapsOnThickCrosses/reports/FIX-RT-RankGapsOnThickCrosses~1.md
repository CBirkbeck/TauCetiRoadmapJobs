# FIX-RT-RankGapsOnThickCrosses~1

Repair of red-team round 1, passes a and b. There are four findings (1a/F01 P1; 1a/F02, 1b/F01 and
1b/F02 P2), plus the small corrections and notes of both passes. The two reviews call their
findings R01/R02 in their tables and F01/F02 in their lists; these are the same findings.

Files changed:
- `packages/RankGapsOnThickCrosses/README.md`;
- the units `additions/etale-godement-cochains.md` and `additions/ample-line-bundle-regularity.md`.

Unchanged: `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json`
and the Lean file under `additions/`.

## RT-RankGapsOnThickCrosses~1a/F01 (P1) — applied

Verified. A section of a twisted line `A` is an `s` with `d₁(s) = A·d₀(s)`. For
`A = d₁(e)/d₀(e)` this reads `d₁(s/e) = d₀(s/e)`, and `s/e` is a family of germs of `M^∨`, so the
old `L_M` presented `M^∨`. Test on `ℙ¹`, `M = O(1)`, `m₀ = X`, `m₁ = Y`, `t = Y/X`:
- `d₀(e)/d₁(e) = 1/t` gives `s₁ = s₀/t`, solved by `s₀ = a + bt`, so `h⁰ = 2`;
- the old ratio `t` gives `s₁ = t·s₀`, solved only by 0, which is `h⁰(O(−1)) = 0`.

Old → new:
- §2.2: `L_M = d₁(e)/d₀(e)` → `d₀(e)/d₁(e)`.
- §2.2 Check: a change of frame now changes `L_M` by `(∂u)^{−1}`. The class `[L_M] = [M]` is pinned
  by the torsor of local solutions `m/e`.
- §2.3 Check: "`s/e` … `V(L_M) = M`" → "`s·e` … `V(L_M) = M` by `s ↦ s·e`", with the Čech
  witness `m_i/m_j`.

Pattern:
- §2.3's route `d₁(e)·d₀(e)^{−1}`, with `e` a matrix over `C⁰`, has sections `e·O^I`. That is true,
  so it is unchanged.
- §2.7's class-sign Check now says that `V(L_{O(1)}) = O(1)`. Recomputed: `S·T^{−1}` is an `n`-th
  root of `O(1)`, and `[g] = [(∂S)^{−1}] = −δ[O(1)] = −1 mod n`, which agrees with (i).
- Convention (ii), §2.4 (`H^t` is the class of `L_{H^t}`) and the uses of `H^t` in Layers 6–7 are
  now consistent and unchanged.
- No unit under `additions/` uses the formula.

## RT-RankGapsOnThickCrosses~1a/F02 (P2) — applied differently

Verified. SchemeAndStackFoundations §0.9 on main (`finite_presentation_limits`) descends schemes,
morphisms and eight properties of morphisms. It says nothing on invertible sheaves or their
sections.

The reviewer offered two repairs: a total-space reduction to §0.9, or a new clause in a unit of this
package. I used neither. JacobianChallengePartII §0.0 ("Finite-stage descent of line bundles", on
main and earlier in the merge order) already states what is missing:
- every invertible sheaf on a cofiltered limit of qcqs schemes with affine transition maps descends;
- morphisms between such sheaves descend;
- finitely many equalities between them hold at a finite stage.

Supplier additions rule 1 says to cite an existing statement and add nothing.

Old → new:
- The route of §1.4(ii): "data … descend … (SchemeAndStackFoundations §0.9)" → `X`, `D`,
  smoothness and `σ` by §0.9. The line bundles, `x`, `y`, `w`, the marks over `U_z` and the
  split-condition equalities descend by JacobianChallengePartII §0.0.
- Added JacobianChallengePartII §0.0 to the *Needs:* of §1.4, the Layer 1 Dependencies, the scope
  list and a new contract subsection `### From TauCetiRoadmap.JacobianChallengePartII`.

## RT-RankGapsOnThickCrosses~1b/F01 (P2) — applied

Verified. §1.4(ii) starts from a panel. A smooth surface with a smooth ample curve need not be one:
on `ℙ²` a line has `[y : w]` of degree `1 < 2` (the §1.2 Check).

Old → new (Layer 1, Examples): "A smooth projective surface over `𝔽̄_p` with a smooth ample
curve, by §1.4(ii)." → "A panel over `𝔽̄_p` whose `X` and `D` are smooth carries boards of scale
`p^n` for every positive multiple `n` of some `n₀`. The panel is a hypothesis; on `ℙ²` a line
gives none (§1.2)."

## RT-RankGapsOnThickCrosses~1b/F02 (P2) — applied

Verified against the filed §2(h)(ii): "transports L to some level L′", existence only. The extra
clause is true. (L2) with `n = N` applies to:
- the target charge 1, giving `g′` with `g′^N = 1`;
- the curvature clause, giving `c′`.

Uniqueness along the map `D → D` induced by `T` gives `g′|_D = c′|_D = 1`. That map is
`D ⊆ D_r → D`, which is integral, universally injective and surjective.

Old → new (§2.8(ii)): "… to some level `L′` with the same `N`" → "… to some level `L′`; moreover
`L′` can be taken with the same `N`, since the route below lifts roots of order `N`". The route (ii)
now writes these lifts out. No section uses the same `N`: §§3.3(iv) and 4.2 use transport only.
This answers 1b's question for the author.

## RT-RankGapsOnThickCrosses~1a/N02, RT-RankGapsOnThickCrosses~1b/N01 (format notes) — disputed

The notes ask that the *Needs:* lines cite the added supplier sections by id, for example
`SchemeAndStackFoundations §2.27`. That would break the worker's section gate. The gate resolves
*Needs:* ids against the suppliers on main, and §§0.32–0.34, 2.26–2.29 of SchemeAndStackFoundations,
§§1.8–1.10 of AlgebraicModuliForArithmeticGeometry and §2.30 of
HeightsRationalPointsAndObstructions are not there until the port applies the units.

Evidence:
- `roadmaps resolve` on this README lists §§2.26–2.29 and 2.30 as "found nowhere";
- FIX-PKG-RankGapsOnThickCrosses~2 measured 32 UNRESOLVED lines with the id form, and 0 with the
  layer-and-subject form.

The Dependencies paragraphs, the contracts and the table "Where the inputs of each section are
stated" give the ids. No edit.

## Small corrections applied

- **1a C01, 1b C01.** The section-numbers paragraph read "§6(b)(ii) is §6.2(ii)". It now says that
  §6(b)(i) is §6.2(i) and (ii), so the supply §6(b)(ii) is §6.2(iii), and that §3(c)(iv) is §3.3(iv)
  and (v). Checked against the filed §§3(c) and 6(b).
- **1a C02.** In §2.7(iii), "(LIE08 Lemma 3.1.1.12)" becomes "(the proof of LIE08 Lemma 3.1.1.12)".
  The cocycle sentence is in the proof (LIE08 lines 340–342); the lemma at line 333 states the
  equivalence.
- **1a C03.** In the unit SchemeAndStackFoundations §2.27, the acyclicity route no longer forms
  `∐_p Spec Ω_p`. The new route:
  - `G^n(F) = ∏_p p_*A_p`, and `p_*` is exact (sections over `U` are products over the lifts);
  - `p_*` preserves injectives, having an exact left adjoint;
  - a product of the direct images of injective resolutions is an injective resolution whose
    sections are exact.

  §2.2 (Leray) left the unit's *Needs:*.
- **1a C04, 1b C02.**
  - §6.3's route gains a bullet: a shadow is bounded by `C` by §3.1(vii) along `ι_{qA}` with
    `q = 1`, where `C′` depends on `A` only and `C` is chosen after `A`.
  - §3.1 was added to §6.3's *Needs:* and to the Layer 6 Dependencies. There is no cycle, since
    §6.2 already needs §3.1.
  - The contracts of AlgebraicModuliForArithmeticGeometry §1.8 and SchemeAndStackFoundations §2.28
    now say they are named in API remarks of §1.2.
- **1b C03.** §2.5's route now opens with "constant rank makes `f` finite locally free". The cited
  pinned Mathlib declarations, each checked with `#check`, are:
  - `AlgebraicGeometry.Scheme.Hom.finrank_of_isPullback`;
  - `AlgebraicGeometry.Scheme.Hom.finrank_SpecMap_algebraMap`;
  - `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`;
  - `Module.Flat.projective_of_finitePresentation`.

  They were added to §2.5's *Needs:* and to "From Mathlib". Every other use of a finite flat map of
  constant rank (§§1.3, 3.1(iii), 3.2, 3.3) goes through §2.5.
- **1b C04.** The §6.4 Check is relabelled "The route's common choice of sections needs an infinite
  field", on "the curve `ℙ¹_{𝔽₂}`, not a panel".
- **1b C05.** The §2.7 class-sign Check is now over an algebraically closed field with `n > 1`, as
  in the Check of AlgebraicModuliForArithmeticGeometry §4.20.
- **1b N02.** Rule (f) of the unit 1.8 now opens "For `(X, L)` polarised".
- **1a N01, 1b C06.** No edit is possible here: #4629 adds its own SchemeAndStackFoundations
  §§0.32–0.34. The second to merge renumbers its additions and their citations.

## Checks run

- `lake env lean packages/RankGapsOnThickCrosses/Suggested.lean`, run from the content checkout:
  exit 0, no output.
  - The file is unchanged and declares nothing, so the `#check @name` comparison has nothing to
    compare.
  - The worker's signature extraction error ("Unknown identifier `sheaf`" at line 37) is not from
    this 35-line file.
  - The Lean file of the unit 1.8 is unchanged.
- A scratch `#check` of the four Mathlib names above elaborated with the statements used.
- Dependency check: `depcheck: 66 roadmaps, 237 edges, 0 problem(s)`. There is no UPWARD, CYCLE or
  `moved:` line.
- Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS
  and UNSECTIONED (a roadmap new to main) block)`.
- `roadmaps resolve`: the same five leads as before the round, all units of this package:
  SchemeAndStackFoundations §§2.26–2.29 and HeightsRationalPointsAndObstructions §2.30.
  JacobianChallengePartII §0.0 resolves on main, and no open pull request changes it
  (`roadmaps grep`).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | JacobianChallengePartII §0.0 | main, line 37 | yes: invertible sheaves, morphisms (sections and marks as maps from `O`) and finitely many equalities descend along a cofiltered limit of qcqs schemes with affine transitions | applied to the models of `X`, `U_z`, `Spec k` over the finite subfields of `k` |
| 1.4 | SchemeAndStackFoundations §0.9 | main, line 767 | yes, now for schemes, the morphisms `σ` and smoothness only | |
| 6.3 | 3.1 (own) | this README | yes: (vii) with `q = 1` | |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.2 `L_M = d₀(e)/d₁(e)` | `ℙ¹`, `O(1)`, frame `X`, `Y`, `t = Y/X` | `L = 1/t`; `s₁ = s₀/t` gives `s₀ = a + bt`, `h⁰ = 2`; old `L = t` gives `h⁰ = 0 = h⁰(O(−1))` | the new formula presents `M` | F01 |
| §2.2 frame change | `e ↦ ue` | `d₀(ue)/d₁(ue) = (d₀u/d₁u)·L_M = (∂u)^{−1}·L_M` | class unchanged | Check |
| §2.2 class of `L_M` | solutions of `∂v = L_M` | `d₁(v·e) = d₀(v·e)` gives `v = m/e`, a torsor isomorphic to `M^×`; for the old ratio `v = n·e` with `n` a generator of `M^∨` | `[L_M] = [M]`; old `[M^∨]` | Check |
| §2.7 class sign | `ℙ¹_k̄`, `n = 3` | root gerbe `1`; band inverted `−1 = 2`; `[g] = −δ[O(1)] = 2 mod 3`; at `n = 2` both are `1` | consistent | C05 |
| §2.8(ii), same `N` | `N = 1`; general `N` | `(1, 1, 1) ↦ (1, 1, 1)`; `T^*(g′^q/Q^*g′) = g^q/(Q∘T)^*g′ = g^q/Q^*g` | true | F02 |
| §1.4(ii) descent | conic panel over `𝔽̄₃` | marked points `u⁸ = 1` lie in `𝔽₉`, since `9 − 1 = 8`; coefficients over `𝔽₃`; so `n₀ = 2` works | descends | F02 (1a) |
| Layer 1 Example | `ℙ²` with a line; with a conic | `d = 1·1 = 1 < 2`, no panel; `d = 2·2 = 4` | bullet true | F01 (1b) |
| §2.5 constant rank | `R = ∏_ℕ 𝔽₂`, `S = R/⊕𝔽₂` (flat, finite) | rank 1 at the non-principal primes, 0 at the principal ones: not constant, and `S` is not finitely presented | the hypothesis is used | C03 |
| §6.3 shadow bound | `C′ = C′(D_{qA}, H)` | `b + C′(A) ≤ C` for `C` large after `A` | the quantifier order allows it | C04 |
| §6.4 Check | `ℙ¹_{𝔽₂}` | `X` vanishes at `(0:1)`, `Y` at `(1:0)`, `X + Y` at `(1:1)` | true, labelled as not a panel | C04 (1b) |
| 2.27 acyclicity | `X = Spec k`, `k` algebraically closed, `P = {id}` | `G(F)(U) = ∏_{lifts} F`; `Γ` of an injective resolution is exact | `H^q = 0`, `q > 0` | C03 (1a) |
| section numbers | filed §6(b), §3(c) | (b)(i) holds two statements, (b)(ii) the supply; (c)(iv) holds four clauses | §6.2(iii); §3.3(iv)–(v) | C01 |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1(d) Frobenius tilts and boards | §1.4 | same statement; the route of (ii) now cites JacobianChallengePartII §0.0 beside SchemeAndStackFoundations §0.9 (1a/F02) |
| §2(b) twisted lines | §2.2 | same: the filed text says only "a line bundle gives a twisted line of curvature 1 (frames at all geometric points)"; the README's formula for it was corrected (1a/F01) |
| §2(c) twisted bundles | §2.3 | same statement; a Check corrected (1a/F01) |
| §2(e) push | §2.5 | same statement; a route sentence added (1b C03) |
| §2(g) bridge | §2.7 | same statement; a locator and the class-sign Check corrected (1a C02, 1b C05) |
| §2(h)(ii) transport of levels | §2.8(ii) | same: the filed form "to some level L′" is restored, and "the same N" is kept as an added clause beside it (1b/F02) |
| §6(c) shadows and vacuum | §6.3 | same statement; a route bullet and a need added (1a C04) |
| §6(d) correction | §6.4 | same statement; a Check relabelled (1b C04) |

## Beyond the filed text

- The citation of JacobianChallengePartII §0.0 in §1.4(ii) and its contract.
- The finite locally free argument in §2.5, with four Mathlib names.
- The Čech witness and the torsor witness in the Checks of §§2.2–2.3.
- The explicit lifts in the route of §2.8(ii).
- The shadow-bound bullet of §6.3.

## Doubts about the filed text

None.

## For the maintainer

- No Lean name changed. No section id changed. The additions keep their ids and slugs.
- The new supplier edge is JacobianChallengePartII, which is on main and earlier in the merge order.
- The `design/README.md` of this package still shows the old `L_M` formula. That file is a design
  record and outside what this round may edit.
- 1a's question for the author (whether SchemeAndStackFoundations §2.15's carrier is Mathlib's
  `continuousCohomology` of `UnitsCoeff K`) is left as asked. No statement was changed for it.
- No untrusted text asked for any action.
