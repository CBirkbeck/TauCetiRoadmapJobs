# Review of AdelicAlgebraicGroups (pull request #6701 at 11b3c3e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 115 changed lines since `ecfde0d`. Accepted: the folder now changes only by the two new sections §1.5a (lattice stabilizers) and §4.2a (strong approximation for any finite set of places), the [Oesterlé] locator of the two unimodularity items of §1.5, and the matching lines of the introductions, Scope, Dependencies, supplier contracts and References; the three findings of the previous review are repaired by the removal of §§2.6, 3.4a, 4.1a and 4.5a. I checked both new targets against [Borel], [Rapinchuk] and [Oesterlé] at their locators, on worked instances, and for a second owner on `main`; nothing blocks. One small correction (the description still lists six sections for this roadmap) and one format note; nothing is left for a human to decide.

## C01 — The description still says this roadmap gains six sections; the head adds two

A reader of the description expects measures of top forms, Tamagawa numbers and class-set integration in this folder, and they are not there. The bullet reads "**AdelicAlgebraicGroups (6).** Lattice stabilizers, measures of top forms, Tamagawa numbers of `G_m`, of groups with a unipotent radical and of tori, strong approximation for any finite set of places, and class-set integration." At this head the README adds two headings, "### 1.5a Lattice stabilizers" (line 1039) and "### 4.2a Strong approximation for an arbitrary finite set of places" (line 4384), and no §2.6, §3.4a, §4.1a or §4.5a. The total of 45 in the title is already right (22 + 14 + 2 + 2 + 2 + 1 + 1 + 1).

For the same reason the sentence "Apart from the READMEs named next, each is byte-identical to its version there" no longer holds for this README: against #3027's head it differs by 597 lines, the four sections #3027 keeps.

Text that would be right: "**AdelicAlgebraicGroups (2).** Lattice stabilizers and strong approximation for any finite set of places.", and, among the READMEs that differ from #3027's, "AdelicAlgebraicGroups' README differs as well: it has §§1.5a and 4.2a and not #3027's §§2.6, 3.4a, 4.1a and 4.5a, which stay in #3027."

## N01 — Clause (a) of *lattice-stabilizers* points forward to §4.3 for a fact its Route does not use

In §1.5a, line 1052, the parenthesis "that a compact subgroup of `GL_n(ℚ_p)` preserves a full `ℤ_p`-lattice is *Stable lattices for compact p-adic matrix groups*, §4.3" stands inside the statement of (a), while the Route of (a) uses only the closed embedding and `GL(M_v)`, and the *Needs* line does not list §4.3. A word such as "conversely" or "not used here" would tell an implementer that §1.5a does not wait for §4.3.

## Verified sound

Previous findings, against this head:

- R01 (§§2.6 and 3.4a restate OrbitMeasuresOnAdelicGroups): repaired. The head has no "### 2.6" or "### 3.4a" heading and no *top-form-measure*, *homogeneous-gauge-measure* or *tamagawa-multiplicative-group* target; the 115-line diff adds only §1.5a and §4.2a.
- R02 (§4.5a restates DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a): repaired, §4.5a is not added.
- R03 (*tamagawa-quadratic-norm-torus*): repaired, §4.1a is not added.
- C01, C02 of that review: their passages (§4.1a *Needs*; "Layer 6A, item 1") are no longer in the change.
- N01 of that review: repaired. The Layer 4 introduction (lines 3871–3874) and Scope (lines 5909–5912) now spell out "`G(F)·∏_{v∈S} G(F_v)` is dense in `G(𝔸_F)`" instead of "strong approximation with respect to `S`".

| statement | instances tried | values computed | result |
|---|---|---|---|
| §1.5a (a), `Stab_G(M_v)` compact open | `G = G_m`, `n = 1`; `G = GL₂`, `M_p = ℤ_p²` | `𝒪_v^×`; `GL₂(ℤ_p)`; preimage of a compact open under a closed embedding | holds |
| §1.5a (b), `Stab_G(M)` compact open when `M_v = L_v` almost everywhere | `GL₂/ℚ`, `M_v = diag(ϖ_v,1)𝒪_v²` at every `v` (hypothesis dropped) | stabilizer `∏ g_vGL₂(ℤ_v)g_v⁻¹` contains no `∏_{v∉T}GL₂(ℤ_v)`: not open | hypothesis needed, as stated |
| §1.5a (c) and its Check | `g = diag(p,1)`, `U = gGL₂(ℤ̂)g⁻¹` | `g[[a,b],[c,d]]g⁻¹ = [[a,pb],[c/p,d]]`; `(px,y) ↦ (p(ax+by), cx+dy)`; `(1,0) ↦ (a, c/p) ∉ ℤ_p²` | Check true; family differs from `L` |
| §1.5a (c) Route, finiteness of the sum | `U_v` compact, `Stab_G(L_v)` open | index `[U_v : U_v ∩ Stab_G(L_v)]` finite; `u_j ∈ GL_n(𝒪_v)` for almost all `v` | `M_v = L_v` almost everywhere |
| §1.5a, lattice definition against Mathlib | `Submodule.IsFullLattice` at the pin | `fg`, independence over `R` stays over `A`, `span = ⊤`; second field automatic over a fraction field | agrees |
| §4.2a *strong-approximation-any-places* | `SL₂/ℚ`, `S = {p}`; `D¹` definite, `S = {p}` split, `S = {∞}`, `S = ∅`; `PGL₂` | `SL₂(ℤ[1/p])` dense in `SL₂(ℝ)×∏_{ℓ≠p}SL₂(ℤ_ℓ)`; `SL₂(ℚ_p)` noncompact; `SU(2)` compact; `G_∅ = 1` | matches [Rapinchuk] Theorem 2.3; hypotheses all needed |
| §4.2a against §4.2 `Approximation.HasStrongApproximation` | `S ⊇ ∞`, `S = ∞ ∪ S_f` | predicate: components `1` at finite `v ∉ S_f`, free at all of `∞` = `G(F)·G_S` | the two statements coincide for `S ⊇ ∞` |
| §4.2 *strong-approximation-sufficiency* (sample, cited by §4.2a) | [Rapinchuk] Theorem 2.3, Remark 1, Definition | p. 12 (rapinchuk line 565), p. 12 (line 578), p. 7 (line 349) | locators right |
| §1.5 unimodularity items, new locator | `GL₂`; Borel subgroup of `SL₂` | `det Ad = 1` on `𝔤𝔩₂`; `det Ad(diag(t,t⁻¹)) = t²` on `Lie B` | [Oesterlé] I 5.3, 5.4 state modulus `‖det∘Ad‖⁻¹`, unimodular when reductive |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | ReductiveGroupsPartII, RG2.4 (`Decomposition.modularCharacter_eq_one`) | yes, README line 6066 and `Suggested.lean` line 330 at this head | yes | nonarchimedean unimodularity |
| 1.5 | RepresentationTheory/LieGroups, layer 9 | yes, "Layer 9: the Cartan, Iwasawa, and KAK decompositions" | yes | archimedean case; untouched *Needs* |
| 1.5a | Mathlib `Submodule.IsFullLattice` | yes, `Mathlib/Algebra/Module/Lattice/Full.lean` | yes | |
| 1.5a | Tau Ceti `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective` | yes, `TauCeti/Topology/Algebra/PointTopology/Functoriality.lean` | yes | needs a T1 coefficient ring; `F_v`, `𝔸_{F,f}` are |
| 1.5a | §§1.2, 1.3, 1.4, 1.5 items named; §4.3 *Stable lattices* | yes (lines 808, 954, 1024, 4490) | yes | §4.3 only as a pointer (N01) |
| 4.2a | §4.2 *strong-approximation-sufficiency*, *quaternion-norm-one-strong-approximation*; §1.2; §0.3; §1.3 | yes (lines 4324, 4038) | yes | no other roadmap cited |

Downstream use: §4.2a, 5 clauses: `G` connected absolutely almost simple simply connected → §4.2 hypotheses (Tau Ceti `simplyConnectedSemisimpleCommHopfAlgProperty`); finite nonempty `S` → stated; `G_S` noncompact → stated; embedding in `G(𝔸_F)` → §1.2, §0.3; density → this target.

- Source locators checked against the text: 7 ([Borel] §2.1 p. 11, borel line 283; §8.7 pp. 28–29, lines 1000–1015; [Oesterlé] I 5.3 and 5.4, p. 23, oesterle lines 470–477; [Rapinchuk] Theorem 2.3 p. 12, Remark 1 p. 12, Definition p. 7).
- Library declarations opened at the pins: 3 (`Submodule.IsFullLattice`, `Submodule.IsLattice`, `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective`).
- Cross-roadmap citations resolved: 2 in changed items; 8 internal targets.
- Record: headings at the merge base 69, at the head 71; none removed, retitled or renumbered; the 13 deleted lines are rewraps and the §1.5 locator.
- Outside the folder: only the pull request's own nine other folders change.
- Dependency check: `depcheck: 41 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 `declaration uses sorry` warnings and nothing else; the file is unchanged from `main`, so no `#check` comparison was needed. The Summary's strong-approximation headline (`S ⊇ ∞`) remains stated as `Approximation.hasStrongApproximation_of_simplyConnected`.
- Other open pull requests on this folder: #3027 conflicts in this README (it carries the same two sections and four more); the description states the rule (whichever merges second is rebased). #4856 and #5417 merge cleanly.

Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared. AdelicUnitaryGroupsAndAlgebraicModularForms §2.3 states the additive-group case and cites AdelicAlgebraicGroups §4.2; HermitianFormsAndLattices §2.5(d) (the `SU(V)` case of §4.2a) and OrthogonalTamagawaAndLatticeMass (stabilizers of quadratic lattices on its own carriers) are consumers' special cases; this roadmap owns the general statements of §§1.5a and 4.2a.

Source independence: 5 changed passages compared with 3 sources (changed passages only): §1.5a definitions and statement with [Borel] §§2.1, 8.7; §4.2a statement and its `S = ∅` Check with [Rapinchuk] Theorem 2.3 and p. 7; the §1.5 items with [Oesterlé] I 5.3–5.4; none shared beyond the statement of a theorem. Largest share [Borel] and [Oesterlé], 2 each of the 6 locators in the change. Arrangement not compared: no layer is added, removed or reordered.

Research link: reduction theory and approximation for adelic groups after Borel (1963), Kneser (1965) and Platonov (1969), as surveyed by Rapinchuk (2012); the README's downstream consumers use them for automorphic forms, locally symmetric spaces and Shimura varieties. Rests on the README's sources and [Rapinchuk] §2.

Scope: mainstream mathematics — the two added targets are stated in Borel, Publ. Math. IHÉS 16 (1963), read from Numdam; and in Kneser, J. reine angew. Math. 218 (1965), with Platonov, venues as given in the bibliography of Rapinchuk's survey (arXiv:1207.4425), which I read. No cited work is by the pull request's author.

## Not verifiable

- [Platonov–Rapinchuk], §7.4 (§4.2a, the archimedean places outside `S`): no legal copy available; [Rapinchuk], p. 12, points to that section for the theorem's history.
- [Kneser] (1965) and [Platonov] (§4.2a): no legal copy available; [Rapinchuk], Theorem 2.3, attributes the theorem to them.

Automatic checks set aside as false positives: the citation scan's "Lean names found nowhere" are names this roadmap's own `Suggested.lean` declares or its README plans (for example `Approximation.HasStrongApproximation`), not library citations.

## Source issues

- none

## For the human reviewers

- none
