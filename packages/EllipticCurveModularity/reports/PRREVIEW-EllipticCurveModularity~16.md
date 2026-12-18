# Review of EllipticCurveModularity (pull request #7218 at 071cac8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 621 changed lines since `f50dae0`. I checked the new Layer R29.7, the rewritten existence section of R29.3 and the new supplier and reference text, recomputing every computation and Check of R29.7 and reading its locators in Freitas–Le Hung–Siksek, Conrad–Diamond–Taylor, Breuil–Conrad–Diamond–Taylor, Elkies, Zywina and Skinner–Wiles; the route and every stated result hold. There are two findings: a Check of §R29.7.5 makes a false claim about the monomials of the plane quartic, and the seven-j-invariant theorem of §R29.7.6, which the overview names, can be stated at the pins but is missing from `Suggested.lean`. There are five small corrections and three format notes (two on untouched text), and the maintainers decide whether the project wants this second route to modularity over ℚ beside EllipticCurveModularityTotallyReal §4.4.

## R01 (P2) — A Check of §R29.7.5 says that every monomial of the plane quartic except `3x³z` contains y, but `5x²z²` and `3xz³` do not

A reader who checks the point `(1:0:0)` by this sentence is told something false about the displayed equation. The third Check of §R29.7.5 (README line 1728) says "every monomial except `3x³z` contains y". Of the eleven monomials of the quartic, which the README reproduces correctly from Freitas–Le Hung–Siksek, equation (8), three contain no y: `3x³z`, `5x²z²` and `3xz³`. The point lies on the curve because all three contain z.

Repair: "every monomial contains y or z". Together with "every monomial contains x or y", this puts both `(1:0:0)` and `(0:0:1)` on the curve.

## R02 (P2) — The seven-j-invariant theorem of §R29.7.6 can be stated at the pins and is missing from `Suggested.lean`

The overview states this result ("one of seven j-invariants", README lines 26–27). The file states its two computational inputs (`five_isogeny_three_pair_j`, `three_isogeny_five_pair_j`) and the parallel four-value theorem `fifteen_isogeny_j`, but not §R29.7.6 itself. Its module docstring does not say that the theorem cannot be stated.

It can be stated. The pinned Tau Ceti has the mod-n representation `WeierstrassCurve.torsionGaloisRepresentation` (`TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/Representation.lean`) and Burnside's `Representation.IsAbsolutelyIrreducible` (`TauCeti/RepresentationTheory/Irreducible/Absolute.lean`), which for the two-dimensional `E[p]` is the README's notion. With those two imports, `noncomputable section`, `open scoped Classical` and the file's `GQ`, the following elaborates with `sorry` as its only warning:

```lean
def cycSubgroup (p : ℕ) : Subgroup GQ :=
  (IntermediateField.adjoin ℚ {x : AlgebraicClosure ℚ | x ^ p = 1}).fixingSubgroup
instance fact_prime_five : Fact (Nat.Prime 5) := ⟨by norm_num⟩
theorem seven_exceptional_j (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (h3 : ¬ Representation.IsAbsolutelyIrreducible
      ((E.torsionGaloisRepresentation (AlgebraicClosure ℚ) 3).comp (cycSubgroup 3).subtype))
    (h5 : ¬ Representation.IsAbsolutelyIrreducible
      ((E.torsionGaloisRepresentation (AlgebraicClosure ℚ) 5).comp (cycSubgroup 5).subtype)) :
    E.j ∈ ({0, 1331 / 8, -1680914269 / 32768, -25 / 2, -349938025 / 8, -121945 / 32,
      46969655 / 32768} : Finset ℚ) := sorry
```

Repair: add the theorem, name it in §R29.7.6, and add it to the docstring's list of R29.7 statements.

## C01 — Theorem B of Skinner–Wiles is not stated over a totally real abelian field

README line 2248 says that "Theorems A and B of §4.5 are the versions over a totally real abelian extension of ℚ". In §4.5 of Skinner–Wiles, Theorem A (p. 74) is for a totally real field abelian over ℚ. Theorem B (p. 75) is for any totally real field and assumes their Hypothesis H. Suggested wording: "Theorem A of §4.5 is the version over a totally real abelian field, and Theorem B the version over any totally real field under Hypothesis H."

## C02 — The contract for ClassicalSerreModularity §I.1 omits one of the supplier's hypotheses, and §R29.7.7 meets that hypothesis without saying so

`I.1/residually-reducible-ordinary-lifting` also requires that "the unramified quotient and its residual character must agree": the residual quotient character at p is the trivial constituent of `1 ⊕ χ`. The paraphrase at README lines 2163–2169 leaves this out, so the contract claims more than the supplier states.

§R29.7.7 does meet the hypothesis. The constituent `φ₂` that is unramified at p restricts, on the decomposition group, to the unramified quotient of `E₀[p]`. After the twist, the quotient therefore reduces to 1. Add the clause to the contract and that sentence to §R29.7.7.

## C03 — No section on the Needs line of §R29.7.3 states that inertia acts faithfully on the reduction

The route of item 2 (README lines 1588–1590) excludes `|Φ| = 4` because Φ embeds in the automorphism group of the reduction over the extension where the reduction is good. NeronModelsAndSemistableAbelianVarieties §5.1a, the nearest supplier, stops at good reduction over the fixed field of the kernel on `A[m]`. The pinned Tau Ceti (`TateModule/PotentialGoodReduction.lean`) has no such embedding either. So the step rests only on the citation of Serre–Tate's proof.

Repair: state the embedding as part of §R29.7.3, with NeronModelsAndSemistableAbelianVarieties §§1.5 and 5.1a on its Needs line. Alternatively, add it at the end of Layer 5 of that roadmap and cite it.

## C04 — Zywina states Theorem 1.2 for curves without complex multiplication, but `three_pair_j` covers every curve

README line 1651 and the docstring of `three_pair_j` (`Suggested.lean` line 115) cite Zywina, Theorem 1.2, for the relation at 3. The README asserts that relation "the special j-values included", but Zywina's theorem begins "Let E be a non-CM elliptic curve over ℚ".

The statement is still true. `j = 0` is `J₂(−1)`. For curves with complex multiplication, the necessary direction is the moduli dictionary of ModularCurvesPartII §9.7, already on the Needs line. For example, no curve with `j = 1728` has image in the normaliser of a split Cartan subgroup at 3, because the image of `G_{ℚ(i)}` contains an element of order 8. Repair: add one clause saying that Zywina covers the curves without complex multiplication, and §9.7 with the identification of the moduli curve covers the rest.

## C05 — The description does not name the three roadmaps the change adds as suppliers

The change adds ClassicalSerreModularity (§I.1), AdelicImagesAndModularCurves (§§2.1, 5.2) and FiniteFlatGroupsAndIntegralPadicHodgeTheory (§§R07.5.2–R07.5.4) as suppliers. None of them is cited at the merge base, and the description mentions only "the theorem of Skinner and Wiles". Suggested addition: "Layer R29.7 adds ClassicalSerreModularity, AdelicImagesAndModularCurves and FiniteFlatGroupsAndIntegralPadicHodgeTheory as suppliers; EllipticCurveModularityTotallyReal §4.4 is no longer used."

## N01 — The Elkies reference has no year or series

README lines 2221–2223. The author's copy is dated March 1997, and the conference was held in Chicago in 1995. The entry would give the year and series of the proceedings volume.

## N02 — Untouched text: three links in the README point at ModularForms headings that no longer exist

README lines 495, 582 and 1363 link to the anchors `#layer-5-strong-multiplicity-one-and-…`, `#layer-8g-galois-stability-…` and `#layer-7-l-functions`. ModularForms's Layers 5, 7 and 8 are now titled "cross-level strong multiplicity one", "sharp L-series convergence" and "weight-one arithmetic and Galois stability".

## N03 — Untouched text: "Scope and ownership" names RankZeroOneBSD, which is not a roadmap

README line 2010. The roadmap on main is RankZeroOneBSDPartII, which line 1883 already cites.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §R29.7.1, items 1–3 | 11a1–11a3; `y²=x³+1`, `y²=x³+2`; determinant of `V_p(E)⊗ψ` | `t₃ = −1`; twist of `x³+D` by d is `x³+d³D`, and 2 is not a cube times a sixth power; determinant `ε·ψ²` | holds; the exclusion of j = 0 is needed | none |
| §R29.7.2, item 2 | all 55 subgroups of `GL₂(𝔽₃)` and all 466 of `GL₂(𝔽₅)`, enumerated | hypotheses imply an `𝔽_p`-line or conjugacy to `M_p`: 0 exceptions; 3 conjugates of `M₃`; 15 of `M₅`, one per pair of lines | holds | none |
| §R29.7.2, Checks | `M_p∩SL`; `N_s(5)`; `N_ns(3)`; `N_ns(5)`; `[[0,1],[2,0]]` | orders 4 and 4; 32 with `∩SL = Q₈`; 16 with `∩SL = Q₈`; its 3 Sylow 2-subgroups are conjugates of `M₅`; order 8, det 3, `∩SL = {±1}` | all true | none |
| §R29.7.3 | `y²=x³−x` and `y²=x³+1` over `𝔽₅`; cyclic subgroups of `SL₂(𝔽₃)` | 8 points, trace −2; 6 points, trace 0; orders {1,2,3,4,6}; `X²∓2` irreducible over `𝔽₅` | holds | C03 |
| §R29.7.4; `five_isogeny_three_pair_j` | discriminant of the quadratic in t; the quartic; `E₀` | discriminant = `A(w)²B(w)` identically; I = 241, J = −7378; `c₄ = 241`, `c₆ = −3689`, Δ = 225; `#E₀(𝔽₇) = 8`, three 2-torsion points | holds; t = 9/2, −2/3 give 1331/8; t = −32/3, 9/32 give −1680914269/32768 | none |
| `three_pair_j` | j = 8000, −32768, 0, 1728, −3375 | `J₂(9) = J₂(−1/3) = 8000`; `J₂(1/3) = −32768`; `J₂(−1) = 0`; no rational t for 1728 or −3375, and no such image there | holds for every curve | C04 |
| §R29.7.5; `three_isogeny_five_pair_j` | `s²` at the eight points of `E₀`; both models | 17, 8, −15, 5/4, 185/4; 0 at (2,−4); −44 at (1,−1); point counts of the two models agree at 12 primes from 7 to 53 | holds; Prym traces match one pair of conductor-75 curves | none |
| §R29.7.5, Checks | (1:−1:2), (1:0:0), (0:0:1); the monomials | the eleven terms sum to 0; the monomials without y are `3x³z`, `5x²z²`, `3xz³` | points true; monomial sentence false | R01 |
| §R29.7.6 | the seven values; 1728; semistability | factorisations correct; `v₅` = 2,2,1,1; `v₁₃(j−1728) = 1` for both values; isogeny square via `u↦729/u`, `v↦125/v` | holds | R02 |
| §R29.7.7 | `E₀(j)` for −25/2 and 11³/2³; `y²=x³−x²−8x+112` | j recovered; Δ = `j²/(j−1728)³`, a unit at 3 and at 5 respectively; `c₄ = 400`, Δ = `−2¹³·5⁴` | holds | C02 |
| §R29.7.8 | 11a1 at 2 | `X²+2X+2` irreducible mod 3, `α⁴ = −1`: an element of order 8, which `M₃` lacks | holds | none |
| §R29.3, existence (changed) | its inputs | TotallyReal §4.2, items 1, 2, 6 and 7, start from one (ℓ, ι) | holds | none |
| Hauptmodul relations (seeded sample) | Barrios, Theorem 2.3 and Table 1, p. 6 | `j₅,₂ = (t²+10t+5)³/t`, `j₃,₂ = (t+27)(t+3)³/t`, over any field of characteristic 0 | locator verified | none |
| The 15-isogeny boundary (seeded sample) | DDT, proof of Theorem 3.48, p. 102 | four non-cuspidal points, none semistable; the four values are each other's 3- and 5-partners | verified | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R29.7.1 | EllipticCurveModularityTotallyReal §2.1 | yes, this head | yes | independence of ℓ |
| §R29.7.1 | AutomorphicGaloisRepresentations §§1.5, 3.10 | yes, main | yes | newform realisation; Hilbert constructor |
| §R29.7.1 | GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2 | yes, main | yes | newform dictionary |
| §R29.7.1 | EllipticCurves Layer 5; ArithmeticGaloisRepresentations §§5.3, 6.1–6.2 | yes, main | yes | twists; recognition; Tate module |
| §R29.7.2 | ArithmeticGaloisRepresentations §§4.1–4.2, 6.1–6.2 | yes, main | yes | complex conjugation; Borel and Cartan subgroups |
| §R29.7.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.2–R07.5.4 | yes, main | yes | inertia on `E[p]` for the three reduction types |
| §R29.7.3 | NeronModelsAndSemistableAbelianVarieties §§3.10, 5.1, 5.1a, 6.11 | yes, main | partly | faithful action on the reduction is not stated (C03) |
| §R29.7.3 | EllipticCurves Layers 1, 3, 4, 5 | yes, main | yes | |
| §§R29.7.4–R29.7.5 | ModularCurvesPartII §§3.9, 5.6, 9.4, 9.7 | yes, main | yes | Atkin–Lehner `w_d`; points of `X_H` for every j |
| §§R29.7.4–R29.7.5 | AdelicImagesAndModularCurves §§2.1, 5.2 | yes, main | yes | Cartan subgroups; points and images |
| §§R29.7.4–R29.7.5 | EllipticCurves Layers 2, 6 | yes, main | yes | Mordell–Weil |
| §R29.7.7 | EllipticCurveModularityTotallyReal §4.3 | yes, this head | yes | CM curves, type (2,0) |
| §R29.7.7 | ClassicalSerreModularity §I.1 | yes, main | yes | hypotheses met; the contract omits one (C02) |
| §R29.7.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.2–R07.5.3; NeronModelsAndSemistableAbelianVarieties §6.11 | yes, main | yes | ordinary shape on inertia |
| §R29.7.7 | FaltingsFinitenessAndIsogenyTheorems §§R28.6.2–R28.6.3 | yes, main | yes | semisimplicity; Tate Hom |
| §R29.7.7 | EllipticCurves Layers 1, 4 and 5 | yes, main | yes | §4.1 good reduction; §4.7(i) a rational subgroup of order p at a good odd prime forces ordinary reduction; Layer 5 twists; Layer 1 isogenies |
| §R29.7.8 | EllipticCurveModularityTotallyReal §§2.4, 2.5 | yes, this head | yes | the two seeds over `K(ζ_p)`; no Layer 1 or 3 used |
| §R29.3, existence | EllipticCurveModularityTotallyReal §4.2 | yes, this head | yes | items 1, 2, 6, 7 |
| §R29.3, existence | GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2; AutomorphicGaloisRepresentations §3.10 | yes, main | yes | unchanged |

- Changed passages: Layer R29.7, the overview and build guide, the existence section of R29.3 and its Dependencies, Downstream consumers, Scope and ownership, supplier contracts, References, and four Lean declarations. The merge base has six layers and the head seven; no layer or item is removed or retitled.
- Source locators checked against the text (18): flhs (Theorems 2–3, p. 3; Proposition 4.1 and Lemma 4.2, p. 8; Theorem 6 and Corollary 5.1, p. 9; Lemma 6.1, p. 10; Lemmas 13.1 and 15.4); cdt (Lemma 7.2.3 and its proof); bcdt (Theorem A and the three cases); elkies (150)–(153); zywina (Theorem 1.2); skinner-wiles (Theorem, p. 6; Theorems A and B); barrios (Theorem 2.3); ddt (p. 102).
- Library declarations opened at the pin: Tau Ceti `WeierstrassCurve.torsionGaloisRepresentation` and `Representation.IsAbsolutelyIrreducible`; `TateModule/PotentialGoodReduction.lean` (no faithful-action lemma).
- Cross-roadmap citations resolved: the 19 rows above. Dependency check: `depcheck: 45 roadmaps, 164 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives 15 `sorry` warnings and nothing else. The elaborated types of the four new declarations match the README, no binder is lost, and none closes by one tactic. Every automatic check passed (the note on a bare `import Mathlib` is not raised). The probe for R02 gives only its `sorry` warning.
- Overlaps: #4629 conflicts with this pull request in this README, and #5417 merges cleanly; the merge-order block states which rebases. No cited id is dropped, and none is defined only by an open revision.
- Previous report (another pull request changing this folder, head 161049f): it had no finding. Its C01 concerned an *In Tau Ceti:* line of that head, absent here. Its N01 and N02 still stand in untouched text and are carried as N02 and N03. The downstream-use check is not part of an incremental review.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, EllipticCurveModularityTotallyReal, AlgebraicModularFormsAndSerreWeights and AdelicImagesAndModularCurves. None states the points of `X₀(45)/w₉` or `X₀(75)/w₂₅` or the seven j-invariants, so this roadmap owns them. Modularity over ℚ is stated both here (§R29.7.8) and as the case K = ℚ of TotallyReal §4.4, with different routes; this is for the human reviewers.

Source independence: changed passages only: 9 passages compared with 6 sources (flhs, cdt, elkies, bcdt, zywina, skinner-wiles); nothing shared beyond forced formulas and computed values, the longest common run being 8 words of a technical phrase (cdt, proof of Lemma 7.2.3). Largest share flhs, 14 of 31 locators in the changed text. The contents of the new layer, compared with flhs: independent; the order is forced by the Needs lines R29.7.2 → R29.7.3 → R29.7.6 → R29.7.7 → R29.7.8.

Research link: Layer R29.7 is the Breuil–Conrad–Diamond–Taylor proof (2001; Conrad–Diamond–Taylor 1999, Lemma 7.2.3) of modularity over ℚ, organised as Freitas–Le Hung–Siksek (2015) organise it, with Skinner–Wiles (1999) for the residually reducible curves. This rests on the README's References and the texts read.

Scope: mainstream mathematics — the new targets are stated in Conrad–Diamond–Taylor, J. Amer. Math. Soc. 12 (1999); Breuil–Conrad–Diamond–Taylor, J. Amer. Math. Soc. 14 (2001); Skinner–Wiles, Publ. Math. IHÉS 89 (1999); Freitas–Le Hung–Siksek, Invent. Math. 201 (2015). The JAMS venues were read on the authors' copies, IHÉS on Numdam, and Freitas–Le Hung–Siksek on arXiv; no author matches kim-em.

## Not verifiable

- Serre–Tate 1968 (§2, Theorem 2 and Corollary 2, pp. 496–498): only the paywalled publisher page was found, and no legal copy.
- Wiles 1995 (Chapter 5); Langlands 1980; Tunnell 1981; Breuil–Diamond 2014, Théorème 3.2.2; Kisin 2009, Theorem (3.5.5): not fetched. They are cited for background of supplier sections, and Freitas–Le Hung–Siksek, pp. 3 and 9, confirm the Wiles and Breuil–Diamond locators.
- Seeded targets "Curve-level residual attachment", "Conductor specialization", "Exhaustive Γ₀ decomposition", "Elliptic coefficient summability" and "Quadratic base change factorization": these lie in untouched, unaffected text and were not re-checked.

## Source issues

- **Misprint** in cdt at Lemma 7.2.3, p. 34 of the author's copy: the source says the third j-invariant is 5·29³/2⁵; it should be −5·29³/2⁵, as bcdt, Introduction, case (3) has it; affects a stated result.
- **Error** in cdt at Lemma 7.2.3, p. 34 of the author's copy: the source concludes that j_E lies in a three-element set; it should conclude that E is isogenous to such a curve, since j = −29³·41³/2¹⁵ meets the hypotheses; affects a stated result.
- **Error** in cdt at the proof of Lemma 7.2.3, p. 35 of the author's copy: the source says that X₀(45)/W₉ has at most four rational points; it should say at most four non-cuspidal points, since the curve has eight, four of them cusps; affects the proof.

## For the human reviewers

- Modularity over ℚ is planned twice: EllipticCurveModularityTotallyReal §4.4 (case K = ℚ, resting on LeHung26, a discussion draft) and §R29.7.8 here (refereed BCDT/FLHS route); README lines 1833–1835, 1978–1981. The maintainers decide whether both are wanted.
