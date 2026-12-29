# Review of NeukirchUchidaWithRestrictedRamification (pull request #9839 at 04d122e)
**Verdict:** needs changes

**Summary.** Changes are needed: the earlier finding about omitting Shimizu’s general theorem remains. The restriction of local correspondences is repaired, and the changed quotient argument, Frobenius convention and Lean hypotheses introduce no further blocking defect. There is one small correction to the pull-request description and no format notes; the earlier question about permitting the narrower scope remains for the maintainers.

## R01 (P2) — The roadmap still excludes the general theorem because its proof requires an input it does not build

An implementer completing this roadmap would still prove only the special case selected to avoid Chenevier–Clozel. In the Summary of `TauCetiRoadmap/NeukirchUchidaWithRestrictedRamification/README.md`, lines 22–25, the explanation is now explicit: “Shimizu's general theorems are not targets of this roadmap.” The Scope paragraph, lines 734–739, retains that exclusion because no roadmap supplies the automorphic input. This explains the restriction but does not repair the earlier R02: the standing requirement is to build the missing theory, not restrict the target to the cases another route reaches.

The difference is substantive. Take both fields to be `ℚ` and both sets to be the rational primes `q ≡ 2 mod 3`. Their common prime set is nonempty and has density `1/2`, so Shimizu 2022, Corollary 5.2 applies to the identity isomorphism. But for every finite Galois `M/ℚ`, the primes splitting in `Mℚ(ζ₃)` lie in `cs(M/ℚ) ∖ S` and have density `1/[Mℚ(ζ₃):ℚ] > 0`; no witness `M` makes Theorem A apply. Corollary 5.2 and Theorem 5.1 are in arXiv:2009.10431v4, pp. 24–26; the fullness input is Proposition 2.2, from Chenevier–Clozel, Remark 5.3(i).

Keep Theorem A and its existing proof. Add Shimizu’s Theorem 5.1 and Corollary 5.2 as targets with their actual hypotheses, and provide their fullness and local-correspondence inputs as targets here or in an appropriate supplier: Shimizu, Propositions 2.1–2.2 and Theorem 2.6, including the cyclotomic-character input from §1. An absent supplier is a reason to plan that theory, not to omit the general result.

## C01 — The description still places all of Layer 1 in Ivanov’s §3.2

The description’s “**Layer 1.** Ivanov 2017 §3.2” is followed by Lemmas 3.2 and 3.4. Those lemmas are in §3.1; §3.2 begins with Theorem 3.5 (arXiv:1309.3046v1, pp. 4–6). The README has removed the corresponding misleading sentence at line 285. Change the description’s citation to “Ivanov 2017 §§3.1–3.2.”

## Previous findings

- R01 — repaired: §2.1, lines 452–461, requires distinct decomposition groups after intersection with the open subgroups and derives this from §1.1 under `(⋄_p)`; §§2.3 and 5.1 carry that condition through.
- R02 — partly repaired: the Summary, §2.4 and Scope now identify Theorem A as a special case of Corollary 5.2, but the general targets and their additional inputs remain excluded; carried as R01 above.

The earlier C01–C03 and N01–N03 are repaired in the folder: the inverse, quotient-space explanation, roots-of-unity hypothesis, source-order sentence, eight Lean names and explicit number-field binders are corrected.

## Verified sound

| statement | instances tried | values computed, each side | result | change |
|---|---|---|---|---|
| Summary / §1.4 hypotheses | full local group over `ℚ₅`, `p=3`; abelian rank-two wrong model | Completion contains `μ₃`; Sylow rank `2`; `ℤ₃²` has commutator `1`, hence fails nonabelianity | stated hypotheses restored | previous C03 repaired |
| §1.2(ii), quotient of prime spaces | `G=S₃`, `H=C₂`, `X=G/C₂` | `#X=3`; orbit sizes `2,1`; quotient has `2` points; saturation of one point has `2` points | quotient is compact and open | previous C02 repaired |
| §2.1, restriction | two order-two subgroups of `V₄`, `U=1`; infinite-index condition | old example gives `1=1`, now excluded; equality would force `∞≤[G:U]<∞` | extra hypothesis is sufficient | previous R01 repaired |
| §2.3, finite-level conclusion | `K=ℚ`, `L=ℚ(i)`, full correspondence; rational prime `5` | base degree sum `1`; upstairs sum `1+1=2=[L:ℚ]` on both sides; `P_{S_L}=P_S` | restricted assertion holds | restriction condition added |
| §2.4, common rational primes | `M₁=ℚ(i)`, `M₂=ℚ(√2)`, both bases `ℚ` | each splitting density `1/2`; intersection `q≡1 mod8` has density `1/4=1/[M₁M₂:ℚ]` | common set nonempty | new density comparison holds |
| §4.1, conjugation direction and Check | `K₁=K₂=L=ℚ(i)`, `l=3`, complex conjugation | `c(2+i)=2−i`, both norms `5`; on anticyclotomic `1`, both maps give `−1`; identity gives `1` | corrected inverse agrees | previous C01 repaired |
| §5.1, step 3 | identity correspondence, `K=ℚ`, auxiliary `M=ℚ(i)`, all primes | `P_S∩cs(M/ℚ)=\{q≡1 mod4\}` on both sides; rational density `1/2`, lifted density `2·1/2=1` | restriction supplies the needed correspondence | previous R01 repaired downstream |
| `existsUnique_equiv_map_stabilizer` | equal fields and sets; `M_i=K_i`, identity isomorphism | `cs(K/K)∖S=∅` for all primes; density `0`; stabilizer image `D_𝔓=D_𝔓` | explicit instances change no arithmetic hypothesis | number-field binders retained |
| `nonempty_ringEquiv_of_continuousMulEquiv` | equal fields, all primes, `M_i=K_i`; empty-set control | all-prime case: exceptional density `0`, field equivalence `id`; empty case: splitting density `1/[M:K]>0` | theorem remains nonvacuous | number-field binders retained |
| generality of Theorem A versus Corollary 5.2 | `K_i=ℚ`, `S_i=\{q:q≡2 mod3\}` | Corollary: densities `1/2,1/2`, common prime `2`; Theorem A: exceptional density `≥1/[Mℚ(ζ₃):ℚ]>0` | general theorem still omitted | R01 |

The rows for untouched statements stand as in the previous review of `9e1f4db`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary | StableSetsOfPrimes §3.8 | yes | yes | fullness for `cs(M/K)⊂~S`, with `R=∅` |
| 0.2 | ProfiniteProPGroups Layers 7 and 9 | yes | yes | Demushkin invariants and classification; only Lean labels changed |
| 0.2 | ProfiniteCohomology Layer 11 | yes | yes | cohomological dimension |
| 0.3 | LocalFieldsRamification | yes | yes | tame frame in its exact supplier contracts |
| 0.3 | ProfiniteProPGroups Layer 2 | yes | yes | Sylow existence, containment and images |
| 0.4 | DecompositionGroupsOfNumberFields §§2.1–2.3 | yes | yes | continuity and local cohomology |
| 0.4 | LocalGaloisGroups Layers 1, 2 and 4 | yes | yes | local ranks, inflation and free/Demushkin dichotomy |
| 1.2 | DecompositionGroupsOfNumberFields §2.1 | yes | yes | continuity for closed subgroups |
| 1.2 | StableSetsOfPrimes §3.7 | yes | yes | local pro-`p` realization |
| 1.2 | ArithmeticGaloisDuality §R02.7.1 | yes | yes | applied to Galois `K_S/L_U`; the head explains the `H`-quotient |
| 1.2 | ProfiniteCohomology Layer 5 | yes | yes | low-degree exact sequences; continuity comes from the separate §2.1 citation |
| 1.5 | StableSetsOfPrimes §§1.3, 1.5 | yes | yes | persistence and passage to finite bases |
| 2.4 | StableSetsOfPrimes §0.1 | yes | yes | almost inclusion, monotonicity and density-zero changes |
| 4.1 | ArithmeticGaloisRepresentations §5.9 | yes | yes | closed Haar-null sets give upper density zero |
| 5.1 | StableSetsOfPrimes §0.3 | yes | yes | Galois pull-back density formula |

- Sources: 13 result locators reopened: Shimizu 2022, Props. 2.1–2.2, Def. 2.5, Thm. 2.6, Rem. 2.7, Props. 2.8 and 3.3, Thm. 5.1 and Cor. 5.2; Ivanov 2017, Cor. 3.6; Ivanov 2014, Prop. 2.4; Chenevier–Clozel, Thm. 5.1 and Rem. 5.3(i).
- Libraries: 7 declarations reopened: Mathlib `NumberField.of_module_finite` (`Mathlib/NumberTheory/NumberField/Basic.lean:69`); Tau Ceti `IsDemushkin` (`TauCeti/Topology/Algebra/Group/Profinite/Demushkin/Basic.lean:84`), `maxUnramifiedOutside` and `galoisGroupS` (`TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.lean:84`), `frobeniusPrimeSet` (`TauCeti/NumberTheory/Chebotarev/FrobeniusPrimeSet.lean:91`), `hasDirichletDensity_splitCompletely` (`TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean:64`), `hasDirichletDensity_higherDegreePrimes` (`TauCeti/NumberTheory/ArithmeticDirichletSeries/DirichletDensity/Negligible.lean:258`).
- Suppliers: 15 citation rows resolved above against main; no supplier added or dropped and no overlapping ownership introduced.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; independent dependency output: `depcheck: 168 roadmaps, 1150 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Lean: direct elaboration passed with five `sorry` warnings; all eight `#check @name` types compared with the README; the two edited theorems retain their explicit `NumberField M_i` binders, derivable by `NumberField.of_module_finite`; no theorem closes by `rfl`, `simp` or `infer_instance`.
- Folder: no outside changes, no removed or renumbered layer, no fingerprint classification required; `metadata.toml` has `core = true`; description checked against this head.
- Filed text: none found.

Overlap check: read StableSetsOfPrimes, DecompositionGroupsOfNumberFields, NeukirchUchida, LocalAnabelianGeometry (#6810), GaloisCharacterizationOfPadicallyClosedFields (#6810), ProfiniteProPGroups (#5447 and #6810), and ArithmeticGaloisDuality (#9832); stability/fullness belongs to StableSetsOfPrimes, general decomposition groups to DecompositionGroupsOfNumberFields, unrestricted reconstruction to NeukirchUchida, local invariants to LocalAnabelianGeometry, Demushkin theory to ProfiniteProPGroups, and prime spaces to ArithmeticGaloisDuality. The changed passages import these objects; no new second owner found.

Source independence: changed passages only; 8 passages compared with 4 sources, no copied prose found. Largest share: Shimizu 2022, 24 of 55 bracketed source-locator citations before References. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: Theorem A is a case of Shimizu (2022), Cor. 5.2, proved through Ivanov's (2017) recognition of decomposition groups for stable sets and Ivanov's (2016) realization of local extensions; it extends the Neukirch–Uchida theorem (NeukirchUchida on main). Rests on the README and on the sources read.

Scope: mainstream mathematics — Shimizu, J. reine angew. Math. 785 (2022), 187–217, and Ivanov, Mosc. Math. J. 17 (2017), 371–383, and Algebra Number Theory 10 (2016); venues of the first two verified in Crossref, texts read on arXiv; the author's name matches none of the sources' authors.

## Not verifiable

- Published-version numbering was not compared: the reopened texts were arXiv:2009.10431v4, 1309.3046v1, 1309.2801v1 and 0706.3336v2.
- The earlier limitations for NSW, Labute 1967 and Ivanov’s thesis remain; no changed source assertion required reopening those texts.

## Source issues

- none

## For the human reviewers

- Theorem A remains contained in Shimizu 2022, Cor. 5.2; the general theorem’s Chenevier–Clozel input is still excluded (README, lines 734–739). Whether this roadmap may stop at the case provable without it remains a maintainer’s decision.
