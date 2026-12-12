# Review of ReductiveGroups (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 584 changed lines since `8703658`. Every added or changed passage (§7.5, 7C.6, §§7a.1–7a.3, 7b.1, 7c.1, Layers 7h and 7i, §9D.1, the Layer 9E extension and the two new Lean theorems) was recomputed on its Checks and degenerate cases, its Steinberg 1965, Dudas–Michel and SGA 1 locators were read at the source, the supplier sections and pinned declarations it names were opened, and `Suggested.lean` was elaborated; the mathematics holds and there is no finding. Since the head read before, the centraliser section has moved from §7.1 to §7.5 (`main` now has §§7.1–7.4), and every citation of it in the pull request follows. There are four small corrections (one of them in untouched text) and one format note, none blocking; one decision of the human reviewers was applied and nothing else is left for them.

## C01 — Another open pull request adds different sections under the ids §§7a.1–7a.3 and §9D.1; the second to merge renumbers its addition and its citations

Pull request #4396 (and #4628 and #4629, which contain it) gives the existing text of Layer 7a the headings `### 7a.1 The q-Frobenius and rational points`, `### 7a.2 Lang's theorem` and `### 7a.3 Fixed-coset lifting`, and Layer 9D the heading `### 9D.1 Groups of multiplicative type over a base` (`TauCetiRoadmap/ReductiveGroups/README.md` at its head `9a9ee1c`, lines 3371, 3411, 3445 and 5573). Here the same four ids are the rational Borel pairs, the rational maximal tori, the Lang torsor and the unitary groups of Hermitian spaces, and FiniteReductiveGroups, DeligneLusztigTheory, HermitianFormsAndLattices and the description cite them by these ids. The two heads conflict in this README, and the description's merge order puts #4396 first for this folder, so this pull request is the one that renumbers.

The description says this for AlgebraicModuliForArithmeticGeometry §7.10.3 and not for these four ids. A sentence of the same kind would do: "ReductiveGroups §§7a.1–7a.3 and §9D.1 are also added, as headings over existing text, by #4396; whichever merges second renumbers its sections and the citations of them."

## C02 — The description still places the smoothness of the centraliser in §7.1 (a)

The description says: "In ReductiveGroups the two theorems speak of the reduced subgroup of the centraliser, and the first does not state smoothness, which §7.1 (a) does." At this head §7.1 is "Borel subgroups and maximal tori" and the centralisers are §7.5, as the same description says two paragraphs earlier. It should read "which §7.5 (a) does".

## C03 — In the route of 7C.6, Lemma 4.5 gives the double coset of the product taken in the order twisted by `−w₀`, not "in the same order"

The route (line 3334) takes `x` to be the product of the `x_α(1)` in the chosen order of the simple roots and `w` the product of the simple reflections "in the same order", and says that `x` is conjugate into `B₀ẇB₀` by Lemma 4.5. Steinberg's Lemma 4.5 (p. 59; `steinberg-1965` lines 455–458) puts `σ₀xσ₀⁻¹` in the double coset of `w_{π1}⋯w_{πr}`, where `−w₀α_i = α_{πi}`. In type `A₂` with the order `(α₁, α₂)` this is `s₂s₁`, not `s₁s₂`. An implementer who follows the sentence literally proves the wrong double coset and cannot quote the lemma.

Nothing else changes: the permuted order still has its first roots mutually orthogonal and likewise the others, so Lemmas 4.1 and 4.3 apply to that product. Saying "`w` the product of the simple reflections in the order `π(1), …, π(r)`, where `−w₀α_i = α_{π(i)}`" would be exact.

## C04 — Untouched text: the supplier contracts and §9B name a Tau Ceti declaration that is not at the pin

`TauCetiRoadmap/ReductiveGroups/README.md`, lines 1051 and 5062 (text of `main`, which this pull request does not change), name `TauCeti.UniversalEnvelopingAlgebra.kostantToralSchemePointMulEquiv` in `ToralClosure/Points.lean` as the identification of the convolution points with the scheme points. The pinned Tau Ceti has no declaration of that name anywhere. `TauCeti/Algebra/Lie/UniversalEnveloping/Kostant/RootSubgroup/Scheme/ToralClosure/Points.lean` declares `kostantToralPointsSubgroup`, defined as `GeneralLinear.hopfIdealPointsSubgroup` of the defining ideal, with `mem_kostantToralPointsSubgroup_iff` through `GeneralLinear.pointsMulEquiv`. A reader who searches for the name finds nothing. This is for a separate pull request: name the declarations that are there.

## N01 — The SGA 1 locator of §7a.3 can be made exact

In the citation closing §7a.3 (line 3545), "SGA 1, Exposés I–II, for the differential criterion" spans two exposés and is marked unchecked in the references. The criterion the route uses is Exposé II, Corollaire 4.5 (`sga1` line 1592: for `Y` smooth, `f` is smooth at `x` exactly when `X` is smooth at `x` and the map of differentials is universally injective there).

## Previous findings

- N01 — not repaired: line 3545 still reads "SGA 1, Exposés I–II, for the differential criterion"; written again as N01 above (a format note). The previous review had no finding and no small correction.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §7.5 (a)–(e), sampled target | `GL_n`, diagonal `s`; `PGL₂`, `diag(1,−1)`, char ≠ 2; `SL₂`, `s = −1` | `∏ GL_{m_a}`, connected; `w·s·w⁻¹ = −s = s` in `PGL₂`, `wtw⁻¹ = t⁻¹`: `T ⊔ wT`, disconnected, non-commutative; `C = SL₂` | holds; Checks agree |
| §7.5 (c), (d) routes | `s = zs′`, `g = z₁g₁`; commutative `C` | `gs′g⁻¹ = g₁s′g₁⁻¹`, so `C_G(s) = Z°·C_{G^der}(s′)`; `C ⊂ C_G(T) = T ⊂ C°` | holds |
| §7.5 route, `n_β` | Layer 7C's `n_α(a)` at `a = 1` | `x_β(1)x_{−β}(−1)x_β(1)`, same formula | agrees with Layer 7C |
| §7.5 locators | steinberg-1965 2.7 a), 2.8, 2.11 | lines 198–234: printed pp. 53–54, semisimple `G` as the README says; 2.10 announces (c) | supported |
| `reductive_identityComponent_centralizer` | `s = 1`; regular `s` in `GL₂`; one-tactic probe | `C = G`, reductive; diagonal torus; `infer_instance`, `rfl`, `assumption`, `simp`, `exact hH` all fail | faithful to (a); not padding |
| `geometricallyConnected_centralizer_of_simplyConnected` | `PGL₂`; `GL_n`; torus; same probe | derived group not simply connected, hypothesis fails; `∏ GL_{m_a}` connected; `C = T`; probe fails | faithful to (c); not padding |
| 7C.6 (a)–(c) | `GL₂`, `a ≠ 0`, `a = 0`; `P_i` bound; orbit count | `dim C = 2 = rank`; `dim C = 4`; `dim P_i − dim U_i = rank + 2`; `dim U₀ − (rank − dim Z) = dim U₀*` | holds |
| 7C.6 route, Lemma 4.5 | `A₂`, order `(α₁, α₂)` | lemma gives `Bσ_{π1}σ_{π2}B = Bs₂s₁B`; README says `s₁s₂` | C03 |
| 7C.6 locators | steinberg-1965 3.1–3.3, 4.1, 4.3, 4.5, 4.6, 4.7 d) | lines 262–300 (pp. 54–55), 394, 426, 455, 463 (pp. 57–59), 499 (p. 60) | supported |
| 7a.1 | `GL₂(F_q)`; `U₃(F_q)` | `q(q−1)²(1+q) = q(q−1)(q²−1)`; `q³(q²−1)(q+1)·(1+q³) = |U₃(q)|`, with `ℓ(w₀) = 3` | holds |
| 7a.1, 7a.2 locators | dudas-michel Cor. 7.8 (i), after Ex. 7.9, Prop. 7.10, 7.12 | lines 1178, 1219–1222, 1223 (printed p. 26), 1239–1247 (p. 27) | supported |
| 7a.2 | `GL₂`, `w = s` | `diag(b^q, a^q) = diag(a, b)`: `b = a^q`, `a^{q²} = a`, order `q² − 1` | holds |
| 7a.3 | `𝔾_a`, `𝔾_m`, `x ↦ x^p` | `x^q − x`, differential `−1`; `t^{q−1}`; bijective on points, differential 0 | holds |
| 7b.1, 7c.1 | `GL₃`, `Q = P_{(2,1)}`, `P_M = B₂ × GL₁` | `Ind_{B₃} 1`, degree `(q²+q+1)(q+1)` | holds |
| 7h.1 | `GL₂(F₂) ≅ S₃`; `χ = χ_pχ_{p′}` | sign nontrivial on `U^F`, cuspidal; sign² trivial, not cuspidal; `χ_p` trivial on `p`- and `p′`-elements | holds; condition on `χ` needed |
| 7h.3 | `GL₂`, `GL₃`, `(T, 1)` | `1 + St`, `|W| = 2`; `1 + 2q(q+1) + q³ = q³+2q²+2q+1 = (q²+q+1)(q+1)`; `1+4+1 = 6` | holds |
| 7i.1 | `SU₃` | `|U₀^F| = q³`, `|U₀*^F| = q`, `q² − 1` regular characters, `q³ − q` regular unipotents | holds |
| 7i.2 | `SL₂(F_q)`, odd `q`; `GL₂`; `D₈` | `q + (q−3)(q+1)/2 + (q−1)²/2 + q = q²−1`; `(q−1)[q + q² − q − 1] = (q−1)(q²−1)`; `4 = 2²`, `M₂(ℂ)` | holds |
| 7i.3 | `J = ∅`; `GL₂`; `Z(L_J)` | `Ind_U 1 = R_T(reg)`; `(q−1)(q−2) + (q−1) = (q−1)²`; `ℤΦ/ℤΦ_J` free, torsion injects | holds |
| §9D.1 | `n = 0, 1`; `ℚ(i)`; char 2; skew form | `det` not onto for `n = 0`; `|3+4i|² = 25`; `c(δ⁻¹w(x,y)) = δ⁻¹w(y,x)`; char 2: `δ ∈ kˣ` | holds |
| Layer 9E | `𝔾_m²`, char 2, `σ(x,y) = (y², x)` | `σ² = (x², y²)`; `dσ(a,b) = (0,a)`, nilpotent, nonzero | holds |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7a.3 | SchemeAndStackFoundations §1.1 | on `main` | yes: fpqc descent of quasi-coherent modules | for the invariant functions |
| §7a.3 | SchemeAndStackFoundations §1.15 | on `main` | yes: torsors under a flat affine group | the constant finite group qualifies |
| §7c.1 | InductionRestriction Layer 0 | on `main` | yes: transitivity of induction over a commutative ring | covers `Λ` with `p ∈ Λˣ` |
| §7h.3 | SemisimpleAlgebras Layers 1–2 | on `main` | yes: Schur, isotypic components, Artin–Wedderburn | |
| §7i.1 | InductionRestriction Layer 2 | on `main` | yes: induced representations and characters | |
| §7i.2 | InductionRestriction Layers 2–4 | on `main` | yes: Frobenius reciprocity, Mackey, intertwining numbers | |
| §7i.3 | InductionRestriction Layers 0 and 3 | on `main` | yes | |
| Scope and ownership | FourierDeligneTransform §2.1 | on `main` | yes: Lang torsor of a smooth connected commutative group | not a supplier |
| Scope and ownership | EndoscopicTransferAndUnitaryTraceComparison §1.3 | at this head | yes: cites §7.5 (a), (c), (d), (e) | consumer |
| Scope, Downstream consumers | DeligneLusztigTheory | at this head (new folder of this pull request) | consumer only; cites §§7.5 (b), 7a.1–7a.3, 7c.1, 7h.1, 7h.2 | no supply back |
| Supplier contracts | EtaleCohomologyFoundations F.0.1–F.0.2 | on `main` | yes | Layer 9D cites them at the merge base already |

- Source locators checked against the text: 26. Steinberg 1965 (11): 2.7 a), 2.8, 2.11, 3.1, 3.2, 3.3, 4.1, 4.3, 4.5, 4.6, 4.7 d). Dudas–Michel (14): Theorem 7.3; Corollary 7.8 (i); the paragraph after Example 7.9; Propositions 7.10, 7.12 (i)–(iv) and its proof; 8.10; 9.5; Definition 10.2; Lemma 10.3; Propositions 10.6, 10.8; Theorem 10.11; (11.7); Lemma 11.8, all on the printed pages cited. SGA 1 (1): Exposé II, Corollaire 4.5.
- Library declarations opened at the pin (7): `BialgHom.smoothCommHopfAlgProperty_quotient_centralizerHopfIdeal` and `BialgHom.centralizerHopfIdeal` (`DiagonalizableGroup/Centralizer/`), `reductiveCommHopfAlgProperty.semisimple_derived`, `simplyConnectedSemisimpleCommHopfAlgProperty`, `HopfIdeal.vanishingIdeal`, `HopfAlgebra.IsSemisimplePoint`, and `ToralClosure/Points.lean` for C04. No pinned theorem states either new Lean target.
- The rename §7.1 → §7.5: all citations in the pull request follow (OrbitMeasuresOnAdelicGroups Layer 4, EndoscopicTransferAndUnitaryTraceComparison §1.3 and its supplier lists, DeligneLusztigTheory §1.3, the README, the Lean docstrings); the one place left is the description (C02).
- The record kept: all 25 layers at the merge base are present with their ids and subjects; Layer 9E is retitled with the same id and subject; Layers 7h and 7i and two Lean declarations are added, none removed. §7.5 is the next free id after `main`'s §§7.1–7.4. No file outside the roadmap folders is changed.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, 15 `sorry` warnings and nothing else; no `set_option`. The elaborated types of the two new theorems carry every binder (`Field`, `IsAlgClosed`, `hH`, `hder`, `hs`) and agree with §7.5.
- Downstream use: reductivity of `C_G(s)°` (§7.5 (a)), 5 clauses: connected reductive `G` → pinned `reductiveCommHopfAlgProperty`; algebraically closed `k` → Mathlib `IsAlgClosed`; semisimple `s` → pinned `HopfAlgebra.IsSemisimplePoint`; centraliser → pinned `HopfIdeal.vanishingIdeal` of Mathlib's `Subgroup.centralizer`; identity component → pinned `FiniteTypeCommHopfAlgCat.identityComponent`.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups and RootSystems (main), FiniteReductiveGroups and DeligneLusztigTheory (this pull request) and ReductiveGroups at the head of #4396; nothing shared in ownership. FiniteReductiveGroups, DeligneLusztigTheory, OrbitMeasuresOnAdelicGroups and EndoscopicTransferAndUnitaryTraceComparison §1.3 are consumers; FourierDeligneTransform §2.1 owns the commutative, not necessarily affine, Lang torsor. The clash of ids with #4396 is C01.

Source independence: changed passages only; 12 passages compared with 3 sources (dudas-michel, steinberg-1965, sga1), none shared (the route of 7C.6 follows the argument of Steinberg's 3.3 in its own words). Largest share: dudas-michel, 9 of 25 citing lines of the added text. Contents of Layers 7h–7i compared with dudas-michel §§10–11: independent; the order 7h.1 → 7h.2 → 7h.3 is forced by their *Needs:* lines, and Layer 7i has no counterpart there.

Research link: Layers 7h–7i and §§7.5, 7a.1–7a.3 are the Harish-Chandra and Gelfand–Graev theory (Steinberg 1965; Digne–Lehrer–Michel 1992; Dudas–Michel 2015) on which the character theory of Deligne–Lusztig 1976 is built, which DeligneLusztigTheory consumes. This rests on the README's references and dudas-michel §§7–11.

## Not verifiable

- Steinberg 1968, Theorem 8.1 (§7.5 (c)): AMS Memoir behind a paywall; Steinberg 1965, Remark 2.10, announces the result.
- Humphreys 1995 §§2.2, 2.11; Borel §9.1; Deligne–Lusztig 1976 §1; Digne–Michel 1991 Chapter 14 and 2020: publisher paywalls, marked † in the README.
- Digne–Lehrer–Michel 1992, §2 and Theorem 2.9 (§§7i.2–7i.3): publisher paywall, marked † in the README.
- Platonov–Rapinchuk–Rapinchuk 2023, §2.3.3 and Proposition 2.35 (3) (§9D.1): publisher paywall; the statement was checked by computation only.
- The seeded targets 1.1, 7.1–7.4, 8.1 and 8.2 lie in untouched text; §§7.1–7.3 and Layer 7C were read only for what §7.5 and 7C.6 take from them (conjugacy of Borel subgroups and maximal tori, the root datum, the elements `n_α`, the positive-height filtration), which they state.

## Source issues

- none

## For the human reviewers

- The decision on sections leaving the RiemannHypothesisForDirichletLFunctions family was applied: the ReductiveGroups sections that FiniteReductiveGroups and OrbitMeasuresOnAdelicGroups now cite (§§7.5, 7a.1–7a.3, 7b.1, 7c.1, 7C.6, 9D.1, Layers 7h–7i) state what they are cited for.
