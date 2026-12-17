# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 28 lines changed since `e1073a3`: accepted, with no finding. The three small corrections of the previous review are repaired, and its question on the convention of §10.4(b) is answered in the text: `Λ(π_p)` now carries the contragredient `r_μ^∨`, and the new Check for `n = 1` was recomputed and agrees with it. No small correction and no format note remain; the page locators newly given into [Kot92a] could not be read against the text, and nothing else is left for a human to decide beyond the final approval.

## Previous findings

- C01 — repaired: the description now reads "EtaleCohomologyFoundations (§§F.2.1, F.2.3) and DeligneWeightsAndPurity (§7.15) are new suppliers of that roadmap", and names EtaleDualityAndPerverseSheaves §6.5 and EndoscopicTransferAndUnitaryTraceComparison §10.6.
- C02 — repaired: (d) now states "`LJ_{D_v}([JL(σ)_v]) = ±[σ_v]` at the others", defines `LJ_{D_v}` by EndoscopicTransferAndUnitaryTraceComparison §10.6 and [Bad08] Theorem 2.7, and relates it to `|LJ|_v` by [Bad08] Proposition 3.8(c).
- C03 — repaired: "`Π⁰` and `(Π⁰ ∘ c)^∨` are discrete, hence isobaric (EndoscopicTransferAndUnitaryTraceComparison §5.1, as in §9.3)"; §5.1 is in the *Needs:* line, the Layer 10 dependencies and the supplier contracts.
- Question on §10.4(b) — answered: `Λ(π_p)` is "the multiset of eigenvalues of `p^{d/2} r_μ^∨(t_{π_p})`", with the conventions that force the contragredient stated and a Check for `n = 1` that separates `r_μ^∨` from `r_μ`.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §10.4(b), `Λ(π_p)` = eigenvalues of `p^{d/2} r_μ^∨(t_{π_p})` | `n = 1`, character `χ`; `F = 𝒦`, signature `(1,0)` | `α⁻¹σ = p⁻¹·unit` on the multiplicative part, so `σ: η ↦ η ∘ μ(p)⁻¹`; `Φ_𝔭 f = f ∘ σ = χ_p(μ(p))⁻¹ f`; `r_μ^∨(t_χ) = χ_p(μ(p))⁻¹`. Classical `j(𝔞)^σ = j(𝔭⁻¹𝔞)` | sound; `r_μ` would give `χ_p(μ(p))` |
| §10.4(b), trivial representation | `Gr(2,4)`, `d = 4`; general `∏ Gr(p_τ, n)` | `Λ^2 diag(p^{3/2}, p^{1/2}, p^{−1/2}, p^{−3/2})` has exponents `−2, −1, 0, 0, 1, 2`; times `p^2`: `0, 1, 2, 2, 3, 4`; Betti numbers `1, 1, 2, 1, 1`; `p^{−d/2}` gives `−4, …, 0` | sound; symmetric, so blind to the dual, as the Check says |
| §10.4(b), `N = dim r_μ = ∏ binom(n, p_τ)` | `U(1,1)` at one place; `p_τ ≠ q_τ` | `GU(1,1)`: packet 1, two components, `N = 2 = binom(2,1)`; `p_τ ≠ q_τ`: packet `∏ binom(n, p_τ)`, one component; `j = 0`, `π_f = 1`: both sides `a(π_f)` | sound |
| §10.4(b), "wrong unless `χ_p(μ(p)) = ±1`" | `x = χ_p(μ(p))` | `x = x⁻¹` iff `x² = 1` | sound |
| §10.4(d), `LJ_{D_v}([JL(σ)_v]) = ±[σ_v]` | `D_v` split (`r_v = n`); unitary irreducible `u` with `LJ(u) = 0` | split places are excluded from the clause; Bad08 3.8(c): `LJ(u)` is `0` or `± u′`, so `±[σ_v]` with `σ_v` irreducible fixes `σ_v` and equals `\|LJ\|_v = σ_v`; supplier §10.6 has the sign `(−1)^{n−r}` | sound |
| §10.4, `Π⁰` conjugate self-dual via AL.3.7.2 | `Π⁰` cuspidal (`b = 1`); residual `ρ ⊠ b` | AutomorphicSpectralTheory §4.14a: every discrete constituent is one block `τ ⊠ ν`, an isobaric sum of twists of `τ`; AL.3.7.2 then applies to both sides | sound |

The rows for statements the change does not touch stand as in the previous review, of `e1073a3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §5.1 | yes | yes: the discrete blocks `ρ ⊠ b`, with the classification it takes from AutomorphicSpectralTheory §4.14a (every discrete constituent is one block) | added by the repair |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §10.6 | yes | yes: `LJ_D` on Grothendieck groups for `n = rd`, with the character identity and sign `(−1)^{n−r}` | added by the repair |
| §10.4 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes | yes, for isobaric sums, as now used | |
| §10.4 | AutomorphicGaloisRepresentationsPartII AG2.3 «Arbitrary regular conjugate-self-dual existence», AG2.5 «Caraiani’s full away-prime compatibility» | yes (AG2.3.1, AG2.5.3) | yes: `r` attached to regular algebraic conjugate self-dual cuspidal `π` over any CM field, with the algebraic twist; Weil–Deligne compatibility at every `v ∤ ℓ` | unchanged since `e1073a3` |
| §10.4 | DeligneWeightsAndPurity §7.15 | yes | yes: `H^i` of a proper smooth variety over a finite field is pure of weight `i`, as (c) uses after specialization | unchanged since `e1073a3` |
| §10.4 | EtaleCohomologyFoundations §§F.2.1, F.2.3 | yes | yes: proper base change for torsion coefficients; smooth morphisms universally locally acyclic for finite lisse coefficients | unchanged since `e1073a3` |
| §10.4 | EtaleDualityAndPerverseSheaves §6.5 | yes | yes: Frobenius twists of a correspondence, naive local terms, and the Fujiwara–Varshavsky trace formula stated in that section | unchanged since `e1073a3` |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§4.9, 6.6, 6.8, 6.9, 6.10, 6.18, 8.3, 8.10, 8.14; AutomorphicSpectralTheory §6.17 | yes | yes | unchanged since `e1073a3`; as in the previous review |
| §11.4 | ArithmeticLocallySymmetricSpaces ALS.4.9 | yes | yes: `C_𝔪` as the summand of a perfect `O`-complex cut out by an idempotent, with `H^*(C)_𝔪 ≅ H^*(C_𝔪)` | section unchanged; only its Deligne–Serre citation changed form |
| §11.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.30 | yes | yes: the character `ϖ` extending the CM quadratic character and `Ram(ϖ)`; §6.30 gives minimal ramification for a CM extension | Case 2 only, as the *Needs:* line says |
| §11.4 | IgusaVarietiesAndTorsionConcentration §§1.4, 1.6, 1.7, 1.8, 4.5 | yes | yes: Mantovan's tower and its perfection, the `J_b(ℚ_p) × G(𝔸_f^p)` action, the torsion and integral complexes, the `S`-unramified alternating class, compact minimal-stratum concentration for any subalgebra of `𝕋^S` with `p ∈ S` | |
| §11.4 | IntegralHeckeAndGaloisDeterminants §§2.1–2.2 | yes | yes: finiteness of the commutative image of the Hecke algebra in the endomorphisms of a bounded complex with finite cohomology, used through the Conventions | |
| §11.4, §11.9 | AlgebraicModularFormsAndSerreWeights §5.10 | yes («Deligne–Serre eigenvalue lifting») | yes | only the form of the citation changed, in four places |

- Change read: the 28 changed lines of the README (§10.4(b), (d), its route, *Needs:* line and two new Checks; the Layer 10 dependencies; the supplier-contract entries for §§5.1 and 10.6; the form of the AlgebraicModularFormsAndSerreWeights citation; the [Kot92a] reference line). `Suggested.lean` unchanged; no heading, layer, target or source added or removed.
- Source locators checked against the text: Bad08 Theorem 2.7 (p. 10, Bad08 line 412) and Proposition 3.8(c) (p. 21, line 955). Of the seeded sample only §10.4 lies in the changed passages.
- Cross-roadmap citations resolved: the rows above, against the suppliers at this head; none missing. No id this README cites is dropped by an open pull request.
- Dependency check: `depcheck: 40 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `Suggested.lean` gives no message; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Description against the head: the paragraph on this folder and the sentence on #4629 agree with the head; the changes since `e1073a3` are corrections and add no section, supplier roadmap or declaration that it leaves unstated.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; one object shared, as in the previous review: the Remark 5.5.6 comparison, whose general form this roadmap owns (§9.7). #4629 changes this README, conflicts with it and adds §§9.7, 11.10, 11.11 with the same subjects; the description states the order. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 is added by this pull request and by #3027 and is not cited by this README: the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 4 passages compared with 1 source (the two sentences of §10.4(d) with Bad08 Theorem 2.7 and Proposition 3.8(c); the parenthesis of (b) and the two Checks have no held source text beside them), none shared beyond standard names; largest share of locators CS17, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §11.9 is the genericity input of Liu–Tian–Xiao–Zhang–Zhu 2022 for Rankin–Selberg motives. Rests on the README's references and on CS17 as read.

Scope: mainstream mathematics — headline targets are Caraiani–Scholze, Annals of Mathematics 186 (2017), 649–766 (venue read on the article's first page); inputs from Inventiones Mathematicae 108 (1992) and 172 (2008), Astérisque 257 (1999), as the README lists them. No cited author matches the pull request's author. Extends a roadmap on `main`.

## Not verifiable

- [Kot92a], the source of §10.4(b): cited without the text. The locators this change adds (Theorem 1, p. 657; (5.5), p. 663; pp. 654–656, 659; Lemma 4.2, p. 660) and what is said of its Shimura datum, its representation and its constant `N` were not read against it; the convention was checked only by the two computed instances in the table.
- The head of #4629 was not opened this round; what it adds to this README rests on the computed overlap list and the earlier reviews.
- The description's counts over the whole pull request concern other folders and were not checked here.

## Source issues

- none

## For the human reviewers

- none
