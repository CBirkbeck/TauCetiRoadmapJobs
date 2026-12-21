# FIX-PKG-RankGapsOnThickCrosses~2

Repair of the findings of REV-PKG-RankGapsOnThickCrosses (pull request #41289). Files changed:
`README.md`, `Suggested.lean`, `sources.toml`, `additions.json`, and eleven units under `additions/`
(one with a `.lean` file). `metadata.toml` is unchanged. `design/plan.json` is unchanged: its `gaps`
list is empty, and no unit answers a gap.

## F01 (P2) — applied

Old: Layer 0 (§§0.1–0.11) stated the general inputs here, and each unit named its natural home.
`Suggested.lean` declared `IsRegularAt`, `HasBound` and five regularity theorems. New: all eleven
units are supplier additions, Layer 0 is deleted, and every citation follows. The seven declarations
move to the AlgebraicModuliForArithmeticGeometry addition.

The rule is applied to every Layer 0 unit, not only the three the finding names, because each unit
named its home on main. The finding asks for this explicitly. The units, with their records in
`additions.json`:

| former | supplier, layer | id | unit file |
|---|---|---|---|
| §0.1 | SchemeAndStackFoundations, Layer 0: schemes and morphisms | 0.32 | `additions/finite-locally-free-direct-images.md` |
| §0.7 | same | 0.33 | `additions/universally-injective-diagonal.md` |
| §0.8 | same | 0.34 | `additions/frobenius-line-bundles-and-thickenings.md` |
| §0.2 | SchemeAndStackFoundations, Layer 2: sites and scheme cohomology | 2.26 | `additions/etale-integral-direct-images.md` |
| §0.3 | same | 2.27 | `additions/etale-godement-cochains.md` |
| §0.6 | same | 2.28 | `additions/divisor-sequences-and-nilpotent-euler.md` |
| §0.9 | same | 2.29 | `additions/top-cohomology-and-generically-bijective-maps.md` |
| §0.4 | AlgebraicModuliForArithmeticGeometry, Layer 1: projective parameter spaces | 1.8 | `additions/ample-line-bundle-regularity.md` and `.lean` |
| §0.5 | same | 1.9 | `additions/cohen-macaulay-negative-vanishing.md` |
| §0.11 | same | 1.10 | `additions/thickening-cohomology-detection.md` |
| §0.10 | HeightsRationalPointsAndObstructions, Layer 2: Adelic spaces and Brauer evaluation | 2.30 | `additions/twisted-module-direct-images.md` |

How the units were written:

- Each unit stands at the end of its layer under the next free id on main (content main 8c9484b). It
  has the form of that layer's last unit. It carries no record line.
- Each unit was trimmed to the supplier's voice. Each "natural home" paragraph is gone, and so is
  every citation of this roadmap's sections.
- The §2.27 route now uses Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale` for
  joint conservativity, and SchemeAndStackFoundations §§2.2 and 2.15 for Leray and the cohomology of
  a field. Before, it cited Stacks tags that neither README gives. Its structure-sheaf clause cites
  §0.12's *Scheme.isHenselization_strictLocalRing*.
- Every source locator a unit keeps is given either by this README or by the supplier's README:
  - StacksEtale Definition 03PO, Lemma 04C2 and Propositions 03QP and 04FZ: this README, Conventions
    (i) and (iii).
  - Stacks Lemma 59.33.1 (04HX): SchemeAndStackFoundations §0.12.
  - Nitsure Lemma 2.1(b), p. 10: AlgebraicModuliForArithmeticGeometry §1.5's sources.
  - LIE08 Lemma 3.1.3.5: HeightsRationalPointsAndObstructions §2.6a.
  - LIE08 Proposition 4.1.1.1: this README, §2.7's Locator line.

What this roadmap keeps:

- Its specialised applications stay: the cochain model and the bridge (Layer 2), the bounds on
  classes (§3.1), trades and motions (Layer 3), and Layers 4–7.
- Conventions (iii) now states where (EB) is proved: SchemeAndStackFoundations §§2.11 and 2.26 and
  EtaleCohomologyFoundations §F.0.4.
- The table "Where the inputs of each section are stated" maps each input to its supplier section.
- The Summary, Downstream consumers, Scope and ownership, Provenance and Exact supplier contracts
  were rewritten to match.
- The "Uniform regularity" headline left the headline list. It is now named under
  AlgebraicModuliForArithmeticGeometry in "The roadmap sits in Tau Ceti".

`Suggested.lean` states no declaration now. Every remaining headline is not statable at the pins,
and its docstring says why for each. It also says that uniform regularity is stated in the
AlgebraicModuliForArithmeticGeometry acceptance test. The seven declarations now live in
`additions/ample-line-bundle-regularity.lean` as
`TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces.{IsRegularAt, HasBound,
exists_generatingSections_of_isRegularAt, exists_isRegularAt_tensor, exists_isRegularAt_pullback,
exists_hasBound_pushforward, exists_hasBound_pushforward_iterate}`. The supplier's Suggested.lean
uses that namespace.

**Needs lines.** The package's section check writes only this README over content main and applies no
addition. A *Needs:* line that cites an added id is therefore a blocking UNRESOLVED line until the
port. The first run here produced 32 of them; one example is
`README.md:380: SchemeAndStackFoundations §2.27: not in the README`. So *Needs:* lines name each added
section by its layer and subject. An example is "SchemeAndStackFoundations Layer 2 (its section on
Godement cochains on the small étale site)". This is the form of PlanarPricesInPositiveCharacteristic.

Prose, Checks, the Dependencies paragraphs, the table and the contracts cite the ids. The Conventions
table gives every id, and a sentence there says the *Needs:* lines use this form. Three Needs lines
of the AlgebraicModuliForArithmeticGeometry and HeightsRationalPointsAndObstructions units cite the
new SchemeAndStackFoundations units, and they use the same form.

## F02 (P2) — applied

Old (§0.4 route): summands `L^{−c}`, `a ≤ c ≤ a + C′`, from sections of `M ⊗ L^{a+C′+e}`,
`0 ≤ e < d`. New (AlgebraicModuliForArithmeticGeometry §1.8 route): `C₀` at least (b)'s constant
and `(N + 1)d`; summands `a + C₀ ≤ c ≤ a + C₀ + d − 1`; kernel regular at `a + C″`; Check added.

This applies the review's suggested fix: two constants, with sections in degrees `a + C₀ + e` and
twists bounded by `a + C₀ + d − 1`. The route also says why the sections span from degree `a + C₀`
on: the Koszul multiplication is onto from `b + (N + 1)d`. The added Check computes the instance in
the adversarial table below. Because of F01, the fix sits in the supplier unit
`additions/ample-line-bundle-regularity.md`. No other passage had the pattern.

## Checks

- **Elaboration of `Suggested.lean`.** Command: `lake env lean
  <board>/packages/RankGapsOnThickCrosses/Suggested.lean`, run from `content/`. Exit 0 in about 7 s,
  with no message: no error, no warning and no `sorry`.
- **Elaboration of the supplier `Suggested.lean`.**
  - The tool's own `additions.apply_package` built the AlgebraicModuliForArithmeticGeometry file with
    the addition applied. That file was elaborated the same way, from a scratch copy.
  - Exit 0. The only messages are `declaration uses 'sorry'`: five for the supplier's own theorems
    and five for the added theorems.
  - The other two suppliers' `Suggested.lean` files are unchanged, since their units have no `.lean`.
- **Depcheck gate.** Output, verbatim: `depcheck: 65 roadmaps, 233 edges, 0 problem(s)`. No UPWARD or
  CYCLE line.
- **Sections gate.** Output, verbatim: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED
  and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Sections check of the suppliers with the units applied.** The three supplier READMEs were written
  by `apply_package` and checked the same way. Each gave `sections: 0 finding(s) against 8c9484b1fba1
  (CYCLE, UNRESOLVED and HELD block)`.
- **Additions check** (`additions.package_problems`, the package lane's check): `[]`. Every unit
  applies as a supplier addition at the end of its layer and keeps its id there. No renumbering is
  needed on main, and the README cites `<Supplier> §<id>` for each unit.
- **Signs** (`signs`): `signs: 0 problem(s)` on this README.
  - On the applied supplier READMEs, the only hits are pre-existing lines on main: one in
    AlgebraicModuliForArithmeticGeometry (a §1.6 citation after a singular `§`) and two in
    HeightsRationalPointsAndObstructions.
  - The same counts come from the unmodified READMEs on main. None of these lines is in an added unit.
- **Full gate on a scratch repository** (README, `Suggested.lean`, `metadata.toml`): `ok: true`, and
  every counter is 0 (latex, statement-hygiene, readme-ids-missing, private-paths, depcheck, gaps and
  the rest). It gave one note: `import Mathlib` imports all of Mathlib. That is never a finding, and
  the file declares nothing.
- **Sources** (`sources check`): `packages/RankGapsOnThickCrosses/sources.toml: 0 problem(s)`. Changes:
  - StacksEtale's locator is narrowed to 03PO, 04C2, 03QP and 04FZ, `cited_for = ["Conventions"]`.
  - LIE08 is now `cited_for = ["2.7"]`.
  - OAI26lib is now cited for Layers 1-7.
  - Nit05 is removed from References and from the manifest, because this README no longer cites it.
- **Citations** (`roadmaps resolve`). This was run before the Needs-line rewrite; that rewrite
  touched only *Needs:* lines. No Lean name was found nowhere. The cross-roadmap leads were exactly
  the added ids that no copy has: SchemeAndStackFoundations §§2.26–2.29 and
  HeightsRationalPointsAndObstructions §2.30.
- **`#check @name` comparison: done.**
  - All seven moved declarations were run through `#check @…` in a scratch copy of the supplier's
    `Suggested.lean` with the addition appended.
  - Each output was compared, after normalising whitespace and the namespace, with the elaborated
    signature of the same declaration in the old `Suggested.lean`. The old signatures are the
    `signatures.md` of this round's scratch.
  - All seven are identical. Every binder is kept: properness, `IsNoetherianRing`, `IsAmple`,
    finite and flat, `0 < q`, `0 < r`, `2 ≤ q`, the quasi-coherent and finite-type instances,
    `isFiniteLocallyFree`, and `∃ C` before the module, map or `n`.
  - The only change is the namespace, from `TauCetiRoadmap.RankGapsOnThickCrosses` to
    `TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry.ProjectiveParameterSpaces`.
- **Line length.** The mechanical replacements pushed 54 README lines past 100 characters; there were
  4 before. Those paragraphs were reflowed. The text is equal word for word, checked by comparing with
  whitespace normalised. A roadmap name and its `§` are never split, and only two table rows remain
  long.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| F02: twists of a regular resolution, `a + C₀ ≤ c ≤ a + C₀ + d − 1` (AMAG §1.8 route) | `ℙ¹_k`, `L = O(1)`, `d = 2` (sections `x², y²`), `N = 1`, `C₀ = 4 = (N + 1)d`, `M = O`, `a = 0` | `h⁰(O(4)) = 5`, `h⁰(O(5)) = 6`; summands 5×`O(−4)` and 6×`O(−5)`; `c ∈ {4, 5}`; the old range `0 ≤ c ≤ 4` misses `c = 5` | new range right, old wrong | Check added to §1.8 |
| Same: the sections of degrees `4, 5` and their products with `x², y²` span every degree `n ≥ a + C₀` | `n = 6` | `x^i y^{4−i}·x²` gives `x²y⁴, …, x⁶`; `x^i y^{4−i}·y²` gives `y⁶, …, x⁴y²`; together all 7 monomials of degree 6 | holds | none |
| §1.8 convention (no dimension shift) against AMAG §1.9's Checks | `ℙ²`, `M = O`; `ℙ¹`, `M = O(a)` | on `ℙ²`, `O` is regular at `−2`, since `H²(O(−3)) ≠ 0`; the statement needs `2 − C ≤ −1`, so `C ≥ 3`. On `ℙ¹`, `O(−a)` is regular at `a − 1`, and `H⁰(O(a + n)) = 0` iff `n ≤ −a − 1 = −(b + 2)` | consistent | none |
| §2.26 finite stalk formula over lifts with the same field | `Spec ℂ → Spec ℝ`, sheaf `ℤ` | 2 lifts (identity and conjugation); stalk `ℤ²`; counting points gives `ℤ` | holds | none |
| §2.26 needs algebraically closed fields | `k = 𝔽₃(t)^sep`, `f : Spec k(t^{1/3}) → Spec k` | no lift with field `k`, since `t` has no cube root in `k`; the product is `0` but the stalk is `ℤ`; with `k̄`, one lift and `ℤ` | the hypothesis is needed | none |
| §2.27 route after the citation change: Mathlib conservativity applies to `P(X)` | the hypotheses of `isConservative_pointSmallEtale` | it needs fields `Ω i : Type u` with `IsSepClosed` over `S : Scheme.{u}`, and `⋃ range = univ`. Algebraically closed fields are separably closed. Every point has a geometric point over an algebraic closure of its residue field, in `X`'s universe | holds | route cites the Mathlib lemma |
| §2.27 Godement complex over a point | `Spec k`, `k` separably closed, system `{id}`, sheaf `ℤ` | every term is `ℤ` and every coface is the identity; the differentials `Σ(−1)^i` are `0, id, 0, id, …`; `H⁰ = ℤ`, `H^q = 0` for `q > 0` | holds | Check kept |
| §2.28 divisor filtration | `ℙ²`, `D` a line, `n = 2` | `χ(O_D) + χ(O_D(−1)) = 1 + 0 = 1 = χ(O) − χ(O(−2))`; the wrong-sign twist gives `1 + 2 = 3` | holds | none |
| §0.32 dual of a direct image | `Spec k[s, t]/(s, t)² → Spec k` | `ω_f` is the `k`-dual of a 3-dimensional algebra with 2-dimensional socle, so it needs 2 generators and `ω_f ≇ O_X` | "dual of the direct image = direct image of the dual" fails, as the unit says | none |
| AMAG §1.10 detection | `ℙ²`, `M = O`, `X₄ = V(x⁴)`, `i = 1` | `h¹(O_{X₄}) = h²(O(−4)) = 3`; `h¹(O_{X₄}(1)) = h²(O(−3)) = 1`; `y` alone gives a map from dimension 3 to 1, not injective; `x, y, w` together are injective | holds | none |
| §2.29(c) top cohomology under a generic bijection | `ℙ¹`, `O(−2) → O` | `h¹(O(−2)) = 1 ≥ h¹(O) = 0`; `χ(O) − χ(O(−2)) = 2`, the length of the cokernel | holds | none |
| HRPO §2.30 weight kept under direct image | `n = 3`, `i = 2`, two-point étale cover | rank `1 → 2`; inertia acts by `ζ²`, not `ζ⁴ = ζ` | holds | none |
| The section check against added ids in Needs lines | this README with `<Supplier> §<id>` on Needs lines | 32 UNRESOLVED lines; 0 with the layer-and-subject form; the suppliers with units applied give 0 each | the id form blocks the package | Needs lines rewritten |

## Citation table

"Added" means the section is a unit of this package (`additions/<slug>.md`), at the end of the named
layer. "Main" means the section is on content main under the quoted heading.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (i) | StacksEtale Definition 03PO | source | yes: geometric points with algebraically closed fields | gives the locator that §2.27 keeps |
| Conventions (iii) | SchemeAndStackFoundations §§2.11 and 2.26; EtaleCohomologyFoundations §F.0.4 | §2.11 main ("Hilbert 90, … finite pushforward"); §2.26 added (`etale-integral-direct-images`); §F.0.4 main ("Étale topological invariance") | yes: finite exactness and integral base change (2.11); integral exactness, lifts, finite stalk formula, off-image vanishing, counit (2.26); universal homeomorphisms (F.0.4) | also gives StacksEtale 04C2, 03QP, 04FZ |
| Conventions, table of inputs | the eleven added sections; SchemeAndStackFoundations §2.11; EtaleCohomologyFoundations §F.0.4 | as in the F01 table; §2.11 and §F.0.4 main | yes, one row per input | the key to the Needs-line form |
| 1.2 (Checks and remarks) | AlgebraicModuliForArithmeticGeometry §1.8; SchemeAndStackFoundations §2.28 | added (`ample-line-bundle-regularity`, `divisor-sequences-and-nilpotent-euler`) | yes: polarised pairs; the divisor sequence for `x^m` | remarks, as before; not in Needs |
| 1.3 (remark, Check) | SchemeAndStackFoundations §0.34(e) | added (`frobenius-line-bundles-and-thickenings`) | yes: Frobenius of a smooth curve has rank `r` | as before |
| 1.4 | SchemeAndStackFoundations §§0.9, 0.29 and 0.34 | §0.9 main ("Limits of schemes …"), §0.29 main ("Scheme Frobenius"); §0.34 added | yes: spreading out; Frobenius; `F^*L ≅ L^{p^e}` and rank `p^{2e}` | Needs: §§0.9 and 0.29 by id, §0.34 by layer and subject |
| 2.1 | SchemeAndStackFoundations §2.27 | added (`etale-godement-cochains`) | yes: the functor `G` and `C⁰ = ∏ O^sh` | Needs by layer and subject |
| 2.2 | SchemeAndStackFoundations §2.27 | added | yes: Godement classes in `H¹(X, 𝔾_m)` | same |
| 2.3 | SchemeAndStackFoundations §2.27 | added | yes: 1-cocycles of `GL_I` are locally coboundaries | same |
| 2.5 | SchemeAndStackFoundations §§0.32 and 2.26 | added (`finite-locally-free-direct-images`, `etale-integral-direct-images`) | yes: lifts and stalk formula; the neutral direct image | same |
| 2.6 | AlgebraicModuliForArithmeticGeometry §1.8, §1.8(b) | added | yes: polarised pairs, bounds, generation | same |
| 2.7 | SchemeAndStackFoundations §§2.3, 2.15 and 2.27; AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20; HeightsRationalPointsAndObstructions §§2.6a and 2.30 | §2.3, §2.15, §§4.1–4.3, §4.20 and §2.6a main; §2.27 and §2.30 added | yes: torsors; the field comparison; the Godement δ-isomorphism; gerbes, bands and classes; twisted modules and their direct images | the Locator line gains LIE08 Lemma 3.1.3.5 and Proposition 4.1.1.1 |
| 2.8 | SchemeAndStackFoundations §2.26; EtaleCohomologyFoundations §F.0.4 | added; main | yes: unique lifts, and the bijection `P(X) → P(Y)` | |
| 2.10 | SchemeAndStackFoundations §2.27 | added | yes: projections between point systems induce the identity (*etaleGodement_pointSystem*) | |
| 3.1 | AlgebraicModuliForArithmeticGeometry §1.8 | added | yes: rules (b)–(f) | |
| 3.2 | SchemeAndStackFoundations §§0.33 and 2.28 | added (`universally-injective-diagonal`, `divisor-sequences-and-nilpotent-euler`) | yes: a section of a universally injective map is a nilpotent thickening; `χ` along a nilpotent ideal | |
| 4.1 | SchemeAndStackFoundations §0.34 | added | yes: the cartesian Frobenius square of (b) | |
| 4.2 | SchemeAndStackFoundations §0.34(b) | added | yes | |
| 5.1 | AlgebraicModuliForArithmeticGeometry §§1.8(c) and 1.9; SchemeAndStackFoundations §2.28 | added | yes: the tensor rule; negative vanishing; filtration of `dD` | |
| 5.2 | AlgebraicModuliForArithmeticGeometry §1.9; SchemeAndStackFoundations §2.28 | added | yes | |
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.8; SchemeAndStackFoundations §§0.32, 0.34 and 2.6 | §2.6 main ("Quasi-coherent cohomology"); the others added | yes | |
| 6.3 | AlgebraicModuliForArithmeticGeometry §§1.9, 1.10(b), 1.10(c); SchemeAndStackFoundations §§0.32, 0.34 and 2.28 | added (`thickening-cohomology-detection` and the others) | yes: detection by sections and along a finite flat cover | |
| 7.2 | AlgebraicModuliForArithmeticGeometry §1.9; SchemeAndStackFoundations §§2.5, 2.28 and 2.29(c) | §2.5 main ("Slice sites, Godement resolutions …"); the others added (`top-cohomology-and-generically-bijective-maps`) | yes: Grothendieck vanishing; divisor sequences; subframes | |
| Dependencies paragraphs, Layers 1–7 | the same sections as the Needs lines, by id | as above | yes | |
| Downstream consumers | SchemeAndStackFoundations §0.34 | added | yes | |
| Scope and ownership (with Provenance) | AlgebraicModuliForArithmeticGeometry §§1.5 and 1.8–1.10; HeightsRationalPointsAndObstructions §§2.6a and 2.30; SchemeAndStackFoundations §§0.9, 0.29, 0.32–0.34, 2.3, 2.5, 2.6, 2.11, 2.15 and 2.26–2.29; EtaleCohomologyFoundations §F.0.4 | §1.5 main ("Hilbert polynomials and regularity"); the rest as above | yes | |
| Exact supplier contracts | every supplier section above | as above | yes, one entry each, with "used in" | entries used only by former Layer 0 removed |
| Unit SchemeAndStackFoundations §2.27 | §§0.12, 2.1, 2.2, 2.5, 2.15 and 2.26 (own roadmap) | main ("Étale neighbourhoods and the henselization of a pair", "Pullback and higher direct images on sites", "Leray and Čech spectral sequences", 2.5, "Étale cohomology: Gabber, fields, limits, Hochschild–Serre"); 2.26 added | yes: strict henselisations; pull-back; Leray; Godement on spaces; no higher cohomology of a separably closed field | |
| Unit AlgebraicModuliForArithmeticGeometry §1.8 | SchemeAndStackFoundations §2.6 and Layer 0 (§0.32) | main; added | yes: Serre vanishing and finiteness; affine base change and projection formula | |
| Unit AlgebraicModuliForArithmeticGeometry §1.9 | SchemeAndStackFoundations §2.20 | main (`cm_serre_duality`) | yes: Serre duality on Cohen–Macaulay schemes | |
| Unit AlgebraicModuliForArithmeticGeometry §1.10 | SchemeAndStackFoundations Layers 0 (§0.32) and 2 (§2.28) | added | yes: fibres of finite flat direct images; divisor sequences | |
| Unit HeightsRationalPointsAndObstructions §2.30 | AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2; SchemeAndStackFoundations Layer 0 (§0.32) | main; added | yes: gerbes and bandings; ranks and projection formula | |

## For the maintainer

- **Collision with #4629.** The open pull request #4629 (an aggregate over many roadmaps) gives
  SchemeAndStackFoundations §§0.32–0.34 other units: G-rings under strict henselization; universal
  injectivity tested at closed points; weakly normal rings.
  - The ids here are the next free ones on main, as the rule asks.
  - The port matches records by slug and title, never by id. If #4629 merges first, `apply_addition`
    renumbers these three units, to 0.35–0.37 then. `rewrite_citations` then rewrites the id
    citations in this README.
  - The *Needs:* lines do not depend on the ids.
  - The other open SchemeAndStackFoundations revisions (#2450, #5447, #6898, #7182), the
    AlgebraicModuliForArithmeticGeometry ones (#3027, #7656) and the HeightsRationalPointsAndObstructions
    ones (#3027, #7284) add no unit after 0.31, 2.25, 1.7a or 2.29.
- **After the port**, the *Needs:* lines can take the id form, `<Supplier> §<id>`. The Conventions
  table gives each id.
- **Continuations at the target stage cite the old Layer 0.**
  - `packages/RankGapsOnThickCrossesPartII/target.md` cites Part I §§0.1, 0.2, 0.6 and 0.9. Its D3
    continues "Part I's 0.1–0.10" with its own §§0.11–0.13.
  - `packages/TwistedBundlesAndHermitianPencils/target.md` cites §0.3.
  - `packages/RankTestsAndBlockApproximationPartII/target.md` names Layers 0–7.
  - The map is: §0.1→SchemeAndStackFoundations §0.32, §0.2→§2.26, §0.3→§2.27, §0.4→AlgebraicModuliForArithmeticGeometry
    §1.8, §0.5→§1.9, §0.6→SchemeAndStackFoundations §2.28, §0.7→§0.33, §0.8→§0.34, §0.9→§2.29,
    §0.10→HeightsRationalPointsAndObstructions §2.30, §0.11→AlgebraicModuliForArithmeticGeometry §1.10.
  - Sub-letters are kept for §§0.4, 0.8, 0.9 and 0.11.
- **Ownership.** No roadmap on main states an étale Godement resolution, regularity for an ample
  line bundle with rank-independent constants, or direct images of twisted modules.
  - In the open pull requests, the only other étale use of Godement is KTheoryFiniteLocalFields's
    Thomason–Godement construction of étale K-theory, which is a different object.
  - A search of open pull requests for regularity with an ample line bundle finds nothing.
  - So each unit has one owner, its supplier.
- **Acceptance test.** This roadmap's `Suggested.lean` is empty of declarations now. The regularity
  headline's test is the AlgebraicModuliForArithmeticGeometry addition. It elaborates in that file
  with the supplier's own declarations and needs no new import beyond the five Tau Ceti modules it
  lists.
- **Scope of the edit.** Only files under `packages/RankGapsOnThickCrosses/` changed. Nothing was
  committed.
