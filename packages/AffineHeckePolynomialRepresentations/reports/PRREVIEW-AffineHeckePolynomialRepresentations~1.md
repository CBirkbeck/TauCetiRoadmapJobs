# Review of AffineHeckePolynomialRepresentations (pull request #4804 at cc854d4)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: `Suggested.lean` states only that the Demazure–Lusztig operator preserves polynomials and satisfies the quadratic relation, and both statements hold equally for the operator of the opposite Bernstein convention, while the braid relation and the cross relation `T_i X_i T_i = t X_(i+1)`, which are statable at the pins, are absent. The mathematics of the README was recomputed and is consistent with itself and with its two suppliers (the operator values, the cross relation, the choice `X_i = θ_(-e_i)`, the intertwiner square, the regular locus). There are five small corrections and four format notes, none blocking. The one cited book could not be read legally, so its locators are unverified; that and the drafting credit are left to the human reviewers.

## R01 (P2) — The Lean file's two operator theorems cannot tell the README's convention from the opposite one, and the statable relations that can are absent

The roadmap exists to fix a normalization: section 1.1 chooses `X_i = θ_(-e_i)` so that `T_i X_i T_i = t X_(i+1)`, and section 1.3 asks for "the Hecke and cross relations". `Suggested.lean` states only `demazure_preserves` and `demazure_quadratic` (lines 38–48). Replace the coefficient `(tX_i − X_(i+1))/(X_i − X_(i+1))` by `(tX_(i+1) − X_i)/(X_(i+1) − X_i)`: this is the conjugate of the operator by `s_i`, so it also preserves polynomials and satisfies `T² = (t−1)T + t`, but it sends `X_i` to `tX_(i+1) + (t−1)X_i` where the README's Examples require `X_(i+1)`. An implementer who proved every statement of the file for the wrong operator would pass the acceptance test. The module docstring also names no headline as not statable, so a reader cannot tell which of faithfulness, the centre, the principal series and the intertwiner identities were left out on purpose.

Both missing relations are statable with the file's own definitions; these two elaborate at the pins after the existing declarations:

```lean
theorem demazure_cross (t : k) (i : Fin n) (f g h : Poly k n)
    (hg : algebraMap (Poly k n) (Rat k n) g = demazure t i f)
    (hh : algebraMap (Poly k n) (Rat k n) h =
      demazure t i (MvPolynomial.X i.castSucc * g)) :
    h = MvPolynomial.C t * MvPolynomial.X i.succ * f := by sorry

theorem demazure_braid (t : k) (i j : Fin n) (hij : i.val + 1 = j.val)
    (f a b c a' b' c' : Poly k n)
    (ha : algebraMap (Poly k n) (Rat k n) a = demazure t i f)
    (hb : algebraMap (Poly k n) (Rat k n) b = demazure t j a)
    (hc : algebraMap (Poly k n) (Rat k n) c = demazure t i b)
    (ha' : algebraMap (Poly k n) (Rat k n) a' = demazure t j f)
    (hb' : algebraMap (Poly k n) (Rat k n) b' = demazure t i a')
    (hc' : algebraMap (Poly k n) (Rat k n) c' = demazure t j b') : c = c' := by sorry
```

The first fails for the opposite convention already at `f = 1` (it would give `t(tX_(i+1) + (t−1)X_i)` instead of `tX_(i+1)`). The smallest change: add the cross relation and the braid relation (in this or a tidier form), and say in the module docstring which headlines are not statable and what each lacks: the centre, the principal series and the localized intertwiners need the affine algebra of SmoothRepresentationsOfLocalGroups SR.1.5, which the pinned Tau Ceti does not have, and the Laurent form of 1.3 if it is left to the README.

## C01 — `rescale_quadratic` is algebra on a hypothesis about a free element, not a statement about the finite Hecke algebra

The theorem (lines 51–56) takes an arbitrary `U` in an arbitrary `k`-algebra with `U² = (v − v⁻¹)U + 1` and concludes the rescaled relation; it mentions neither the roadmap's objects nor the supplier's. The comparison it stands for is statable on the carrier: the pinned `TauCeti.TypeAHeckeAlgebra.T` satisfies exactly this hypothesis by `TauCeti.TypeAHeckeAlgebra.T_mul_self` (in `TauCeti/Algebra/TypeAHeckeAlgebra/Finite.lean`). Would you either state it for `algebraMap _ _ (v : R) * TauCeti.TypeAHeckeAlgebra.T v i`, or mark it as a sanity check of the convention `T_i = vU_i`, or keep it in the README only, where Conventions already states it?

## C02 — `GeneratorData` is used by no statement

Section 1.2 says the Lean file "records the input relations", but no theorem of the file takes or produces a `GeneratorData`, so as part of an acceptance test it asks for nothing, and the README never names it. Either use it (for instance: the operators of 1.3 together with multiplication by the variables satisfy these relations, which would also carry the cross relation of R01), or describe the relations in 1.2 only.

## C03 — The coefficient ring of 1.3 is not introduced, and the downstream roadmap needs a ring other than K

Section 1.3 begins "On R[X_1^{±1},…,X_N^{±1}] define", but Conventions fix `K = Q(v)` and mention "a commutative ring with v a unit" only for the presentation and PBW; the Lean file takes any field and any `t`. DoubleAffineHeckeAlgebras §1.2 uses the action over `Q(q,v)`. Say in 1.3 which `R` and `t` the operator and its relations are stated for (any commutative ring and any `t` works for the relations, since the divided difference is defined over any ring), and that faithfulness is the only clause restricted to the generic field.

## C04 — Two sentences of the closing sections point at things that are not there

"checked against the textbooks and papers listed below" (Authorship and sources, line 145): nothing follows it, and the References above list one book. "Elaboration is checked on OD only, with the exact receipt recorded in the PR description" (line 139): the description says that job's outcome is unknown and that the elaboration evidence is the hosted build. Point the first at the References and correct or drop the second.

## C05 — The description speaks of four folders and of sources this folder does not cite

The pull request changes only this folder, but its description says "The official topic checker accepts all four folders" and lists Macdonald's symmetric-functions book, Stanley 1989, Serre and Ram–Yip as inspected; none is cited here. A sentence saying that the description is shared by a family of four pull requests, and that this one cites only Macdonald 2003, would remove the doubt about what was checked for this folder.

## N01 — TeX-style sub- and superscripts stand outside code spans in eleven places

For example `U_i²=(v-v^{-1})U_i+1` (line 13), `R[X_1^{±1},…,X_N^{±1}]` (lines 54, 82), `A_N⊗_{K[Z^N]}K_ξ` (line 93), `t^{-1}` (line 98). Put them in code spans or write them in Unicode.

## N02 — The README narrates its own preparation

The section "Supplier baseline and native statements" (commit hashes, where elaboration ran, the pull request's description) and, in References, the remark on the owner's PDF and its file name describe how the text was produced, not the mathematics; a reader a year on has no use for them. The pins are facts the repository already records.

## N03 — Lean form

`GeneratorData`, `Poly`, `Rat`, `x` and `demazure` have no docstring; the local `Rat` reuses the name of ℚ inside the namespace (a name such as `RatFn` avoids the clash); the module docstring does not say that README.md is the roadmap and this file states its headline theorems.

## N04 — No Lean name appears in the README, and one supplier is cited without a name

The README names none of `demazure`, `demazure_preserves`, `demazure_quadratic`, so a prose statement cannot be matched to its formal one. In the *Needs* line of 2.1, "Mathlib/SymmetricFunctions fundamental theorem" could name Mathlib's `MvPolynomial.esymmAlgEquiv`; the passage to `K[e_1,…,e_(N-1),e_N^{±1}]` is then this roadmap's own localization at `e_N`.

## Questions for the author

- Section 1.3 cites Macdonald §4.3 for the action and for faithfulness. Is the representation proved faithful there the one of the Hecke algebra of the affine Weyl group (with its affine generator) on the group algebra of the lattice, so that the faithfulness of the module used here (finite `T_i` and multiplication by `X^λ`) is this roadmap's own adaptation? If so, 1.3 would say so, as 2.2 already does for the rank-one calculation. The book could not be read legally, so this is not verified.
- Section 1.1 says the supplier's generic algebra "does not require choosing a local field". SR.1.5 describes that algebra as a quotient of a free algebra whose relations use the extended affine Weyl group, and gives the Bernstein embedding "the translation subgroup of the pinned Iwahori–Weyl group" over a local field F. Is the adapter of 1.1 meant to start from the abstract group `Z^N ⋊ S_N`, or from the Iwahori–Weyl group of `GL_N(F)` for a chosen F? The supplier's text alone does not settle it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `T_i = vU_i` | `U² = (v−v⁻¹)U + 1` | `T² = v²U² = (v³−v)U + v² = (t−1)T + t` | holds; pinned relation is `(q − q⁻¹) • T + 1` | none |
| 1.1 choice `X_i = θ_(-e_i)` | SR.1.5 relation at `λ = e_i`, `α^∨ = e_i − e_(i+1)` | right side `(q−1)θ_(e_i)`; so `Tθ_(e_(i+1))T = qθ_(e_i)`; inverting: `TX_iT = tX_(i+1)` | holds; `θ_(e_i)` gives the opposite | none |
| 1.2 relations (`GeneratorData`) | cross relation applied to 1 and to `X_i`, N = 2 | on 1: `t·T(X_1) = tX_2`; on `X_1`: `T(X_1X_2) = tX_1X_2 = tX_2·X_1` | consistent with 1.3 | C02 |
| 1.3 operator, Examples | `f = 1, X_i, X_(i+1)` | `t`; `tX_i − (tX_i − X_(i+1)) = X_(i+1)`; `tX_i + (t−1)X_(i+1)` | all three Examples hold | none |
| 1.3 quadratic relation | `f = X_i`; symmetric `f` | `T²X_i = tX_i + (t−1)X_(i+1) = (t−1)TX_i + tX_i`; symmetric: eigenvalue `t` | holds | none |
| 1.3 at `t = 1` | general `f` | `f + (s_i f − f) = s_i f` | permutation action | none |
| 1.3 faithfulness | leading term of `T_w` | `T_i = c·s_i + (t−c)`, `c = (tr−1)/(r−1) ≠ 0`; `T_w = (∏c)·w +` lower | independent over `K(X)`; true | question 1 |
| Opposite convention against the Lean file | coefficient `(tX_(i+1)−X_i)/(X_(i+1)−X_i)` | preserves polynomials, quadratic holds, `T(X_i) = tX_(i+1) + (t−1)X_i` | Lean file does not exclude it | R01 |
| 2.1 centre | symmetric `g` | `T_i(gf) = g·T_i f` since `s_i g = g`; supplier's centre over `ℂ[v,v⁻¹]`, then `ℂ(v)`, then `Q(v) ⊂ ℂ(v)` | holds; descent wording fits the supplier's ring | N04 |
| 2.2 `Φ_i f = (s_i f)Φ_i` | from `T_i f = (s_i f)T_i + (t−1)(f − s_i f)/(1−r)` | `Φ_i = c·s_i` in the polynomial model, `t − c = (t−1)/(1−r)` | holds | none |
| 2.2 `Φ_i²` | `c·s_i(c)`, `s_i(c) = (t−r)/(1−r)` | `(tr−1)(r−t)/(r−1)²` | equals the README's formula | none |
| 2.2 regular locus | `r = 1, t, t⁻¹` | pole at 1; zeros of `Φ²` exactly at `t, t⁻¹` | sufficient condition is true; `N!` distinct weights | none |
| `demazure_preserves`, `demazure_quadratic` | `n = 0`; `t = 0`; characteristic 2; one-tactic probe | `Fin 0` empty; `X_i − X_(i+1) ≠ 0` in the fraction field; `simp` leaves goals | true, not padding | none |
| `rescale_quadratic` | computed above; `simp` probe | true; `simp` leaves goals; free variables only | not a headline | C01 |

- Source locators checked against the text: 0 of 3 (Macdonald 2003 not readable); supplier statements read in place of sources: SR.1.5 (three targets), TypeAHeckeAlgebras Conventions and §1.1.
- Library declarations opened at the pin: `TauCeti.TypeAHeckeAlgebra`, `TauCeti.TypeAHeckeAlgebra.Rel`, `TauCeti.TypeAHeckeAlgebra.T_mul_self`, `TauCeti.TypeAHeckeAlgebra.T_braid` (`TauCeti/Algebra/TypeAHeckeAlgebra/Finite.lean`); `MvPolynomial.esymmAlgEquiv` (`Mathlib/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`). No affine Hecke carrier in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved: 5 of 5 on main (SR.1.5 `iwahori-matsumoto`, `bernstein-presentation`, `iwahori-hecke-centre`; TypeAHeckeAlgebras §1.1; SymmetricFunctions exists); DoubleAffineHeckeAlgebras at its open head consumes §§1.1–1.3 as the README says.
- Dependency check: `depcheck: 50 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; no `set_option`, no sorried data. `#check @name` types compared with the README: no section binder lost; Lean is polynomial where the README is Laurent, as the README says.
- Automatic checks: one failed (TeX-style syntax outside code spans, real, N01).
- Downstream use: the affine algebra with its Laurent action, as DoubleAffineHeckeAlgebras §§1.1–1.2 consumes it, 5 clauses: coefficient ring → Conventions, but see C03; algebra `A_N` → SR.1.5 with the adapter of 1.1; generators and relations → 1.2; Laurent action → 1.3; faithfulness → 1.3. In Lean: only the polynomial action and its quadratic relation (R01).
- Downstream use: irreducibility of the principal series on the regular locus, 4 clauses: character `ξ` and the induced module → 2.2; dimension `N!` and weights → 2.2; hypothesis `ξ_i/ξ_j ∉ {1,t,t⁻¹}` → 2.2; intertwiners → 2.2. Not statable at the pins (no affine algebra); the docstring does not say so (R01).

Overlap check: read DoubleAffineHeckeAlgebras, FiniteGelfandPairsAndZonalPolynomials, MacdonaldPolynomials; nothing shared. The generic affine algebra, Bernstein presentation and centre are owned by SmoothRepresentationsOfLocalGroups SR.1.5 on main and the finite Hecke algebra by TypeAHeckeAlgebras §1.1 on main, both cited and not restated; the Laurent action, intertwiners and principal series have no other owner on main or at the open heads searched.

Source independence: 0 passages compared with 1 source (Macdonald 2003 could not be read, nor its table of contents); largest share Macdonald 2003, 3 of 3 source locators; contents not compared. The two layers are organised by supplier, adapter, action, centre and principal series, and the README itself says the last two are not taken from the book.

Research link: The polynomial representation and intertwiners are the affine-Hecke input to Cherednik's double affine Hecke algebras and Macdonald polynomials (Macdonald 2003, Chapter 4) and rest on the Bernstein presentation (Lusztig 1989, through SmoothRepresentationsOfLocalGroups SR.1.5); DoubleAffineHeckeAlgebras consumes §§1.1–1.3. Rests on the README.

## Not verifiable

- Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials* (2003), §§3.1–3.3, 4.1–4.3, pp. 37–44, 55–68, cited in 1.2, 1.3 and 2.2: the sources service found no legal copy (the publisher's page is paywalled); the section numbers, pages and what §4.3 proves are unverified.
- Whether SR.1.5's generic algebra is defined without a local field (question 2): the supplier is prose only at the pins.

## Source issues

- none

## For the human reviewers

- Not tested: Macdonald 2003, the only cited source (3 of 3 locators), could not be read; the wording and arrangement checks were not made against it.
- Scope: README lines 143–148 credit the campaign's drafting to "sol 6.1" with AI-assisted follow-up; the subject (affine Hecke algebras, Macdonald 2003, Lusztig 1989) is published, refereed mathematics.
