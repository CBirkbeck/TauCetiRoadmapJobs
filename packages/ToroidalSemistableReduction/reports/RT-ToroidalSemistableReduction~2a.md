<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27973#issuecomment-7529446146 -->
Red team round 2 pass a (claude) of d691af0

Verdict: accepted

**Source independence:** 11 passages compared with 7 sources (0.1, 0.2, 1.1 and the route of 7.1 with `abramovich-karu2000`; 1.1, 2.3, 4.4 with `karu2000`; 0.3, 8.2 with `illusie-temkin2014-x`; 8.1 with `adk2013`; 7.1 with `kawamata1981`; 1.2 with `saito2004` and `abramovich-rojas1998`), none shared beyond formulas and constructions that can be written in one way; largest share `abramovich-karu2000`, 33 of about 125 locators; contents compared with `abramovich-karu2000` (§§1–8: toroidal morphisms, toroidal reduction, horizontal divisors, equidimensionality, Kawamata's trick, mildness, Cartier covering, combinatorial conjecture): independent, the roadmap's Layers 0, 3, 5, 6 have no counterpart there and toroidalization is last here, second there. `kkms1973`, `tsuji2019`, `yoshioka1995` could not be read.

**Research link:** The headlines are the semistable reduction theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), T. Saito's log smooth case (2004), weak semistable reduction of Abramovich–Karu (2000) and Illusie–Temkin (2014), and Karu's theorem (2000); Kollár–Nicaise–Xu (2018) and Adiprasito–Liu–Temkin (2019) build on them. Rests on the README's Summary and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction, not blocking. `packages/ToroidalSemistableReduction/README.md` (1545 lines)
and `packages/ToroidalSemistableReduction/Suggested.lean` (144 lines) were read in full. No Lean was run in this
pass; the elaborated types compared are the recorded ones for the file as it stands.

## Round 1 remarks at this head

Round 1 raised no finding; its small corrections and format notes are all applied, and none of the changes
introduces an error (each changed sentence was recomputed, table below).

- Pass a, C01 (Karu's form of 8.5): repaired. 8.5 now reads "Karu writes `X′ → X ×_B B′`, which need not be integral,
  and formal coordinates at closed points, and asks for proper morphisms; projectivity is the form of
  Abramovich–Karu, Conjecture 0.2, and is what the route gives" (lines 1310–1311); the module docstring and the
  docstring of `semistableReduction_relDim_le_three` say the same. Checked: `karu2000` lines 51–52 (proper),
  `abramovich-karu2000` lines 61–63 (projective).
- Pass a, C02 (connected Kawamata cover): repaired. 7.1: "B′ regular, projective and connected, hence integral (a
  connected component of a cover with the other properties again has them, p being open and closed)" (lines
  1083–1084); 8.5 route (b) takes the cover connected and derives integrality of the base change (lines 1331–1333).
- Pass a, C03 (predicate of projectivity): repaired. Contract: "It is the only predicate of projectivity at the
  pins; the constructions are more general …" (lines 1455–1459); module docstring lines 44–51.
  `CategoryTheory.CommMon.isProper_relativeProjToBase` and `AlgebraicGeometry.Scheme.IsProjectiveOver` opened at
  the pin (files `TauCeti/AlgebraicGeometry/RelativeProj/Proper.lean`,
  `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver.lean`).
- Pass a, C04 and pass b, C01 (surplus in the saturated-morphisms contract): repaired. The contract now asks for the
  stalkwise definition, "saturated morphisms being integral", and "for integral log smooth morphisms the equivalence
  of saturatedness with reduced fibres" (lines 1482–1486), which is what 4.3 uses; the plan's `needs` has the same
  three items.
- Pass a, N01 (`*Needs:*` of 6.4): repaired. "3.1, 4.4, 5.1, 5.2, 5.4, 6.1, 6.3" (line 1015); Layer 6 Dependencies
  "Layers 1 and 3–5" (line 1071).
- Pass a, N02 and pass b, C03 (fibre over a non-closed point): repaired. "a reduced divisor of
  `X ×_B Spec O_{B,b}` with strict normal crossings support …; for b closed the fibre is closed in X" (lines 700–702).
- Pass a, N03 (Check of 7.1): repaired, lines 1103–1105; recomputed (`2g′ − 2 = 2·(−2) + 2`, so `g′ = 0`).
- Pass b, C02 (Check of 8.4): repaired. "its characteristic maps are isomorphisms, f′ is strict and log smooth, hence
  étale, and a proper birational étale morphism onto the integral B′ is an isomorphism" (lines 1298–1300); B′ is
  regular, so the last step holds.
- Pass b, N01 (locator in 1.2): repaired. "as cited by T. Saito before Lemma 2.5 and by Abramovich–Rojas §1; Karu
  §1.1, printed p. 113, attributes the case of a one-dimensional base to it" (lines 271–272). Checked: `saito2004`
  line 547, `abramovich-rojas1998` line 209, `karu2000` lines 115–116.
- Pass b, N02 (two route citations): repaired. 6.3: "together form one subdivision, projective with the family of
  their convex functions (…; ConeComplexesAndSubdivisions §§4.1–4.2)" (lines 986–988), which matches §4.1 there
  (a conewise linear function is a compatible family on the cells); 4.1: "the pushout of log structures defining
  the ordinary log fibre product is then already integral … and, by 0.3, saturated" (lines 606–608).

## Findings

None.

## C01 — The local Kummer cover of 3.3 can be non-reduced in characteristic p, and step (5) of 8.2 closes it and dominates it by an alteration as if it were a variety

An implementer of 8.2, which makes no characteristic hypothesis, takes "each cover" `V′` of step (4), closes it in a
projective space over `S_1` and looks for "one projective alteration" dominating all of them (lines 1239–1242). In
characteristic p the scheme `V′ = V[s_1, …, s_r]/(s_i^{m_i} − t_i)` need not be reduced, so its closure is not a
scheme an alteration can dominate as written. Instance: k perfect of characteristic p,
`V = Spec k[x, y][1/y]`, boundary components `V(x)` and `V(y^p + x)` (both regular, disjoint on V, as in the second
Check of 3.3 with the exponent p), `m = (p, p)`. Then `x = s_1^p` and
`s_2^p − y^p − s_1^p = (s_2 − y − s_1)^p = 0` in `V′`, while `s_2 − y − s_1 ≠ 0` (V′ is free over V on the
monomials `s_1^a s_2^b`, `a, b < p`). Such exponents occur in 8.2: `m_ρ` is divisible by p for `t = x^p y`.
Nothing stated is false: 3.3 claims only that V′ is finite, flat, Kummer, with free characteristic monoids and
possibly not log regular, and steps (4) and (6) never use reducedness (the base change statement of 4.1 allows any
fine saturated base, and in step (6) the roots `s_i` pull back to S′ through the reduction). The smallest change:
in step (5) write "close an irreducible component of the reduction of each cover that dominates its component of
`S_1`", and add the instance above to the Checks of 3.3 beside "V′ need not be log regular".

## Verified sound

Counts: 3 declarations read and compared binder by binder with their recorded elaborated types and with README
4.4, 6.4, 8.5; 32 targets read (0.1–0.3, 1.1–1.3, 2.1–2.3, 3.1–3.3, 4.1–4.4, 5.1–5.4, 6.1–6.4, 7.1–7.3,
8.1–8.5); 27 source locators opened in 8 texts in this pass (the ten repaired or newly cited ones, and a fresh
sample: `abramovich-karu2000` Conjecture 0.2, Lemma 4.1, Remark 4.2, Lemma 5.2, the covering package and Lemma 5.6,
Definitions 8.1–8.2 and the table of contents; `karu2000` Conjecture 1.3, Definition 1.4, Conjecture 1.5, Theorem
1.6, §1.1; `illusie-temkin2014-x` §3.3.3, Remark 3.3.4, §3.6.1, Remark 3.6.2, Propositions 3.6.4–3.6.5, Remark 3.6.6,
Theorem 3.7 with proof, Remark 3.7.1; `adk2013` Theorem 1.1; `kawamata1981` Theorem 17, printed p. 262; `saito2004`
the sentence before Lemma 2.5; `abramovich-rojas1998` §1; `stacks` Tag 00R4); about 40 Checks recomputed (table below); 21 sibling
section citations read at the statement (ConeComplexesAndSubdivisions §§2.4, 4.1–4.4, 9.1, 10.1 with the standing
hypothesis of Layer 10, 11.1, 11.2; ToroidalEmbeddings §§5.3, 5.4, 7.1, 8.3; LocalUniformization §3.2;
SchemeAndStackFoundations §4.20; AdicCoefficientsAndComparisonsPartII §0.9; ResolutionOfSingularitiesCharacteristicZero
§§5.1, 5.2, 5.5, 5.6, 7.7), the others resolved by heading (StableReduction §§2.5, 4.1; AbhyankarLemma §0.2;
SchemeAndStackFoundations §§0.21, 4.13, 4.17); 14 pinned declarations found by name in the pinned Mathlib and Tau
Ceti (the blow-up, projectivity, regularity, modification, normalization, Dedekind and geometric-integrality names
of the supplier contracts).

Dependency check (output): `depcheck: 49 roadmaps, 193 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
Every supplier is on main or earlier in the merge order (LocalUniformization, ConeComplexesAndSubdivisions,
ToroidalEmbeddings); NormalizedLinksAndModelFunctions (later) and WeakFactorizationOfBirationalMaps (a package on
the board) are named as a consumer and as outside the scope only.

Headline theorems (README Summary): log smooth families over a discrete valuation ring (6.1), not statable (no log
structures at the pins); residue characteristic zero (6.2, 6.3), not statable as written (no predicate of projective
morphisms to a non-affine scheme), and its curve case 6.4, stated as `semistableReduction_curve`; weak semistable
reduction (8.3) and Abramovich–Karu (8.4), not statable (log and toroidal structures); Karu (8.5), stated as
`semistableReduction_relDim_le_three`; the combinatorial 2.2 and 2.3, not statable (cone complexes). Each absent
headline is named in the module docstring with what it lacks. No padding: one definition with a real body on
native carriers, needed by both theorems; no `example`, `set_option`, `lemma`, `#eval` or sorry'd data.

Policy: the pull request changes only the package folder; no number of a pull request, process word, machine path
or extraction line number in the README, the Lean file or the manifest; every target has a locator or is marked as
the roadmap's own route.

Declared gaps: `canonical-refinement-without-intersection` (ConeComplexesAndSubdivisions §10.1: Layer 10 there
does open with "T has the intersection property", and §10.1's statements restrict to faces and use the vertex order
only) and `saturated-log-morphisms` (CrystallineCohomology CR.5:log-algebra.2) stand with the same slug, supplier
and section in the plan and in the README; both are precise, and neither asks for what a supplier already states.

Ownership: the closest roadmaps (ToroidalEmbeddings, ConeComplexesAndSubdivisions, NormalizedLinksAndModelFunctions,
ToricWeakFactorization, AdicCoefficientsAndComparisonsPartII, SchemeAndStackFoundations) were compared by scope;
no second owner of Kawamata covers, weakly semistable morphisms, the lattice computation of fine saturated base
change, or the three Lean names. ConeComplexesAndSubdivisions §11.2 owns the semistable form over the half-line
for a slicing function and one c; 1.2 here adds horizontal rays and all multiples and cites it. Ownership was
checked against the open heads the worker holds and against main.

### Declarations and their context

`Suggested.lean` has no `variable` block; every hypothesis is a binder of its declaration.

| Declaration | README | Binders and conclusion compared | Result |
|---|---|---|---|
| `HasSemistableCoordinatesAt f x` | 4.4 | both stalks regular; `t : Fin m → 𝔪` spans the maximal ideal with `m = ringKrullDim`; `y : Fin l → 𝔪` independent in the cotangent space; `c i` nonempty, pairwise disjoint; `f^♯ t_i = ∏_{c i} y_j` | equal to the consecutive blocks of 4.4 after renumbering |
| `semistableReduction_curve` | 6.4 | k algebraically closed, characteristic 0; B integral, regular, separated, of finite type, of dimension 1; o closed; X integral; π surjective, separated, of finite type, smooth over the complement of o; conclusion B′ integral regular, f finite surjective, `f⁻¹(o) = {o′}`, I with support in the fibre, blow-up integral and regular, coordinates at every point over o′ | equal |
| `semistableReduction_relDim_le_three` | 8.5 | X, B integral, projective over k; f over k, surjective; generic fibre geometrically integral; `dim X ≤ dim B + 3`; conclusion B′ integral regular projective, h over k, surjective, finite over a nonempty open; X′ integral projective, g over k, an isomorphism over a nonempty open, `g ≫ snd` surjective, coordinates at every point | equal |

### The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `HasSemistableCoordinatesAt` | stalk a field (`m = 0`); `x ↦ x²` on the line; `y² − x²(x+1)`; a point mapped to a closed point of a curve | span of the empty family is the zero maximal ideal, `0 = dim`; `x² = y_1 y_2` needs two independent classes in a line, `x² = y_1` has class 0; f prime and in `𝔪²`; `f^♯ t = 0` is no product of nonzero elements of a domain | determines the object | none |
| `semistableReduction_curve` | `X = B = A¹`, `x ↦ x²`; cover `s² = t`; cover `s² = t(t−1)`; π not of relative dimension 0 with X not quasi-projective | `B′ = B` fails at 0 (previous row); `x² = s²` has two components and every blow-up centred in the fibre keeps both (the complement of the exceptional divisor is dense), so not integral; `k(x) ⊗ L` is a field, `t = u s²` with `√u ∉ L`, normalization unramified over o′, reduced; the blow-up form is global: composites by LocalUniformization §3.2 (Noetherian integral, no ampleness), normalization as the blow-up of `I_{o′}^N·ν_*O` (powers `s^{nN}ν_*O`, Rees algebra `ν_*O[s^N T]`) | true on instances; no vacuous witness | none |
| 6.4, choice of B′ | L the algebraic closure of `k(B)` in `k(X)` | g of valuation 1 at a place of L over `o_1` is no p-th power in L, and `−4` is a fourth power in k, so `T^{e′} − g` is irreducible over L | holds | none |
| `semistableReduction_relDim_le_three` | B a point; relative dimension 0, 1; W off the dominant component | `B′ = Spec k`, `m = 0`, regular modification in dimension ≤ 3; `l ≤ dim O_{X′,x} ≤ m`, singletons, étale, isomorphism; `l ≤ m + 1`; `g⁻¹(W) ≅ W ≠ ∅` forces `W ⊆ g(X′)`, which is the closure of the integral generic fibre | true on instances | none |
| 0.1 | `ℕ → P`, any P; `(1,0),(1,1)`; log diagonal | Kato's criterion solved by `a_3 = 0`, `a_4 = a_1 − a_2`, `b = b_1`; ray `(1,0)^*` positive twice; preimage of ℕ is `{a + b ≥ 0} ≠ ℕ²` | holds | none |
| 0.2 | `(2,1)`; `ℕ ⊕ ℤ/p`; lattice-points form of Abramovich–Karu, Lemma 5.2, against (iii) | value 2; `K[u]/(u^p − 1)`; on a regular image cell "lattice points onto lattice points" on every face is "primitive generators to primitive generators" | holds | none |
| 0.3 | route with a unit `t_i`; `x²`, `s²` | `n m_i − a_i = min v(p) ≥ 0` resp. `n⌈a_i/n⌉ − a_i ≥ 0`; `2(x − s) = 0` with `x − s` outside | holds | none |
| 1.1, 1.2, 1.3 | witness in `N^(2)`; `a + 2b`, `m = 1, 2`; `2a`; projection to the vertical part | generators `(2,0),(0,2)` of index 2; `N^(2) = 2ℤ × ℤ`, `N^(4)` of index 4, star at `(2,1)`: determinants 4, 4; `N^(2) = ℤ²`; induced lattice along p is `(⊕ℤv_i)^(cm) ⊕ ⊕ℤh_j`, the convention's formula | holds | none |
| 2.1, 2.2 | `(xy, y)`; `a + 2b` | image `⟨(1,0),(1,1)⟩`; `f(j v_σ) ∈ m_ρℤv_ρ ⇔ (m_ρ/m) ∣ j` | holds | none |
| 2.3 Checks | half-vector cone after the star at w; Karu's Example 5.1 | facets `a = 0`, `b = 0` simplicial, `c = 0`, `d = 0` with four rays: 1+1+2+2 cones per half, 12; determinants `½` for `⟨w,e₁,e₂,e₂+e₄⟩` and `⟨w,e₂,e₂+e₃,e₂+e₄⟩`; `w ↦ 2u₁ + u₂` | holds | none |
| 3.2, 3.3 | `x^a`, `t^d`; `x²y`, `s²`; `x(1+x)`, `s^p`; `x`, `y² + x`; `x`, `y^p + x` with `m = (p,p)` | `gcd(a,d) = gcd(a)` components; fibre `κ[w]/(w²)`; `(s−a)^p − (x+½)²`; `s_2 = ±y`; `(s_2 − y − s_1)^p = 0` | holds; last instance is C01 | C01 |
| 4.1, converse of the base change bullet | integral log smooth f with `v(t_1) = 2` at x | non-reduced along `D_v` in the fibres over the stratum `t_1 = 0, t_j ≠ 0`, which every neighbourhood of the image of x meets (going down for the flat `B → Spec ℤ[ℕ^r]`); so the converse uses all fibres, as stated | holds | none |
| 4.4 fibres over a curve | node of an irreducible fibre | `V(x_1)`, `V(x_2)` are two components of the fibre on a neighbourhood, hence traces of two global components | holds | none |
| 5.1 | `y(x^p − t) − π`; chart lemma at `r = 0` | parameters `π, y, x^p − t`, equation outside `𝔪²`; `π − T_0 ∉ 𝔪²` | holds | none |
| 5.4 | `x²y`; `x^p − p` | cokernel ℤ; `ℤ/p` | holds | none |
| 6.1, 6.2, 6.3 | `x²y = π`; `y² = π`; g with simple zeros on T | `ℤ × 2ℤ`, generators at height 2; two copies of `Spec R′`; `T^{e′} − g` Eisenstein at each o, `f⁻¹(o)` one point; projectivity of p is global (resolution, finite fine saturated base change, toroidal blow-up), not glued | holds | none |
| 6.4 Checks | `xy = t²`; `t = x²y` | chart `y = x t_1²`, `t = x t_1`; `y = w²`, `s = xw` | holds | none |
| 7.1, 7.3 | `P¹`, one point, `m = 2`; `P(1,1,2)` | genus 0; determinants 1, 1, 2; `e = (2,−1)` is 2 on `(1,0)` and 0 on `(−1,−2)`, `e′ = (0,−1)` is 0 and 2 | holds | none |
| 8.1 | `P¹ ⊔ {x_0}` | a point smooth over a curve is not flat | holds | none |
| 8.2 | field with trivial log structure; steps (5)–(6) with a non-reduced cover | geometric fibre log regular, normal; the route survives through the reduction | holds | C01 |
| 8.4, 8.5 | relative dimension 0 | étale, proper, birational onto a regular scheme: degree 1 | consistent | none |

## Not verifiable

- Every locator into `kkms1973`, `tsuji2019` and `yoshioka1995`: uncertified in the manifest; read only through
  the texts that cite them (T. Saito, Abramovich–Rojas, Karu, Illusie–Temkin).
- Whether SchemeAndStackFoundations' `Formal.DeJong.SemistableConditions` and `Formal.DeJong.IsStrictSemistablePair`
  are meant over every discrete valuation ring: the six `Formal.` names stand in that roadmap's README (§§4.17, 4.20)
  and in no pinned library; 5.2 reads its prose definition, which fixes no completeness. 5.2 was checked against that
  prose only.
- The locators of round 1 that this pass did not reopen (most of `saito2004`, `casalaina-martin2013`, `knx2018`,
  `abramovich2018icm`, `alt2019`) rest on the two round 1 passes.
- Elaboration: not run here.

Source independence: 11 passages compared with 7 sources (0.1, 0.2, 1.1 and the route of 7.1 with `abramovich-karu2000`; 1.1, 2.3, 4.4 with `karu2000`; 0.3, 8.2 with `illusie-temkin2014-x`; 8.1 with `adk2013`; 7.1 with `kawamata1981`; 1.2 with `saito2004` and `abramovich-rojas1998`), none shared beyond formulas and constructions that can be written in one way; largest share `abramovich-karu2000`, 33 of about 125 locators; contents compared with `abramovich-karu2000` (§§1–8: toroidal morphisms, toroidal reduction, horizontal divisors, equidimensionality, Kawamata's trick, mildness, Cartier covering, combinatorial conjecture): independent, the roadmap's Layers 0, 3, 5, 6 have no counterpart there and toroidalization is last here, second there. `kkms1973`, `tsuji2019`, `yoshioka1995` could not be read.

Research link: The headlines are the semistable reduction theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), T. Saito's log smooth case (2004), weak semistable reduction of Abramovich–Karu (2000) and Illusie–Temkin (2014), and Karu's theorem (2000); Kollár–Nicaise–Xu (2018) and Adiprasito–Liu–Temkin (2019) build on them. Rests on the README's Summary and the sources read.

## Source issues

- **Misprint** in karu2000 at Conjecture 1.3, printed p. 112: the source says the coordinates are at b and the morphism f is given by the formula; it should be at b′ and the morphism f′; affects nothing.
- **Misprint** in illusie-temkin2014-x at Theorem 3.7: the source says the new boundary is the preimage of W under a map g, and its proof makes the preimage of Z snc; it should be the preimage of W under the alteration h in both places; affects nothing.

## For the human reviewers

- Scope: the semistable reduction conjecture in every relative dimension is named only, not planned (README, Scope and ownership, last bullet); its proof is the 2019 preprint `alt2019`.
- Licence: `kkms1973`, `tsuji2019`, `yoshioka1995` are uncertified; `yoshioka1995` is an unpublished master's thesis, cited by attribution only (6.1).
- Licence: T. Saito is cited in the numbering of the preprint UTMS 2001-27 (`saito2004`), as the README's References say.
- Not tested: wording could not be compared with `kkms1973`, `tsuji2019`, `yoshioka1995`; every page number of Kempf–Knudsen–Mumford–Saint-Donat in the README comes through secondary sources.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d691af0ddad991a0702840ad302e35f4f9f0ca21", "job": "RT-ToroidalSemistableReduction~2a", "model": "fable", "worker": "chris-x26"} -->
