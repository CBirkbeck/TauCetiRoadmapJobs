# Review of FunctionFieldArithmetic (pull request #6292 at ba34a12)

**Verdict:** accepted

**Summary.** An incremental re-review of the 67 lines changed since `996d153`, with the title and description read against this head. The repairs are correct: the new locators (Brownawell–Chang–Papanikolas–Wei for §1.3, Feng–Yun–Zhang for §§4.11 and 5.7a, Morris for §6.11) say what the text attributes to them, §6.10's shortened unimodularity argument follows from AdelicAlgebraicGroups §2.3 as cited, and the pinned declarations named for the conductor exponent exist and are that object. No finding; three small corrections (one in the description, one on a hypothesis of a cited definition, one carried over in untouched text) and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — The description does not mention what §§4.11 and 6.10 now take from Tau Ceti and AdelicAlgebraicGroups

The description's FunctionFieldArithmetic paragraph lists the three Tau Ceti declarations §6.10 uses and the new supplier ReductiveGroups, but the head now also (a) names `TauCeti.ClassFieldTheory.characterConductorExp` and `TauCeti.Place.instIsNonarchimedeanLocalFieldCompletion` in §4.11 and the *From Tau Ceti* contract, (b) has §6.10 take the unimodularity of `U_P(𝔸)` from AdelicAlgebraicGroups §2.3, a section of that supplier the roadmap did not use before, and (c) adds Brownawell–Chang–Papanikolas–Wei to the References as the source of §1.3's definitions. Nothing in the paragraph is contradicted; a reader of the list of declarations would take it as complete.

Would append to that paragraph: "§4.11 reads the conductor exponent of a complex Hecke character as Tau Ceti's `TauCeti.ClassFieldTheory.characterConductorExp`; §6.10 takes the unimodularity of `U_P(𝔸)` from AdelicAlgebraicGroups §2.3; §1.3 cites Brownawell–Chang–Papanikolas–Wei (arXiv:2203.09131v2), a new References entry."

## C02 — The source's Definition 3.3.2 is stated for geometric CM fields, which the new parenthetical in §1.3 does not say

The parenthetical added in §1.3 (lines 408–411) attributes the generalized CM types to "§3.3, Definition 3.3.2, p. 21, over `𝔽_q(t)`". In the source, §3.2 (p. 20) assumes from there on that `K/𝔽_q(t)` is geometric, Definition 3.3.2 begins with a geometric CM field, and the non-geometric case is its Appendix A. §1.3's own definition makes no such assumption (and needs none), so a reader comparing the two would find the source narrower than the citation suggests. Would write "for geometric CM fields over `𝔽_q(t)` (the general case is their Appendix A)". The locators themselves are right: §3.1 opens on p. 18, Definition 3.1.1 and Remark 3.1.2 (1) are on p. 19, Definition 3.3.2 on p. 21, and Remark 3.1.2 (1) does count `𝔽_q(t)` and every totally real field as CM.

## C03 — Untouched text: README §5.1 names a Tau Ceti lemma that does not exist at the pin

Carried over. §5.1 (lines 1798 and 1830), §5.7's *Needs* (line 2270) and the *From Tau Ceti* contract (line 3904) cite `TauCeti.Divisor.finite_setOf_isEffective_degree_le`. The pinned Tau Ceti has no such declaration; the lemma is `TauCeti.Divisor.finite_setOf_nonneg_degree_le` (`TauCeti/FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean`). This pull request does not touch those lines; the rename can go in a separate pull request.

## N01 — `J_F` still names two different objects

Embeddings `Hom_{k(x)}(F, Ω)` in §1.3, the idele group in §§4.11 and 5.7a; the new parenthetical in §1.3 adds a third reading ("`J_F` read as the embeddings into `ℂ_∞`"). Would rename one, for instance `Emb(F)` in §1.3.

## N02 — Two *Needs* lines omit sections that only their Checks use

§5.7a's third Check uses §5.5 (line 2148); §6.10's Checks use §0.2 and AutomorphicLFunctionsAndLocalFactors §AL.0.6.1. Would list them, marked as used by the Checks only.

## Previous findings

The previous report (at `996d153`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: §1.3 cites Brownawell–Chang–Papanikolas–Wei, Definitions 3.1.1 and 3.3.2 and Remark 3.1.2 (1); §4.11 Feng–Yun–Zhang §2.1, p. 8; §5.7a their §2.6, p. 13; §6.11 Morris I §3.7, Lemma (i), p. 101. The question on totally real fields is answered by Remark 3.1.2 (1). See C02 for one hypothesis.
- C02 — repaired: "so `U_P(𝔸)` is unimodular and `U_P(K)` has a Borel fundamental domain `D` of finite positive measure (AdelicAlgebraicGroups §2.3, *finite-covolume-unimodular* …)"; the *Needs* line, Layer 6's Dependencies and the contract name §2.3.
- C03 — repaired: "for `R = ℂ` it is Tau Ceti's `TauCeti.ClassFieldTheory.characterConductorExp` applied to `χ_v`", with the *Needs* entry and a paragraph under *From Tau Ceti*.
- C04 — repaired: the description now says "§§6.10 and 6.11 make ReductiveGroups (§§3.3 and 7.3) a new supplier of this roadmap, with a new contract", with the three declarations. C01 above is about this round's additions.
- C05 — not repaired: `TauCeti.Divisor.finite_setOf_isEffective_degree_le` still stands on four untouched lines. Written again as C03.
- N01 — not repaired: `J_F` is both the embeddings and the ideles. Written again as N01.
- N02 — not repaired: the *Needs* lines of §§5.7a and 6.10 are unchanged in this respect. Written again as N02.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.3 definitions against the cited source | `F = 𝔽_q(t)`; totally real `F`; weight `d` | source: both CM by Remark 3.1.2 (1); nonzero effective divisor with equal fibre sums = README's `Φ ≥ 0`, fibre sum `d ≥ 1`; `k(x)`: unique type, value `d` | agrees; source assumes geometric | C02 |
| 4.11 `c_v(χ)` for `R = ℂ` | unramified `χ_v`; `χ_v` trivial on `U^1` only | `sInf {n | U(K,n) ≤ ker χ}` = 0 (`characterConductorExp_eq_zero_iff`, `U(K,0)` the units); = 1; README's least `j`: 0; 1 | same object | none |
| 4.11 Hecke characters of étale `F′`, restriction to `C_F` | `F′ = F × F`; `F′` a field | FYZ §2.1: `χ` on `𝔸_{F′}ˣ/F′ˣ` with `χ|𝔸_Fˣ = η^n`; split: `χ₁χ₂` on `C_F`, `η = 1` | agrees | none |
| 5.7a Dirichlet series, display now inline | `g = 1` | `Σ_{f monic} T^{deg f} = Σ q^n T^n = 1/(1 − qT)`; formula unchanged by the reflow | holds | none |
| 5.7a `L_n(s)` against FYZ §2.6 | `n = 1, 2` | `L(1+2s, η)`; `L(1+2s, η)·ζ_F(2+2s)`; README: `L_∅(η, q^{−1−2s})`, times `L_∅(1, q^{−2−2s})` | agrees | none |
| 6.10 `U_P(𝔸)` unimodular, conjugation by `γ ∈ P(K)` has modulus 1 | `GL₂`, `B`, `U = 𝔾_a`, `γ = diag(a, b)` | `K∖𝔸` compact, §2.3 gives `Δ = 1` and `0 < μ(D) < ∞`; `λ·γDγ⁻¹ = γ(γ⁻¹λγ)Dγ⁻¹`; `μ(γDγ⁻¹) = |a/b| μ(D)`, and `|a/b| = 1` by the product formula | holds both ways | none |
| 6.11 relativeParabolic_basic against Morris I §3.7 | `GL₃`, `P = (2,1)`, `Q = B` | image of `B` in `GL₂ × GL₁` is its Borel, radical the image of `U_B`; Lemma (i) the same | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `996d153`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.10 | AdelicAlgebraicGroups §2.3 (*finite-covolume-unimodular*) | yes, on main | yes | second countable locally compact Hausdorff `T`, discrete `Λ`, compact `Λ∖T`: `Δ_T = 1`, Borel `D` with `0 < μ(D) < ∞`; not a number-field statement |
| 6.10 | AdelicAlgebraicGroups §1.5 | yes | yes | unchanged; modular character trivial on compact subgroups |
| 6.10 | AnalyticNumberTheoryPartII §5.3k | yes | yes | unchanged citation, rewrapped line |
| 4.11 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | unchanged citation in the changed paragraph |

- Source locators checked against the text, 5: bcpw line 795 (§3.1, printed p. 18), lines 802–807 (Definition 3.1.1, Remark 3.1.2 (1), p. 19), lines 857–859 (§3.2, geometric from there on), lines 905–922 (Definition 3.3.2, p. 21); fyz lines 371–372 (§2.1, p. 8) and 628–633 (§2.6, p. 13). Morris I §3.7 Lemma (i) stands from the previous review. Of the seeded sample, 6.2, 6.3, 6.5, 6.9 and the Layer 0, 3, 4, 5 and 7 targets lie in untouched text.
- Library declarations opened at the pin, 4: `TauCeti.ClassFieldTheory.characterConductorExp` and `characterConductorExp_eq_zero_iff` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Conductor/Basic.lean`), `TauCeti.Place.instIsNonarchimedeanLocalFieldCompletion` (`TauCeti/FieldTheory/FunctionField/Place/Completion/LocalField.lean`, needs a finite residue field, which the Conventions give), `TauCeti.Divisor.finite_setOf_nonneg_degree_le`.
- Cross-roadmap citations resolved: the 4 above; AdelicAlgebraicGroups is on main and this pull request does not change it.
- Title and description: 62 sections in 17 rows of the table (38 in twelve roadmaps, 24 in eight) recounted from the table; the FunctionFieldArithmetic row names the five headings the change adds; the paragraph on this roadmap is true at this head (C01 for what it leaves out).
- Record kept: the diff changes no heading, layer or id; `Suggested.lean` is unchanged.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 37 roadmaps, 157 edges, 0 problem(s)`. No file outside the pull request's own folders changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FunctionFieldArithmetic/Suggested.lean` exits 0 with 16 `declaration uses sorry` warnings and nothing else.

Overlap check: read AlgebraicCurves, AutomorphicLFunctionsAndLocalFactors, GlobalFields; nothing shared (as in the previous review; the change adds no object). The one other open pull request changing this folder is a metadata change whose head merges cleanly with this one.

Source independence: changed passages only; 5 passages compared with 3 sources (the three added parentheticals and the References entry against Brownawell–Chang–Papanikolas–Wei §§3.1–3.3 and Feng–Yun–Zhang §§2.1, 2.6; §1.3's definition of a CM field against Definition 3.1.1; §6.10's shortened bullet against AdelicAlgebraicGroups §2.3, a roadmap), none shared beyond forced formulas; largest share of the README's locators Feng–Yun–Zhang, unchanged in rank by this diff; arrangement not compared (no layer added, removed or reordered).

Research link: the overview's targets include Harder's finiteness theorem for cusp forms (Layer 6) and Feng–Yun–Zhang's 2021 formula for the nonsingular Fourier coefficients of unitary Siegel–Eisenstein series (Layer 7, their Theorem 2.8). §§4.11 and 5.7a supply that formula's quadratic character and `L_n(s)`; §§6.10–6.11 the quotients Harder's theorem is stated on. Rests on the README overview and FYZ §2.6.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
