# Review of LocalLanglandsCorrespondenceForG2 (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `0aacbae`. Accepted: both findings of the previous review are repaired (§3.11 lists the global Rankin–Selberg functional equation among its needs, and §3.10 names the section that extends the factor to nongeneric pairs), and so are its small corrections C01–C03 and format note N02. One small correction (the 24 contracts inherited from `main`, untouched by this pull request) and one format note remain, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README.md, the contracts of "Exact supplier contracts" and the *Needs:* lines that cite them — 24 statements are still left for suppliers to provide

The README on `main` declares 24 contracts on other roadmaps (the spin-pole converse over totally real fields, the classical-packet statements on ModularityAndLanglandsExtensions, the similitude-theta statements on MetaplecticAutomorphicForms, and the others). This pull request neither adds nor changes any of them. For a separate pull request: state each in its supplier as a new section at the end of the layer named in the contract and cite that section, or state it in this roadmap where it is special to it.

## N01 — The Dependencies paragraph of Layer 3 still lists the supplier's sections without a sign

Line 653 reads "AutomorphicLFunctionsAndLocalFactors, AL.1.4, AL.R.2, AL.3.2.3, AL.3.3.2, AL.3.6.2 and AL.3.7.2", while the Dependencies of Layer 2 and the *Needs:* lines of §§2.4 and 3.11 now carry "§§". The house form is "AutomorphicLFunctionsAndLocalFactors §§AL.1.4, AL.R.2, AL.3.2.3, AL.3.3.2, AL.3.6.2 and AL.3.7.2".

## Previous findings

- R01 — repaired: the *Needs:* line of §3.11 (line 586) reads "AutomorphicLFunctionsAndLocalFactors §§AL.1.4, AL.R.2, AL.3.6.2 and AL.3.7.2".
- R02 — repaired: the *Needs:* line of §3.10 (line 572) adds "EndoscopicTransferAndUnitaryTraceComparison §10.29 (factors for all irreducible pairs via their Langlands data)"; §10.29 states the factors of nongeneric Langlands quotients.
- C01 — repaired: the scope bullet (line 1195) cites "§§AL.3.2.3, AL.3.3.2, AL.3.3.8, AL.3.6.2, AL.3.6.3, AL.3.7.2, AL.4.1.1 and AL.4.2.2".
- C02 — repaired: the Dependencies of Layer 2 (line 444) list AL.3.6.3.
- C03 — repaired: the *Needs:* line of §2.4 (line 418) cites "§§AL.1.4, AL.R.2, AL.3.2.3, AL.3.3.2 and AL.3.6.2".
- C04 — not repaired (untouched text, inherited from `main`): written again as C01.
- N01 — partly repaired: lines 418, 444 and 586 carry "§§"; line 653 does not (N01 above).
- N02 — repaired: line 978 reads "§§AL.3.3.8, AL.3.6.3 and AL.3.7.2".

## Verified sound

Citations of other roadmaps in the changed *Needs:* lines and Dependencies paragraphs (every roadmap the *Needs:* lines of the changed §§2.4, 3.10 and 3.11 cite, and the citations the diff rewrites in the Dependencies paragraphs).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | AutomorphicLFunctionsAndLocalFactors §§AL.1.4, AL.R.2 | yes | yes | canonical archimedean factors; archimedean `GLₙ` parameters |
| 2.4 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2 | yes | yes | local Rankin–Selberg L-factor and local functional equation, which define γ; at m = 1 the standard GL₈ factor |
| 2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | global Rankin–Selberg functional equation |
| 2.4 | SmoothRepresentationsOfLocalGroupsPartII §§4.7, 5.5 | yes | yes | Steinberg isolated for a split almost simple group of rank ≥ 2 (PGSp₆ has rank 3); generic spherical representations are irreducible unramified principal series; the relative-generic-isolation contract is no section (C01) |
| 2.4 | AutomorphicLFunctionsAndLocalFactorsPartII, pgsp6-shahidi-spin-factor contract | no section | no | a contract on Layer 6, on `main` before this change and untouched by it (C01) |
| 2.4 | MetaplecticAutomorphicForms, pgsp6-pgso8-complex-theta contract | no section | no | a contract, on `main` before this change and untouched by it (C01) |
| 2.4 | EndoscopicTransferAndUnitaryTraceComparison §10.30 | yes | yes | the correspondence for `GLₙ` with agreement of standard and pair L, ε, γ factors |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.4, AL.R.2, AL.3.2.3, AL.3.3.2, AL.3.6.2, AL.3.6.3, AL.3.7.2 | yes | yes | the union of what §§2.3 and 2.4 cite |
| 3.10 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2 | yes | yes, for generic pairs | the nongeneric pairs come from the next row |
| 3.10 | EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes | yes | pair L, γ, ε of every irreducible π = L(δ₁,…,δ_t) as products over Langlands data, nongeneric quotients included |
| 3.11 | AutomorphicLFunctionsAndLocalFactors §§AL.1.4, AL.R.2, AL.3.6.2, AL.3.7.2 | yes | yes | functional equation of A × T summand by summand; isobaric strong multiplicity one |
| 3.11 | ExceptionalThetaCorrespondencesForG2 Layers 5–8 (§§5.1, 5.9, 6.7, 8.3), §§10.3–10.5 | yes | yes | Howe duality for the cubic division pair and split E₆, the dichotomy, the three-pair statement, the global lift with its period and Steinberg criteria; the three contracts are no sections (C01) |
| 3.11 | EndoscopicTransferAndUnitaryTraceComparison §§4.7a, 10.29, 10.30, 11.0g | yes | yes | local Jacquet–Langlands, factors of segments and Langlands quotients, the classical correspondence, Arthur's local packets; the cubic-global-jacquet-langlands contract is no section (C01) |
| 3.11 | ModularityAndLanglandsExtensions §§3.8, 3.17, 3.25, 5.1 | yes | yes | global Arthur parameters, localization and packets, generic packets as irreducible standard modules, the generic transfer and its image; the symplectic-steinberg-generic-parameter contract is no section (C01) |
| 3.11 | AutomorphicLFunctionsAndLocalFactorsPartII §10.0 | yes | yes | both statements used: the cuspidal-support comparison and the globalization of a supercuspidal of `GL_l` |
| 3.11 | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | Weil groups and archimedean parameters |
| 3.11 | SmoothRepresentationsOfLocalGroupsPartII §1.10 | yes | yes | an isolated representation weakly contained in a Hilbert sum is a summand |
| 3.11 | ClassFieldTheory Layers 5 and 10 | yes | yes | the local invariant; the global Brauer sequence and sum of invariants, for the degree-three D with prescribed invariants |
| 3.11 | BorelRegulators §3.1 | yes | yes | period equals index over a number field: a class of period 3 is a division algebra of degree 3 |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.8, AL.3.6.3, AL.3.7.2 | yes | yes | Jacquet–Shalika bound, boundary nonvanishing, strong multiplicity one, as §§8.1 and 8.2 cite |

Adversarial table (the diff changes no statement; rows are the statements whose citations it changes).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 3.10, sampled: γ(s, π × τ, ψ) = γ(s, Lif(π) × τ, ψ) for all irreducible π, τ | π trivial; π generic supercuspidal | Lif(1) = 1_GL₇ = L(ν³, ν², …, ν⁻³), nongeneric: γ is the product of 7 GL₁ × τ factors by §10.29; supercuspidal case generic, inside §§AL.3.2.3, AL.3.3.2 | holds; both cases now supplied | none |
| 3.10 Check: change-of-character exponent | r = 1, τ = μ | dimension 7·1 = 7; multiplier μ(a)⁷·\|a\|^(7(s−1/2)); det(v ∘ L(π)) = 1 contributes 1 | holds | none |
| 3.11 (ii): functional equation of A × T | needs read from line 586 | AL.1.4, AL.R.2, AL.3.6.2, AL.3.7.2 all signed; route uses exactly AL.3.6.2 (twice) and AL.3.7.2 | holds | none |
| 2.4: γ(s, σ, spin, ψ) = γ(s, SpinLift(σ), ψ), GL₈ side | GL₈ × GL₁ pair | local γ = ε·L(1−s, dual)/L(s) from §§AL.3.2.3, AL.3.3.2 at m = 1; global equation §AL.3.6.2 | holds | none |

The rows for untouched statements stand as in the previous review, of `0aacbae`.

- Source locators checked against the text: 1 (the sampled §3.10): GF, Definition 2.1, on printed p. 3 (GF lines 93–97), for π ∈ Irr(G₂) and ρ ∈ Irr(GL_r), the Rankin–Selberg factor on the right; supports the statement as written. No other sampled target lies in a changed passage.
- Supplier sections opened at this head: AutomorphicLFunctionsAndLocalFactors headings AL.R.2, AL.1.4, AL.3.2.3, AL.3.3.2, AL.3.3.8, AL.3.6.2, AL.3.6.3, AL.3.7.2, AL.4.1.1, AL.4.2.2 (none of their statements changed since `0aacbae`); EndoscopicTransferAndUnitaryTraceComparison §10.29 (unchanged since `0aacbae`).
- Cross-roadmap citations resolved: 20 rows above; every cited section found at this head, and none of the sections cited outside AutomorphicLFunctionsAndLocalFactors changed since `0aacbae` (headings opened and the change since that head read); the contracts are the ones C01 lists.
- Dependency check: `depcheck: 55 roadmaps, 199 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- `Suggested.lean` is unchanged since `0aacbae` and from the merge base; elaborated at this head with `sorry` the only warning. No statement changed, so no signature was compared again.
- Fingerprint record: every unit of this folder is recorded and read as editorial; the changes are citations on *Needs:* lines and Dependencies paragraphs, and no hypothesis or conclusion changed.
- Changes outside the folder: all under the roadmap folders the pull request owns, and its fingerprint record; none elsewhere.
- Pull request text: the first bullet of the description covers this folder's change; no sentence is contradicted by the head.

Overlap check: read ExceptionalThetaCorrespondencesForG2, LanglandsParametersAndPacketsDictionary, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared: the change adds no object.

Source independence: changed passages only; 6 changed lines compared with 1 source (GF) at 1 locator, none shared (the change adds section ids and two glosses, no prose from a source); largest share GS, 92 of 139 locators; the arrangement was not compared, the diff adding, removing and reordering no layer.

Research link: The roadmap plans the local Langlands correspondence for split G₂ of Gan–Savin (2023), with the γ-factor characterization of Gan–Savin (GF, 2023), Chenevier's G₂-descent (2019) and the Kret–Shin Galois representations (2023) as inputs; README statement of purpose and GS §§4–5, 12.

Scope: mainstream mathematics — the change adds no section, target or source. The headline source GS is Forum of Mathematics, Pi 11 (2023), read from the DOI line 10.1017/fmp.2023.27 printed on its pages; none of the cited authors is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
