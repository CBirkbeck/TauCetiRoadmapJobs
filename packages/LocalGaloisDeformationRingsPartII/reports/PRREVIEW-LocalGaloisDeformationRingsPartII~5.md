# Review of LocalGaloisDeformationRingsPartII (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `e63e000`. The change closes two supplier gaps. The Artin normalization of `ω_f` in 0.1 now follows from `ClassicalArithmeticCompletion` §1.14 and Tau Ceti's tame formula, and 3.8 now rests on `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42. I checked both against the suppliers, the pinned declaration and the sources (the sign on `ℚ₇` and on the unramified quadratic extension of `ℚ₃`, and the hypotheses of §R07.4.42 against 3.8 for every `p`), and both are correct. Accepted, with two small corrections and one format note, none blocking; the previous review had no findings, and nothing is left for a human to decide.

## C01 — The description's table of declarations that stay open omits `gap:relative-monodromy-criterion`, which this README still declares against FiniteFlatGroupsAndIntegralPadicHodgeTheory

The table under "Declarations that are not closed" is the description's account of the declarations it leaves open against the suppliers it works through. Its only row for this roadmap is `tame-types-unramified`, so a reader would conclude that this roadmap's contract against `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.6 was closed. The head still declares it in 2.1 and 2.2, in Layer 2's Dependencies, in 5.7 and in the supplier contract (README line 765), and the description mentions it nowhere. One more row would fix this (`LocalGaloisDeformationRingsPartII | relative-monodromy-criterion | FiniteFlatGroupsAndIntegralPadicHodgeTheory | <reason>`). Alternatively, the sentence "These 20 stay declared" could say that the table lists only the declarations that were examined.

## C02 — Six supplier gaps that this README already declared on `main` are still declared

This change did not introduce them, so they do not block:

- `tame-types-unramified`, against `PadicLocalLanglandsForGL2Qp` §4.4, in 0.5, 4.3 and line 756;
- `deligne-lusztig-reduction`, against `ModpRepresentationsOfGL2OverLocalFields`, in 0.5 and line 779;
- `descent-kisin-modules`, against `LocalGaloisDeformationRings` §6.9, in Layers 1, 2, 4, 5 and 7 and line 772;
- `relative-monodromy-criterion`, against `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.6, in 2.1, 2.2, 5.7 and line 765;
- `ghls-existence`, against `LocalGaloisDeformationRings`, in 5.6 and line 774;
- `power-invariance`, against `DeformationAndDerivedPatchingAlgebra`, in 6.3 and line 784.

For each, the repair is the one this change used for the Artin normalization: state the statement in the supplier as a new section at the end of the named layer and cite it, or state it in this roadmap if it is special to it.

## N01 — The list of imports in Scope and ownership (lines 722–724) does not name the two new imports

It omits the tame norm-residue formula (`ClassicalArithmeticCompletion` §1.14) and the equality of `G_K`- and `G_{K∞}`-invariants without cyclotomic constituents (`FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42), although the supplier contracts now list both. A clause for each in the bullets on fundamental characters and on Breuil–Kisin material would keep the two lists in step.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 Needs and ClassicalArithmeticCompletion contract: `ω_f(Art_K(u)) = σ₀(ū)^{−1}` (arithmetic) | `K = ℚ₇`, `π = −7`, `n = q−1 = 6`, `u = 3` | Tame formula: `c = u^{−1}`, so the symbol is `≡ 3^{−1} = 5`. Cyclotomic route: `Art(3)ζ₇ = ζ₇^5`, giving `(ζ^5−1)/(ζ−1) ≡ 5` | agree; `ω₁(Art 3) = 5` | none |
| same, niveau 2 | `K = ℚ₉` unramified, `p = 3`, `q = 9`, `u = [ζ]`, `ζ` of order 8 | `ω₂(Art u) = σ₀(ζ)^{−1}`, and `ω₂^{4}` gives `σ₀(ζ^{−4}) = −1`. Tau Ceti's `χ_cyc(Art u) = N(u)^{−1}` gives `ζ^{−4} = −1 mod 3` | agree | none |
| same, against BHHMS23 Definition 2.3.1 (geometric) | `ℚ₇`, `u = 3` | BHHMS23: `ω₁(Art_geo 3) = 3`. Here: `Art_arith(3) = Art_geo(5)`, so `ω₁ = 5 = 3^{−1}` | consistent | none |
| same, degenerate | `K = ℚ₂`, `q = 2`, `n = 1` | Symbol is 1; `σ₀(ū)^{−1} = 1` in `𝔽₂` | agree | none |
| 3.8 via §R07.4.42 | `p = 2`, `ρ₁ = 1`, `ρ₂ = ψ` unramified of order 3 over `𝔽₄` | Hypothesis: `ψ ≠ ω = 1`. `Hom_{G_K} = 0`. `ψ` is nontrivial on the totally ramified `G_{K∞}`, so `Hom_{G_{K∞}} = 0` | bijective | none |
| 3.8, hypothesis needed | `p` odd, `W` = Kummer extension of 1 by `ω` for `−p` | `W^{G_K} = 0`; `W^{G_{K∞}} = 𝔽` since `π₁ ∈ K∞`; the graded piece `ω` violates the hypothesis | hypothesis needed | none |
| §R07.4.42 hypotheses against 3.8 | `K` unramified, tower `π₀ = −p` | Conventions: `p₀ = −p`, `p_n^p = p_{n−1}`; §R07.4.42: `π₀ = −p`, `π_{n+1}^p = π_n`; no parity hypothesis | covers every `p` | none |
| headline `crossing_prime` (unchanged) | `O = ℤ_p`, `n = 0`, `d = 1`, `u = 1`; control `d = 0` | `x₀x₁ + p ∉ 𝔪²`, so the quotient is regular of dimension 2, a domain. At `d = 0`, `x₀x₁ + u` is a unit | prime; `d > 0` needed | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | `PadicLocalLanglandsForGL2Qp` §0.3 | main, heading "0.3 Coefficient-linear duality…" | yes: `ω_f` defined as the reduction of the Kummer character of a `(p^f−1)`-st root of a uniformiser; Teichmüller lifts | unchanged at this head |
| 0.1 | `LocalFieldsRamification` Layer 4 | Completed README, former-layer table → *Absolute Galois group* | yes: tame quotient and tame character | former numbering mapped there |
| 0.1 | `LocalGaloisDeformationRings` §3.1 | main | yes: Galois type = finite-image inertia extendible to `W_K` | |
| 0.1 | `ModpRepresentationsOfGL2OverLocalFields` §3.4 | main | yes: `τ(s,ν)`; Conventions take `ω_{f′}` as the inverse of the geometric Artin map | normalization consistent |
| 0.1 | `ClassicalArithmeticCompletion` §1.14 | main | yes: `(a,b) = Art_F(a)(β)/β`, arithmetic, tame formula `((−1)^{v(a)v(b)} b^{v(a)} a^{−v(b)})^{(q−1)/n}` | `μ_{q−1} ⊆ K` holds |
| 0.1 | Tau Ceti `TauCeti.normResidueSymbol_eq_iff_mul_inv_pow_mem_unitFiltration_one` | `NormResidueSymbol/Tame.lean` at the pin | yes: same `c`; `normResidueSymbol` arithmetic (`Basic.lean`) | needs `HasEnoughRootsOfUnity K n` |
| 3.8 | `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42 | this head (supplier addition) | yes: `H⁰` equality and its `Hom` form, for every `p` | odd `p` rests on LLHLM23 7.2.10(1) |
| Layer 0 Dependencies | `ClassFieldTheory` Layer 7 | main, "Layer 7: the absolute local Artin map…" | yes | |
| Layer 3 Dependencies | FFG §§R07.4.5, R07.4.39 | this head | yes (unchanged entries) | |

- Change read in full: 3 lines rewritten in sections (0.1 Needs, 3.8), 2 Dependencies lines, 2 gap contracts replaced by citations, 1 new Tau Ceti bullet, 1 new contract subsection; no layer, item, Check or locator removed. The merge-base README has 8 layers, and the head keeps all 8 with their titles.
- Sources: 4 locators read against the text. BHHMS23 Definition 2.3.1 with (11)–(12), p. 14 (BHHMS23 lines 612–648); BHHMS23, before Lemma 3.2.8 and Lemma 3.2.8, pp. 23–24 (lines 1094–1103); LLHLM23 Lemma 7.2.10(1) and (3), p. 107 (lines 4802–4824). The seeded sample's only target in the changed text is 0.1.
- Library: 4 Tau Ceti declarations opened at f98bd9c: two tame-congruence theorems in `NormResidueSymbol/Tame.lean`, `normResidueSymbol` (arithmetic) in `NormResidueSymbol/Basic.lean`, and `TauCeti.ClassFieldTheory.localCyclotomicCharacter_artinMap_unit` in `ExplicitCyclotomicSymbol/ArtinMap.lean`.
- Cross-roadmap: 9 citations of the changed lines resolved, in the table above. Open pull requests change none of them, and no open pull request changes this roadmap.
- Dependency check: `depcheck: 30 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. `ClassicalArithmeticCompletion` is on main.
- Gate: the worker's run reported no failure. Re-run here, the only failures were `outside-folder` lines for this pull request's own supplier folders (set aside below).
- Lean: `Suggested.lean` is unchanged since the merge base. `lake env lean` gives only the `sorry` warning, and the elaborated type of `crossing_prime` matches §5.3. The earlier one-tactic probe stands for the unchanged file.
- Pull-request text: the title, the prose and the tables were read against this head. The two closures, the new supplier `ClassicalArithmeticCompletion` and "§R07.4.42 for odd p" match the head; the one omission is C01. There is no `roadmap-summary` block.

Overlap check: read the scope and ownership of ModpRepresentationsOfGL2OverLocalFields, PotentialAutomorphyInfrastructurePartII, HilbertModularVarietiesAndShimuraCurvesPartII and LocalGaloisDeformationRings (main), for the two objects the change touches. None states the Kummer–Artin comparison of `ω_f` or the `G_K`/`G_{K∞}` invariants. ModpRepresentationsOfGL2OverLocalFields only defines `ω_{f′}` through the geometric Artin map, consistent with this README. The third closest-roadmap list is empty. Nothing is shared: the comparison is derived here from `ClassicalArithmeticCompletion` §1.14, and the invariants statement is owned by `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42.

Source independence: changed passages only. 6 passages compared with 3 texts (BHHMS23 pp. 14 and 23–24, LLHLM23 p. 107, and the Tau Ceti module docstring). The only shared run is the 12-word hypothesis "becomes upper triangular over an unramified extension … of degree prime to `p`", the definition of cyclotomic freeness, which is forced and already on main. Largest share: BHHMS23, 71 of 104 source-key citations (unchanged). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 6–7 are the single- and multiple-type deformation rings of Breuil–Herzig–Hu–Morra–Schraen (BHHMS23 §§4.2–4.3). With patching (§8) they prove that mod `p` cohomology for `GL₂` has Gelfand–Kirillov dimension `[F_v:ℚ_p]`. HilbertModularVarietiesAndShimuraCurvesPartII consumes them. This rests on the README summary and BHHMS23's abstract and contents.

## Not verifiable

- Kisin06 (2.1) is settled as uncertified and lies outside the changed passages; no request was made.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review (it protects other roadmaps from unreviewed edits), run again without the list of folders this pull request declares as its own, flagged fifteen changed files in other roadmap folders. Every one is a supplier addition in a folder this pull request adds or changes (FiniteFlatGroupsAndIntegralPadicHodgeTheory, PadicLocalLanglandsForGL2Qp and the others), and each of those folders has its own review, so no other roadmap is edited without review.

## Source issues

- **Misprint** in LLHLM23 at Definition 7.2.9, p. 107: the source twists a mod-`p` representation by `ε^{−1}`, having just called `ε` the `p`-adic cyclotomic character; it should be its reduction `ω^{−1}`; affects nothing.

## For the human reviewers

- none
