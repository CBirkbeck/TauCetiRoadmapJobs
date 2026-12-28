<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48244#issuecomment-8139648794 -->
Red team round 1 pass a (claude) of 7ed615f

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (Stacks, OAI26TCD, OAI26lib docstrings), none shared beyond statements of a dozen words; largest share OAI26lib, 35 of 45 locators; contents compared with OAI26lib (a folder tree, not a table of contents: Layer 1 draws on two folders, Layer 3 on three): independent. BLR90 was not readable.

**Research link:** Layers 2 and 3 supply the Néron model, Tamagawa numbers and `q^χ(B, Lie 𝒜)` of the Birch–Swinnerton-Dyer formula over global function fields, whose rank and leading-coefficient statements Kato and Trihan (2003) give assuming one primary part of Ш finite; README Summary and OAI26TCD §1.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline (the classes of Néron models, identity models and base tools) is carried by the OpenAI collection, read at NeronModels/Spec.lean, NeronModels/Identity.lean and GlobalFunctionFields/Spec.lean; this meets published mathematics, personal mathematics and importance. Field: arithmetic geometry, mathematics. Background refereed: Bosch–Lütkebohmert–Raynaud, Springer 1990 (not opened).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Four small corrections, three format notes and one question for the
author, none blocking. Every stated result was instantiated on degenerate cases and recomputed (table
below); every cited section of another roadmap was opened and states what is used; every Tau Ceti and
Mathlib declaration named was found at the pins; the three supplier additions were read as statements and
their routes followed step by step.

## C01 — The H-projective and H-quasi-projective morphisms have an owner that the README does not name

The Conventions (the bullet "Projectivity", lines 95–103) define H-projective and H-quasi-projective
morphisms afresh, and "Scope and ownership" (lines 922–925) lists them among what is left to named
roadmaps but names only ResolutionInPositiveCharacteristic, as the roadmap whose bodies `Suggested.lean`
restates. ResolutionInPositiveCharacteristic does not define them: its §8.1 takes them from
StableReduction §2.9, "H-projective and H-quasi-projective morphisms", a section that the open pull
request adding ResolutionInPositiveCharacteristic adds to StableReduction (pull request 7690, at its head
`TauCetiRoadmap/StableReduction/README.md`, heading `### 2.9`; main's StableReduction stops at §2.8).
That section also proves the three facts this README re-derives from the Stacks project: clause (a)
(H-projective implies Tau Ceti's `IsProjective`), clause (b) (composites, used in the first route of
§1.1(d)(i), line 273) and clause (c) (over `Spec R`, H-projective is `IsProjectiveOver`, used for "`π` is
projective over the field `k`, hence H-projective", line 271, and for "Let `A ⊆ ℙⁿ_K`" in the route of
§2.2(b)(3)). A reader looking for the owner of the notion is sent to a roadmap that only consumes it.
The smallest change: in the Conventions bullet and in the scope bullet, name StableReduction §2.9 as it
stands at the head of the pull request of ResolutionInPositiveCharacteristic (already a supplier here
through §§8.1 and 9.2), and cite its clauses (b) and (c) beside the Stacks lemma in the route. No stated
result changes.

## C02 — `exists_place_card_residueField_gt` is the special case of `exists_closedPoint_card_residueField_gt` that the README itself says it is

§1.1(d)(ii′) ends "Statement (ii) follows: it is the case of a base, every nonempty open of which contains
the generic point" (lines 250–251). In `Suggested.lean` both are stated with `sorry`. The first follows
from the second by taking `Y = X`, `g = π` (of finite type, `π` being smooth and proper), `V = U` and
`y₀` the generic point, which lies in every nonempty open of the irreducible `X` and is not closed because
`X` has dimension one (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(a)). As an acceptance test the
first asks an implementer for nothing beyond the second. Delete `exists_place_card_residueField_gt` from
`Suggested.lean`; the README keeps (ii) as the filed statement, said to follow from (ii′), exactly as it
does now. (If it is kept, the module docstring should say that it is the filed form and a corollary.)

## C03 — The finiteness step in the route of §1.1(d)(ii′) is a pinned Tau Ceti theorem in universe 0, which the README does not name

The route (lines 258–264) proves that the closed points with `#κ(y) ≤ pⁿ` are finite in number by
embedding residue fields in the field of `p^(n!)` elements and counting points with values in it. The
pinned Tau Ceti has this for schemes of universe 0:
`AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq` in
`TauCeti/AlgebraicGeometry/ArithmeticZeta.lean` says that for `X : Scheme.{0}` quasi-compact and locally of
finite type over `Spec ℤ` and `q ≠ 0`, the set of points with residue field of `q` elements is finite. A
scheme of finite type over a finite field is of finite type over `ℤ`, so the set in the route is the
union of these sets over `1 ≤ q ≤ pⁿ`. The README makes no claim that the library lacks it, so nothing
is false; but an implementer is not told that half of the route exists. Name the declaration in the route
and under "From Tau Ceti" (it covers universe 0; the route as written is still what the statement in
universe `u` needs).

## C04 — "Quasi-projective" is used for what the cited definition calls H-quasi-projective

The Conventions say a morphism "is *quasi-projective* if it factors as a quasi-compact immersion
`Y → ℙⁿ_S` over `S`, that is, H-quasi-projective (Stacks, Definitions 29.44.1 (01W8) and 29.41.1 (01VW))".
Definition 29.41.1 has two parts (Stacks line 4237 and line 4239 of the Morphisms chapter): part (1) calls
`f` quasi-projective when it is of finite type with an `f`-relatively ample invertible sheaf, and part (2)
defines H-quasi-projective. The README's word is the second notion, and the Conventions say so; but the
Summary, §2.2(b)(2) and §2.3 then write "quasi-projective" alone, with a locator at which that word means
something else. A reader holding the Stacks definition reads clause (2) as the weaker statement. Either
write "H-quasi-projective" where the word carries a statement (the Summary's first headline, §2.2(b)(2),
§2.3(b)–(c)), or keep the short word and cite part (2) of the definition explicitly in the Conventions.

## N01 — Three `*Needs:*` lines name the added supplier sections by layer and description

§2.2, §2.3 and §3.4 cite "NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on …)" and
"Layer 2 (its section on …)" where the Dependencies paragraphs, the routes and the contracts give §1.12,
§2.10 and §1.13. Once the units stand in the supplier, the `*Needs:*` lines should carry the ids, so that
one section, not a layer, is cited.

## N02 — §3.4 names two sections of other roadmaps that its `*Needs:*` line omits

§3.4(b) names AbelianSchemesAndArithmeticModuli §A1.3 and the Comparisons name
DivisorClassesOnSurfacesOverFiniteFields §10.4; both are comparisons, neither is a route input. The
contracts list them for §3.4; the `*Needs:*` line and the Layer 3 Dependencies paragraph could list them
as used by the comparison only.

## N03 — The hypothesis `hv` of `neronModel_existsUnique_extend_dvr` follows from `hφ`

At the generic point the stalk is a field, its maximal ideal is `0`, and `0` cannot generate the nonzero
maximal ideal of a discrete valuation ring; every other point of a base is closed. The binder is harmless
and matches the README's "every place `v`"; no change is needed.

## Questions for the author

- Is the hypothesis (R₀)_k needed for the truth of §2.2(b)(2), or only for the route recorded? I recall
  that Bosch–Lütkebohmert–Raynaud, §6.4, Theorem 1, proves that a smooth group scheme of finite type over
  a Dedekind scheme is quasi-projective (relatively ample sheaf), and over a base `X`, which is projective
  over a field, that would give an immersion into some `ℙⁿ_X`. I could not open the book (it is recorded
  as uncertified), so this is a question and not a remark: if the locator bears it out, clause (2) holds
  without (R₀)_k, and the scope sentence "does not treat quasi-projectivity of Néron models over a general
  Dedekind base" would be the place to say that the unconditional statement is known and where. The filed
  text makes the clause conditional, and the package carries it as corrected by the design review's F01;
  nothing here asks for a change of status.

## Verified sound

**Adversarial pass (values computed on each side).**

| statement | instances tried | values | result | change |
| --- | --- | --- | --- | --- |
| §1.1(a) end maps `ι_e`, coefficient formula | `a = T + T⁻²` at `∞`; `T·T⁻¹` at both ends; reduction `ℤ → 𝔽_3` of `2T − T⁻¹` | `ι_∞(a) = T⁻¹ + T²`, coefficient of `T²` is `1` = coefficient of `T⁻²` in `a`; `ι_e(T)ι_e(T⁻¹) = T^{±1}T^{∓1} = 1`; `2T⁻¹ − T ↦ 2T⁻¹ + 2T = ι_∞(2T + 2T⁻¹)` | holds | none |
| §1.1(b) ends of the line; Tau Ceti `infinity` is the end `0` | `p = 2`; pin: `infinitySection = Spec(eval 0) ≫ polynomialChartι R 1`, `torusInclusion = Spec(toLaurent) ≫ polynomialChartι R 1` | places of degree one: `T = 0, 1, ∞`, ends `{0, ∞}`; the zero of the chart-1 coordinate is `[0 : 1]`, the coordinate is `T`, so `infinity` is `T = 0` | holds | none |
| §1.1(c) over-covers | identity cover, torus minus `T = 1`; Frobenius `T ↦ T^p` | pull-back of the torus along the identity is the torus ≠ torus minus a point, so the square is not cartesian; Frobenius: preimage of torus is torus, derivative `pT^{p−1} = 0` | holds | none |
| §1.1(d)(i) covers étale over the torus | `B = Line_p`, `U` torus and `U = X`; `E : y² = x³ − x` over `𝔽_3` with `x` | identity works; `x` ramifies over the roots `0, 1, 2` and `∞`, of which `1, 2` lie in the torus | holds; negative control correct | none |
| Lemma (no place of degree dividing `n` in the torus) | `ℙ¹`, `x = T`, `n = 1`, places of degree 1 and 2; `n = 0`; `x` with a pole at `v` | `a^p − a = 0` for `a ∈ 𝔽_p` (end `0`); `α^p − α ≠ 0` for `α ∈ 𝔽_{p²} ∖ 𝔽_p`; `AS_0 = 0`; a pole of `x` contradicts integrality of `x` over `O_v` (`x^{pⁿ} − x − y = 0`, `y ∈ O_v`) | holds | none |
| §1.1(d)(ii), (ii′) | `Y = Spec 𝔽_q`; `Line_2`, torus, `n = 1`; `n = 0` | one closed point with `q` elements, no non-closed point, conclusion fails for `pⁿ ≥ q`; `T² + T + 1` has `#κ = 4 > 2`; for `n = 0` every closed point has `#κ ≥ p > 1` | holds | C02, C03 |
| §2.2(a) mapping property, `c_v` | `𝔾_(m,X)` with `T = X`; nonsplit `I₅`; `(ℤ/2)_X`; `𝔾_a`; `A = Spec K` | `Γ(X, O)^× = k^×` misses nonconstant `t`; Frobenius `−1` on `ℤ/5` fixes `{0}` only, orbits `{0},{1,4},{2,3}`: `c_v = 1`, 3 components over `κ(v)`, 5 geometric; `c_v = 2`; `c_v = 1`; Néron model `X`, `c_v = 1` | holds | none |
| §2.2(b)(3) abelian over an open set | constant `E₀ × X`; `A = Spec K` | `U = X` in both | holds | none |
| §2.2(b)(4) points over a DVR with `φ(m_v)R = m_R` | `R = O_v`; `R = Ô_v`; `R` the integers of `K_v(√ϖ)`, split `I₁`, `p` odd; `F ⊇ K^{1/p}` | identity: sections over `Spec O_v`; completion allowed; ramified: `v_R(q) = 2`, class of `√ϖ` has valuation `1`, odd, lies on the non-identity component of `ℤ/2`, not in the image; `ϖ` a uniformiser of `R` has no `p`-th root in `F`, so `K^{1/p} ⊄ F` and `F[x]/(x^{p^m} − ϖ)` is Eisenstein, a field | holds; hypothesis needed | none |
| Regularity of `φ` in the route of (4) | closed fibre; generic fibre | `R/m_R` over perfect `κ(v)`; `[K : K^p] = p` from `dim Ω¹_(K/𝔽_p) = 1`, `K^{1/p^m} = K(ϖ^{1/p^m})` (both of degree `p^m`) | holds | none |
| Cube clause in §2.2(c) | pull back the seven-term cube along `(x, y, −y)` | `x^* − (x+y)^* − (x−y)^* − 0^* + x^* + y^* + (−y)^* = 0`, `0^*L` trivial for rigidified `L` | gives the stated identity | none |
| §2.3(b)–(c) identity models | constant `E₀ × ℙ¹`; split `I_n` at one place; `(N, id)` with a disconnected fibre; an open subgroup strictly inside `N⁰` | `G = N`, cokernel `0`; index ≤ `n`; `N` not good; fibrewise open and closed in a connected fibre, so equal | holds; `G` determined | none |
| `exists_identityModel` (Lean) | finite-index clause, extension clause, lifting clause read against (b) | finitely many `t` with `σ = t·(g ≫ i)` is finiteness of `N(X)/G(X)`; `C` = generic fibre of `H`; `e' ≫ j^*i = e` forces `j^*G = j^*N`, true since `j^*N ≅ H` has connected fibres | as README | none |
| §3.4(c) `χ` and volumes | `𝔾_m`; vector group of `O(1)` on `ℙ¹`; `E₀ : y² = x³ − x` over `𝔽_3`; `μ_p`; `(ℤ/2)_X`; trivial group, `E = ∅` | `χ = 1 − g`, `vol_v = (q_v − 1)/q_v`; `χ(O(1)) = 2`, `χ(O(−1)) = 0`, volume `q²`; `#E₀(𝔽_3) = 4`, `vol_v = 4/3`, `3·(4/3)² = 16/3`; `(1 + bε)^p = 1`, `vol_v = 1/q_v`, `ω` of rank 1; `Lie = 0`, `vol_v = 2`; `1` | holds | none |
| Addition §1.12 (regular base change) | identity of `O_(S,s)`; ramification index 2 with split Tate curve | localisation; `R/m_sR = R/m_R²` not reduced, component group `ℤ/n → ℤ/2n` not onto | holds; regularity needed | none |
| Addition §1.13 (Lie bundle) | `𝔾_m`; finite étale group; vector group of `L`; `μ_p` over `𝔽_p` | rank 1; `Lie = 0`; `ω = L^∨`, `Lie = L`; `e^*Ω¹` of rank 1 against relative dimension 0 | holds | none |
| Addition §2.10 (finite index) | good reduction everywhere; split Tate curve over a complete DVR, `ord(q) = n`; `S = Spec K` | `T = ∅`, index 1; `K^×/(R^× q^ℤ) ≅ ℤ/n = Φ(κ)`; `T = ∅` | holds | none |

**Counts.** Declarations of `Suggested.lean` read: 11 (4 definitions, 7 theorems), each compared, in its
elaborated form, with its README statement; no section variable is lost (every binder is in the signature).
README sections read: 4 (§1.1(a)–(d), §2.2(a)–(d), §2.3(a)–(c), §3.4(a)–(c)) and 3 supplier units.
Checks recomputed: 35 (README 28, supplier units 7), none false, none vacuous. Locators verified: Stacks 5
of 5 (Morphisms, Lemma 35.12 at Stacks line 3148, Definition 41.1 at line 4233, Definition 44.1 at
line 4637, Lemma 44.7 at line 4697; Groupoids, Lemma 6.3); OAI26TCD 4 of 4 (§1.2 on p. 2 at OAI26TCD
line 52; §13.2.1 on p. 64 at line 3170; Definition 13.6 and Lemma 13.7 on p. 65 at lines 3215 and 3226,
the quasi-projective product at line 3247); OAI26lib: all 35 files of the provenance section found, the
declarations named in it found in 12 of them (NeronModels/Spec, Definition, Identity, Volume;
GlobalFunctionFields/Spec, Line, Window, Tools, Finite; LaurentSeries/Defs; LieAlgebras/Bundle;
AbelianVarieties/DualSpec), the three closed terms in Assembly/BirchSwinnertonDyer.lean with the arguments
the README says (OAI26lib file Assembly/BirchSwinnertonDyer.lean lines 120–124, 157–160, 189–191), and
only the fields `mul` and `cube` of the class of the dual used by the Néron construction. Pinned
declarations: the 28 Tau Ceti names and the 15 Mathlib names of the routes and contracts that I searched for were all found with the namespaces written.

**Headline theorems and padding.** Headlines: covers étale over the torus; places and closed points of
large degree; Néron models over a base, clauses (1)–(4); identity models. All statable ones are stated;
clause (1) is NeronModelsAndSemistableAbelianVarieties §1.9 (`DedekindExistence` in that roadmap's
acceptance test) and the module docstring says so; Layer 3 has definitions only and the docstring says
so. Padding: C02. No stand-in, no `True`, no sorry'd data, no `set_option`, `theorem` throughout.

**Ownership.** `H-projective`: C01. The pinned library has no Néron model over a Dedekind base beyond
the mapping-property API (`TauCeti/AlgebraicGeometry/Neron/`: mapping property, model, group law, smooth
base change, gluing), so clauses (3), (4) and the identity model are not there. The supplier on main has
no section stating §1.12, §1.13 or §2.10: its §1.10 is étale base change only, its §1.11 and
AbelianSchemesAndArithmeticModuli §A1.3 give the Lie bundle for Néron models and abelian schemes only,
its §6.4b has the component embedding over rings of integers of number fields only. No other board
package or open pull request adds these ids to the supplier (the two sibling packages that add to it add
other layers). No sibling cites this roadmap, so no cycle passes through the siblings it cites.

**Supplier citations of the `*Needs:*` lines.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1(b) | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (open head) | yes | bases, places |
| 1.1(c) | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | clause (c): windows, covers |
| 1.1(d) | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | (a) finite closed sets, Jacobson, dimension one; (c) proper surjective maps are covers, finitely many points in a finite local ring |
| 1.1(d) | PadicDifferentialEquationsAndRigidCohomology §RD.5.6 | yes (main) | yes | geometrically reduced projective of pure dimension `n`, finite fields allowed, `f(D) ⊆ H`, étale off `H` |
| 1.1(d) | SchemeAndStackFoundations §0.8 | yes | yes | `etale_coordinates` |
| 1.1(d) | AlgebraicCurves §12G | yes | yes | output (i), extension from a dense open into a proper target |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | `X` integral Noetherian regular of dimension one |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes (open head) | yes | groups over a field; abelian varieties are Tau Ceti's and projective |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§1.1–1.5 | yes (main) | yes | mapping property, marked models, extension, uniqueness, group law |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§1.8–1.10 | yes | yes | abelian schemes are Néron models; existence over connected Dedekind schemes; restriction to opens |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes | yes | rational points of the component group are the Galois-fixed components |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 (base change along regular maps) | the unit this package adds, §1.12 | yes | N01 |
| 2.2 | SchemeAndStackFoundations §§0.8, 0.9, 0.21, 4.13 | yes | yes | `flat_over_dedekind`, `generic_fibre_spreading`; `spreading_out_models`, `finite_presentation_limits`; regular maps; regular against smooth over a perfect field |
| 2.2 | DerivedDeRhamCohomology §0.23 | yes | yes | `[k : k^p] = p^(dim Ω¹)` |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4, 10.6 | yes (open head) | yes | `c_v`; Néron models and `c_v(M)` of the statement file; (R₀) over fields in `Type` |
| 2.2 | ResolutionInPositiveCharacteristic §§8.1, 9.2 | yes (open head) | yes | (R₀)_k; clause (c), models over a curve |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A1.5, A3.2 | yes (main) | yes | cube for rigidified bundles over any base; `[n]` finite locally free |
| 2.3 | GroupSchemesOverABase §0.2 | yes (main) | yes | `exists_identityComponent`, base change, quasi-compact |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §2.1 | yes | yes | the open identity model over a connected Dedekind scheme |
| 2.3 | NeronModelsAndSemistableAbelianVarieties Layer 2 (finite index of sections) | the unit this package adds, §2.10 | yes | N01 |
| 2.3 | SchemeAndStackFoundations §0.8 | yes | yes | `rational_point_component` |
| 2.3 | ResolutionInPositiveCharacteristic §8.1 | yes | yes | (R₀)_k, for the last sentence of (c) |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | bases |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | Lie algebra by dual numbers |
| 3.4 | StableReduction §0.1 | yes (main) | yes | `Ω_{X/S}` over a non-affine base with base change |
| 3.4 | SchemeAndStackFoundations §§0.8, 2.5, 2.6, 3.8 | yes | yes | étale coordinates; `noetherianSpace_vanishing`; finiteness over a proper Noetherian base; `invariant_differentials` |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes | yes | rank and affine chart for Néron models |
| 3.4 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle of a smooth group scheme) | the unit this package adds, §1.13 | yes | N01 |
| 3.4 | FunctorOfPoints §5.1 | yes (main) | yes | affine case: tangent vectors are derivations |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §4.5 | yes | yes | `Lie 𝒜`, `χ(B, Lie 𝒜)` |
| unit 1.12 | SchemeAndStackFoundations §§0.9, 0.15, 0.21 | yes | yes | limits; Néron–Popescu; regular maps |
| unit 1.13 | SchemeAndStackFoundations §§0.8, 2.5, 2.6, 3.8 | yes | yes | as for 3.4 |
| unit 1.13 | StableReduction §0.1 | yes | yes | base change of `Ω¹` |

**Supplier additions.** Three units, each at the end of its layer with the next free id (Layer 1 ends at
§1.11, with §1.9a between; Layer 2 at §2.9; no bare-sign citation of 1.12, 1.13 or 2.10 in the supplier).
Each is in the supplier's generality (a connected Dedekind scheme; any base for the Lie bundle), carries a
needs line, no record line and no gap wording, and its statement follows from the sections it cites by
the route written. No gap remains in the package.

**Dependency check.** `depcheck: 179 roadmaps, 1075 edges, 0 problem(s)`.

**Section check.** `sections: 0 finding(s)` (citations of the four roadmaps not on main read against the
heads of the open pull requests that add them).

**Policy.** The pull request changes only the package folder (README, `Suggested.lean`, the three units,
`additions.json`, `metadata.toml`, the package report). No pull-request number, process word, machine
path or source line number in the README, the Lean file or the units.

Filed text: 4 sections compared (§§1–4 of board issue 45398, with the three additions (A1)–(A3), the
conventions and the end goal); departures: none. The rows `corrected: F01` for §2(b), §2(c) and §3(c)
were checked against that finding of the design review (clause (2) could not stand without (R₀); clauses
(1), (3), (4) have complete routes) and are no departure; the filed citations of AbelianDualityAndLifting
are carried as notions stated here, that roadmap being a filed target with no design.

Source independence: 14 passages compared with 3 sources (Stacks, OAI26TCD, OAI26lib docstrings), none shared beyond statements of a dozen words; largest share OAI26lib, 35 of 45 locators; contents compared with OAI26lib (a folder tree, not a table of contents: Layer 1 draws on two folders, Layer 3 on three): independent. BLR90 was not readable.

Research link: Layers 2 and 3 supply the Néron model, Tamagawa numbers and `q^χ(B, Lie 𝒜)` of the Birch–Swinnerton-Dyer formula over global function fields, whose rank and leading-coefficient statements Kato and Trihan (2003) give assuming one primary part of Ш finite; README Summary and OAI26TCD §1.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline (the classes of Néron models, identity models and base tools) is carried by the OpenAI collection, read at NeronModels/Spec.lean, NeronModels/Identity.lean and GlobalFunctionFields/Spec.lean; this meets published mathematics, personal mathematics and importance. Field: arithmetic geometry, mathematics. Background refereed: Bosch–Lütkebohmert–Raynaud, Springer 1990 (not opened).

## Not verifiable

- BLR90, §1.2, Definition 1, p. 12 (the Néron mapping property): the book is recorded as uncertified and
  was not read; the locator is the one NeronModelsAndSemistableAbelianVarieties §1.1 gives.
- That steps (ii)–(iv) of the formal library's construction of the model `Y` prove what the outline of
  §2.2(c) says: the files exist and their declarations are named correctly, but nothing was built and the
  proofs were not followed; the README gives this route the status T2 and says so.
- The elaboration of `Suggested.lean` was not rerun (no Lean command is given for this pass); each
  declaration's elaborated type was compared with the README statement instead.

## Source issues

- none

## For the human reviewers

- **Licence.** `neronModel_existsUnique_extend_dvr` in `packages/NeronModelsAndHeights/Suggested.lean` has the binder block for `R`, `F`, `φ` and the ideal hypothesis of the field `dvr` of the class `Neron` in OAI26lib, NeronModels/Spec.lean (repository openai/math; the manifest records Apache-2.0).
- **Not tested.** BLR90 could not be read: the wording of the mapping property in §2.2(a) was not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7ed615f7e3ad90ec11e2c8c5d79fee98b3443e22", "job": "RT-NeronModelsAndHeights~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
