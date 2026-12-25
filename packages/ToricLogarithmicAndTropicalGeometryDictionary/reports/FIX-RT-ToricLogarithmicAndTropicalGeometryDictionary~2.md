# FIX-RT-ToricLogarithmicAndTropicalGeometryDictionary~2

This round repairs red-team round 2 (passes a and b) of the roadmap
`ToricLogarithmicAndTropicalGeometryDictionary`. Pass a raised no finding, two small corrections and
one format note. Pass b raised one finding (P2), one small correction (the same as pass a's C02) and
one format note. Files changed: `packages/ToricLogarithmicAndTropicalGeometryDictionary/README.md`
and `packages/ToricLogarithmicAndTropicalGeometryDictionary/sources.toml`. `Suggested.lean`,
`metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-ToricLogarithmicAndTropicalGeometryDictionary~2b/F01 (P2) — applied differently

**What changed.** 5.4, Check: "a nodal cubic" → "a nodal cubic whose node is split" (`y² = x²(x + 1)`,
characteristic not 2, or any nodal cubic over an algebraically closed field), with the monodromy
reason cited. New 5.4 Check: `y² = x²(x − 1)` over ℝ gives a cone over a segment. 5.5, Check: the
"a point" reason is replaced, and a non-split control is added. Layer 5 Examples updated.

**The finding holds.** In ACGS, Appendix C, the arrows from the cone of a stratum Z to itself are
`G_Z`, the image of the monodromy action of `π₁(Z, x)` on `M̄_(X,x)`. (C.5) defines `G_Z`, and the
sentence after (C.7) says that for `Z = W` the specialization arrows are exactly `G_Z`
(`acgs-punctured-log-maps` lines 5518–5521 and 5546). For the node, `Z = Spec k(x)`, so `π₁(Z)` is
the Galois group of the residue field, acting on the étale stalk `ℕ²` through the branches. For
`y² = x²(x − 1)` over ℝ, the only singular point is the origin: `F_x = −3x² + 2x` also vanishes at
`x = 2/3`, but there `F = 4/27 ≠ 0`. The tangent cone there is `x² + y² = 0`. The minimal cover that
makes `M̄` constant is `Spec ℂ → Spec ℝ`, so `G_Z = ℤ/2` and it exchanges the two boundary rays.
Then `|Σ(X)|` is the quadrant modulo the exchange `s`, which is homeomorphic to `{(a, b) : 0 ≤ a ≤ b}`:
a cone over a segment. The ray of the cubic minus the node is glued onto the image of the two axes,
since its two arrows differ by `s`. For `y² = x²(x + 1)` with characteristic not 2, the branches
`y = ±x√(1 + x)` are defined over the henselization, so `G_Z = 1`. There are two arrows from the ray
(ACGS, Example C.1), and `|Σ(X)|` is a cone over a circle. In characteristic 2 this curve is
`(y + x)² = x³`, a cusp, which the hypothesis excludes. Over an algebraically closed field,
`π₁(Spec k) = 1`. ToroidalEmbeddings §8.1's Check, which 5.4 cites, rests on its 2.1 Check for
`y² = x²(x + 1)` with `char k ≠ 2`, a split node, so the citation stands.

**Why "differently".** The 5.4 part is applied as the reviewer suggested. The reviewer's negative
control for 5.5 says that for the non-split cubic "the two framed types differ by an automorphism of
`σ(E)`, hence are one type". That is false for a general slope. ACGS, Definition 2.61 (2), with
Proposition 2.59, lets the automorphism groups act jointly on the tuple `(u(x), ι_xv)`
(`acgs-punctured-log-maps` lines 2070–2071 and 2130–2132). Ex. 2.60 shows the same effect: the swap
also changes `u_q`. The group `{1, s}²` acts at E and at the second vertex `v′` (cone the quadrant):
`(a, b) · (ι_Ev, ι_Ev′, u) = (a ι_Ev, a ι_Ev′ b⁻¹, a u)`. So `(s, s)` sends `(ι₁, id, u)` to
`(ι₂, id, s u)`. With `ι₁` and `ι₂` fixed, `(ι₁, id, u)` and `(ι₂, id, u)` are in one orbit exactly
when `s u = u`. For `u = (1, 2)`, the orbit of `(ι₁, id, (1, 2))` is `{(ι₁, id, (1, 2)),
(ι₁, s, (1, 2)), (ι₂, s, (2, 1)), (ι₂, id, (2, 1))}`, which does not contain `(ι₂, id, (1, 2))`. The
images differ in `|Σ|` too: `(a + ℓ, 2ℓ)` against `(ℓ, a + 2ℓ) ~ (a + 2ℓ, ℓ)`. So the control is
stated for a slope fixed by s, `u_E = (1, 1)`. Then `h(v′) = (a + ℓ, ℓ)` is interior for `ℓ > 0`, and
the two framed types are one type. The split case is unchanged: there all automorphism groups are
trivial (the ray's monoid ℕ has no automorphism), so the framed types are the types.

**The same pattern elsewhere.** The Layer 5 `### Examples` line ("the cone over a circle as the
tropicalization of the plane with a nodal cubic") is repaired the same way. No other place needs a
change:
- 6.3 reads contact orders at geometric points.
- 6.4 works over a log point with κ algebraically closed.
- The Tate-curve Check of 8.3 already says the reduction is split, the residue field being ℂ.
- 5.2's Artin-fan Checks use `(𝔸², xy = 0)` and the standard node `xy = 0`, which are split by
  their chart.

## RT-ToricLogarithmicAndTropicalGeometryDictionary~2a/C02, RT-ToricLogarithmicAndTropicalGeometryDictionary~2b/C01 (small correction) — applied differently

**What changed.** 4.4: "GS I, Definition 4.23, for the domains `V(v)_m`" → "GS I, the paragraph after
Definition 4.23, for the domains `V(v)_m`". This is pass b's wording. Pass a's "(and Proposition
3.14)" is not added.

**Evidence for leaving out Proposition 3.14.** Definition 4.23 defines a normalized section
(`gross-siebert-log-degeneration-data-i` lines 4693–4701). The paragraph after it takes a chart
`p ↦ h_p z^p` with `h_p` a germ of an invertible function at a point of `X(p) = cl{z^p ≠ 0}` (lines
4702–4706). That closure is exactly the domain `V(v)_m` of 4.4. Proposition 3.14 (lines 3414–3432)
takes `h_p` in `j_(p*) O^×` of `X ∖ supp(p)`, where `supp(p)` is the support of p as a section of
`M^gp`. So its domain is the open locus where p is zero in `M̄`, that is, where `z^p` is a unit, not
its closure. Take `V(v) = Spec k[x, y]/(xy)` and `z^m = x`. Then `V(v)_m` is the whole axis `y = 0`,
including the origin, while the domain of Proposition 3.14 is the punctured axis. This difference is
what both reviews list under source issues as the slip in Chan–Leung–Ma (2.11). Citing Proposition
3.14 for `V(v)_m` would bring that slip back.

## Small corrections and format notes applied

- **2a/C01.** In `sources.toml`, the entry `gross-siebert-log-degeneration-data-i` gains §§3–5,
  Theorem 3.22 (and its proof), Theorem 3.27, the paragraph after Definition 4.23, Definition 4.24
  and Theorem 5.2 (and its proof), and "4.4" in `cited_for`. I checked each at
  `gross-siebert-log-degeneration-data-i` lines 3690, 4102, 4702–4713, 4714 and 5051.
  `chan-leung-ma-fukaya-conjecture` gains Definition 2.2 (cited in 3.2; line 330) and (2.18)–(2.19)
  (lines 887 and 900, extending §2.4's range to (2.7)–(2.19)), and "3.2" in `cited_for`.
  Applying the same pattern to this round's new citations, `acgs-punctured-log-maps` names (C.5) and
  the paragraph after (C.7) under Appendix C, together with Definitions C.2 and C.7 and Propositions
  C.4 and C.9, which the README already cited. Keys, URLs, hashes and statuses are unchanged.
- **2a/N01.** Nothing to do in this package: it records two steps for the port, as pass a says
  (the Needs lines of 1.1–1.3 take `ConeComplexesAndSubdivisions §2.5`, and the unit's journal
  reference moves to the supplier's References).
- **2b/N01.** The route to density in 1.1 now names
  `TauCeti.Toric.Fan.isOpenImmersion_denseTorusι` for the case `R = ℂ`. It is an instance at
  `TauCeti/Geometry/Toric/Algebraic/Fan/DenseTorus.lean`, line 66: for a nonempty fan (`hΦ₀`), the
  zero-cone chart is an open immersion into `algebraicRealization`. That scheme is glued from
  `affineToricScheme`, the spectrum of the complex monoid algebra
  (`TauCeti/Geometry/Toric/Algebraic/AffineScheme.lean`, lines 137–140), hence the qualifier
  "for `R = ℂ`". `## Exact supplier contracts`, under From Tau Ceti, lists it. The Needs line is
  unchanged: for general R, the route's openness comes from WeilConjectures §6.2, which it already
  cites.

## The adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.4 Check, split nodal cubic | `y² = x²(x + 1)`, char ≠ 2; the same in char 2; any nodal cubic over k̄ | tangent cone `(y − x)(y + x)`, branches `y = ±x√(1 + x)` over the henselization, `G_Z = 1`, two arrows ray → quadrant, `\|Σ\|` = quadrant with both axes glued to one ray = cone over `S¹`; char 2: `(y + x)² = x³`, a cusp, excluded; k̄: `π₁ = 1` | true with the hypothesis | hypothesis added |
| 5.4 Check, non-split control | `y² = x²(x − 1)` over ℝ | singular points: `x = 0` only (`x = 2/3` gives `F = 4/27`); tangent cone `x² + y² = 0`; `G_Z = ℤ/2` swapping the axes; `\|Σ\| ≅ {0 ≤ a ≤ b}`, a cone over a segment | true | new Check |
| 5.4 Check, "generalized cone complex, not a cone complex" (split) | quadrant with two arrows from the ray | both boundary rays of the quadrant are identified with the ray in `\|Σ\|`, so the quadrant does not map injectively to `\|Σ\|`, and no presentation by the strata is a cone complex | true | none |
| 5.5 Check, split | framed types `(ι₁, id, u)`, `(ι₂, id, u)` | all `Aut_Σ` trivial (the quadrant: `G_Z = 1`; the ray: `Aut(ℕ) = 1`), so the framed types are the types: two types | true | reason replaced |
| 5.5 Check, non-split control | `u = (1, 1)`; `u = (1, 2)` | `(s, s) · (ι₁, id, u) = (ι₂, id, s u)`; for `(1, 1)` one type, `h(v′) = (a + ℓ, ℓ)` interior; for `(1, 2)` two orbits (listed above) | true for `s u = u`, as stated | control limited to fixed slopes |
| Layer 5 Examples | as the Checks | cone over `S¹` (split), cone over a segment (non-split) | agrees with 5.4 | updated |
| 4.4 locator for `V(v)_m` | `k[x, y]/(xy)`, `z^m = x` | after Definition 4.23: the axis `y = 0`, origin included; Proposition 3.14: the axis without the origin | the paragraph after 4.23 matches | locator changed |
| 1.1 route, `R = ℂ` | empty fan; fan of ℙ¹ over ℂ | empty fan: no `hΦ₀`, and the statement assumes Σ nonempty; ℙ¹: the zero-cone chart `𝔾_m` is open in ℙ¹_ℂ | true | name added |

The other Checks of 5.4 and 5.5 do not use the cubic (countably many points, `(𝔸¹, 0)`,
`(𝔸², xy = 0)`, the one-edge family, the punctured leg), so their values are unchanged.

## Suggested.lean

Unchanged this round. Elaboration, run from the content checkout:

    lake env lean packages/ToricLogarithmicAndTropicalGeometryDictionary/Suggested.lean
    Suggested.lean:84:8: warning: declaration uses `sorry`
    Suggested.lean:124:8: warning: declaration uses `sorry`
    exit: 0

I put `#check @name` for all five declarations (`fanRing`, `exists_fanRing_projections`,
`IsStrictlyConvexOnFan`, `localModelAlgebra`, `exists_localModel_centralFibre`) in one scratch file
and elaborated it once. Each elaborated type carries every binder of its README statement
(`hC : C.Finite`, the face condition, `Convex ℝ (⋃ σ ∈ C, ↑σ)`, `IsStrictlyConvexOnFan i C φ`, the
hypothesis on q). Nothing changed, and no declaration was added or removed.

## Checks

Dependency check:

    depcheck: 135 roadmaps, 654 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b); NormalizedLinksAndModelFunctions (#4796 at 2a6a106)
    sections: 0 finding(s) against d0da061a60fa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The new
name `TauCeti.Toric.Fan.isOpenImmersion_denseTorusι` was confirmed at the pin by hand, at the file
and line given above.

No gate failures were listed for this round.

## Beyond the filed text

- 5.4: the split hypothesis on the nodal-cubic Check, and a new Check for the non-split cubic
  `y² = x²(x − 1)` over ℝ. 5.4, the tropicalization, is not a numbered filed section.
- 5.5: the non-split control sentence in the nodal-cubic Check, which is itself an added Check
  beyond the two filed Checks of "Tropical map".
- 1.1: the route names `TauCeti.Toric.Fan.isOpenImmersion_denseTorusι`, which is also listed under
  From Tau Ceti.
- `sources.toml`: added locators (above). No new source.

## Doubts about the filed text

None new.

## For the maintainer

- No name that another roadmap cites changed. No layer or section id changed. The supplier addition
  (ConeComplexesAndSubdivisions §2.5, `additions/stacky-fans.md`) is unchanged, and so is
  `design/plan.json`.
- No new construction was added, so ownership was not re-examined.
- No suspicious instruction was found in the reviews.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Tropical map | 5.5 | corrected: C01 (FIX-DESIGN~3), carried. The two filed Checks are the same. Only the added nodal-cubic Check changed: a split hypothesis and a non-split control (2b/F01). |
| Local model of a toric degeneration | 4.4 | corrected: RT-ToricLogarithmicAndTropicalGeometryDictionary~1b/F01, carried. Only a locator changed: GS I, the paragraph after Definition 4.23 (2a/C02, 2b/C01). |
| Toric stack | 1.1 | corrected: F01 (FIX-PKG~2), carried. Only its route names a library declaration for `R = ℂ` (2b/N01). |
