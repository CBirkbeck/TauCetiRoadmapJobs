# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #7284 at 0aacbae)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 64 changed lines since `7bd4391`. The change replaces whole-layer citations of AutomorphicLFunctionsAndLocalFactors by section citations in `README.md`, adds AnalyticNumberTheoryPartII §§5.3g–5.3h and AnalyticNumberTheoryPartI §2.3a where a section uses them, and touches no statement, heading or Lean declaration; every cited section exists at this head and states what the citing section uses, and the dependency and section checks show no upward edge, cycle or unresolved id. Accepted, with five small corrections (one of them on untouched text) and one format note, none blocking; nothing is left for a human to decide.

## C01 — Four layer `### Dependencies` paragraphs now list fewer AutomorphicLFunctionsAndLocalFactors sections than the `*Needs:*` lines of their own sections

A reader who takes a layer's Dependencies paragraph as the list of what the layer needs is now told less than the layer's sections say. On `main` these paragraphs cited whole layers (`AL.1–AL.3`, `AL.1–AL.2`, `AL.0–AL.3`, `AL.1–AL.4`), which covered every section used; the enumerations that replace them do not.

- Layer R16.0 (line 195) lists AL.1.3.2, AL.2.1.4, AL.3.2.3, AL.3.3.2; the `*Needs:*` of R16.0.1 (lines 171–173) also has AL.1.3.3, AL.2.1.5, AL.2.2.3, AL.3.2.1 and AL.3.2.2.
- Layer R16.3 (line 796) omits AL.1.1.1, AL.1.2.1, AL.1.2.3 (R16.3.1), AL.1.3.2–AL.1.3.3 (R16.3.5), and AL.1.2.4, AL.1.4.2, AL.1.4.3 (R16.3.6).
- Layer R16.5 (line 998) omits AL.2.1.2 (R16.5.1).
- Layer R17.4 (line 2654) omits AL.3.9.5 and AL.3.9.6 (the converse theorems of R17.4.12, R17.4.14, R17.4.15, R17.4.17), AL.3.6.1–AL.3.6.3, AL.3.4.1, AL.3.3.1, AL.3.3.8, AL.3.2.1, AL.3.2.2, AL.2.1.2 and AL.1.3.2–AL.1.3.3.

The section-level `*Needs:*` lines carry all of these, so no prerequisite is lost from the schedule. The smallest change is to make each paragraph the union of its sections' AutomorphicLFunctionsAndLocalFactors citations.

## C02 — Three sections now name, in their text, supplier sections that their `*Needs:*` lines do not list

Once the text names the exact section, a reader expects to find it on the `*Needs:*` line.

- R16.5.4 (line 984) takes the local root numbers "in AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1 and AL.3.3.2's convention", and its `*Needs:*` (line 988) has no AL.3.3.2: the change replaced `AL.3` there by §AL.2.4.1. If the Godement–Jacquet ε-factor of §AL.2.1.5 is the one meant (it is the factor of §AL.2.4.1's completion), cite that in line 984; otherwise add AL.3.3.2 to line 988.
- R16.3.5 (line 677) takes its rank-one constants from §AL.1.3.1; its `*Needs:*` (line 691) lists AL.1.3.2–AL.1.3.3 only.
- R17.4.12 (line 2325) uses §§AL.1.4.2, AL.2.1.4, AL.2.1.5, AL.3.2.3 and AL.3.3.2; its `*Needs:*` (line 2343) lists AL.3.9.6, AL.3.3.1, AL.R.1 and AL.R.3.

In each case the missing section is reached through a listed one (AL.1.3.2 needs AL.1.3.1; R16.3.5 leads through R16.0.1 to AL.3.3.2; AL.3.9.6 fixes its conventions by §§AL.2.1.4, AL.3.2.3 and AL.3.3.2), so the build order is unaffected.

## C03 — In R17.5.5, rank-one stability is attributed to §AL.1.3.1 and ArithmeticGaloisRepresentations §2.7, and neither states it

Line 2725 says that stability for principal series and special representations "follows from the rank-one stability and product formulas supplied by AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 and ArithmeticGaloisRepresentations §2.7". §AL.1.3.1 gives ε and γ, the unramified-twist rule (3.28), the change of additive character (3.29) and `ε(s,ω,ψ)ε(1−s,ω⁻¹,ψ)=ω(−1)`; §2.7 gives the Gauss-sum constants, the unramified-twist formula and the root-number product. Neither states how ε behaves under a deeply ramified twist. The stability the argument uses is this roadmap's own target: R16.3.5 states `ε(s,π⊗χdet,ψ)=ω_π(c_χ)ε(s,χ,ψ)²` for every generic π and sufficiently ramified χ, and R17.5.5 already needs R16.3. The smallest change is to cite R16.3.5 for the stability in line 2725 and keep §AL.1.3.1 and §2.7 for the rank-one constants only. As the sentence stands, §AL.1.3.1 is also cited in the text and absent from the `*Needs:*` of line 2731, from which the change removed `AL.1`.

## C04 — `## Exact supplier contracts` does not name the new supplier sections AnalyticNumberTheoryPartII §§5.3g and 5.3h

The `*Needs:*` of R17.4.13a (line 2431) now takes the local and vector-space Fourier and Poisson theory from AnalyticNumberTheoryPartII §§5.3g and 5.3h; this is the only place the README names that roadmap, and the contracts under "From roadmaps" (which do name AnalyticNumberTheoryPartI §2.3a, line 3651) have no entry for it. A sentence there, saying that §5.3g supplies the local characters, self-dual measures and Fourier inversion on a vector space with a nondegenerate pairing and §5.3h the adelic Schwartz–Bruhat space and Poisson summation used for the Weil representation of R17.4.13a, would complete the list.

## C05 — Untouched text: `README.md`, line 3201, cites AlgebraicModularFormsAndSerreWeights R15.2, a label that roadmap does not have

The sentence takes a base change from "AlgebraicModularFormsAndSerreWeights R15.2". That README carries the former labels R15.1, R15.5 and R15.6 (in the table at its line 1693) and no R15.2, at this head and on `main`. This is for a separate pull request: cite the section of that roadmap which states the base change.

## N01 — Some changed `*Needs:*` and Dependencies lists write the supplier's sections without a section sign

Lines 796, 958, 968, 988, 2433, 2654 and 2731 write `AutomorphicLFunctionsAndLocalFactors AL.1.3.1, AL.1.4.4, AL.2.1.4 …`, while lines 195, 948, 998, 2434 and 2538 of the same change write `AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2, …`. I ran the repository's citation reader on each of these lines and every listed id is read as a section of AutomorphicLFunctionsAndLocalFactors (the `AL.` prefix cannot be an id of this roadmap), so no edge is lost; the `§§` form throughout would be the uniform one.

## Verified sound

Scope and fit: the change adds no section, no target and no source; it passes without more.

Adversarial table (the diff changes no statement; rows are statements the changed citations point at, computed on both sides).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| R16.6.6 weight-one factor, citing AL.1.4.4 | real principal parameter `1⊕sgn`: `(a₁,t₁)=(0,0)`, `(a₂,t₂)=(1,0)` | AL.1.4.4 shifts `0,1` give `Γ_ℝ(s)Γ_ℝ(s+1)=π^(−s−1/2)·2^(1−s)√π·Γ(s)=2(2π)^(−s)Γ(s)=Γ_ℂ(s)`; README says `Γ_ℂ(s)`; ε=`i⁰·i¹=i` | agree | none |
| R16.3.5 change of ψ, citing §AL.1.3.1 | principal series `π(χ₁,χ₂)`, `ψ_a` | (3.29) twice: `χ₁(a)χ₂(a)·|a|^(2(s−1/2))=ω_π(a)|a|^(2s−1)`; README: `ω_π(a)|a|^(2s−1)` | agree | none |
| R16.4.2 expansion, citing §AL.3.4.1 | n=2 | index set `N₁(K)\GL₁(K)=K^×`, coefficient against `ψ_N(u)⁻¹`; README: `Σ_{a∈F×}W(diag(a,1)g)`, `ψ(−x)` | agree | none |
| R16.5.2 converse, citing AL.3.9.5 | n=2 | twists of rank `1≤m≤n−1=1`: all idele-class quasicharacters; README: every Hecke quasicharacter | agree | none |
| R16.5.4 completion, citing §AL.2.4.1 | n=1 against n=2; global `a∈F×` | n=1: `A=|D_K|N𝔣`, `ε(s)=W·A^(1/2−s)`; README n=2: `A=|Disc|²N𝔣`, exponent of the discriminant = rank; `∏_v ω_v(a)|a|_v^(2s−1)=1` | consistent | C02 (AL.3.3.2) |
| R17.4.17 entireness, citing §§AL.3.5.3, AL.3.6.1, AL.3.6.2 | `π×AI³θ`, ranks 2 and 3 | AL.3.6.1: entire when `n≠m`; here `3≠2`; norm case handled separately in README | agree | none |
| R17.4.12 / R17.4.14, citing AL.3.9.6 | n=3, S=∅ and S≠∅ | twists of rank `1≤m≤1`: GL₁; S≠∅ gives agreement outside S only; README completes the excluded places itself | agree | none |
| R17.4.13a Fourier input, citing AnalyticNumberTheoryPartII §§5.3g, 5.3h | symmetric pairing (τ=1), number field F | §5.3g: `f̂̂(x)=f(−τx)=f(−x)`; §5.3h Poisson on `V_𝔸`; R17.4.13a is over a number field, the range §5.3g covers | agree | C04 |
| R17.5.5 centre comparison, citing AnalyticNumberTheoryPartI §2.3a | quotient character with `ω_v(ϖ_v)=1` almost everywhere | §2.3a: pole only for `ω=|·|^(it)`; `q_v^(−it)=1` for almost all v forces t=0, so ω=1 | agree | none |
| R17.5.5 stability, citing §AL.1.3.1 | deeply ramified twist | §AL.1.3.1 has (3.27)–(3.29) and the product `ω(−1)`; no ramified-twist rule; R16.3.5 has `ω_π(c_χ)ε(s,χ,ψ)²` | pointer wrong, route supported | C03 |

Supplier citations of the `*Needs:*` lines of every section the change touches, the unchanged citations on those lines included (each opened at this head).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R16.0.1 | SmoothRepresentationsOfLocalGroups Layers SR.0–SR.4 | yes | yes | smooth category, Hecke algebras, induction and Jacquet functors, admissible complex representations, Satake |
| R16.0.1 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes | *classical-llc-normalization*: owns the classical `GL_n` correspondence rec, with duals; all n, so n=2 and 3 |
| R16.0.1 | ClassFieldTheory Layer 9 | yes | yes | the local Weil group, its topology, degree and reciprocity, arithmetic normalization |
| R16.0.1 | ArithmeticGaloisRepresentations §§2.4–2.5 | yes | yes | Weil–Deligne adapter, agreement with SR.5.2, local factors |
| R16.0.1 | ArithmeticGaloisRepresentations §2.7 | yes | yes | rank-one constants by finite Gauss sums |
| R16.0.1 | ArithmeticGaloisRepresentations Layer 3 | yes | yes | conductors; §3.3 has `a(r,N)=Sw(r)+dim V−dim(ker N)^I` |
| R16.0.1 | ClassicalArithmeticCompletion §7.12b | yes | yes | ε of Weil representations, induction in degree zero, λ-constants |
| R16.0.1 | AutomorphicLFunctionsAndLocalFactors AL.1.3.2–AL.1.3.3 | yes | yes | rank-one zeta integral and its distribution form |
| R16.0.1 | AutomorphicLFunctionsAndLocalFactors AL.2.1.4 | yes | yes | standard L-factor |
| R16.0.1 | AutomorphicLFunctionsAndLocalFactors AL.2.1.5 | yes | yes | Godement–Jacquet functional equation, ε |
| R16.0.1 | AutomorphicLFunctionsAndLocalFactors AL.2.2.3 | yes | yes | newvector conductor exponent |
| R16.0.1 | AutomorphicLFunctionsAndLocalFactors AL.3.2.1–AL.3.2.3 | yes | yes | local Rankin–Selberg integrals, convergence, L-factor |
| R16.0.1 | AutomorphicLFunctionsAndLocalFactors AL.3.3.2 | yes | yes | local functional equation |
| R16.0.1 | AutomorphicLFunctionsAndLocalFactors AL.R.2 | yes | yes | archimedean `GLₙ` parameters |
| R16.2.8 | AutomorphicLFunctionsAndLocalFactors AL.0.3.1 | yes | yes | `S(F)`, `F^×`-action |
| R16.2.8 | AutomorphicLFunctionsAndLocalFactors AL.2.1.5 | yes | yes | local functional equation for the Weyl action |
| R16.2.8 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes | *whittaker-functionals*: dimension one for irreducible infinite-dimensional `GL₂` |
| R16.3.5 | AutomorphicLFunctionsAndLocalFactors AL.2.2.3 | yes | yes | conductor exponent as least level |
| R16.3.5 | ArithmeticGaloisRepresentations Layer 3 | yes | yes | §3.3: `a(Sp(n)⊗χ)=n−1` for unramified χ, `n·a(χ)` otherwise |
| R16.3.5 | ArithmeticGaloisRepresentations §2.7 | yes | yes | rank-one constants |
| R16.3.5 | AutomorphicLFunctionsAndLocalFactors AL.1.3.2–AL.1.3.3 | yes | yes | rank-one functional equation; reaches AL.1.3.1 (C02) |
| R16.3.5 | AutomorphicLFunctionsAndLocalFactors AL.2.1.4 | yes | yes | standard L-factor |
| R16.3.5 | AutomorphicLFunctionsAndLocalFactors AL.2.1.5 | yes | yes | ε-factor |
| R16.4.1 | AutomorphicLFunctionsAndLocalFactors AL.2.2 | yes | yes | the group AL.2.2.1–AL.2.2.5, GL₂ newvectors |
| R16.4.1 | AutomorphicLFunctionsAndLocalFactors AL.R.3 | yes | yes | restricted tensor realization, spherical reference vectors |
| R16.4.1 | AutomorphicLFunctionsAndLocalFactors AL.3.4.2 | yes | yes | global Whittaker factorization |
| R16.4.1 | AutomorphicSpectralTheory §§4.4–4.6 | yes | yes | `L²_disc=L²_cusp⊕L²_res`, finite multiplicity, central-character restriction; the cuspidal part is imported there from ALS.F.6 |
| R16.4.2 | ArithmeticGaloisRepresentations §2.7 | yes | yes | Global inputs: trace character, self-dual measures; it hands the Schwartz–Bruhat space to AnalyticNumberTheoryPartII §§5.3g–5.3h |
| R16.4.2 | AutomorphicLFunctionsAndLocalFactors AL.3.4.1 | yes | yes | `GL(n)` expansion, n≥2; index set `K^×` at n=2 |
| R16.4.2 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes | *whittaker-functionals* |
| R16.4.4 | AutomorphicFormsOnReductiveGroups §5.8 | yes | yes | eigensystem as a ring map `θ:T→Λ` with a nonzero class |
| R16.4.4 | AutomorphicFormsOnReductiveGroups §7.3 | yes | yes | `p^(−1/2)R_p` has eigenvalue `a_p/p^((k−1)/2)` |
| R16.4.4 | AutomorphicLFunctionsAndLocalFactors AL.3.7.1 | yes | yes | strong multiplicity one, cuspidal |
| R16.4.4 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes | yes | isobaric sums |
| R16.4.4 | ArithmeticGaloisRepresentations §§2.1–2.2 | yes | yes | decomposition groups, inertia and Frobenius |
| R16.4.4 | ArithmeticGaloisRepresentations §§5.3–5.4 | yes | yes | recognition on a dense set; rank-two trace and determinant |
| R16.4.4 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | residual modularity witness; named as owner in a remark, not used |
| R16.4.6 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | cusp forms and cuspidal automorphic representations |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors AL.1.3.1 | yes | yes | rank-one ε, γ |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors AL.2.1.2 | yes | yes | Godement–Jacquet integral |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors AL.2.1.4 | yes | yes | standard L-factor |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors AL.2.2.5 | yes | yes | normalized Whittaker newvector |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors AL.3.3.7 | yes | yes | ramified test vector, `Z=L` |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.1 | yes | yes | local integrals, `n>m≥1` covers 2×1 |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | pair L-factor |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.6 | yes | yes | unramified test, `Ψ₀=L` |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes | yes | unfolding; adjacent rank needs no projection |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors AL.2.2 | yes | yes | GL₂ newvectors |
| R16.5.1 | ArithmeticGaloisRepresentations §2.7 | yes | yes | Global inputs, as for R16.4.2 |
| R16.5.2 | AutomorphicLFunctionsAndLocalFactors AL.1.3.1 | yes | yes | |
| R16.5.2 | AutomorphicLFunctionsAndLocalFactors AL.1.4.2 | yes | yes | archimedean factors |
| R16.5.2 | AutomorphicLFunctionsAndLocalFactors AL.2.1.4 | yes | yes | |
| R16.5.2 | AutomorphicLFunctionsAndLocalFactors AL.2.1.5 | yes | yes | ε-factor |
| R16.5.2 | AutomorphicLFunctionsAndLocalFactors AL.2.4.1 | yes | yes | global standard function, n≥1 |
| R16.5.2 | AutomorphicLFunctionsAndLocalFactors AL.3.3.8 | yes | yes | Satake bound |
| R16.5.2 | AutomorphicSpectralTheory §§0.48–0.49 | yes | yes | real reductive foundations; smooth Fréchet globalization |
| R16.5.2 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes |  |
| R16.5.4 | AutomorphicLFunctionsAndLocalFactors AL.1.3.1 | yes | yes | |
| R16.5.4 | AutomorphicLFunctionsAndLocalFactors AL.1.4.2 | yes | yes | |
| R16.5.4 | AutomorphicLFunctionsAndLocalFactors AL.1.6.1 | yes | yes | ε product, ψ-independence, conductor formula |
| R16.5.4 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes | yes | completion and functional equation |
| R16.6.6 | AutomorphicLFunctionsAndLocalFactors AL.1.4.4 | yes | yes | real GL₂ coordinates, table row "Real principal" |
| R16.6.6 | AutomorphicFormsOnReductiveGroups §§7.2–7.3 | yes | yes | adelization for `k≥1`, so weight one; Hecke normalization |
| R16.6.6 | AutomorphicSpectralTheory §§0.48–0.49 | yes | yes |  |
| R16.6.6 | ModularForms Layer 4 | yes | yes | primitive associates, conductor of an eigenform |
| R16.6.6 | AutomorphicLFunctionsAndLocalFactors AL.2.2 | yes | yes | GL₂ newvectors |
| R17.4.12 | AutomorphicLFunctionsAndLocalFactors AL.3.9.6 | yes | yes | n=3: `GL₁` twists unramified at S; agreement outside S when S≠∅ |
| R17.4.12 | AutomorphicLFunctionsAndLocalFactors AL.3.3.1 | yes | yes | L-factors of irreducible generic normalized inductions |
| R17.4.12 | AutomorphicLFunctionsAndLocalFactors AL.R.1 | yes | yes | archimedean Whittaker models and globalizations |
| R17.4.12 | AutomorphicLFunctionsAndLocalFactors AL.R.3 | yes | yes | restricted tensors |
| R17.4.12 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | the cuspidal carrier that is twisted; the twist by `χ∘det` is not an item of ALS.F.6 but preserves each defining condition |
| R17.4.12 | LocalFieldsRamification Layer 1 | yes | yes | a former label: that README's table sends it to the unit filtration and its graded pieces, now in Tau Ceti |
| R17.4.13a | AnalyticNumberTheoryPartII §5.3g | yes | yes | number fields only, as R17.4.13a |
| R17.4.13a | AnalyticNumberTheoryPartII §5.3h | yes | yes | adelic Schwartz–Bruhat, Poisson |
| R17.4.13a | AutomorphicLFunctionsAndLocalFactors AL.1.3.1 | yes | yes | |
| R17.4.13a | AutomorphicLFunctionsAndLocalFactors AL.1.3.2 | yes | yes | rank-one zeta integral |
| R17.4.13a | AutomorphicLFunctionsAndLocalFactors AL.1.3.3 | yes | yes | distribution form |
| R17.4.13a | AutomorphicLFunctionsAndLocalFactors §AL.2.1.2 | yes | yes | |
| R17.4.13a | AutomorphicLFunctionsAndLocalFactors §AL.3.2.1 | yes | yes | |
| R17.4.13a | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| R17.4.13a | ArithmeticGaloisRepresentations §2.7 | yes | yes | Global inputs |
| R17.4.13a | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | cusp forms |
| R17.4.13b | AutomorphicLFunctionsAndLocalFactors AL.R.2 | yes | yes |  |
| R17.4.13b | AutomorphicLFunctionsAndLocalFactors AL.R.3 | yes | yes |  |
| R17.4.13b | AutomorphicLFunctionsAndLocalFactors AL.3.4.1 | yes | yes | Fourier expansion |
| R17.4.13b | AutomorphicLFunctionsAndLocalFactors AL.3.6.1 | yes | yes | pole criterion |
| R17.4.13b | AutomorphicLFunctionsAndLocalFactors AL.3.6.3 | yes | yes | nonvanishing on `Re(s)≥1` |
| R17.4.13b | AutomorphicLFunctionsAndLocalFactors §§AL.3.9.5 and AL.3.9.6 | yes | yes | irreducible generic `Π` only, as the sentence says |
| R17.4.13b | ArithmeticGaloisRepresentations §2.7 | yes | yes | Gauss-sum constant, test-function evaluations, root-number product |
| R17.4.13b | AnalyticNumberTheoryPartI §2.3a | yes | yes | `Λ_H(ω,s)=W(ω)Λ_H(ω⁻¹,1−s)` for unitary ω |
| R17.4.13b | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes |  |
| R17.4.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| R17.4.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes | local functional equation |
| R17.4.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.9.5 | yes | yes | n≥2, twists to rank n−1 |
| R17.4.14 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | with its `cuspidalRepresentation` |
| R17.4.14 | GlobalNumberFields Layer 9 | yes | yes | `HeckeCharacter K` |
| R17.4.14 | ClassFieldTheory Layer 11 | yes | yes | global Artin reciprocity |
| R17.4.14 | ArithmeticGaloisRepresentations §2.7 | yes | yes | as for R17.4.13b |
| R17.4.14 | AnalyticNumberTheoryPartI §2.3a | yes | yes |  |
| R17.4.14 | AutomorphicLFunctionsAndLocalFactors AL.3.9.6 | yes | yes | n=3 |
| R17.4.17 | AutomorphicLFunctionsAndLocalFactors AL.R.2 | yes | yes |  |
| R17.4.17 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes |  |
| R17.4.17 | ArithmeticGaloisRepresentations §2.7 | yes | yes | as for R17.4.13b |
| R17.4.17 | ArithmeticGaloisRepresentations §§2.4–2.5 | yes | yes | Weil–Deligne parameters and factors |
| R17.4.17 | AnalyticNumberTheoryPartI §2.3a | yes | yes |  |
| R17.4.17 | AutomorphicLFunctionsAndLocalFactors AL.3.6.1 | yes | yes | entire when the ranks differ; here 3≠2 |
| R17.4.17 | AutomorphicLFunctionsAndLocalFactors AL.3.6.2 | yes | yes | global functional equation |
| R17.4.17 | AutomorphicLFunctionsAndLocalFactors AL.3.9.5 | yes | yes | n=2 |
| R17.4.17 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes | yes | isobaric strong multiplicity one |
| R17.4.17 | AutomorphicLFunctionsAndLocalFactors AL.4.2.1 | yes | yes | transport of supplied ramified factor equalities; the equalities are inputs, which R16.0.1 supplies |
| R17.4.17 | AutomorphicSpectralTheory §3.6a | yes | yes | strip bounds for every rank pair |
| R17.4.17 | ClassicalArithmeticCompletion §§7.12b–7.12c | yes | yes | λ-constants, degree-zero inductivity; completed finite-image Artin functions |
| R17.4.17 | ClassFieldTheory Layers 9 and 11 | yes | yes | written `Layers9,11` |
| R17.5.5 | AnalyticNumberTheoryPartI §2.3a | yes | yes | pole criterion and functional equation |
| R17.5.5 | AutomorphicLFunctionsAndLocalFactors AL.2.1.5 | yes | yes | |
| R17.5.5 | AutomorphicLFunctionsAndLocalFactors AL.2.4.1 | yes | yes | |
| R17.5.5 | ArithmeticGaloisRepresentations §§2.4–2.5 | yes | yes | local parameters |
| R17.5.5 | ArithmeticGaloisRepresentations §2.7 | yes | yes | rank-one constants; no ramified-twist stability (C03) |
| R17.5.5 | ClassicalArithmeticCompletion §7.12b | yes | yes | inductive local constants |
| R17.5.5 | ClassicalArithmeticCompletion §7.12c | yes | yes | functional equation of finite-image Artin functions |

The citations the change writes in prose and in the Dependencies paragraphs (§§AL.3.4.1–AL.3.4.3, AL.3.7.1–AL.3.7.3, AL.3.6.1, AL.3.6.2, AL.3.9.6, AL.4.1.1, AL.4.2.1, AL.2.2.3, AL.2.2.4, AL.0.3.1) were opened the same way and state what the citing sentence uses; the exceptions are C02 and C03.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison, CompletedCohomologyAndLocalGlobalCompatibility, AutomorphicFormsOnReductiveGroups, AutomorphicSpectralTheory; nothing shared (the change adds no object; the local factors cited stay owned by AutomorphicLFunctionsAndLocalFactors, the Fourier theory by AnalyticNumberTheoryPartII §§5.3g–5.3h).

Record against `main`: no heading, layer, item or Lean declaration is removed, renumbered or retitled; `Suggested.lean` is byte-identical to the merge base.

Dependency check: `depcheck: 52 roadmaps, 191 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.

- Source locators checked against the text: 5, all of `deligne73` in the Source line of R17.4.17 (Proposition 3.8, p. 530, `deligne73` line 792; Théorème 4.1, p. 535, line 901; (5.6.2), p. 549, line 1287; §5.11, p. 551, line 1335; §8.12, p. 572, line 1972); all correct.
- Seeded sample: three targets lie in sections the change touches ("The Whittaker-type-module bridge for the adjoint lift", "Cubic monomial input", "All-place comparison"); the change alters only their supplier citations, checked above. The other ten lie in untouched, unaffected text.
- Cross-roadmap citations resolved: 34 distinct sections of AutomorphicLFunctionsAndLocalFactors, 2 of AnalyticNumberTheoryPartII, 1 of AnalyticNumberTheoryPartI, 1 of ArithmeticGaloisRepresentations (§2.7), all at this head; and, for the unchanged citations on the `*Needs:*` lines of the touched sections, the cited sections of the eleven other suppliers in the table above (SmoothRepresentationsOfLocalGroups, ClassFieldTheory, ArithmeticGaloisRepresentations, ClassicalArithmeticCompletion, AutomorphicSpectralTheory, AutomorphicFormsOnReductiveGroups, AlgebraicModularFormsAndSerreWeights, ArithmeticLocallySymmetricSpaces, ModularForms, LocalFieldsRamification, GlobalNumberFields).
- Citation reader run on the 19 changed lines that carry citations: every id read as intended.
- Library declarations opened: none (the change touches no declaration).
- Elaboration of `Suggested.lean`: exit 0, 19 warnings, all `declaration uses 'sorry'`; the targeted build passed in the automatic checks.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is about form and is not raised.
- Core flag: `metadata.toml` has `core = true` (math.NT).

Downstream use: not re-run (a review of a change that alters no statement).

Source independence: changed passages only: the 32 changed lines compared with 2 sources (`jl70`, `deligne73`), none shared (they add section ids and a few connecting words); largest share `langlands80`, 24 of 203 source citations on the Source lines; contents not compared (the diff adds, removes or reorders no layer).

Research link: Layers R16–R17 state the GL₂ local and global theory of Jacquet–Langlands (1970) and the transfers of Langlands (1980), Gelbart–Jacquet (1978) and Jacquet–Piatetski-Shapiro–Shalika (1979) that solvable Artin automorphy and modularity lifting use; README sources and summary.

Scope: mainstream mathematics — Jacquet–Langlands, Springer Lecture Notes in Mathematics 114 (1970), and Deligne, Antwerp 1972 proceedings (Springer LNM 349, 1973), both read in the cached texts; Gelbart–Jacquet, Ann. Sci. ENS 11 (1978), as the README's Numdam link gives it. The change adds no section, target or source.

## Not verifiable

- `jpss79`, `henniart83`, `henniart02`, `converse`, `cogdell-fields`, `mr00`, `carayol86`, `gj78` (Source lines of the three sampled targets in touched sections): not in the sources cache; untouched by the change and not fetched for it.
- `casselman73`: recorded as uncertified; cited by locator only.

## Source issues

- none

## For the human reviewers

- none
