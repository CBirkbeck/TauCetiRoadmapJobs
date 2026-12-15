# Repair report: FIX-RT-MinimalModelProgramDictionary~2

Reviews: `RT-MinimalModelProgramDictionary~2a` and `RT-MinimalModelProgramDictionary~2b`, both of
head 2dfe148. Files changed: `packages/MinimalModelProgramDictionary/README.md`,
`packages/MinimalModelProgramDictionary/Suggested.lean` and
`packages/MinimalModelProgramDictionary/sources.toml`. `metadata.toml`, `design/plan.json` and
`additions.json` are unchanged, and the package still makes no supplier addition.

## RT-MinimalModelProgramDictionary~2b/F01 (P1) — applied

0.4 (iii) old: "the conditions other than terminal and plt may be tested on its divisors". New:
log resolutions are defined (KOL97 1.1.3); lc or klt exactly when all coefficients of Δ_Y are ≤ 1
or < 1; for Δ = 0, canonical exactly when exceptional a ≥ 0 (KOL97 Cor. 3.13), routed via (iv).
Two negative Checks added.

## RT-MinimalModelProgramDictionary~2a/F01 (P2) — applied

8.1: Kollár's condition is now its own predicate. *ℚ-Gorenstein* means Kollár's condition plus,
locally on X, some ω^([N]) invertible (HP10 Remarks 2.2–2.3). Updated: (ii) and (iii) (N = 1), the
HP10 remark, and the product Check (K_(X₀) ℚ-Cartier). New negative Check: the cone of 2.4. Also
updated: the μ₂ Check of 8.2 (N = 2) and the 9.3 (c1) justification.

## RT-MinimalModelProgramDictionary~2a/C01 (small correction) — applied

9.4: the volume's intersection number on X_s had cited §1.7 alone, which is for integral V. It is
now the sum of (L_s^n·V) over the irreducible components V of the reduced, pure n-dimensional X_s,
which is the degree of c₁(L_s)^n ∩ [X_s].

## RT-MinimalModelProgramDictionary~2a/C02 (small correction) — applied

3.1: "is BCHM Lemma 3.6.3" became "follows from BCHM Lemma 3.6.3 (pp. 32–33) applied to
D = K_X + Δ, with the strict inequality of sense (a)". The lemma's dependence on the negativity
lemma is kept as a separate sentence.

## RT-MinimalModelProgramDictionary~2a/C03 (small correction) — applied

The clause is statable: the pinned Tau Ceti has `TauCeti.AlgebraicGeometry.projectiveLine`. New
`nodeVertex` (evaluation at 0) and `exists_vertex_fiber_iso_projectiveLine`: the fibre over the
vertex is k-isomorphic to ℙ¹_k. The same theorem gives F·ℓ = −1 with Tau Ceti's `intersectionNumber`.
README 2.4 (i)–(ii), Needs, contracts and docstring are updated.

## RT-MinimalModelProgramDictionary~2a/N01 (format note) — applied

6.4: r is now introduced. "Let r − 1 be the minimal number of generators of the R-module
H¹(U, L⁻¹)", and M is "a vector bundle of rank r" (VDB04 (3.10), Lemma 3.5.2).

## RT-MinimalModelProgramDictionary~2a/N02 (format note) — applied

9.1, third slc clause: added "This includes the hypothesis of 0.4 that its log canonical divisor
K_(X̄_i) + (D̄ + Δ̄)|_(X̄_i) be ℝ-Cartier (KOL23, the remark after Definition 11.11)."

## RT-MinimalModelProgramDictionary~2b/C01 (small correction) — applied

6.1, second Check: now "For odd m the threefold is singular along the surface x + y + z = t = 0;
for even m = 2j the equation is the square (x + y + z + t^j)², and the threefold is not reduced."

## RT-MinimalModelProgramDictionary~2b/N01 (format note) — applied

4.2 (ii) now says "Up to isomorphism of the models, this is the only run … that stops", with the
ray's contraction unique up to isomorphism under X (1.4 (ii)). 1.4 is added to the *Needs:* line and
the Dependencies of 4.2. The Summary says "the only run … that stops, up to isomorphism".

## Evidence and the pattern

**2b/F01.** Both witnesses were recomputed and hold:

- (𝔸², ⅔L₁ + ⅔L₂): the blow-up of the origin gives a = 1 − 4/3 = −1/3, and the identity is a log
  resolution. This agrees with KOL97 Corollary 3.12, which requires d_i + d_j ≤ 1 for canonical.
- (𝔸³, V(z) + V(z − xy)): blow up the x-axis. In the chart z = yz′ the transforms are y·z′ and
  y(z′ − x), and dz′, dz′ − dx, dy are independent. The triple point lies over the origin and gives
  a = 2 − 3 = −1.

BMP23 line 934 (p. 21) is the source sentence that the README copied the error from. The repaired
statement is KOL97 Corollary 3.13 (KOL97 line 845, p. 19), and (3.13.2) gives the Δ = 0 case.

Every use of (iii) falls under the repaired statement:

- the 0.4 cone Check: d = 2 canonical with Δ = 0, d = 3 lc;
- 0.5: A₁ and the C₂, C₃ quotients, all with Δ = 0;
- 2.5: (ℙ², L + ½C), lc, with coefficients 1, ½, ½, 1 on the two-blow-up resolution.

The definition of a log resolution sits in (iii), its only user. The other owner found,
MultiplierIdealsOfPairsAndPointSeparation §9.10a (b), is the characteristic-zero form. It is now
named as such in (iii), and the 0.4 *Needs:* line says it is used for that comparison.

**2a/F01.** HP10 Definition 2.1 assumes K_X is ℚ-Cartier (HP10 line 105). Remark 2.3 (lines
117–119) gives ω^([N]) invertible. The witness holds: the cone over (C₁, O(p)) satisfies Kollár's
condition (flat base change), but its class group Pic(C₁)/ℤ·p contains no multiple of K that is
Cartier.

The pattern was searched across the README for every use of "ℚ-Gorenstein": 8.1 (ii), 8.1 (iii),
the 8.1 Checks, 8.2 (the μ₂ Check and the A₁ Check), 9.3 (c1) and the 9.3 stable-curves Check
(N = 1). All are updated or still hold.

**2a/C03.** Elaboration showed that F·ℓ = −1 is also statable at the pins: Tau Ceti has
`TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber` and
`AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`. The old docstring
called F·ℓ = −1 "an ad hoc encoding", which was wrong at the pin. It is now a conjunct of the same
theorem, and the docstring no longer lists it as not statable.

## Checks run

- **Elaboration.** `lake env lean packages/MinimalModelProgramDictionary/Suggested.lean`, run from
  the content checkout, gives three `declaration uses 'sorry'` warnings (lines 83, 102 and 119) and
  no errors. Two missing Tau Ceti objects were built first, as the brief allows:
  `TauCeti.AlgebraicGeometry.Blowup.EffectiveCartier` and
  `TauCeti.AlgebraicGeometry.IntersectionNumber.Basic`. The build reported "Build completed
  successfully".
- **`#check @name`.** All eight declarations were elaborated in one scratch copy:
  `IsQFactorial`, `IsSmall`, `nodeRing`, `planeIdealSheaf`, `smooth_and_isSmall_blowup_plane`,
  `nodeVertex`, `exists_vertex_fiber_iso_projectiveLine` and `not_isQFactorial_node`. No binder is
  lost, and each type matches its README statement. The new theorem keeps `hj : j = 2 ∨ j = 3`,
  states the iso over k (`e.hom ≫ projToSpec = pullback.snd`), and states the intersection number of
  the inverse class of the exceptional ideal along `e.inv ≫ pullback.fst` as −1.
- **Dependency check** (the brief's command): `depcheck: 32 roadmaps, 128 edges, 0 problem(s)`. There
  is no UPWARD or CYCLE line.
- **Scratch gate** (package copied into a scratch repository): every counter is 0, result `OK`.
- **`roadmaps resolve`**: no cross-roadmap citation and no Lean name was found missing. Tau Ceti
  names are not checked by the resolver. All of them occur in the file that elaborated, except
  `AlgebraicGeometry.Scheme.IsSNCSupport`, which is already in the contracts at its file.

## Adversarial pass on new or changed statements

| statement | instances tried | values computed | result |
|---|---|---|---|
| 0.4 (iii) lc/klt | identity on (𝔸², ⅔L₁+⅔L₂); 2.5's (ℙ², L+½C) | coefficients ⅔ < 1, so klt, matching a(E) = −1/3 > −1; coefficients 1, ½, ½, 1 ≤ 1, so lc, matching a(E₂) = −1 | true |
| 0.4 (iii) canonical, Δ = 0 | cones over plane curves of degree d | a = 2 − d: d = 2 gives 0, canonical; d = 3 gives −1, not canonical, lc | true |
| 0.4 (iii) route, Δ = 0 | E over a regular Y | a(E, Y, 0) is an integer > −1 by (iv) with no boundary, so ≥ 0; then a(E, X, 0) ≥ a(E, Y, 0), since g^*Δ_Y ≤ 0 | true |
| new Check, canonical | (𝔸², ½L₁) as the wrong variant | coefficient ½ > 0 fails the "all ≤ 0" reading; the pair is canonical (KOL97 3.12: ½ ≤ 1) | discriminates |
| new Check, dlt | chart y = zy′ | z(1 − xy′); dz and −(y′dx + x dy′) independent on V(1 − xy′) | log resolution |
| 8.1 ℚ-Gorenstein | V(xy − z² − t); μ₂-quotient; cone of 2.4; stable curves | N = 1; N = 2 (σ² invariant); no N; N = 1 | true, cone excluded |
| 8.1 (ii) | base change T → S | ω^([N])_(X_T/T) = g_X^*ω^([N]), invertible where ω^([N]) is | true |
| 9.3 (c1) | nodal fibre; slc fibre of index r | ω_(X_s) invertible; N = r; flat with free fibre gives free by Nakayama | true |
| 9.4 volume | X_s two lines meeting at one point, L = ω_(X_s) | ω restricts to O(−2 + 1) = O(−1) on each line; the sum is −2 = 2p_a − 2, while a single component gives −1 | true |
| 6.1 Check, char 2 | m = 3; m = 4 | ∂_t = t² = 0 on t = 0 gives the surface; x²+y²+z²+t⁴ = (x+y+z+t²)² | true |
| 2.4 (i) fibre | ideal (x, y, z, w) in both charts | (x, uw, xu, w) = (x, w), so k[u]; (zv, y, z, vy) = (z, y), so k[v]; glued by u = 1/v | ℙ¹_k, reduced |
| 2.4 (ii) F·ℓ | exceptional ideal on ℓ | generators x, z with x = v·z; h⁰ = 2, so O(1); O(F)|ℓ = O(−1), χ − χ(O) = 0 − 1 = −1 | −1 |
| `nodeVertex` | generator xy − zw | eval 0 gives 0·0 − 0·0 = 0 | real body, no sorry |

## For the maintainer

- **New Lean names:** `TauCetiRoadmap.MinimalModelProgramDictionary.nodeVertex` and
  `TauCetiRoadmap.MinimalModelProgramDictionary.exists_vertex_fiber_iso_projectiveLine`. No other
  roadmap cites this package's names.
- **New imports:**
  - `TauCeti.AlgebraicGeometry.Blowup.EffectiveCartier`
  - `TauCeti.AlgebraicGeometry.IntersectionNumber.Basic`
  - `TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveLine.Basic`

  The first two had no olean at the pin and were built by `lake build` of those modules.
- **Layer guide.** The guide now notes that a Check of 8.1 uses a cone of 2.4, and the 8.1 *Needs:*
  line has "for the Checks only, 2.4". This is not an edge to another roadmap.
- **Source issue, confirmed.** BMP23 p. 21 (after Definition 2.28) excepts only the terminal and plt
  conditions. Canonical with a boundary and dlt must be excepted as well. The README now says so in
  0.4 (iii).
- **`sources.toml`.** The KOL97 locator gains "1.1.3, p. 4" and "Corollary 3.13, p. 19", with a
  matching `cited_for` entry. Printed pages were read from the running heads (KOL97 lines 144–145
  and 804–805).
- **Ownership against open work** was checked for "log resolution" on main and in the READMEs of the
  34 open pull requests listed in the brief.
  - On main, MultiplierIdealsOfPairsAndPointSeparation §9.10a (b) is the characteristic-zero form,
    and (iii) now names it. ResolutionOfSingularitiesCharacteristicZero defines no log resolution.
  - Among the open pull requests, NormalizedLinksAndModelFunctions uses log resolutions of an ideal
    (a principalization, a different object). It is later in the merge order, so it is not cited.
