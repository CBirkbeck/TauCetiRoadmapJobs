# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `9c39f15`. The change replaces the declared gap for the domain property of Iwasawa algebras of torsion-free groups by a citation of NoncommutativeAndEquivariantIwasawa §0.18, which this pull request adds; that section was read at this head and states the property for every torsion-free compact p-adic analytic group and every O and k, which covers criterion (b) of §3.3. The changed passages were checked against Ardakov–Brown §§4.2–4.3 and Emerton–Paškūnas §2.5, and the sections that cite §3.3 were read. There is no finding, so the change is accepted; three small corrections remain, none blocking, one error in a source is recorded, and nothing is left for a human to decide.

## C01 — Twelve supplier gaps inherited from `main` remain declared, three of them in the paragraph this change rewrites

An implementer of §3.3 and of the later layers still depends on statements that no section of the repository makes. The README on `main` already declares these twelve, and the change leaves them as they were: gap:capture-formalism, gap:fixed-centre-specialisation and gap:crystalline-closure-components on CompletedCohomologyAndLocalGlobalCompatibility; gap:principal-series-types, gap:minimal-stratum-types and gap:crystalline-inertial-types on SmoothRepresentationsOfLocalGroups (§SR.5.2); gap:projective-products on PadicMeasuresIwasawaAlgebras (Layer 1, §1.7); gap:completed-tensor-reduced-equidimensional and gap:geometric-component-splitting on DeformationAndDerivedPatchingAlgebra (§4.6); gap:framed-ring-components on LocalGaloisDeformationRings (§1.1); gap:pd-crystalline-lift on ModularityAndLanglandsExtensions (§2.1); gap:berthelot-points-components on AdicSpacesPartIII (§R2.9). Three of them (capture-formalism, principal-series-types, minimal-stratum-types) stand in the §3.3 paragraph and *Needs:* line the change rewrites (lines 189 and 202).

The repair is the one this change applies to the domain property: state each contract as a new section at the end of the named supplier's layer, and replace the token and the "must provide" paragraph by a citation of that section; a contract special to this roadmap is stated here instead.

## C02 — The two rewritten paragraphs keep locators that are line numbers of a text extraction

A reader holding the published papers cannot resolve "EP lines 542–551", "EP lines 558–577" or "AB lines 382–390" in the §3.3 paragraph (line 189) and in the "From §0.18" paragraph (line 556). Each stands beside a locator a reader can use (EP Lemma 2.21, p. 349; EP Lemma 2.22; Ardakov–Brown §4.3, Theorem, p. 10; §4.2, Theorem, p. 10; EP §2.5, p. 349), all of which were confirmed in the texts, so the line numbers can simply be dropped.

## C03 — Untouched text: `README.md`, §3.4 (lines 210, 212), the "From CompletedCohomologyAndLocalGlobalCompatibility" contracts (lines 526, 528) and the IYE reference entry: six locators give only a line number

The README has over a hundred line-number locators; most stand beside a theorem number or printed page and can be dropped. Six have nothing else, and each has a published replacement, read in the texts:

- "Amice's theorem, DPS line 1900" (line 210): the proof of DPS Lemma 7.3, p. 41.
- "DPS line 1961" (line 212): the proof of DPS Corollary 7.7, p. 42.
- "IYE line 224" (line 526 and the IYE reference entry): IYE §2.1, first sentence.
- "IYE Proposition 5.9, line 1020" (line 526): drop "line 1020".
- "IYE line 1033" (line 528): the proof of IYE Proposition 5.10.
- "BIPD lines 436–437" (line 528): the proof of BIPD Theorem 4.2.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.3 (b), line 189: k[[H]] a domain for torsion-free H, so cyclic k[[H]]/I of canonical dimension dim H has I=0 | H=1; H=ℤ_p, I=(T); H=ℤ_p×ℤ/p | k[[1]]=k, I=0 forced; Hom(k[[T]]/(T),k[[T]])=0, grade 1, δ=0<1; ℤ_p×ℤ/p: s·s^(p−1)=0, k[[H]]/(s) has δ=1=dim H, I≠0 | Holds; torsion-freeness needed, as the Check says | none |
| Hom(k[[H]]/I,k[[H]]) = right annihilator of I (line 189) | Λ=k[[T]], I=(T); Λ=k[s]/(s²), I=(s) | {x: Tx=0}=0; {x: sx=0}=(s)≠0 | Zero exactly as claimed in a domain; matches EP Lemma 2.21 (EP lines 542–551) | none |
| "From §0.18" (line 556) against NoncommutativeAndEquivariantIwasawa §0.18 at this head | hypotheses; H=ℤ_p×ℤ/ℓ, ℓ≠p | Both sides: compact p-adic analytic, every nontrivial element of infinite order, every finite O and its k; ℓ⁻¹Σg idempotent ≠0,1, excluded on both sides | Agree; covers the use in §3.3 | none |
| §0.18 step 2: integral case from the residual one | O=ℤ_p[√p], H=ℤ_p, x=√p·T, y=p=ϖ² | a=1, b=2, x′=T, y′=1; residue of x′y′ is T≠0; xy=ϖ³T≠0 | Holds with ramified O | none |
| Torsion-free ⇒ pro-p (line 556; §0.18 Check) | ℤ_p⋊{±1}, p odd; H/V with an element of order ℓ≠p | −1 has order 2, group not torsion-free; ℓ-Sylow of the procyclic closure meets pro-p V trivially, embeds in H/V: finite, nontrivial | Matches AB lines 385–388 | none |
| AB §4.3 Theorem, p. 10 (line 556, AB entry line 628) | locator, coefficients, "exactly when" | AB lines 382–383, running head "10": Ω_G and Λ_G domains iff G torsion free; coefficients 𝔽_p, ℤ_p only, as the README says | Match | none |
| AB §4.2 Theorem, p. 10, and Walker's theorem (line 556) | torsion-free G | (2) Ω_G semiprime iff no finite normal subgroup of order divisible by p; (3) Λ_G always; Walker: scalar local noetherian semiprime of finite gl.dim ⇒ domain (AB lines 377–378) | Match | none |
| EP §2.5, p. 349: use for O and k (line 556) | EP lines 540–541 | torsion-free K is pro-p; k[[K]] and O[[K]] integral domains, citing AB Th. 4.3; p. 350 begins at EP line 570 | Match | none |
| Sample 3.3: EP Lemma 2.22, p. 349–350 | EP lines 558–577 | dim_L Π^{K_n}∼(K:K_n) ⇒ Π=C(K,L); bounds dim_k(Θ^d/ϖ)_{K_n} ≥ dim_L Π^{K_n}, ≤ (K:K_n), as README (c) | Match | none |
| Sample 3.3: EP Lemma 3.16 (p. 355), Props. 3.25, 3.26 (p. 358) | F=ℚ_5, E=ℚ_5(√5), e=2, n even | no minimal α with v_E(α)=−n when 2 divides n, so I(n)=∅; source's 3.25 claims ∼q_E^n for all n>2m | README's admissible-depth argument correct; source error | Source issues |
| Samples 5.3, 5.4, 6.4 (cite §3.3) | lines 335–358, 453–462 | cite §3.3 for capture by the two families only; no dependence on which section supplies the domain property | Unaffected | none |
| Other samples (1.1, 1.2, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 6.1, 6.3) | diff hunks | hunks at lines 189, 202, 253, 488, 554–556, 628 only | Untouched and unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 (b) and *Needs:* | NoncommutativeAndEquivariantIwasawa §0.18 | yes, added by this pull request (absent on `main`, whose Layer 0 ends at §0.15) | yes: no zero divisors in O[[H]], k[[H]] for torsion-free compact p-adic analytic H, every O, k | residual case rests on AB §4.3 and EP §2.5 |
| §3.3 *Needs:* | NoncommutativeAndEquivariantIwasawa §F.1 | yes, on `main` | yes: grade, invariance under open subgroups | unchanged item |
| §3.3 *Needs:* | NoncommutativeAndEquivariantIwasawa §0.11 | yes, on `main` | yes: global dimension d and d+1 without p-torsion | unchanged item |
| §3.3 *Needs:* | CompletedCohomologyPartII §§F.1, 5.8 | yes, on `main` | yes | unchanged items |
| §3.3 *Needs:* | SmoothRepresentationsOfLocalGroups §SR.2.1, §§SR.3.1–SR.3.2, SR.5.2 | yes, on `main` | SR.5.2 partly: the EP families are inherited gaps | C01 |
| §3.3 *Needs:* | PadicMeasuresIwasawaAlgebras Layer 1 | yes, on `main` | yes | unchanged item |
| Layer 3 Dependencies (line 253); scope (line 488); contracts (lines 554–556); AB entry (line 628) | NoncommutativeAndEquivariantIwasawa §0.18 | yes | yes | same section as the first row |

- Source locators read in the cached texts this round: 16 (AB §4.2, §4.3, Walker's statement; EP §2.5, Lemmas 2.21, 2.22, 3.16, Props. 3.25, 3.26; DPS Lemma 7.3 proof, Cor. 7.7 proof; IYE §2.1, Props. 5.9, 5.10; BIPD Theorem 4.2 proof; EP printed pages 349–350, 355, 358). All match except the error in EP Prop. 3.25 below.
- Cross-roadmap citations resolved: 9 for the changed sections (table above). Neither this folder nor NoncommutativeAndEquivariantIwasawa nor CompletedCohomologyPartII changed on `main` (88b1f7a) since the merge base; a trial merge of this head into `main` is clean.
- Record: no heading, layer, item or Lean declaration removed or added; the closed slug occurs nowhere in the README; 12 "must provide" contracts remain, all inherited.
- Earlier review (same head): no finding; its two small corrections stand as C01 and C02–C03.
- Automatic checks: all passed. Dependency check output: `depcheck: 30 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. NoncommutativeAndEquivariantIwasawa §0.18 needs only its own §§0.2, 0.11 and Tau Ceti, so the new consumer line there makes no cycle.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (unchanged, no declaration): exit 0, no messages; the `#check` comparison and one-tactic probe have nothing to apply to. The seven headlines are named in the docstring as not statable (no framed deformation ring at the pins).
- Pull request text against this folder: the row "NoncommutativeAndEquivariantIwasawa … CompletedCohomologyAndLocalGlobalCompatibilityPartII (§0.18)", "Citations in 8 consumer roadmaps" (8 counted) and "Every cited roadmap is on main" agree with the head; no section, declaration or supplier of this roadmap is removed or added.
- Downstream use (the changed clause): §3.3 criterion (b), 3 clauses: k[[H]] a domain for torsion-free compact p-adic analytic H → NoncommutativeAndEquivariantIwasawa §0.18; grade and its open-subgroup invariance → its §F.1; canonical dimension through global dimension → its §0.11.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2Qp, HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII; the one object the change concerns, the domain property of O[[H]] and k[[H]] for torsion-free H, is owned by NoncommutativeAndEquivariantIwasawa §0.18 and cited here; nothing else shared by the change. No other open pull request changes this folder.

Source independence: changed passages only; 4 passages (README lines 189(b), 488, 556, 628) compared with 2 sources (EP lines 540–551, AB lines 374–390), none shared beyond forced vocabulary (longest run 4 words, "scalar local and noetherian", AB line 388); largest share EP, roughly 50 of 140 locators; no layer added, removed or reordered, so contents not compared.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023) and Emerton–Paškūnas (2020), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022); the changed criterion of §3.3 is Emerton–Paškūnas §2.5, resting on Ardakov–Brown (2005) §4.3. Rests on the README summary and EP §2.5, AB §4 read this round.

## Not verifiable

- Walker's theorem in its original source (reference [39] of Ardakov–Brown) is not among the cached texts; its statement was read in AB §4.3.
- Ardakov–Brown state semiprimeness and the domain property for 𝔽_p and ℤ_p coefficients only; for a larger finite k the statement is the one EP §2.5 uses with that citation, and no primary proof for general k was read.

## Source issues

- **Error** in EP at Proposition 3.25, p. 358: the source says the number of classes at depth n grows like q_E^n for every n>2m; it should be that estimate only at depths n for which E has a minimal element of valuation −n, none existing when n and e(E/F) share a factor; affects the proof.

## For the human reviewers

- none
