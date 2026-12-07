# Review of AutomorphicCongruences (pull request #4458 at c874316)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 74 changed lines since `1da5466`. Changes are needed, both in the reworded supplier contract `gap:hida-rankin-selberg-cm`: it now defines the CM Rankin–Selberg function as a specialization of an object that BeilinsonFlach builds only for p ≥ 5, so the function this roadmap uses at p = 3 has no constructor, and it asks PadicFamilies to consume BeilinsonFlach, which itself consumes PadicFamilies. The rewritten §§2.15, 2.16 and 2.20 agree with BeilinsonFlach §§1.1–1.2, 3.1–3.3, 4.1, 5.1 and 7.1–7.2 as they stand at this head and with KLZ17 at the cited places. There are three small corrections and one format note, and two points for a human to decide.

## R01 (P1) — After the rewording of `gap:hida-rankin-selberg-cm`, nobody constructs the Rankin–Selberg p-adic L-function against the CM family at p = 3

The roadmap uses this function at every odd prime, and explicitly at p = 3; an implementer of those sections now finds a contract that supplies only a comparison with an object that does not exist there.

In the supplier contracts (the PadicFamilies paragraph, line 2300) the gap is now "the CM-family specialization and normalization comparison of BeilinsonFlach §4.2's general Hida Rankin–Selberg p-adic L-function, for an imaginary quadratic K in which the odd prime p splits", and it ends "The general analytic construction is supplied by BeilinsonFlach; this gap supplies the CM family …, its denominator and the indicated normalization/interpolation comparison only." On `main` the same contract read "It is the construction, its denominator and its interpolation formula only". BeilinsonFlach §4.2 builds its function "on the cuspidal branches and coefficient rings of KLZ17 §7.7" from the eigenfunctional of its §4.1, which states "The two families have tame levels prime to p, p≥5"; KLZ17 §7.2 (p. 35) assumes p ≥ 5 for the rest of that paper, as §2.15 here already records. The consumers of the gap are not restricted to p ≥ 5: §6.5 is stated for p > 2, §6.1 for p ∤ 2N with the worked instance 11a1 at p = 3 and K = ℚ(√−2) in §2.15, §2.16 says of the two fixed-form laws "at p = 3 they are part of the fixed-form target of §2.15", and §2.8 keeps p = 3. At that instance BeilinsonFlach §4.2 provides no function, so its "CM-family specialization" is empty and both Rankin–Selberg functions L_p(g(α)/K, Σ^(1)), L_p(g(α)/K, Σ^(2′)) of §2.16 are unowned.

The smallest change: restore the construction to the gap ("the construction, its denominator and its interpolation formula", as on `main`, for every odd p), and state the agreement with BeilinsonFlach §4.2 on the common domain p ≥ 5 as a separate sentence owned as R02 proposes.

## R02 (P2) — The reworded gap makes PadicFamilies consume BeilinsonFlach, which consumes PadicFamilies

A contract that PadicFamilies "must provide" a statement about BeilinsonFlach §4.2's function cannot be met without PadicFamilies citing BeilinsonFlach, and the two roadmaps would then cite each other.

BeilinsonFlach §4.2 lists among its needs "PadicFamilies' ordinary forms, Eisenstein measures and weight space", its §4.1 needs "PadicFamilies' ordinary towers, classical control and §§4.0–4.2", and its supplier contracts import PadicFamilies §§4.0.1, 4.1–4.2, 4.6 and 4.9. The gap at line 2300 and the PadicFamilies row of the neighbour table (line 2208, "CM-family specialization and normalization of BeilinsonFlach's general Hida Rankin–Selberg p-adic L-function (gap:hida-rankin-selberg-cm)") ask PadicFamilies for a comparison whose statement names that later object. BeilinsonFlach's own scope section assigns "the CM/Shapiro specialization, its extra integral normalization" to this roadmap, not to PadicFamilies.

The smallest change: keep the gap self-contained (R01), and make the comparison of the CM function with the specialization of BeilinsonFlach §4.2, for p ≥ 5, a target of this roadmap, for instance one sentence in §2.16 beside the transport of the two reciprocity laws, with BeilinsonFlach §4.2 added to that section's needs. PadicFamilies then needs nothing from BeilinsonFlach.

## C01 — In §2.16 the pointer "(§2.2)" reads as this roadmap's §2.2, which is semi-ordinary Hida theory

The new opening paragraph of §2.16 (line 938) says the supplier "proves the regulator evaluation from the syntomic calculation at geometric specializations (§2.2)". In this README §2.2 is "Semi-ordinary Hida theory and the fundamental exact sequence"; the syntomic evaluation is BeilinsonFlach §2.2. Write "(BeilinsonFlach §2.2)".

## C02 — "the LZ addendum" and "LZ §9" name a paper that this README's references do not contain

The new paragraph of §2.20 (line 1028) and the BeilinsonFlach supplier contract (line 2369) cite "the LZ addendum" and "LZ §9". The only LZ key in the references here is LZ14, the paper on ℤ_p²-extensions, which has no such addendum; the intended work is the Coleman-families paper that BeilinsonFlach lists as LZ16. Either add LZ16 to the references and cite "LZ16 §§9.1–9.3", or cite only "BeilinsonFlach §7.2", which already carries the ranges.

## C03 — Layer 2's dependency list was not updated with the change to §2.15

The `### Dependencies` paragraph of Layer 2 (line 1100) does not name BeilinsonFlach, although §§2.15, 2.16 and 2.20 now need its §§1.1–1.2, 3.1–3.3, 4.1, 5.1 and 7.1–7.2. It still lists KatoEulerSystems §0.1, which was needed only by §2.15 on `main` and which no `*Needs:*` line of the README lists any more; the neighbour table (line 2221) and the import sentence "Import KatoEulerSystems §0.1 (rational auxiliary independence)" (line 2324) still carry it too. Add BeilinsonFlach to the Layer 2 suppliers, and either drop §0.1 from the three places or name the target that uses it.

## N01 — The retitled §2.15 keeps no anchor for its former heading

The heading of §2.15 changed while its number and subject stay; the three links inside this README were updated, and no other roadmap on `main` or in an open pull request links to the former anchor. A line `<a id="215-λ-adic-beilinsonflach-classes-for-a-hida-family-and-the-cm-family"></a>` before the heading would keep outside links valid; the doubled blank lines after the headings of §§2.15, 2.16 and 2.20 can go at the same time.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.15 API bullet: family classes satisfy the raw Q_ℓ relation, not P_ℓ | KLZ17 Thm 8.1.3(a), Remark 8.1.4 (KLZ17 lines 2408–2440); coefficients of X⁻¹ and X⁰ | Q_ℓ: −X⁻¹, a_ℓ(f)a_ℓ(g). Remark's form: X⁻¹((ℓ−1)−ℓ) = −X⁻¹; −ℓ·(−a_ℓ(f)a_ℓ(g)/ℓ) = a_ℓ(f)a_ℓ(g). Mod ℓ−1: −X⁻¹P_ℓ | agrees; the bullet on `main` (P_ℓ for the family) was the inexact one | none |
| §2.15 API bullet: fixed-pair modification gives an Euler system with the same conductor-one class and local condition | KLZ17 Thm 11.4.1 (lines 3419–3433) | c_1 = cBF_1; norm factor P_ℓ(ℓ⁻¹σ_ℓ⁻¹) for ℓ ∤ pm, 1 for ℓ ∣ pm; loc_p(c_m) in the T^(∅) subgroup; stated for fixed f, g only | agrees | none |
| §2.15 opening: classes, moments, norms, reciprocity supplied by BeilinsonFlach §§1.1–1.2, 3.1–3.3, 5.1 | each section opened at this head | §1.1 Eisenstein symbols; §1.2 diagonal pushforward; §3.1 Iwasawa classes; §3.2 cBF_m, moments, Q_ℓ, Thm 11.4.1 modification; §3.3 smoothing; §5.1 Thm 10.2.2 | each cited section makes the cited statement | none |
| §2.16 opening and proof: both laws consumed from BeilinsonFlach §§4.1, 5.1, with the 2023 correction | BeilinsonFlach §5.1 (p ≥ 5), §4.1; KLZ17 §13 (lines 3977–4004) | §5.1: law on corrected fractional module and exchanged-factor law; §13: I_a is the image of modular forms, fractional, unit at arithmetic points | agrees; p = 3 fixed-form laws remain targets of §§2.15–2.16, consistent with the supplier's p ≥ 5 | C01 |
| §2.20 opening: Coleman classes from BeilinsonFlach §§7.1–7.2, repeated root kept here | α ≠ β noble point; α = β (even k ≥ 4) | §7.1: p > 2, noble, distinct roots, "no repeated-root … case"; §7.2 range k ≥ 0, k′ ≥ −1, (k+k′+1)/2 ≤ j ≤ k. At α = β the supplier gives nothing; §2.20 keeps that target | agrees | C02 |
| `gap:hida-rankin-selberg-cm` as reworded | 11a1, p = 3, K = ℚ(√−2) (§2.15 instance); §6.5 at p > 2; p ≥ 5 | BeilinsonFlach §4.2 domain: p ≥ 5 (its §4.1; KLZ17 line 2142). At p = 3: supplier object absent, gap supplies "comparison only": no constructor. At p ≥ 5: defined | fails at p = 3 | R01 |
| Same gap, direction of supply | PadicFamilies → BeilinsonFlach §§4.1–4.2 needs; gap → PadicFamilies | BeilinsonFlach needs PadicFamilies §§4.0–4.2, 4.6, 4.9; gap asks PadicFamilies for a statement about BeilinsonFlach §4.2 | mutual citation | R02 |
| §6.5 (sampled, untouched, affected through its needs) | p = 3, g of level N, K with (Heeg) | uses "Hida's Rankin–Selberg factor of CGS23 Theorem 1.4.1 (gap:hida-rankin-selberg-cm)" for p > 2 | depends on the gap at p = 3 | R01 |
| §2.15 needs: PadicFamilies §§4.0.1, 4.1 "including the replacement control" | PadicFamilies §4.1 on `main` | §4.1 is stated for p ≥ 3 and uses its §0.17 (cuspidal ordinary control at every odd prime) and §1.2 | supported | none |

- Source locators checked against the text: 5, all in KLZ17 (Theorem 8.1.3, Remark 8.1.4, Theorem 11.4.1, the standing p ≥ 5 of §7.2, §13).
- Seeded sample: of the fifteen sampled sections none lies in a changed passage; one (§6.5) is affected through the reworded gap and was read in full; the other fourteen are untouched and unaffected.
- Cross-roadmap citations resolved: BeilinsonFlach §§1.1–1.2, 2.2, 3.1–3.3, 4.1, 4.2, 5.1, 7.1–7.2 and Layers 1–7 at this head; PadicFamilies §§4.0.1, 4.1 on `main`.
- Library declarations opened: none (the change adds no Lean; `Suggested.lean` is unchanged and declares nothing).
- Layers of the README at the merge base against the head: nine layers, none removed, renumbered or changed in subject; §2.15 keeps its number and its statement under a new title.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/AutomorphicCongruences/Suggested.lean`: no error and no warning. No change outside the three folders of the pull request.
- Dependency check output: `depcheck: 51 roadmaps, 279 edges, 0 problem(s)`; no UPWARD or CYCLE line. It does not see the edge of R02, which is a contract placed on PadicFamilies and not a citation of a later roadmap by this one.
- The pull request's title and description: no sentence contradicted by the head; the supplier added and the unchanged Lean file are stated. The downstream-use check belongs to a full review and was not run.

Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, RankOneConverse, KatoEulerSystems; nothing shared (on `main` only ModularIwasawaMainConjectures mentions Beilinson–Flach reciprocity, as a consumer through this roadmap; the general classes have the single owner BeilinsonFlach, the CM specialization the single owner §§2.15–2.16 here). The other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only; 5 passages compared with 1 source (KLZ17), none shared; largest share of the locators in the changed passages KLZ17; arrangement not compared, since the change adds, removes and reorders no layer. LZ16 and KLZ15 could not be read.

Research link: §§2.15–2.16 and 2.20 specialize the Beilinson–Flach classes and explicit reciprocity law of Kings–Loeffler–Zerbes (2017) to CM families, as used by Castella–Wan (2020), Fouquet–Wan (2021) and Burungale–Castella–Skinner (2024) for Iwasawa main conjectures for GL₂; rests on the README's sources and KLZ17 as read.

## Not verifiable

- The ranges attributed to "the LZ addendum" (§2.20): the Coleman-families paper is not among the texts held for this roadmap; the ranges were checked only against BeilinsonFlach §7.2, not against the paper.
- KLZ15 Theorem 6.5.9, which the cited BeilinsonFlach §2.2 rests on: text not held for this roadmap; this roadmap cites it only through BeilinsonFlach.

## Source issues

- **Error** in KLZ17 at Definition 7.5.1 and the sentence after it (p. 70 of the published version): the source says a branch is cuspidal when full and parabolic cohomology agree over the branch, and that this holds when arithmetic points are cuspidal; it should be that cuspidal arithmetic points give the isomorphism only over the fraction field of the branch; affects a stated result; corrected in print at §13 of arXiv v6.

## For the human reviewers

- Supplier not on `main`: this revision of a roadmap on `main` names BeilinsonFlach as supplier, a roadmap added by the same pull request and absent from the merge order. The dependency check reports no problem; whether same-pull-request supply is acceptable is yours.
- Gap record: the slug `hida-rankin-selberg-cm`, whose contract this change rewrites, is stated in the README (as on `main`) but is not among the gaps recorded in the board's plan for this roadmap, and PadicFamilies on `main` does not mention it.
- Not tested: LZ16 and KLZ15, cited through BeilinsonFlach, were not read; the wording of the changed passages was compared with KLZ17 only.
