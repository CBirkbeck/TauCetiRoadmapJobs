# Review of SmoothRepresentationsOfLocalGroups (pull request #9352 at 19f309c)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 134 changed lines since `4dc9198`. The new Layer SR.6a (§§SR.6a.1–SR.6a.7), the overview and scope sentences that announce it, its supplier lists and its five references were checked statement by statement against Lanard, Meyer–Solleveld, Eteve's thesis and Fu, and against the supplier sections it cites; the mathematics computed correctly in every instance tried. One finding blocks: the hypothesis on the group is stated three different ways, and in equal characteristic it is narrower than the theorem the layer rests on and than the layer's own mixed-characteristic case. There are three small corrections and four format notes, none blocking; DeBacker–Reeder could not be read, so its four locators are unverified, and one question on the new two-way citation with LanglandsParametersAndPacketsDictionary is left to the human reviewers.

## R01 (P2) — The depth-zero decomposition is stated for unramified groups only in equal characteristic, although its source and its own mixed-characteristic case cover every group split over an unramified extension

An implementer cannot tell which groups §§SR.6a.1–SR.6a.4 are to be proved for, and the equal-characteristic case is cut down to the setting of one application. The layer's opening (line 5175) says "take first E = 𝔽_q((t)) and G the generic fibre of a reductive group over 𝔽_q[[t]]", so in equal characteristic G is unramified, hence quasi-split; the next sentence takes, over finite extensions of ℚ_p, every "G connected reductive over E split over an unramified extension", which includes the non-quasi-split inner forms (for instance the units of a division algebra). The Summary (line 58) gives a third reading, "an unramified group and its pure inner forms", which is narrower than the mixed-characteristic sentence (the units of a division algebra are an inner form of GL_n that is not pure, as H¹(E, GL_n) is trivial) and wider than the equal-characteristic one.

The theorem the section rests on makes no such distinction: Lanard's Théorème 3.4.5 is for k any nonarchimedean local field and G connected reductive and split over the maximal unramified extension (Lanard, arXiv 1703.08689v2, lines 25, 54 and 862). Every supplier the four sections cite is already at that generality: LanglandsParametersAndPacketsDictionary §8.1 takes "a nonarchimedean local field with residue field 𝔽_q" and G splitting over an unramified extension, and ReductiveGroupsPartII works over henselian discretely valued fields with perfect residue field. §SR.6a.2 itself asks to "check the effect of inner descent", which has no content for an unramified group.

The smallest change: open the layer with one hypothesis for §§SR.6a.1–SR.6a.4, "E a nonarchimedean local field with residue field 𝔽_q and G connected reductive over E, split over an unramified extension", keep Eteve's unramified group over 𝔽_q((t)) as the first instance, and make the Summary sentence say the same ("of a group split over an unramified extension"). The restriction of §§SR.6a.5–SR.6a.7 to finite extensions of ℚ_p and to pure inner forms of a quasi-split group stays as it is.

## C01 — The module docstring of `Suggested.lean` does not say that the SR.6a headlines are not statable

The docstring lists, layer by layer through SR.6, which headline theorems cannot be stated at the pins and what each lacks; the new layer's two headlines (the decomposition of the depth-zero category by labels in §SR.6a.4, the irreducible supercuspidal compact inductions and their equivalence criterion in §SR.6a.6) are absent from it and from the file. They are not statable: the pinned Tau Ceti has valued root data, apartments and facets abstractly (`TauCeti/GroupTheory/BruhatTits/`) and parahoric subgroups of GL_n only, with no parahoric group scheme or reductive quotient of a general group, no Lusztig series and no dual torus. One sentence in the docstring saying so would complete it.

## C02 — Another open pull request adds a depth-zero layer at the same place, and the description states no order

Pull request #3027 adds to this README, directly after SR.6, a "Layer SR.7: depth zero" (§SR.7.1 depth zero and Jacquet modules, §SR.7.2 depth-zero supercuspidal representations of GL_n). A trial merge of this head with its head as last fetched (`bc61eb1`) conflicts in five passages of this README: the Summary sentence on SR.6, the layer order, the sentence on what SR.6 uses, the insertion after SR.6, and the ownership paragraph. The description names #3027 only to explain the choice of the id SR.6a. It would help to say that whichever merges second merges `main` in and keeps both layers, and that §SR.6a.6 (regular elliptic torus characters, any G) and §SR.7.2 (GL_n, every cuspidal representation of the finite quotient) are the two compact-induction statements, neither replacing the other.

## C03 — The description does not say that this roadmap gains two supplier roadmaps

Its "Dependencies" paragraph lists the suppliers added to Layer 8 of LanglandsParametersAndPacketsDictionary only. This README gains `### From TauCetiRoadmap.DeligneLusztigTheory` and `### From TauCetiRoadmap.LanglandsParametersAndPacketsDictionary`, neither of which it cited before, and with the second the two roadmaps now cite each other (SR.6a uses §§8.1–8.3; §8.6 uses §§SR.6a.5–SR.6a.7). A sentence such as "SmoothRepresentationsOfLocalGroups SR.6a adds DeligneLusztigTheory §§1.2–1.5, 1.7–1.9, 3.1, 3.7–3.9 and LanglandsParametersAndPacketsDictionary §§8.1–8.3 as suppliers" would state it.

## N01 — TeX-only subscripts and superscripts outside code spans

`∑_{a ⊂ Σ}`, `∑_{x ∈ Σ}` and `⋂_{x ∈ Σ}` in §SR.6a.4 (lines 5212, 5214) and `V^{P_a⁺}` in §SR.6a.1 (line 5188) are written with braces in running text; put each formula in a code span.

## N02 — The link for Eteve's thesis points to a page of its advisor

The thesis is deposited on HAL (tel-04323431); that link is the one a reader can rely on, and Fu's bibliography cites it there.

## N03 — "Lanard I" names no entry of the reference list

§§SR.6a.2 and SR.6a.3 cite "Lanard I §3.4" and "Lanard I §§1–2"; the reference entry is "T. Lanard, Sur les ℓ-blocs de niveau zéro des groupes p-adiques" with no such label. Add the label to the entry or drop the numeral.

## N04 — Untouched text: seven names in code font are declared nowhere

`SmoothRep.jacquetFunctor` (line 1701), `LocalIntegration.modularCharacter_eq_adjointModulus` (1669), `PointTopology.generalLinearPointsHomeomorph` (2037), `NormTorus.quadraticData` (2216), `LevelSubgroups.normOneTorus_parahoric_index` (2217), `BruhatTits.torusValuationMap` (2554) and `HeckeRing.GLn.polynomialRingEquivTwo` (5593) occur neither in this roadmap's `Suggested.lean` nor in the pinned Mathlib and Tau Ceti, so a reader cannot tell a proposed name from an existing one. For a separate pull request: say that they are proposed names, or name the roadmap that declares them.

## Questions for the author

- §SR.6a.4 lists ReductiveGroupsPartII §RG2.2.4 among its needs. That section holds the lattice-chain buildings of GL and GSp, the division-algebra building, the tree of SL_2, Ihara's amalgam and the buildings of tori and anisotropic groups; which of these does the decomposition use? The hull, convexity and the facets come from §§RG2.2.1–RG2.2.2, which §SR.6a.1 already carries. I could not decide it from the route as written.
- DeBacker–Reeder is cited for Lemma 2.7.2 (the lift of y_λ to a cocycle of class r(λ)), Lemma 4.5.2 and Theorem 4.5.3, pp. 832–833. Are these the numbers of the Annals version? I could not read it (below).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| SR.6a opening: hypothesis on E, G | equal char.; mixed char.; D^× inner form of GL_n | line 5175: unramified only; line 5177: all unramified-split; Summary: pure inner forms; Lanard 3.4.5: all | inconsistent, narrowed | R01 |
| SR.6a.1 V ↦ V^{P_a⁺} exact; V = ∑_a V^{P_a⁺} | G = G_m; GL₂ vertex and edge | P⁺ pro-p, p invertible in k: averaging splits; g·V^{P_a⁺} = V^{P_{ga}⁺}, so the sum is G-stable | true | none |
| SR.6a.1 image of P_a in M_b(𝔽_q) | GL₂: a edge, b vertex | image = B(𝔽_q); radical P_a⁺/P_b⁺ = U(𝔽_q); Levi T(𝔽_q) = M_a(𝔽_q) | true; ReductiveGroupsPartII §RG2.3.3 states it | none |
| SR.6a.2 ξ_a and s ↦ σ⁻¹(s^q) | split GL₂; T = Res of G_m over the unramified quadratic extension | GL₂: S = {a,b} with {a^q,b^q} = {a,b}; Res torus: b = a^q, a^{q²} = a, q²−1 labels = number of characters of 𝔽_{q²}^× | agrees with §8.1 and with nσ(s)n⁻¹ = s^q (Fu (5.19)) | none |
| SR.6a.2 Check (GL₂) | Iwahori quotient T(𝔽_q), labels (a,b) | ordered pair (a,b) ↦ {a,b}; {a, a^q} with a of order ∤ q−1 lies in S, preimage at the edge empty | true, tests the map | none |
| SR.6a.3 e_a(s) = a_a e_b(s) = e_b(s) a_a | GL₂ vertex/edge; s = {a,b} split; s = {a,a^q} | split: e_s a_U = a_U(e_{(a,b)} + e_{(b,a)}); cuspidal label: both sides 0 (empty sum) | true; Lanard Prop. 2.1.2, 2.2.1 | none |
| SR.6a.3 commuting, product, hull identity | adjacent x, y; z ∈ H(x,y) adjacent to x | e_x e_y = e_x a_x a_y e_y = e_{[x,y]}; identity (2) of Lanard Déf. 1.0.1 = Meyer–Solleveld Def. 2.1(b) | matches sources | none |
| SR.6a.4 alternating sum is the support projection | Σ a vertex; Σ an edge | vertex: e_x; edge: e_x + e_y − e_x e_y, image e_xV + e_yV, kernel ker e_x ∩ ker e_y | true; Meyer–Solleveld Thm 2.12, Def. 2.7 | none |
| SR.6a.4 different labels annihilate | adjacent x, y; s ≠ s′ | e_x(s)e_y(s′) = e_a(s)e_a(s′) = 0 for a = [x,y] | true; Lanard Lemme 2.3.4 | none |
| SR.6a.4 LS_G(π) = ξ_a(LS(ρ)); detecting cuspidal constituent | GL₂ depth-zero supercuspidal; unramified principal series | supercuspidal: vertex, ρ = cuspidal σ, label {a,a^q}; principal series: edge, ρ = (1,1), label {1,1} = vertex label of 1 and St | true; Fu Thm 2.2.7(1), Eteve (4.17) | none |
| SR.6a.5 fixed point of t_λ d | GL₂, d the swap, λ = (m,n); SL₂, d = −1, λ = 0, 1 | GL₂: reduced solution x₁−x₂ = (m−n)/2, enlarged lift iff m+n = 0 iff λ ∈ X_w; SL₂: x = λ/2, the two vertex classes | true | none |
| SR.6a.6 equivalence iff λ − μ ∈ (1−d)X | SL₂: (0,2), (0,1); GL₂ | SL₂: (1−d)X = 2ℤ, vertices 0 and 1 conjugate, 0 and ½ not; GL₂: X_w = (1−d)X, one member | agrees with §8.6 Checks | none |
| SR.6a.6 self-intertwiner lies in Z(G)(E)P | PGSp₄ at the non-special vertex | stabiliser of the vertex exceeds Z·P by index 2; excluded only by regularity for the full centraliser (§8.2), which the route invokes | hypothesis present | none |
| SR.6a.7 reduction of the finite type | ℓ ∤ p·order of the finite quotient | DeligneLusztigTheory §3.9 states exactly this for stable lattices, with ℓ ∤ p|H| | supplied | none |
| Seeded sample: "Invariants under compact open subgroups" (SR.0.3), cited by SR.6a.1 | as used: exactness of invariants | untouched and unaffected by the change; the other fourteen sampled targets lie in untouched, uncited text | not re-reviewed | none |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.6a.1 | ReductiveGroupsPartII §§RG2.2.1–RG2.2.3 | yes | yes | building, facets, reduced building, descent |
| SR.6a.1 | ReductiveGroupsPartII §RG2.3.3 | yes | yes | parahoric, reductive quotient, nested facets and parabolics |
| SR.6a.1 | ReductiveGroupsPartII §§RG2.3.6–RG2.3.7 | yes | yes | G_{x,0+} pro-p; Lang's theorem |
| SR.6a.2 | ReductiveGroups §§7.1–7.5, 7a.1–7a.5 | yes | yes | tori, Weyl group, rational tori |
| SR.6a.2 | ReductiveGroupsPartII §§RG2.1.1, RG2.1.4, RG2.2.3, RG2.4.1, RG2.5.1–RG2.5.2 | yes | yes | apartment, Iwahori–Weyl group, dual group and its action |
| SR.6a.2 | LanglandsParametersAndPacketsDictionary §8.1 | yes, at this head | yes | defines S and the relation nσ(s)n⁻¹ = s^q |
| SR.6a.2 | DeligneLusztigTheory §§1.8, 3.1 | yes (3.1 at this head) | yes | finite labels and their Frobenius condition |
| SR.6a.3 | DeligneLusztigTheory §§1.5, 1.8, 3.7–3.8 | yes (3.7–3.8 at this head) | yes | central idempotents e_s; e_s a_V = a_V ∑ e_t |
| SR.6a.3 | ReductiveGroupsPartII §§RG2.2.1–RG2.2.3, RG2.3.6, RG2.4.2 | yes | yes | pro-p factorisations |
| SR.6a.4 | ReductiveGroupsPartII §RG2.2.4 | yes | unclear | question above |
| SR.6a.5 | LanglandsParametersAndPacketsDictionary §§8.2–8.3 | yes, at this head | yes | X, ϑ, w, d, X_w, r, T, the torus character |
| SR.6a.5 | ReductiveGroupsPartII §§RG2.1.4–RG2.1.5, RG2.2.1–RG2.2.3, RG2.3.3–RG2.3.4, RG2.3.7, RG2.4.1–RG2.4.2 | yes | yes | Kottwitz map, hyperspecial points, Lang lifting |
| SR.6a.6 | DeligneLusztigTheory §§1.2–1.4, 1.7–1.9 | yes | yes | sign, irreducibility in general position, cuspidality |
| SR.6a.6 | LanglandsParametersAndPacketsDictionary §§8.2–8.3 | yes, at this head | yes | regularity, central restriction |
| SR.6a.7 | DeligneLusztigTheory §3.9 | yes, at this head | yes | reduction at good primes |

- Source locators checked against the text: 17 (Lanard Prop. 2.1.2, 2.2.1, 2.3.5, 3.4.4, Thm 3.4.5, Déf. 1.0.1, §3.4; Meyer–Solleveld Def. 1.5, Thm 2.12, Thm 3.1; Eteve Def. 4.3.4, (4.14), (4.17), Thm 4.3.7; Fu Def. 2.2.4, Thm 2.2.7(1), Lemma 5.2.1 on printed pp. 57–58); all hold.
- Library locations opened at the pin: `TauCeti/GroupTheory/BruhatTits/` (ten files: abstract valued root data, apartments, facets, SL₂ tree) and `TauCeti/RepresentationTheory/Iwahori/Parahoric/` (GL_n only).
- Cross-roadmap citations resolved: 15 rows above, all sections found; the README at the merge base has 10 layers, the head keeps all 10 with their titles and adds SR.6a; no item removed.
- Dependency check: `depcheck: 169 roadmaps, 953 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4dc9198b3802 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): `sorry` the only warning. No declaration added, so no one-tactic probe was due.
- Fingerprints: the record classes the 59 units of this roadmap `editorial`; their statements, hypotheses and needs lines are byte-identical to `main`, and only the opening material (Summary, layer order) changed. The kind is right.
- Overlap check: read LocalFactorsOfTwistsAndTypes (owns the comparison of the depth-zero part of a Jacquet module with Harish-Chandra restriction, §2.1; SR.6a states none of it), SmoothRepresentationsOfLocalGroupsPartII, LocallyAnalyticRepresentationsOfLocalGroups; nothing shared. No other roadmap, on main or open, states the Lanard decomposition or the DeBacker–Reeder representations; #3027's SR.7 is C02.
- Filed text: none found.

Source independence: 9 passages compared with 4 sources (changed passages only), none shared; largest share Lanard, about 7 of 21 locators of the changed text; contents compared with Lanard §§1–3: independent (labels precede idempotents here, and §§SR.6a.5–SR.6a.7 have no counterpart there).

Research link: SR.6a.1–SR.6a.4 are the depth-zero decomposition of Lanard (2018), built on Meyer–Solleveld (2010), which Eteve (2023) and Fu (2026) use to compare Genestier–Lafforgue and Fargues–Scholze parameters with Lusztig labels; SR.6a.5–SR.6a.7 construct the DeBacker–Reeder (2009) representations. Rests on the README's references and on Fu §§1.5, 2.2, 5.

Scope: mainstream mathematics — the added targets are stated in Lanard, Compos. Math. 154 (2018), Meyer–Solleveld, J. reine angew. Math. 647 (2010), and DeBacker–Reeder, Ann. of Math. 169 (2009); venues read in the bibliographies of Fu and Lanard. Eteve's thesis and Fu's preprint are applications only. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- DeBacker–Reeder, Annals of Mathematics 169 (2009): no legal copy could be read (the journal site is not among the hosts available to this review, and no open-repository copy was found); Lemma 2.7.2, Lemma 4.5.2, Theorem 4.5.3 and pp. 832–833 are unverified. The mathematics of §§SR.6a.5–SR.6a.6 was checked by computation instead (rows above).
- The head of #3027 used for the trial merge in C02 is the copy fetched on 2026-12-14; a later head was not fetched.

## Source issues

- none

## For the human reviewers

- With this change SmoothRepresentationsOfLocalGroups and LanglandsParametersAndPacketsDictionary cite each other (SR.6a needs §§8.1–8.3; §8.6 needs §§SR.6a.5–SR.6a.7). No section cycle results and both checks pass; whether a two-way supply between roadmaps is wanted is yours to decide.
- Licence: Eteve's thesis is linked from its advisor's page in the README (line 5756); the HAL deposit tel-04323431 is the copy read here.
