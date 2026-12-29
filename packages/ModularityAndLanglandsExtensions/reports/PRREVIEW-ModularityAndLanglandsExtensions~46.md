# Review of ModularityAndLanglandsExtensions (pull request #10020 at 644afc4)
**Verdict:** accepted

**Summary.** The previous blocking finding is repaired: RG2.5.4 now defines the semisimplicity used by §5.2, and the changed passages introduce no new defect. This incremental re-review accepts the folder with two small corrections carried from untouched text on `main`, neither for repair in this pull request, and no format notes. No additional question is left for the human reviewers.

## C01 — Untouched text: README §1.2 points to the wrong anemic-eigensystem section

In `TauCetiRoadmap/ModularityAndLanglandsExtensions/README.md`, line 205, “AutomorphicFormsOnReductiveGroups §5.8/anemic-eigensystems” does not identify the stated supplier. `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/README.md`, line 1120, defines the universal presentation and eigensystems in §5.8a. Cite §5.8a in a separate pull request. This carries previous C04.

## C02 — Untouched text: README §§5.7–5.8 cite the compatibility layer for stable categories and Ind-completion

In `TauCetiRoadmap/ModularityAndLanglandsExtensions/README.md`, lines 2754 and 2796, the citation of EnhancedDerivedSheaves E5 sends the reader to compatibility of enhancements. `TauCetiRoadmap/EnhancedDerivedSheaves/README.md`, lines 111 and 1615, supplies stability through §E0.4 and Ind-completion through Layer E5:presentability. Correct these pointers in a separate pull request. This carries previous C05.

## Previous findings

- R01 — repaired: `TauCetiRoadmap/ReductiveGroupsPartII/README.md`, lines 7171–7178, defines semisimplicity through the finite-action algebraic group; lines 7223–7230 supply preservation by admissible L-homomorphisms. §5.2, line 2592, now cites that definition.

Previous C01–C03 are repaired: §5.2 cites GlobalNumberFields Layers 6, 8 and 9; §5.12 gives the anisotropic-modulo-centre argument and cites AutomorphicFormsOnReductiveGroups §3.2; the description no longer claims the absent L-group declaration exists at the pin. Previous C04–C05 remain as C01–C02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.2 semisimplicity through RG2.5.4 | Split GL₂: D=diag(2,3); U=[[1,1],[0,1]] | D_s=D; U_s=I≠U; U²=[[1,2],[0,1]]≠I | Diagonal passes; nontrivial unipotent fails | R01 repaired |
| §5.2 independence of the Weil lift | Inertia σ; dual G_m with w acting by inversion; g=2 | μ̂(wσ)=μ̂(w); both images (2,inversion); both squares (1,id), since 2·2⁻¹=1 | Same semisimplicity for both lifts | none |
| §5.2 preservation of semisimple classes | Trivial action, f=det, a(w)=4, h=diag(2,3) | f(h)a(w)=6·4=24; ρ(h,w)² has scalar 24²=576 | Source and image semisimple; power comparison agrees | none |
| §5.2 idele-topology input | Basic identity neighbourhood restricted at finite set T; v∉T | Integral units at v have coordinate 1 on T and unit coordinates elsewhere; their images lie in V | Corrected Layers 6 and 8 provide this topology | Previous C01 repaired |
| §5.12 discrete-spectrum reduction | D/ℚ ramified at {2,∞}; central modulus | Relative semisimple rank 0; only Levi D×. Nrd(t)=t²; central norm r gives twisted modulus r^(a−a)=1 | Automorphic constituents reduce to unitary discrete spectrum | Previous C02 repaired |
| §5.12 non-quasi-split counterexample | π=Δ; noncharacter Π, or Π=χ∘Nrd | Noncharacter: JL_p square-integrable, Δ_p spherical. Character: split-prime-3 ratio 3 or 1/3; cuspidal support has two rank-one terms | Neither case can equal the cuspidal Δ almost everywhere | none |

The rows for untouched statements stand as in the previous review of `5238cd4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | ReductiveGroups Layers 6–8 | yes | yes: reductive groups, Borel subgroups, root data and pinnings | main |
| 5.2 | ReductiveGroupsPartII RG2.5.2 | yes | yes: Weil/Galois forms and finite constant-group semidirect products | main, line 6771 |
| 5.2 | ReductiveGroupsPartII RG2.5.4 | yes | yes: semisimplicity, admissibility, pull-back, inflation and preservation | this pull request, lines 7157–7250 |
| 5.2 | GlobalNumberFields Layers 6, 8 and 9 | yes | yes: ideles, finite-extension topology and Hecke characters | Completed/GlobalNumberFields/README.md, lines 439, 476, 508 |
| 5.2 | GL2AutomorphicRepresentationsAndTransfer §R17.5.0 | yes | yes: global Weil group, local maps and geometric reciprocity | main, line 2668 |
| 5.2 | AutomorphicFormsOnReductiveGroups §§3.2, 3.5 | yes | yes: automorphic subquotients, induction criterion and Flath factorization | main, lines 690, 751 |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.4.2 | yes | yes: semisimple spherical parameters of normalized induction | main, line 3017 |
| 5.12 | AutomorphicFormsOnReductiveGroups §3.2 | yes | yes: cuspidal induced constituents; with no proper Levi, induction is the identity | main, line 694 |
| 5.12 | GL2AutomorphicRepresentationsAndTransfer §R17.3.1 | yes | yes: discrete spectrum, norm twists and noncharacter Jacquet–Langlands | main, line 1539 |
| 5.12 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes: almost-everywhere matching determines cuspidal support, including twists | main, line 1801 |

- Source locators reopened: 1, Arthur §4, pp. 44–45, including the quasi-split hypothesis (arthur-2003 lines 296–336). The seeded sample adds no locator check within the incremental change.
- Pinned declarations opened: 2, `TauCeti.HopfAlgebra.Point.jordanDecomposition` (TauCeti/Algebra/AlgebraicGroup/Representation/JordanDecomposition/Basic.lean, line 98) and `ContinuousMonoidHom.isOpen_ker_of_compactSpace_of_totallyDisconnectedSpace` (TauCeti/Analysis/Normed/Algebra/NoSmallSubgroups.lean, line 133); both cover their use.
- Supplier citations: all 10 rows resolved at main or the named supplier addition; ReductiveGroups §4.1 also supplies Jordan decomposition for the disconnected finite-action group over ℂ.
- Automatic checks at this head: every check passed, including the targeted build and supplier-gap check; no false positives set aside. Independent elaboration of Suggested.lean and all three `#check @` signatures passed with only the expected `sorry` warning; the ellipticity and non-CM hypotheses remain present.
- Dependency check rerun: `depcheck: 169 roadmaps, 1209 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against fe246a671668 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: §§5.2 and 5.6 are both read as `strengthened`; no editorial or unclassified entry. No layer or section is removed or renumbered by this update; Suggested.lean is unchanged.
- Title and description match the head, including both roadmap folders, the supplier addition, the rewritten §§5.2 and 5.6, and §5.12. No change outside those folders and the named fingerprint record; `core = true` remains present.
- Filed text: none found.

Overlap check: read ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII and AutomorphicGaloisRepresentationsPartII; the changed passages introduce no shared ownership. L-homomorphisms remain owned by ReductiveGroupsPartII RG2.5.4; the anisotropic argument applies AutomorphicFormsOnReductiveGroups §3.2 and GL2AutomorphicRepresentationsAndTransfer §R17.3.1. The ownership search found no second owner of the repaired definition.

Source independence: changed passages only; 2 mathematical passages compared with 2 supplier texts, and §5.12 also compared with Arthur §4 (1 external source); no copied nonstandard expression found. No new source locator or layer arrangement; the earlier arrangement assessment stands. Borel's text remains unverified as in the previous review.

Research link: §5.2 states Langlands's functoriality conjecture as in Arthur (2003) and Borel (1979), in the Weil form used throughout endoscopy; the roadmap's headlines are Sato–Tate (Barnet-Lamb–Geraghty–Harris–Taylor, 2011), symmetric powers (Newton–Thorne) and Bianchi Ramanujan (Boxer–Calegari–Gee–Newton–Thorne). Rests on the README and Arthur's text.

Scope: mainstream mathematics — number theory. The change restates Langlands's functoriality conjecture: Arthur, Bull. Amer. Math. Soc. 40 (2003), read; Borel, Proc. Sympos. Pure Math. 33 part 2 (AMS, 1979), venue from its DOI, text not opened. §5.12's counterexamples follow from Jacquet–Langlands and strong multiplicity one. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Borel, Automorphic L-functions, §15.1 p. 54 and §17.1 pp. 56–57: the previous review could not access the publisher's text; those unchanged locators and wording against that text were not rechecked.
- The rest of RG2.5.4, beyond the interface used by §5.2, belongs to the separate ReductiveGroupsPartII review.

## Source issues

- none

## For the human reviewers

- none
