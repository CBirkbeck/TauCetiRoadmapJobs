# Review of TwistedBundlesAndHermitianPencils (pull request #7673 at 825b153)

**Verdict:** needs_changes

Source independence: 13 passages compared with 3 sources: KLE05 (Remark 5.25, Theorem 6.3, Proposition 6.12); OAI26TCD (Lemma 3.1 with display (3.1), Definitions 3.2–3.3, Theorem 3.11); and the OAI26lib files the README names (SurfaceTate/Exclusion.lean, BoundedGerbeExponent/UniformBound.lean, KummerCohomology/Strong.lean and Birational.lean, FinitelyGeneratedFields/Generic.lean and GenericProof.lean, SurfaceStrongProof.lean). None is shared beyond formulas and standard names. OAI26lib has the largest share of locators, by file and declaration name. Contents compared with OAI26TCD §3 and with OAI26lib's folders: independent. Layer 0 and Layers 2–3 have no counterpart in either source's section order, and Layer 4 splits the library's Exclusion file into 4.1–4.5 by concept.

Research link: Layers 4–5 restate, in the roadmap's own terms, the surface reduction of OpenAI (2026), The Tate conjecture for divisors in positive characteristic (Lemma 3.1, Theorem 3.11), toward the Tate conjecture for divisors over finite fields (Tate 1965) and, through DivisorClassesOnSurfacesOverFiniteFields, the Birch and Swinnerton-Dyer formula over global function fields. Layer 0 rests on Kleiman (2005), The Picard scheme, §§5–6. This rests on both texts, read, and on the README's Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests for headlines 5.1–5.3 and Layer 4's notions, carried by github.com/openai/math (OAI26lib, declarations read). Field: arithmetic algebraic geometry. Layer 0 cites KLE05 (arXiv math/0504020, read; book venue unverified). No cited author is this pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the placement of a filed section, a licence, and an unchecked edition). They are in the section of that name at the end and do not change the verdict.

**Summary.** One blocking finding. Filed §6 (classes carried by cochain gerbes, the bridge to pointed gerbes, and the relative-gerbe addition) is still not carried. When that omission was settled earlier, the reason given was that its supplier was not in the merge order, and it now is. The mathematics of Layers 0–5 and of the two supplier additions held up on every instance I computed. The two Lean files elaborate with `sorry` as the only warning, and every cited supplier section and source locator I opened states what the README uses. Two small corrections concern the pull request's description.

## R01 (P2) — Filed §6 is not carried, and the reason it was settled no longer holds

Re-raised: F01 (the second package review's finding on the omitted cochain-gerbe layer, which its repair settled as not actionable).

That repair gave two reasons. First, RankGapsOnThickCrosses "is neither on main, nor an open pull request, nor in the merge order". Second, the accepted design moved §6 to Part IV. The first reason now fails: RankGapsOnThickCrosses has been added to the merge order ahead of this roadmap, and its package has since been accepted at package review. The second reason does not by itself justify dropping filed statements. Part IV is a filed target with no text, and it is not in the merge order.

Why it matters. The filing asks this part for §6(a)–(d):
- classes and pair classes carried by cochain gerbes along a root datum, with their existence and uniqueness, products and pullbacks;
- the Kummer reading of their Brauer images;
- the triviality of a pair class along the closed subscheme, and the vanishing of carried classes when a generic line exists;
- the bridge to pointed μ_n-gerbes;
- the classification of gerbes neutralised along a closed subscheme, as an addition to AlgebraicModuliForArithmeticGeometry.

Once this pull request merges, no roadmap in the repository states any of these. A contributor looking for them finds only a deferral to a part with no text, which the README's rule "Be definite about scope" forbids.

How I know. `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md:1028-1040` lists the material as "outside this roadmap". It places it "on the cochain model of RankGapsOnThickCrosses, in TwistedBundlesAndHermitianPencils, Part IV, a planned continuation". The README has no Layer 6, and the ids 6.1–6.5 are unused. RankGapsOnThickCrosses has no folder on main and no open pull request, but the merge order now places it before this roadmap, so it merges first.

Smallest repair:
- Add a Layer 6. State filed §6(a)–(d) there as 6.1–6.4 and the bridge as 6.5.
- Add the relative-gerbe classification as a new section at the end of a layer of AlgebraicModuliForArithmeticGeometry.
- Cite the sections of RankGapsOnThickCrosses that carry its filed §2(a)–(b), (g) and (h). That roadmap's pull request is open before this one merges.
- Replace lines 1028–1040 by a pointer to Layer 6.

If the filers decide instead that §6 belongs to Part IV, that decision is theirs to record on the filing, and this finding then closes.

## C01 — The description's Dependencies paragraph introduces a list that is not there

A reader checking prerequisites from the description finds the sentence "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." It is followed by two general sentences and then "Validation:". So the description names none of the roadmaps the README relies on.

Repair: list them:
- AlgebraicModuliForArithmeticGeometryPartII
- DeligneWeightsAndPurity
- EtaleCohomologyFoundations
- EtaleDualityAndPerverseSheaves
- GroupSchemesOverABase
- MotivesAndAlgebraicCycles
- PurityForFlatCohomology
- SchemeAndStackFoundations
- WeilConjectures, which is cited for comparison only.

All of them are on main. Alternatively, drop the sentence.

## C02 — The description does not say that a filed section is left out

The description presents the roadmap as the first part of the filed series. It does not say that filed §6 is not carried or where it is meant to go (R01). A human reviewer comparing the description with the filing cannot see the departure.

Repair: add one sentence saying where filed §6 lives, whichever way R01 is resolved.

## Verified sound

| section | claim tested | instance | computed | holds? |
|---|---|---|---|---|
| 0.1 | a fixed power m of a numerically trivial L is an n-th power, n invertible | Enriques surface Y, L = ω_Y | Pic Y ≅ ℤ¹⁰ ⊕ ℤ/2, ω_Y the torsion class; m = 2 works and m = 1 fails for n = 2 | yes |
| 0.1 | m = 1 when Pic⁰ is divisible and the Néron–Severi group is torsion-free | elliptic curve over ℂ | Pic⁰ = E(ℂ) divisible, NS = ℤ | yes |
| 0.1 | "numerically trivial" is needed | O(1, −1) on ℙ¹ × ℙ¹ | degree 0 on the diagonal, 1 on a fibre; an n-th power of a power m only if n divides m | yes |
| 0.1 route | Br of Spec H⁰(X, O_X) vanishes | finite product of local Artinian k-algebras with k algebraically closed | strictly henselian, so Br = 0 | yes |
| GroupSchemesOverABase §4.10 | [n] surjective and étale for n invertible | 𝔾_a with [p]; [p] on 𝔾_m; μ_p with [p + 1]; ℝ^×/(ℝ^×)² | zero map; purely inseparable; an isomorphism; cokernel ℤ/2 off the algebraically closed case | yes, all five Checks |
| 1.1 | right-hand term is the n-torsion of Br, not Br/n | Spec ℚ_p, n = 2 | Pic = 0, H²(ℚ_p, μ₂) = ℤ/2 = Br(ℚ_p)[2], while Br(ℚ_p)/2 = 0 | yes |
| 1.1 | inclusion is not a transition map | ℙ¹, μ_ℓ ⊂ μ_(ℓ²) | c₁(O(1)) of trace 1 goes to a class of trace ℓ in ℤ/ℓ²; ζ ↦ ζ^ℓ keeps trace 1 | yes |
| 1.2 | the limit is not any level | Spec ℝ, ℓ = 2 | H²(ℝ, μ_(2ⁿ)) = ℤ/2 for n ≥ 1, transitions zero, limit 0 = T₂ Br(ℝ) | yes |
| SchemeAndStackFoundations §2.26 | the colimit differs from the limit | ℙ¹ over ℂ | colimit ℚ_ℓ/ℤ_ℓ, limit ℤ_ℓ | yes |
| 1.2(c) | finite generation needs the finiteness hypothesis | Spec ℂ(t), i = 1 | H¹(ℂ(t), ℤ_ℓ(1)) = lim ℂ(t)^×/ℓⁿ contains a free ℤ_ℓ-module with one generator per t − a, a ∈ ℂ | yes |
| 1.3 | κ kills only the saturation of c₁(Pic) | Enriques, ℓ = 2 | c₁(ω_Y) a nonzero torsion element of H²(Y, ℤ₂(1)); T₂ Br(Y) = 0 | yes |
| 1.3 | finite generation is needed | ⊔_ℕ ℙ¹_ℂ | Pic = ∏ ℤ, H²(−, ℤ_ℓ(1)) = ∏ ℤ_ℓ; elements of the ℤ_ℓ-span of c₁(Pic) have coordinates in a finitely generated subgroup of ℤ_ℓ, so the span is proper | yes |
| 2.3 | orthogonality to one class is not enough | ℙ¹ × ℙ¹, matrix [[0, 1], [1, 0]] | (a − b)·(a + b) = 0, (a − b)·a = −1 | yes |
| 2.4 | dimension of W | E × E′ with Hom(E, E′) = 0 | b₂ = 6, ρ = 2, dim W = 4 = rank T_ℓ Br | yes |
| 2.4 | eigen-lift for [m] | abelian surface | [m]^* = m² on Λ²H¹ | yes |
| 3.1 | flatness is needed | closed point Spec ℂ → ℙ¹_ℝ | Br(ℝ) = ℤ/2 pulls back nonzero to ℙ¹_ℝ (real point), dies in Br(ℂ) = 0 | yes |
| 3.2 | isomorphism over a dense open is needed | Spec ℂ → Spec ℝ | finite flat, Br(ℝ) → Br(ℂ) not injective | yes |
| 4.1 | F_n^* is not the geometric Frobenius action | ℙ¹ over 𝔽̄₂, model ℙ¹_(𝔽₂), n = 1, ℓ = 3 | F₁^* O(1) = O(2), so F₁^* c₁ = 2·c₁ in ℤ/3; ν₁^* fixes c₁; F₁^* ∘ ν₁^* = 2 = p; the geometric reading gives 1 ≠ 2 | yes |
| 4.1 | the germ, not the map, is canonical | Spec k ⊔ Spec k, models 𝔽_p ⊔ 𝔽_p and 𝔽_(p²) | F₁ = id against the swap; equal for even n | yes |
| 4.2 | n = 0 must be excluded; eigenvalue pⁿ is forced | surface over 𝔽̄_p | ν₀ = id; F_n^* has eigenvalues of absolute value pⁿ on H² (Riemann hypothesis), so "F_n^* x = x ⇒ x = 0" is empty | yes |
| 4.3 | relative groups | ℙ¹, Z = {0, ∞}, m invertible | H⁰ = 0, H¹ = coker(ℤ/m → (ℤ/m)²) = ℤ/m, H² ≅ H²(ℙ¹) = ℤ/m | yes |
| 4.3 | m invertible is needed | ℙ¹ over 𝔽̄₂, m = 2 | Artin–Schreier gives H¹ = H² = 0, so H²(X, Z) = 0, H¹(X, Z) = ℤ/2 | yes |
| 4.4 | B must not depend on t; b ≥ 1 | any pair | ℓᵗ kills H²(X, Z; ℤ/ℓᵗ) | yes |
| 4.4 | ℓ = char k is uninformative | any pair | only root datum of order 1, H²(X, Z; ℤ/1) = 0 | yes |
| 4.5 | matches the library's interface | SurfaceTate/Exclusion.lean, UniformBound.lean | fields of `Exclusion` and `Bound` as stated; `instance exclusion` has seven class hypotheses | yes |
| 5.1 | the correction term has the wrong weight | F_n^* on H¹(Z, ℚ_ℓ(1)), Z a curve | absolute value p^(n/2) ≠ pⁿ | yes |
| 5.2 | unconditional cases | ∅, Spec k, disjoint union of curves | T_ℓ H²(−, 𝔾_m) = 0 | yes |
| 5.3 | the norm step is needed | non-split quadric over 𝔽_q | invariants spanned by a + b = c₁ of the norm of O(1, 0); a alone is not defined over 𝔽_q | yes |

- Seeded sample: 15 sections (0.1, 1.1, 1.2, 1.3, 2.1, 2.3, 2.4, 3.1, 3.2, 4.2, 4.3, 4.4, 4.5, 5.2, 5.3) read against their sources and suppliers. The KLE05 locators (Remark 5.25 p. 51, Theorem 6.3 pp. 52–53, Proposition 6.12 p. 57) and the OAI26TCD locators (Lemma 3.1 p. 18, Definitions 3.2–3.3 p. 19, Theorem 3.11 p. 21) match the pages. The OAI26lib file and declaration names exist at the pinned commit.
- Lean: `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/Suggested.lean` and `TauCetiRoadmap/GroupSchemesOverABase/Suggested.lean` elaborate with `sorry` as the only warning. `surjective_zsmul_id` and `etale_zsmul_id` state what §4.10 says. The docstring's reasons why 2.2, 2.4 and 5.1–5.3 cannot be stated are right: the Kummer sequence at the pins lives on the big site, and nothing compares the torsor-class H¹ with `Sheaf.H`.
- Library names: every Mathlib and Tau Ceti name the README cites exists at the pins. `frameTorsorClassEquiv` was confirmed in the source text, because its module is not built locally.
- Repository checks: the dependency and section checks report no problem for this pull request, and no existing section's fingerprint changes. The two supplier additions are new sections at the end of a layer.
- Duplication: the ℓ-adic Kummer limit (SchemeAndStackFoundations §2.26) and [n]-surjectivity on connected commutative group schemes (GroupSchemesOverABase §4.10) have no other owner. Only elliptic-curve forms exist in Tau Ceti, and EnriquesSurfaces 1.4 states the finite-level sequence for Enriques surfaces only. WeilConjectures §7.12 is the surface case of 2.2 over 𝔽̄_p, and the Scope states that boundary.
- Overlap check: read AlgebraicModuliForArithmeticGeometryPartII, PurityForFlatCohomology, SchemeAndStackFoundations (main and the open heads #2450, #4629, #6898, #7182), DynamicalDegreesOfRationalMaps, the diff of MinimalModelProgramDictionary (#6482), EnriquesSurfaces, FaltingsFinitenessAndIsogenyTheorems and WeilConjectures. Nothing is shared beyond the cited sections and the boundary with WeilConjectures §7.12 stated above.
- Metadata: `topic = "math.AG"` with `core = true`, which is right for a roadmap that builds algebraic geometry.
- Filed text: 22 sections compared (§§1(a)–5(b), §6(a)–(d), the bridge and the addition to AlgebraicModuliForArithmeticGeometry), with Conventions (i)–(v). Departures: R01 (§6(a)–(d), the bridge and the addition are not carried). The filed limit statements are carried as the supplier addition SchemeAndStackFoundations §2.26. The generalised sections keep their filed forms as "In particular" clauses.

Downstream use, for the headline theorems:
- 0.1 → the route of 2.2 (c₁ ⊗ ℚ_ℓ factors through Num), and through 2.2 → 2.3, 2.4 and 5.1; its Lean form is the file's only declaration.
- 2.2 → 2.3 and 2.4; 2.4 → 5.1.
- 5.1 → 5.2; 5.2 → 5.3(b).
- 5.3 → the endpoint of this part. Its named consumer, DivisorClassesOnSurfacesOverFiniteFields, has no text yet.
- No section is padding: each section other than 5.3 is cited by a later route.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §§0.1, 0.4, 1.1, 2.1, 2.4, 2.5 | yes | yes | degree under finite pullback; numerical triviality, Num; Pic_(X/k) locally of finite type; cokernel in Br(X^aff); Pic^τ open, closed, finite type, points numerically trivial |
| 0.1 | GroupSchemesOverABase §§4.6, 4.10 | yes | yes | G⁰ open, of finite type over a field; [n] surjective for connected commutative G, n invertible (§4.10 added by this pull request) |
| 0.1 | SchemeAndStackFoundations §§2.11, 2.26 | yes | yes | Kummer sequence and `hilbert90`; c₁ compatible with transitions, `kummer_transition` (§2.26 added by this pull request) |
| 0.1 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer Chern class on qcqs X; c₁(O(1)) on ℙ¹ has trace +1 |
| 1.1 | SchemeAndStackFoundations §§2.1, 2.11, 2.22, 2.26 | yes | yes | `pullback_δ`; Kummer exactness, `hilbert90`; `brauer_kummer_sequence`, Br′ pullback; `kummer_transition` |
| 1.1 | EtaleCohomologyFoundations §§0.9, F.0.3 | yes | yes | agreement with the Kummer Chern class; μ_n and finite Tate twists under pullback |
| 1.2 | SchemeAndStackFoundations §2.26 | yes | yes | limit sequence, strictness, finiteness from finite μ_ℓ-level (added by this pull request) |
| 1.2 | EtaleCohomologyFoundations §F.3 | yes | yes | `etaleFiniteness`: Hⁱ finite for X proper of finite type over separably closed k |
| 1.3 | SchemeAndStackFoundations §2.26 | yes | yes | ker κ the saturated span of c₁(Pic), rank of T_ℓ (added by this pull request) |
| 2.1 | EtaleCohomologyFoundations §§0.11, F.0.3 | yes | yes | smooth trace normalised by c₁(O(1)) ↦ 1, curve duality; coefficient maps of μ |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl(D) = c₁(O(D)); Tr ∘ cl is the degree |
| 2.1 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology`: H^q(C, 𝔾_m) = 0 for q ≥ 2, C smooth over algebraically closed k |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | every invertible sheaf on a regular integral proper curve is O(D) |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §§0.4, 1.1, 1.2 | yes | yes | normalisation form of numerical triviality; Num(X); Num free of finite rank over any field |
| 2.3 | EtaleCohomologyFoundations §§0.11, F.3, F.4.2, F.6 | yes | yes | trace; finiteness of levels; RΓ of the ℓ-adic realisation as Rlim of levels; smooth purity and Gysin maps |
| 2.3 | MotivesAndAlgebraicCycles §§2.2, 2.7 | yes | yes | Poincaré pairing, cycle maps compatible with proper pushforward; étale realisation |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl compatible with proper pushforward; cl(D) = c₁(O(D)) |
| 2.3 | SchemeAndStackFoundations §§3.4, 5.1 | yes | yes | `picardToClassGroup` composed with `chow_divisorClass_comparison`, an isomorphism for locally factorial X |
| 2.3 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings are factorial |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | normalisation of an integral curve is finite, birational, regular and proper |
| 2.4 | EtaleCohomologyFoundations §F.3 | yes | yes | H²(X, ℚ_ℓ(1)) finite-dimensional for X proper over k |
| 3.1 | PurityForFlatCohomology §§7.4, 7.9 | yes | yes | regular local rings factorial; §7.9(b): η^* injective on H²(−, 𝔾_m) for regular noetherian integral X |
| 3.1 | SchemeAndStackFoundations §2.22 | yes | yes | `CohomologicalBrauer X` = H²(X, 𝔾_m) and its torsion subgroup Br′ |
| 4.1 | SchemeAndStackFoundations §§0.9, 0.29 | yes | yes | `finite_presentation_limits` gives models over finite subfields; scheme Frobenius with `frobenius_naturality` |
| 4.1 | EtaleCohomologyFoundations §§F.0.4, F.10.2 | yes | yes | Frobenius étale equivalence; absolute Frobenius the identity on étale cohomology; q-power pullback geometric, μ by q⁻¹ |
| 4.2 | DeligneWeightsAndPurity §4.3 | yes | yes | cited in a Check: Frobenius eigenvalues on Hⁱ of smooth projective X₀ over 𝔽_q have weight i |
| 4.3 | EtaleCohomologyFoundations §§0.7, F.3 | yes | yes | j_! and the triangle j_!j^*K → K → i_*i^*K; finiteness for proper X |
| 4.3 | SchemeAndStackFoundations §§2.1, 2.11 | yes | yes | cohomology pullback with `pullback_δ`; `finite_pushforward_exact` |
| 5.1 | DeligneWeightsAndPurity §§0.12, 1.7 | yes | yes | weights unchanged under F ↦ F^r, q ↦ q^r; H¹ of a smooth projective geometrically connected curve pure of weight one |
| 5.1 | EtaleCohomologyFoundations §§F.3, F.10.2 | yes | yes | finiteness of levels; q-power pullback is the geometric Frobenius action |
| 5.3 | MotivesAndAlgebraicCycles §§2.7, 7.2 | yes | yes | étale realisation; Tate in codimension p as surjectivity onto G_k-invariants |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | yes | yes | norm along a finite field extension, Nm ∘ pr^* = [n] |
| 5.3 | SchemeAndStackFoundations §§2.11, 2.15, 3.4, 3.5, 5.1 | yes | yes | `hilbert90`; `etale_cohomology_limits`; Pic ≅ divisor classes on locally factorial X; `lineBundleNorm` with base change |
| 5.3 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings are factorial |
| 5.3 | EtaleCohomologyFoundations §§F.3, F.4.2 | yes | yes | finiteness of levels; ℓ-adic realisation as limit of levels |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cycle class of a divisor is c₁ |

## Not verifiable

- The section ids of RankGapsOnThickCrosses that R01's repair would cite: that roadmap has no text in this repository, so the ids carrying its filed §2(a)–(b), (g) and (h) could not be read.
- Kleiman's chapter in the published FGA Explained. I read the arXiv version, whose page markers are the printed pages, and did not compare the book's numbering.
- DivisorClassesOnSurfacesOverFiniteFields has no text, so the README's statement that it is planned to deduce the function-field results from 5.3 cannot be checked.
- OAI26TCD and OAI26lib were read for statements only. Their proofs were not checked.

## Source issues

None found.

## Beyond the filed text

- Layer 0 (0.1) with its supplier GroupSchemesOverABase §4.10 is not in the filing. 2.2's route needs it: it is what makes c₁ ⊗ ℚ_ℓ factor through Num without the Hodge index theorem.
- 5.3 (the strong property implies the Tate conjecture for divisors) is not in the filing. It delivers the end goal named in the filing's "Why it matters".
- 1.1–1.3, 2.2–2.4, 3.1–3.2 and 5.1 are stated more generally than filed, for every scheme with ℓ invertible or every regular noetherian integral scheme. Each keeps its filed form as an "In particular" clause.
- Checks throughout, each computed above where sampled.

## For the human reviewers

- Placement of filed §6. Should the cochain-gerbe classes, the bridge and the relative-gerbe addition be in this part, as filed, or in Part IV, which is filed but has no text and is not in the merge order? Its supplier RankGapsOnThickCrosses now precedes this roadmap in the merge order (R01).
- Licence of OAI26lib. github.com/openai/math is Apache-2.0, and its copyright line is an unfilled placeholder. The library is machine-written. The README restates statements and names files and declarations; it copies no code.
- The FGA Explained edition of KLE05 was not compared with the arXiv numbering that the README's locators use.
