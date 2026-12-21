# PKG-TwistedBundlesAndHermitianPencils

Package of the accepted design (6 layers, 18 targets of the plan, one plan gap), written out as
`packages/TwistedBundlesAndHermitianPencils/README.md` (Layers 0–5, 19 sections: the 18 targets and
the gap's own section 0.2), `Suggested.lean` (one theorem, one `sorry`), `metadata.toml`
(`topic = "math.AG"`, `core = true`), `sources.toml` (3 sources, all certified; two locators
extended) and `additions.json` (one own-section record, no unit under `additions/`).
`design/plan.json` is unchanged.

## Headline theorems

| headline | section | status |
|---|---|---|
| For every scheme X and prime ℓ invertible on X, 0 → lim Pic(X)/ℓⁿ → H²(X, ℤ_ℓ(1)) → T_ℓ H²(X, 𝔾_m) → 0 is exact | 1.2(a) | not statable at the pins: no Kummer Chern class c₁ on the small étale site (no identification of `TauCeti.AlgebraicGeometry.LineBundleClass X` with H¹(X_ét, 𝔾_m), and Tau Ceti's Kummer short exactness `AlgebraicGeometry.Scheme.kummerSequence_shortExact` is on the big étale site only) |
| If H²(X, ℤ_ℓ(1)) is finitely generated, ker κ is the ℤ_ℓ-span of Chern classes, saturated, and T_ℓ H²(X, 𝔾_m) is free of rank dim H² − dim N | 1.3 | not statable: same lack of c₁ |
| On X proper over an algebraically closed k, a fixed power of every numerically trivial line bundle is an n-th power for every n invertible in k | 0.1 | stated: `TauCetiRoadmap.TwistedBundlesAndHermitianPencils.exists_pow_eq_pow_of_numericallyTrivial` |
| Curve detection: Num(X) ⊗ ℚ_ℓ ≅ N(X), and a class of N(X) vanishing on every curve is zero | 2.2 | not statable: c₁; and the pullback of H²(−, μ_n) along h : C → X lacks the comparison h⁻¹μ_(n,X) → μ_(n,C) (Tau Ceti's `CategoryTheory.Sheaf.H.pullback` along `AlgebraicGeometry.Scheme.Hom.smallEtalePullback` reaches H²(C, h⁻¹μ_n) only), and the trace of a curve |
| Eigen-lift on surfaces: W(X) ≅ V_ℓ H²(X, 𝔾_m), lifts of eigenvectors are eigenvectors | 2.4 | not statable: c₁, the comparison f⁻¹𝔾_(m,X) → 𝔾_(m,Y) behind f^* on H²(−, 𝔾_m), and the trace pairing |
| The bound for the Frobenius germs on (X, Z) implies that the surface X is strong at ℓ | 5.1 | not statable: the strong property needs f^* on T_ℓ H²(−, 𝔾_m) (comparison f⁻¹𝔾_(m,X) → 𝔾_(m,Y)), the bound needs the pullback of H²(X, j_!j^*A) along maps of pairs |
| Strong at ℓ implies Tate for divisors over a finite field; Excl(p) gives it in dimension at most two | 5.3, 5.2 | not statable: the cycle class (c₁) and the Galois action on H²(X, μ_(ℓⁿ)); Tau Ceti's `TauCeti.smallEtaleGaloisAction` acts on the cohomology of pr⁻¹F, and the pins lack the comparison of pr⁻¹μ_(ℓⁿ) with μ_(ℓⁿ) |

No definition is added: Pic(X) is Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass` and
numerical triviality its `TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial`. 0.2 is an
input of 0.1, not a headline, and stays in the README. The module docstring of `Suggested.lean`
names each headline that is not statable, with what it lacks; README Conventions (vi) says the same.

## Corrections and changes against the accepted design

1. **0.1 restated for every invertible n.** The design proved L^(⊗m) ∈ ℓⁿ·Pic(X) for one prime
   ℓ ≠ char k. The same route gives L^(⊗m) ∈ n·Pic(X) for every n ≥ 1 invertible in k, with m
   independent of n and ℓ; that is the statement now, with the ℓ-adic consequences for every
   ℓ ≠ char k. It is also the Lean statement. The route's finiteness step is made precise: the design
   wrote "Pic^τ_(X/k)/G⁰ is finite" and "m·L ∈ G⁰(k)"; it now says that Pic^τ_(X/k) is a union of
   finitely many cosets of G⁰, each with a k-point, so Pic^τ_(X/k)(k)/G⁰(k) is finite of order m and
   L^(⊗m) ∈ G⁰(k). Checks: "for every n" became "for every n ≥ 1"; the Enriques Check now says m = 1
   fails for n = 2. New Check: O(1, −1) on ℙ¹ × ℙ¹ has degree 0 on the diagonal but is not
   numerically trivial, and no m serves every n for it (O(m, −m) is an n-th power only when n
   divides m).
2. **The plan gap is this roadmap's §0.2** (next section), with a route that needs less than the
   design's: the design's unit closed the image of [n] by the quotient by its kernel
   (GroupSchemesOverABase §4.1) and the closed-immersion theorem for monomorphisms (§4.5); §0.2 uses
   that the image is open, and Tau Ceti's `TauCeti.GroupScheme.surjective_of_isOpen_range` (a
   homomorphism with open image onto a connected group scheme locally of finite type over an
   algebraically closed field is surjective). GroupSchemesOverABase §4.1 is no longer cited. New
   Check: μ_p over 𝔽_p (non-reduced group, [n] an automorphism for n prime to p). New example: [n] on
   𝔾_m.
3. **Review note C01** (cite the unit, not the whole of GroupSchemesOverABase Layer 4): applied in the
   form of item 2; the Needs of 0.1 cite §0.2, and §0.2 cites GroupSchemesOverABase §§4.5 and 4.6.
4. **Review note C02** (KLE05 Theorem 6.3 does not give finite type): 0.1's route, References and the
   manifest locator now add KLE05, Proposition 6.12, p. 57, for the finite type of Pic^τ (KLE05 line
   2724; the same proposition is in AlgebraicModuliForArithmeticGeometryPartII §2.5's locator list).
5. **Review note C03**: 1.1 says c₁ "on a quasi-compact quasi-separated scheme … agrees with
   EtaleCohomologyFoundations §0.9's Kummer Chern class" (that section is stated for qcqs schemes);
   0.1 says the same where it uses c₁.
6. **Review note C04**: Scope says DivisorClassesOnSurfacesOverFiniteFields "is planned to identify"
   (C_ℚ) with Tate in codimension one, and the cochain-gerbe classes "are planned on the cochain model
   of" RankGapsOnThickCrosses.
7. **Review note N01**: the section-id paragraph says what the letter form is for: "the letter form is
   the one in which its planned continuations name these sections".
8. **Review note N02**: OAI26TCD Definitions 3.2–3.3, p. 19 (banded μ_n-gerbes and their pointings
   along a closed subscheme; OAI26TCD lines 973–979) is cited in the Scope paragraph on gerbes, which
   speaks of exactly those objects; the manifest locator adds it.
9. **Conventions (i)**: the design said "the acceptance test uses universe 0"; it uses a universe u.
   Pullback is spelled out on the pinned carriers: `CategoryTheory.Sheaf.H.pullback` along
   `AlgebraicGeometry.Scheme.Hom.smallEtalePullback`, then the canonical maps f⁻¹𝔾_(m,X) → 𝔾_(m,Y)
   and f⁻¹μ_(n,X) → μ_(n,Y), and `AlgebraicGeometry.Scheme.Hom.smallEtalePullbackConstantSheafIso` for
   constant coefficients. **Conventions (ii)** names the Tau Ceti carriers of numerical triviality and
   Pic^τ (`…LineBundleClass.NumericallyTrivial`, `…LineBundleClass.numericallyTrivialClasses`).
   **Conventions (vi)** (new) says what `Suggested.lean` states and why the rest is not statable.
10. **4.1**: Φ_(X₀)^e is Tau Ceti's `AlgebraicGeometry.Scheme.qPowerFrobenius`, and its base change
    to k is relative Frobenius (`AlgebraicGeometry.Scheme.Hom.qPowerFrobenius_baseChange`), so F_e is
    its conjugate by φ and F_n = F_e^(n/e); both names are on the Needs line and in the contracts.
    SchemeAndStackFoundations §0.29, already cited there, lists the same declarations.
11. **Supplier contracts**: the GroupSchemesOverABase block cites §4.5 (`exists_reduced_subgroup`)
    and §4.6 (`exists_identityComponent_of_field`) and drops §4.1 and the written-out §4.10 unit. The
    Tau Ceti block adds `NumericallyTrivial`, `numericallyTrivialClasses`, `smallEtalePullback`,
    `smallEtalePullbackConstantSheafIso`, `kummerSequence_shortExact`, `qPowerFrobenius`,
    `qPowerFrobenius_baseChange` and `surjective_of_isOpen_range`. The design described
    `CategoryTheory.Sheaf.H.pullback` as "pullback along a continuous functor of sites"; the `#check`
    shows that it takes an exact additive functor of abelian sheaf categories with a comparison map on
    the constant sheaf ℤ, and the contract now says that. The Mathlib block adds `IsProper`,
    `IsAlgClosed`, `Surjective`, `Etale`.
12. **Form**: the design README had 122 TeX-only subscripts and superscripts (`_{…}`, `^{…}`) that the
    gate's `tex` check refuses; all are rewritten in Unicode (`f⁻¹`, `Hⁱ⁻¹`) or with parentheses
    (`μ_(ℓⁿ)`, `L^(⊗m)`, `Pic^τ_(X/k)`). The overview was 549 words after the 0.1 change and is now
    517: the second headline and the layer guide are shorter.

## Plan gap

`gap:multiplication-by-n-surjective-on-connected-commutative-groups` (supplier
GroupSchemesOverABase, Layer 4, planned as §4.10) is realised as this roadmap's own section
**0.2 Multiplication by an invertible integer on a connected commutative group scheme**. It opens
with the sentence saying where it belongs ("This section belongs with GroupSchemesOverABase Layer 4,
groups over a field, whose §§4.5 and 4.6 it rests on; it is stated here in that layer's generality,
for every field"), and Scope and ownership repeats it. `additions.json` carries one record with
`"supplier": "TwistedBundlesAndHermitianPencils"`, `"id": "0.2"`. No unit under `additions/`.

Why not the supplier addition the brief prefers for a supplier on main: the package lane's section
check (`sections.check_overlay`) writes only this README into a clone of content main and applies no
supplier additions, so a Needs line citing GroupSchemesOverABase §4.10 cannot resolve there, and
`section-needs` blocks. Probe on a scratch copy of the README whose 0.1 cited "GroupSchemesOverABase
§§4.6 and 4.10":

    UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md:153: GroupSchemesOverABase §4.10: not in the README
    sections: 1 finding(s) against c63af7579f3d

The statement is in the supplier's generality (any field, any connected commutative group scheme
locally of finite type), not shaped by 0.1; the maintainers can move it to GroupSchemesOverABase
Layer 4 as §4.10 when the section check reads additions.

## Duplication removals and ownership

No definition or theorem of the design is stated elsewhere, so nothing was removed. The sweep, by
object, over main, the open roadmap pull requests at their heads (`roadmaps grep`, 404 open pull
requests indexed) and the pins:

- ℓ-adic Kummer limit, strictness, ker κ, T_ℓ of H²(−, 𝔾_m): no other roadmap states them.
  SchemeAndStackFoundations §2.22 owns the finite-level sequence and Br′, cited in 1.1(a).
- Divisibility of a connected commutative group scheme (0.2): not in GroupSchemesOverABase (Layer 4
  ends at §4.9 on main and in every open pull request touching it; none touches it), nor in any other
  roadmap. Tau Ceti has the topological input (`TauCeti.GroupScheme.surjective_of_isOpen_range`, cited)
  and the elliptic-curve case over a separably closed field (`WeierstrassCurve.Affine.zsmul_surjective`,
  named in Scope), not the general statement.
- Pic^τ, Num, the Picard scheme: AlgebraicModuliForArithmeticGeometryPartII §§1.1, 2.1, 2.4, 2.5,
  cited; Tau Ceti's carriers cited in Conventions (ii).
- Curve-zero classes, the bound, the exclusion statement, Frobenius germs: no other owner ("Frobenius
  germ" occurs only in PadicDifferentialEquationsAndRigidCohomology, for a different object).
- Closest roadmaps in the worker's overlap report (MMP and DT dictionaries,
  AlgebraicModuliForArithmeticGeometryPartII, EtaleDualityAndPerverseSheaves, PurityForFlatCohomology,
  DynamicalDegrees): none owns an object of this roadmap; the three cited ones are cited.

Ownership against open pull requests was checked: every supplier section this README cites was
compared, section by section, between main and each open pull request that touches the supplier
(SchemeAndStackFoundations #2450, #4629, #5447, #6898, #7182; EtaleCohomologyFoundations #3027;
EtaleDualityAndPerverseSheaves #3027, #4629, #6792; AlgebraicModuliForArithmeticGeometryPartII #3027;
DeligneWeightsAndPurity #7284; MotivesAndAlgebraicCycles #6633). All cited sections are identical
except SchemeAndStackFoundations §0.29 in #5447, whose only change is the line numbers of its file
references. No open pull request drops an id cited here. The resolver (`roadmaps resolve`, against
main be383f1 and 404 open heads) lists no citation and no Lean name found nowhere; the supplier
READMEs at be383f1 are identical to the content checkout at c63af7579f3d.

## Notions moved down

None: every supplier is on main and earlier than this roadmap. The only moved statement is the plan
gap above, stated here from an earlier supplier.

## What the README could not support

- The Lean statements of 1.2–1.3, 2.2, 2.4, 5.1–5.3 (table above): the README states them in full;
  the pins lack the carriers named there.
- The gap as a supplier addition (above).

## Supplier citations of the new and changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | degrees on curves, finite pullback law (checked at design review; text unchanged) |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | numerical triviality and its normalisation form (design review; unchanged) |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | Num(X) (design review; unchanged) |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes | yes | Pic_(X/k) a commutative group scheme locally of finite type (design review; unchanged) |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.4 | yes | yes | Pic(X) → Pic_(X/k)(k) with cokernel in Br(X^aff), zero over an algebraically closed field; §2.5 says Pic_(X/k)(k̄) = Pic(X_k̄) |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes | yes | Pic^τ open, closed, of finite type; its K-points are the numerically trivial classes |
| 0.1 | GroupSchemesOverABase §4.6 | yes | yes | G⁰ open, quasi-compact, geometrically irreducible |
| 0.1 | SchemeAndStackFoundations §2.11 | yes | yes | Hilbert 90 and the Kummer sequence |
| 0.1 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer c₁ for n invertible on a qcqs scheme |
| 0.2 | GroupSchemesOverABase §4.5 | yes | yes | `exists_reduced_subgroup`: G_red a smooth closed subgroup with the same space, over a perfect field |
| 0.2 | GroupSchemesOverABase §4.6 | yes | yes | connected ⇒ quasi-compact, geometrically irreducible; formation commutes with field extension |
| 1.1 | SchemeAndStackFoundations §§2.1, 2.11, 2.22; EtaleCohomologyFoundations §§0.9, F.0.3 | yes | yes | unchanged from the design except the C03 sentence |
| 4.1 | SchemeAndStackFoundations §§0.9, 0.29; EtaleCohomologyFoundations §§F.0.4, F.10.2 | yes | yes | unchanged from the design; §0.29 lists `qPowerFrobenius` |

## Suggested.lean

Header: `module`, then `public import Mathlib.AlgebraicGeometry.Morphisms.Proper` and
`public import TauCeti.AlgebraicGeometry.IntersectionNumber.NumericallyTrivial`; `@[expose] public
section`; no `set_option`, no definition, no sorry'd data. One theorem:

    theorem exists_pow_eq_pow_of_numericallyTrivial (k : Type u) [Field k] [IsAlgClosed k]
        {X : Scheme.{u}} (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x] :
        ∃ m : ℕ, 0 < m ∧ ∀ a : TauCeti.AlgebraicGeometry.LineBundleClass X,
          TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial k x a →
            ∀ n : ℕ, (n : k) ≠ 0 →
              ∃ b : TauCeti.AlgebraicGeometry.LineBundleClass X, a ^ m = b ^ n

`(n : k) ≠ 0` is "n invertible in k" and excludes n = 0. The statement is not met by a trivial
choice of m: on an elliptic curve over ℂ a numerically trivial class of infinite order has no power
equal to 1, and on an Enriques surface m = 1 fails for n = 2.

**Elaboration** (`lake env lean` on the file, from the content checkout, after `lake build
TauCeti.AlgebraicGeometry.IntersectionNumber.NumericallyTrivial`, whose object file was missing):
exactly **1** `sorry` warning and no other message:

    Suggested.lean:63:8: warning: declaration uses `sorry`

**`#check` pass.** One scratch file with `#check @name` for the 35 Mathlib and Tau Ceti names that
the README and the module docstring cite, and a second one for
`WeierstrassCurve.Affine.zsmul_surjective`, elaborated with no error (the Tau Ceti
modules whose object files were missing were built first with `lake build <module>`). Every name
resolves at the pins, and each elaborated type agrees with what the README says of it except
`CategoryTheory.Sheaf.H.pullback`, whose description was corrected (item 11). A second scratch copy
of `Suggested.lean` with `#check @…exists_pow_eq_pow_of_numericallyTrivial` shows the type above with
all binders (`[Field k] [IsAlgClosed k] … [IsProper x]`): nothing was dropped, and it matches 0.1.
`#print axioms` lists `propext`, `sorryAx`, `Classical.choice`, `Quot.sound`.

## Adversarial pass

| statement | test | computed value | verdict |
|---|---|---|---|
| 0.1, the factor m | Enriques Y, char k ≠ 2, n = 2: Pic(Y) = ℤ¹⁰ ⊕ ℤ/2, ω_Y = (0, 1), 2·Pic(Y) = 2ℤ¹⁰ ⊕ 0 | m = 1: ω_Y ∉ 2·Pic(Y); m = 2: ω_Y² = 1 = 1² | m is needed; m = 2 = #π₀(Pic^τ) works |
| 0.1, infinite-order classes | elliptic E over ℂ, L = O(P − Q), P − Q of infinite order; Pic^τ = E(ℂ) ≅ (ℝ/ℤ)² | E(ℂ) divisible, so L = M^(⊗n) for every n ≥ 1 with m = 1; no power of L is trivial | holds; not satisfiable by L^(⊗m) = O |
| 0.1, numerical triviality vs one curve | O(1, −1) on ℙ¹ × ℙ¹: degree on the diagonal 1 − 1 = 0, on ℙ¹ × {y} 1 | O(m, −m) = O(a, b)^(⊗n) iff n divides m | the hypothesis cannot be weakened to one curve |
| 0.1, n not invertible | cuspidal cubic in char p: Pic⁰ = 𝔾_a, k-points (k, +) | [p] = 0 on k, so L ∈ p·Pic only for L = O; L^(⊗p) = O | the statement restricted to invertible n is what the route (0.2) proves and the ℓ-adic consequences use; here a larger m would also serve n = p (note below) |
| 0.2, n invertible | 𝔾_a in char p, n = p | [p] = 0, image {0} | surjectivity fails, as the hypothesis predicts |
| 0.2, connected | constant ℤ/2, char ≠ 2, n = 2 | [2] = 0, image {0}, misses 1 | fails without connectedness |
| 0.2, étale | 𝔾_m in char p: differential of t ↦ t^p is p·t^(p−1) = 0; of t ↦ tⁿ is n·t^(n−1) ≠ 0 | [p] a surjective homeomorphism, not étale; [n] étale for n invertible | as stated |
| 0.2, points | 𝔾_m over ℝ, n = 2: fibre of t ↦ t² over −1 is Spec ℂ ≠ ∅ | surjective morphism; ℝ^×/(ℝ^×)² = {±1}, order 2 | divisibility of points needs k algebraically closed |
| 0.2, non-reduced | μ_p over 𝔽_p = Spec 𝔽_p[t]/(t − 1)^p, one point; n prime to p, n·n′ ≡ 1 mod p | t ↦ tⁿ has inverse t ↦ t^(n′); (μ_p)_red = 1 | [n] surjective, route through G_red consistent |
| 4.1, q-power Frobenius | 𝔸¹ with model 𝔸¹_(𝔽_p), e = 1: q-power Frobenius T ↦ T^p, base change fixes scalars | F_1 = T ↦ T^p, F_n = F_1ⁿ = T ↦ T^(pⁿ) | agrees with 4.1's first Check |
| 4.1, e > 1 | model over 𝔽_(p²), e = 2 | F_n defined for even n only; F_2 = base change of the p²-power Frobenius | agrees with "for every n divisible by e" |
| 1.1, C03 sentence | EtaleCohomologyFoundations §0.9 is stated for n invertible on a qcqs scheme | X proper over k is qcqs | the comparison applies where 0.1 uses it |
| Lean, 0.1 | elaborated type vs README 0.1 | same quantifiers and hypotheses; n = 0 excluded by (0 : k) ≠ 0 being false | matches |

Note on the fourth row: over an algebraically closed field the points of a connected commutative
group scheme form an extension of the points of an abelian variety (divisible by every n) by those
of a torus (divisible) times a unipotent group (of finite p-power exponent), so a larger m serves
every n ≥ 1. That needs the structure
theorem for commutative algebraic groups, which no cited section states; 0.1 keeps n invertible,
which is all Layers 1–5 use.

## Dependency check

    depcheck: 63 roadmaps, 230 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. This roadmap is at line 306 of the merge order, after its last
supplier in the order (AlgebraicModuliForArithmeticGeometryPartII, line 305).

## Section check

    sections: 0 finding(s) against c63af7579f3d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Other checks

- Full gate on a scratch copy of the folder (README, `Suggested.lean`, `metadata.toml`):

      gate TwistedBundlesAndHermitianPencils: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

  `git=1` is the scratch copy not being a git repository ("fatal: not a git repository"); every other
  count is 0. Its section check is skipped there ("unavailable in this checkout"); the section check
  above is the one the brief gives.
- The worker's own checks, run locally on the final files: citation signs (`depgraph.sign_problems`)
  `[]`; `additions.package_problems` `[]`; `board.file_problems` `[]` for each of the five
  deliverables; `gates.manifest_text_problems` `[]`; `gates.readme_targets` 19 (0.1–0.2, 1.1–1.3,
  2.1–2.4, 3.1–3.2, 4.1–4.5, 5.1–5.3).
- Never-cite list: none of the listed roadmaps is cited.

## Sources

`sources.toml` keeps its three certified sources. KLE05's locator and version note add
"Proposition 6.12 (p. 57)" (KLE05 line 2724). OAI26TCD's locator adds "Definitions 3.2-3.3 (p. 19)"
(OAI26TCD lines 973–979). No new source was fetched. OAI26lib is cited by file and declaration
only; the review's question for human reviewers on the Lean name `Exclusion` (OAI26lib) concerns
a name this package does not use in Lean.
