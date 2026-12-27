# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #4629 at 5ec944d)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 53 lines changed since `84083f4`. Accepted, with no finding, no small correction and no format note. Both small corrections of the previous review are repaired: the list of results taken from other roadmaps now gives §§AG2.0.4, AG2.0.6, AG2.0.8 with the three titles in that order, and every citation of `AutomorphicGaloisRepresentationsPartII` that names one section's title now carries that section's id, each of which was found in the supplier under the title quoted. The rewritten route and *Needs:* of 2.3 come from `main` through a merge and are not this pull request's text. One fact about the goal source, unchanged from `main`, is left for the human reviewers.

## Previous findings

- The previous review had no finding. Its small correction C01 — repaired: "`AutomorphicGaloisRepresentationsPartII` §§AG2.0.4, AG2.0.6, AG2.0.8 (The `l`-adic character … ; The Hodge–Tate multiset … ; A Galois representation attached to `π` at the good places …)".
- Its small correction C02 — repaired: the single-title citations now read §AG2.0.6 (1.1), §AG2.6.23 (6.4), §AG2.6.3 (7.3, 10.4), §AG2.0.7 and §AG2.2.3 (10.4, 10.5, the list of results); the description now says the remaining title citations stay layer citations.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1, in standard terms: `J_κ(σ)` is `HT_{ι∘σ}(a)` of §AG2.0.6 with `a = −w₀λ_v` at `Φ_v` | `n=2`, `λ=(3,1)`; `λ=(0,0)` | README `{i−1−λ_i}={−3,0}`; §AG2.0.6 `{a_i+n−i}` with `a=(−1,−3)`: `{0,−3}`. `λ=0`: `{0,1}` and `{1,0}` | agree | none |
| 10.4 (b): `P_w(BC(Π)_w;X)=Π(X−q^{(n−1)/2}α_i)` by §AG2.0.7 | `n=1`; `n=2`, `α=(1,1)` | `n=1`: `X−α` both sides. `n=2`: §AG2.0.7 gives `X²−t₁X+q·t₂` with `t₁=2q^{1/2}`, `t₂=1`: `(X−q^{1/2})²`; README the same | agree | none |
| 6.4 (e): above `ℓ`, the case `n=1` of §AG2.6.23 | `χ` an algebraic Hecke character, `w∣ℓ` | §AG2.6.23 states its `n=1` case unconditionally: de Rham, `N=0`, `HT_τ={a_{ιτ}}`, WD the local character; README uses exactly these | covers the use | none |
| 7.3, 10.4 (c): §AG2.6.3 in its Iwahori case | block unramified at split `w∣ℓ` | §AG2.6.3: Iwahori-fixed vectors give the Frobenius-semisimple WD comparison with `rec(π_v‖det‖^{(1−n)/2})`; a spherical vector is Iwahori-fixed | covers the use | none |
| 10.4 (b), 10.5 (a): the twist of §AG2.2.3 | polarized pair `(π,χ)`, `ψψ^c=χ∘N` | §AG2.2.3: `π⊗ψ^{−1}∘det` is conjugate self-dual and `r=r₀⊗r(ψ)` is attached to `π`; README applies §AG2.5.3, §AG2.5.12 to that twist | covers the use | none |
| List of results taken (former C01) | three titles against three ids | supplier headings §AG2.0.4, §AG2.0.6, §AG2.0.8 carry the three titles in the order written | agree | none |

The rows of the previous review for untouched statements stand as in that review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (in standard terms) | AutomorphicGaloisRepresentationsPartII §AG2.0.6 | yes | yes: `HT_τ(a)={a_{ι∘τ,i}+n−i}` | changed id; read |
| 6.4 (in standard terms) | AutomorphicGaloisRepresentationsPartII §AG2.6.23 | yes | yes: its `n=1` case | changed id; read |
| 7.3 (in standard terms) | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes | changed id; read |
| 10.2 | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes | yes: `IsAttached` | id as in the previous review; heading found |
| 10.4 | AutomorphicGaloisRepresentationsPartII §AG2.0.7 | yes | yes: `P_v(π_v;X)=∏(X−q^{(n−1)/2}α_j)` | changed id; read |
| 10.4 | AutomorphicGaloisRepresentationsPartII §AG2.0.6, §AG2.3.1, §AG2.5.1, §AG2.5.12 | yes | yes, as in the previous review | headings found; supplier unchanged since `84083f4` |
| 10.4 | AutomorphicGaloisRepresentationsPartII §AG2.2.3 | yes | yes: twist to conjugate self-dual type | changed id; read |
| 10.4 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes: Iwahori case | changed id; read |
| 10.5 | AutomorphicGaloisRepresentationsPartII §AG2.2.3, §AG2.5.3, §AG2.5.12 | yes | yes | §AG2.2.3 changed id, read; the roadmap's name now stands before each id |
| 1.1 | AdelicUnitaryGroupsAndAlgebraicModularForms §§1.4, 3.1, 6.1 | yes | headings as cited: level spaces and Hecke operators; Hermitian spaces with an adelic frame and their unitary groups; algebraic modular forms; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 1.1 | WeilRepresentationsOnBanachSpacesOfData §§9.1, 9.2 | yes | headings as cited: basic double cosets of `GL_n`; Hecke operators and Hecke polynomials at split places; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 6.4 | IdelicReciprocityCountsAndCyclotomicClassGroups §§2.1, 7.5, 9.1 | yes | headings as cited: local Artin map at a place of `Ω`; values of algebraic Hecke characters; the `ℓ`-adic avatar; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 6.4 | CrystallineRepresentationsAndKisinModules §§4.4, 4.5 | yes | headings as cited: characters trivial on inertia near `1`; twists by characters; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 7.3 | IdelicReciprocityCountsAndCyclotomicClassGroups §§8.5, 9.1 | yes | headings as cited: `L`-functions and algebraic characters of base changes from `U(1)`; the `ℓ`-adic avatar; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.4 | AdelicUnitaryGroupsAndAlgebraicModularForms §6.1 | yes | heading as cited: algebraic modular forms; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.4 | AutomorphicFormsOnReductiveGroups §7.5 | yes | heading carries the title the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.4 | EndoscopicTransferAndUnitaryTraceComparison §6.29, §10.26, §10.30 | yes | headings carry the three titles the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.4 | RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 | yes | heading carries the title the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.4 | AutomorphicSpectralTheory §4.14a, §7.0b | yes | headings carry the titles the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.4 | AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes | heading carries the title the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.4 | PotentialAutomorphyInfrastructurePartII §3.6 | yes | heading carries the title the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.5 | IntegralRepresentationsOfGeneralLinearGroups §§4.4, 6.1, 6.2, 6.6 | yes | headings as cited: §4.4 names roots by characters of `L^×`; `U_t` and exponents; Iwahori factorisation; sorting exponents; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.5 | IdelicReciprocityCountsAndCyclotomicClassGroups §§1.4, 2.1 | yes | headings as cited: tame inertia at a place of `Ω`; local Artin map at a place; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.5 | SmoothRepresentationsOfLocalGroups §SR.2.2, §SR.3.3 | yes | headings carry the titles the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.5 | EndoscopicTransferAndUnitaryTraceComparison §6.29, §10.26, §10.30 | yes | headings carry the three titles the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.5 | AutomorphicSpectralTheory §4.14a, §7.0b | yes | headings carry the titles the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.5 | AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes | heading carries the title the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 10.5 | RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups §14.1, §15.1, §16.1 | yes | headings carry the three titles the README quotes; statement as passed in the review of `84083f4` | unchanged citation; heading opened at this head |
| 2.3 | IntegralHeckeAndGaloisDeterminants §§0.2, 0.5 and 1.2 | yes | the titles quoted in the route are bold labels inside §0.5 and §1.2 | text of `main`, brought in by a merge; not this pull request's |

- Source locators checked against the text: 0. Every line this pull request changes in the folder is a citation of another roadmap by id and title. Of the sampled targets, 1.1, 6.4 and 10.4 contain changed lines (the citations resolved above), 2.3 is changed by `main` alone, and the others (1.2, 2.4, 4.3, 5.6, 5.10, 6.1, 7.1, 7.2, 8.2, 9.1, 10.3) are untouched. The README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: 11 section headings of AutomorphicGaloisRepresentationsPartII found with the titles quoted; §§AG2.0.6, AG2.0.7, AG2.2.3, AG2.6.3 and AG2.6.23 read again. That README has not changed since `84083f4`.
- Record against the merge base: 62 changed lines in the README, no layer, heading, item or Lean declaration added, removed or retitled; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 180 roadmaps, 1085 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no output, exit 0. It declares nothing and its docstring names each headline as not statable at the pins, so the one-tactic probe and the `#check @name` comparison had nothing to act on.
- Automatic checks at this head: all passed. Library declarations opened: 0 (the change names none).
- Changes outside the folder: none beyond the folders that are the pull request's own and its fingerprint-change record. The description's sentence on citations ("Citations elsewhere of a single section's title or object name that section; the rest stay layer citations") agrees with this folder at this head.
- Overlap: the other open pull request that changes this roadmap merges cleanly with this one; no id this roadmap cites is dropped, and this pull request drops none. The change introduces no object, so there was nothing to search for ownership.
- Filed text: none found.

Overlap check: read CongruencesOfTwistedThetaLifts, IdelicReciprocityCountsAndCyclotomicClassGroups, BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared.

Source independence: 26 passages compared (changed passages only) with 0 sources, none shared: every line the pull request changes is a citation of another roadmap by id and title and carries no source wording. The arrangement was not compared, since the change adds, removes and reorders no layer; the source with the largest share of locators was not recounted.

Research link: The roadmap constructs `ℓ`-adic Galois representations of eigenforms on definite unitary groups and compares them (Layer 10) with the standard theory of Chenevier–Harris (2013), Labesse (2011), Barnet-Lamb–Gee–Geraghty–Taylor (2014) and Caraiani, as cited in the Origins of 6.4, 7.3 and in the supplier sections read. Rests on the README.

Scope: mainstream mathematics — the pull request adds no section, target or source to this roadmap, which is on `main` (62 changed lines, all citation ids), so the check of what it adds passes without more. The comparison sources (Chenevier–Harris, Camb. J. Math. 1, 2013) are as the README lists them; venues not re-verified.

## Filed text

Filed text: none found.

## Not verifiable

- The section check did not finish when run for this review (it stopped at its time limit, and reported that nothing was checked); the run made with the automatic checks at this head passed.
- The fingerprint changes: no fingerprint report could be made for this head, so the kinds the pull request's record file gives were not compared with the changes.
- The Origin locators of the sampled sections (for example Chenevier–Harris Theorem 3.2.3, Labesse Corollary 5.3, Taylor 1991 Theorem 1) were not opened: they stand in text this pull request neither changes nor affects, and no source text is recorded for this roadmap.

## Source issues

- none

## For the human reviewers

- Unchanged from `main` and not touched by this change: the README's goal source `[ShortProof]` is a public Lean repository (References, first entry) for a proof of the Riemann hypothesis for Dirichlet `L`-functions, not a refereed publication.
