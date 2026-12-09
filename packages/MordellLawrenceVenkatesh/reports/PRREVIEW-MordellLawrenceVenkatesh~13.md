# Review of MordellLawrenceVenkatesh (pull request #4811 at 2defaf5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 66 changed lines since `7d85c93`. The change adds four units (§2.12, §3.20, §7.10, §8.15) and alters nothing else; the folder is identical to the head the previous review read. Each new statement was recomputed on degenerate and explicit instances (`d = 0, 1, 2`, odd `dim W`, characteristic two, `q = 2, 3`, the empty cover, non-free rank) and checked against the sections it cites and the consumer that uses it; none is false and nothing on `main` is removed or renumbered, so there is no finding. Two small corrections remain from the previous review (a condition in §2.12 that every abelian scheme satisfies, and the missing locators of the new units), with two format notes on untouched text; none blocks, and nothing is left for a human to decide.

## C01 — In §2.12 the local constancy of `δ` is imposed as a condition, although every abelian scheme has it

An implementer reading the definition (line 1000), part `(b)` and the first API bullet (line 1002) would carry a field, and a preservation lemma under pullback, for a property that cannot fail. AbelianSchemesAndArithmeticModuli §A1.1 on `main` states that the relative dimension `g_A : S → ℕ` of an abelian scheme is locally constant, and §A0.1 defines the relative dimension as that function. So the condition excludes no family: what §2.12 adds to 2.1 is that `π` is surjective and that `d` is not fixed. Writing "whose relative dimension `δ`, locally constant by AbelianSchemesAndArithmeticModuli §A1.1, …" would say so; `(b)` and the bullet could then drop "the local constancy of `δ`".

## C02 — The four new units give no locator and do not say that they are derived here

Every other numbered unit of the README either cites a source or is marked as the roadmap's own derivation, so a reader cannot tell which parts of 2.12, 3.20, 7.10 and 8.15 extend a statement of LV20 and which are new. These locators were read in LV20 and fit:
- 2.12: Definition 5.1, p. 25 (the definition there fixes no relative dimension).
- 3.20: §6, the splitting (6.2) and the product decomposition of the period variety that follows it, p. 30.
- 7.10: own derivation, a variant of the four Lagrangians in the proof of Lemma 6.4, pp. 33–34.
- 8.15: §5, property (iii), p. 26, and §7.3, Lemma 7.4 and its proof, pp. 37–38, extended here from `K` to fields of characteristic zero.

## N01 — Untouched text: the heading of Layer LV.7 and the title of §7.9 are the title of LV20 §6

`README.md`, lines 1798 and 1908: "Rational points on the base of an abelian-by-finite family" is the title of Section 6 of LV20 (contents, p. 28). A title naming the mathematics (for example "Finiteness of rational points with few short Frobenius orbits") would be the roadmap's own; the layer id and its anchor stay. For a separate pull request.

## N02 — Untouched text: five targets have no `*Needs:*` line

`README.md`, §§0.22, 0.23, 9.10, 10.3 and 10.4 state no dependencies. For a separate pull request.

## Previous findings

- The previous review had no finding.
- Its C01 (§2.12, "is locally constant", line 1000): not repaired; the passage is unchanged. Raised again as C01.
- Its C02 (no locator in the four new units): not repaired; raised again as C02.
- Its C03 (the description's sentence on consumer lines): repaired. The description now reads "and, in some suppliers, lines naming the roadmaps that consume the new units", which is true of this folder (it gains none; its Downstream consumers section already names GaloisSectionsPadicPeriodMaps).
- Its N01 and N02 lie in untouched text and are written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.12 `(a)`: components are families of 2.1 | `Y′_d = ∅`; `π_d` not surjective | 2.1 asks only `π` finite étale and constant `d`; both hold for an open-closed piece | Holds | none |
| 2.12: `δ` locally constant | AbelianSchemesAndArithmeticModuli §A1.1 on `main` | "relative dimension `g_A : S → ℕ` is locally constant" for every abelian scheme | Redundant condition | C01 |
| 2.12 `(c)`: `E_y ≠ 0` | `Y ≠ ∅`, `Y′ = ∅` | without surjectivity `E_y = 0`; with it the fibre has a point | Holds | none |
| 2.12 `(d)`: model of `π` surjective | `𝒴` flat over `𝒪_S` | image open and closed, contains the generic fibre, which is dense; so image is `𝒴` | Holds | none |
| 2.12 `(e)`: ranks and orthogonality | `E × Y ⊔ A × Y`; `d = 0` component | ranks `2, 4` over the two factors; `⟨e_d x, e_{d′} y⟩ = e_d e_{d′}⟨x,y⟩ = 0`; `ℋ_0 = 0`, `ℰ_0 ≠ 0` | Holds | none |
| 3.20: `E`-stable Lagrangian for `ω_tr` is `ω`-isotropic | `a ∈ E` arbitrary | `tr(a·ω(x,y)) = ω_tr(ax,y) = 0` for all `a`, trace form nondegenerate, so `ω(x,y) = 0` | Holds | none |
| 3.20 `(c)`: dimension | `E = k×k`, `V = k²×k⁴`; `V = 0×k²`; `E = 0`; `V` free rank `2d` | `1+3 = 4` against `3·4/2 = 6`; `ℙ¹`, dim 1; `Spec k`; `[E:k]·d(d+1)/2` as in 3.9 | Holds | none |
| 3.20 Check: `(0,3)` subspace | `k² × k⁴` | dimension `3 = 6/2`, but `3 > 2` exceeds the isotropic bound in `k⁴` | Check true | none |
| 7.10: the four Lagrangians | `w` odd; `d = 2`, `D = diag(1,2)`, `P = span(1,i)` | `2⌈w/2⌉ > w` impossible; `(1,i)·(1,i) = 0`; `D(1,i) = (1,2i) ∉ P`, so `W ∩ F_4 = 0` | Holds | none |
| 7.10: characteristic two | `d = 2`, `D = diag(0,1)`, `i = 1` | `F_4 = span(e₁, e₂+f₂)`, `F_4 ∩ F_1 = span(e₁)`; `D(1,1) = (0,1) ∉ span(1,1)`; `e_i·e_i = 1 ≠ 0` | Holds | none |
| 7.10: boundary | `d = 0`; `d = 1` | no nonzero `W`, `I_r = ∅`; `W = F_j` for all `j`, small diagonal, dim `1 < r` | Holds | none |
| 7.10 against 7.4 | `d ≥ 1`, `r ≥ 5`, char 0 | isotropic `W` has `dim ≤ d < 2d`, so `0 ≠ W ≠ V` and `I_r ⊆ E_r` | Consistent | none |
| 8.15 `(ii)`: count | `q = 3`, `g = 2`; `q = 2` | surjections `F₄ → S₃`: `1296−1−45−80 = 1170`; trivial on `c`: `486−126 = 360`; `810/6 = 135 = 9·15`; `q = 2` excluded by 8.13 (`q ≥ 3`) | Holds | none |
| 8.15 `(i)`: transport | `F = K_v`, `y` transcendental; generic point | `F₀` of transcendence degree `≤ 1` embeds in `ℂ` over `K`; invariance of `π₁^et` is stated in InverseGaloisAndArithmeticFundamentalGroups §IG.1.3 | Holds | none |
| 8.15 `(i)`: condition on `c_y` | `φ` trivial on one generator | generators are conjugate up to unit powers, so trivial on all; `φ` then factors through `π₁^et(Y_F̄)` | Holds | none |
| Sample 0.1 (cited by 3.20) | LV20 proof of Lemma 2.1 | p. 9: `E ⊗_F F̄ ≃ F̄^Σ` and the idempotent splitting are used there (LV20 line 399) | Locator holds | none |
| Sample 2.1a (cited by 2.12) | LV20 (3.1) | p. 15, the connection `ℋ^q → ℋ^q ⊗ Ω¹` (LV20 line 719) | Locator holds | none |
| Sample 8.5 (cited by 8.15) | LV20 §7.3 | pp. 36–37: `S(y)`, the covering `e : Y′ → Y`, `f : Z → Y′ × Y` a `G`-torsor off the graph (LV20 lines 1680–1700) | Locator holds | none |
| Headline `finrank_semilinearCentralizer_le` | LV20 Lemma 2.1, p. 9; elaborated type | finite order `e`, fixed field `F`, bijective `φ`, bound `(dim_E V)²`: all in the signature, `FiniteDimensional E V` kept | Agrees | none |

- Source locators read in LV20: 9 (Lemma 2.1 p. 9; Lemma 2.11 p. 14; (3.1) p. 15; Definition 5.1 p. 25; property (iii) p. 26; (6.2) p. 30; Lemma 6.4 p. 33; §7.3 pp. 36–37; Lemma 7.4 pp. 37–38).
- Supplier sections opened on `main`: AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5; InverseGaloisAndArithmeticFundamentalGroups §IG.1.3 with its invariance under algebraically closed base extension in characteristic zero. Every supplier a new unit names is already a supplier of its layer on `main`; none is added.
- Downstream use: GaloisSectionsPadicPeriodMaps at this head cites §2.12 (locally constant relative dimension, 11 places) and §3.20 (the componentwise period variety) where `main` declared a gap; the clauses it uses (rank `2d(y′)` over the coefficient factor, Lagrangian `H⁰_dR`-submodules of `H¹_dR`) are 2.12 `(c)`, `(e)` and 3.20 `(a)`, `(b)`.
- Record: against `7d85c93` no layer, item or id is removed or retitled; four units are added at the ends of Layers LV.2, LV.3, LV.7, LV.8 under ids unused on `main`. `Suggested.lean` is unchanged, so the one-tactic probe was not rerun.
- Dependency check: `depcheck: 48 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/MordellLawrenceVenkatesh/Suggested.lean`: the single warning `declaration uses sorry` (59:8). Both elaborated signatures keep their binders. The automatic checks all passed.
- Changes outside the folder: all lie in folders that are the pull request's own. The other open pull request touching this roadmap (the pin bump) conflicts with this one only in another roadmap's README.

Overlap check: read GaloisSectionsPadicPeriodMaps, MappingClassGroupsAndCanonicalRepresentations, MordellLawrenceVenkateshPartII; the four new objects are owned here, GaloisSectionsPadicPeriodMaps consumes them by section, and neither of the other two states them.

Source independence: changed passages only; 8 passages (statement and route of each new unit) compared with 1 source, LV20, at Definition 5.1, §6 p. 30, the proof of Lemma 6.4 and §7.3; none shared beyond formulas and standard names (7.10's argument by a `D`-stable isotropic `P` is not the source's). Largest share LV20, about 110 of 147 locators; no layer added, removed or reordered, so contents not compared again.

Research link: Layers LV.2–LV.4 and LV.7 are the period-map method and Proposition 5.3 of Lawrence–Venkatesh (2020), LV.8–LV.10 their full-monodromy Theorem 8.1 for the Kodaira–Parshin family, giving Mordell's conjecture; the new units supply the generality GaloisSectionsPadicPeriodMaps uses. Rests on the README summary, its Downstream consumers and LV20 §§5–8.

## Not verifiable

- Stacks tags `0FMM` and `0FMN` in the sampled 2.1a were not opened; that locator is in untouched text.
- The sampled targets 0.16, 0.17, 1.3, 1.12, 1.16, 2.8, 2.9, 3.5, 7.6, 8.9, 9.3, 9.5 lie in untouched text that no new unit cites or alters; they were not reopened in this review of the change.
- The description's counts over the whole pull request (49 gaps, 17 suppliers, 27 consumers) were not recomputed; only what concerns this folder was checked.

## Source issues

- none

## For the human reviewers

- none
