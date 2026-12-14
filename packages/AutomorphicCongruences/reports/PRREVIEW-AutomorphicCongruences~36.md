# Review of AutomorphicCongruences (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 75 lines changed since `6355df4`, all of which come from merging `main`: two of the twenty-one supplier gaps are closed, the divisorial characteristic ideal by the pinned Tau Ceti's `TauCeti.Iwasawa.divisorialCharIdeal` and Paškūnas's freeness at `p = 3` by PadicLocalLanglandsForGL2Qp §6.12. Both replacements are correct: every declaration named exists at the pin with the stated hypotheses, §6.12 and §5.8(iii) state what Layer 3 takes from them, and the descent of §§7.8 and 7.10 along a finite coefficient extension now rests on §4.6's one-variable base change and faithful flatness, which suffices over `O[[Γ_Q]]`. There are no findings; two small corrections and one format note, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: nineteen supplier gaps inherited from `main` are still declared

Each leaves a statement this roadmap uses with no owner: `gap:unitary-ordinary-igusa`, `gap:unitary-galois-imaginary-quadratic`, `gap:katz-ht93-normalization`, `gap:hecke-l-values-mod-p`, `gap:hida-rankin-selberg-cm`, `gap:cm-congruence-katz-integral`, `gap:anticyclotomic-rankin-selberg`, `gap:anticyclotomic-nonvanishing-mod-p`, `gap:vatsal-theta-mu`, `gap:hilbert-cm-unit-congruence`, `gap:bianchi-p-irregular-l-functions`, `gap:hilbert-hida-odd-degree`, `gap:msd-neron-periods`, `gap:kato-neron-saturated-comparison`, `gap:rubin-imaginary-quadratic`, `gap:fujiwara-minimal`, `gap:minimal-lift-base-change`, `gap:fw-zeta-local-descent` and `gap:gl2-essential-vectors`. The README on `main` has the same nineteen; this pull request adds none and removes none. The repair is the same for each: state the statement in the named supplier as a new section at the end of the layer its contract names and cite that section, or state it in this roadmap if it is special to it.

## C02 — The description's last sentence on this roadmap describes a deletion the pull request no longer makes

The entry for this roadmap ends "The line before §2.15 that kept an old heading id, which no roadmap links to, is deleted." Since `main` was merged, the README at the merge base (`72435ad`) has no such line either: `### 2.15` is preceded by a blank line and §2.14's *Needs:* paragraph both there and at this head, and the folder's change against `main` is eight replaced citation items in the README and nothing else. A reader comparing the description with the diff looks for a deletion that is not in it. Drop the sentence; the rest of the entry (the §AG2.5.4, §AG2.6.3 and §S6.3 citations and the layer citations that stay) matches the head.

## N01 — §3.5's text names PadicLocalLanglandsForGL2Qp §5.9, its *Needs:* line does not

The hypothesis paragraph of §3.5 (line 1212) takes "the projective envelope and its removal from Hom" from PadicLocalLanglandsForGL2Qp §§5.8–5.9; the *Needs:* line (line 1224) lists §§5.5 and 5.8 only. Add §5.9 there, or say that the removal from `Hom` is used in §3.7 only.

## Previous findings

The previous review, of `6355df4`, had no findings (no R-numbered remark); its one small correction is accounted for here.

- C01 — partly repaired: `gap:divisorial-char-ideal` and `gap:paskunas-p3-freeness` are gone (now `TauCeti.Iwasawa.divisorialCharIdeal` and PadicLocalLanglandsForGL2Qp §6.12); nineteen slugs remain, the same as on `main`; written again as C01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions and §0.1: `Ch` is `TauCeti.Iwasawa.divisorialCharIdeal`; equals `charIdeal` in a UFD; contains `Fitt₀`, being its divisorial hull | `A = ℤ_p⟦T⟧`, `M = A/(p,T)`; `M = A/𝔭`, height `𝔭` = 1; DVR `A_𝔭`, length `n` | `Ch = A`, `Fitt₀ = (p,T) ⊊ A`, hull of `(p,T)` is `A`; `Ch(A/𝔭) = 𝔭`; `Fitt₀ = 𝔪^n = Ch·A_𝔭` | agree with the pinned definition and its lemmas | none |
| Contract from Tau Ceti: `Ch ⊆ fA ⇔ ord_𝔭(f) ≤ length` at each height-one `𝔭`, `A` noetherian normal, `f ≠ 0` | `f` a unit; `M` pseudo-null; `A = k[[X,Y]]`, `M = A/(X²)`, `f = X, X², X³` | unit: `fA = A`, orders 0 ≤ any; pseudo-null: `Ch = A ⊆ fA` iff `f` unit iff all orders 0; `(X²) ⊆ (X)`: 1 ≤ 2 true, `(X²) ⊆ (X³)`: 3 ≤ 2 false | both directions hold; (⇐) is the (S₂) lemma named | none |
| Contract from Tau Ceti: hull of `Ch(M′)·Ch(M″)` in a short exact sequence | `0 → A/(X) → A/(X²) → A/(X) → 0` | `(X)·(X) = (X²)`, hull `(X²) = Ch(A/(X²))` | as `divisorialCharIdeal_eq_of_exact` states | none |
| §§7.8, 7.10: descent along finite `O → O′` by §4.6's base change and contraction | `O′/O` ramified of index `e`, `M = Λ_O/(ϖ)`; ideals `I ⊆ J` tested after extension | `char′ = (ϖ) = (ϖ′^e)`, extended ideal equal; `Λ_O′` free of rank `[O′:O]` over `Λ_O`, so `IΛ_O′ ∩ Λ_O = I`; `Γ_Q ≅ ℤ_p`, one variable, UFD | inclusion descends; §4.6's hypotheses (finite free, complete DVRs, finite residue fields) cover the use | none |
| §§3.1, 3.5, 3.7, 3.8 and the contract: `p = 3` freeness is PadicLocalLanglandsForGL2Qp §6.12, carried off fixed determinant by §5.8(iii) | `p = 3`, `ω² = 1`; `End ρ̄ = 𝔽`; twist of `(ε ∗; 0 1)` | two exclusions of §5.8 collapse to one at `p = 3`, the one §6.12 and the contract both state; §6.12(iv): rank one at generic points of `R_V`, fixed `ψ`; §5.8(iii): `R_ρ̄ ≅ R^ψ ⊗̂ Λ`, `p ≥ 3` | hypotheses match; supplier states what is used | none |
| `Suggested.lean` docstring: the pins have `charIdeal` and `divisorialCharIdeal` | both names at the pin | `charIdeal` in `TauCeti/RingTheory/Iwasawa/Char/Ideal.lean`, `divisorialCharIdeal` in `.../Char/Divisorial.lean`; still no Selmer group over a tower, no p-adic L-function | docstring true; headline still not statable | none |
| Record (layers and items) | merge base `72435ad` against head | 9 layers both sides; 0 headings removed or added; 0 Lean declarations; folder diff 8 insertions, 8 deletions | kept | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `6355df4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | PadicLocalLanglandsForGL2Qp §6.12 | yes ("6.12 Paškūnas 2016: type modules and type rings at `p = 3` for generic `ρ̄`") | yes: reducedness of `R_V` and rank-one freeness of `M(Θ)` at generic points, fixed determinant | replaces the gap |
| §3.5 | PadicLocalLanglandsForGL2Qp §§5.8(iii), 6.12 (text); §§5.5, 5.8 (*Needs:*) | yes | yes: (iii) gives `R_ρ̄ ≅ R^ψ ⊗̂ Λ` and `P̃ ≅ P̃^ψ ⊗̂ (1^univ∘det⁻¹)` for `p ≥ 3` | §6.12 is named as §3.8's input; §5.9 see N01 |
| §3.7 | PadicLocalLanglandsForGL2Qp §§5.8, 5.9, 6.12 | yes | yes | — |
| §3.8 | PadicLocalLanglandsForGL2Qp §§5.7, 5.8, 5.11, 6.1, 6.6, 6.12 | yes | yes: §6.12 is the `p = 3` form of §6.1's route through §5.11 | — |
| Layer 3 Examples and Dependencies | PadicLocalLanglandsForGL2Qp §6.12 | yes | yes | — |
| §7.8, §7.10 | PadicMeasuresIwasawaAlgebras §4.6 | yes ("Base change of the characteristic ideal") | yes: `char_(Λ_O′)(Λ_O′ ⊗ M) = char_(Λ_O)(M)·Λ_O′` for finite free `O → O′`, `Λ_O = O⟦T⟧` | contraction is argued in the contract, from freeness |
| §§0.1–0.3, 0.7, 1.10, 5.7–5.11, Dependencies of Layers 0, 1, 5, 7 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes: `charDivisor` over a normal domain, `charIdeal` over a UFD (unchanged citation) | the divisorial ideal now cited from Tau Ceti |
| §0.1 | SelmerIwasawaCohomology §§2.1, 2.7, 2.8, 2.9, 2.10, 3.1, 3.2 | yes (Selmer data; unramified and Greenberg conditions; Selmer groups; Pontryagin duals; Iwasawa cohomology; Shapiro) | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §0.1 | PadicMeasuresIwasawaAlgebras §4.6 | yes ("Characteristic ideals") | yes | read in full; changed item |
| §0.2 | SelmerIwasawaCohomology §2.23 | yes ("Primitive, imprimitive and strict condition-change triangles") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §0.2 | PadicMeasuresIwasawaAlgebras §§4.1, 4.6 | yes ("Pseudo-null modules and pseudo-isomorphism"; "Characteristic ideals") | yes | §4.6 read in full; §4.1 unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §0.2 | ArithmeticGaloisDuality §R02.4.3 | yes ("Poitou–Tate duality") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §0.3 | SelmerIwasawaCohomology §3.10 | yes ("Derived specialization and control spectral sequence") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §0.3 | PadicMeasuresIwasawaAlgebras §§4.6, 6.5 | yes ("Characteristic ideals"; "Higher Fitting ideals") | yes | §4.6 read in full; §6.5 unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §0.7 | IntegralHeckeAndGaloisDeterminants §1.4 | yes ("Reducibility ideals and quotient extensions") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §0.7 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes | read in full; changed item |
| §1.10 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes | read in full; changed item |
| §3.1 | LocalGaloisDeformationRings §F.2.5 | yes ("The universal deformation ring") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §3.1 | GL2ModularityLifting §§7.8, 12.1 | yes ("The local exclusions at p in the odd-prime sources, and how they are removed"; "Modularity transfer along a congruence at an odd prime …") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §3.5 | CompletedCohomologyAndLocalGlobalCompatibility §§4.1, 4.4, 4.5, 4.7 | yes (local Langlands families; Emerton’s refined compatibility and theorem; dual compatibility for completed homology) | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §3.5 | SmoothRepresentationsOfLocalGroups §SR.5.2; (gap:gl2-essential-vectors) | yes ("Integral blocks, Whittaker projectives and families"); the gap names no section | §SR.5.2 yes; the gap: not stated there | unchanged since `6355df4`; heading read on `main`, statement not re-read; inherited gap, see C01 |
| §3.7 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §3.7 | SelmerIwasawaCohomology §3.1 | yes ("Iwasawa cohomology") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §3.7 | CompletedCohomologyAndLocalGlobalCompatibility (gap:fw-zeta-local-descent) | names no section | not stated there | inherited gap, see C01 |
| §3.8 | KatoEulerSystems §§5.1, 5.4 | yes ("The rational Kato zeta morphism"; "Nakamura's twist-one zeta morphism") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §3.8 | LocalGaloisDeformationRings §3.4 | yes ("Potentially semistable deformation rings of fixed type") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §3.8 | CompletedCohomologyAndLocalGlobalCompatibility (gap:fw-zeta-local-descent) | names no section | not stated there | inherited gap, see C01 |
| §5.7 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes | read in full; changed item |
| §5.8 | IntegralHeckeAndGaloisDeterminants §§1.3, 1.4, 3a.1, 4.1, 4.2 | yes (Henselian lifting and GMAs; reducibility ideals; Hecke polynomials and Frobenius conventions; gluing of determinants; finite-quotient witnesses) | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §5.8 | OrdinaryAutomorphicFormsAndModularityLifting (gap:fujiwara-minimal) | names no section | not stated there | inherited gap, see C01 |
| §5.8 | IntegralIwasawaTheory §12.1 | yes ("Character quotients and the Wiles formulation") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §5.8 | SelmerIwasawaCohomology §3.11 | yes ("Classical restriction control with invariants and localization errors") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §5.8 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes | read in full; changed item |
| §5.9 | SelmerIwasawaCohomology §§2.23, 3.17 | yes (condition-change triangles; "Local cofreedom and an away-p Euler factor") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §5.9 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes | read in full; changed item |
| §5.10 | PadicFamilies §5.8; (gap:hilbert-hida-odd-degree) | yes ("Hida's control theorem for nearly ordinary Hilbert forms"); the gap names no section | §5.8 yes; the gap: not stated there | unchanged since `6355df4`; heading read on `main`, statement not re-read; inherited gap, see C01 |
| §5.10 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes | read in full; changed item |
| §5.11 | SelmerIwasawaCohomology §§3.10, 3.11, 3.16 | yes (derived specialization; restriction control; "Lattice independence, twists and degree-one specialization") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §5.11 | PadicFamilies §§5.8, 5.9; (gap:hilbert-hida-odd-degree) | yes (control theorem; "Weight-two algebraic primes are dense on every component"); the gap names no section | §§5.8, 5.9 yes; the gap: not stated there | unchanged since `6355df4`; heading read on `main`, statement not re-read; inherited gap, see C01 |
| §5.11 | DeformationAndDerivedPatchingAlgebra §§6.2, 7.3 | yes ("Quotients, coefficient change and framing"; "Minimal finite free representatives and residual detection") | yes | unchanged since `6355df4`; heading read on `main`, statement not re-read |
| §5.11 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes | read in full; changed item |
| §7.8 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes: base change of the characteristic ideal | read in full |
| §7.10 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes: base change of the characteristic ideal | read in full |
| §7.10 | KatoEulerSystems §§4.3, 6.6, 7.4; (gap:kato-neron-saturated-comparison) | yes ("Kato's hypotheses imply Rubin's, and the modular bound"; "Elliptic local lattice and Kato period"; "Elliptic ordinary and multiplicative divisibility"); the gap names no section | sections yes; the gap: not stated there | unchanged since `6355df4`; heading read on `main`, statement not re-read; inherited gap, see C01 |

- Source locators checked against the text: 3 (FW, remark after Theorem 3.6, p. 24, FW lines 1385–1390, naming Paškūnas's Propositions 2.13 and 2.33; Paskunas2016 Proposition 2.33, Paskunas2016 line 1013; Corollary 2.32, line 1006). Of the fifteen seeded targets, §§0.2, 3.1 and 5.11 lie in changed passages; in §§0.2 and 5.11 only a *Needs:* item changed, in §3.1 the sentence checked here. The README flags no locator as unverified.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `divisorialCharIdeal`, `map_divisorialCharIdeal_of_height_eq_one`, `divisorialCharIdeal_eq_top_iff`, `divisorialCharIdeal_eq_of_exact`, `divisorialCharIdeal_eq_charIdeal`, `fittingIdeal_le_divisorialCharIdeal` (all in `TauCeti/RingTheory/Iwasawa/Char/Divisorial.lean`), `charIdeal`, `charDivisor`, `IsLocalization.AtPrime.isDiscreteValuationRing_of_height_eq_one`, `TauCeti.satisfiesSerreS_two_of_forall_isIntegrallyClosed`, `Module.SatisfiesSerreS.mem_span_singleton_of_forall_height_eq_one`: 11 of 11 found, hypotheses as the README states them. The pin named in the README equals the manifest's.
- Cross-roadmap citations resolved: PadicLocalLanglandsForGL2Qp §§5.8, 5.9, 6.6, 6.12 and PadicMeasuresIwasawaAlgebras §4.6, all on `main`, whose two folders this head carries unchanged. The other citations of the *Needs:* lines of the changed sections (the rows above, 12 roadmaps) did not change since `6355df4`: each cited section was found by its heading on `main`; their statements were not read again.
- Automatic checks: all pass on this head; the notes are the bare `import Mathlib` and the inherited gaps (C01). Dependency check: `depcheck: 24 roadmaps, 132 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Pull request text: title, opening paragraph and the entry for this roadmap read against the head; the citation clauses match lines 509, 572, 714, 1144, 1154, 2218, 2285 and 2357; the last sentence is C02. Nothing outside `TauCetiRoadmap/` differs from `main`.
- Overlap: one other open pull request changes this roadmap and merges cleanly with this one; no cited id is dropped by an open pull request; this pull request drops no id. The earlier conflict with the gap-closing revision is gone, that revision being on `main` and merged here.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; shared objects are the SU and FW divisibilities and Nakamura's zeta morphism (owner: this roadmap, §§1.11, 2.21, 3.7–3.9) and the general Beilinson–Flach classes (owner: BeilinsonFlach; §§2.15–2.16 here are the CM specialization). The change touches none.

Source independence: changed passages only; 3 passages compared with 2 sources (the `p = 3` sentences of §§3.1, 3.5 and 3.8 with FW's remark after Theorem 3.6 and Paskunas2016 Proposition 2.33), none shared; largest share FW, 44 of 178 linked locators (as counted at `0c812c7`); contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; the changed citations feed their characteristic ideals over normal Hida branches and FW's `p = 3` case (Paškūnas 2016). Rests on the README and FW p. 24.

## Not verifiable

- NSW (5.3.9) Remark 3, the source of the supplier's base change of the characteristic ideal, is not among the texts held for this roadmap; the supplier's statement was read, its source was not.
- Nakamura's Theorem 4.7 was not re-read for the twisting step from fixed determinant; the sentence rests on PadicLocalLanglandsForGL2Qp §5.8(iii) as stated on `main`.

## Source issues

- none

## For the human reviewers

- none
