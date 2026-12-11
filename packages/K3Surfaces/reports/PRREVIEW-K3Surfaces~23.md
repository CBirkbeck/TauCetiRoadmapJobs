# Review of K3Surfaces (pull request #4246 at 82a4d3a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `78e9b88`. The change adapts case (a) of §0.2 step 1 to the narrowed NeronModelsAndSemistableAbelianVarietiesPartII §6.4, which no longer states `h¹(𝒪)=g(C)`: rationality of the resolved quotient now follows from `b₁=2g(C)=0` and the genus-zero curve criterion of SchemeAndStackFoundations §3.2, and the argument is correct. Accepted; no finding, one small correction (the Castelnuovo–Zariski criterion is still listed as an input of §0.2, which no longer uses it) and no format note; nothing is left for a human to decide.

## C01 — §0.2 still lists the Castelnuovo–Zariski criterion as an input, but its route no longer uses it

After this change, case (a) of step 1 concludes "Hence g(C)=0. Curve Riemann–Roch on a k-point gives C≃ℙ¹, and the ruling makes Ỹ rational", and case (b) refers to that argument; no step of §0.2 applies NeronModelsAndSemistableAbelianVarietiesPartII §6.1 any more. Four passages still say it does, so an implementer reads §6.1 as a prerequisite of K0.A: the sentence before step 1 ("the resolution, ruledness, Castelnuovo–Zariski, Euler-number and Noether inputs", line 160), the *Needs:* paragraph of §0.2 ("§6.1 for the Castelnuovo–Zariski rationality criterion", line 186), the sentence of `## Scope and ownership` on what §0.2 uses (lines 1036–1037), and the supplier table row that gives §6.1 for "the rationality of a given quotient" (line 1185).

The smallest change: drop the §6.1 item from these four places (in line 160, "the resolution, ruledness, genus-zero curve, Euler-number and Noether inputs" would be right), or, if the criterion is meant to stay as an alternative route, say so in the *Needs:* line. The supplier table has no row entry for SchemeAndStackFoundations §3.2 as used here; it would take the place of the §6.1 entry.

## Previous findings

The previous review had no finding, no small correction and no format note.

- (none to account for) — the passage it verified, "with h¹(Ỹ,O_Ỹ)=g(C)=b₁(Ỹ)/2 … Castelnuovo–Zariski criterion of … §6.1", is replaced at this head by "with g(C)=b₁(Ỹ)/2 … Hence g(C)=0. Curve Riemann–Roch on a k-point gives C≃ℙ¹".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §0.2 step 1(a), changed: all plurigenera zero ⇒ Ỹ birational to `C×ℙ¹` with `g(C)=b₁(Ỹ)/2` (§6.4) | `ℙ¹×ℙ¹`; `E×ℙ¹`, char 2 included; blow-up of `C₂×ℙ¹`, genus 2 | b₁=0, g=0; b₁=2, g=1 (the Check of §6.4); b₁=4, g=2 (blow-up leaves H¹ unchanged). | Agree with §6.4 as it stands at this head; no change. |
| Changed: `g(C)=0` and a k-point ⇒ `C≃ℙ¹` | C smooth projective connected over algebraically closed k, P a k-point; negative control: real conic `x²+y²+z²=0` | `h⁰(𝒪(P))=1+1−0=2`, a degree-one map to ℙ¹. Real conic: g=0, no rational point, not ℙ¹; excluded since k is algebraically closed. | True; §3.2 of SchemeAndStackFoundations states the criterion with the rational-point hypothesis. |
| Changed: "the ruling makes Ỹ rational" | Ỹ birational to `C×ℙ¹`, `C≃ℙ¹` | `ℙ¹×ℙ¹` is birational to ℙ² (function field `k(s,t)`). | True; no `h¹(𝒪)` or `P₂` needed, so §6.1 is unused (C01). |
| Case (b), "rational by the argument of (a)" | plurigenera zero from the contradiction `c₂=0≠24` | The argument of (a) from "birationally ruled" on uses only `b₁(Ỹ)≤b₁(X″)=b₁(X)=0`, which holds in case (b) too. | Covered; no change. |
| Negative control for §6.4 | S a K3 surface | `P_m=1`, b₁=0, not ruled; §6.4's hypothesis fails. | §0.2 applies §6.4 only after proving `P_n=0`. |
| Supplier paragraph `**NeronModelsAndSemistableAbelianVarietiesPartII §6.4.**`, changed | read against §6.4 at this head | §6.4: ruledness, and `dim H¹_et(S,ℚ_ℓ)=2g(C)` for ℓ≠char k; paragraph says ruledness and `b₁(S)=2g(C)`. | Matches; no change. |

The rows of the previous reviews for untouched statements stand as in the previous review, of `78e9b88`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.2 step 1(a) and its *Needs:* paragraph | NeronModelsAndSemistableAbelianVarietiesPartII §6.4 | yes, at this head (`### 6.4 Enriques' ruledness theorem and the first étale Betti number`, last unit of Layer 6, added by this pull request) | yes: birational to `C×ℙ¹` when all positive plurigenera vanish, and `dim H¹_et(S,ℚ_ℓ)=2g(C)`, every characteristic; it no longer states `h¹(𝒪)=g(C)`, and K3Surfaces no longer uses that | retitled since the previous review; no mention of K3Surfaces in the supplier, so no cycle |
| §0.2 *Needs:* paragraph (changed) | SchemeAndStackFoundations §3.2 | yes, on main (`### 3.2 Riemann–Hurwitz for schemes, the projective line, genus one, degree bounds`) | yes: a genus-zero curve with `H⁰=k` is `ℙ¹_k` iff it has a rational point | new citation |
| §0.2 *Needs:* paragraph (same sentence) | SchemeAndStackFoundations §§1.17, 2.11, 2.20, 4.9, 5.9–5.10 | yes, on main | yes, as in the previous review | unchanged ids |
| §0.2 *Needs:* paragraph, scope sentence, supplier table | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes, on main and at this head | it states Castelnuovo–Zariski, but §0.2 no longer uses it | C01 |
| §0.2 step 1 (unchanged text of the changed list item) | EtaleCohomologyFoundations §0.9, F.0.4, F.2.5, F.5–F.7; GlobalQuadraticForms §5.5; ModularCurves §2B; StableReduction Layer 4; SchemeAndStackFoundations §4.13 | yes, on main, as resolved in the previous review | yes, as in the previous review | unchanged; those folders are not changed by this pull request |
| §0.2, vector-field API and *Needs:* paragraph (unchanged text of the changed section) | PCurvature §§0.1–0.3 | yes, on main (`### 0.1 Jacobson's formula`, `### 0.2 Restricted Lie algebras`, `### 0.3 The p-th power of a derivation`) | yes: Jacobson's Lie polynomial, the restricted Lie algebra class with its three laws, and the p-th power of a derivation with the scalar law and Hochschild's formula, over a commutative ring of characteristic p | unchanged; §0.2 states only the passage to schemes |
| §0.2, vector-field API and *Needs:* paragraph (unchanged) | JacobianChallenge Layer B | yes, on main (`## Layer B: coherent cohomology over k`, §B.1) | yes: for X proper over k and F finitely presented, each `Hⁱ(X,F)` is finite-dimensional, in every dimension; covers `H⁰(X,T_X)` on a proper surface | unchanged |
| §0.2 *Needs:* paragraph (unchanged) | JacobianChallenge Layers A–D | yes, on main (Layers A, B, C, D, sections A.1–D.8) | yes: Picard group and degree, Riemann–Roch and Serre duality, relative coherent cohomology and base change, the Picard functor and the Jacobian over any field, as the genus-one inputs use them | unchanged; a layer-level citation |
| §0.2 *Needs:* paragraph (unchanged) | AlgebraicCurves Layers 9/10/12 | yes, on main (`## Layer 9: Kähler differentials, residues, and the comparison`, `## Layer 10: model classes`, with §10.1 elliptic function fields and §10.3 the invariant differential, `## Layer 12: the dictionary`) | yes: differentials, elliptic models and the function-field-to-curve dictionary for the generic fibre of a genus-one pencil | unchanged; a layer-level citation |
| §0.2 step 3 and *Needs:* paragraph (unchanged) | NeronModelsAndSemistableAbelianVarieties §5.3e | yes, on main (`### 5.3e Ogg's formula and the conductor–discriminant theorem`) | yes: `v(Δ_min)=f(E)+m−1` over a complete discrete valuation ring with perfect residue field, every residue characteristic, equal characteristic included; the completed local rings of ℙ¹ over algebraically closed k qualify | unchanged; the base roadmap, not Part II, so not changed by this pull request |

- Source locators checked against the text: 1 in the changed passages (liedtke-surfaces Theorem 4.4, line 755: birationally ruled with `b₁/2=g(C)`); Theorem 4.6 at line 770. The seeded sample falls in the change only at §0.2.
- Library declarations opened: none; the change touches no Lean declaration and no library claim.
- Cross-roadmap citations resolved: 2 changed (§6.4 at this head; SchemeAndStackFoundations §3.2 on main), and the 5 unchanged citations of §0.2 to PCurvature, JacobianChallenge, AlgebraicCurves and NeronModelsAndSemistableAbelianVarieties, each opened on main.
- Automatic checks: all pass on this head. No change outside the pull request's own four folders.
- Dependency check output: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/K3Surfaces/Suggested.lean` gives five `sorry` warnings and nothing else; the file is unchanged from main.
- Record: against the merge base, 0 layers removed or retitled, 0 headings removed, 0 Lean declarations removed or restated.
- Pull request text: the description says §6.4 states Enriques' ruledness theorem and computes the first étale Betti number of a birationally ruled surface, and that K3Surfaces uses both for resolutions of quotients by vector fields; the head agrees.

Overlap check: read K3SurfacesAndSymplecticBoundedness, EllipticSurfacesAndUniruledness, EnriquesSurfaces; nothing shared by the change. Enriques' ruledness theorem has one owner, NeronModelsAndSemistableAbelianVarietiesPartII §6.4, and the genus-zero curve criterion one owner, SchemeAndStackFoundations §3.2; K3Surfaces restates neither.

Source independence: changed passages only; 3 passages compared with 1 source (liedtke-surfaces Theorems 4.4 and 4.6), none shared; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap builds K3 surfaces to the global Torelli theorem and the absence of vector fields in characteristic p>2 (Rudakov–Šafarevič 1976; Huybrechts 2016), the inputs of period-map and moduli work on K3 and Enriques surfaces (Gritsenko–Hulek 2015); from the README's statement of purpose and sources.

## Not verifiable

- Mumford, Bombieri–Mumford, Kleiman and Bosch–Lütkebohmert–Raynaud, cited by the proof route of NeronModelsAndSemistableAbelianVarietiesPartII §6.4: not in the sources cache; the statement K3Surfaces uses was checked against liedtke-surfaces Theorem 4.4 only.
- Rudakov–Šafarevič 1976, Theorem 5 and Corollary 1, pp.1216–1217, in the unchanged part of the changed list item: not re-read.

## Source issues

- none

## For the human reviewers

- none
