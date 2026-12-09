# Review of MordellLawrenceVenkatesh (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 66 changed lines since `7d85c93`. The change adds four units: §2.12 (abelian-by-finite families of locally constant relative dimension), §3.20 (the period variety in locally constant rank), §7.10 (isotropic subspaces meeting four Lagrangians) and §8.15 (Kodaira–Parshin fibres over any field of characteristic zero). Each was tested on degenerate and explicit instances (rank 0, `d = 0, 1, 2`, characteristic two, `q = 3, 5`) and checked against its suppliers on `main` and the three GaloisSectionsPadicPeriodMaps contracts it fills. No statement is false and nothing on `main` is removed or renumbered, so there is no finding. There are three small corrections (a condition in §2.12 that every abelian scheme satisfies anyway, the new units' missing locators, and one sentence of the description) and two format notes carried over on untouched text, none blocking. Nothing is left for a human to decide.

## C01 — In §2.12 the local constancy of `δ` is imposed as a condition, but every abelian scheme has it

An implementer reading the definition (line 1000), part `(b)` and the first API bullet (line 1002) would add a field or a preservation lemma for a property that holds for every abelian scheme. AbelianSchemesAndArithmeticModuli §A1.1 on `main` states that the relative dimension of an abelian scheme is locally constant on the base, and §A0.1 exposes this function as its relative dimension. So the condition rules nothing out, and what §2.12 actually adds to 2.1 is that `π` is surjective and that `d` is not fixed. A clause such as "whose relative dimension `δ`, locally constant by AbelianSchemesAndArithmeticModuli §A1.1, …" would say this. Part `(b)` and the bullet could then drop "the local constancy of `δ`".

## C02 — The four new units carry no locator and do not say that they are derived here

Every other numbered unit of the README gives a source locator or says that it is an own derivation (for example 3.1 and 3.4). Units 2.12, 3.20, 7.10 and 8.15 do neither, so a reader cannot tell which parts generalise a statement of LV20 and which are new. I checked these locators against LV20 and they would fit:
- 2.12: LV20 Definition 5.1, p. 25, whose definition fixes no relative dimension.
- 3.20: LV20 §6, the splitting (6.2) and the product decomposition of `H_v` into restrictions of scalars, p. 30.
- 7.10: an own derivation, adapting the four Lagrangians in the proof of LV20 Lemma 6.4, p. 34.
- 8.15: LV20 §5, property (iii), p. 26, and §7.3, proof of Lemma 7.4, pp. 38–39, extended here from `K` to fields of characteristic zero.

## C03 — The description says that each supplier gains a line naming its new consumer; this one gains none

The description says: "The only other added lines are reference-list entries for sources the new units cite and one line per supplier naming the new consumer". MordellLawrenceVenkatesh gains only the four units. Its Downstream consumers section (line 2565) already names GaloisSectionsPadicPeriodMaps for Layers LV.0–LV.4, LV.7 and LV.8, which cover the new units. Accurate wording would be "…and, where the supplier did not already name it, one line naming the new consumer".

## N01 — Untouched text: the heading of Layer LV.7 and the title of §7.9 are the title of LV20 §6

`README.md`, lines 1798 and 1908: "Rational points on the base of an abelian-by-finite family" is word for word the title of Section 6 of LV20 (p. 28). A title that names the mathematics would make it the roadmap's own, for example "Finiteness of rational points with few short Frobenius orbits". For a separate pull request.

## N02 — Untouched text: five targets have no `*Needs:*` line

`README.md`, §§0.22, 0.23, 9.10, 10.3 and 10.4 end at their locator with no line saying what they use. For a separate pull request.

## Previous findings

- The previous report had no finding and no small correction.
- Its format notes N01 and N02 were not repaired. They lie in untouched text that the change does not affect, and are written again above as N01 and N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.12 `(a)`, `(e)`: decomposition, ranks of `ℋ`, `F¹ℋ` | `Y′ = Y ⊔ Y`, `E×Y`, `A×Y`; a component with `d = 0` | `ℰ = 𝒪×𝒪`; `ℋ` ranks 2, 4; `F¹` ranks 1, 2; `ℋ₀ = 0`, `ℰ₀ ≠ 0` | Holds | none |
| 2.12 `(a)`: finitely many `Y′_d` for quasi-compact `Y` | `Y = ⊔_{n∈ℕ} Spec ℚ`, `X_n = E^n` | infinitely many nonempty `Y′_d`, `Y` not quasi-compact; quasi-compact `Y′` has finitely many clopen pieces | Hypothesis needed, stated | none |
| 2.12: local constancy of `δ` | AbelianSchemesAndArithmeticModuli §A1.1 at `main` | relative dimension locally constant for every abelian scheme; the condition excludes no family | Redundant | C01 |
| 2.12 `(c)`: `E_y ≠ 0` | `Y ≠ ∅`, `Y′ = ∅` (excluded) | `E_y = 0` without surjectivity; with it every fibre has a point | Holds | none |
| 2.12 `(d)`: model `𝒴′ → 𝒴` surjective | `𝒴` smooth over `𝒪_S` | flat ⇒ each component's generic point lies over `K`; finite étale image is open and closed ⇒ contains each component | Holds | none |
| 2.12 `(e)`: orthogonal sum of pairings | `x ∈ ℋ_d, y ∈ ℋ_{d′}, d ≠ d′` | `⟨e_d x, e_{d′} y⟩ = e_d e_{d′}⟨x, y⟩ = 0` | Holds | none |
| 3.20 `(c)`: dimension `Σ [E_d:k]·d(d+1)/2` | `E = k×k, V = k²×k⁴`; `E = ℚ(√2)×ℚ`, ranks 2, 4; `E = 0` | `1 + 3 = 4` vs `LGr(V, ω_tr)` 6; `2·1 + 1·3 = 5 = dim ℙ¹×ℙ¹×LGr(4)`; `Spec k`, 0 | Holds | none |
| 3.20 `(b)`: componentwise rank forced | Lagrangian `W`; `(0, 3)` subspace of `k²×k⁴` | each summand quotient rank `≥ d[E_d:k]`, total `Σ d[E_d:k]` ⇒ equality; 3 > 2 so not isotropic | Holds | none |
| 3.20 agrees with 3.8–3.9 | `V` free of rank `2d` | sum collapses to `[E:k]·d(d+1)/2`, the value of 3.9 | Holds | none |
| 7.10: four Lagrangians suffice | `d = 2`, char 0, `D = diag(1, 2)`, `W = span(e₁+ie₂, f₁+if₂)` | `(1,i)·(1,i) = 0`; meets `F₁, F₂, F₃` in lines (≥ 1); `D(1,i) = (1,2i) ∉ P`, so `W∩F₄ = 0` | Holds | none |
| 7.10 in characteristic two | `d = 2`, `D = diag(0,1)`, `i = 1` | `1+1 = 0` isotropic; `D(1,1) = (0,1) ∉ span(1,1)`; `F₄ ∩ F₁ = span(e₁) ≠ 0` | Holds | none |
| 7.10: boundary cases | `d = 0`; `d = 1`; `dim W = 1` with `F₁∩F₂ = 0` | `I_r = ∅ ≠ Spec k`; small diagonal, dim `1 < r`; needs two independent vectors in a line, impossible | Holds | none |
| 7.10 against 7.4 | `d ≥ 1`, `r ≥ 5`, char 0 | isotropic `W` has dim `≤ d < 2d`, so `I_r ⊆ E_r` | Consistent | none |
| 8.15 `(ii)`: count `q^{2g−2}·J_{2g}(N)` | `q = 3, g = 2`; `q = 5, g = 2` | `9·15 = 135 = 810/6`; `25·240 = 6000 = 500·240/20` (fibres `q^{2g−1}(q−1)` of LV20 Lemma 2.11) | Holds | none |
| 8.15 `(i)`: transport to `ℂ` | `y ∈ Y(K_v)` transcendental; `F = K(Y)`, generic point | `F₀ = K(Y)`, trdeg 1, embeds in `ℂ` over `K`; IG §IG.1.3 invariance holds for any finite-type `X` in char 0 | Holds | none |
| 8.15 `(i)`: condition on `c_y` | `φ` trivial on `c_y`; `ι^a`, `a ∈ Ẑ^×` | factors through `π₁(Y_F̄)` (unramified, not a fibre of `Z_q`); `φ(ι^a) ≠ 1 ⇔ φ(ι) ≠ 1` | Holds | none |
| Sample 3.20 | its text and LV20 §6, p. 30 | no locator; the product of restrictions of scalars `H_v = ∏ H_(y′₀,w)` is on p. 30 | Supported | C02 |
| Sample 3.1, 3.2 (cited by 7.10, 3.20) | LV20 Lemma 6.4 | statement on printed p. 33, symplectic basis on p. 34 | Locators hold | none |
| Sample 8.14; 8.2–8.3; 8.8 (cited by 8.15) | LV20 pp. 26–27, 38, 36 | property (iii) p. 26, (5.5) p. 27; group lemma in the proof of Lemma 7.4 p. 38; `e, e′, e″` p. 36 | Locators hold | none |
| Sample 0.20 | LV20 Lemma 2.13 | p. 15, stated over `ℚ`; the README's characteristic-zero field uses the same proof | Holds | none |
| Description: added consumer line | this folder's diff | 0 lines outside the four units; line 2565 already names GaloisSectionsPadicPeriodMaps | Sentence inaccurate here | C03 |

- Source locators checked against LV20: 11 (Definition 5.1 p. 25; property (iii) p. 26; (5.5) p. 27; §6 p. 30; Lemma 6.4 pp. 33–34; Lemma 7.4 pp. 38–39; §7.2 p. 36; Lemma 2.13 p. 15; §6 title p. 28).
- Supplier sections opened at `main`: AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5; InverseGaloisAndArithmeticFundamentalGroups §IG.1.3, including the invariance under algebraically closed base extension in characteristic zero.
- Cross-roadmap citations of the new units resolved: 9. All are on `main` and already listed in the Dependencies of Layers LV.2, LV.3, LV.7 and LV.8, so no supplier is added. The GaloisSectionsPadicPeriodMaps contracts `variable-rank-abelian-by-finite`, `four-isotropic-lagrangians` and `kodaira-parshin-local-fibres` on `main` were matched clause by clause against §§2.12/3.20, 7.10 and 8.15.
- Downstream use: GaloisSectionsPadicPeriodMaps §7.6 needs `r ≥ 4`, nonzero isotropic `W` and half-meeting over `K̄_v`, which 7.10 provides. Its §8.4 needs a `G_F`-equivariant fibre over `F = K_v` with an equal-fibre map to surjective characters, which 8.15 `(i)`–`(ii)` provide.
- Record: against `7d85c93` no layer, item or id is removed or retitled. Four units are added at the ends of Layers LV.2, LV.3, LV.7 and LV.8 under ids unused on `main` and cited by no roadmap on `main` before. `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 48 roadmaps, 199 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/MordellLawrenceVenkatesh/Suggested.lean`: one `declaration uses sorry` (59:8) and nothing else; both elaborated signatures keep their binders. Automatic checks: all passed.
- Changes outside the folder: every changed path lies in a folder that is the pull request's own. The only other open pull request changing this roadmap (the pin bump) merges cleanly.

Overlap check: read GaloisSectionsPadicPeriodMaps, MappingClassGroupsAndCanonicalRepresentations, MordellLawrenceVenkateshPartII. The four new objects are this roadmap's own, and GaloisSectionsPadicPeriodMaps (on `main`) consumes them. No other roadmap on `main` or in an open pull request states abelian-by-finite families of variable dimension, the variable-rank period variety, the four-Lagrangian isotropic lemma or Kodaira–Parshin fibres over general characteristic-zero fields.

Source independence: changed passages only. 8 passages (statement and proof of each new unit) were compared with LV20 at Definition 5.1, §6 p. 30, the proof of Lemma 6.4 and the proof of Lemma 7.4; nothing is shared beyond formulas and standard names. Largest share: LV20, about 110 of 147 locators (the diff adds none). No layer is added, removed or reordered, so the contents were not compared again.

Research link: Layers LV.2–LV.4 and LV.7 are the period-map method and Proposition 5.3 of Lawrence–Venkatesh (2020, LV20), and LV.8–LV.10 are their full-monodromy Theorem 8.1. The four new units extend these to the generality GaloisSectionsPadicPeriodMaps uses for its finiteness theorems on Galois sections. This rests on the README summary and Downstream consumers, and on LV20 §§5–7.

## Not verifiable

- The sampled locators in untouched text that the change does not affect (0.5, 4.4, 5.8, 5.11, 5.16, 5.24, 9.8, including those in FM12 and GX13) were not re-opened in this review of the change.
- The description's counts across the whole pull request (47 gaps, 17 suppliers, 27 consumers) were not recomputed. Only the rows and sentences about this folder were checked.

## Source issues

- none

## For the human reviewers

- none
