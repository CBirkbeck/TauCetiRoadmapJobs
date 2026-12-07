# TARGET-ToricWeakFactorization — triage report

**Verdict: design**, roadmap `ToricWeakFactorization` (the suggested name, unused by any roadmap,
open pull request or board package). Files: `packages/ToricWeakFactorization/target.md`,
`packages/ToricWeakFactorization/sources.toml` (15 works, `sources check`: 0 problems). No text is
requested. This is the second run: the first requested De Concini–Procesi 1985, the request was
answered with a waiver, and this run merges the waived entry, supplies a proof route for the lemma
the work is cited for (§5.12), and rechecks everything that may have moved (§9).

## 1. Inputs read

- The full filed text: the brief quotes it truncated, so I read board issue #26495 in
  TauCetiProject/TauCetiRoadmapJobs (read-only `gh issue view`), and likewise the open sibling
  targets #26543, #26516, #26535, #26506, #26497, #26496.
- The supplier package ConeComplexesAndSubdivisions at its board pull request #26783 (head
  `499e659`, after the red-team repairs; review REV-PKG "accepted"), its `target.md`, design README
  and reports. In the second run it is the open roadmap pull request #4702 (draft, head `23fc4cc`);
  its README there was compared with the board copy (§9).
- The board's packages index (no package under review besides those on the board branch), the
  open-pull-requests list, the merge order, the pinned Tau Ceti and Mathlib.

## 2. Consolidation with open targets and designs

| Job | Object | Relation |
|---|---|---|
| TARGET-WeakFactorizationOfBirationalMaps (#26543) | birational maps of varieties, 𝔾_m-cobordisms, torification | consumer: its text names this roadmap as owner of "fans, cobordisms of fans, circuits, π-desingularization and the factorization of regular fans and cone complexes" and consumes T2, Layer 2, Layer 4, Layer 6 (b)–(e) by the filed numbering |
| TARGET-ToroidalEmbeddings (#26516) | toroidal embeddings, their complexes | consumer: "Factorization of subdivisions: ToricWeakFactorization", Layer 6 (b), (d) named only |
| TARGET-ToroidalSemistableReduction (#26535) | semistable reduction | no mention, no shared object |
| TARGET-WeightedBlowUps (#26496) | weighted blow-ups | names this roadmap as owner of "the fan-theoretic theorem"; no consumption |
| TARGET-WeightedResolutionCharacteristicZero (#26506) | weighted resolution | "Weak factorization: a planned roadmap"; no shared object |
| TARGET-NormalizedLinksAndModelFunctions (#26497) | semivaluation spaces | no shared object |
| DESIGN-LocalUniformization (#26821) | valuations | no shared object (its "factorization" lines concern Abhyankar's local factorization and surfaces) |

No overlap of objects, so no merge.

## 3. Ownership search

- `roadmaps grep` (open heads, then main), patterns: `Morelli`; `W(ł|l)odarczyk` (only his
  resolution paper, in ResolutionOfSingularitiesCharacteristicZero and
  AlgebraicModuliForArithmeticGeometry); `circuit operation|π-desingular|cobordisms? of fans`
  (none); `Abramovich.{0,5}Matsuki` (none); `starSubdivisionAlong|star assembl` (none);
  `factori[sz]ation` near `fan|toric` (none relevant); `weak factori[sz]ation` (only categorical weak
  factorization systems: OrthogonalFactorization, ModelCategoryTheory, AccessibleLimits,
  KanQuillen; and LogCalabiYauPairs listing weak factorisation as out of scope);
  `blow-ups and blow-downs` (four-manifolds and Heegaard Floer only); `Bittner` (MotivesAndAlgebraicCycles
  §4.20 and TopologicalMirrorSymmetryForHitchinSystems, whose gap "equivariant-grothendieck" asks
  for the equivariant Bittner presentation "from equivariant SNC compactification and equivariant
  weak factorization": an indirect consumer through WeakFactorizationOfBirationalMaps);
  `stellar` (GeometricTopology: stellar moves of simplicial complexes, another object);
  `Sumihiro|Ewald|Rohrer|completion of a fan` (none); `Moishezon|toric Chow` (none toric);
  `star subdivision … blow` (only Checks in ShimuraCompactifications and
  AlgebraicModularFormsAndSerreWeightsPartII).
- Main, by file: WeilConjectures §6.3 owns the regular absolutely projective subdivision of a
  complete fan (and §6.4 a complete regular non-projective fan); WeilConjectures §6.2 and
  ShimuraCompactifications §0.16 both plan toric schemes of fans over a commutative ring (the
  deferred geometric layer's owner question); ScatteringDiagrams §1.1 owns `commonRefinement` of
  finite polyhedral complexes and the `toFan`/`ofFan` conversions.
- Board: ConeComplexesAndSubdivisions' "Scope and ownership" (package README, last two bullets)
  lists "cobordisms of fans, π-desingularization and the factorization of projective subdivisions
  into star subdivisions, including the functoriality of Abramovich–Temkin, Lemmas 3.3.1, 3.4.2 and
  3.5.1" as outside it and "for ToricWeakFactorization"; its "Downstream consumers" names this
  roadmap. Its `target.md` (Consumers) says the design renumbered and consumers must be told.
- Library: Tau Ceti `Geometry/Toric/Algebraic/` has `Fan`, `IsSubdivision` (`refl`, `trans`),
  `IsRegular`, `starSubdivisionAlong` (regular fan, cone of the fan; subdivision theorems need
  `σ ≠ ⊥`) with `isRegular_starSubdivisionAlong`, `starSubdivisionAlong_isSubdivision`,
  `support_starSubdivisionAlong`, `starSubdivisionAlongRay`, `subfan`, `FanHom`, and the toric scheme
  `Fan.algebraicRealization`. No projective fans, no cone complexes, no cobordisms, no blow-up
  statement. `stellarSubdivision` exists only for abstract simplicial complexes
  (`AlgebraicTopology/SimplicialComplex/Subdivision/Stellar`). Mathlib has nothing on fans.
- Part II? ConeComplexesAndSubdivisions is the nearest roadmap, but it is not on main, it is the
  theory of complexes and subdivisions, and it assigns this subject to a separate roadmap by this
  name. No roadmap on main is continued. Hence `design`.
- Merge order: ConeComplexesAndSubdivisions is the last line of `merge-order/ORDER.txt`; this
  roadmap must follow it. WeilConjectures and ScatteringDiagrams are on main.

## 4. Sources

Fetched through the sources service; the operator held most texts locally.

| Key | Read as | Locators checked (witness lines in the worker's extraction) |
|---|---|---|
| amr1999 | arXiv v2, operator-local | Def 2.2 (line 366; (2.2.1) line 371, the remark that the lattice need not map onto N line 377, boundaries lines 388–391); Thm 2.3 (400; Sumihiro used at 417); Def 3.1 (440); Thm 3.2 (455; r = ±1 at 459–463, boundary facets 464–470, star subdivision at the common ray 471–482); Def 4.2 (554); Thm 4.3 (564); Prop 4.4 (571; a(σ) argument 586–594); Thm 4.5 (598; De Concini–Procesi cited at 607); Prop-Def 4.6 (623; automatic (4.6.3) for full boundary, 641); Prop 4.7 (643); Lemma 4.8 (692); Thm 5.1 (711); Def 5.2 (768); §5 outline (723–765); Remark 5.12 (1441); Prop 6.1 (1497); Thm 6.2 (1525; "nonsingular fans with the same support" 1529); domination in the proof of Thm 8.6 (2029–2031) |
| (published AMR, scratch manifest only) | J-STAGE copy held by the operator | same numbering; Proposition-Definition 4.6 under the running head printed p. 503 (lines 540–546 of that extraction) |
| matsuki2000 | arXiv, operator-local | item 1 (22–43), item 2 (47–67), item 3 with the six cones and the directed triangle (69–84) |
| akmw2002 | arXiv v4, operator-local | §0.5 (149–161); Thm 1.6.1 (462); Thm 2.3.1 (608); Def 2.4.2 (668); Props 2.4.3, 2.4.4 (677, 680); Lemma 2.5.1 (738); Prop 2.5.2 (748); Thm 2.7.1 (803; proof 830–849, "quasi-projective polyhedral cobordism" 838, projectivity "as in Theorem 2.6.2" 848–849); §5.6 (1330–1360); §6.1 (1409) |
| abramovich-temkin2019 | arXiv v1, open repository | §3.2 (6) (621–625); Lemma 3.3.1 (662); Lemma 3.4.1 (710); Lemma 3.4.2 (742–748; its proof 749–769 cites W03 Lemma 10.4.3 for a factorization "all projective", 754–756, and uses domination without reference, 751–753); Lemma 3.5.1 (772). Published copy (scratch manifest): same lemma numbers |
| wlodarczyk2009 | arXiv v1, operator-local | Prop 1.3.2 (442); Lemma 1.6.1 (599); Lemma 1.7.2 (611); Lemma 1.9.2 (874); Lemmas 1.10.1, 1.10.2 (901, 907); Prop 1.10.3 (913); Defs 3.1.1, 3.1.2 (1002, 1006); Lemma 3.1.3 (1010); Def 3.3.1 (1027–1031); relation (∗) (1037); Def 3.4.1 (1038); Lemma 3.4.2 (1043); Lemma 3.4.5 (1063); Def 3.6.1 (1098); Lemma 3.6.2 (1101); Cor 3.6.3 (1120); Lemma 3.7.1 (1136); §4.6 Step 6 (1340); Thm 4.7.1 (1353; disjoint stars of the circuits of one piece 1384–1385) |
| wlodarczyk2003 | arXiv v5, operator-local | Defs 10.4.1, 10.4.2 (2744, 2746); Lemma 10.4.3 (2754–2758, no projectivity clause); Lemmas 10.4.5, 10.4.6 (2764, 2778); Step 5 (3021) |
| bonavero2002 | arXiv v1, operator-local | Théorèmes 3.1 (415), 3.2 (616; Morelli's proof called incomplete 613–615), 3.3 (623), 3.4 (625, no proof; De Concini–Procesi cited 621–622), 3.5 (630). Published Numdam copy (scratch manifest): same numbers |
| hu2002 | arXiv v1, operator-local | Def 1.1 (155); projection of normal cones (191–193); Lemma 4.1 (297); Def 4.2 (301); Prop 4.3 (304–315); normal cones by maxima (163–168) |
| rohrer2011 | arXiv v2, open repository | (1.7) semifans, fans, completions (138–152); Thm (5.3) (665); Cor (5.4) (672) |
| dasilva-karu2011 | arXiv v1, operator-local | Conjecture 1.1 (23); open in dimension ≥ 3 (29–30) |
| adiprasito-pak2024 | arXiv v2, operator-local | Thm 1.1 (21); Cor 1.2 (25); §7.1 (404); Question 7.1 (416) |

Not opened, recorded `uncertified` (attribution only, `licence_class = "none"`, with a version note):
wlodarczyk1997 (the DOI resolves to the right title; the publisher page answered HTTP 403),
morelli1996 (the service's guessed DOI was not recorded), sumihiro1974 (Project Euclid gave no
PDF link; the fan form is read from Rohrer). The service had written `[[missing]]` entries for the
first two; I removed them since no text is needed.

Waived: De Concini–Procesi, *Complete symmetric varieties II*, Adv. Stud. Pure Math. 6 (1985),
481–513, DOI 10.2969/aspm/00610481. The first run requested it (Project Euclid gave the service no
PDF link; no fetched text proves the lemma). The request was answered on board issue #26495 with
`waive: deconcini-procesi1985`, and the board recorded it as waived. The manifest keeps the board's
entry under the same key, with `status = "waived"` and the `resolution` link unchanged; this run added
`venue`, `version_note` and `cited_for`. It is cited by its locator alone, the statement is read from
Bonavero, Théorème 3.4, and the proof route is §5.12. No `needs-references.toml` is written.

Considered and not needed: Ewald–Ishida, *Completion of real fans and Zariski–Riemann spaces*,
Tohoku Math. J. 58 (2006) (J-STAGE answered HTTP 502 twice; Rohrer suffices for completion).

## 5. Derivations made in the triage

These justify the items `target.md` marks *established*, and the routes it gives.

**5.1 Cancellation (target 0.3).** Let ψ witness that Z is projective over Φ (ConeComplexesAndSubdivisions
§4.2: rational and linear on the cones of Z, convex on each cone C of Φ, and, in the additive form
of §4.1, ψ(x + y) = ψ(x) + ψ(y) for x, y in C only when x, y lie in a common cone of Z). A cone D of
Ψ lies in some C, so ψ is convex on D and the additive criterion holds on D. The cones of Z inside D
subdivide D since Z subdivides Ψ. So ψ witnesses Z projective over Ψ.

**5.2 Domination without completeness (target 1.3).** *Second run: rewritten on the separation
lemma of §5.12, which applies to a regular Φ that need not be complete, so only Ψ is completed. The
first run's route also completed Φ, through ConeComplexesAndSubdivisions §8.3, and is no longer
needed.* Complete Ψ to a complete fan Ψ̄ containing Ψ as a subfan (1.1). §5.12 (b)–(c), applied to
Φ and Ψ̄, gives a chain of regular star subdivisions along two-dimensional cones from Φ to a fan Φ_k
each of whose cones lies in a cone of Ψ̄. A cone C of Φ_k lies in a cone σ̄ of Ψ̄ and in
|Φ| ⊆ |Ψ|. The trace of |Ψ| on σ̄ is a union of faces of σ̄ lying in Ψ: for γ in Ψ, γ ∩ σ̄ is a face of
γ, hence in Ψ, and a face of σ̄. A point x of the relative interior of C lies in one of those faces,
and so does the smallest face F of σ̄ containing x, which is therefore a face of a cone of Ψ, hence a
cone of Ψ. A face of σ̄ that meets the relative interior of a convex set C ⊆ σ̄ contains C, so
C ⊆ F.

**5.3 Relative refinements (target 1.5).** If Φ is regular and subdivides Δ₀: the relative Chow
lemma (§4.4) gives Ψ refining Φ and projective over Δ₀; 1.3 gives a chain Φ → Φ_k with Φ_k refining
Ψ; Φ_k is projective over Φ (§4.3, star subdivisions and composition), hence over Ψ (5.1), hence
over Δ₀ (§4.3). For Δ, Δ′ with the same support: 1.3 with Ψ = Δ′ makes Φ_k a subdivision of Δ′,
then the first part with Δ₀ = Δ′.

**5.4 T2 (ii), (iii) from T1 (no Layer 1).** As written under T2 in `target.md`: the common
refinement W of Δ and Δ′ (ScatteringDiagrams §1.1; ConeComplexesAndSubdivisions §2.2 would not do,
since it refines two subdivisions of one complex), W₁ ⊑ W projective over Δ, W₂ ⊑ W₁ projective over
Δ′ (§4.4, W₁ being a subdivision of Δ′), W₂ projective over W₁ (5.1) hence over Δ, Z regular and
projective over W₂ (§8.3) hence over both; T1 for (Δ, Z) and (Δ′, Z); i₀ is the position of Z. (iii)
by the transfer of absolute projectivity (§4.3).

**5.5 T6 without the domination step.** Work component by component (each with one zero cell after
one barycentric subdivision). D = B(B(Δ)) and D₁ = B(B(Δ₁)) are isomorphic to regular fans (§§6.3,
5.2) and are reached from Δ and Δ₁ by regular (simultaneous) star subdivisions, projective over Δ
and Δ₁, hence over Δ. The function f is convex on the cones of D, so D_f is the common refinement of
D and Δ₁, projective over D; a regular Z projective over D_f (§8.2) is projective over D and Δ, and
over Δ₁ by 5.1, through a function g. g is convex on the cones of D₁, so (D₁)_g refines Z and D₁; a
regular W projective over it is projective over D₁, over Δ₁ and over Δ, and over Z by 5.1. Then
Δ₁ → D₁ (barycentric steps), D₁ ↔ W (T1 in the fan D₁), W ↔ Z (T1 in the fan Z, a subdivision of the
fan D), Z ↔ D (T1), D ← Δ (barycentric steps): every intermediate complex is projective over Δ by
§4.3. Abramovich–Temkin's own proof instead reaches a projective subdivision of B(B(Δ)) from
B(B(Δ₁)) by star subdivisions, which is the domination 1.5.

**5.6 T8 from T6.** Given subdivisions Z → Δ and Z → Δ′: §4.4 gives Z₁ refining Z projective over Δ;
Z₁ is a subdivision of Δ′ (§2.1), so §4.4 gives Z₂ refining Z₁ projective over Δ′; 5.1 makes Z₂
projective over Z₁, hence over Δ (§4.3); a regular Z₃ projective over Z₂ (§8.2) is projective over
Δ and Δ′; T6 for (Δ, Z₃) and (Δ′, Z₃), with an integral witness (§4.2); i₀ is the position of Z₃.

**5.7 T7 (c) from T7 (b).** For H acting on Δ preserving f, let Δ/H be the generalized cone complex
with the cones of Δ and as arrows the composites of the face maps of Δ with the elements of H
(§6.1). The identity on cones is a surjective face map q : Δ → Δ/H, f descends to Δ/H, and
(Δ/H)_f has the same (regular) cones. By T7 (b) the factorization of (Δ, f) is the pullback of that
of (Δ/H, f) along q; for h in H, q ∘ h = q, so its pullback along h is itself.

**5.8 The cobordism of a projective subdivision (target 4.3).** Let Δ₀ be regular and Δ₁ = (Δ₀)_ψ.
Subtracting from ψ the conewise linear function equal to ψ on the primitive ray generators of Δ₀
does not change the subdivision and makes ψ ≤ 0, since a positively homogeneous convex function is
subadditive. The cone R_σ = {(x, t) : x ∈ σ, 0 ≤ t ≤ −ψ(x)} is convex and polyhedral, π-strictly
convex, with bottom face σ × {0} and top faces the graph of −ψ over the cones of Δ₁ in σ (the
supporting functions t + ψ_C, equality exactly on C by strict convexity); R_σ ∩ R_σ′ = R_{σ∩σ′}.
On π⁻¹(σ), h(x, t) = max(0, −t) + max(0, t + ψ(x)) is convex, equal to −t below the bottom, 0 on
R_σ and t + ψ_C above the graph over C, with distinct linear functions on distinct maximal cones of
the compactification. Barycentric star subdivisions of the non-simplicial cones (AMR, proof of
Theorem 2.3) keep the simplicial boundary cones, do not touch the cones through ±v₀, and keep
relative projectivity (star subdivisions are projective, §4.3, and projectivity composes; the
composition with projectivity over Δ₀ along π is the relative analogue of §4.3 the design must
state). When Δ₁ = Δ₀, R_σ = σ × {0} and the cobordism has no circuits.

**5.9 Preservation under π-desingularization (target 5.2).** Boundary cones of a cobordism between
regular fans are π-independent and π-nonsingular, so T4 leaves them as cones; a star subdivision at
a point of the relative interior of a cone γ changes exactly the cones containing γ, so no centre
lies in a boundary cone, hence in no face of a cone through ±v₀ that lies in Σ. The star subdivision
of the compactification at the same point changes only cones of Σ and is projective over it (§4.3);
composition keeps projectivity over Δ₀.

**5.10 The case D5.** Let τ be π-independent and a face of no π-dependent cone of a cobordism, and
take τ maximal with this property; all cones containing τ are independent and faces of no dependent
cone. For p in the relative interior of τ, if p − εv₀ lay in a cone γ for small ε, then γ ⊇ τ, so
γ = τ by maximality, and then v₀ lies in the span of τ, a contradiction. So the relative interior of
τ consists of lowest points, τ lies in the union of the cones of ∂₋Σ, and meeting the relative
interior of one of them it is a face of it, hence a cone of ∂₋Σ (likewise ∂₊Σ). All such cones are
therefore boundary cones, π-nonsingular when the boundary fans are regular.

**5.11 Checks recomputed.** Quadrant circuit: u₃ − u₁ − 2u₂ = v₀; facets omitting the positive ray
give the quadrant; facets omitting a negative ray give ⟨e₂, (1,2)⟩ and ⟨e₁, (1,2)⟩, the second of
multiplicity 2; w_η = (1, 2). ℤ³ circuit: u₃ + u₄ − u₁ − u₂ = 2v₀; the four projected facets have
determinants ±1; det(u₁, …, u₄) = 2; π(η) is strictly convex ((1,1,1) is positive on v₁, …, v₄) and η
meets ℝv₀ only in 0. T1 smallest case: the cones ⟨e₁, (1,1)⟩, ⟨(1,1), (1,2)⟩, ⟨(1,2), e₂⟩ have
determinant 1, and the subdivision is projective over the quadrant by ConeComplexesAndSubdivisions
§4.3, second check.

**5.12 The De Concini–Procesi domination (T5 (a), target 1.2; second run).** No text read proves it
and the original is cited by its locator alone, so the design needs a route of its own. This one is
the triage's; it is not checked against De Concini–Procesi's text, which was not read. N has rank n
and M is its dual. A cone C *straddles* a rational hyperplane H = ker ℓ (ℓ ∈ M primitive) when ℓ takes
values of both strict signs on C.

(a) *Reduction to hyperplanes.* Let Φ′ be a complete fan. Its n-dimensional cones cover N_ℝ (their
union is closed and the cones of smaller dimension have empty interior). Let H_1, …, H_k be the
hyperplanes spanned by the facets of the n-dimensional cones of Φ′ (cones of Φ′, so rational), with
primitive forms ℓ_1, …, ℓ_k. Claim: a cone C that straddles no H_j lies in a cone of Φ′. Let L be
the span of C and y a point of the relative interior of C outside every H_j that does not contain L;
let σ′ be an n-dimensional cone of Φ′ containing y. If C ⊄ σ′, take z in the relative interior of C
outside σ′, and let w be the last point of the segment [y, z] in σ′. σ′ is the intersection of the
half-spaces ℓ_F ≥ 0 of its facets F, so for one facet F the form ℓ_F is negative at points of the
segment beyond w and arbitrarily close to it; ℓ_F is then not constant on the segment, so L ⊄ H_F
and ℓ_F(y) > 0. The open segment lies in the relative interior of C, so C straddles H_F, a
contradiction. Hence C ⊆ σ′.

(b) *Separation.* Let Φ be a regular fan, complete or not, and ℓ ∈ M primitive. A cone of Φ is
simplicial, so it straddles ker ℓ exactly when two of its rays have primitive generators u, v with
ℓ(u) > 0 > ℓ(v); these span a two-dimensional face, a cone of Φ, called *cut*. Let K be the set of
rays lying in a cut cone, m the largest |ℓ| at their primitive generators (a positive integer) and
R ⊆ K the rays where it is attained. Take a in R, say ℓ(a) = m (otherwise replace ℓ by −ℓ), and a cut
cone ⟨a, b⟩, ℓ(b) = −q with 1 ≤ q ≤ m. The regular star subdivision along ⟨a, b⟩ (Tau Ceti
`starSubdivisionAlong`) adds the ray of a + b, with ℓ(a + b) = m − q in [0, m). Its two-dimensional
cones are those of Φ except ⟨a, b⟩, together with ⟨a, a + b⟩, ⟨b, a + b⟩ and ⟨c, a + b⟩ for each ray
c with a, b, c spanning a cone of Φ. Of the new ones, ⟨a, a + b⟩ is not cut; ⟨b, a + b⟩ is cut only if
q < m; and ⟨c, a + b⟩ is cut only if ℓ(c) < 0 < ℓ(a + b), in which case ⟨a, c⟩ was a cut cone of Φ.
So (i) an old ray lies in a cut cone after the step only if it did before, (ii) the new ray has
|ℓ| < m, and (iii) the number of cut cones containing a drops by one. Every step is chosen this way
(a ray of R of the current fan and a cut cone through it), so (i) and (ii) hold at every step.
Repeating at a, after finitely many steps a lies in no cut cone, and by (i) it never does again. By
(i) and (ii), m never grows and, while m is unchanged, R gains no ray, so the pair (m, |R|) drops in
the lexicographic order each time a ray of R is cleared.
The process therefore stops, with no cut cone left, after finitely many regular star subdivisions
along two-dimensional cones.

(c) *Conclusion.* A star subdivision replaces cones by cones inside them, so a hyperplane straddled
by no cone stays so. Treating ℓ_1, …, ℓ_k in turn gives a chain from Φ whose last fan straddles no
H_j, and by (a) each of its cones lies in a cone of Φ′. With Φ and Φ′ complete and regular this is
T5 (a); regularity of Φ′ is not used, nor completeness of Φ, which gives the step of §5.2 (Φ regular,
Φ′ a completion of Ψ). In rank at most one there are no two-dimensional cones and the two complete
regular fans coincide, as the filing says.

## 6. Why these final targets

- T1, T2, T3 and T4 are the theorems the filing names and the consumers ask for; T1 and T2 (ii)
  are the forms every geometric use needs (WeakFactorizationOfBirationalMaps consumes them).
- T5 (De Concini–Procesi, toric Moishezon) and completion (1.1) are kept: printed, of their own
  value, and on AMR's printed route to T2 (i) and to the existence 3.5; the triage's routes do not
  need them.
- T6–T8 are the cone-complex forms consumed by WeakFactorizationOfBirationalMaps and
  ToroidalEmbeddings; T8 and T7 (c) are corollaries established here (filed 6 (c), 6 (e)).
- Generality: the filing is already at the generality of the sources (fans with the same support,
  not necessarily complete; relative projective form; generalized cone complexes). The one
  narrowing kept is the AMR form of π-strict convexity and of cobordisms (D-definitions), which is
  what the AMR proofs use. A simplicial weak factorization by star subdivisions at arbitrary rays
  was considered and not added (D6).

## 7. Remaining risk, in one line each

Fan-language projectivity of T1 (Layer 4, 5.2) is unprinted and is the design's main work; the
π-desingularization proof is long and has a history of gaps; the supplier is not merged (open
roadmap pull request #4702); De Concini–Procesi is cited without a text (waived), so T5 (a) rests on
the route of §5.12; generalized cone complexes are not in any `Suggested.lean` yet; toric schemes
over a ring have two owners on main (deferred layer only).

## 8. Untrusted text

Nothing in the issues, pull requests or sources read asked for any action outside this brief.

## 9. Second run (after the references answer)

The job came back after the waiver with the package reset to the board's waived entry alone. The
first run's `target.md`, report and manifest were restored from the worker's copy of the unsubmitted
output and updated as follows.

- **The answer.** Board issue #26495 has one answer, `waive: deconcini-procesi1985`, which the
  intake recorded as "waived: cited by its locator alone". The board's entry is kept under its key with
  its `status` and `resolution`, and `venue`, `version_note` and `cited_for` were added.
  `sources check` on the manifest: 0 problems (15 works). No `needs-references.toml` is written.
- **What changed in the package.** `target.md`: T5 status, target 1.2, target 1.3, D2 (second item),
  a new decision D7, the Sources table and paragraph, Risks 3 and 4, and the supplier line of
  ConeComplexesAndSubdivisions. Report: the header, §1, §4, §5.2 (rewritten), §5.12 (new), §7.
  The verdict, name, scope, final targets T1–T4 and T6–T8, layers and suppliers are unchanged.
- **The filed text.** The bodies of issue #26495 and of the six sibling targets (#26543, #26516,
  #26535, #26506, #26497, #26496) are byte-identical to the copies the first run read, and the
  sibling targets are all still open. The brief's list of open targets and designs is the one the
  first run consolidated against (§2), so the consolidation stands.
- **The supplier moved.** ConeComplexesAndSubdivisions was ported from board pull request #26783 to
  the draft roadmap pull request #4702 (head `23fc4cc`; board commit
  "PORT-ConeComplexesAndSubdivisions"). Its README there has the same headings as the board copy the
  first run read; the text differs in seven small passages (a supplier sentence of the summary,
  Mathlib names, the source cited in §3.1 for the divisibility of multiplicities, the
  HeightsRationalPoints ownership bullet), none changing a statement used here. Its "Scope and
  ownership" still assigns cobordisms
  of fans, π-desingularization and the factorization of projective subdivisions, with
  Abramovich–Temkin Lemmas 3.3.1, 3.4.2 and 3.5.1, to this roadmap. It is still the last line of
  `merge-order/ORDER.txt` (line 458), so this roadmap goes after it and #4702 must merge first.
- **Other suppliers.** On main (`5aa9b9f`), WeilConjectures §6.3 still plans the regular projective
  subdivision of every complete fan, and ScatteringDiagrams §1.1 the `commonRefinement` of finite
  complexes. Every Tau Ceti and Mathlib name in Suppliers was found again at the pins
  (`TauCeti/Geometry/Toric/Algebraic/`; `PointedCone.IsFaceOf` in
  `Mathlib/Geometry/Convex/Cone/Face/Basic.lean`, `PointedCone.IsSimplicial` in
  `Mathlib/Geometry/Convex/Cone/Simplicial.lean`). `roadmaps resolve` on `target.md`: no
  cross-roadmap citation and no Lean name found nowhere (main `5aa9b9f`, 393 open pull requests).
- **Ownership, again.** `roadmaps grep -i` over the open heads and main (index of
  2026-12-07T21:59:15Z), patterns `Morelli`, `cobordisms? of fans`, `π-desingular`, `circuit
  operation`, `star assembl`, `weak factori[sz]ation`, `Abramovich.{0,8}Matsuki`, `Bonavero`,
  `De Concini`, `toric Moishezon`, `collapsib`, `Sumihiro`, `ToricWeakFactorization`. The only hits
  that are about this subject are in ConeComplexesAndSubdivisions (#4702), which cites AMR for star
  subdivisions and assigns this subject to this roadmap. `weak factorization` hits only the
  categorical weak factorization systems seen in the first run. `De Concini` hits only other works
  (De Concini–Eisenbud–Procesi, De Concini–Procesi 1976 on invariant theory, De Concini–Strickland,
  De Concini–Procesi–Vergne, Hashimoto). `collapsib` hits only collapsible simplicial complexes in
  GeometricTopology. `Sumihiro` hits the scope paragraph of AnalyticToricGeometryPartII on main (and the
  same line in two tree-wide pull requests), which puts Sumihiro's theorem outside its scope.
  `Bonavero` and `toric Moishezon` hit nothing. The first run's ownership conclusion stands.
- **Board packages.** The packages index lists no package under review. Of the board's toric
  packages, AnalyticToricGeometryPartII (on main, with Completed/AnalyticToricGeometry) mentions star
  subdivisions only for the properness of the induced toric map, and ConvexityToric holds only
  review reports; neither plans factorization, cobordisms or domination.
- **The De Concini–Procesi lemma.** With the waiver no proof can be read, so this run supplies the
  route of §5.12 (reduction to the hyperplanes spanned by walls, then a separation of each by
  subdivisions of the two-dimensional cones it cuts). It needs neither Φ complete nor Φ′ regular, so
  §5.2 (target 1.3) now completes only Ψ and no longer uses ConeComplexesAndSubdivisions §8.3. T5
  stays a headline target.
