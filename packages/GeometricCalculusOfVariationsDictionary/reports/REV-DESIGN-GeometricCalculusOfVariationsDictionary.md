<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43582#issuecomment-7991848687 -->
Review (claude) of 99ffb89

Verdict: needs_changes

**Source independence:** 12 passages compared with 8 sources, one sentence of eleven words shared (N01), none above the limit; largest share DeLellisSpadaro2011, 24 of about 113 citations; contents compared with DeLellisSpadaro2011 (Chapters 1–5: elementary theory, extrinsic theory, regularity, intrinsic theory, improved estimate): independent.

**Research link:** the roadmap states the vocabulary in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026) and Bishop (2025) state their main theorems; README "Downstream consumers" and the texts read.

**Scope:** mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Mem. AMS 211 (2011), Comm. Pure Appl. Math. 75 (2022), J. AMS 37 (2024), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025); venues as the filed DOIs and the References give them, publishers' pages not opened.

1. **F01** (P2) In 2.4 the frequency limit does not exist for every Dir-minimizer: the zero map has no frequency function, and the cited theorem says so

   The sentence "For Dir-minimizing u the limit exists because I_x is nondecreasing, by Almgren's
   monotonicity theorem (DeLellisSpadaro2011 Theorem 3.15)" (2.4, lines 597–598) is used by a consumer
   as the statement that I_x(0) is defined at every point of a Dir-minimizer. It is not: for
   u ≡ Q[[0]] on a ball about x, which is Dir-minimizing (energy 0), H_x(r) = 0 for every small r, so
   I_x(r) is defined for no r and there is no limit. The section's own last Check is careful to take
   a *nonzero* constant. The source has the missing alternative: Theorem 3.15 of DeLellisSpadaro2011
   has two alternatives: f vanishes identically on some ball about x, or the frequency function is
   absolutely continuous and nondecreasing; the limit is asserted only in the second. The section also opens with maps into 𝒜_Q, for which Theorem 3.15 of
   DeLellisSpadaro2011 says nothing; the monotonicity for special Q-valued Dir-minimizers is
   DeLellisHirschMarcheseStuvard2022 Theorem 9.2, which has the same two alternatives, the first
   being u⁺ ≡ u⁻ ≡ Q[[0]] on a ball about x (lines 1206–1226). The filed text (board issue 41463, "Almgren
   frequency function") has the same sentence; it is false on the same instance.

   Smallest change: "For Dir-minimizing u, either u ≡ Q[[0]] on a ball about x, or H_x(r) > 0 for
   all 0 < r < dist(x, ∂Ω) and I_x is nondecreasing, so the limit exists (DeLellisSpadaro2011
   Theorem 3.15; for special Q-valued maps DeLellisHirschMarcheseStuvard2022 Theorem 9.2)". Tested
   on u ≡ Q[[0]]: the first alternative holds and nothing is claimed about a limit.

2. **F02** (P2) The polar form of homogeneity in 1.5 evaluates u outside its domain on every ball of radius at most 1

   The first bullet of 1.5 (lines 269–270) says that on a ball about 0, u is α-homogeneous exactly
   when u(y) = |y|^α · u(y/|y|) for y ≠ 0. On the open ball B_R with R ≤ 1 the point y/|y| has norm
   1 ≥ R and is not in the domain, so the right-hand side is undefined; this includes the unit disc
   of the section's first Check. An implementer cannot state the bullet on the domain the roadmap's
   own example uses. The form comes from DeLellisSpadaro2011 (3.41), which evaluates at radius ϱ on
   B_ϱ and omits the factor ϱ^{−α} (see Source issues), so the display cannot be taken over as it is.

   Smallest change: "On a ball B_R about 0, u is α-homogeneous exactly when, for one (equivalently
   every) 0 < r < R, u(y) = (|y|/r)^α · u(r y/|y|) for 0 < |y| < R." Check: if u is α-homogeneous,
   t = |y|/r gives the formula; conversely u(ty) = (t|y|/r)^α u(r y/|y|) = t^α u(y). On the unit
   disc with r = 1/4 and u = Σ_{w² = z}[[w]]: (4|z|)^{1/2} · (the square roots of z/(4|z|)) = the
   square roots of z.

3. **F03** (P2) The route of 2.2 cites SobolevMapsBetweenManifolds §2.1 for a Lipschitz composition that the section says it does not cover

   The route of the agreement theorem in 2.2 (lines 544–545) takes "G_s(u, T) is the Euclidean norm
   of the three factor distances, a Lipschitz function of Sobolev functions
   (SobolevMapsBetweenManifolds §2.1)". The Euclidean norm on ℝ³ is not C¹ at the origin, and the
   origin is reached (where u = T). SobolevMapsBetweenManifolds §2.1 on main states its chain rules
   (a)–(d) for C¹ outer maps and closes with "General Lipschitz outer maps are not covered by
   replacing C¹ with Lipschitz in these statements". So the step has no provider, and the `*Needs:*`
   line of 2.2 lists a section that does not state what is used.

   Smallest change, inside what is already available: either apply §2.1 (b) to the C¹ maps
   g_ε(y) = (|y|² + ε²)^{1/2}, whose derivatives are bounded by 1, and let ε → 0 (g_ε ∘ w → |w| in
   Lᵖ with gradients bounded by the same ψ_j, so the limit is Sobolev with that bound); or drop the
   citation and use the lemma 2.1 already uses, writing |w| = sup_θ ⟨θ, w⟩ over a countable dense
   set of unit vectors θ ∈ ℝ³, a supremum of countably many Sobolev functions with a common
   derivative bound. Tested at the instance that refutes the citation: w = (a, b, c) vanishing on a
   set of positive measure, where y ↦ |y| is not differentiable; both repairs give |w| ∈ W^{1,p}
   with |∂_j |w|| ≤ (ψ_{j,1}² + ψ_{j,2}² + ψ_{j,3}²)^{1/2}.

4. **F04** (P2) The Dependencies paragraph of Layer 3 writes "Varifolds Layers 1–3 and §5.2" and "GeometricMeasureTheory Layer 5 and §7.3", which the tools read as this roadmap's own §5.2

   In the Dependencies of Layer 3 (lines 795–797), "3.2 uses Varifolds Layers 1–3 and §5.2, …,
   and GeometricMeasureTheory Layer 5 and §7.3". A list that mixes layers and sections must name the
   roadmap again before the sections; otherwise the id after the bare "and" is read as possibly this
   roadmap's own, and this roadmap has a section 5.2 (the (p, q)-growth condition), so the edge
   Varifolds §5.2 is lost and a false edge 3.2 → 5.2 into a later layer appears. The same line cites
   whole layers of Varifolds where the `*Needs:*` line of 3.2 (lines 687–689) cites sections, and
   that `*Needs:*` line is already in the right form.

   Smallest change: write the paragraph as the `*Needs:*` line has it: "3.2 uses Varifolds §§1.2,
   1.3, 1.4, 2.2, 3.1 and 5.2, MathematicalStatisticsHigherOrderAndResampling §1.2, GeometricCurrents
   §§G4c, G4e, G6.1 and G6.7, GeometricMeasureTheory Layer 5 and GeometricMeasureTheory §7.3".

5. **F05** (P2) In the Maniá Check of 5.6, "b = min E is positive" is false: 0 belongs to E

   The third Check of 5.6 (lines 1093–1097) argues that a Lipschitz competitor u with u(0) = 0,
   u(1) = 1 cannot be a zero of the functional: with E = {u = x^{1/3}}, "b = min E is positive,
   E ∩ [0, b] = {b}". But u(0) = 0 = 0^{1/3}, so 0 ∈ E and min E = 0; the two assertions are false
   as written, though the conclusion is true.

   Smallest change: "E ∩ (0, 1] is closed in (0, 1], contains 1 and does not meet (0, K^{−3/2}), so
   b = min(E ∩ (0, 1]) ≥ K^{−3/2} > 0 and E ∩ (0, b) = ∅; then u′ = 0 almost everywhere on (0, b)
   and u(b) = u(0) = 0, contradicting u(b) = b^{1/3}". Tested on u(x) = x (K = 1): E ∩ (0, 1] = {1},
   b = 1, and u′ = 1 ≠ 0 on (0, 1), so u is not a zero, as it should be: its value is
   ∫_0^1 (x − x³)² dx = 8/105 > 0.

6. **F06** (P2) The Lipschitz-test-function characterisation of 2.1 is filed for every open Ω and is true there; the design states it for bounded Ω only

   The filed text (board issue 41463, "Q-valued Sobolev map") states, for Ω ⊆ ℝ^m open, that
   u ∈ W^{1,p} "equivalently" when φ ∘ u ∈ W^{1,p} with |∂_j(φ ∘ u)| ≤ Lip(φ) ψ_j for every Lipschitz
   φ. The design's bullet (2.1, lines 491–495) adds "For bounded Ω". The filed statement is not
   false without it. If Ω has finite measure (or p = ∞), the route of the bullet works verbatim:
   |φ ∘ u| ≤ |φ(Q[[0]])| + Lip(φ)|u| is in Lᵖ, and φ ∘ u is the infimum of countably many Sobolev
   functions with a common derivative bound. If Ω has infinite measure and p < ∞, both classes are
   empty: the left one by the design's own non-example (second Check of 2.1), the right one because
   φ ≡ 1 is Lipschitz and 1 ∉ Lᵖ(Ω). So the equivalence holds for every open Ω, and the added
   hypothesis weakens a filed statement.

   Smallest change: delete "For bounded Ω" from the bullet and add one clause, "for Ω of infinite
   measure and p < ∞ both classes are empty (second Check)". The restriction of the first Check
   (Q = 1 is the classical W^{1,p}(Ω; ℝⁿ)) to bounded Ω stays: that filed Check is false on
   Ω = ℝ^m, where the classical space contains 0 and this class is empty.

**Summary.** The design is sound in its mathematics almost everywhere: the definitions are the
sources' and every computed Check I recomputed agrees, but six sentences need a change before it is
accepted, each a one- or two-line repair. Two statements drop a hypothesis or are ill-posed (the
existence of the frequency limit for the zero map, the polar form of homogeneity on balls of radius
at most 1), one proof route cites a supplier section for a chain rule that section excludes, one
Dependencies line is written in a form the tools misread, one Check contains a false step, and one
filed statement is carried with an extra hypothesis. There are five small corrections and four
format notes, none blocking.

## C01 — 4.3 says its objects "belong with a roadmap on phase transitions" without naming it, and that roadmap exists and uses the name "double-well potential" for a wider class

The open roadmap AllenCahnPhaseTransitions §1.1 defines a double-well potential as a C²
function W ≥ 0 vanishing exactly at ±1 with W″(±1) > 0, and its surface tension
c_W = ∫_{−1}^{1} √(2W), with the value 2√2/3 for (1 − t²)²/4. The design's 4.3 (lines 873–875 and
893–894; Scope, lines 1268–1270) gives the same name to Guaraco's narrower class (C³, exactly
three critical points) and writes the same constant as σ_W. The two agree where they overlap:
every potential of 4.3 is one of that §1.1 (a zero of W ≥ 0 is a critical point, so the zeros
are ±1), and σ_W = c_W. A reader should be told so. Name the roadmap and section where the
sentence says the objects belong, and say in one clause that 4.3's hypothesis is Guaraco's,
contained in that class, and that σ_W is its surface tension.

## C02 — 4.2 uses the support of a mod-two cycle, which is GeometricCurrents §G4g, and its Needs line does not list it

The condition spt(T_i − T) ⊆ U (4.2, line 849) is about classes modulo 2; the support of a
representative and the support modulo 2 differ (GeometricCurrents §G4g's first Check:
spt 2[[σ]] = σ, spt²(2[[σ]]) = ∅), so the clause needs the reading fixed. The supplier
contracts list §G4g, but no `*Needs:*` line cites it. Say that spt is the support modulo 2 and add
GeometricCurrents §G4g to the `*Needs:*` line and the Dependencies of 4.2.

## C03 — The planned addition "Constancy modulo p" covers oriented U for every p and unoriented U only for p = 2

As a section of GeometricCurrents it would be read for every p. On a connected nonorientable U a
top-dimensional cycle modulo p has a local coefficient c with c ≡ −c mod p (transport around an
orientation-reversing loop), so it is 0 for odd p, and 0 or the class of multiplicity p/2 for
even p; p = 2 is the case stated. Stating the unoriented case as "c with 2c ≡ 0 mod p" (lines
1351–1354 and the plan's entry) makes the section the general one at no cost to 3.3.

## C04 — 3.3 attributes "∂[[M]] = 0" to GeometricCurrents §G4e, which does not state it

Lines 694–696: independence of the orientation and the mass Hᵏ(Γ) of a class modulo 2 are
GeometricCurrents §G4f; that the class of a nonorientable closed M is a cycle modulo 2 is stated
in neither §G4e nor §G4f, and the planned constancy section presupposes it (it names [[U]] as a
possible cycle). It is true (cut M along a hypersurface whose complement is orientable; the
boundary of the resulting integral current is twice a current). Cite §G4f for the first two facts
and make the third a clause of the planned constancy section or a sentence of 3.3's route.

## C05 — 1.6 calls its C¹ notion "the classical C¹ notion of MinterWickramasekera2024", a notion that source names but does not define

Remark (2) after Definition 1.3 there says that under the crosswise matching of one-sided
derivatives the graph is a C¹ immersion and f is C¹ "in the classical sense", with no
definition of that sense. What can be said, and what the first
Check of 1.10 verifies on [[x]] + [[−x]], is that under that condition f is C¹ in the sense of 1.6.
Reword lines 297–298 to that.

## N01 — The last sentence of the definition in 3.4 ("Note that two maps in 𝒫_k can have different domains") is MarquesNeves2017's sentence after Remark 4.2 word for word (eleven words, line 623); say it in the roadmap's own words.

## N02 — "Zhou2020 Section 5, the double-cover remark, citing Marques–Neves" (3.3, line 702): the sentence of Section 5 cites nobody; the attribution to Marques–Neves is in Zhou's Introduction and Section 1. Give that locator or drop "citing Marques–Neves".

## N03 — GasparGuaraco2018 stands in the References and the manifest but no sentence of the roadmap cites it (the Scope names the phase-transition spectrum without the key); cite it there or drop the entry.

## N04 — In 3.4 "a map Φ : X → Z is a k-sweepout" should say continuous; and the Dependencies of Layer 3 omit GeometricCurrents §§G1 and G4e for 3.5, which its `*Needs:*` line has.

## Questions for the author

- The filed text names no end goal and the Summary names none. Is there a headline result, in a
  roadmap one can name, that this dictionary is written for? If so the first two sentences of the
  Summary should say it.
- The sources were read in their arXiv versions. Do the numbers cited (DeLellisSpadaro2011
  Definitions 0.5–0.10, Theorem 3.15; DeLellisHirschMarcheseSpolaorStuvard2026 "Section 3";
  MarquesNeves2017 Definitions 2.3–4.3) agree with the published versions named in the
  References? I could not open the published texts.
- 2.3 cites DeLellisSpadaro2011 for a definition that there is global (competitors with the trace
  of f on ∂Ω, Ω bounded Lipschitz), while 2.3 is the filed local form. Is the equivalence of the
  two on a bounded Lipschitz Ω meant to be a statement of 2.3? I did not verify it and raise
  nothing.

## Filed text

The filed text is board issue 41463: 25 definitions in four filed layers, a builds-on list and
four rules. Rows only where something is to be said; every other filed unit is carried with its
Checks as filed (compared one by one).

| Filed unit | In the design | Result |
|---|---|---|
| Q-valued Sobolev map | 2.1, 2.2 | the "equivalently" clause weakened to bounded Ω: R06. Check 1 restricted to bounded Ω: the filed Check is false on ℝ^m (class empty), no departure. p = ∞ admitted as the source does. |
| Almgren frequency function | 2.4 | carried as filed; the filed sentence on the existence of the limit is false for the zero map: R01. |
| Graph current of a Q-valued function | 1.8 | reworded: "carrier the graph" for the filed "support is the closure of the graph" (in Ω × ℝⁿ the graph is closed); Check 3 read on the closure [−1, 1], since in the open strip the boundary is 0. |
| Two-valued section of a vector bundle | 1.4 | cited: HarmonicMapsDictionary §7.1. That section has continuous sections and C^k by local lifts; the filed "measurable" class is not there and is not used by any Check. |
| Cohomological sweepout, Volume spectrum | 3.3–3.5 | the filed Z_n(M; ℤ/2)_0 is read as B_n(M; ℤ/2) of GeometricCurrents §G4h: stated precisely, no departure. |
| Möbius energy (Needs) | 7.1 | the filed citation of TotalCurvatureAndFaryMilnor is refused by the dependency check (that roadmap is an open pull request outside the merge order); the closed rectifiable curves it was cited for are stated in 7.1 on GeometricMeasureTheory §§1.1–1.2, and DifferentialGeometry's section on rectifiable curves does name GeometricMeasureTheory as their owner (read on main). |
| Scope: "the Allen–Cahn and Alt–Caffarelli functionals in PhaseTransitionsAndFreeBoundaries" | 4.3, Scope | no roadmap of that name is on main or open; the Allen–Cahn objects the filed definitions need are stated in 4.3 (see C01). |

## Beyond the filed text

Strong and approximate strong differentiability, jet uniqueness, Rademacher (1.6); selection,
splitting, decomposition, extension (1.3); regular points (1.9); generalised-C¹ maps (1.10); the
isometry ι and the agreement theorem (1.2, 2.2); the boundary double cover theorem and λ̄ = w₁
(3.3); the extrinsic form and metric independence of 𝐅 (3.2); critical sets and continuous classes
(4.1); the Allen–Cahn energy varifold (4.3); integral functionals in general (5.1); the ellipticity
ratio (5.3); relaxed minimizers (5.5); stability and the energy–momentum identity (6.2). Each was
checked like the rest; R02, R03 and R05 are in added text.

## Adversarial table

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 1.2 G_s, ι | (S, 1), (S, −1), S = [[a]] + [[−a]]; (Q[[P]], 1) vs (S, −1) | 2a² + 2a² + 0 = 4a², distance 2a; 0 + |S ⊖ η|² + Q|P − η|² = G(Q[[P]], S)² by the splitting; ι-distance across signs |T ⊖ η|² + |S ⊖ η|² + Q|Δη|² | holds; agrees with DeLellisHirschMarcheseStuvard2022 (2.6), Proposition 2.6 |
| 1.5 polar form | unit disc, y = ½ | y/|y| = 1 ∉ B₁ | R02 |
| 1.6 jet uniqueness | block {L_j}, {L′_j} | ∏(s − ζᵀL_j h) = ∏(s − ζᵀL′_j h) as polynomials; factors linear in s, monic | holds |
| 1.8 graph current | [[x]] + [[−x]] on [−1, 1] | J = √2 per sheet, mass 2 · 2√2 = 4√2; ∂ = δ_(1,1) + δ_(1,−1) − δ_(−1,−1) − δ_(−1,1); properness of x ↦ (x, f_i(x)) into Ω × ℝⁿ | holds |
| 1.10 generalised-C¹ | [[x]] + [[−x]]; [[0]] + [[|x|]]; [[√|x|]] + [[−√|x|]] | Df₁|₊ = −1 = Df₂|₋ (crosswise match, C¹); 0 vs −1 (no match, not differentiable in 1.6); arcs (±t, ±t²) all tangent to one line, so 0 ∉ C_f and ±√|x| not differentiable | holds; R_f ∩ C_f = ∅ since f_Q − f₁ ≥ 0 vanishing on the spine has zero gradient there |
| 2.1 Sobolev maps | √z on the disc; [[x]] + [[−x]]; Ω = ℝ^m; φ ≡ 1 | |D√z|² = 2|1/(2√z)|² = 1/(2|z|), two sheets 1/|z|, ∫ = 2π; ∫_{−1}^{1} 2 = 4; G(u, Q[[e]]) ≥ √Q/2 on {|u| ≤ √Q/2}; 1 ∉ Lᵖ(ℝ^m) | holds; R06 on the hypothesis |
| 2.2 special Sobolev | (w, 1); ([[x]] + [[−x]], sign x) | Dir(w ⊖ η) + 0 + Q Dir(η) = Dir(w); 2 + 2 + 0 = 4 | statement holds; route R03 |
| 2.3 competitor classes | v with trace of u on ∂Ω′, Ω′ ⋐ Ω″ | G(v, T) − G(u, T) ∈ W₀^{1,2}(Ω′), zero extension, glued map differs from u on a compact set | holds |
| 2.4 frequency | √z; harmonic P of degree d; rescaling; Q[[c]], c ≠ 0; Q[[0]] | D = 2πr, H = 2r · 2πr, I = ½; I = d; ρ^{2−m}/ρ^{1−m} gives I(ρr); 0; H ≡ 0, no I | R01 for the zero map |
| 3.3 double cover | T, T′ near T₀ = ∂U₀; two spheres | small fillings of mass ≤ C·F; Q(T) − Q(T′) − Q″ has mass ≤ 3Cδ < vol M so is 0; in top degree F = M, so the two sheets are open; four cycles 0, [[M₁]], [[M₂]], [[M]] | holds given the two planned sections; C04 |
| 3.4 sweepouts | slices of S^{n+1}; j ≤ k | lift runs 0 → [[S^{n+1}]]; λᵏ = λʲ ∪ λ^{k−j} | holds |
| 3.5 volume spectrum | c²g; slices | masses ×cⁿ, balls B_r^{c²g} = B_{r/c}^g; |Sⁿ|(1 − t²)^{n/2} ≤ |Sⁿ| | holds |
| 4.2 almost minimizing | least-mass T; V = 0; two metrics on G_n(M) | M(T_N) ≥ M(T); M(T_N) ≥ −ε; choose ε ≤ ε′ with 𝐅_d < ε ⇒ 𝐅_d′ < ε′ | holds; C02 |
| 4.3 Allen–Cahn | W = (1 − u²)²/4; tanh(x₁/(√2 ε)) | σ_W = (4/3)/√2 = 2√2/3, Guaraco √2/3; u′ = (1 − u²)/(√2 ε), εu′²/2 = W/ε, −ε²u″ = u(1 − u²) = −W′; ∫ σ_W⁻¹√(2W)|u′| = 1 | holds; same varifold as Guaraco2018 §3.4 since √(2W) = 2√(W/2) |
| 4.4 min-max hypersurface | x_j with M(Φ_j(x_j)) ≥ sup − 1/j | mass of the limit = L on compact M; dim sing ≤ n − 7 = codimension 7 | holds |
| 5.2 growth | double phase; p = q; |z|^p log(e + |z|); q′ ≥ q | L = max(1, ‖a‖_∞); 2L; log ≥ 1 and ≤ C(1 + |z|^{q−p}); |z|^q ≤ |z|^p + |z|^{q′} | holds |
| 5.3 ellipticity | |z|^p; Marcellini along te₁, n ≥ 2 | eigenvalues p|z|^{p−2}, p(p − 1)|z|^{p−2}; smallest p(1 + t²)^{(p−2)/2}, largest ~ t^{q−2} | holds |
| 5.4 local minimizers | harmonic u | cross term 0 for φ ∈ W₀^{1,2}(B) | holds |
| 5.5 relaxation | constant sequence; |z|^p; U′ ⊆ U | ≤; weak lower semicontinuity; restriction | holds; on balls ℱ̄ = ℱ for |z|^p also when q > p, by density of W^{1,q}(B) |
| 5.6 Lavrentiev gap | convex F; Maniá with u = x^{1/3}, u = x | Fatou + closed convex sublevels; 0; 8/105; 0 ∈ E | R05 on one step |
| 6.1, Conventions | 1-D Dirichlet, both conventions | ∫u′²ξ′ − 2∫u′²ξ′ = −∫u′²ξ′ along Ψ_t⁻¹, + along Ψ_t | holds |
| 6.2 stationarity | E = ∫F(Du); λx_n⁺; area; ½|z|² | d/dt ∫F(Du(I + tDξ)⁻¹) det(I + tDξ) = ∫T_{ji}∂_iξ_j along Ψ_t⁻¹; λ²∫ξ_n − Q²∫ξ_n; ∂F = F P g⁻¹, T = √det g · g⁻¹; T = ½|Du|² I − DuᵀDu = S_u of HarmonicMapsDictionary §4.3, whose "minus the integral" matches the sign here | holds |
| 7.1 Möbius energy | unit circle; right-angled corner | 2[−½cot(θ/2) + 1/θ]₀^π = 2/π, E = 4; (s² + t²)⁻¹ − (s + t)⁻² > 0, degree −2 | holds |
| Planned: small fillings mod p | T = R + ∂S mod p, M(R) + M(S) ≤ 2F | R a small cycle mod p, filled with mass ≤ C·M(R)^{(k+1)/k}; total ≤ C′F | holds |
| Planned: constancy mod p | nonorientable U, p = 3 and p = 4 | c ≡ −c: c = 0; c ∈ {0, 2} | C03 |

## Dependency and section checks

Direction check: "GeometricCalculusOfVariationsDictionary is not in the merge order yet; checked
as if placed after PolyhedralAndCubicalComplexesDictionary … depcheck: 93 roadmaps, 391 edges,
0 problem(s)". No UPWARD or CYCLE line.

Section check: "citations of roadmaps not on main read against the head of the open pull request
that adds each: HarmonicMapsDictionary; PolyhedralAndCubicalComplexesDictionary … sections:
0 finding(s)". R04 is raised although the check is silent: the form is the defect, and this
roadmap has the section whose number is at risk.

Planned additions (both to GeometricCurrents, on main, end of G4 after G4k, which is that layer's
last unit on main and at both open revisions of GeometricCurrents): no roadmap, Mathlib or Tau
Ceti states either (GeometricCurrents has real constancy in G1, integral constancy in G2 and
integral small-cycle filling in G4a, none modulo p; neither open revision adds them); both belong
to that layer; the README lists both under that supplier as sections the package adds. Small
fillings is general as planned; constancy: C03.

## Verified sound

- Supplier sections opened on main and found to state what is used: GeometricCurrents G1, G2
  (weighted coarea, `Distribution.IsIntegerRectifiable`), G4a, G4c, G4e, G4f, G4g, G4h, G6.1,
  G6.7; Varifolds §§1.2–1.4, 2.2, 2.3, 3.1, 4.3, 5.2, 9.1; GeometricMeasureTheory §§1.1, 1.2, 2.2,
  Layer 5, §7.3; PDE §§1.1, 1.2, 1.6 (ker T = W₀^{1,p} for p < ∞); SobolevMapsBetweenManifolds
  §§1.2, 2.2, 4.1 (§2.1: R03); VariationalMethods §§1.1–1.2; EllipticSystemsAndElasticity §1.1;
  MathematicalStatisticsHigherOrderAndResampling §1.2 (value min(a, 2)); AlgebraicTopology §6.2;
  CharacteristicClasses §1.5 (w₁ as the pullback of the generator, Möbius and trivial lines);
  RiemannianGeometry/MinimalSurfaces §2.1. At the open heads: HarmonicMapsDictionary §§4.3, 7.1;
  PolyhedralAndCubicalComplexesDictionary §§4.1, 4.2 (I(m, j), X(j), n(i, j)).
- Library names opened at the pins (name and file): Tau Ceti `MeasureTheory.boundedLipschitzDist`
  (MeasureTheory/Measure/BoundedLipschitzDist.lean), `TauCeti.mapDirichletEnergyOn` with density
  half the squared Frobenius norm (Geometry/Manifold/Riemannian/ParametricArea/Basic.lean),
  `TauCeti.riemannianVolume`, `TauCeti.CountablyRectifiable`, `TauCeti.HasWeakFDerivOn`,
  `TauCeti.W1p`, `Wkp0.extendByZeroₗᵢ` (Analysis/Sobolev/Wkp/Extension.lean),
  `Distribution.IsIntegerRectifiable`, `TopCat.singularCup`; Mathlib
  `LipschitzWith.ae_differentiableAt`, `LipschitzOnWith.extend_real`,
  `Convex.toWeakSpace_closure`, `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`,
  `naturalParameterization`, `eVariationOn`, `IsCoveringMap`, `AnalyticOnNhd`, `Distribution`,
  `MeasureTheory.Measure.toSphere`. All exist.
- Sample of 15 targets against the texts (arXiv versions, by the worker's extractions): 1.8
  (DeLellisSpadaro2015 Lemma 1.1, Definitions 1.3, 1.6, 1.10, Proposition 1.4, Lemma 1.9,
  Corollary 1.11, Theorem 2.1); 1.10 (MinterWickramasekera2024 Definitions 1.1–1.4, the set C_f,
  Remarks (1)–(2)); 2.1 (DeLellisSpadaro2011 Definitions 0.5–0.7, (0.2)–(0.3), Propositions 4.1,
  4.2, 4.4, 2.17, Corollary 2.7, Definition 2.6, Definition 1.9, Theorem 1.13); 2.2
  (DeLellisHirschMarcheseStuvard2022 Definitions 2.1–2.7, 3.1, (3.1), Proposition 2.6, Corollary
  2.8; DeLellisHirschMarcheseSpolaorStuvard2026 Section 3); 2.4 (DeLellisSpadaro2011 Definition
  3.13, Theorem 3.15; DeLellisHirschMarcheseStuvard2022 Definition 9.1): R01; 3.3
  (MarquesNeves2017 Lemma 3.2; Zhou2020): N02; 3.4 (MarquesNeves2017 Definition 4.1, Remark 4.2);
  3.5 (MarquesNeves2017 Definition 4.3; Zhou2020 Definition 5.1); 4.3 (Guaraco2018 §§3.1, 3.4);
  4.4 (MarquesNeves2017 Definition 2.6, Proposition 2.7; MarquesNeves2016 Theorem 3.8; Zhou2020
  Section 5); 5.2, 5.4, 5.5, 5.6 (DeFilippisMingione2025 (1.10)–(1.15), Definitions 1–3); 6.2
  (ChanFernandezRealFigalliSerra2026 (3.2)–(3.3), Definitions 3.1, 10.1). Every number and
  hypothesis agrees except as the remarks say. The author flagged no locator as unverified.
- Principles: no route-specific shortcut, no re-planned roadmap, no algorithm, no Lean file at
  this stage (elaboration and the one-tactic probe do not apply; this lane does not elaborate).
  No machine path, pull-request number or process word in the README or the manifest.
- Organisation: seven layers named by their mathematics; Layers 1–2 draw on five sources and do
  not follow the chapters of the most cited one.
- Downstream use: De Lellis–Hirsch–Marchese–Spolaor–Stuvard's structure theorem for
  Dir-minimizing special Q-valued functions (README consumers), 6 clauses: special Q-points → 1.2;
  W^{1,2}(Ω, 𝒜_Q) → 2.2; Dir-minimizing → 2.3; Sing(u) → 1.9; frequency I_x(0) → 2.4 (with R01);
  α-homogeneous → 1.5.
- Downstream use: De Filippis–Mingione's theorem that a relaxed minimizer under (p, q)-growth and
  ellipticity minimizes ℱ (README consumers), 5 clauses: integrand and ℱ → 5.1; growth → 5.2;
  ellipticity → 5.3; relaxed and local minimizer → 5.4, 5.5; Lavrentiev gap → 5.6.
- Downstream use: ω_k(M) = Σ m_i area(Σ_i) for min-max hypersurfaces (Zhou2020 Section 5, quoting
  Marques–Neves), 4 clauses: ω_k → 3.5; sweepouts and nonconcentration → 3.1, 3.4; hypersurfaces
  with multiplicities → 4.4; regular and singular sets → Varifolds §9.1.
- Filed text: 25 sections compared; departures: R06.

Overlap check: read GeometricCurrents (main and its two open revisions), Varifolds,
GeometricMeasureTheory, MinimalSurfacesInThreeManifolds, MinimalConesAndBernsteinProblem,
HarmonicMapsDictionary; shared objects: two-valued sections and the stress–energy tensor, owner
HarmonicMapsDictionary (cited); cycle spaces and currents modulo p, owner GeometricCurrents
(cited); Simon–Smith sweep-outs of MinimalSurfacesInThreeManifolds Layer 10 are a different
object, and that roadmap and Varifolds both say Almgren–Pitts min-max is in no roadmap;
double-well potentials and surface tension are also in AllenCahnPhaseTransitions §1.1, an open
roadmap outside the merge order (C01).

Source independence: 12 passages compared with 8 sources, one sentence of eleven words shared
(N01), none above the limit; largest share DeLellisSpadaro2011, 24 of about 113 citations; contents
compared with DeLellisSpadaro2011 (Chapters 1–5: elementary theory, extrinsic theory, regularity,
intrinsic theory, improved estimate): independent.

Research link: the roadmap states the vocabulary in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard
(2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025),
Chan–Fernández-Real–Figalli–Serra (2026) and Bishop (2025) state their main theorems; README
"Downstream consumers" and the texts read.

Scope: mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Mem. AMS 211 (2011), Comm. Pure Appl. Math. 75 (2022), J. AMS 37 (2024), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025); venues as the filed DOIs and the References give them, publishers' pages not opened.

## Not verifiable

- Bishop2025 (1.1) and Definition 8: the numbers and their place were confirmed, but the displayed
  formula is unreadable in the recognised text, so the normalisation of the Möbius energy in 7.1
  was checked only by the value 4 on the circle.
- OHara1991 and HutchinsonTonegawa2000: paywalled, cited without locators, not read.
- Agreement of arXiv and published numbering for the sources (question above).
- HirschSpolaor2026 Definition 1.1, MarquesNeves2014 Section 4, LiWang2025, Bellettini2025 and
  HeWentworthZhang2026 were outside the sample and were not opened.
- Ownership against open pull requests was checked by searching the open roadmaps for the
  objects named in the Overlap line and by reading the roadmaps listed there, not by reading
  every open roadmap.

## Source issues

- **Misprint** in DeLellisSpadaro2011 at Corollary 3.16, equation (3.41): the source says a map on B_ϱ is α-homogeneous when f(y) equals |y|^α times f at the point ϱy/|y|; it should be (|y|/ϱ)^α times that value; affects a stated result.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "99ffb89a283ba73cba7f2e8b689f6b91992127ee", "job": "REV-DESIGN-GeometricCalculusOfVariationsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-l"} -->
