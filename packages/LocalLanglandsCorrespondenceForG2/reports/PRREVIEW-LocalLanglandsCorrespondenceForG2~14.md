# Review of LocalLanglandsCorrespondenceForG2 (pull request #7284 at 0aacbae)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 40 changed lines since `7bd4391`. Every narrowed citation of AutomorphicLFunctionsAndLocalFactors was read against the section it now names. Changes are needed: the *Needs:* line of §3.11 no longer lists the global Rankin–Selberg functional equation its statement and route rest on, and the *Needs:* line of §3.10 names two sections that state the Rankin–Selberg factor for generic pairs only, while §3.10 defines it for every irreducible pair. There are four small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — The *Needs:* line of §3.11 no longer lists the global Rankin–Selberg functional equation, which parts (ii)(a) and (ii)(b) are derived from

The prerequisite graph built from the *Needs:* lines now lets §3.11 be scheduled without AutomorphicLFunctionsAndLocalFactors §AL.3.6.2, although the route of (ii)(a) says "the functional equation is that of A × T, summand by summand (AL.3.6.2)" and (ii)(b) takes "the product of the equations of AL.3.6.2".

At the merge base the line read "AL.1.4, AL.R.2 and AL.3 (AL.3.6.2)", a citation of the whole layer with the section as a gloss. The head (line 586) reads "AL.1.4, AL.R.2 and §AL.3.7.2 (AL.3.6.2)". The parenthesis now reads as a gloss of strong multiplicity one, and the project's citation reader takes from this line the three needs AL.1.4, AL.R.2 and AL.3.7.2 only. The edge is not recovered through §AL.3.7.2 either: its needs are AL.3.7.1, AL.3.6.1 and AL.R.4, and those of AL.3.7.1 and AL.3.6.1 do not include AL.3.6.2.

Smallest change: write "AutomorphicLFunctionsAndLocalFactors §§AL.1.4, AL.R.2, AL.3.6.2 and AL.3.7.2".

## R02 (P2) — §3.10 defines γ(s, π × τ, ψ) for every irreducible π and τ, but the two sections its *Needs:* line now names give the Rankin–Selberg factor for generic pairs only

The line (572) now says exactly which sections supply "the Rankin–Selberg factor" of Lif(π) × τ: §§AL.3.2.3 and AL.3.3.2. Both work under "Generic irreducible inputs". Lif(π) need not be generic: for the trivial representation of G₂(F) the parameter v ∘ L(π) is unramified with Frobenius eigenvalues `q^3, …, q^(−3)`, so Lif(π) is the trivial representation of GL₇(F), which has no Whittaker functional. τ ranges over all of Irr(GL_r(F)) as well. An implementer holding only the two cited sections cannot define the left side at such π.

The extension to all irreducible pairs, as the product over Langlands data, is EndoscopicTransferAndUnitaryTraceComparison §10.29 ("This includes nongeneric quotients and their canonical analytic factor definitions"), which the route of §3.11 already cites. The whole-layer citation at the merge base did not supply it either; the rewritten line is where it now shows.

Smallest change: add "EndoscopicTransferAndUnitaryTraceComparison §10.29 (the factors of nongeneric irreducible pairs through their Langlands data)" to the *Needs:* line of §3.10.

## C01 — The scope bullet on Rankin–Selberg theory names three sections for seven subjects, and one of them is used nowhere else

In "Scope and ownership" (line 1195) the bullet lists "Rankin–Selberg factors, isobaric sums and strong multiplicity one, boundary nonvanishing, the Jacquet–Shalika bound and unramified L-group factors" and now cites "§§AL.3.2.3, AL.3.3.2 and AL.4.2.1". The first two state the local factor and its functional equation only; strong multiplicity one for isobaric sums is §AL.3.7.2, boundary nonvanishing §AL.3.6.3, the Jacquet–Shalika bound §AL.3.3.8, the global functional equation §AL.3.6.2. §AL.4.2.1 is the transport of supplied local parameter comparisons; no layer cites it, and the supplier contracts (line 1269) name §§AL.4.1.1 and AL.4.2.2 for the unramified L-group factor instead.

The bullet would be right as "§§AL.3.2.3, AL.3.3.2, AL.3.3.8, AL.3.6.2, AL.3.6.3, AL.3.7.2, AL.4.1.1 and AL.4.2.2".

## C02 — The Dependencies paragraph of Layer 2 omits §AL.3.6.3, which §2.3 needs

The second *Needs:* line of §2.3 (line 408) cites "§§AL.3.6.3, AL.3.7.2", the first for the nonvanishing of `L^S(s, Σ, std)` at s = 1. The Dependencies of Layer 2 (line 444) list "AL.1.4, AL.R.2, AL.3.6.2 and AL.3.7.2" only. Add AL.3.6.3 there.

## C03 — The *Needs:* line of §2.4 no longer names the section that defines the GL₈ gamma factor in its statement

§2.4 asserts γ(s, σ, spin, ψ) = γ(s, SpinLift(σ), ψ), "the right the standard factor of GL₈". At the merge base the line cited the whole layer AL.3; the head (line 418) cites §AL.3.6.2 alone from that layer. The local factor is §AL.3.3.2 with §AL.3.2.3 (at m = 1 the factor is the standard one). The edge survives through the needs of §AL.3.6.2, so nothing is scheduled wrongly; the line would be complete as "§§AL.3.2.3, AL.3.3.2 and AL.3.6.2".

## C04 — Untouched text: README.md, the contracts of "Exact supplier contracts" and the *Needs:* lines that cite them — 24 statements are still left for suppliers to provide

The README on `main` declares 24 contracts on other roadmaps (the spin-pole converse over totally real fields, the classical-packet statements on ModularityAndLanglandsExtensions, the similitude-theta statements on MetaplecticAutomorphicForms, and the others). This pull request neither adds nor changes any of them. For a separate pull request: state each in its supplier as a new section at the end of the layer named in the contract and cite that section, or state it in this roadmap where it is special to it.

## N01 — Four changed lines list the supplier's sections without a sign

The Dependencies of Layers 2 and 3 (lines 444, 653) write "AutomorphicLFunctionsAndLocalFactors, AL.1.4, AL.R.2, AL.3.6.2 and AL.3.7.2", and the *Needs:* lines of §2.4 and §3.11 (lines 418, 586) continue a signed id with unsigned ones ("§AL.3.6.2 (…), AL.1.4 and AL.R.2"). The citation reader takes every one of these ids today. The house form is one sign for the list: "AutomorphicLFunctionsAndLocalFactors §§AL.1.4, AL.R.2, AL.3.6.2 and AL.3.7.2".

## N02 — "(including AL.3.3.8)" in the Dependencies of Layer 8 repeats an id the list now carries

Line 978 reads "§§AL.3.3.8, AL.3.6.3, AL.3.7.2 (including AL.3.3.8)"; the parenthesis is left from the whole-layer citation and can go.

## Verified sound

Citations of other roadmaps in the changed *Needs:* lines and Dependencies paragraphs. The change alters only the citations of AutomorphicLFunctionsAndLocalFactors; every other item on these lines is as at the merge base.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 (first statement) | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | isobaric sum over a number field determined by almost all unramified components |
| 2.3 (second statement) | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.3, AL.3.7.2 | yes | yes | `L^S(s, Π_i × 1)` has no zero on Re s ≥ 1; a pole, not a zero, when Π_i is trivial |
| 2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | global equation with local ε-factors; local γ is §AL.3.3.2 (C03) |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.3.6.2, AL.3.7.2 | yes | yes | AL.3.6.3 missing (C02) |
| 3.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | cuspidal A of GL₇ is the global parameter of σ′ |
| 3.10 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2 | yes | in part | generic pairs only (R02) |
| 3.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | AL.3.6.2 used and not listed (R01) |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.3.2.3, AL.3.3.2, AL.3.6.2, AL.3.7.2 | yes | yes | the four sections §§3.1, 3.10, 3.11 use |
| 5.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | SpinLift(Σ) = 1 ⊞ transfer from almost all places |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | — |
| 6.5 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.3, AL.3.7.2 | yes | yes | pole of `ζ^S · L^S(std)` at 1 needs `L^S(1, std) ≠ 0` |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.3, AL.3.7.2 | yes | yes | — |
| 8.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3, AL.3.3.8 | yes | yes | AL.3.3.8 gives the bound for a unitary cusp form at unramified places |
| 8.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | — |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.8, AL.3.6.3, AL.3.7.2 | yes | yes | N02 |
| 10.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | nearly equivalent GL₈ transfers are equal |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | — |
| 2.3 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | packets of bounded parameters of split Sp and quasi-split SO, modulo the outer automorphism for even SO; unchanged by the diff |
| 2.3 | ModularityAndLanglandsExtensions §§3.8, 3.17, 3.25, 5.1 | yes | yes | discrete global parameters, the isobaric `GL_N` transfer of §3.17(c), irreducible standard modules, generic transfer; unchanged |
| 2.3 | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | `W_ℝ`, `W_ℂ` and the archimedean correspondence for `GL_n`; unchanged |
| 2.3 | MetaplecticAutomorphicForms §§3.10, 3.34, 3.41, 3.45b | yes | yes | §3.41 is nonarchimedean and for generic σ, as used; the archimedean, global and Rallis statements are the contracts named on the line, which no section states (C04) |
| 2.4 | SmoothRepresentationsOfLocalGroupsPartII §§4.7, 5.5 | yes | yes | Steinberg isolated for split almost simple rank ≥ 2 (PGSp₆ has rank 3); tempered spherical is generic; the relative-generic-isolation contract is no section (C04) |
| 2.4 | AutomorphicLFunctionsAndLocalFactors AL.1.4, AL.R.2 | yes | yes | canonical archimedean factors and archimedean `GL_n` parameters; unsigned ids (N01) |
| 2.4 | AutomorphicLFunctionsAndLocalFactorsPartII, pgsp6-shahidi-spin-factor contract | no section | no | a contract on Layer 6, stated nowhere in the supplier; on `main` before this change (C04) |
| 2.4 | MetaplecticAutomorphicForms, pgsp6-pgso8-complex-theta contract | no section | no | a contract, on `main` before this change (C04) |
| 2.4 | EndoscopicTransferAndUnitaryTraceComparison §10.30 | yes | yes | `LLC_WD` for `GL_n` with agreement of standard and pair L, ε, γ factors |
| 3.1 | ExceptionalThetaCorrespondencesForG2 Layers 8 and 10 | yes | yes | lift tables and trichotomy; global exceptional lifts; unchanged |
| 3.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | as for 2.3 |
| 3.1 | ModularityAndLanglandsExtensions §§3.17, 3.25, 5.1 | yes | yes | the four contracts named beside them are no sections (C04) |
| 3.11 | ExceptionalThetaCorrespondencesForG2 Layers 5–8 (§§5.1, 5.9, 6.7, 8.3), §§10.3–10.5 | yes | yes | Howe duality for the cubic division pair and split E₆, the dichotomy, the three-pair statement, the global lift with its period and Steinberg criteria; the three contracts are no sections (C04) |
| 3.11 | EndoscopicTransferAndUnitaryTraceComparison §§4.7a, 10.29, 10.30, 11.0g | yes | yes | local Jacquet–Langlands, factors of Langlands quotients, `LLC_WD`; the cubic-global-jacquet-langlands contract is no section (C04) |
| 3.11 | ModularityAndLanglandsExtensions §§3.8, 3.17, 3.25, 5.1 | yes | yes | the symplectic-steinberg-generic-parameter contract is no section (C04) |
| 3.11 | AutomorphicLFunctionsAndLocalFactors AL.1.4, AL.R.2 | yes | yes | archimedean factors; unsigned ids (N01) |
| 3.11 | AutomorphicLFunctionsAndLocalFactorsPartII §10.0 | yes | yes | both statements used are there: subquotient of an induction from cuspidal support, and a cuspidal Σ of `GL_l` with a prescribed supercuspidal component, unramified on T |
| 3.11 | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | as for 2.3 |
| 3.11 | SmoothRepresentationsOfLocalGroupsPartII §1.10 | yes | yes | an isolated σ weakly contained in a Hilbert sum is a summand, with the product form |
| 3.11 | ClassFieldTheory Layers 5 and 10 | yes | yes | local invariant; global Brauer sequence and sum of invariants, for the degree-three D with prescribed invariants |
| 3.11 | BorelRegulators §3.1 | yes | yes | period equals index over a number field: a class of period 3 is a division algebra of degree 3 |
| 5.3 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | as for 2.3 |
| 5.3 | ModularityAndLanglandsExtensions §§3.17, 3.25 | yes | yes | — |
| 5.3 | ExceptionalThetaCorrespondencesForG2 Layer 8 and Layer 10 (§10.6) | yes | yes | §10.6: split G₂, globally generic cuspidal input, nonzero generic lift; cuspidal from a supercuspidal place with supercuspidal lift |
| 6.5 | ModularityAndLanglandsExtensions §3.27 | yes | yes | Xu's multiplicity formula for generic global parameters of `GSp_{2n}` |
| 6.5 | ExceptionalThetaCorrespondencesForG2, spin-pole-global-converse contract | no section | no | a contract on Layer 10, on `main` before this change (C04) |
| 8.1 | MetaplecticAutomorphicForms §§3.10, 3.41, 3.42, 3.45b | yes | yes | first occurrence, PGSO₈ lift, dichotomy, Steinberg vanishing at PGO₆; the three contracts are no sections (C04) |
| 8.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | as for 2.3 |
| 8.1 | ModularityAndLanglandsExtensions §§3.8, 3.17 | yes | yes | the symplectic-steinberg-generic-parameter contract is no section (C04) |
| 8.1 | SmoothRepresentationsOfLocalGroupsPartII §§5.4, 5.5 | yes | yes | irreducibility criterion for unramified principal series of an adjoint group; generic iff the full principal series |
| 8.2 | AutomorphicGaloisRepresentationsPartII AG2.2, AG2.5 | yes (layers) | in part | the layers give the `GL_m` constructions and the local comparison; the GSpin-valued representation and spin irreducibility are the kret-shin-gspin-galois contract (C04) |
| 8.2 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | as for 2.3 |
| 8.2 | ModularityAndLanglandsExtensions §§3.17, 3.25, 5.1 | yes | yes | the classical-discrete-packets contract is no section (C04) |
| 8.2 | Chebotarev Layer 10 | yes | yes | Dirichlet-density Chebotarev, enough to compare semisimple Galois representations from almost all Frobenius traces |
| 10.6 | ModularityAndLanglandsExtensions §3.27 | yes | yes | the symplectic-steinberg-generic-parameter contract is no section (C04) |

Adversarial table (the diff changes no statement; rows are the statements the changed citations rest on and those the remarks touch).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.3, sampled: `L^S(s, Σ, std) = ∏ L^S(s, Π_i)` nonzero at 1 via §AL.3.6.3 | Π_i cuspidal on GL₇; Π_i = trivial character of GL₁ | order at s = 1: 0 for GL₇ cuspidal; −1 (simple pole) for the trivial character; never positive | holds | none |
| 2.3, sampled: isobaric GL₈ sum fixed by almost all Satake classes (§AL.3.7.2) | 1 ⊞ A against A′ ⊞ 1 with A, A′ cuspidal on GL₇ | multisets {1, A}, {1, A′} agree iff A ≅ A′; multiplicities counted in §AL.3.7.2 | holds | none |
| 2.4: GL₈ factor through §AL.3.6.2 | GL₁ trivial pair over ℚ | supplier's Check: ε = 1; local γ = ε·L(1−s)/L(s) defined in §AL.3.3.2, a need of §AL.3.6.2 | holds; C03 | cite §§AL.3.2.3, AL.3.3.2 |
| 3.10: γ(s, π × τ, ψ) = γ(s, Lif(π) × τ, ψ) | π trivial; π generic supercuspidal | Lif(1) = 1_GL₇, exponents 3, 2, 1, 0, −1, −2, −3, nongeneric: outside §§AL.3.2.3, AL.3.3.2; supercuspidal case generic: inside | R02 | add EndoscopicTransferAndUnitaryTraceComparison §10.29 |
| 3.10 Check: exponent 7r, GL₁ twist | r = 1 | parameter dimension 7·1 = 7; multiplier μ(a)⁷·|a|^(7(s−1/2)); 8 would be the spin dimension | holds | none |
| 3.11 (ii): functional equation of A × T summand by summand | needs read by the citation reader on line 586 | read: AL.1.4, AL.R.2, AL.3.7.2; used: also AL.3.6.2; only AL.3.6.3, 3.6.4, 3.9.4–3.9.7, 5.1.3, 5.3.3 reach 3.6.2; none is a need of 3.7.2, 3.7.1 or 3.6.1 | R01 | cite §AL.3.6.2 with a sign |
| 6.5: `L^S(s, Σ′, spin) = ζ^S(s) L^S(s, Σ, std)` has a pole at 1 | generic parameter, a single cuspidal Π of GL₇ | order: −1 (ζ) + 0 (§AL.3.6.3) = −1 | holds | none |
| 8.1: Jacquet–Shalika bound excludes the values `q^(±1)` | q = 2, |λ| = (1.3, 1.2, 1) | bounds (0.707, 1.414); root values ≤ 1.3·1.2 = 1.56 < 2 and ≥ 0.64 > 0.5 | holds | none |
| 10.6, sampled: GL₈ transfers of Θ(Σ), Θ(Σ′) equal | Σ′ = Σ away from v₀ | agree at all places but one, so almost everywhere; §AL.3.7.2 gives equality, hence equal components at v₀ | holds | none |

- Source locators checked against the text: 5, all in GS (§4.3 on printed pp. 17–18, GS lines 732–747; Proposition 4.1 on p. 18, line 750; strong multiplicity one in §5.2 on p. 21, line 873; Lemma 12.5 on p. 37, line 1574; proof of Theorem 12.7(ii) ending on p. 40, lines 1660–1675). The sample falls in the changed passages at §§2.3 and 10.6 only.
- Supplier sections opened at this head: AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2, AL.3.3.8, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.7.1, AL.3.7.2, AL.4.1.1, AL.4.2.1, AL.4.2.2 (their statements are not changed by this pull request); EndoscopicTransferAndUnitaryTraceComparison §10.29.
- Cross-roadmap citations resolved: 17 rows above; none unresolved.
- Record against the merge base: 11 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Dependency check: `depcheck: 52 roadmaps, 188 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- `Suggested.lean` is unchanged from the merge base; the worker's targeted build passed at this head and was not rerun. No library declaration is added or changed, so none was opened.
- Changes outside the folder: all under the roadmap folders the pull request owns; none elsewhere.
- Pull request text: the description's first bullet covers this folder's change; no sentence is contradicted by the head.

Overlap check: read ExceptionalThetaCorrespondencesForG2, LanglandsParametersAndPacketsDictionary, AutomorphicLFunctionsAndLocalFactorsPartII (their references to this roadmap); nothing shared: the change adds no object, and each cites this roadmap as the owner of the G₂ correspondence.

Source independence: changed passages only; 20 changed lines compared with 1 source (GS) at 5 locators, none shared (the change adds section ids, no prose); largest share GS, 92 of 139 locators; the arrangement was not compared, the diff adding, removing and reordering no layer.

Research link: The roadmap plans the local Langlands correspondence for split G₂ of Gan–Savin (2023), with the γ-factor characterization of Gan–Savin (GF, 2023), Chenevier's G₂-descent (2019) and the Kret–Shin Galois representations (2023) as inputs; README statement of purpose and GS §§4–5, 12.

Scope: mainstream mathematics — the change adds no section, target or source. The headline source GS is Forum of Mathematics, Pi 11 (2023), read from the DOI line 10.1017/fmp.2023.27 printed on its pages; none of the cited authors is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
