# Review of MorseNovikov (pull request #7146 at f4c3671)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 62 changed lines since `84200f8`. It checks the rewritten genericity paragraph of §6.1, its *Needs:* line, the new Tau Ceti contract paragraph, the new CerfTheory contract and the sentence added to Scope and ownership, against CerfTheory and HeegaardFloer at this head, the pinned Tau Ceti Cerf declarations and rt3 §§1–3. The previous finding is repaired: in a nonzero class §6.1 now takes birth–death genericity chart by chart from the pinned Tau Ceti statements, and CerfTheory §2.5 is kept for exact families only. Accepted, with no finding; four small corrections (two of them in untouched text) and one format note, none blocking, and a licence question carried over for a human.

## C01 — §6.1 passes from "only birth–death degeneracies" to the chart of CerfTheory §2.2 without the step that gives that section's hypotheses

CerfTheory §2.2 asks for a birth–death point of `f_(t₀)` crossed transversally: a one-dimensional Hessian kernel with nonzero third derivative along it, and `∂_t(df_t)(v) ≠ 0` on a kernel vector v. What the chart statements of §6.1 deliver (lines 1162–1170) is the predicate `TauCeti.HasBirthDeathCriticalPointsOn`: the derivative of `(t, x) ↦ d(f_t)_x` is onto and the cubic form does not vanish on the nonzero kernel. The two agree, by `TauCeti.surjective_fderiv_fderiv_iff` (onto exactly when no nonzero v lies in the kernels of both the Hessian and `∂_t(df_t)`) and `TauCeti.finrank_ker_fderiv_fderiv_le_one` (the kernel then has dimension at most one), both in Analysis/Calculus/Morse/Cerf.lean. CerfTheory §2.5 names the first in its own route; §6.1 and its *Needs:* line name neither. A clause before "In the chart of CerfTheory §2.2" (line 1171), with the two names added to the *Needs:* line and the Tau Ceti contract paragraph, would close the step.

## C02 — the bump function of §6.1 must equal 1 near the chart's compact piece for the Tau Ceti statement to apply

Lines 1164–1167 subtract "a small polynomial of degree at most three times a cutoff in t and a bump function in x" and conclude that only birth–death degeneracies remain on the compact piece. The pinned theorem is about `f_t − χ(t)p` with no factor in x. With a bump β the perturbed family agrees with that one near the compact piece only when β = 1 on a neighbourhood of it (then `TauCeti.HasBirthDeathCriticalPointsOn.congr_of_eventuallyEq` transfers the property); for a β that varies on the piece the product βp is no cubic and nothing is claimed. Adding "equal to 1 near the compact piece and supported in the chart", as CerfTheory §2.5 writes it, makes the sentence exact.

## C03 — Untouched text: §6.1, *Needs:* line (line 1207), "DifferentialGeometry relative exact perturbations" names no section

DifferentialGeometry has no unit of that name. The exact cutoff perturbations use its Layer 1 exterior derivative, which the From DifferentialGeometry contract already lists, with Mathlib's smooth bump functions. "DifferentialGeometry Layer 1" would let a reader find it. (The line is changed by this pull request, but this phrase is `main`'s.)

## C04 — Untouched text: two *In Tau Ceti* names (§4.4, line 893; §5.1, line 978) are not declarations of the pinned Tau Ceti

`TauCeti.NovikovSeries.log_normNonnegSubring` and `TauCeti.contMDiffAt_flowOf_flowHittingTime` occur nowhere in the pinned sources. The statements meant are there under other names: log Norm = Tr log is `TauCeti.NovikovSeries.log_algebraNorm` (RingTheory/NovikovSeries/Norm.lean), and the regularity of the transition to a transverse section is `TauCeti.contMDiffAt_flowTransition`, with `TauCeti.contMDiffAt_flowHittingTime` for the hitting time itself (Geometry/Manifold/Flow/HittingTime.lean).

## N01 — Untouched text: Worked examples, line 1751: the *In Tau Ceti:* line is detached from the example it realises

The line naming the irrational-period declarations comes after the sentences about `Suggested.lean`; it belongs directly after the sentence on the irrational noninjective example.

## Previous findings

- R01 (CerfTheory §2.5 cited for local potentials of a non-exact form): repaired. §6.1 now reads "In a nonzero class α_t has no global potential … There take birth–death genericity chart by chart from the pinned Tau Ceti's relative genericity" (lines 1159–1170); the *Needs:* line and the Tau Ceti contract (lines 2069–2089) name the three declarations; the CerfTheory contract keeps §2.5 "for the exact families α_t=df_t of §6.1 only".
- C01 (conversion of the fold to rt3's normalisation): repaired, lines 1171–1175 ("Drop c(t) … rescale x₁ by 3^(1/3) and the quadratic coordinates by √2, and reparametrize t increasingly").
- C02 (Scope and ownership omits CerfTheory): repaired, lines 1769–1770.
- C03 (DifferentialGeometry relative exact perturbations): not repaired; untouched phrase, written again as C03.
- N01 (detached *In Tau Ceti:* line): not repaired; untouched text, written again as N01.

## Verified sound

| Statement | Instances | Values computed (left; right) | Result |
|---|---|---|---|
| §6.1 fold conversion, lines 1171–1178 | death, σ′(t₀)>0, k=i−1 | Cerf: c+x₁³+σx₁−Σx_j²+Σx_j²; y=3^(1/3)x₁, z=√2x_j: y³/3+3^(−1/3)σy−Σz²/2+Σz²/2; s=t₀+3^(−1/3)σ(t) increasing | agrees with rt3 (2.1), sign + |
| The same, birth | σ′(t₀)<0 | s=t₀−3^(−1/3)σ(t) increasing; term −(s−t₀)y; zeros y²=s−t₀ exist for s>t₀ | sign −, a birth; agrees with CerfTheory Conventions 7 |
| Index labels, line 1180 against CerfTheory Conventions 7 | sign +, t<t₀ | x₁=−√(t₀−t): 2x₁<0, index (i−1)+1=i; +√: index i−1. Cerf: −√(−σ/3) index k+1, +√ index k | agree with k=i−1 |
| Chart genericity for a local potential, lines 1162–1168 | T², α_t=dθ₁+dh_t, chart disc, K=[0,1]×piece | pinned theorem needs f C⁴ on K, good off (a,b): ends Morse; gives ‖p‖<ε, χ=0 off (a′,b′); βχp global, d(βχp) exact | applies; class unchanged; C02 on β |
| Persistence on treated charts, line 1168 | perturbation βχp, ε→0 with χ, β fixed | four derivative distances on K bounded by const·ε ≤ δ | applies |
| Finiteness, lines 1169–1170 | K compact, f C³, property on K | degenerate critical set finite, hence isolated | holds |
| Predicate against CerfTheory §2.2 hypotheses | degenerate critical point with property | onto ⇒ dim ker Hess ≤ 1, ∂_t df(v)≠0; cubic ≠0 on kernel | equivalent; step unstated: C01 |
| Contract paragraph, lines 2069–2089, against the pin | four declarations | predicate, persistence (K compact, ≤δ in four derivatives), finiteness (C³), relative genericity (C⁴, χ before ε, cubic without constant term) | each matches its declaration |
| CerfTheory §2.5 for exact families, lines 1153–1155, 2177–2180 | α_t=df_t on closed X | closed-manifold item: paths of smooth functions, fixed ends; birth–death genericity holds | applies |
| "path in no triad space", lines 1159–1161 | θ₁+h_t on a disc | triad path equals f₀ on the frozen region for all t; θ₁+h_t varies on collars where ∂_t h≠0 | not such a path |
| Check, line 1204 (unchanged, on the changed normal form) | sign +, t<t₀ | −V_t x₁-part (t₀−t)−x₁²>0 between ±√(t₀−t): from −√ (index i) to +√ (index i−1) | holds |
| `lefschetz_fixed_point_formula` (unchanged) | a point; the empty manifold | 1 and 1; 0 and 0 | holds |
| `poincare_hopf` (unchanged) | S¹ with ∂θ; S² with the gradient of height | 0 and 1−1; 1+1 and 1−0+1 | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1, lines 1153–1154, 1171 and *Needs:* | CerfTheory §2.2 | yes, at this head | yes: family normal form `c(t)+x₁³+σ(t)x₁+Q_k`, local, at every interior point | hypotheses reached through the Tau Ceti equivalence: C01 |
| §6.1, lines 1154–1155 and *Needs:* | CerfTheory §2.5 | yes, at this head | yes for exact families: closed-manifold item with birth–death genericity | restricted to α_t=df_t, as the text now says |
| §6.1, line 1155 and *Needs:* | HeegaardFloer §1.5 (M.5) | yes, at this head | yes: signed elementary chain changes at each event | |
| §6.1 *Needs:* | HeegaardFloer F0 | yes (§2.8 F0.6 and its lane) | yes, use unchanged | |
| §6.1 *Needs:* | DifferentialGeometry relative exact perturbations | no unit of that name | provided by Layer 1 with Mathlib bump functions | untouched phrase: C03 |
| From CerfTheory contract | CerfTheory §§2.2, 2.5 | yes | yes, as above | |
| Scope and ownership, lines 1769–1770 | CerfTheory §§2.2, 2.5 | yes | yes: owner of the normal form and of genericity for paths of functions | |

- Source locators checked against the text (sampled target 6.1): 9 in rt3, with printed page = file page + 208 (running heads "Reidemeister torsion 217/219/223"): Definition 1.5 (rt3 line 305, p. 214); Theorems A and B (lines 322, 338, pp. 214–215); Example 1.8 (line 364, p. 215); §2 from p. 218 (line 508); Definition 2.6 (line 632, p. 220); Lemma 2.11 and (2.1) (lines 774, 812, p. 222), its proof on p. 223; Lemma 3.2 (line 855, p. 223). The other fourteen sampled targets lie outside the changed and affected passages. The README flags no locator as unverified.
- Library declarations opened at the pin: 9. Analysis/Calculus/Morse/Cerf/Relative.lean: `exists_eqOn_zero_and_norm_lt_hasBirthDeathCriticalPointsOn_sub_mul_cubicPerturbation`. Cerf/Persistence.lean: `HasBirthDeathCriticalPointsOn`, `.congr_of_eventuallyEq`, `.exists_pos_forall_hasBirthDeathCriticalPointsOn`, `.finite_setOf_fderiv_eq_zero_and_not_isNondegenerateCriticalPoint`. Cerf.lean: `surjective_fderiv_fderiv_iff`, `finrank_ker_fderiv_fderiv_le_one`. `NovikovSeries.log_algebraNorm`; `contMDiffAt_flowTransition`.
- Cross-roadmap citations resolved: 7, as in the table; CerfTheory and HeegaardFloer read at this head.
- Dependency check: `depcheck: 44 roadmaps, 153 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. CerfTheory names MorseNovikov only among its downstream consumers.
- Automatic checks: every check passed. Elaboration of `Suggested.lean` (unchanged since the merge base) gives only `declaration uses sorry`, at 109:8 and 156:8; the `#check @` comparison of the earlier reviews stands for the unchanged file.
- Record: no layer, heading, item or Lean declaration is removed or retitled; one heading is added (From TauCetiRoadmap.CerfTheory).
- The pull request's text against this head: its MorseNovikov paragraph (fold from CerfTheory §2.2 with the change of coordinates and parameter; §2.5 for exact families; the three Tau Ceti declarations and their contract; the Scope sentence; the new supplier contract; nothing added or removed) agrees with lines 1153–1178, 1207, 1769–1770, 2069–2089 and 2170–2180.
- Other open pull requests changing this folder (the core-roadmaps marking and the pin bump) merge cleanly with this head and touch none of the changed passages.
- Downstream use: not repeated (a review of a change; the change adds no target and alters no headline statement).

Overlap check: read MorseTheory, DGFloer and HeegaardFloer at this head and the open head of EmbeddedContactHomologyDictionary, searched for the one object the change touches, the birth–death normal form and its genericity for functions. Its owner is CerfTheory §§2.2 and 2.5, with the chart step proved in Tau Ceti: HeegaardFloer cites CerfTheory for it, MorseTheory uses x³−tx only as a test, DGFloer's birth/death is of its Floer section, a different object; nothing else shared.

Source independence: 5 passages compared (changed passages only: the genericity paragraph of §6.1, its *Needs:* line, the Tau Ceti contract paragraph, the CerfTheory contract, the Scope sentence) with 2 sources (rt3 §2.2, Lemma 2.11 and proof; the docstrings of the pinned Cerf files) and CerfTheory §§2.2, 2.5; none shared beyond standard terms and declaration names; largest share rt3, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headline, Novikov torsion times the orbit zeta function equals Reidemeister torsion, is Hutchings 2002 (rt3, Theorems A and B), extending Hutchings–Lee 1999 (rt1, rt2). §6.1's generic families are rt3 Lemma 2.11. Rests on rt3 and the README's Downstream consumers.

Scope: mainstream mathematics — the headline equality is Hutchings, Forum Math. 14 (2002), 209–244 (venue read on the first page of the cached text), extending Hutchings–Lee, Geom. Topol. 3 (1999) and Topology 38 (1999) (venues as the README gives them); this change adds no section, target or source.

## Not verifiable

- rt2 Theorem 1.7, p. 373 (cited in §6.1, untouched sentence): the text is not among those held; not opened.
- Hopf 1929: settled as uncertified; outside the changed passages.

## Source issues

- none

## For the human reviewers

- Licence: Scope and ownership names an outside formalisation, Dongryul Kim's lean4-novikov (revision d5e705bd), and asks for coordination before code is integrated. `Suggested.lean` takes nothing from it. This pull request leaves the passage unchanged.
