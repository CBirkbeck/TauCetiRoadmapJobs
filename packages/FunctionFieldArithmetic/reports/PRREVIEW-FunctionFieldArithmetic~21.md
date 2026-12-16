# Review of FunctionFieldArithmetic (pull request #6292 at 3f8e358)

**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `ba34a12`, with the title and description read against this head. The three small corrections of the previous review are repaired and the repairs are correct: §1.3 now scopes Definition 3.3.2 of Brownawell–Chang–Papanikolas–Wei to geometric CM fields and cites their Definition A.2.1 for the general case, the pinned name `TauCeti.Divisor.finite_setOf_nonneg_degree_le` replaces the undeclared one on all four lines, and the description states what §§4.11, 6.10 and 1.3 take. The new comparison paragraph of §6.11 describes AutomorphicSpectralTheoryPartII §2.16 accurately. No finding and no small correction; two format notes are carried over, neither blocking, and nothing is left for a human to decide.

## N01 — `J_F` still names two different objects

Embeddings `Hom_{k(x)}(F, Ω)` in §1.3 (and, in its parenthetical, the embeddings into `ℂ_∞`), the idele group in §§4.11 and 5.7a. Would rename one, for instance `Emb(F)` in §1.3.

## N02 — Two *Needs* lines omit sections that only their Checks use

§5.7a's third Check uses §5.5 (line 2149), while its *Needs* (line 2136) lists §§4.11 and 5.1; §6.10's Checks use §0.2 and AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, absent from its *Needs* (line 2822). Would list them, marked as used by the Checks only.

## Previous findings

The previous report (at `ba34a12`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: the description's paragraph on this roadmap now names `TauCeti.ClassFieldTheory.characterConductorExp`, `TauCeti.Place.instIsNonarchimedeanLocalFieldCompletion`, AdelicAlgebraicGroups §2.3 and the Brownawell–Chang–Papanikolas–Wei References entry.
- C02 — repaired: "§3.3, Definition 3.3.2, p. 21, for geometric CM fields over `𝔽_q(t)`, those with constant field `𝔽_q` (the general case is their Appendix A, Definition A.2.1, pp. 55–56)"; the References entry gains the same locator.
- C03 — repaired: §5.1 (lines 1800 and 1832), §5.7's *Needs* (line 2272) and the *From Tau Ceti* contract (line 3911) name `TauCeti.Divisor.finite_setOf_nonneg_degree_le`; the old name occurs nowhere in the folder, and the description says so.
- N01 — not repaired: `J_F` is both the embeddings and the ideles. Written again as N01.
- N02 — not repaired: the *Needs* lines of §§5.7a and 6.10 are unchanged in this respect. Written again as N02.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.3 generalized CM types against the source, scope of the two definitions | `K = 𝔽_{q²}(t)` (constant field `𝔽_{q²}`); `K = 𝔽_q(t)` | source: CM by Remark 3.1.2 (2), not geometric, so Definition A.2.1 applies: `K⁺ = 𝔽_q(t)`, `#J_K = 2`, two CM types; README: `[K : k(x)] = 2`, one `σ` above the one `ν`: two | agrees | none |
| 1.3 Definition A.2.1 = Definition 3.3.2 without "geometric" | weight `d`, fibre sums | A.2.1: nonzero effective element of `I⁰_K`, equal fibre sums over `J_{K⁺}`, CM type = weight 1; README: `Φ ≥ 0`, fibre sum `d ≥ 1`, weight one | same object | none |
| 5.1 finiteness of `effectiveDivisorCount n` by the pinned lemma | `F = 𝔽_q(t)`, `n = 1` | library set `{D | 0 ≤ D ∧ deg D ≤ 1}`: `0` and the `q + 1` rational places, `q + 2` elements; README's set (degree exactly 1) is its subset of `q + 1` | holds; needs `[Finite k]`, a standing convention | none |
| 6.11 comparison with AutomorphicSpectralTheoryPartII §2.16 | `P = Q`; `GL₂`, `B ⊂ G` | §2.16: `CT: T₀([G]_Q) → T₀([G]_P)` and `T_N([G]_Q) → T_N([G]_P)`, identity at `P = Q`; README: from `M_Q(F)N_Q(𝔸)∖G(𝔸)` to `M_P(F)N_P(𝔸)∖G(𝔸)`; no composition law or relative cuspidality in §2.16 | description true | none |

The rows of the previous review for untouched statements stand as in that review, of `ba34a12`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.11 | AutomorphicSpectralTheoryPartII §2.16 | yes, on main | yes | a comparison, not a supply: `CT_P^Q` for `P ⊂ Q` over a number field, continuous on `T₀` and `T_N`, extending AutomorphicFormsOnReductiveGroups §§4.1–4.2; no transitivity and no relative cuspidality stated there |
| 6.11 | AutomorphicFormsOnReductiveGroups §§4.1–4.2 | yes, on main | yes | §4.1 has `constantTerm_constantTerm` on `[G]` and the kernel predicate `IsCuspidalFor(CT,v)` for a family of linear constant-term maps |
| 5.1 | AlgebraicCurves Layers 5, 8 and 12 | yes | yes | unchanged citation on the changed *Needs* line |
| 1.3 | AlgebraicCurves §§5.7, 6.1 and 6.3 | yes, on main | yes | unchanged citation of the changed section: §5.7 has local components and completions, §6.1 the places above a place with `e` and `f`, §6.3 the identity `Σ e·f = [F′ : F]` with no perfectness hypothesis |
| 6.11 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes, on main | yes | unchanged citation of the changed section: Curve additive analysis builds compact rational unipotent quotients from successive additive root coordinates and proves integration in stages, over `𝔽_q(X)` |
| 6.11 | ReductiveGroups §7.3 | yes, on main | yes | unchanged citation of the changed section: parabolic `k`-subgroups of a connected smooth affine reductive group over a field, and Levi decompositions |

- Source locators checked against the text, 4: bcpw lines 857–859 (§3.2, geometric from there on, general case left to Appendix A), line 905 (Definition 3.3.2, printed p. 21, a geometric CM field), line 2572 (Appendix A opens on printed p. 54), lines 2625–2645 (Definition A.2.1, printed pp. 55–56). None of the seeded sample's other targets lies in changed text; of the sample, §1.3 is checked here.
- Library declarations opened at the pin, 1: `TauCeti.Divisor.finite_setOf_nonneg_degree_le` (`TauCeti/FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean`), `{D | 0 ≤ D ∧ degree D ≤ n}.Finite` for a function field over a finite `k`; `finite_setOf_isEffective_degree_le` is declared nowhere at the pin.
- Cross-roadmap citations resolved: the 6 above; AutomorphicSpectralTheoryPartII and AutomorphicFormsOnReductiveGroups are on main and this pull request changes neither. The paragraph adds no *Needs* item and no supplier.
- Title and description: the paragraph on this roadmap is true at this head, including the sentence on the renamed finiteness lemma; the table row names the five sections the change adds. The comparison paragraph of §6.11 adds no supplier, section or declaration, so the description owes it nothing.
- Record kept: the diff changes no heading, layer or id; `Suggested.lean` is unchanged.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 38 roadmaps, 161 edges, 0 problem(s)`. The files changed since `ba34a12` outside this folder lie in the pull request's own folders AbelianSchemesAndArithmeticModuli, ModularCurvesPartII and ShimuraCompactifications.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FunctionFieldArithmetic/Suggested.lean` exits 0 with 16 `declaration uses sorry` warnings and nothing else.

Overlap check: read AlgebraicCurves, AutomorphicLFunctionsAndLocalFactors, GlobalFields; nothing shared (as in the previous review; the change adds no object). The two other open pull requests changing this folder merge cleanly with this head.

Source independence: changed passages only; 3 passages compared with 1 source and 1 roadmap (the rewritten parenthetical of §1.3 and the References entry against Brownawell–Chang–Papanikolas–Wei §§3.2–3.3 and Appendix A; the new paragraph of §6.11 against AutomorphicSpectralTheoryPartII §2.16), none shared beyond forced formulas; largest share of the README's locators Feng–Yun–Zhang, unchanged by this diff; arrangement not compared (no layer added, removed or reordered).

Research link: the overview's targets include Harder's finiteness theorem for cusp forms (Layer 6) and Feng–Yun–Zhang's 2021 formula for the nonsingular Fourier coefficients of unitary Siegel–Eisenstein series (Layer 7, their Theorem 2.8). §§4.11 and 5.7a supply that formula's quadratic character and `L_n(s)`; §§6.10–6.11 the quotients Harder's theorem is stated on. Rests on the README overview and FYZ §2.6.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
