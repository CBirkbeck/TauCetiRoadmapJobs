# FIX-RT-ToroidalSemistableReduction~1

Repair round on the red-team passes RT-ToroidalSemistableReduction~1a and ~1b of `packages/ToroidalSemistableReduction`.

Neither review raises a P1 or P2 finding (pass a: "Findings: None"; pass b: "No finding (P1 or P2)"). Each small
correction (C) and format note (N) gets a section below. All were checked against the sources and applied; none
is disputed. Where the two passes overlap, one section settles both items.

Pass a's "Questions for the author" (2.3 without surjectivity) is no correction, and the text is left as it is.
The answer: Definition 1.1 never uses surjectivity. Operations (a) and (b) only subdivide or alter the cells of Σ_B
that lie outside the image, and the route is cellwise on Σ_X. Example: a ray `⟨e⟩ ↦ ⟨u₁⟩` of multiplicity 1 into
the quadrant is already semistable, although it is not surjective.

Both "For the human reviewers" sections were read and nothing was changed because of them. Neither review contains
suspicious instructions.

## RT-ToroidalSemistableReduction~1a/C01 (small correction) — applied

8.5: Karu's "own form" → Karu asks for proper `B′ → B` and `X′ → X ×_B B′` (karu2000 lines 49–52, 120–121).
Projectivity is the form of Abramovich–Karu, Conjecture 0.2 (abramovich-karu2000 lines 61–63), and the route gives
it. The module docstring and the docstring of `semistableReduction_relDim_le_three` now say the same.

## RT-ToroidalSemistableReduction~1a/C02 (small correction) — applied

7.1: "B′ regular and projective" → "B′ regular, projective and connected, hence integral". A connected component of a
cover keeps the other properties, since p is open and closed. 8.5 route (b) now takes the Kawamata cover connected,
and notes that the fine saturated base change is integral.

## RT-ToroidalSemistableReduction~1a/C03 (small correction) — applied

Supplier contract: "the only projectivity at the pins" → "the only predicate of projectivity", naming
`CategoryTheory.CommMon.relativeProjToBase`, `CategoryTheory.CommMon.isProper_relativeProjToBase` and the blow-ups
stating 6.4. Docstring: 6.2 and 6.3 use arbitrary projective morphisms (`X ×_R R′` need not be integral), so 6.4's
blow-up device does not apply. A blow-up form of 6.2 would be a new statement and was not adopted.

## RT-ToroidalSemistableReduction~1a/C04, RT-ToroidalSemistableReduction~1b/C01 (small correction) — applied

The contract for `gap:saturated-log-morphisms` and the plan's `needs` are cut to what 4.3 uses: the stalkwise
definition (IT §3.6.1), saturated ⇒ integral, and Proposition 3.6.4 (ii). Composition, base change (Remark 3.6.2 (ii))
and the chart description (Remark 3.6.2 (iii)) are dropped. Slug, supplier and section are unchanged.

## RT-ToroidalSemistableReduction~1a/N01 (format note) — applied

6.4 `*Needs:*` "4.4, 5.2, 6.1, 6.3" → "3.1, 4.4, 5.1, 5.2, 5.4, 6.1, 6.3". Layer 6 Dependencies "Layers 3–5" →
"Layers 1 and 3–5", because 6.1 needs 1.2 and 1.3.

## RT-ToroidalSemistableReduction~1a/N02, RT-ToroidalSemistableReduction~1b/C03 (small correction) — applied

4.4, fibres over a curve: "a reduced divisor with strict normal crossings support" → "a reduced divisor of
`X ×_B Spec O_{B,b}` with strict normal crossings support; for b closed the fibre is closed in X and this is a
condition on X along it".

## RT-ToroidalSemistableReduction~1a/N03 (format note) — applied

The first Check of 7.1 gained the suggested test. The cover is connected: `φ_{11}` has a simple zero along `H_{11}`,
so it is not a square in `k(B)`. With M a point, B′ has genus 0 by Riemann–Hurwitz and a rational point over D, so
B′ ≅ `P¹`.

## RT-ToroidalSemistableReduction~1b/C02 (small correction) — applied

8.4 Check, relative dimension 0: "log étale and an isomorphism over `U_{B′}`" → the characteristic maps are
isomorphisms, so f′ is strict and log smooth, hence étale. A proper birational étale morphism onto the integral B′ is
an isomorphism. The Check now gives what 8.5's second Check cites it for.

## RT-ToroidalSemistableReduction~1b/N01 (format note) — applied

1.2: "as recorded by Karu §1.1" → "as cited by T. Saito before Lemma 2.5 and by Abramovich–Rojas §1; Karu §1.1,
printed p. 113, attributes the case of a one-dimensional base to it". The sources are saito2004 line 547 and
abramovich-rojas1998 line 209; karu2000 lines 115–116 give no number. `sources.toml` locators now match.

## RT-ToroidalSemistableReduction~1b/N02 (format note) — applied

6.3 route: "summed (ConeComplexesAndSubdivisions §4.3)" → the subdivisions at the points of T form one subdivision,
projective with the family of their convex functions (CC §§4.1–4.2). Its `*Needs:*` and Layer 6 Dependencies follow.
4.1 base change gained: the defining pushout is already integral and, by 0.3, saturated.

## Pattern searches

- "Karu's own form" / proper versus projective: the only other attribution to Karu of a projective statement is the
  Summary's "(Karu)" after the headline in relative dimension ≤ 3, which gives no locator. The first Check of 6.4
  already says that Karu prints proper p. Nothing else changed.
- Connectedness of covers: 7.2 and 8.5 consume 7.1, and 8.5 is updated. 7.3 has no consumer inside the roadmap and
  already works per connected component. The covers of 6.3 and 6.4 are normalizations in a field, so they are
  connected.
- `*Needs:*` against Dependencies: every layer was compared. Only Layer 6 differed: 1.2 and 1.3 were missing, and
  §§4.1–4.2 of CC after the 6.3 change.
- KKMS locators "as recorded/printed/cited by …" (README lines with Chapter II, III, IV, p. 53): each was rechecked in
  its source. Casalaina-Martin `[82, Thm. p. 53]`, `[82, Lem. 1, p.102, Lem. 2, p.103]`, T. Saito "[8] Chapter III
  Example 2.3" (saito2004 line 591) and Kollár–Nicaise–Xu "[KKMSD73, Sec.IV.3]" (knx2018 line 308) all hold. Only 1.2
  was wrong.
- The 8.4 Check against the 8.5 Checks: they now agree.

## Elaboration

`lake env lean packages/ToroidalSemistableReduction/Suggested.lean`, run from the content checkout at the pins
(Mathlib `1b1ccf4b`, Tau Ceti `2fd255d9`, both checkouts clean). The imported Tau Ceti object files were present, so
nothing was built. Output: only `Suggested.lean:99:8: warning: declaration uses 'sorry'` and
`Suggested.lean:128:8: warning: declaration uses 'sorry'`.

`#check @` was run on all three declarations in a scratch copy, and the elaborated types were compared with the
recorded signatures and with README 4.4, 6.4 and 8.5. They are identical: this round changed only docstrings, and no
binder was added or lost. The Tau Ceti names newly cited in the README were checked with `#check @` at the pin:
`CategoryTheory.CommMon.relativeProjToBase` (any scheme X, a quasi-coherent graded `CommMon`) and
`CategoryTheory.CommMon.isProper_relativeProjToBase` (needs finite type and a finite degree-zero part, as the README
now says).

## Dependency check

    depcheck: 49 roadmaps, 193 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

Other checks:

- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere.
- Full gate on a scratch copy of the three package files: every check 0 except `git=1`, which fails only because the
  copy is not a git repository.
- The worker's `design.validate_plan`: `[]`, with "9 layers, 32 targets, 61 tests, 2 gaps (2 for suppliers)".
- The gap `saturated-log-morphisms` still stands: "saturated morphism(s)" occurs in no roadmap on main or at any open
  head, and CrystallineCohomology CR.5:log-algebra.2 on main has strict, exact, integral and Kummer morphisms only.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.1 base change, ordinary fibre product | running witness `1 ↦ (1,1)` along `1 ↦ 2`; `t = x²` along `t = s²` | pushout `⟨x, y, s : x + y = 2s⟩` integral (r = 1) and saturated; the product is `xy = ϖ²`, normal, equal to X′. For `⟨x, s : 2x = 2s⟩`: integral, `x − s` not in it but `2(x − s)` is, so not saturated; saturation splits `x² = s²` into two lines | the claim needs 0.2 (ii) (`v(t) = 2` fails it), which the bullet assumes | half sentence added |
| 4.4 fibres over a curve, b not closed | `B = A²`, b the generic point of `V(u)`, `X = A³`, `u = xy`, `v = v`; also `u = x²y` | `O_{B,b} = k[u,v]_(u)`, a DVR. The fibre is `V(xy)` in `X ×_B Spec O_{B,b}`, two lines over `k(v)`, reduced snc. Coordinates at `x = y = 0` (local ring of dim 2): `t ↦ xy`. The fibre is not closed in X (its closure contains the fibres over closed points of `V(u)`). For `x²y`: the fibre is non-reduced, and `x² ∈ 𝔪²` blocks any coordinates | equivalence holds in `X ×_B Spec O_{B,b}` | wording |
| 6.3 union of subdivisions | two quadrants `σ₀`, `σ₁` over rays `ρ₀`, `ρ₁` sharing the zero cell, `ψ₀ = −min(a,b)` on `σ₀`, `ψ₁ = 0` on `σ₁` | family ψ: 0 on the zero cell. On `σ₀` the maximal cones carry `−b`, `−a` (distinct); on `σ₁` there is one cone. `Σ_ψ` = star of `σ₀` at `(1,1)` together with `σ₁` | projective union, no summing needed | citation replaced |
| 6.4 Needs | route sentences | "by 6.1 and 5.1"; ν is the fs base change (3.1); the resolved pair is toroidal and log smooth (5.4, as in 6.2) | three inputs were unlisted | 3.1, 5.1, 5.4 added |
| 7.1 connected B′ | `B = P¹`, `D = {0}`, `m = 2`, `M = {∞}`, `H = {1}`; disjoint double of any valid cover | `φ = t(t − 1)`, `z² = t(t − 1)`: branch points 0 and 1, even valuation −2 at ∞. Riemann–Hurwitz `2g′ − 2 = 2(−2) + 2` gives `g′ = 0`, and the rational point over 0 gives `B′ ≅ P¹`. `t(t−1)` is no square (simple zero at 1), so B′ is connected. `B′ ⊔ B′` satisfies every other clause of 7.1 and is not integral | "connected" is needed for 8.5 and is free (restriction to a component stays finite, flat, and surjective since p is open and closed) | statement and Check |
| 8.4 Check, relative dimension 0 | `f = id_{P²}`; `f = Bl_p P² → P²` | id: char maps identity, f′ = id. Blow-down: f′ an isomorphism forces `P ≅ B′`, so the pulled-back ideal of p is invertible on B′, e.g. `B′ = Bl_p P²`, `X′ = B′`, `f′ = id`; no `X′ = B′ = P²` exists (P² ⇢ `Bl_p P²` is undefined at p) | isomorphism, not only over `U_{B′}`; consistent with the 8.5 Check | strengthened |
| 8.5 route (b), integrality | `X = P¹ × P¹ → P¹` along a conic cover; `X: z² = t → P¹` along `s² = t` | `B′ × P¹` integral; generic fibre `Spec k(t)(√t)` not geometrically integral, `z² = s²` splits into two copies | geometric integrality of the generic fibre is what the clause uses | clause added |
| 8.5 citation, proper versus projective | Karu Conjecture 1.3 / Theorem 1.6; AK Conjecture 0.2 | Karu: "proper surjective generically finite", "proper birational" (karu2000 lines 51–52). AK: "projective alteration", "projective modification" (abramovich-karu2000 lines 62–63) | departure now named | sentence added |
| Contract `saturated-log-morphisms` | `t = xy` and `t = x²y` along `t = s²` | `1 ↦ (1,1)`: 0.1 (ii), 0.2 (ii), saturated by 0.3, fibre `xy = 0` reduced. `1 ↦ (2,1)`: integral; in `⟨x, y, s : 2x + y = 2s⟩`, `2(s − x) = y` but `s − x` is not in the monoid, so not saturated, and `x²y = 0` is non-reduced (Proposition 3.6.4 (ii)) | 4.3 uses only definition, saturated ⇒ integral, 3.6.4 (ii) | needs cut |
| Docstrings of `Suggested.lean` | `#check @` of all three | types identical to the recorded signatures | no binder change | docstrings |
| 1.2 locator | saito2004 line 547; abramovich-rojas1998 line 209; karu2000 lines 115–116 | number in T. Saito, page in Abramovich–Rojas, no number in Karu | attribution corrected | locator |

## For the maintainer

- No name changed. The three Lean declarations and every section id are as before, so no other roadmap's citation
  is affected.
- The supplier ask of CrystallineCohomology (`gap:saturated-log-morphisms`) is now narrower. A supplier that already
  planned composition, base change or the chart description of saturated morphisms on this roadmap's account no
  longer needs them for it.
- Ownership against the open pull requests was checked through the sibling checkouts the brief lists
  (ConeComplexesAndSubdivisions at its head for §§4.1–4.3) and `roadmaps grep`. No new construction was introduced
  that another roadmap owns.
