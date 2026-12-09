# Review of CompletedCohomologyPartII (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `a0d9a08`. The change adds §6.8, a fixed-exponent descent at a place x∤p, together with one sentence in the Layer 6 Dependencies and one Downstream consumers entry. I checked statements (1)–(3), the proof route and both Checks against ALS §§ALS.1.5, ALS.6.1–ALS.6.2 and ProfiniteCohomology §§1.4, 10.1–10.2 as they are on main, and recomputed both Checks. None of it is false or unsupported. Accepted, with three small corrections and two format notes (one on untouched text), none blocking: the overview's standing hypothesis of a fixed tame level, which §6.8 does not satisfy; the ProfiniteCohomology supplier contract, which does not name the sections §6.8 now uses; and one sentence of the description. One licence question, which this pull request does not change, is left for the human reviewers.

## C01 — The overview and Conventions say every statement keeps the tame level fixed, but §6.8 varies the level at a place x∤p

Someone who reads the standing hypotheses will expect §6.8, like the rest of Layer 6, to fix the tame level `K^p` and vary only the level at p. In fact §6.8 fixes the level at p and at every finite place except one, x∤p, and takes the colimit over the levels `U(t)` at x. The Summary (line 3) says "Every statement shares two standing hypotheses: the coefficient lattice and the tame level are fixed". Conventions (line 28) says the tame level is fixed throughout and is not repeated in each target. The only exception it declares is the paragraph "Varying tame level (3.8, 3.9)" (line 38). The list of the layer's contents in the Layer 6 introduction (line 1266) also leaves out the descent at x.

A clause in the Conventions sentence of line 28 would be enough, for example "except where a target varies it (1.5, 3.8–3.9, and 6.8 at one place x∤p)". If wanted, line 1266 could add "and the fixed-exponent descent at a place away from p (6.8)".

## C02 — The ProfiniteCohomology supplier contract and Boundaries entry still describe only 6.1 and 6.2, though §6.8 now uses §§1.4, 10.1 and 10.2

An implementer who reads the contracts to find what this roadmap needs from ProfiniteCohomology will not learn that §6.8 rests on its compatible-pair functoriality and its two colimit theorems. "From TauCetiRoadmap.ProfiniteCohomology" (line 2004) reads in full "Continuous cohomology of profinite groups with discrete coefficients, on Mathlib's `continuousCohomology`. The fixed-exponent descent 6.2 is a statement about it." The ProfiniteCohomology entry under Boundaries (line 1918) likewise names only 6.2 and 6.1. Meanwhile the *Needs:* line of §6.8 (line 1398) and the Layer 6 Dependencies (line 1406) cite §1.4 and §§10.1–10.2. On main those sections say what §6.8 uses:
- §1.4 is Mathlib's `ContinuousCohomology.map` along a continuous homomorphism.
- §10.1 is the colimit over finite quotients in every degree for compact G (Tau Ceti `TauCeti.ContCohomology.continuousFiniteQuotientColimit`).
- §10.2 is the commutation with filtered colimits of coefficients for compact G (`TauCeti.ContinuousCohomology.continuousCohomology_preservesFilteredColimits`).

One sentence in the contract would repair this, for example: "§6.8 uses §1.4 for restriction to an open subgroup, §10.1 for the colimit over finite quotients, and §10.2 for filtered colimits of coefficients and for localisation, all over compact groups."

## C03 — The description says this roadmap cites ProfiniteCohomology for the first time, but the README on main already names it as a supplier

The note in the description "Roadmaps cited for the first time by a supplier: … ProfiniteCohomology (CompletedCohomologyPartII §6.8)" leads a reader to expect a new supplier edge for this roadmap. At the merge base the README already has a "From TauCetiRoadmap.ProfiniteCohomology" contract (line 1982 there) and a ProfiniteCohomology entry under Boundaries (line 1898 there). What is new is the citation by section. A correct version would be: "ProfiniteCohomology, already a named supplier of CompletedCohomologyPartII, is now cited there by section (§§1.4 and 10.1–10.2, in §6.8)."

## N01 — §6.8 has no source locator, unlike the other targets of Layer 6

Its proof route is complete from the named supplier sections, so nothing is unsupported. Still, a locator for the finite-level descent and for the colimit step would let a reader compare the statement with the literature.

## N02 — Untouched text: a page number is set in code font in "Further source corrections"

At line 2114, in "Remark 5.4.3, p. `57`", the page would read better as plain text, like the other locators.

## Verified sound

| # | Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|---|
| 1 | 6.8(1) spectral sequence | `𝔾_m/ℚ`, `p=2`, `ℓ` odd, `V=𝔽_2` | abutment `H^i({±1},𝔽_2)=𝔽_2` for all `i`; `E_2^{i,0}=H^i(ℤ_ℓ^×,C^∞(ℤ_ℓ^×/±1,𝔽_2))=𝔽_2` (Shapiro), `E_2^{i,j>0}=0` | holds | none |
| 2 | 6.8(1), other instances | `G` trivial; `𝔾_m/ℚ`, `p=3`, `ℓ=7`, `V=𝔽_3` | trivial: `R` in degree 0 on both sides; `p=3`: `H^i({±1},𝔽_3)=𝔽_3,0,0,…` on both sides | holds | none |
| 3 | 6.8 colimit step (ii)–(iii) | filtrations for `t≤t′`; cofinality | `F^1_t=ker(H^n(X_U)→H^n(X_{U(t)}))` grows with `t`; length `n+1`; `U(r)⊆N` for every open normal `N` | colimit converges | none |
| 4 | 6.8 route inputs on main | ALS §6.1, §6.2; ProfiniteCohomology §10.1, §10.2 | §6.2 has the spectral sequence, naturality, pairs, Hecke algebra `H(G^{S∪S′},K^{S∪S′})`; §10.1 and §10.2 hold for compact `G`, and `U` is compact | each step supplied | none |
| 5 | 6.8(2) restriction | `U′=U(1)⊂U=GL_n(O_x)`; pair `(K^xU′,K^xU(t))⊆(K^xU,K^xU(t))` | `E_2`: restriction `H^i(U/U(t))→H^i(U′/U(t))`; abutment pullback; ProfiniteCohomology §1.4 is `map` along `U′→U` | holds | none |
| 6 | 6.8(3) Hecke and localisation | `𝔾_m`, `T_v` for `v∉S∪{ℓ}` | `T_v` translates by `v^{−1}` mod `ℓ^t`, commutes with `U`; `M_m=colim_{𝕋∖m}`, so §10.2 gives `H^i(U,M_m)=H^i(U,M)_m` | holds | none |
| 7 | Check 1 of 6.8 | ALS §0.4 and §0.7 conventions | `X^{GL_1/ℚ}` a point; `X_{Ẑ^×}` a point, `Γ={±1}`; `X_{U(t)}`: `ℓ^{t−1}(ℓ−1)/2` points, `Γ={±1}∩(1+ℓ^tℤ_ℓ)=1` | true | none |
| 8 | Check 2 of 6.8 | `GL_2`, `U(1)=1+ϖM_2(O_x)`; `𝔾_m`, `U=1+ℓℤ_ℓ` | `|U(1)/U(t)|=q^{4(t−1)}`, a unit in `R`; `𝔾_m`: `(M^0)^U=𝔽_2^{(ℓ−1)/2}=H^0(X_{U(1)})`, higher terms 0 | true | none |
| 9 | Layer 6 Dependencies sentence | ALS §ALS.1.5; ProfiniteCohomology §§1.4, 10.1, 10.2 | all four headings on main, content as used; depcheck 0 problems | resolves | none |
| 10 | Downstream consumers entry | ALBTW §§3.6, 3.7, contract | §3.6 needs `H^i_cts(G(O_x),M_j)` and `U_0(x)` sequences; contract names §6.8 and keeps `e_α` and exponent change as gap | accurate | none |
| 11 | Standing hypotheses (lines 3, 28) | §6.8 against "tame level fixed" | §6.8 varies level at `x∤p`, fixes `p`; only 3.8–3.9 declared as exceptions | inconsistent | C01 |
| 12 | ProfiniteCohomology contract (line 2004) | sections used by §6.8 | contract names 6.2 only; §6.8 needs §§1.4, 10.1, 10.2 | incomplete | C02 |
| 13 | Description sentence | README at merge base | lines 1898 and 1982 there already name ProfiniteCohomology | contradicted | C03 |
| 14 | Headline: chain model (4.2–4.4) | procyclic circle, `U=p^rℤ_p` | `O[ℤ/p^r] --(γ−1)→ O[ℤ/p^r]`: `H_0=O`, `H_1=O·N` (norm); circle `H_0=H_1=O` | holds (unchanged) | none |
| 15 | Headline: finiteness and torsion (5.1, 5.2, 5.7) | circle tower | `H̃_0=O=Λ/(γ−1)`, finitely generated, rank 0 | holds (unchanged) | none |
| 16 | Headline: Hochschild–Serre (6.1) | circle, `U=ℤ_p` | `H̃^0=O`, `H̃^1=0` (`colim` of multiplication by `p` on `O/ϖ^s`); `E_2^{0,0}=E_2^{1,0}=O`, abutment `H^0=H^1=O` | holds (unchanged) | none |
| 17 | Headline: semilocal decomposition (8.11, Lean) | `F_s=(ℤ/p^s)²`, `A₀=𝔽_p²` | limit `ℤ_p²`: two maximal ideals, residue fields `𝔽_p`, localisations `ℤ_p`, product homeomorphism | true; file unchanged, elaborates | none |

Downstream use: ALBTW §3.6, the spectral sequences `H^i_cts(G(O_x),M_j)⇒H^{i+j}(X)_m` and `e_αH^i_cts(U_0(x),M_j)⇒H^{i+j}(X_0(x))_m`, 5 clauses: `M_j` → §6.8 (`M^j_{x,s}`); convergent spectral sequence → §6.8(1); hyperspecial-to-parahoric morphism → §6.8(2); away-from-x Hecke action and localisation → §6.8(3); the `e_α` projector at x and change of exponent → ALBTW's `gap:tame-place-fixed-exponent-descent`, still declared.

- Supplier sections opened on main (`07aa0bd`, the same as the merge base for these folders): ALS §§ALS.0.4, 0.6–0.8, 1.5, 6.1–6.3; ProfiniteCohomology §§1.4, 3.1, 10.1, 10.2 and Conventions; AutomorphyLiftingBeyondTaylorWiles §§3.6–3.7 and its contract, at this head.
- Library declarations opened at the pin: `TauCeti.ContCohomology.continuousFiniteQuotientColimit` (`FiniteQuotient/AllDegreeColimit.lean`); `TauCeti.ContinuousCohomology.continuousCohomology_preservesFilteredColimits` (`FilteredColimits.lean`); Mathlib `ContinuousCohomology.map_id` and `map_comp` (`ContCohomology/Functoriality.lean`); `TopRep.res`. The all-degree comparison of continuous and discrete cohomology for a finite group in route step (iii) is at the pin as `TauCeti.ContCohomology.nonempty_continuousCohomology_addEquiv_groupCohomology` (`ContCohomology/DiscreteGroup.lean`). It is only an abstract isomorphism, so the route's in-place cochain argument, which gives the naturality the step needs, stands.
- Previous review: C01 (`D_t`, `D_O` referent) is repaired (line 2034); C02 (§6.7's §§0.0–0.3) is repaired (line 1368 now reads §§0.0, 0.1 and 0.3); N01 is not repaired and is untouched text: N02 above.
- Record: the head keeps every layer and item of the merge-base README. The diff has 21 insertions; its one deletion is the Layer 6 Dependencies line, re-added with a closing sentence.
- Dependency check with `--movable`: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. ArithmeticLocallySymmetricSpaces (order line 64) precedes this roadmap (line 191). ProfiniteCohomology is on main.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the diff) gives one warning, `60:8 declaration uses sorry`.
- Overlaps: nine other open pull requests change this README, at lines 673, 1280 and 1966 only, none in §6.8, its Dependencies line or the consumers list. No cited id is dropped, and none is defined only by an open revision.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, SelmerIwasawaCohomology and ArithmeticGaloisDuality on main. The open heads in the vocabulary list (CompletedCohomologyAndLocalGlobalCompatibility, SelmerIwasawaCohomology) are tree-wide citation revisions. The third list is empty. Nothing is shared with §6.8. CompletedCohomologyAndLocalGlobalCompatibility consumes §6.1 here and has only finite-level Hochschild–Serre. ArithmeticGaloisDuality R02.2 (with NoncommutativeAndEquivariantIwasawa §F.3) owns the profinite Hochschild–Serre spectral sequence of group extensions, which §6.8 does not restate. No other roadmap, on main or in this pull request, states the descent along the level tower at a place away from p.

Source independence: changed passages only. Seven passages were compared: the statement, remark, route and two Checks of §6.8; the Dependencies sentence; the consumers entry. They cite no source. Against the supplier texts they build on (ALS §ALS.6.2, ProfiniteCohomology §§10.1–10.2) they share only formulas and the phrase "convergent first-quadrant spectral sequence". The diff adds no locator, so the largest share stays with E06, about 40 of 180 locator tags. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layers 2–6 state the completed cohomology of Emerton (2006) and the finiteness, torsion and descent theorems of Calegari–Emerton (2009 and the survey). Layer 8 is Gee–Newton's completed Hecke algebra. Scholze (2015), Pan (2022), Fu and Boxer–Calegari–Gee–Pilloni use them. §6.8 serves the auxiliary-place comparisons of AutomorphyLiftingBeyondTaylorWiles §§3.6–3.7. This rests on the README's References and Downstream consumers.

## Not verifiable

- §6.8 has no source locator, so it was checked against its supplier sections instead of a text.
- The other fourteen targets of the seeded sample lie in text that the change neither touches nor affects; they were not re-read this round.

Automatic checks set aside as false positives: rerun without the list of this pull request's own folders, the checks report its thirty other roadmap READMEs as changes outside the folder; all thirty are folders of this pull request.

## Source issues

- none

## For the human reviewers

- Licence (unchanged by this pull request): the References list E11, Emerton's local–global compatibility manuscript dated 23 March 2011, as unpublished and read from the author's page (README line 2080); F.1, F.2 and §§3.1, 3.13, 3.14, 3.16 and 5.3 cite it.
