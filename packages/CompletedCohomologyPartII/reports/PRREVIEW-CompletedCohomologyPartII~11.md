# Review of CompletedCohomologyPartII (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `a0d9a08`. The folder is the same as at the head the previous review read, so its three small corrections and two format notes are not repaired and are repeated below. I checked §6.8 again, independently: statements (1)–(3), the proof route and both Checks, against ALS §§ALS.0.4, ALS.1.5, ALS.6.1–ALS.6.2 and ProfiniteCohomology §§1.4, 10.1–10.2 as they are on `main` now, and against the consumer's contract in AutomorphyLiftingBeyondTaylorWiles at this head. Nothing in it is false or unsupported. Accepted, with three small corrections and two format notes (one on untouched text), none blocking. One licence question, which this pull request does not change, is left for the human reviewers.

## C01 — The Summary and Conventions say every statement keeps the tame level fixed, but §6.8 varies the level at a place x∤p

A reader who takes the standing hypotheses at their word expects §6.8, like the rest of Layer 6, to fix `K^p` and vary only the level at p. §6.8 does the opposite: it fixes the level at p and at every finite place but one, `x∤p`, and takes the colimit over the levels `U(t)` at x. Conventions (line 28) says "the tame level and integral local system are fixed" throughout, and the only declared exception is the paragraph "Varying tame level (3.8, 3.9)" (line 38). The Layer 6 introduction (line 1266) lists the layer's contents without the descent at x.

A clause in the sentence of line 28 would do, for example "except where a target varies it (3.8–3.9, and 6.8 at one place x∤p)"; line 1266 could add "and the fixed-exponent descent at a place away from p (6.8)".

## C02 — The ProfiniteCohomology supplier contract still names only 6.2, though §6.8 now uses its §§1.4, 10.1 and 10.2

An implementer who reads the contracts to learn what this roadmap takes from ProfiniteCohomology will not find that §6.8 rests on its compatible-pair functoriality and its two colimit theorems. "From TauCetiRoadmap.ProfiniteCohomology" (line 2004) ends "The fixed-exponent descent 6.2 is a statement about it", and the ProfiniteCohomology entry under Scope and ownership (line 1918) names only 6.2 and 6.1, while the *Needs:* line of §6.8 (line 1398) cites §1.4 and §§10.1–10.2. On `main`, §1.4 is Mathlib's `ContinuousCohomology.map` along a continuous homomorphism, §10.1 the colimit over finite quotients in every degree for compact `G`, and §10.2 the commutation with filtered colimits of smooth discrete coefficients for compact `G`.

One sentence in the contract repairs it, for example: "§6.8 uses §1.4 for restriction to an open subgroup, §10.1 for the colimit over finite quotients, and §10.2 for filtered colimits of coefficients and for localisation, all for compact groups."

## C03 — The description says ProfiniteCohomology is cited for the first time here, but the README on `main` already names it as a supplier

The description's note "Roadmaps cited for the first time by a supplier: … ProfiniteCohomology (CompletedCohomologyPartII §6.8)" tells a reader that this roadmap gains a supplier. The README at the merge base already has a "From TauCetiRoadmap.ProfiniteCohomology" contract (line 1982 there) and a ProfiniteCohomology entry under Scope and ownership (line 1898 there); the description as it reads now still has the sentence. What is new is the citation by section. Text that would be right: "ProfiniteCohomology, already a named supplier of CompletedCohomologyPartII, is now cited there by section (§§1.4 and 10.1–10.2, in §6.8)."

## N01 — §6.8 has no source locator, unlike the other targets of Layer 6

Its route is complete from the named supplier sections, so nothing is unsupported; a locator for the finite-level descent and the passage to the colimit would let a reader compare it with the literature.

## N02 — Untouched text: a page number is set in code font in "Further source corrections" (README line 2114)

"Remark 5.4.3, p. `57`" would read better with the page as plain text, like the other locators.

## Verified sound

| # | Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|---|
| 1 | 6.8(1) spectral sequence | `𝔾_m/ℚ`, `p=2`, `ℓ` odd, `V=𝔽_2`, `U=ℤ_ℓ^×` | abutment `H^i({±1},𝔽_2)=𝔽_2`, all `i`; `E_2^{i,0}=H^i(ℤ_ℓ^×,C^∞(ℤ_ℓ^×/±1,𝔽_2))=𝔽_2` by Shapiro; `E_2^{i,j>0}=0` | holds | none |
| 2 | 6.8(1), `p` odd | `𝔾_m/ℚ`, `p=3`, `V=𝔽_3`; `G` trivial | `H^i({±1},𝔽_3)=𝔽_3,0,0,…` on both sides; trivial `G`: `R` in degree 0 both sides | holds | none |
| 3 | 6.8 colimit of spectral sequences, step (ii) | filtration on `H^n(X_U,V)` at `t≤t′` | abutment constant in `t`; filtration length `≤n+1` at every `t`, increasing union; filtered colimits of `R`-modules exact | converges | none |
| 4 | 6.8 step (iii), double colimit | pairs `t≤r`; `N_t` with `U(t)` trivial | `N_t^{U(r)}=N_t` for `r≥t`; §10.1 gives `colim_{r≥t}H^i(U/U(r),N_t)`; diagonal `(t,t)` cofinal; §10.2 needs `U` compact: it is | `E_2=H^i_cts(U,M^j)` | none |
| 5 | 6.8 inputs in ALS on `main` | ALS.6.1, ALS.6.2 with `S′={x}`, `K′=K^xU(t)⊲K=K^xU` | ALS.6.2: first-quadrant sequence, natural in `V`, functorial in pairs, `H(G^{S∪S′},K^{S∪S′})⊗R`-equivariant; `V` finite projective as required | supplied | none |
| 6 | 6.8(2) restriction | `U′=U(1)⊂U=GL_n(O_x)`, pair inclusion at fixed `t` | `E_2`: `H^i(U/U(t),N_t)→H^i(U′/U(t),N_t)`; abutment: pullback; §1.4 is `map` along `U′→U` | holds | none |
| 7 | 6.8(3) localisation | `𝕋∖m` as filtered system of multiplications | each multiplication `U`-equivariant; `M_m=colim`; §10.2: `H^i(U,M_m)=H^i(U,M)_m`; localisation exact on pages | holds | none |
| 8 | Check 1 of 6.8 | ALS.0.4: `X^{GL_1/ℚ}=ℝ^×/{±1}ℝ_{>0}` | a point; `X_{Ẑ^×}`: one point, stabiliser `ℚ^×∩Ẑ^×={±1}`; `X_{U(t)}`: `(ℤ/ℓ^t)^×/±1`, stabiliser `{±1}∩(1+ℓ^tℤ_ℓ)=1` | true | none |
| 9 | Check 2 of 6.8 | `GL_2`, `U(1)=1+ϖM_2(O_x)`; `𝔾_m`, `U=1+ℓℤ_ℓ`, `p=2` | `[U(1):U(t)]=q^{4(t−1)}`, prime to `p`; `𝔾_m`: `(M^0)^U` has rank `(ℓ−1)/2 = #X_{U(1)}` | true | none |
| 10 | Remark "analogue at x of 6.2" | §6.2 statement | 6.2: `H^i_cts(U,A^j_{★,s})⇒H^{i+j}_★(Y_U,O/ϖ^s)`, level at p, regular-cover model | accurate | none |
| 11 | Layer 6 Dependencies sentence; *Needs:* of 6.8 | ALS.1.5; ProfiniteCohomology 1.4, 10.1, 10.2 on `main` | four headings present with the content used; dependency check 0 problems | resolves | none |
| 12 | Downstream consumers entry | AutomorphyLiftingBeyondTaylorWiles §§3.6–3.7 and contract, this head | contract names §6.8 for colimit, sequence, restriction, away-from-x Hecke; keeps operator at x, exponent change, `K_∞⁰` as gap | accurate | none |
| 13 | Standing hypotheses (lines 3, 28) | §6.8 against "tame level fixed" | §6.8 varies level at `x∤p`; exceptions declared: 3.8–3.9 only | inconsistent | C01 |
| 14 | ProfiniteCohomology contract (line 2004) | sections §6.8 uses | contract: 6.2 only; §6.8: §§1.4, 10.1, 10.2 | incomplete | C02 |
| 15 | Description sentence | README at merge base | lines 1898, 1982 there already name ProfiniteCohomology | contradicted | C03 |
| 16 | Headline 8.11 (`completedHecke_decomposition`, Lean) | `F_s=(ℤ/p^s)²`, `A₀=𝔽_p²` | limit `ℤ_p²`: 2 maximal ideals, residue fields `𝔽_p`, localisations `ℤ_p`, product map a homeomorphism | true; file unchanged | none |
| 17 | Headline 6.1 (Hochschild–Serre) | circle tower, `U=ℤ_p` | `H̃^0=O`, `H̃^1=0`; `E_2^{0,0}=E_2^{1,0}=O`; abutment `H^0=H^1=O` | holds (unchanged) | none |

Downstream use: AutomorphyLiftingBeyondTaylorWiles §3.6, the spectral sequences `H^i_cts(U,M^j)⇒H^{i+j}(X_U,V)_m` at hyperspecial and line-parahoric `U`, 5 clauses: the module `M^j` → §6.8 (`M^j_{x,s}`); convergent sequence → §6.8(1); hyperspecial-to-parahoric morphism → §6.8(2); away-from-x Hecke action and localisation → §6.8(3); the projector at x, change of exponent and `K_∞⁰` quotients → that roadmap's declared `gap:tame-place-fixed-exponent-descent`.

- Previous review's remarks against this head (the folder has no change since the head it read): C01, C02, C03, N01, N02 each not repaired; repeated above under the same numbers.
- Supplier sections opened on `main` (now `ff65619`; neither supplier folder changed since the merge base): ALS.0.4, ALS.1.5, ALS.6.1, ALS.6.2; ProfiniteCohomology §§1.4, 10.1, 10.2. At this head: §6.2 here; AutomorphyLiftingBeyondTaylorWiles §§3.6–3.7 headings and its contract.
- Library declarations opened at the pin (Tau Ceti): `TauCeti.ContCohomology.continuousFiniteQuotientColimit` (`ContCohomology/FiniteQuotient/AllDegreeColimit.lean`), `TauCeti.ContinuousCohomology.continuousCohomology_preservesFilteredColimits` (`ContCohomology/FilteredColimits.lean`, with `[CompactSpace G]`), `TauCeti.ContCohomology.nonempty_continuousCohomology_addEquiv_groupCohomology` (`ContCohomology/DiscreteGroup.lean`; an abstract isomorphism only, so the route's cochain-level identification in step (iii) is still needed for naturality).
- Record: every layer and item of the merge-base README is kept; one heading added (6.8), none removed or retitled; the one deleted line is the Layer 6 Dependencies paragraph, re-added with a closing sentence.
- Dependency check with `--movable`: `depcheck: 36 roadmaps, 167 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Both suppliers of §6.8 are on `main`.
- Elaboration of `Suggested.lean` (unchanged by the diff): one warning, `60:8 declaration uses sorry`. Elaborated signatures compared with §8.11: no binder lost. The automatic checks all passed.
- Overlaps: nine other open pull requests change this README; none drops an id cited here, none touches §6.8; the two reported conflicts are in other folders of this pull request. Changes outside the roadmap folders of this pull request: none.
- The pull request's text: the table row "CompletedCohomologyPartII | §6.8" and the gap sentence for AutomorphyLiftingBeyondTaylorWiles agree with the head; one sentence does not (C03).

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, SelmerIwasawaCohomology and ArithmeticGaloisDuality (on `main`; the open heads in the vocabulary list are tree-wide citation revisions of the first two); the list by results and headings is empty; nothing shared. No other roadmap, on `main` or in this pull request, states descent along the level tower at a place away from p; ownership against the 39 open new roadmaps was checked by search for §6.8's object, with no hit.

Source independence: changed passages only; 7 passages compared (statement, remark, route and two Checks of §6.8, the Dependencies sentence, the consumers entry) with 0 sources, since they cite none; against the supplier sections they build on they share formulas only; largest share E06, unchanged by the diff, which adds no locator; contents not compared, no layer being added, removed or reordered.

Research link: Layers 2–6 state Emerton's completed cohomology (2006) and Calegari–Emerton's finiteness, torsion and descent theorems (2009, 2012); Layer 8 is Gee–Newton's completed Hecke algebra; Scholze (2015), Pan (2022), Fu and Boxer–Pilloni use them. §6.8 serves the auxiliary-place comparisons of AutomorphyLiftingBeyondTaylorWiles §§3.6–3.7. Rests on the README's References and Downstream consumers.

## Not verifiable

- §6.8 cites no source, so it was checked against its supplier sections and by computation, not against a text.
- The other fourteen targets of the seeded sample lie in text the change neither touches nor affects; their locators were not re-read. Of the sample, 6.8 was checked in full and 6.2 only for the sentence of 6.8 that refers to it, not for its locator in E06.

## Source issues

- none

## For the human reviewers

- Licence (not changed by this pull request): the References list E11, Emerton's local–global compatibility manuscript of 2011, as unpublished and read from the author's page; F.1, F.2 and §§3.1, 3.13, 3.14, 3.16, 5.3 cite it.
