# Review of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 123 lines changed since `1b22acf`: the ten supplier contracts that were still declared are now five sections of this roadmap (§§2.8, 4.7, 4.8, 5.11, 7.9) and a derivation inside §9.1, and no contract remains. Accepted, with no findings: each new statement was computed on an instance and read against its source (Nelson–Venkatesh in its arXiv version, Luo's preprint) and against the supplier sections it cites, and the Lean file is unchanged and elaborates. Five small corrections (a wrong word in the route of §7.9, proof routes that name classical theorems with no owner or locator, two imprecise pointers, one section missing from the description) and two format notes, none blocking. The human reviewers have two points: the published text of the main source could not be read, and two new sections rest on an unpublished preprint.

## C01 — In the route of §7.9 the smaller pair has larger codimension, not smaller

A reader of "the Bessel multiplicity of π and the special orthogonal factor of τ̄ for a GGP pair of smaller odd codimension" (§7.9, proof route of (i), line 1171) looks for a pair of codimension below one, and there is none. For `M = GL_{n₁} × ⋯ × GL_{n_k} × SO(V_H′)` the pair is `V_H′ ⊂ V`, of codimension `1 + 2(n₁ + ⋯ + n_k)`: at least 1, and equal to 1 only for `M = H`. For `H = SO(4)`, `M = GL₁ × SO(2)` the pair is `SO(2) ⊂ SO(5)`, of codimension 3. The *Needs:* line of the same section has it right ("in every odd codimension"). "for the smaller pair `V_H′ ⊂ V`, of odd codimension `1 + 2(n₁ + ⋯ + n_k)`" would say what is meant.

## C02 — Four new proof routes rest on classical theorems that no section, supplier or locator carries

An implementer who follows the routes meets theorems that are larger than the statement being proved and are found nowhere in the plan. In §2.8 the route is Vogan's theorem on minimal K-types (π is a subquotient of an induction with the same minimal K-type); AutomorphicFormsOnReductiveGroups §§2.3–2.4, which the *Needs:* line cites, state normalized induction, the lowest K-type `λ + ρ_n − ρ_c` of a discrete series and the Langlands classification, not that theorem. In §5.11 the route uses the Reynolds operator, Luna's étale slice theorem, Matsushima's theorem and the Hilbert–Mumford theorem, while the *Needs:* line (line 969) lists two Mathlib names, `MvPolynomial.zeroLocus` and `AlgebraicGeometry.Spec`, and no owner of reductive groups; ReductiveGroups §6.2, on main, states the Reynolds projection and that a reductive group in characteristic zero is linearly reductive, and no roadmap on main states the other three. In §7.9 the equality of `dim Hom_H(π ⊗ Ī_λ, ℂ)` with the multiplicity of the smaller pair, on which (ii) depends ("the same formula"), stands only in the route; GanGrossPrasadUnitaryGroups §3.11a puts the corresponding equality in its statement.

The statements themselves are sourced and correct, so this does not block. The smallest change: add ReductiveGroups §§6.1–6.2 to the *Needs:* line of §5.11; say in §§2.8 and 5.11 that the named theorems are part of the target, each with a locator (Nelson–Venkatesh's own proof of the lemma names its references for Vogan's theorem and for Blattner's formula); and move the equality of §7.9 from the route into the statement, with luo20, Corollary 3.0.7(1), as its locator.

## C03 — The nonnegativity of §4.8 is located at a remark that refers elsewhere for its proof

§4.8 gives "NV21 Remark 18.2, p. 122" for the nonnegativity of `H_σ` on positive operators, and its route reduces the claim to `c ≥ 0`, "the positivity theorem at nonarchimedean places recorded in NV21 Remark 18.2". The remark (the unnumbered remark after (18.6) in arXiv v3, nv21 line 4071) says only that positivity is expected and is known for nonarchimedean F, and refers to Sakellaridis and Venkatesh, *Periods and harmonic analysis on spherical varieties*; the same reference is repeated in §20 and §24.4 of the source (nv21 lines 4861, 5582). That work is not in the References, so the one input of the section has no locator a reader can open. Add it to the References and cite it in §4.8 by its theorem number. The second sentence of the scope note there, "no roadmap states them", is also slightly too strong for a split unitary pair: GanGrossPrasadUnitaryGroups §5.1a states that the integral is `λ(W) conj(λ(W′))` up to positive constants, which is the nonnegativity in that case, and the route already cites it.

## C04 — §2.8 cites LieHighestWeight Layer 6 for the Casimir scalar, which that roadmap states in Layer 7

The *Needs:* line of §2.8 (line 459) reads "LieHighestWeight Layer 6 (Casimir scalars of highest-weight modules)". Layer 6 of that roadmap is the Weyl character, dimension and Kostant formulas and only consumes Casimir lemmas for Freudenthal's recursion; the eigenvalue `⟨λ+ρ, λ+ρ⟩ − ⟨ρ, ρ⟩` on a highest-weight module is in its Layer 7 ("the native Casimir eigenvalue"). The Dependencies paragraph of Layer 2 (line 471) lists Layers 3, 5 and 7 and not 6, so the two lines of this roadmap disagree. Cite Layer 7 in §2.8, or add Layer 6 to the Dependencies if it is meant.

## C05 — The description's list of the new sections leaves out §4.8

The paragraph on this roadmap says "The roadmap states the other ten, counted below, in §§2.8 (Vogan's minimal K-types), 5.11 (Hilbert–Mumford), 4.7 and 7.9 (orthogonal GGP inputs) and 9.1 (orthogonal period factorization, from §1.4)". The head has a fifth new section, §4.8 (positivity of nonarchimedean local relative characters), which closes the tenth contract and concerns unitary pairs as well as orthogonal ones. "… 4.7, 4.8 and 7.9 (orthogonal GGP inputs and the positivity of nonarchimedean relative characters) …" would be right.

## N01 — §4.7 lists §5.8, a section of a later layer, among its needs

§4.7 takes from §5.8 only the definition of the norm `|h|`, which it writes out itself; the Dependencies paragraph of Layer 4 does not list §5.8 and Layer 5 depends on Layers 0–4. Marking the item "(the norm only)" or dropping it would keep the layer order readable.

## N02 — Supplier sections are still cited under two numberings

Carried. Untouched lines keep the former labels M0, T4, N1.1, N2, N2.1, N2.3 and G2 (for example lines 471 and 981), while the *Needs:* lines cite "NoncompactQuantumSymmetry Layer 3", "NilpotentOrbits §1.1" and "GeometricMeasureTheory Layer 2". Both resolve; one numbering throughout would read more easily.

## Previous findings

- The previous review, of `1b22acf`, had no findings (no R-numbered remark). Its two small corrections and its format note:
- C01 (the description named eight of the twelve closed contracts) — repaired: the paragraph now reads "Four others become citations of new units: AutomorphicFormsOnReductiveGroups §2.17, AutomorphicSpectralTheory §§4.21–4.22 and GanGrossPrasadUnitaryGroups §2.7a."
- C02 (ten inherited supplier contracts) — repaired: no contract or `gap:` token remains; the ten are §§2.8, 4.7(i)–(ii), 4.8, 5.11(i)–(ii), 7.9(i)–(ii) and the factorization derived in §9.1. What the repair leaves is C01–C04 above.
- N01 (two numberings of supplier sections) — not repaired: the lines are unchanged; written again as N02 above.

## Verified sound

Supplier citations of the changed sections, each opened at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.8 | AutomorphicFormsOnReductiveGroups §2.3 | yes, "2.3 Normalized real induction and the embedding theorem" | yes, normalized induction from `P = MAN` | Vogan's theorem is not there (C02) |
| §2.8 | AutomorphicFormsOnReductiveGroups §2.4 | yes, "2.4 Temperedness, discrete series and Langlands quotients" | yes: lowest compact type `λ + ρ_n − ρ_c`, limits, Langlands classification | — |
| §2.8 | LieHighestWeight Layer 6 | yes | partly: the Casimir eigenvalue is in Layer 7 | C04 |
| §4.7 | AutomorphicSpectralTheory §2.26 | yes, "2.26 Harish-Chandra's `Ξ` function and tempered matrix coefficients" | yes, characteristic-zero local field, archimedean and not | — |
| §§4.5, 4.8, 9.1 | TwistedAutomorphicDescents §1.4 | yes, paragraph "Orthogonal local Bessel uniqueness" | yes, `dim Hom ≤ 1`, j ≥ 0, Casselman–Wallach at infinity | used at j = 0 |
| §7.9 | TwistedAutomorphicDescents §1.4 | yes | yes, stated for every j ≥ 0 | for j ≥ 1 the supplier's own route keeps a declared contract of its own |
| §§4.5, 4.8 | GanGrossPrasadUnitaryGroups §§2.6, 3.3, 5.1a | yes | yes: multiplicity ≤ 1; `L_π ≠ 0` iff `Hom ≠ 0` (nonsplit); `λ(W) conj(λ(W′))` (split) | §5.1a gives nonnegativity at split places (C03) |
| §§6.3, Layer 6 Dependencies | GanGrossPrasadUnitaryGroups §§2.7, 2.7a | yes | yes, unitary pairs | orthogonal case now §4.7(i) |
| §7.5 | GanGrossPrasadUnitaryGroups §3.11a | yes, "3.11a Bessel multiplicities of tempered inductions" | yes: `≤ 1` and independent of λ, nonarchimedean, unitary pairs | — |
| §7.9 | SmoothRepresentationsOfLocalGroups SR.2.2, SR.3.3 | yes, "Jacquet functors and parabolic induction", "Tempered representations …" | yes: normalized induction; square-integrable and tempered | — |
| §9.1 | GanGrossPrasadUnitaryGroups §4.2 | yes, "4.2 Local obstructions and factorization" | yes, `P(⊗f_v) = P(f⁰) Π ℓ_v(f_v)` by partial evaluation | the orthogonal argument of §9.1 is the same one |
| §5.11 | Mathlib `MvPolynomial.zeroLocus`, `AlgebraicGeometry.Spec` | yes, `Mathlib/RingTheory/Nullstellensatz.lean`, `Mathlib/AlgebraicGeometry/Scheme.lean` | carriers only | ReductiveGroups §6.2 not cited (C02) |
| §2.4 | NoncompactQuantumSymmetry Layer 3 | yes, "Layer 3: M0 — Smooth vectors, compact types and semisimple representation bridges" | yes: the positive operator `N = 1 − Σ dπ(X_i)²`, essentially self-adjoint on smooth vectors | the Δ of §2.4(i) |
| §2.4 | LieHighestWeight Layers 3, 5 and 7 | yes: "enveloping algebra, Verma modules, and `L(λ)`", "opposition and invariant forms", "the center of `U(L)`, Harish-Chandra, Freudenthal, and Serre's relations" | yes: PBW, the invariant form, the Harish-Chandra map with its ρ-shift and the Casimir eigenvalue `⟨λ+ρ,λ+ρ⟩ − ⟨ρ,ρ⟩` | the Layer 7 Check `τ_(−ρ)(h²+2h) = h²−1` fixes the shift of (ii) |
| §5.3 | NilpotentOrbits §1.1 | yes, "1.1 The adjoint quotient and the nilpotent scheme" | partly: `χ : 𝔤 → 𝔤//G = Spec O(𝔤)^G` and its comparison with `𝔥 → 𝔥/W`, over ℂ | §5.3 is over an algebraically closed field of characteristic zero; untouched text, passed in the previous review |
| §5.3 | FormalConnectionsOpers F4.3 | yes, "4.3 The lower analytic dictionary, Chevalley–Kostant adapter and Drinfeld–Sokolov normal form (F4.3)" | partly: Chevalley restriction for `[𝔤, 𝔤]` with adapters to the reductive group, over ℂ | same base field as the row above; the central factors are in the adapters |
| §7.5 | SmoothRepresentationsOfLocalGroups SR.3.1–SR.3.3, SR.3a.2 | yes: "Cuspidal support and finite length", "The Bernstein decomposition and centre", "Tempered representations and the conditional Langlands classification", "Uniform admissibility" | yes: cuspidal supports and components, tempered σ from a square-integrable datum, finiteness at a fixed level J | read at this head, where the pull request revises that folder |
| §7.7 | SmoothRepresentationsOfLocalGroups SR.0.4, SR.3.1–SR.3.3 | yes: "Admissibility, characters, duals, coefficients and the centre" and the three sections of the row above | yes: contragredient and matrix coefficients; the Bernstein variety and its centre | the antiholomorphic involution is built in §7.7 itself |
| §7.7 | AutomorphicSpectralTheory §2.27 | yes, "2.27 Harish-Chandra's Plancherel formula" | yes: inversion `f(g) = ∫ tr(π(g)⁻¹π(f)) μ(π) dπ` over `X_temp(G)`, characteristic-zero local field | the density μ against the measure dπ of a component is what the route uses |
| §9.1 | AutomorphicSpectralTheory §§4.5, 4.7 | yes: "4.5 Finite multiplicity in the discrete spectrum", "4.7 Compact quotient discrete spectral specialization" | yes: finite multiplicity; `L²(Γ\G)` a discrete Hilbert sum of irreducibles for cocompact Γ | gives the fixed decomposition of `L²([H])` into summands Σ |

Adversarial table (statements the diff adds or changes):

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.8 minimal K-type estimate and its Check | SL₂(ℝ), `D_k`, k = 2, 3; general k | `1 + k²` against `5(1 + (k−1)²)`: 5 ≤ 10, 10 ≤ 25; difference `4k² − 10k + 9`, discriminant −44 < 0, positive for all k | holds; K-types `k + 2j` unbounded, so "some τ" is needed | none |
| §4.7(i) power-weighted integrability | split SO(3) ⊃ SO(2) over ℚ_p | `Ξ_H = 1`, `Ξ_G(diag(ϖⁿ,1)) = p^{−\|n\|/2}(1 + \|n\|(p−1)/(p+1))` (Macdonald), `\|h\| = p^{\|n\|}`; sum `Σ p^{(η−1/2)\|n\|}(…)` finite iff η < 1/2 | "some η", not every η; `\|h\| ≥ 1` so `(1+log\|h\|)^d ≪ \|h\|^η` | none |
| §4.7(ii) Hermitian form | swap of arguments; translation by g | `conj α(b,a) = ∫⟨π(h⁻¹)v,v′⟩⟨w′,σ(h⁻¹)w⟩ = α(a,b)` by unimodularity; `h ↦ hg⁻¹` gives invariance | Hermitian and invariant; linear in `v ⊗ w̄`, antilinear in `v′ ⊗ w̄′` | none |
| §4.8 positivity | form `c ℓ ⊗ ℓ̄`; c < 0; ℓ = 0 | `H_σ(v ⊗ v̄) = c Σ_u \|ℓ(v ⊗ ū)\|²`; c < 0 would give negative values; distinguished ⇒ c ≠ 0, ℓ ≠ 0 on some `v ⊗ ū` | nonnegative iff c ≥ 0; strictly positive on some `v ⊗ v̄` | C03 (locator) |
| §5.11(i) stable locus open | fibre of φ through a stable point | closed orbit of dimension dim H is the whole fibre; `M^s = M ∖ φ⁻¹(φ(Z))`, Z closed invariant, φ(Z) closed | open, image open | C02 (route inputs) |
| §5.11(ii) Hilbert–Mumford and its Check | 𝔾_m on k², weights (1,0), x = (1,1); weights (1,−1), x = (1,−1) | first: orbit `{(t,1)}` not closed, limit (0,1), weights 1, 0 ≥ 0; second: orbit `{ab = −1}` closed, stabilizer trivial, `t ↦ t^m` has weights m, −m | "nonnegative" is right, "positive" would miss the first x | none |
| §7.9(i)–(ii) | M = H; H = SO(4), M = GL₁ × SO(2); split SO(2) factor | M = H: codimension 1, j = 0; second: pair SO(2) ⊂ SO(5), codimension 3; SO(m), m ≥ 3 and anisotropic SO(2) have no rational character, split SO(2) = GL₁ counted as a GL factor | dimension ≤ 1 and independent of λ | C01 (wording) |
| §9.1 orthogonal factorization | two places v₁, v₂ changed | `P(y₁ ⊗ y₂ ⊗ x′) = ℓ₁(y₁) ℓ₂(y₂)/P(x)` with `ℓ_v(x_v) = P(x)`, equal to `P(x) Π ℓ_v(y_v)/ℓ_v(x_v)` | formula as stated | none |

The rows for untouched statements stand as in the previous review, of `1b22acf`.

- Source locators checked against the text: 8. luo20 Lemma 2.3.2(1) (line 458), Theorem 3.0.3 (line 674), Corollary 3.0.7(1) (line 783), and that `G_0 = SO(W) × SO(V_0)`, `H_0 = SO(W)` (line 372); nv21 arXiv v3: the eigenvalue lemma of §9.8 and its proof (line 2592), §14.1 and the recalled Hilbert–Mumford criterion (lines 3159, 3232), (18.1) and the positivity remark (lines 4014, 4071), §24.1 Lemmas 1–2 (lines 5381, 5407). Each supports the statement as written; the published lemma numbers and pages were not compared.
- Seeded sample: of the 15 targets, §§5.3, 5.11 and 9.1 fall in changed text and were checked (§5.3: the principal-bundle clause it now takes from §5.11(i) is the last clause of the lemma of nv21 §14.1); the other 12 lie in untouched text.
- Library declarations opened at the pin: `MvPolynomial.zeroLocus` (`Mathlib/RingTheory/Nullstellensatz.lean`), `AlgebraicGeometry.Spec` (`Mathlib/AlgebraicGeometry/Scheme.lean`).
- Cross-roadmap citations resolved at this head: 16 sections of 6 roadmaps (table above); ReductiveGroups §6.2 and LieHighestWeight Layers 6–7 read on main for C02 and C04.
- Folder change since `1b22acf`: README only, 74 insertions and 49 deletions; one heading added (§5.11) and four bold-label units (§§2.8, 4.7, 4.8, 7.9), each at the end of its layer; no layer or id removed or renumbered; the contract heading for AlgebraicModuliForArithmeticGeometry is removed with its two contracts, which the description states. Nothing outside the pull request's own roadmap folders differs from the merge base.
- Dependency check: `depcheck: 39 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration with `lake env lean`: seven `declaration uses sorry` warnings, nothing else; no `set_option`. `Suggested.lean` is unchanged, so the signature and one-tactic probes were not rerun; none of the new sections is a headline theorem or is statable on carriers at the pins (reductive group actions, tempered representations).

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII and AutomorphicFormsOnReductiveGroups (the closest lists), and GanGrossPrasadUnitaryGroups, TwistedAutomorphicDescents, ReductiveGroups and AlgebraicModuliForArithmeticGeometry for the new sections; nothing shared. The statements of §§2.8, 4.7, 4.8, 5.11 and 7.9 were searched by object on main and at the open heads: none states the minimal K-type estimate, the affine quotient by a reductive group with its stable locus, the Hilbert–Mumford criterion for linear actions, or the orthogonal integrability, period form and induction multiplicity; ReductiveGroups §6.2 owns the Reynolds projection, which §5.11 uses and does not restate. No open pull request drops an id this README cites; #5417 merges cleanly with this one. The ids that two pull requests add to one supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 7 passages compared with 2 sources (nv21 arXiv v3, luo20), none shared beyond forced terms (longest common run six words, "locally trivial in the étale topology"). §5.11(i) lists the facts of the lemma of nv21 §14.1 in its order, drops its irreducibility clause and adds finite generation; each clause is a standard fact that can be said one way. Largest share nv21, as in the previous review. Arrangement not compared again: no layer added, removed or reordered. The published nv21 text and its table of contents could not be read.

Research link: the roadmap plans the microlocal calculus on unitary representations of Nelson and Venkatesh and their asymptotic formula for smoothly weighted Gan–Gross–Prasad periods (Acta Math. 226, 2021), resting on Rossmann's character formula (1978) and Ratner's theorems; from the README's summary and references and from nv21 §§9, 19 and 20 as read.

Scope: mainstream mathematics — headline targets are in Nelson–Venkatesh, Acta Math. 226 (2021), venue read from the publisher file address the source record keeps; the new sections state results recalled there and in Luo's arXiv preprint 2009.13947, counted only beside it; no cited author is the pull request's author.

## Not verifiable

- nv21, published version: the cached publisher PDF yields no text. The new locators "Lemma 9.5", "Remark 18.2", "Lemmas 24.1–24.2" and the pages 77–78, 98, 121–122, 157–158 were checked only against arXiv v3, where these items are unnumbered or numbered within their subsection and the pages differ.
- Sakellaridis–Venkatesh, to which the source refers for the positivity of §4.8, and the estimate of Waldspurger to which luo20 refers for Lemma 2.3.2(1): not opened; neither is in the manifest.
- Seeded sample: 12 of the 15 targets lie in text unchanged since the previous review and were not checked this round.

## Source issues

- none

## For the human reviewers

- **Not tested.** nv21 holds the largest share of the README's locators. Its published text could not be read; arXiv v3 was read at nine places in earlier rounds and six more in this one, so published lemma numbers, printed pages and the table of contents were not compared.
- **Licence.** luo20 (arXiv:2009.13947v1), the locator of the new §§4.7 and 7.9, is an unpublished preprint that omits most proofs and refers to a later work for them (luo20 lines 445, 773); for nonarchimedean fields it attributes the results to Waldspurger.
