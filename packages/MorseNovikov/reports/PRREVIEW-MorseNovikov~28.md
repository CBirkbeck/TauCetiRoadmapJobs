# Review of MorseNovikov (pull request #7146 at fa179e2)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 18 changed lines since `84200f8`. It checks the repointed citations of §6.1 and the two rewritten supplier-contract paragraphs. They are read against CerfTheory and HeegaardFloer at this head, the pinned Tau Ceti Cerf declarations and rt3 §2.2. One finding (P2): CerfTheory §2.5 states birth–death genericity only for paths of global functions, so it does not cover the local exact potentials of a closed one-form in a non-exact class, which is the case §6.1 needs. The chart-level statement the pinned Tau Ceti proves should be cited instead. There are three small corrections and one format note, none blocking, and a licence question carried over for a human.

## R01 (P2) — CerfTheory §2.5 is cited for the genericity of the local exact potentials of a closed one-form, but it states genericity only for paths of global functions

§6.1 builds generic fixed-cohomology families for arbitrary real classes. When the class is not zero, the only functions available are local potentials, and the cited statement does not apply to them. So the genericity input of the invariance theorem is unsupported as cited.

CerfTheory §2.5, birth–death genericity (line 431 of its README at this head), concerns a path in a relative triad space. By its §1.2 (line 192) such a path equals a fixed f₀ on the frozen region U at every t. Its closed-manifold bullet (line 473) concerns smooth functions on X. Take X = T² and α_t = dθ₁ + dh_t: no global potential exists, and on a chart disc the local potential θ₁ + h_t changes with t on every collar where ∂ₜh_t ≠ 0, so neither form applies. Yet the new contract says §2.5 is "applied to the local exact potentials of the generic fixed-cohomology one-parameter families of §6.1" (lines 2134–2135), and §6.1 (lines 1153–1155) calls it "relative partial-jet transversality". At the merge base the cited M.5 stated a transversality "for partial spatial jets … using localized polynomial perturbations … jet charts", which is a statement at chart level. CerfTheory itself credits the chart step to Tau Ceti: its From Tau Ceti contract calls it "relative birth–death genericity in a chart". Hutchings proves the closed-form statement (rt3 Lemma 2.11, pp. 222–223) by transversality of the graph of α_t, not through a global potential.

The smallest repair is to cite the chart statement that the pinned Tau Ceti proves:
- `TauCeti.exists_eqOn_zero_and_norm_lt_hasBirthDeathCriticalPointsOn_sub_mul_cubicPerturbation` (Analysis/Calculus/Morse/Cerf/Relative.lean). For a family on a finite-dimensional normed space that is C⁴ on a compact K and has only birth–death degeneracies for t outside (a, b), it gives arbitrarily small cubic perturbations, switched on by a cutoff of t that vanishes outside (a′, b′), after which the family has only birth–death degeneracies on K.
- `TauCeti.HasBirthDeathCriticalPointsOn.exists_pos_forall_hasBirthDeathCriticalPointsOn` (Cerf/Persistence.lean), for persistence from one chart to the next.

Put them in the sentence of §6.1, in its *Needs:* line and in the From Tau Ceti contract. Keep CerfTheory §2.5 for the exact case α_t = df_t, and reword lines 2132–2135 to say so.

## C01 — §6.1 takes the fold from CerfTheory §2.2 but does not say how its normal form becomes rt3's

CerfTheory §2.2 gives `c(t) + x₁³ + σ(t)x₁ + Q_k(x′)`, where all that is known of σ is σ(t₀) = 0 and σ′(t₀) ≠ 0. §6.1 then pins `x₁³/3 ± (t−t₀)x₁ − Σx_j²/2 + Σx_j²/2` in "the resulting Cerf chart" (lines 1159–1163). Getting from one to the other takes four steps:
- the coordinates y = 3^(1/3)x₁ and z_j = √2·x_j;
- dropping c(t), which does not change d_x;
- an increasing reparametrisation of t near t₀ for which 3^(−1/3)σ = ±(t−t₀);
- the sign of σ′(t₀) as the sign ± (+ is a death, − a birth, matching the Check at line 1188).

A clause saying so would close this. So would a pointer to HeegaardFloer §1.5 (M.5), which at this head writes out the conversion, reparametrisation included.

## C02 — Scope and ownership does not name CerfTheory among the owners whose constructions are consumed

The paragraph at lines 1749–1757 names MorseTheory, HeegaardFloer Lane M and F0.6, DifferentialGeometry, AlgebraicTopology and GeometricTopology. It does not name CerfTheory, which after this change owns the fold and the genericity that §6.1 consumes. A sentence would fix this: "CerfTheory §§2.2 and 2.5 own the family normal form at a birth–death point and birth–death genericity."

## C03 — Untouched text: §6.1, *Needs:* line (line 1191), "DifferentialGeometry relative exact perturbations" names no section

DifferentialGeometry has no unit of that name. The exact cutoff perturbations α_t + d(χg_t) use its Layer 1 exterior derivative, which the From DifferentialGeometry contract already lists, together with Mathlib's smooth bump functions. Writing "DifferentialGeometry Layer 1" would let a reader find it.

## N01 — Untouched text: Worked examples, line 1735: the *In Tau Ceti:* line is detached from the example it realises

The line naming the irrational-period declarations comes after the sentences about `Suggested.lean`, so it reads as if it realised them. It belongs directly after the sentence on the irrational noninjective example (lines 1719–1723).

## Previous findings

- The previous review (of an earlier pull request's head of this folder) had no finding and no small correction.
- Its N01 is not repaired: line 1735 is unchanged ("*In Tau Ceti:* for the irrational noninjective example, …"). It lies in untouched text and is written again above as N01.

## Verified sound

| Statement | Instances | Values computed (left; right) | Result |
|---|---|---|---|
| §6.1 fold from CerfTheory §2.2 against rt3 (2.1), lines 1153–1163 | death σ(t)=t−t₀, k=i−1 | Cerf: x₁³+(t−t₀)x₁+Q_(i−1); with y=3^(1/3)x₁, z=√2x′, s−t₀=3^(−1/3)(t−t₀): y³/3+(s−t₀)y−Σz²/2+Σz²/2 | agree after reparametrising; C01 |
| Index labels: CerfTheory Conventions 7 against §6.1 line 1165 | σ<0, two points | Cerf: +√(−σ/3) has index k=i−1, −√(−σ/3) has index i; §6.1: x₁=−√(t₀−t) has index i, +√ has i−1 | agree |
| CerfTheory §2.5 applied to local exact potentials, lines 2132–2135 | T², α_t=dθ₁+dh_t | §2.5 needs global f_t or f_t=f₀ on U for all t; θ₁+h_t varies on collars | does not apply; R01 |
| The same statement, exact case | α_t=df_t on closed X | closed-manifold bullet of §2.5: f_t global, ends Morse, fixed endpoint germs | applies |
| Tau Ceti chart genericity (Relative.lean) for a local potential | family on E, K compact, C⁴, good off (a,b) | hypotheses are local; conclusion on K with t-cutoff zero off (a′,b′) | covers the local potentials |
| HeegaardFloer contract, line 2122: M.5 for the signed elementary chain change | M.5 at this head | "Prove the local trajectory/gluing and signed elementary chain changes at each event" | holds |
| Check of §6.1, line 1188 | sign +, t<t₀ | −V_t x₁-part (t₀−t)−x₁²; zeros ±√(t₀−t); 2x₁<0 at −√ gives index i, i−1 at +√; dx₁/ds>0 between | holds |
| Check of §6.1, line 1185 | x³/3−x | zeros ±1; f″=±2; +1 has index 0, −1 has index 1 | holds as a set |
| rt3 Definition 2.6, p. 220 (changed line 1153) | rt3 line 632, page 12 of the file; page 1 printed 209 | 209+11=220 | holds |
| rt3 Lemma 2.11(a), (2.1), p. 222; proof p. 223 (line 1164) | rt3 lines 774–785 and 815 | printed 222 and 223; x₁³/3±(t−t₀)x₁−Σx²/2+Σx²/2, Euclidean metric | holds |
| CerfTheory §2.2 against Tau Ceti `exists_birthDeathPotential_chart` | y³/3−σy | y=3^(1/3)x₁ gives x₁³−3^(1/3)σx₁ | agrees with "−3^(1/3)σ in place of σ" |
| `lefschetz_fixed_point_formula` (unchanged) | a point; the empty manifold | 1 and 1; 0 and 0 | holds |
| `poincare_hopf` (unchanged) | S¹ with ∂θ; S² with gradient of height | 0 and 1−1; 1+1 and 1−0+1 | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1, line 1153 | CerfTheory §2.2 | yes, its line 314 at this head | yes: the family normal form, local, at every interior point | conversion to rt3's normalisation unstated: C01 |
| §6.1, line 1154 | CerfTheory §2.5 | yes, its line 425 | no for local potentials of a non-exact form: only paths in relative triad spaces or on closed manifolds | R01 |
| §6.1, line 1155 | HeegaardFloer §1.5 (M.5) | yes, its line 575 | yes: signed elementary chain changes at each event | |
| §6.1 *Needs:*, line 1191 | HeegaardFloer F0 | yes, §§2.1–2.9 on main | yes (use unchanged) | |
| §6.1 *Needs:*, line 1191 | DifferentialGeometry relative exact perturbations | no unit of that name | provided by Layer 1 with Mathlib bump functions | C03 |
| From HeegaardFloer, line 2122 | M.5 signed elementary chain change | yes | yes | |
| From CerfTheory, lines 2132–2135 | §2.2 and §2.5 | yes | §2.2 yes; §2.5 not for local potentials | R01 |

- Source locators checked against the text: 3 (rt3 Definition 2.6; Lemma 2.11(a) with (2.1); its proof on p. 223). None of the 15 seeded sample targets lies in a changed or affected passage. The README flags no locator as unverified.
- Library declarations opened at the pin (6), all in TauCeti/Analysis/Calculus/Morse/Cerf: `exists_eqOn_zero_and_norm_lt_hasBirthDeathCriticalPointsOn_sub_mul_cubicPerturbation` (Relative.lean); `HasBirthDeathCriticalPointsOn`, its `exists_pos_forall_hasBirthDeathCriticalPointsOn` and its `finite_setOf_fderiv_eq_zero_and_not_isNondegenerateCriticalPoint` (Persistence.lean); `exists_birthDeathPotential_chart` (BirthDeathChart.lean); `surjective_fderiv_fderiv_iff` (Cerf.lean).
- Cross-roadmap citations resolved: 7, as in the table above. CerfTheory and HeegaardFloer were read at this head, DifferentialGeometry and HeegaardFloer on `main`. No file of the three folders changed on `main` since the merge base.
- Dependency check: `depcheck: 40 roadmaps, 134 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. CerfTheory is on `main`, and at this head it cites none of MorseNovikov, HeegaardFloer or GaugeQuiltFieldTheory as a supplier.
- Automatic checks: every check passed. Elaboration of `Suggested.lean` (unchanged) gives only `declaration uses sorry`, at 109:8 and 156:8. The `#check @` comparison of the earlier reviews stands for the unchanged file.
- Other open pull requests changing this roadmap: one changes a single file path in the Tau Ceti contract (line 1983), and the other leaves the README unchanged. Both merge cleanly with this one, and neither touches §6.1 or the contracts changed here.
- The pull request's text against this head: "MorseNovikov §6.1, which cited M.5 for the A₂ fold and the partial-jet transversality, now cites CerfTheory for those" agrees with lines 1153–1156, 1191, 2122 and 2130–2135. The description states the supplier added. No layer, heading or declaration is removed, and nothing is left unstated.

Overlap check: read MorseTheory, DGFloer and HeegaardFloer on `main`, and the open heads of EmbeddedContactHomologyDictionary and FourDimensionalTorusSurgery. The one object the change touches, the birth–death normal form and its genericity, belongs to CerfTheory §§2.2 and 2.5, with the chart step proved in Tau Ceti. None of the others owns it: MorseTheory uses x³ − tx only as a test (its line 654).

Source independence: 4 passages compared (changed passages only: the sentence of §6.1, its *Needs:* line, the HeegaardFloer contract sentence and the new CerfTheory contract) with rt3 (§2.2, Lemma 2.11 and its proof, pp. 222–223) and CerfTheory §§2.2 and 2.5; no wording shared beyond standard terms. The largest share is rt3, 62 source mentions as in the previous review. The diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: the headline, Novikov torsion times the orbit zeta function equals Reidemeister torsion, is Hutchings 2002 (rt3, Theorems A and B), extending Hutchings–Lee 1999 (rt1, rt2). §6.1's generic families are rt3 Lemma 2.11, proved there with Cerf's lemma. TaubesGromov consumes Layers 1 and 4–6. This rests on rt3 and the README's Downstream consumers.

Scope: mainstream mathematics — the headline equality is Hutchings, Forum Math. 14 (2002), 209–244 (venue read on the first page of the cached text), extending Hutchings–Lee, Geom. Topol. 3 (1999) and Topology 38 (1999) (venues as the README gives them); this change adds no section, target or source.

## Not verifiable

- Milnor, *Topology from the Differentiable Viewpoint*; Milnor, *Whitehead torsion*; Hopf 1929 (settled as uncertified): outside the changed passages, not opened this round.
- Cerf's lemma, which rt3 uses for (2.1): the README does not cite it; not read.

## Source issues

- none

## For the human reviewers

- Licence: Scope and ownership names an outside formalisation, Dongryul Kim's lean4-novikov (revision d5e705bd), and asks for coordination before code is integrated. `Suggested.lean` takes nothing from it. This pull request leaves the passage unchanged.
