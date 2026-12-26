# Review of RepresentationTheoryOfGroupsAndAlgebrasDictionary (pull request #8817 at 400e0d2)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the six lines changed since `0202fd5`: the two changed passages (the locator of the `SL₂` Check of §2.3 and the parenthesis of §6.2) agree with their sources, and the four small corrections of the earlier review are all repaired, with no new problem introduced. The title and description agree with this head. There are no small corrections and no format notes; one question for the author (the end goal) is carried over, and nothing is left for the human reviewers.

## Questions for the author

- What end goal does the dictionary serve, and through which roadmaps? The Summary presents it as the vocabulary of ten papers, the Downstream consumers name kinds of roadmaps but no roadmap, and the filed text (board issue 41466, "Why it matters for the library") names papers and no roadmap that states their theorems. I therefore could not tell which headline result, if any, the first two sentences of the Summary and the description's "Why Tau Ceti wants it" should name.

## Previous findings

The earlier review raised no finding (R); its four small corrections are accounted for here.

- C01 — repaired: the third Check of §2.3 now cites "(Gec17, Example 2.11)", which lists `ρ′₀, ρ″₀` with degree `(q + 1)/2` and `R_{T₀[1]}(θ_{(q−1)/2}) = ρ′₀ + ρ″₀`.
- C02 — repaired: the supplier's Downstream consumers now say that §§5.1, 5.3, 5.4, 5.6 and 5.7 of this roadmap use §0.2, and its References carry a Derksen–Weyman–Zelevinsky entry with the locators §0.2 cites.
- C03 — repaired: the description now reads "outside the roadmap folder the diff is the supplier addition to RepresentationTheory/QuiverRepresentations (one file, its README) and nothing else".
- C04 — repaired: §6.2 now reads "FR25, §2.2.1 for `D(Y)` with `Y` a prestack locally almost of finite type, and §2.2.3 for `Shv(Y)` and `Shv(Y)_constr` with `Y` an algebraic stack; the same limit is taken here for every prestack".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §2.3 third Check (changed locator) | `SL₂(q)`, `q` odd, `s` the image of `diag(1, −1)`; `q = 3`, `q = 5` | `(q²−1)/(2(q−1)) = (q+1)/2`: `2`, `3`; Gec17 Example 2.11: `ρ′₀, ρ″₀` of degree `(q+1)/2`, sum `q+1 = [G^F:T^F]_{p′}`; `q = 3`: degrees `1,3,2,2,2,1,1`, squares sum to `24 = |SL₂(3)|` | Check and locator agree (Gec17 lines 225–258) | none |
| §6.2 first sentence (changed parenthesis) | `Y` affine of finite type; `Y` an algebraic stack; `Y` a prestack locally almost of finite type | index category has a terminal object, limit `Shv(S)`; FR25 §2.2.3 takes `lim_{S→Y}` along `!`-pullback for algebraic stacks; FR25 §2.2.1 names `D(Y)` for such prestacks | the parenthesis now claims exactly what each section holds (FR25 lines 572–590) | none |
| QuiverRepresentations §0.2 (supplier unit, cited by §§5.1, 5.3, 5.4, 5.6, 5.7; reworded since `0202fd5`) | one loop; two loops; coefficient-`n` product | `k[[x]]` sits in `PowerSeries k[x]` as series with coefficient `n` in `k·xⁿ`; `(fg)_n = Σ_{i+j=n} f_i g_j` of degree `n`; neighbourhoods `{f_d = 0, d < n} = 𝔪ⁿ` | closed subalgebra of a complete Hausdorff ring, subspace topology `𝔪`-adic; matches `TauCeti.gradedCompletion` (a `Subalgebra R (PowerSeries A)`) and what Layer 5 assumes of it | none |

The rows for the untouched statements stand as in the previous review, of `0202fd5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes, main | yes: degrees and signs of `R_T^G` | Needs line unchanged |
| 6.2 | QuasicoherentSheavesOnPrestacks §2.1 | yes, open head | yes: prestacks | unchanged |
| 6.2 | QuasicoherentSheavesOnPrestacks Layer 7 | yes, open head | yes: quotients | unchanged |
| 6.2 | SchemeAndStackFoundations §§1.19, 1.21 | yes, main | yes | unchanged |
| 6.2 | EnhancedDerivedSheaves E3.1 | yes, main | yes | unchanged |
| 6.2 | EnhancedDerivedSheaves E5:presentability.2 | yes, main | yes | unchanged |
| 6.2 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes, main | yes | unchanged |
| 5.1, 5.3, 5.4, 5.6, 5.7 | RepresentationTheory/QuiverRepresentations §0.2 | yes, this pull request | yes: completeness, density, `𝔪ⁿ ∩ kQ`, continuity and linear parts are all still stated | supplier text reworded |

- Source locators read at the text: 3 (Gec17 Example 2.11; FR25 §§2.2.1 and 2.2.3). The seeded sample does not fall in the changed passages.
- Library declarations opened at the pins: `TauCeti.gradedCompletion` and `toGradedCompletion` (`RingTheory/GradedAlgebra/Completion.lean`), `TauCeti.PathAlgebra.grade` (`RepresentationTheory/Quiver/PathAlgebra/Grading.lean`), `pathSpan` (`RepresentationTheory/Quiver/Radical.lean`), Mathlib `PowerSeries.WithPiTopology` with `instT2Space`, `instIsTopologicalRing`, `instCompleteSpace` (`RingTheory/PowerSeries/PiTopology.lean`).
- Automatic checks: all passed. Dependency check: `depcheck: 158 roadmaps, 826 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line; DonaldsonThomasTheoryDictionary and QuasicoherentSheavesOnPrestacks read at their open heads). No supplier gap. No unit of the folder changes fingerprint.
- Elaboration: `lake env lean` of `Suggested.lean` gives four `declaration uses sorry` warnings and nothing else; the file is unchanged since `0202fd5`.
- Outside the folder the pull request changes only `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/README.md` (47 lines added, none removed: §0.2 at the end of Layer 0, one sentence in Downstream consumers, one References entry).
- Title and description against the head: the folder is new (README, `Suggested.lean`, `metadata.toml`); three headline theorems as the Summary states them; the supplier addition and its two list lines as described; the two open suppliers named; the Lean imports only `TauCeti.*` modules. No sentence contradicted. The README names no end goal, so nothing is asked of the summary block.
- Filed text: one paragraph of two changed passages compared (filed Layers 2 and 6); departures: none.
- Metadata: `topic = "math.RT"`, `core = true`, unchanged.

Overlap check: read DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups, ModularCharactersAndBlocksPartII (as in the previous review; the change adds no object); nothing newly shared, owners as recorded there. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages compared with 2 sources (Gec17, FR25), none shared beyond the forced formula; arrangement not compared again (no layer added, removed or reordered).

Research link: Layer 3 states the conditions Cabanes–Späth (2026) verify for McKay and Ruhstorfer (2025) for Alperin–McKay at `ℓ = 2`; Layers 1–2 the vocabulary of Brunat–Dudas–Taylor (2020); Layer 5 that of Casals–Gao (2024) and Brown–Wemyss (2025); Layers 6–7 that of Færgeman–Raskin (2025). Rests on the README and those texts as read.

Scope: mainstream mathematics — Lusztig, CRM Monograph Series 18, AMS 2003 (its own front matter); Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008) (as cited in BW25's bibliography); Brown–Wemyss, Forum Math. Pi 13 (2025) (DOI 10.1017/fmp.2025.2). §5.7's loop case generalizes these two. No cited source is the author's.

## Not verifiable

- DM20, GM20, Car85 and Lus84: no legal copy, settled as uncertified; none is cited in a changed passage.

## Source issues

- **Misprint** in Gec17 at the Example in §3.3, p. 9: the source gives `D = ½(q − 1)` for `ρ′₀, ρ″₀` and `½(q + 1)` for `π′₀, π″₀`; it should be the reverse, as in its Example 2.11, where `ρ′₀, ρ″₀` have degree `(q + 1)/2`; affects nothing.

## For the human reviewers

- none
