# Review of ReductiveGroups (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 596 changed lines since `0d4c554`. Every added or changed passage (§7.5, 7C.6, §§7a.4–7a.6, 7b.1, 7c.1, Layers 7h and 7i, §9D.10, the Layer 9E extension and the two new Lean theorems) was recomputed on its Checks and degenerate cases, its Steinberg 1965 and Dudas–Michel locators were read at the source, the supplier sections and pinned declarations it names were opened, and `Suggested.lean` was elaborated; the mathematics holds and there is no finding. The sections formerly numbered §§7a.1–7a.3 and §9D.1 are now §§7a.4–7a.6 and §9D.10, after the headings `main` has gained, and every citation of them in the pull request follows; the route of 7C.6 now takes the double coset in the order Lemma 4.5 gives. There is one small correction, in untouched text, and one format note, neither blocking; one decision of the human reviewers was applied and nothing else is left for them.

## C01 — Untouched text: the supplier contracts and §9B name a Tau Ceti declaration that is not at the pin

`TauCetiRoadmap/ReductiveGroups/README.md`, lines 1051 and 5193 (text of `main`, which this pull request does not change), name `TauCeti.UniversalEnvelopingAlgebra.kostantToralSchemePointMulEquiv` as the identification of the convolution points with the scheme points. The pinned Tau Ceti has no declaration of that name in any file, so a reader who searches for it finds nothing. `TauCeti/Algebra/Lie/UniversalEnveloping/Kostant/RootSubgroup/Scheme/ToralClosure/Points.lean` declares `kostantToralPointsSubgroup` with `mem_kostantToralPointsSubgroup_iff`. This is for a separate pull request: name the declarations that are there.

## N01 — The SGA 1 locator of §7a.6 can be made exact

In the citation closing §7a.6 (line 3673), "SGA 1, Exposés I–II, for the differential criterion" spans two exposés and is marked unchecked in the references. The criterion the route uses is Exposé II, Corollaire 4.5 (for `Y` smooth, `f` is smooth at `x` exactly when `X` is smooth at `x` and the map of differentials is universally injective there).

## Previous findings

- C01 — not repaired: deferred (D01)
- C02 — not repaired: deferred (D02)
- C03 — repaired: the route of 7C.6 now reads "`π` the permutation with `−w₀(α_i) = α_(π(i))` for the longest element `w₀` of `W`, and `w = s_(π(1)) ⋯ s_(π(r))`", which is the double coset of Steinberg's Lemma 4.5 (in `A₂`, `s₂s₁`).
- C04 — not repaired: untouched text, lines 1051 and 5193 still name `kostantToralSchemePointMulEquiv`; written again as C01 above.
- N01 — not repaired: line 3673 still reads "SGA 1, Exposés I–II, for the differential criterion"; written again as N01 above.

The previous review had no finding.

## Deferred findings

- D01 — resolved: `main` now has the headings §§7a.1–7a.3 and §§9D.1–9D.9; this head numbers its sections §§7a.4–7a.6 and §9D.10, and the description cites those.
- D02 — resolved: the sentence placing the smoothness of the centraliser in §7.1 (a) is no longer in the description's paragraph on OrbitMeasuresOnAdelicGroups.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §7.5 (a)–(e) | `GL_n`, diagonal `s`; `PGL₂`, `diag(1,−1)`, char ≠ 2; `SL₂`, `s = −1` | `∏ GL_{m_a}`, connected; `wsw⁻¹ = −s = s` in `PGL₂`, `wtw⁻¹ = t⁻¹ ≠ t`: `T ⊔ wT`; `C = SL₂` | holds; Checks agree |
| §7.5 (d), commutative `C` | `C ⊂ C_G(T)` | `C_G(T) = T ⊂ C°`, so `C = C° = T` | holds |
| §7.5 locators | steinberg-1965 2.7 a), 2.8, 2.9, 2.10, 2.11 | read on printed pp. 53–54; semisimple `G` as the README says; 2.10 announces (c) and gives the `PSL₂` example | supported |
| `reductive_identityComponent_centralizer` | `s = 1`; regular `s` in `GL₂`; one-tactic probe | `C = G`; diagonal torus; `rfl`, `infer_instance`, `assumption`, `exact hH`, `simp` all leave the goal open | faithful to (a); not padding |
| `geometricallyConnected_centralizer_of_simplyConnected` | `PGL₂`; `GL_n`; same probe | derived group not simply connected, hypothesis fails; `∏ GL_{m_a}` connected; probe fails | faithful to (c); not padding |
| 7C.6 (a)–(c) | `GL₂`, `a ≠ 0`, `a = 0`; `P_i` bound; orbit dimension | `dim C = 2 = rank`; `dim C = 4`; `dim P_i − dim U_i = rank + 2`; `dim U₀ − |Δ| = dim U₀*` | holds |
| 7C.6 route, Lemma 4.5 | `A₂`, order `(α₁, α₂)` | `−w₀` swaps `α₁, α₂`, `π = (1 2)`, `w = s₂s₁`; the lemma gives `Bσ_{π1}σ_{π2}B` | agrees (was C03) |
| 7C.6 locators | steinberg-1965 3.1–3.3, 4.1, 4.3, 4.5, 4.6, 4.7 d) | printed pp. 54–55, 57–59, 60; 4.3 assumes simply connected, as the README says | supported |
| §7a.4 | `GL₂(F_q)`; `U₃(F_q)` | `q(q−1)²(1+q) = q(q−1)(q²−1)`; `|B^F| = q³(q²−1)(q+1)`, times `1+q³` is `|U₃(q)|`, `ℓ(w₀) = 3` | holds |
| §§7a.4, 7a.5 locators | dudas-michel Cor. 7.8 (i), paragraph after Ex. 7.9, Prop. 7.10, 7.12 (i)–(iv) | printed pp. 26–27; proof of 7.12 (iii) admits `|U_w^F|` outside the Frobenius case, as Layer 9E says | supported |
| §7a.5 | `GL₂`, `w = s` | `diag(b^q, a^q) = diag(a, b)`: `b = a^q`, `a^{q²} = a`, order `q² − 1` | holds |
| §7a.6 | `𝔾_a`, `𝔾_m`, `x ↦ x^p`; `ℒ(γg)`, `ℒ(hg)` | `x^q − x`, differential `−1`; `t^{q−1}`; `ℒ(γg) = ℒ(g)` for `γ ∈ G^F`; `ℒ(hg) = g⁻¹ℒ(h)F(g)` | holds |
| 7b.1, 7c.1 | `GL₃`, `Q = P_{(2,1)}`, `P_M = B₂ × GL₁` | `Ind_{B₃} 1`, degree `(q²+q+1)(q+1)`; dudas-michel 8.10 p. 32, 9.5 p. 36 | holds |
| 7h.1 | `GL₂(F₂) ≅ S₃`; `χ = χ_pχ_{p′}` | sign is `−1` on `U^F`, cuspidal of degree `q − 1 = 1`; sign² trivial, not cuspidal; `χ_p` is 1 on `p`- and `p′`-elements | holds; condition on `χ` needed |
| 7h.2, 7h.3 | `GL₂`, `GL₃`, `(T, 1)` | `1 + St`, `|W| = 2`; `1 + 2q(q+1) + q³ = (q²+q+1)(q+1)`; `1+4+1 = 6`; dudas-michel 10.2 p. 41, 10.3, 10.6 p. 42, 10.8 p. 43, 10.11 p. 45, (11.7), 11.8 p. 48 | holds |
| 7i.1 | `SU₃` | `|U₀^F| = q³`, `|U₀*^F| = q`, `q² − 1` regular characters, `q³ − q` regular unipotents | holds |
| 7i.2 | `SL₂(F_q)`, odd `q`; `GL₂`; `D₈` | `q + (q−3)(q+1)/2 + (q−1)²/2 + q = q²−1`; `(q−1)[q + q² − q − 1] = (q−1)(q²−1)`; `f(r⁻¹) = −f(r)`, `4 = 2²`, `M₂(ℂ)` | holds |
| 7i.3 | `SU₃`, `J = ∅`; `GL₂`; `Z(L_J)` | only `w₀` contributes, `q² − 1 = |T^F|`; `(q−1)(q−2) + (q−1) = (q−1)²`; `ℤΦ/ℤΦ_J` free, torsion injects | holds |
| §9D.10 | `n = 0, 1`; `ℚ(i)`; char 2; skew form | `det` not onto for `n = 0`; `|3+4i|² = 25`; `c(δ⁻¹w(x,y)) = δ⁻¹w(y,x)`; char 2: `c(δ) = δ`, `δ ∈ kˣ` | holds |
| Layer 9E | `𝔾_m²`, char 2, `σ(x,y) = (y², x)` | `σ² = (x², y²)`; `dσ(a,b) = (0,a)`, nilpotent, nonzero; `dσ − 1` invertible | holds |
| C01 (untouched) | search of the pinned Tau Ceti | no `kostantToralSchemePointMulEquiv`; `kostantToralPointsSubgroup` is there | C01 |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7a.6 | SchemeAndStackFoundations §1.1 | on `main` | yes: descent of quasi-coherent modules | for the invariant functions |
| §7a.6 | SchemeAndStackFoundations §1.15 | on `main` | yes: torsors under a flat group scheme | the constant finite group qualifies |
| §7c.1 | InductionRestriction Layer 0 | on `main` | yes: transitivity of induction over a commutative ring | covers `Λ` with `p ∈ Λˣ` |
| §7h.3 | SemisimpleAlgebras Layers 1–2 | on `main` | yes: Schur, isotypic components, Artin–Wedderburn | |
| §7i.1 | InductionRestriction Layer 2 | on `main` | yes: induced representations and characters | |
| §7i.2 | InductionRestriction Layers 2–4 | on `main` | yes: Frobenius reciprocity, Mackey, intertwining numbers | |
| §7i.3 | InductionRestriction Layers 0 and 3 | on `main` | yes | |
| Scope and ownership | FourierDeligneTransform §2.1 | on `main` | yes: Lang torsor of a smooth connected commutative group | not a supplier |
| Scope and ownership | EndoscopicTransferAndUnitaryTraceComparison §1.3 | at this head | yes: cites §7.5 | consumer |
| Scope, Downstream consumers | DeligneLusztigTheory | at this head (new folder of this pull request) | consumer only; cites §§7.5, 7a.4–7a.6, 7c.1, Layers 7h, 7i | no supply back |
| Supplier contracts | EtaleCohomologyFoundations F.0.1–F.0.2 | on `main` | yes | Layer 9D cites them at the merge base already |

- Source locators checked against the text: 27. Steinberg 1965 (12): 2.7 a), 2.8, 2.9, 2.11, 3.1, 3.2, 3.3, 4.1, 4.3, 4.5, 4.6, 4.7 d). Dudas–Michel (15): Theorem 7.3; Corollary 7.8 (i); the paragraph after Example 7.9; Propositions 7.10, 7.12 (i)–(iv) and its proof; 8.10; 9.5; Definition 10.2; Lemma 10.3; Propositions 10.6, 10.8; Theorem 10.11; (11.7); Lemma 11.8, all on the printed pages cited.
- Library declarations opened at the pin (7): `BialgHom.smoothCommHopfAlgProperty_quotient_centralizerHopfIdeal` (`DiagonalizableGroup/Centralizer/Smooth.lean`), `centralizerHopfIdeal` (`DiagonalizableGroup/Centralizer/Basic.lean`), `reductiveCommHopfAlgProperty.semisimple_derived`, `simplyConnectedSemisimpleCommHopfAlgProperty`, `HopfIdeal.vanishingIdeal`, `HopfAlgebra.IsSemisimplePoint`, `CommHopfAlgCat.derivedDefiningIdeal`. No pinned theorem states either new Lean target.
- The renumbering §§7a.1–7a.3 → §§7a.4–7a.6 and §9D.1 → §9D.10: no citation of the old ids for the new subjects remains in the pull request (FiniteReductiveGroups, DeligneLusztigTheory, HermitianFormsAndLattices, OrbitMeasuresOnAdelicGroups, the README's own *Needs:* lines and Layer 9E).
- The record kept: all 25 layers at the merge base are present with their ids and subjects; Layer 9E is retitled with the same id and subject; Layers 7h and 7i and two Lean declarations are added, none removed. §7.5, §§7a.4–7a.6 and §9D.10 are the next free ids after `main`'s. Two suppliers are new, InductionRestriction and SemisimpleAlgebras, both on `main`, neither citing this roadmap as a supplier.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, 15 `sorry` warnings and nothing else; no `set_option`. The elaborated types of the two new theorems carry every binder (`Field`, `IsAlgClosed`, `hH`, `hder`, `hs`) and agree with §7.5.
- Downstream use: reductivity of `C_G(s)°` (§7.5 (a)), 5 clauses: connected reductive `G` → pinned `reductiveCommHopfAlgProperty`; algebraically closed `k` → Mathlib `IsAlgClosed`; semisimple `s` → pinned `HopfAlgebra.IsSemisimplePoint`; centraliser → pinned `HopfIdeal.vanishingIdeal` of Mathlib's `Subgroup.centralizer`; identity component → pinned `FiniteTypeCommHopfAlgCat.identityComponent`.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups and RootSystems (main), FiniteReductiveGroups and DeligneLusztigTheory (this pull request) and FourierDeligneTransform §2.1 (main); nothing shared in ownership. FiniteReductiveGroups (through its `*Corollary of:*` lines), DeligneLusztigTheory, HermitianFormsAndLattices, OrbitMeasuresOnAdelicGroups and EndoscopicTransferAndUnitaryTraceComparison §1.3 are consumers. FourierDeligneTransform §2.1 owns the Lang torsor of commutative groups, affine or not, and §7a.6 that of affine groups, commutative or not; the scope paragraph states the relation.

Source independence: changed passages only; 16 passages compared with 2 sources (steinberg-1965, dudas-michel), none shared (the route of 7C.6 follows the argument of Steinberg's 3.3 in its own words). Largest share: dudas-michel, 9 of 25 citing lines of the added text. Contents of Layers 7h–7i compared with dudas-michel §§10–11: independent; the order 7h.1 → 7h.2 → 7h.3 is forced by their *Needs:* lines, and Layer 7i has no counterpart there.

Research link: Layers 7h–7i and §§7.5, 7a.4–7a.6 are the Harish-Chandra and Gelfand–Graev theory (Steinberg 1965; Digne–Lehrer–Michel 1992; Dudas–Michel 2015) on which the character theory of Deligne–Lusztig 1976 is built, which DeligneLusztigTheory consumes. This rests on the README's references and dudas-michel §§7–11.

## Not verifiable

- Steinberg 1968, Theorem 8.1 (§7.5 (c)): AMS Memoir behind a paywall; Steinberg 1965, Remark 2.10, announces the result.
- Humphreys 1995 §§2.2, 2.11; Borel §9.1; Deligne–Lusztig 1976 §1; Digne–Michel 1991 Chapter 14 and 2020: publisher paywalls, marked † in the README.
- Digne–Lehrer–Michel 1992, §2 and Theorem 2.9 (§§7i.2–7i.3): publisher paywall, marked † in the README; the Checks were computed instead.
- Platonov–Rapinchuk–Rapinchuk 2023, §2.3.3 and Proposition 2.35 (3) (§9D.10): publisher paywall; the statement was checked by computation only.
- The seeded targets 1.1, 3.2–3.5, 4.1–4.3, 6.3, 7.1–7.4, 8.1 and 8.2 lie in untouched text; §§7.1, 7.2 and 7.4 and Layer 7C were read for what §7.5, 7C.6 and §7a.4 take from them (conjugacy of Borel subgroups and maximal tori, the root datum and positive systems, the Tits system), which they state; Milne 17.6, 17.9 and 17.10 were found on printed pp. 353–354.
- The pull request's description was available only in part (its opening, through the paragraph on AdelicHeightsAndSuccessiveMinima); what it says of this folder there agrees with the head. Whether its remainder names the two new suppliers of this roadmap (InductionRestriction, SemisimpleAlgebras) was not checked.

## Source issues

- none

## For the human reviewers

- The decision on sections leaving the RiemannHypothesisForDirichletLFunctions family was applied: the ReductiveGroups sections that FiniteReductiveGroups, HermitianFormsAndLattices and OrbitMeasuresOnAdelicGroups now cite (§§7.5, 7a.4–7a.6, 7b.1, 7c.1, 7C.6, 9D.10, Layers 7h–7i) state what they are cited for.
