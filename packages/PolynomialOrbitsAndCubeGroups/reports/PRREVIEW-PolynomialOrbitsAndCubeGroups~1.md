# Review of PolynomialOrbitsAndCubeGroups (pull request #3271 at edbd873)

**Verdict:** needs changes

**Summary.** Changes are needed, for two false sentences: the Mal'cev basis that 4.1 gives for the cube nilmanifold and the Leibman square is not adapted to their filtrations, and step 2 of the route of 5.2 says a quotient nilmanifold has the same horizontal characters as `G`, which fails for filtrations other than the lower central one. Every headline statement (Leibman's theorem, the single-scale theorem, cube equidistribution, polynomial recurrence) was recomputed on degenerate cases and stands. There are three small corrections and one format note, none blocking, one question on whether the orbit-closure theorem can be stated in Lean, and one provenance point for the human reviewers.

## R01 (P2) — The basis that 4.1 obtains by concatenating over the faces is not a Mal'cev basis adapted to `HK^ι(G_•)_•`, nor to the filtration of the Leibman square

An implementer who builds the basis as 4.1 describes it cannot prove that it is adapted, and NilsequenceEquidistribution takes the Leibman square "with its filtration, lattice and Mal'cev basis" from 0.4 and 4.1. The third bullet of 4.1 (README line 419) concatenates, face by face in the order of 0.2, a basis of `G` restricted to `G_{|D|}`, and calls the result adapted in the sense of NilmanifoldsAndNilsequences. Its 2.3 requires each level to be spanned by the last vectors of the basis (and its 2.4 requires monotone weights).

Take `G = ℝ²`, `Γ = ℤ²`, `G_1 = ℝ²`, `G_2 = 0 × ℝ`, `G_3 = 0`, basis `e_1, e_2` of weights `1, 2`, and `ι = Unit`. The concatenated list is `face ∅ e_1, face ∅ e_2, face {*} e_1, face {*} e_2`, of weights `1, 2, 1, 2`. Level 2 of the cube filtration is spanned by the second and fourth vectors, whereas the last two vectors include `face {*} e_1 = (0, e_1)`, whose entries are not in `G_2`. For the Leibman square of the same group the list is `face ∅ e_1, face ∅ e_2, face {*} e_2`, and `G^□_2 = Δ(G_2)` is spanned by the second vector, not the last.

The smallest change: list the same vectors by increasing weight (the weight of `face D X_l` in `HK^ι(G_•)_•` is `ω_l`; in `G^□_•` a vector of the face `{*}` has weight `ω_l − 1`), ties in the order of 0.2. Tails of that list are ideals, since `⁅face D X, face D' Y⁆ = face (D ∪ D') ⁅X, Y⁆` has strictly larger weight, and the lattice is still the set of integer points: reduce modulo each level in turn, where the quotient `HK_k / HK_{k+1}` is abelian and 0.2 gives integer face coordinates.

## R02 (P2) — Step 2 of the route of 5.2 says the quotient by `G_s` has "the same horizontal characters", which is false for a general full rational filtration

The induction of 5.2 is stated for every full rational filtration, and a reader who follows step 2 literally will look for a bijection of characters that does not exist. The sentence (README line 494) reads: the frequency-`0` component "descends to `(G/G_s) ⧸ (ΓG_s/G_s)`, of degree `s − 1` with the same horizontal characters".

For `G = ℝ`, `Γ = ℤ`, `G_1 = G_2 = ℝ`, `G_3 = 0` (so `s = 2`), `G/G_s` is a point and has only the trivial character, while `G` has the characters `x ↦ kx`. The two sets agree only when `G_s ≤ ⁅G, G⁆`, as for the lower central filtration. The induction needs less: the horizontal characters of `G/G_s` are those of `G` that vanish on `G_s`, with the same phase along `g`. Saying that instead makes the step true.

## C01 — 6.2 cites Lemma 2.9 of the arithmetic regularity paper as Green–Tao's factorisation lemma; that lemma is the single dichotomy step

In the route of 6.2 (README line 610), Lemma 2.9 ("Initial factorisation") is the alternative between irrationality and one reduction of the total dimension (GT-AR line 828). The factorisation into a smooth, an irrational and a periodic factor, which is the quantitative form of the theorem of 6.2, is Lemma 2.10 ("Complete factorisation", GT-AR line 892). Cite Lemmas 2.9–2.10, or 2.10 alone.

## C02 — The Mathlib lemma named in 1.1 for the continuity of `F_k` assumes a first-countable parameter space, which Layer 1 does not

`continuous_parametric_integral_of_continuous` (`Mathlib/MeasureTheory/Integral/Bochner/Set.lean` at the pin) carries `[FirstCountableTopology X] [LocallyCompactSpace X]` on the space of parameters. Layer 1 and `continuous_weightComponent` take `X` to be any compact Hausdorff space, so the lemma does not apply as cited, for instance on an uncountable product of circles. The statement is true (the map `t ↦ F(t +ᵥ ·)` is continuous into `C(X, ℂ)` by compactness, and the integral is continuous for the sup norm). The *Needs* line of 1.1 would say so, or name the lemma for the first-countable case only.

## C03 — Three entries of the supplier contracts point at sections that do not hold the item

The *Needs* line of 2.3 and the contract entry for NilmanifoldsAndNilsequences 4.1–4.4 attribute commensurability to that roadmap's 4.3, which states the description of rational elements and their products but not that `Γ ∩ σΓσ⁻¹` has finite index; 2.3 states and proves that itself, so only the attribution is off. `TotallyAsympEquidistributed` is defined in ProbabilisticAndMetricNumberTheory §2.2, not §2.1. The contract lists NilmanifoldsAndNilsequences 5.3 (`exists_verticalFrequency_decomposition`), which no layer uses: Layer 1 replaces it, as the scope section says.

## N01 — Bergelson (1987) in 7.2 and Bergelson–Leibman (1996) in 7.3 are cited without a locator

A theorem or section number for each would let a reader find the PET induction and the commutative polynomial van der Waerden theorem.

## Questions for the author

- The module docstring says the orbit-closure theorem (6.4) is not stated because the Haar measure of a sub-nilmanifold is missing as a carrier. `existsUnique_hkCube_invariant` avoids the same obstacle by quantifying over an invariant probability. Would the same device state 6.4: there exist `d > 0`, a closed connected subgroup `H` with `H ⧸ Γ.subgroupOf H` compact, elements `σ_r` with a power in `Γ`, and `c`, such that for each `r < d` some probability `μ_r` on `G ⧸ Γ`, invariant under `c H c⁻¹` and of mass `1` on `c H σ_r Γ`, is the limit of the empirical measures of `n ↦ g(dn + r)Γ`? By 2.3 that `μ_r` is the Haar measure of the sub-nilmanifold. I could not elaborate a scratch statement: the build tree of the pinned libraries was no longer available when I reached this step.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.2 face coordinates, `HK_k = HK ∩ G_k^{cube}` | `ι = Unit`, non-full `G_0 ⊋ G_1`, `k = 1`; constant filtration; abelian degree 1, `Fin 2` | `HK_1 = G_1 × G_1` both sides; recursion gives all arrays; `(x, x+a, x+b, x+a+b)`; `G_1 = ⊥` gives diagonal | true | none |
| 0.3 symmetries and restrictions | reflection of `face D g`, `a ∈ D` and `a ∉ D`; both restrictions; doubling | `face (D∖a) g · face D g⁻¹` (needs `G_{|D|} ≤ G_{|D|−1}`); invariant; images `face (D∖a) g`, `face D g` | true | none |
| 0.4 Leibman square, `mem_hkCube_unit_iff` | `k = 0` non-full; `s = 1`; `G = ℝ` degree 2, `g = αn²` | `(x,y) = (x,x)(1,x⁻¹y)`; square is diagonal; pair `(α(n+h)² − hα, αn²)`, difference `2αhn + α(h²−h)`, second derivative `(2α, 2α) ∈ Δ` | true | none |
| 0.5 configurations polynomial for `HK_•` | `G = ℝ` degree 1, `ι = Unit`; `l = []`; `ι = ℕ` (docstring) | derivative `(0, α) ∈ HK_1 = ℝ²`, not in diagonal `hkCube 1`; level 0 is `HK`; `ω ↦ |ω|` needs all singletons | true | none |
| `commutator_hkCube_le`, `commutator_hkCubeLevel_le` | generators; `ι` empty; `j = k = 0` | `face (D ∪ D') ⁅g,h⁆`, level `≥ |D ∪ D'| + j + k`, resp. `max(a,j)+max(b,k) ≥ max(a+b, j+k)`; `⁅G_j, G_k⁆ ≤ G_{j+k}` | true | none |
| 1.1 weight components | translate by `s`; `l ≠ k`; `d` empty; `X = T^d` | `F_k(s + x) = e(k·s) F_k(x)`; `∫ F_k dν = e(k·t) ∫ F_k dν`; all weight 0; `F_k = F̂(k) e(k·)` | true | C02 (cited lemma) |
| 2.1 unique invariant probability (Lean) | `d = 0`; `s = 0`; `G = ℝ`, `Γ = ℤ` | point mass; `s = 0` forces `d = 0`; `coord 1 = 0` from `layer (s+1) = coord⁻¹ 0`; Haar on circle | true | none |
| 2.2 fibrations, central tori | replace `g` by `gγ`; central `u` fixing `gΓ` | `γ N γ⁻¹ = N`, `γ(N∩Γ)γ⁻¹ = N∩Γ`; `g⁻¹ug = u ∈ Γ`, so free | true | none |
| 2.3 sub-nilmanifolds, translates | two presentations `cHσΓ = c'H'σ'Γ`; `σ = 1/3` on `ℝ/ℤ` | preimage is countable union of cosets of `cHc⁻¹`, so `cHc⁻¹ = c'H'c'⁻¹`; point `1/3`, stabiliser all of `H = 0` | true | C03 (attribution) |
| 3.2 level characters, irrationality | full, `j = 1`; `j ≥ 2` against source's `0 ≤ i ≤ j`; sublattice of index `q` | `K_1 = G_2`; `⁅G_0, G_j⁆ ≤ G_{j+1}` so definitions agree; `‖qθ‖ ≤ q‖θ‖`, `ξ^q ≠ 1` by connectedness | true | none |
| 3.3 phases | `η∘g = n/2`; Taylor coefficient with `a_0 ≠ 1`, `j = 2` | not constant, `2η` constant; `∂∂g(0) = a_0 a_1² a_2 a_1⁻² a_0⁻¹ ≡ a_2 mod G_3` | true | none |
| 4.1 cube nilmanifolds | `G = ℝ²`, weights `1, 2`, `ι = Unit`; same for `G^□` | level 2 spanned by vectors 2 and 4 of 4; `G^□_2` by vector 2 of 3 | basis claim false, rest true | R01 |
| 4.2 cube measure | `ι = Unit` full; degree 1 and 2 on `ℝ`, `Fin 2`; `s = 1` | `G × G`, product measure; parallelogram law vs `ℝ⁴`; `{1} × G_1 ⊄ G^□`, so `s ≥ 2` needed | true | none |
| 5.1 van der Corput on `ℤ^m` | Fejér weights; supplier inequality at `H = N` | `H^{−2m} Σ ∏(H−|k_i|)|γ_k| ≤ 2^m · average`; `Σ|C(h)| ≥ δ²N²/8` for `N ≥ 4/δ²`, so `≥ δ²N/16` lags | true | none |
| 5.2 single-scale theorem (Lean and prose) | `G` trivial; small `N`; shift `[N]` to `[0,N)`; `G = ℝ` degree 2; quotient by `G_s` | no discrepancy; `‖α‖ ≤ 1/2 ≤ A/N^j`; `α'_j = α_j + α_{j+1}`; `‖2kα‖ ≤ A/N²`; point vs `ℤ` of characters | statement true, one route sentence false | R02 |
| 5.3 Leibman TFAE (Lean and prose) | `G_1 = ⊥` (constant `g`), `G` trivial; `η∘g = n/2 + n√2`; `αn²`; Heisenberg `(nα, 0, 0)` | all four false, or all true; equidistributed; `kαn²` constant iff `α ∈ ℚ`; `η = y` constant | true | none |
| 6.1 cube equidistribution (Lean and prose) | `s = 0`; `ι` empty; `ℝ` degree 2 with `a_2 = N^{−1.5}`; step `d` | trivial; averages of `g_N(b_0)`; `a_2 b_1 b_2` ranges to `N^{0.5}`; `ξ(a'_j) = d^j ξ(a_j)` | true | none |
| 6.4 orbit closure | `n/3`; `n²/3`; constant irrational point; `n/2 + n√2` | three points; `d = 3` with two equal pieces; `H = 0`, `c = θ`; `d = 1`, `H = ℝ` | true | question (Lean) |
| 7.1 minimal subsystems | `X` empty; Mathlib's finite cover | no nonempty open set; `K ⊆ ⋃ g ∈ I, g • U` at the pin | true | none |
| 7.2 PET weights | `G = ℤ`, `G_i = ℤ` for `i ≤ s`; same class as `q`; other class; member `1` | `S_d` = degree `< d`; reduced member in `S_{d−1}`; class of `pq⁻¹` kept; `q⁻¹` would be a new class of degree `d` | true | none |
| 7.3, 7.4 recurrence and colourings (Lean and prose) | `P` empty; `p = 1 + 2n` with parity; `{jn}`; `{n²}` in degree 2; action `(a•ψ)(b) = ψ(ba)` | any `x ∈ U`; `χ(p(n)+a) ≠ χ(a)`; van der Waerden; second derivative `2 ∈ G_2`; `a•(a'•ψ) = (aa')•ψ` | true | none |

Supplier citations of the sections (all are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions 2–4, 6 | NilmanifoldsAndNilsequences Convention 2, 0.1–0.4, 1.1, 2.2, 2.4, 2.6, 4.3, 4.4 | yes, at its open head | yes | |
| Convention 5 | ProbabilisticAndMetricNumberTheory §2.1 | yes, on main | yes | |
| 0.1, 0.2 | NilmanifoldsAndNilsequences 0.1, 0.3 | yes | yes | shifted, quotient filtrations; face factorisation for full filtrations |
| 0.4 | NilmanifoldsAndNilsequences 0.2–0.3 | yes | yes | products, translates, product groups |
| 0.5 | NilmanifoldsAndNilsequences 0.3–0.4 | yes | yes | cube characterisation, composition, Taylor |
| 2.1 | AmenableGroups §9.6 | yes, on main | yes | `exists_regular_smulInvariantMeasure_of_isSolvable`, compact Hausdorff nonempty |
| 2.1, 2.2 | NilmanifoldsAndNilsequences 2.2, 2.5, 4.4 | yes | yes | rational subalgebras, quotients, vertical characters |
| 2.3 | NilmanifoldsAndNilsequences 2.2, 4.3 | yes | yes, except commensurability | 2.3 proves it itself (C03) |
| 3.1 | NilmanifoldsAndNilsequences 2.3, 4.4 | yes | yes | |
| 3.2 | NilmanifoldsAndNilsequences 0.4, 0.5, 4.4 | yes | yes | 0.5 is for full filtrations, as used |
| 3.3 | NilmanifoldsAndNilsequences 0.4, 4.1; ProbabilisticAndMetricNumberTheory §§2.5–2.6 | yes | yes | `polynomial_equidistribution_iff`, `torusPolynomial` |
| 4.1 | NilmanifoldsAndNilsequences 2.2–2.3 | yes | yes | definition of adapted basis read for R01 |
| 5.1 | ProbabilisticAndMetricNumberTheory §2.5 | yes | yes | finite lag inequality |
| 5.2 | ProbabilisticAndMetricNumberTheory §2.5a | yes | yes | `weyl_sum_linear_inverse`, `vinogradov_lemma` |
| 5.3 | NilmanifoldsAndNilsequences 0.1, 0.4, 1.3, 2.6; ProbabilisticAndMetricNumberTheory §2.5 | yes | yes | for a non-full filtration the Taylor form is the `σ = Unit` multidegree case of 0.4, with substitution (0.3) |
| 6.2 | NilmanifoldsAndNilsequences 2.2, 4.3 | yes | yes | |
| 7.2 | NilmanifoldsAndNilsequences 0.2–0.3 | yes | yes | filtered Lazard–Leibman gives normality and the lowering properties |

- Source locators read against the text: 21 (GT-AR Lemma 3.5, (3.2), (3.4) and its remark, examples after Definition 1.10, Definitions A.5–A.6, Theorem 1.11, Corollary 3.4 (ii), Lemmas 2.9–2.10; GT-LEP (E.1), Lemma E.10; GT-PO Theorems 1.9 and 2.9, Corollary 4.2, (7.3), (7.6), Proposition 7.2, Lemma 6.4; Leibman 1994 Theorem 2.2, Corollary 2.5, 3.1, Corollary 4.3; Leibman 2005 Theorems B and C in both papers).
- Library declarations opened at the pinned revisions: 19, among them `TauCeti.Probability.empiricalMeasure` (`TauCeti/Probability/Process/EmpiricalMeasure.lean`), `IsCompact.exists_finite_cover_smul` and `MulAction.IsMinimal` (`Mathlib/Dynamics/Minimal.lean`), `continuous_parametric_integral_of_continuous`, `Multiset.wellFounded_isDershowitzMannaLT`; Mathlib has no existence theorem for minimal subsystems, so 7.1 duplicates nothing.
- Cross-roadmap citations resolved: 17 rows above; the three prototypes copied from NilmanifoldsAndNilsequences (`GroupFiltration`, `IsPolynomialMap`, `MalcevPresentation`) agree field by field with that roadmap's file.
- Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` elaborated with 15 `sorry` warnings and nothing else. The elaborated types of the 38 declarations were compared with the README; the binders that the definitions drop (`weightComponent`, `HasTorusWeight`, `latticeArrays`, `CubeNil`, `horizSubgroup`) are not used by their types, and every theorem keeps its hypotheses.
- One-tactic probe: by reading, since the pinned build tree was gone by then. `face_commutator` is proved and marked as a sanity check; no sorried theorem follows from one library lemma.
- Downstream use: Leibman's theorem, 6 clauses: nilmanifold → Convention 4 and NilmanifoldsAndNilsequences 2.4; polynomial sequence → its 0.2; Haar measure → 2.1; equidistribution → ProbabilisticAndMetricNumberTheory §2.1; horizontal character → NilmanifoldsAndNilsequences 4.4; horizontal torus → 3.1. In Lean: stated.
- Downstream use: cube equidistribution, 5 clauses: cube group → NilmanifoldsAndNilsequences 0.3 and 0.1; cube nilmanifold → 4.1; cube measure → 4.2; irrationality → 3.2; Taylor coefficients → NilmanifoldsAndNilsequences 0.4. In Lean: stated. Orbit closure, 4 clauses: sub-nilmanifold Haar measure → 2.3; rational subgroup → NilmanifoldsAndNilsequences 2.2; rational element → its 4.3; equidistribution as above. In Lean: not stated (question above).

Overlap check: read NilmanifoldsAndNilsequences, NilsequenceEquidistribution, GowersInverseTheorem, NilpotentLieHeightsAndFiltrations, Equidistribution, GowersUniformityNorms; abstract cube groups → NilmanifoldsAndNilsequences 0.3; cube filtration, cube nilmanifolds, Leibman square, `ℤ^m` van der Corput, level characters → this roadmap, cited as such by the two consumers; nothing owned twice.

Source independence: 14 passages compared with 6 sources, none shared; largest share GT-AR, 9 of 29 locators; contents compared with GT-AR: independent (its sections are the regularity lemma, the counting lemma and applications; the layers follow none of them).

Research link: Layer 5 is Leibman's equidistribution theorem (Leibman 2005; Green–Tao 2012, Theorems 1.9 and 2.9) and Layer 6 the qualitative counting lemma for cubes (Green–Tao 2010, Theorem 1.11); NilsequenceEquidistribution and GowersInverseTheorem consume them. Rests on the README and the sources read.

## Not verifiable

- Leibman 2005, both papers: read in the author's preprints; the theorem letters were not compared with the printed Ergodic Theory Dynam. Systems numbering.
- Bergelson 1987 and Bergelson–Leibman 1996: the README gives no locator, and the texts were not opened.
- Whether the orbit-closure theorem elaborates in the proposed form: the pinned build tree was unavailable at that step.

## Source issues

- **Misprint** in GT-AR at Definition 1.10, printed p. 8: the source says the span of the vectors of `i`-th powers of `t` forms is a subspace of `ℝ^k`; it should be a subspace of `ℝ^t` (likewise the exponent `k` in (3.4)); affects nothing.
- **Misprint** in GT-AR at the proof of Lemma 2.10, printed p. 21: the source says the iteration stops when the sequence is equidistributed, and names the smooth factor `c′`; it should be irrational, and `β′`; affects nothing.

## For the human reviewers

- Licence: the README's Provenance section and the description say much of Layers 0–7 was formalised in code partly derived from openai/math at `adc7f124` (Apache-2.0). I did not open that repository or compare `Suggested.lean` with it.
- Licence: the three Leibman papers were read from the author's own page at Ohio State; the two 2005 files are preprints, not the printed articles.
