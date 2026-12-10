# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `9c39f15`. The change replaces the declared gap for the domain property of Iwasawa algebras of torsion-free groups with a citation of NoncommutativeAndEquivariantIwasawa §0.18, which this pull request adds. That section states the property for every torsion-free compact p-adic analytic group and every coefficient ring O and residue field k, which covers the use in criterion (b) of §3.3. It was checked against Ardakov–Brown §4.3 and Emerton–Paškūnas §2.5, together with the sections that cite §3.3. There is no finding, so the change is accepted. Two small corrections remain, neither blocking: one about the twelve supplier gaps inherited from `main`, one about locators given as line numbers of a text extraction. One error in a source is recorded, and nothing is left for a human to decide.

## C01 — Twelve supplier gaps inherited from `main` remain declared, three of them in the paragraph this change rewrites

An implementer of §3.3 and the layers after it still depends on statements that no section of the repository makes. The README on `main` already declares these twelve gaps, and this change leaves them as they were: gap:capture-formalism, gap:fixed-centre-specialisation and gap:crystalline-closure-components on CompletedCohomologyAndLocalGlobalCompatibility; gap:principal-series-types, gap:minimal-stratum-types and gap:crystalline-inertial-types on SmoothRepresentationsOfLocalGroups (§SR.5.2); gap:projective-products on PadicMeasuresIwasawaAlgebras (Layer 1, §1.7); gap:completed-tensor-reduced-equidimensional and gap:geometric-component-splitting on DeformationAndDerivedPatchingAlgebra (§4.6); gap:framed-ring-components on LocalGaloisDeformationRings (§1.1); gap:pd-crystalline-lift on ModularityAndLanglandsExtensions (§2.1); and gap:berthelot-points-components on AdicSpacesPartIII (§R2.9). Three of them (capture-formalism, principal-series-types, minimal-stratum-types) appear in the §3.3 paragraph and *Needs:* line that this change rewrites (lines 189 and 202).

The repair is the one this change applies to gap:torsion-free-iwasawa-domain. State each contract as a new section at the end of the named supplier's layer, then replace the token and the "must provide" paragraph by a citation of that section. A contract that is special to this roadmap would be stated here instead.

## C02 — Many locators give line numbers of a text extraction, including in the two paragraphs this change rewrites

A reader who holds the published paper cannot resolve "EP lines 542–551" or "AB lines 382–390". The README has 103 such line-number locators. Most of them stand beside a theorem number or a printed page and could simply be dropped. That includes the §3.3 paragraph and the "From §0.18" paragraph rewritten here (lines 189 and 556). Six give only a line number or a bare "line", and each has a published replacement:

- "Amice's theorem, DPS line 1900" (§3.4, line 210): this is the proof of DPS Lemma 7.3, p. 41. It is not the proof of Theorem 7.4, which is how an earlier review placed it.
- "DPS line 1961" (§3.4, line 212): the proof of DPS Corollary 7.7, p. 42.
- "IYE line 224" (line 526 and the IYE reference entry): IYE §2.1.
- "IYE Proposition 5.9, line 1020" (line 526): drop "line 1020".
- "IYE line 1033" (line 528): the proof of IYE Proposition 5.10.
- "BIPD lines 436–437" (line 528): the proof of BIPD Theorem 4.2, p. 10.

The earlier review's other three corrections (the capture contract and §5.9, the inputs of gap:crystalline-closure-components, and the bare section numbers in "From §5.10") are repaired in the text on `main`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.3 (b), line 189: k[[H]] a domain for torsion-free H, so cyclic k[[H]]/I of canonical dimension dim H has I=0 | H=1; H=ℤ_p, I=(T); H=ℤ_p×ℤ/p | k[[1]]=k; Hom(k[[T]]/(T),k[[T]])=0, grade 1, δ=0<1; ℤ_p×ℤ/p: s·s^(p−1)=0, k[[T]]-rank 1, not p | Holds; torsion-freeness needed, as the Check says | none |
| "From §0.18" (line 556) against NoncommutativeAndEquivariantIwasawa §0.18 at this head | hypotheses; H=ℤ_p×ℤ/ℓ, ℓ≠p | Both: compact p-adic analytic, nontrivial elements of infinite order, every finite O and its k; ℓ⁻¹Σg idempotent, excluded on both sides | Agree; covers the use in §3.3 | none |
| Torsion-free ⇒ pro-p (line 556; §0.18 Check) | p odd, ℤ_p⋊{±1}; H/V of order divisible by ℓ≠p | −1 has order 2, so not torsion-free; an ℓ-Sylow subgroup meets V trivially, so is finite and nontrivial, giving torsion | Matches AB lines 385–388 | none |
| §0.18 step 2, integral case from the residual case | O=ℤ_p[√p], H=ℤ_p, x=√p·T, y=p | ϖ=√p central and regular, ⋂ϖ^n=0; x′=T, y′=1, residue T≠0; xy=p√p·T≠0 | Holds with ramified O | none |
| AB §4.3 Theorem, p. 10 (line 556, AB entry) | locator, coefficients | AB lines 382–390, printed p. 10: Ω_G and Λ_G are domains iff G is torsion free; ℤ_p and 𝔽_p only, as the README says | Match | none |
| AB §4.2 Theorem, p. 10, and Walker's theorem | torsion-free G | (2): Ω_G semiprime, no finite normal subgroups; (3): Λ_G always semiprime; Walker's theorem as AB lines 377–378 state it | Match | none |
| EP §2.5, p. 349 (use for O and k) | EP lines 540–541 | k[[K]] and O[[K]] domains for torsion-free K, citing AB Theorem 4.3 | Match | none |
| Sample 3.3: EP Prop. 2.18, Rem. 2.19, Lemmas 2.21–2.22, Prop. 2.23 | printed pages | pp. 347–348; 348–349; 349; 349–350; 350 (§2.5 opens p. 349) | Match | none |
| Sample 3.3: EP Lemma 3.16, Props. 3.11, 3.25, 3.26 | F=ℚ_5, E=ℚ_5(√5), e=2, n even | 3.16 (p. 355): m prime to e(q_E−1), README's j≡1 is a subset; even n: no minimal α, so I(n)=∅, against 3.25's ∼q_E^n | README Check correct; source error | Source issues |
| Sample 5.3 (cites §3.3) | BIP Thm 6.1, proof; EP Thms 5.1, 5.3 | BIP p. 46, proof p. 50 (lines 2311–2312, 2480–2483); EP p. 363, p. 365 | Statement unaffected by the citation change | none |
| Sample 6.5 (cites §3.3) | p=5, d=2, E=ℚ_5(√5) | 5∤4; e=2, tame; √5 minimal (v=1 prime to 2); EP §3.4 pp. 354–358, BIP Remark 6.2 p. 46 | Unaffected | none |
| Earlier review's C01–C04 | lines 140, 520, 524, 526, 210 | C01–C03 repaired on `main`; C04 open; DPS line 1900 lies in the proof of Lemma 7.3 (p. 41) | Carried as C02 | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 (b) and *Needs:* | NoncommutativeAndEquivariantIwasawa §0.18 | yes, added by this pull request | yes: no zero divisors in O[[H]] and k[[H]] for torsion-free compact p-adic analytic H, every O and k | k case rests on AB §4.3 and EP §2.5 (its step 1) |
| §3.3 *Needs:* | NoncommutativeAndEquivariantIwasawa §F.1 | yes, on `main` | yes: grade and its invariance under open subgroups | unchanged item |
| §3.3 *Needs:* | NoncommutativeAndEquivariantIwasawa §0.11 | yes, on `main` | yes: gl.dim d and d+1 without p-torsion; canonical dimension | unchanged item |
| §3.3 *Needs:* | CompletedCohomologyPartII §F.1 | yes, on `main` | yes: Schikhof duality, admissible Banach category | unchanged item |
| §3.3 *Needs:* | CompletedCohomologyPartII §5.8 | yes, on `main` | yes: growth along the uniform power filtration, stated for invariants of the dual | unchanged item |
| §3.3 *Needs:* | SmoothRepresentationsOfLocalGroups §SR.2.1, §§SR.3.1–SR.3.2 | yes, on `main` | yes: smooth and compact induction; cuspidal support, Bernstein decomposition | unchanged items |
| §3.3 *Needs:* | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes, on `main` | partly: simple strata, simple characters and types; the EP families are inherited gaps | C01 |
| §3.3 *Needs:* | PadicMeasuresIwasawaAlgebras Layer 1 | yes, on `main` | yes: completed group rings and their comparison with the completed group algebra (§1.7) | unchanged item |
| Layer 3 Dependencies; scope (line 488); contracts (lines 554–556); AB entry | NoncommutativeAndEquivariantIwasawa §0.18 | yes | yes | same section as the first row |

- Source locators read in the cached texts this round: 19 (AB §§4.2–4.3; EP §2.5, Prop. 2.18, Rem. 2.19, Lemmas 2.21–2.22, Props. 2.23, 3.11, 3.25, 3.26, Lemmas 3.16, 3.20, 3.21, Thms 5.1, 5.3; BIP Thm 6.1, Rem. 6.2; DPS proofs of Lemma 7.3 and Cor. 7.7; IYE §2.1, Props. 5.9–5.10; BIPD proof of Thm 4.2). All match, except the error in EP Prop. 3.25 recorded below. The sampled targets 1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 3.5, 4.1, 5.2, 6.1, 6.2 and 6.3 lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: 9 for the changed sections (table above). NoncommutativeAndEquivariantIwasawa on `main` (79277ff) has no §§0.16–0.19, so §0.18 is new to this pull request and no one else adds it. Neither this folder nor that supplier changed on `main` since the merge base.
- Record: no heading, layer, item or Lean declaration removed or added. The closed slug appears nowhere in the README, and 12 contracts remain declared.
- Library: pinned Tau Ceti `TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Basic.lean` has only a `NoZeroSMulDivisors` instance, with no domain theorem for completed group algebras. CompletedCohomologyPartII §F.5 states the domain property for uniform groups only. So §0.18 duplicates nothing.
- Automatic checks: all passed. Dependency check: `depcheck: 31 roadmaps, 152 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (unchanged): exit 0, no messages. It has no declaration, so the `#check` comparison and the one-tactic probe do not apply.
- Pull request text against this folder: the table row "NoncommutativeAndEquivariantIwasawa … CompletedCohomologyAndLocalGlobalCompatibilityPartII (§0.18)" and the sentence "Every cited roadmap is on main" agree with the head. The text adds and drops no supplier of this roadmap, removes no section or declaration and changes only README files.
- Downstream use (the changed clause only): §3.3 criterion (b), 3 clauses: k[[H]] is a domain for torsion-free compact p-adic analytic H → NoncommutativeAndEquivariantIwasawa §0.18; grade and its open-subgroup invariance → §F.1; canonical dimension through the global dimension → §0.11.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility (on `main` and at the heads of #4628 and #4629), PadicLocalLanglandsForGL2Qp, HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII and CompletedCohomologyPartII. None of them states the domain property of O[[H]] or k[[H]] for torsion-free H. CompletedCohomologyPartII §F.5 states only the uniform case and cites NoncommutativeAndEquivariantIwasawa. The owner is NoncommutativeAndEquivariantIwasawa §0.18, cited here. Nothing else is shared by the change.

Source independence: changed passages only; 4 passages (README lines 189(b), 488, 556, 628) compared with 2 sources (EP lines 540–551, AB lines 377–390). None shares wording beyond forced vocabulary; the longest run is 4 words, "scalar local and noetherian", at AB line 388. The largest share of locators is EP, about 50 of 138. No layer is added, removed or reordered, so contents were not compared.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023, Theorems 6.1, 6.8) and Emerton–Paškūnas (2020, Theorems 5.1, 5.3), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022, Theorem 3.3, Corollary 5.2). The changed criterion of §3.3 is Emerton–Paškūnas §2.5, resting on Ardakov–Brown (2005, §4.3). This rests on the README summary and on BIP §6, EP §§2.5, 3.4 and AB §4, read this round.

## Not verifiable

- Walker's theorem in its original source (cited by Ardakov–Brown as their reference [39]) is not among the cached texts; its statement was taken from AB §4.3.
- AB §4.2 proves semiprimeness for 𝔽_p coefficients only. For a larger finite residue field k, the property that §0.18 takes from the sources (EP §2.5 uses it) was checked by the separable base-change argument and not in a primary source.

## Source issues

- **Error** in EP at Proposition 3.25, p. 358: the source says the number of classes at depth n grows like q_E^n for every n>2m; it should be the same estimate only at depths n for which E has a minimal element of valuation −n, none existing when n and e(E/F) share a factor (Definition 3.12); affects the proof.

## For the human reviewers

- none
