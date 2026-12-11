# Review of NeronModelsAndSemistableAbelianVarietiesPartII (pull request #4246 at 78e9b88)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 78 changed lines since `52ce718`. The change is the new §6.4 (Enriques' ruledness theorem and degree-one cohomology of birationally ruled surfaces) with its dependency, supplier-contract and reference lines; its statement, proof route, three sources and every cross-roadmap citation were checked. The theorem and the Betti-number computation are correct and the sources support them, but two things block: §6.4 restates the irregularity of a ruled surface, which EllipticSurfacesAndUniruledness §§1.3–1.4 already states on `main`, and the Picard-scheme facts that the non-nef route rests on are provided by none of the sections it cites. There is one small correction, to the description, no format note, and one placement question for a human.

No earlier finding is open: the previous review of this folder accepted it with none.

## R01 (P2) — The equality `h¹(S, 𝒪_S) = g(C)` for a surface birational to `C × ℙ¹` is already a statement of EllipticSurfacesAndUniruledness §§1.3–1.4 on `main`

§6.4 asks an implementer to "obtain `h¹(S, 𝒪_S) = g(C)` by the coherent point-blowup comparison of §4.0" (line 9782). On `main`, EllipticSurfacesAndUniruledness §1.3 states, over an algebraically closed field of any characteristic, "If S is ruled over C, then P_n(S) = 0 for every n ≥ 1, h^(1,0)(S) = g(C) and, with §1.4, q(S) = g(C)", where "ruled over C" is birational over `k` to `ℙ¹ × C` (its Convention 5) and `q = h¹(S, 𝒪_S)` (its line 112); its §1.4 proves the birational invariance of `h¹(𝒪)` from this roadmap's §4.0, the same route. So the same statement, with the same hypotheses and the same proof, now has two owners. §6.4 also cites nothing for the value on the model, `h¹(𝒪_{C×ℙ¹}) = g(C)`; that roadmap's §0.4 is where it is computed.

§6.4 cannot cite that roadmap, since it consumes §§4.0 and 6.1 here and the two would then cite each other. The smallest change: drop the `h¹` clause from the statement of §6.4 and the `h¹(𝒪) = 1` half of its Check, keeping the ruledness theorem and `dim H¹_et(S, ℚ_ℓ) = 2g(C)`, which no other roadmap states; LogCalabiYauPairs §5.3 item 4 and K3Surfaces §0.2 in this pull request then cite EllipticSurfacesAndUniruledness §§1.3–1.4 for the irregularity. See also the alternative at the end of R02.

## R02 (P2) — The Picard-scheme inputs of the non-nef route are provided by none of the sections §6.4 cites

The route for non-nef `K` uses three facts about Picard schemes: that `Pic⁰` of the surface is an abelian variety ("the dual of the connected Picard variety", line 9816, and the comparison of dimensions in Steps V–VI); that an effective divisor `D = Σ nᵢEᵢ` on the surface has a Picard scheme whose identity component has tangent space `H¹(𝒪_D)` ("surjectivity on the identity components of the Picard schemes as in Step IV", lines 9806–9808); and that this group contains a torus when the components of `D` form a loop (the "component constraints" of Step V). The *Needs* line gives JacobianChallenge §§D.4 and E.3–E.4 for all of this. §D.4 proves representability only "for a projective geometrically integral scheme `Y` over any field `k`", as a separated group scheme locally of finite type: it says nothing of properness, and it does not apply to `D`, which is in general reducible and non-reduced. Properness of `Pic⁰` is proved in that roadmap only for the standing curve (§D.7), and §§E.3–E.4 dualise an abelian variety once one is given. An implementer following the route therefore has no source for the abelian variety whose dual is the Albanese target, nor for `Pic_D`.

The smallest change: state these as steps of §6.4 with locators, or cite sections that provide them. For the surface, properness of `Pic⁰` of a geometrically normal projective variety is Kleiman, *The Picard scheme* (arXiv:math/0504020v1), Theorem 5.4, pp. 37–38; with smoothness from `H²(𝒪_S) = 0` (already in the route) this gives the abelian variety. For `D`, either a representability statement for projective curves that are not integral, with the tangent space and the torus part, or a rewording of Steps IV–VI that needs only the groups of `k`-points and `H¹` (Mumford's Step IV is the surjection `H¹(𝒪_F) → H¹(𝒪_D)`).

An alternative that settles this finding and R01 together, offered and not required: EllipticSurfacesAndUniruledness, on `main`, already owns the plurigenera, "ruled over C", the irregularity of a ruled surface, and in its §1.5 the tangent space and smoothness of `Pic_S` and "Pic⁰_S is an abelian variety (Kleiman, Theorem 5.4, for normal S)"; it consumes §§4.0 and 6.1 here. The ruledness theorem stated as a new section at the end of its Layer 1, citing §§4.0, 4.1, 4.16 and 6.1 of this roadmap, would duplicate nothing and leave only `Pic_D` to supply.

## C01 — The description does not say that §6.4 gives this roadmap a new supplier

The description says what §6.4 states and who uses it, but not that it makes EllipticKTheory a supplier of NeronModelsAndSemistableAbelianVarietiesPartII: no line of the README on `main` names that roadmap, and at this head §6.4, the Layer 6 Dependencies and the supplier contracts cite its §6.5 for the contraction of exceptional curves. A sentence such as "§6.4 adds EllipticKTheory §6.5 (contraction of exceptional curves of the first kind) to this roadmap's suppliers" would cover it.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §6.4 theorem: all `P_m = 0` implies birational to `C × ℙ¹` | `ℙ²`; `E × ℙ¹`; abelian surface; K3 (also unirational, char p); Enriques | `ℙ²`: `P_m=0`, `C=ℙ¹`. `E×ℙ¹`: `P_m=0`, `C=E`. Abelian, K3: `P₁=1`. Enriques: `P₂=1`. Hypothesis fails on the last three | Pass; Liedtke Theorem 4.4, printed p. 21 |
| §6.4: `dim H¹_et(S, ℚ_ℓ) = 2g(C)` | `C×ℙ¹`, `g = 0, 1, 2`; one point blowup | Gauss–Bonnet: `χ(C) = deg T_C = 2−2g`, so `b₁(C) = 2g`; `b₁(ℙ¹) = 0`; Künneth `b₁ = 2g·1 + 1·0`; blowup adds one class in degree 2 only | Pass |
| §6.4: `h¹(S, 𝒪_S) = g(C)` | `E × ℙ¹`; `ℙ²` | 1 and 0; equals `b₁/2` = 1 and 0 | True; duplicate of EllipticSurfacesAndUniruledness §§1.3–1.4 (R01) |
| §6.4 route, plurigenera under a point blowup | `m = 1, 2` | `mK_{S′} = π*(mK_S) + mE`, `π_*𝒪(mE) = 𝒪`, so `P_m(S′) = P_m(S)` | Pass |
| §6.4 route, nef `K`, `K² > 0` | `m ≥ 2` | `h⁰(mK) ≥ χ(𝒪) + m(m−1)K²/2 − h⁰((1−m)K)`; last term 0 since `K·H > 0`; right side grows like `m²` | Pass |
| §6.4 route, nef `K`, `K² = 0` | Mumford §2 Steps I–III; Bombieri–Mumford Theorem 1 and §2 | Either `2K ~ 0` (`P₂ = 1`) or a pencil of canonical type; then `|4K|` or `|6K|` nonempty, wild fibres in cases (B), (C) of §2, printed pp. 31–33 | Pass |
| §6.4 route, non-nef `K`, `K² > 0` | Mumford §1 Step II | `10 = 8q + K² + B₂`; `q ≥ 2` gives `≥ 17`; `q = 1` needs `B₂ ≥ 2`, so `K² ≤ 0`; hence `q = 0`, and `P₂ = 0` gives §6.1 | Pass |
| §6.4 route, non-nef `K`, `K² ≤ 0` | Mumford §1 Steps III–VII, printed pp. 327–330 | Steps match in content; countability in Step VI handled by the uncountable extension and specialisation; Picard inputs not supplied | R02 |
| §6.4 Check | `E × ℙ¹`, characteristic 2 | `h¹(𝒪) = 1`, `b₁ = 2` for `ℓ ≠ 2` | True |
| §4.1 canonical bundle formula (sample target; used by §6.4) | `E×ℙ¹`, rational, K3 over `ℙ¹` | `deg(L⁻¹⊗ω_B) = −2 + χ + length T`: −2, −1, 0 | Pass; Bombieri–Mumford Theorem 2, printed p. 27 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 | EllipticKTheory §6.5 | yes, on `main` | yes | contraction of an exceptional curve in a fibre of a projective morphism to a Noetherian base; base `Spec k` |
| §6.4 | SchemeAndStackFoundations §0.6 | yes | yes | reflexive sheaves and Hartogs extension |
| §6.4 | SchemeAndStackFoundations §0.9 | yes | yes | limits and spreading out |
| §6.4 | SchemeAndStackFoundations §2.11 | yes | yes | Kummer sequence |
| §6.4 | SchemeAndStackFoundations §2.16 | yes | yes | Tsen: function field of a curve is `C₁`, Brauer group zero |
| §6.4 | SchemeAndStackFoundations §2.20 | yes | yes | Serre duality |
| §6.4 | SchemeAndStackFoundations §§4.3–4.6 | yes | yes | deformation functors, obstruction theories, line bundles (§4.6) |
| §6.4 | SchemeAndStackFoundations §4.9 | yes | yes | formal functions and Stein factorisation |
| §6.4 | SchemeAndStackFoundations §§5.9–5.10 | yes | yes | adjunction, Riemann–Roch, Noether, numerical equivalence, Nakai–Moishezon, Hodge index |
| §6.4 | JacobianChallenge §D.4 | yes | partly | geometrically integral projective schemes only; no properness (R02) |
| §6.4 | JacobianChallenge §§E.3–E.4 | yes | yes, for an abelian variety | the abelian variety itself is not supplied (R02) |
| §6.4 | EtaleCohomologyFoundations §F.4.5 | yes | yes | rational realization with ordinary Künneth |
| §6.4 | EtaleCohomologyFoundations §§F.5–F.6 | yes | yes | duality; étale Gauss–Bonnet `deg c_d(T_X) = χ` |
| §6.4 | EtaleCohomologyFoundations §F.7 | yes | yes | blow-up decomposition, rational coefficients |

- Source locators checked against the text: 5. Liedtke v4, Theorem 4.4, printed p. 21; Mumford, Part I, §1 Steps I–VII, printed pp. 326–330, and §§2–3, pp. 330–338; Bombieri–Mumford, Theorem 1, printed pp. 23–24, Theorem 2, p. 27, and §2, pp. 31–33; Kleiman, Theorem 5.4, pp. 37–38 (for R02). The other fourteen sample targets lie in text the change neither touches nor affects.
- Cross-roadmap citations resolved: 14 (table above), all on `main`.
- Record: the README at the merge base has 7 layers; the head keeps all, removes no item, and adds one section, §6.4, after §6.3 and before the layer's Examples. Two reference entries gain locators (Liedtke Theorem 4.4; Bombieri–Mumford Theorem 1); one reference is added (Mumford, Part I).
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. EllipticKTheory cites only Part I of this roadmap, so the new edge closes no cycle.
- Elaboration of `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/Suggested.lean`: exit 0, five `declaration uses sorry` warnings (lines 43, 53, 67, 83, 95), nothing else; the file is unchanged since the merge base, so the six signatures stand as last compared.
- Automatic checks: all passed at this head. Changes outside the pull request's four folders: none.
- Overlap facts: seven other open pull requests change this roadmap and all merge cleanly with this one; no cited id is dropped, none is defined only by an open revision, no id is added twice.
- Downstream use: Enriques' ruledness theorem as LogCalabiYauPairs §5.3 item 4 and K3Surfaces §0.2 use it, 4 clauses: plurigenera → hypothesis of §6.4; birational to `C × ℙ¹` → §6.4; `g(C) = h¹(𝒪)` → EllipticSurfacesAndUniruledness §§1.3–1.4 (R01); `b₁ = 2g(C)` → §6.4. Not statable in this roadmap's Lean file at the pins without new carriers for plurigenera and birationality; the file is unchanged.

Overlap check: read EllipticSurfacesAndUniruledness, SchemeAndStackFoundations, FunctionFieldArithmeticPartII; irregularity of a ruled surface: owner EllipticSurfacesAndUniruledness §§1.3–1.4 (R01); `Pic⁰_S` an abelian variety: owner EllipticSurfacesAndUniruledness §1.5 (R02); Enriques' ruledness theorem and `b₁` of a ruled surface: stated nowhere else, owner this roadmap; nothing shared with the other two.

Source independence: changed passages only; 5 passages of §6.4 compared with 3 sources (Liedtke, Mumford Part I, Bombieri–Mumford), none shared beyond formulas and step names; the route cites Mumford's Steps I–VII in his order, which the dependencies of the argument force; largest share of the README's locators schroer, as in the earlier reviews; contents not compared, no layer added, removed or reordered.

Research link: the roadmap supplies the genus-one fibration theory and the classification over `F₂` used in Schröer, *There is no Enriques surface over the integers* (arXiv:2004.07025v3); §6.4 is Enriques' ruledness theorem in every characteristic (Mumford 1969; Bombieri–Mumford 1977; Liedtke, Theorem 4.4). Rests on the README's summary and the sources read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Scope.** §6.4 places Enriques' ruledness theorem for arbitrary smooth projective surfaces in a roadmap on genus-one fibrations; `main` has EllipticSurfacesAndUniruledness, which defines ruled surfaces and plurigenera (`README.md` §§1.3–1.5). Which roadmap hosts it is a placement decision.
