# GATE-SchemeAndStackFoundations~7: answers to the review of `2277dec` and the reply of `8665c4b`

The repairs of this round are in commit `1422e986`, on top of `8665c4b` and not pushed. Numbering: the AI review
posted by CBirkbeck makes eleven points, F01–F04, C01–C04 and N01–N03, which are H01–H11 in that order; kim-em's
reply, which says each was fixed in `8665c4b`, is H12. Line numbers are those of `1422e986`. Every fix the reply
claims is present at `8665c4b`. This round checks each one against the sources and the pins, and repairs what
that check found: two letter clashes of the same kind as N03, one docstring that claimed a rewrite which fails
as written, and three imprecise clauses in the new text.

## H01 (CBirkbeck) — applied

`goodLocus_constructible` now carries `[QuasiSeparated q]` (`Suggested.lean:177–178`). This matches "of finite
presentation" in `README.md:1448–1449` and EGA IV₃, Théorème 9.7.7, which assumes "présentation finie" (`ega-iv-3`
line 3109). The reviewer's counterexample is right: two copies of `Spec k[x₁, x₂, …]` glued off the origin `𝔪`,
with `d = 0`, give the set `U = S ∖ {𝔪}`, and `U ∩ D(g)` is not quasi-compact for any `g ∉ 𝔪`.

I searched §§0.9a–0.9b for other statements that are quasi-compact and locally of finite presentation without
quasi-separatedness. None needs it. `finite_setOf_not_good` has a locally Noetherian source, so it is
quasi-separated. `exists_nonempty_open_fiber_nonempty_iff` and `dense_iUnion_image_fiber` go through Mathlib's
`Scheme.Hom.isConstructible_image`. Its hypotheses are exactly quasi-compact, locally of finite presentation and
a qcqs target (`Mathlib/AlgebraicGeometry/Morphisms/FinitePresentation.lean`; Stacks 054J, `stacks-project`
Morphisms text line 1953).

## H02 (CBirkbeck) — applied

The route at `README.md:1454–1461` now uses `U_e = {x : dim_x 𝒳_{q(x)} ≤ e}`. I read the three cited lemmas:
Stacks 02FZ is Lemma 29.29.4, citing EGA IV₃ 13.1.3; 02G0 is Lemma 29.29.6 and assumes local finite
presentation; 054J is Lemma 29.23.2 (`stacks-project` Morphisms text lines 2415, 2429, 1953; `ega-iv-3`
line 7756).

I computed the route on `k[t, x] ⧸ (tx)` over `k[t]`:

- For `d = 0`, `U_{−1} ∪ (𝒳 ∖ U_0)` is the line `t = 0`, whose image is `{0}`. The set is `S ∖ {0}`, which is
  correct.
- For `d = 1`, `U_0 ∪ (𝒳 ∖ U_1) = U_0` lies over `t ≠ 0`. The set is `{0}`, which is correct.

One wording change in this round, at `:1460`: "The flat smooth locus of `q`" became "The smooth locus of `q`",
since smooth already implies flat.

## H03 (CBirkbeck) — applied

`hasGoodReduction_of_model` (`README.md:1400–1405`) now ends at "a smooth proper model of `X`".
HyperellipticCurves is named only once, in the conventions, as a consumer.

I read HyperellipticCurves §3.5 on main. It defines HasGoodReduction only for genus at least one. It also asserts
no equivalence at genus zero: its own Check `y² = x² + 5` over `ℤ₅` has a smooth model but discriminant valuation 1.
So `:1355–1356` "for hyperelliptic equations" became "for hyperelliptic equations of positive genus".

The dependency check reports no problem (below).

## H04 (CBirkbeck) — applied

`README.md:1463–1468` now reads "finite or cofinite; it contains the generic point exactly when the generic fibre is
good, and is then cofinite", with the `Spec 𝔽_p → Spec ℤ_(p)` example. I computed that example. The good set
(smooth of relative dimension 0 and geometrically integral) is `{𝔪}`, which is cofinite. The generic fibre
`Spec(𝔽_p ⊗ ℚ) = ∅` is not geometrically integral. This agrees with the new sentence.

## H05 (CBirkbeck) — applied

`README.md:1352–1354` now says "of a minimal equation (`W.minimal R`)". At the Mathlib pin, `HasGoodReduction R W`
extends `IsMinimal R W`, and `WeierstrassCurve.minimal` is a definition carrying an `IsMinimal` instance
(`Mathlib/AlgebraicGeometry/EllipticCurve/Reduction.lean`).

I computed the Weierstrass Check. For `y² + y = x³ − x`, `b₂ = 0`, `b₄ = −2`, `b₆ = 1`, `b₈ = −1`, so
`Δ = −8b₄³ − 27b₆² = 64 − 27 = 37`. At `p ≠ 37` the equation is integral with `v_p(Δ) = 0`, the largest value
possible, so it is minimal and has good reduction, as `:1403–1405` says.

## H06 (CBirkbeck) — applied

`README.md:1655–1656` no longer says that EllipticSurfacesAndUniruledness cites this roadmap's theorems. It now
says only that this is "the kind of family argument made in" that roadmap's §2.4. At that roadmap's open head,
§2.4 spreads `φ` out to a dominant `Φ : P¹ × T → X` and argues with the family, so the description is accurate.

## H07 (CBirkbeck) — applied differently

`8665c4b` replaced the scheme equality with `hypersurfaceIdeal_eq_completeIntersectionIdeal`
(`Suggested.lean:321`, proved by `ext1; simp`), as the reviewer suggested. Its docstring claimed that
`projectiveHypersurface hF` and its structure morphism "rewrite" along it. I tested that claim in a scratch file,
deriving `smoothOfRelativeDimension_projectiveHypersurface` (for `n ≥ 1`) from the complete-intersection theorem:

- `unfold projectiveHypersurface; rw [hypersurfaceIdeal_eq_completeIntersectionIdeal hF]` fails with "motive is
  not type correct". The `abbrev`'s body contains the auxiliary proof `projectiveHypersurface._proof_1 hF`, whose
  type mentions the ideal.
- `simp only [projectiveHypersurface, …]` and `▸` also fail.
- `show SmoothOfRelativeDimension (n - 1) (Proj (hypersurfaceIdeal hF).quotientGrading ↘ Spec (.of R))`, then
  the `rw`, then `exact` succeeds.

So the ideal equality does connect the two families, but only from the `Proj` form. The docstring
(`:318–320`) now says exactly that: "Along it the scheme `Proj (hypersurfaceIdeal hF).quotientGrading` and its
structure morphism to `Spec R` rewrite to those of `projectiveCompleteIntersection`." The README sentence
(`:1484–1486`, "as schemes over `Spec R`, because the ideals agree") is mathematics and stays.

## H08 (CBirkbeck) — answered

C04 concerns the pull-request description, which is not one of the roadmap's files. The description at head
`8665c4b` contains the suggested supplier sentence: §§0.3, 0.7–0.9 and 2.6; Tau Ceti's submersive-presentation
and hypersurface smoothness, the common-zero dimension theorem and irreducibility. It also says that
EllipticSurfacesAndUniruledness and GeometricTopologyPartII are open and use §0.9b.

Its last paragraph is no longer accurate. It says the change "touches only the Layer 0 row … outside it" and "does
not overlap the sections rewritten by #2531". In fact this pull request also edits the two supplier-contract
paragraphs (main lines 487–494 and 609–630), and the heads of #2531 and #3798 conflict in `README.md` (see
"Overlap with #2531" below). The worker should correct that paragraph.

## H09 (CBirkbeck) — applied

The added text has no `file.lean:N` reference; I checked with a grep over `git diff d1266a8e..1422e986`. The 183
`file:line` references elsewhere are identical on main, which cites declarations "by name, file and line", and this
change does not touch them.

## H10 (CBirkbeck) — applied

The new suppliers are in `## Exact supplier contracts` (`README.md:491–494`, `:617–631`). Every Tau Ceti name there
exists at the pin with the stated namespace and file. Three corrections were made in this round:

- Chevalley's theorem is also used by §0.9b. Its *Needs:* line and the `dense_iUnion_image_fiber` route rely on it,
  so `:492` now gives it "for §§0.9a–0.9b".
- `MvPolynomial.exists_ne_zero_forall_aeval_eq_zero` requires polynomials with zero constant term. The phrase "at
  most `n` forms" is false for a nonzero constant: `n = 1` and `s = {1}` give no common zero. It now says "forms of
  positive degree" (`:623`).
- `TauCeti.irreducible_of_isHomogeneous` assumes `d ≠ 0`, since a nonzero constant is a unit. Its description now
  says "of positive degree" (`:622`).

## H11 (CBirkbeck) — applied

`K` became `L` in `SmoothnessCertificate.nonsingular` (`README.md:1491`, `Suggested.lean:220`), and the surface
became `X` (`:1655`). I searched §0.9a for the same defect and found two more letter clashes, both repaired:

- The column set of an affine minor, `S ⊆ {j ≠ i}`, reused the base scheme's letter `S` from the preceding
  paragraph. It is now `Λ` (`:1501`).
- In `smoothReduction_iff_certificate`, the degree `e = (n + 1)(m − 1) + 1` sat in the same sentence as
  `J = (F_a, Δ_e(F))`, where `e` indexes the minors. It is now `m′` (`:1535`).

## H12 (kim-em) — answered

Each of the eleven fixes listed in the reply is in `8665c4b`, as H01–H11 record. Three items needed further work in
this round:

- F02: one word of the new route ("flat smooth locus").
- F03: the qualifier "of positive genus".
- C03: the new docstring's rewrite claim, which fails with `unfold` followed by `rw` and holds from the `Proj` form.

N02 and N03 had small follow-ups of the same kind, listed under H10 and H11. C04's description edit is in place;
its last paragraph, about #2531, still needs correcting (H08).

## Build and gate

- `lake build TauCetiRoadmap.SchemeAndStackFoundations.Suggested TauCetiRoadmap.AdicEtaleGeometry.Suggested`:
  "Build completed successfully (20008 jobs)". In `SchemeAndStackFoundations/Suggested.lean` the only warnings
  are 66 "declaration uses `sorry`" and the module-system import notice.
- Gate: `gate SchemeAndStackFoundations: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0
  residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0
  forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0
  depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --movable --pr 3798`): `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`.
  There is no UPWARD, CYCLE or `moved:` line.

## Mechanical signature check

I put `#check @name` for the 26 declarations of §§0.9a–0.9b in one scratch file importing the built module and
elaborated it once; it exits 0. Each elaborated type agrees with its README statement:

- `goodLocus_constructible` shows `[LocallyOfFinitePresentation q] [QuasiCompact q] [QuasiSeparated q]`.
- `SmoothnessCertificate.nonsingular` shows `{k L}` with `[Algebra k L]` and `b : Fin (n + 1) → L`.
- `hypersurfaceIdeal_eq_completeIntersectionIdeal` is `hypersurfaceIdeal hF = completeIntersectionIdeal ⋯`.

No section binder is lost. None of the 26 declarations takes a binder from a section `variable`: all hypotheses
are in their own signatures. The only change to `Suggested.lean` this round is the docstring at `:318–320`, so
the signatures of the other declarations are those in `scratch/signatures.md`.

## Adversarial pass (statements this round touched or checked)

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| `goodLocus_constructible` with `[QuasiSeparated q]` | doubled origin over `k[x₁,x₂,…]`, `d = 0`; `X = ∅`; `q = id`, `d = 0, 1`; `k[t,x]/(tx) → k[t]`, `d = 0, 1` | `U = S∖{𝔪}`, not locally constructible, now excluded (`q` not QS); `∅`; `S`, `∅`; `D(t)`, `{0}` (both constructible) | true with QS, false without | none (fix of `8665c4b` confirmed) |
| `U_e` route for "smooth of relative dimension `d`" | `k[t,x]/(tx)`, `d = 0, 1` | `q(V(t)) = {0}` ⇒ `S∖{0}`; `q(U_0) = D(t)` ⇒ `{0}` | agrees with the fibres (`𝔸¹` over 0, a point elsewhere) | "flat smooth" → "smooth" |
| Dedekind good set: finite or cofinite | `Spec 𝔽_p → Spec ℤ_(p)`; `Spec ℤ[1/2] → Spec ℤ`; `R` a field | `{𝔪}` cofinite, no `η`, generic fibre `∅`; `Spec ℤ∖{(2)}` with `η`; `∅` or `{η}` | agrees with "contains `η` iff generic fibre good" | none |
| HyperellipticCurves identification | genus 0, `y² = x² + 5` over `ℤ₅` (its own Check) | smooth model, `v(Δ) = 1` | fails at genus 0 | "of positive genus" |
| Weierstrass clause of `hasGoodReduction_of_model` | `y² + y = x³ − x`; rescaled by `u = p` | `Δ = 37`, `v_p = 0` for `p ≠ 37` ⇒ minimal and good; `Δ = p¹²·37` not minimal | true for `W.minimal R` | none |
| `hypersurfaceIdeal_eq_completeIntersectionIdeal` | `range ![F] = {F}`; rewrite test | proof `ext1; simp` checks; `unfold`+`rw` fails, `show`+`rw` succeeds | statement true, docstring overclaimed | docstring |
| `SmoothnessCertificate.nonsingular` (binder renamed) | Fermat conic `X₀²+X₁²+X₂²`, `N = 2`, `m = 1`, `φ` to `𝔽₂`, `𝔽₃` | `φ(2) = 0` excluded; over `𝔽₃` at `(1:1:1)`: `F = 3 = 0`, `∂F/∂X₀ = 2 ≠ 0` | true | none |
| Contract: common zero of forms | `n = 1`, `s = {1}` | `card s = 1 < 2`, no zero | "forms" false for degree 0 | "of positive degree" |
| Contract: irreducibility | `G = 1`, `d = 0`, `n = 2` | `1` is a unit, not irreducible | needs `d ≠ 0` | "of positive degree" |
| Minor on columns `Λ` (renamed) | `n = 2`, `c = 1`, `i = 0`, `Λ = {1}` | 2 variables, 1 relation, Jacobian `∂g/∂x₁` ⇒ dimension `1 = n − c` | true | letter only |
| `m′ = (n+1)(m−1)+1` (renamed) | `n = 1`, `m = 2` | `m′ = 3`: `X₀³, X₀²X₁, X₀X₁², X₁³` all have an exponent ≥ 2; at degree 2, `X₀X₁` has none, so the bound is sharp | true | letter only |
| `exists_nonempty_open_fiber_nonempty_iff`, `dense_iUnion_image_fiber` (QS pattern) | non-QS source `X` | Chevalley at the pin needs QS only of the target; `T`/`S` are QCQS | true | none |

## Overlap with #2531

The overlap check says that #2531 (quasi-affine descent, quasi-finite spaces and fppf cohomology with supports)
conflicts with this pull request in `README.md`. That is right:

- #2531's head moves `## Scope and ownership` and `## Exact supplier contracts` to the end. This pull request edits
  two paragraphs of the contracts (main lines 487–494 and 609–630).
- #2531 rewrites the last paragraph of §0.9 (main lines 1297–1310). This pull request inserts §§0.9a–0.9b
  immediately after it.

This pull request's README is main's (the folder is unchanged on main since `d1266a8`) plus a contiguous insertion
and those two contract paragraphs. It therefore merges as is. #2531 should be rebased on it, carrying §§0.9a–0.9b
after its §0.9 and the two contract additions into its relocated contracts. Nothing here restates what #2531
changes.

## Ownership and sources

- This round adds no statement, carrier or construction, so ownership is unchanged. No supplier was added; the
  depcheck shows no UPWARD edge.
- Sources read through the sources service under the existing key `stacks-project`: the Morphisms chapter (tags
  02FZ, 02G0, 054I, 054J, 054K) and the More on Morphisms chapter (05F7, 05F9, 055B, 055I).
- `ega-iv-3` was read from the cache. Its printed pages are 79 for 9.7.7 and 93 for 9.9.4, which agree with the
  README; 13.1.3 is on printed page 189.
- No text was missing, and no `needs-references.toml` was written.
