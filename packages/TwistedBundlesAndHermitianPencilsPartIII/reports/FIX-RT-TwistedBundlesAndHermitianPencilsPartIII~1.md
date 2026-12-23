# FIX-RT-TwistedBundlesAndHermitianPencilsPartIII~1: repair of red-team round 1 (passes a and b)

Two reviews of head 3fc6a2f: four findings (1a/F01–F03, 1b/F01), all P2. 1b/C01 is the same point as
1a/F01 and is settled with it. Files changed: `README.md` and the unit
`additions/dilatations-of-a-section.md`. `Suggested.lean`, `metadata.toml`, `sources.toml`,
`additions.json`, `design/plan.json` and the other two units are unchanged.

## RT-TwistedBundlesAndHermitianPencilsPartIII~1a/F01 (P2) — applied

Also settles 1b/C01. At the head of the open pull request that adds DivisorClassesOnSurfacesOverFiniteFields,
§5.2 is "Finiteness of Ш" and (R), (R₀) are defined in `### 10.6 The resolution statement`. Its
Check there says that in dimension one (R₀) holds through SchemeAndStackFoundations §4.13. Old → new:
"DivisorClassesOnSurfacesOverFiniteFields §5(b)" → "§10.6" in Conventions (iv) and in Scope and
ownership. These were the only two occurrences. The citation stays in prose, not on a `*Needs:*`
line, so it adds no edge. The depcheck below shows no new edge.

## RT-TwistedBundlesAndHermitianPencilsPartIII~1a/F02 (P2) — applied

Verified at the head of the DivisorClassesOnSurfacesOverFiniteFields pull request. J7 is §8.4, a
named input whose locators are OAI26TCD Lemma 3.1, Theorem 3.11 and §3.5.1 only. That README never
mentions "deformation", "compression" or "seven". The count is a fact about the formal library:
`instance exclusion` in BoundedGerbeExponent/UniformBound.lean takes `[ExpansionLaw] [PushLaw]
[Coding.Theorem] [MasterGap]` (OAI26lib line 60 of that file's extraction) and
`[Fld.Generic] [Carrier.Compression] [GeometricDeformation]` (line 72), which makes 4 + 3 = 7.
Assembly/TateSurface.lean supplies these seven terms (its extraction, lines 214–223).

Old → new: "That roadmap … gives the geometric deformation statement as its formal locator. It also
counts that statement among the seven inputs …" becomes "That roadmap states … J7 … as a named input
with the manuscript's locators (DivisorClassesOnSurfacesOverFiniteFields §8.4). In the formal library
the geometric deformation statement is one of the seven class hypotheses …, the compression statement
being another (OAI26lib, UniformBound.lean, instance exclusion; TateSurface.lean;
TwistedBundlesAndHermitianPencils §4.5, Checks)". The closing sentence is unchanged; it agrees with
§8.4.

## RT-TwistedBundlesAndHermitianPencilsPartIII~1a/F03 (P2) — applied

SchemeAndStackFoundations §4.13 on main assumes that the normalisation is finite. Finiteness is §0.20
(`finite_integralClosure_of_isSeparable`, `IsN1.of_isIntegrallyClosed`,
`isFinite_fromNormalization_of_isJapanese`). In step (3) of 19.2, "normalisation of S in U′ (§4.13)"
becomes: finite over S, because the integral closure of a normal Noetherian finite-type domain in a
finite separable extension is finite (§0.20); regular because it is normal of dimension 1 (§4.13).
§0.20 is added to the Needs of 19.2, to the Layer 1 Dependencies, to "Classes used" and to the
supplier contracts.

The same pattern appears in 17.5 (finiteness of the normalisation of a curve of finite type over k),
in Conventions (iv) and in the Scope sentence on (R₀). Each now cites §§0.20 and 4.13.

## RT-TwistedBundlesAndHermitianPencilsPartIII~1b/F01 (P2) — applied

Verified in OAI26lib at commit 25d68c0. Transport.lean has `{k : Type}` and `Scheme.{0}`, and so does
Bridge.lean (`move {k : Type}`). Echo, SproutExists, Hull, Sweep, Route, Travel and Dilation all work
in `Scheme.{0}` or `k : Type`. Filed Conventions (i) reads "Schemes are in universe 0".

Conventions (i) gains this sentence: the formal library states §§17–25 for fields and schemes in
universe 0; that case is a target beside the general one and follows from it by specialisation; the
status "proved in the collection's Lean development" refers to that case. Conventions (v) and
Provenance now say the same. No statement changes.

## RT-TwistedBundlesAndHermitianPencilsPartIII~1b/C03 (small correction) — disputed

The reviewer offered this as optional. Brief rule 5 asks for a declaration when the supplier's
sections carry signatures. Both suppliers sign only selected sections:

- AdicEtaleGeometry's `Suggested.lean` signs A1.0.0, A1.0.2, A1.1–A1.4 and A1.7. It does not sign
  A1.0.4, the unit that A1.17 refines, nor any of A1.5 and A1.8–A1.16.
- SchemeAndStackFoundations signs §§5.9–5.11 in Layer 5. It does not sign §5.5, §5.12 or §5.13.

So an unsigned unit at the end of each layer follows the supplier's own practice, as the reviewer
also notes for A1.17.

## RT-TwistedBundlesAndHermitianPencilsPartIII~1a/N01 (format note) — disputed

I tested the change on a scratch copy of the README: `SchemeAndStackFoundations §5.14` and
`EtaleCohomologyFoundations §F.2.8` written on `*Needs:*` lines. The section check printed
`UNRESOLVED: …:289: EtaleCohomologyFoundations §F.2.8: not in the README` and the same for §5.14 at
two lines, 3 findings in all. The supplier on main does not yet have the id, so at the package stage
the Needs lines keep the layer-and-title form. Routes, Dependencies and contracts keep the ids.

## Small corrections and format notes applied

- 1a/C01: the Check of 23.1 now calls the double planes "a flat family of … covers of the projective
  plane, not a family of sheets", because over the corner the roots ±√(−b) are not functions of b.
  It also says that the smoothness fairness asks of s fails near b = 0.
- 1a/C02 and 1b/C02: the h-descent route now has both halves. Torsion étale cohomology satisfies
  arc-descent, hence h-descent (PrismaticCohomology §2.0, on main). The criterion of
  ArcTopologyAndDescent §§1.3–1.4 then gives excision.
- 1a/C03: the AlgebraicModuliForArithmeticGeometryPartII §0.1 contract now says that nonnegativity
  holds on a regular integral proper curve, by its divisor formula, for the effective divisor of a
  nonzero regular section.
- 1a/N02 and 1b/C04: note only. The second of the three adders of SchemeAndStackFoundations §5.14 to
  merge renumbers its addition and its citations. No change here.
- 1a/N03: the §5.14 unit now names `TauCeti.AlgebraicGeometry.existsUnique_comp_affineBlowup_eq_iff`
  (checked at the pin, Blowup/Dilatation.lean:47) as the affine form of the comparison with MRR20
  Proposition 2.6. New letters e and W avoid a clash with the unit's a and Z.
- 1b/N01: process words removed. "filed status words" → "these status words"; "nothing was built"
  → "nothing in this roadmap rebuilds that proof"; "beyond the specification" → "stating a specified
  form at a greater generality"; "Statuses are carried as filed" → "The statuses are those of
  Conventions (v)". The sentence about main and the open pull requests becomes a statement of
  ownership.
- 1b/N02, applied differently. A Check's input is not a need, so the Needs line of 22.1 is unchanged.
  The LefschetzPencilsAndVanishingCycles §2.5 contract now reads "for 22.4 and for a Check of 22.1".

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 19.2 step (3), finite normalisation | S = ℙ¹, U = 𝔾_m, U′ the cover s ↦ s^n = t, n invertible | k(s)/k(t) separable of degree n; closure of k[t] is k[s], free of rank n; B = ℙ¹, f⁻¹(U) = 𝔾_m = U′ | finite, regular, étale over U | §0.20 cited |
| same | wrong variant: a non-Japanese DVR base (SSF §0.22) | closure not finite | excluded: S is of finite type over k | none |
| 17.5, finiteness | cusp y² = x³; nodal cubic | k[t] = k[t², t³]·1 + k[t², t³]·t, finite; node has 2 preimages | finite, regular, iso off the singular point | §0.20 cited |
| Conv. (i), universe 0 | 25.1 with k : Type versus k : Type 1 | formal `move {k : Type}` is the case u = 0; Type 1 is covered only by the general form | the status attaches to u = 0 | sentence added |
| Relation paragraph | count of hypotheses of `exclusion` | 4 (variable line) + 3 (instance line) = 7; Compression and GeometricDeformation are among them | true | rewritten |
| same | J7 against "no failure hypothesis, no fixed class, no cross, no orders" | J7 has (C_ℚ) fails, Gal-fixed α, cross H, clause (i) ord ≥ cn | the contrast holds | none |
| Conv. (iv), (R₀) at §10.6 | dimension 1; dimension 0 | Y = normalisation, an iso over U; Y = X | agrees with §10.6, Checks | id changed |
| h-descent remark | Bl₀𝔸² with E = ℙ¹ | H²(Bl) ≅ H²(E) = ℤ/n, since H^{>0}(𝔸²) = H^{>0}(pt) = 0 | matches excision | wording |
| 23.1 Check | z² = xy − b w² at corner x = y = 0 | z² = −b, roots ±√(−b) not polynomial in b; at b = 0 gradient (2z, −y, −x) vanishes at the origin; for b ≠ 0 the conic is nonsingular | true as reworded | reworded |
| AMAG II §0.1 contract | O(1), O(−1) on ℙ¹ | divisor [0], degree 1 ≥ 0; O(−1) has no nonzero section | true | clause added |
| §5.14 comparison | R = k[t, v], I = (t, v), e = t | R[I/t] = k[t, u]; a unique lift exists iff v ∈ t·O_W | agrees with the first Check of §5.14 | sentence added |

## Checks run

- Elaboration: `lake env lean <absolute path>/Suggested.lean`, run from the content checkout. No
  output, exit status 0. The file is unchanged and declares nothing, so the `#check` pass has nothing
  to compare.
- Dependency check: `depcheck: 86 roadmaps, 349 edges, 0 problem(s)`. No UPWARD or CYCLE line. The
  §10.6 and §8.4 citations of the later DivisorClassesOnSurfacesOverFiniteFields add no edge.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull
  request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); RankGapsOnThickCrosses
  (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartII (#7915 at ebd44f1)` and `sections: 0
  finding(s) against 4753833a3f21`.
- `roadmaps resolve` lists only the two ids this package adds (EtaleCohomologyFoundations §F.2.8,
  AdicEtaleGeometry §A1.17). No Lean name is unresolved.

## For the maintainer

- No name that other roadmaps cite changed. Ids are unchanged.
- DivisorClassesOnSurfacesOverFiniteFields is cited in prose only, at §§8.4 and 10.6 of its open
  head. If that pull request renumbers them again, these two prose citations follow.
- OAI26lib files read this round to check findings, without changing `sources.toml`:
  Assembly/TateSurface.lean, BoundedGerbeExponent/UniformBound.lean, SurfaceTate/Transport.lean, and
  SurfaceDeformation/{Bridge, Echo, SproutExists, Hull, Sweep, Route, Travel, Dilation}.lean. All are
  under the existing key at commit 25d68c0.

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| Conventions (i) | Conventions (i), (v); Provenance | reworded: the filed universe-0 case is carried as a target beside the one-universe form, and the "proved" status refers to it (1b/F01) |
| Conventions (iv) | Conventions (iv) | cited: (R₀) at DivisorClassesOnSurfacesOverFiniteFields §10.6, following the text from its filed id §5(b) to its present id (1a/F01); resolution of curves now cites SchemeAndStackFoundations §§0.20 and 4.13 |
| Owned elsewhere | Scope and ownership | cited: DCS §5(b) → DivisorClassesOnSurfacesOverFiniteFields §10.6 in prose (1a/F01) |
| §18 | 17.5 route and *Needs:*; Layer 1 Dependencies | same statement; the route adds SchemeAndStackFoundations §0.20 to the filed SSF §4.13 for finiteness of the normalisation (1a/F03, pattern) |
| §19 | 19.2 step (3) and *Needs:*; Layer 1 Dependencies | same statement; the route adds SchemeAndStackFoundations §0.20 to the filed SSF §4.13 (1a/F03) |
| Relation to DivisorClassesOnSurfacesOverFiniteFields | Scope and ownership, same heading | corrected: 1a/F02. Filed: "Its §7 states … the joint … and gives the geometric deformation statement as its Lean locator; its §11 counts that statement among the seven inputs of the exclusion term (AS:219), the compression statement being one of the 'four more' (AS:218)". Now: that roadmap states J7 at §8.4 with the manuscript's locators, and the count of seven is attributed to the formal library (UniformBound.lean, instance exclusion; TateSurface.lean) |

## Beyond the filed text

- The citations of SchemeAndStackFoundations §0.20 (19.2, 17.5, Conventions (iv), Scope, contracts)
  and of PrismaticCohomology §2.0 (Scope, h-descent remark).
- One comparison sentence in the §5.14 unit naming a pinned Tau Ceti declaration.

## Doubts about the filed text

None new.
