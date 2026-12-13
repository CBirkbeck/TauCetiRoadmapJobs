# Review of LocalLanglandsCorrespondenceForG2 (pull request #4856 at a3c0f35)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 40 lines changed since `0383a67`: needs changes, for one finding. The 40 lines are citation rewrites that came in with `main` and all resolve, but MetaplecticAutomorphicForms §3.45b, which §§2.3 and 8.1 use for the vanishing of the lift of the Steinberg representation to split PGO₆, is now stated under a hypothesis on the parametrization of Sp₆(F), and no section of any roadmap states the part of that hypothesis on doubling γ-factors. There are also two small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — §§2.3 and 8.1 use the Steinberg vanishing of MetaplecticAutomorphicForms §3.45b as an unconditional fact, but §3.45b is now a statement under a hypothesis that the README does not discharge

The cuspidality of the similitude lift in the second statement of §2.3 (line 408: "The local lift of St to split PGO₆(k_u) is zero (MetaplecticAutomorphicForms §3.45b)") and in §8.1 (line 953) rests on this vanishing, and through §§2.3 and 8.1 so do the spin transfer and the heart parameters of Layers 5 and 8. An implementer who reaches §3.45b finds a conditional statement and nothing in this README that meets its condition.

At the head the previous review read, §3.45b was the bare vanishing with the locator GS, proof of Lemma 12.5, p. 37. At this head its second paragraph says that the statement assumes a local Langlands parametrization of the tempered representations of Sp₆(F) with two properties, and ends "It is a hypothesis of this target": (i) the doubling γ-factor of a representation is the γ-factor of its parameter (Atobe–Gan, Desideratum B.1(7)), and (ii) the Steinberg representation of Sp₆(F) has parameter S₇. Property (ii) is in this README: the Steinberg Check of §2.0 (line 351) derives the parameter Sym⁶ for Arthur's parametrization from the classical-discrete-packets and classical-packets-cuspidal-support contracts. Property (i) is nowhere: EndoscopicTransferAndUnitaryTraceComparison §11.0g, the parametrization §2.0 uses, states the packets, the pairings, the character relations and the intertwining relation, and no doubling γ-factor; a search of every roadmap on `main` and at the open heads for the desideratum finds only §3.45b itself. The *Needs:* line of the second statement of §2.3 names neither §2.0 nor §11.0g.

The smallest change: in the routes of §2.3 (second statement) and §8.1, say that §3.45b is applied with Arthur's parametrization of the tempered representations of Sp₆(F) (EndoscopicTransferAndUnitaryTraceComparison §11.0g, as used in §2.0), that property (ii) is the Steinberg Check of §2.0, and cite a section that states property (i) for that parametrization; add §2.0 and §11.0g to the *Needs:* line of the second statement of §2.3. Property (i) for Arthur's parametrization of Sp₂ₙ is a statement about the local classification of classical groups, so it belongs beside §11.0g or beside the classical packet statements of ModularityAndLanglandsExtensions Layer 3: add it there as a new unit at the end of the layer, or state it in this roadmap in a section of its own, and cite it.

## C01 — Fifteen lines still cite ModularityAndLanglandsExtensions §3.15, a number that roadmap says is not used, beside the rewritten lines that cite EndoscopicTransferAndUnitaryTraceComparison §11.0g

The rewrite that came in with `main` moved the citation of Arthur's local classification to EndoscopicTransferAndUnitaryTraceComparison §11.0g in the *Needs:* lines and routes of eighteen sections, and left the old one elsewhere, so the README now gives two addresses for one statement. ModularityAndLanglandsExtensions says in its Scope (line 2839) that "The section numbers 3.12 and 3.15 are not used" and that Arthur's local classification is §11.0g of the other roadmap. The old citation remains in the Conventions (line 32), in the statement of §2.0 (line 341, as "§3.15(c)"), in the Dependencies of Layers 2, 3, 5, 6, 8 and 9 (lines 444, 653, 797, 890, 978, 1035), in Scope and ownership (lines 1186, 1192) and in the supplier contracts (lines 1234, 1238, 1240, 1241, 1244). §11.0g has no lettered clauses, so "§3.15(c)" in lines 341, 1241 and 1244 points at nothing; what is meant is the tempered packets of bounded parameters. The supplier contracts for EndoscopicTransferAndUnitaryTraceComparison (line 1251) do not list §11.0g, although 22 citations now use it. The same lines stand on `main`; this pull request does not change them.

Would replace "ModularityAndLanglandsExtensions §3.15" by "EndoscopicTransferAndUnitaryTraceComparison §11.0g" in those lines ("the tempered packets of §11.0g" for "(c)"), and move the description of the section from the ModularityAndLanglandsExtensions contract (line 1238) to the EndoscopicTransferAndUnitaryTraceComparison contract.

## C02 — The README still declares 24 supplier contracts that no supplier states

All 24 are on `main`; this pull request closes five others and adds none. They are, by supplier: ExceptionalThetaCorrespondencesForG2 (spin-pole-global-converse, split-steinberg-theta-cuspidality, cubic-jordan-global-theta, cubic-period-global-theta, real-exceptional-theta-parameters); ModularityAndLanglandsExtensions (so8-spinor-norm-twist, classical-discrete-packets, classical-packets-parabolic-induction, classical-packets-cuspidal-support, symplectic-packets-central-character, symplectic-steinberg-generic-parameter, pgsp6-lower-tower-xu-packets); MetaplecticAutomorphicForms (pgsp6-lower-tower-parameters, pgsp6-pgso8-induction-principle, pgsp6-pgso8-complex-theta, pgsp6-pgso8-archimedean-generic-theta, pgsp6-pgso8-global-generic-theta, pgsp6-similitude-rallis); and one each on EndoscopicTransferAndUnitaryTraceComparison (cubic-global-jacquet-langlands), AutomorphicLFunctionsAndLocalFactorsPartII (pgsp6-shahidi-spin-factor), SmoothRepresentationsOfLocalGroupsPartII (relative-generic-isolation), AutomorphicFormsOnReductiveGroups (poincare-weak-containment), AutomorphicSpectralTheory (automorphic-plancherel-density) and AutomorphicGaloisRepresentationsPartII (kret-shin-gspin-galois).

The repair for each is the one this pull request made for the five it closed: state it in the supplier as a new section at the end of the named layer and cite that section, or state it in this roadmap when it is special to it. Four of the seven contracts on ModularityAndLanglandsExtensions name "§3.15" as their place; with C01 their place is beside EndoscopicTransferAndUnitaryTraceComparison §11.0g or in Layer 3 of ModularityAndLanglandsExtensions.

## N01 — Eight lines keep the labels `SRU.x.y` for sections of SmoothRepresentationsOfLocalGroupsPartII whose headings now read 1.9, 1.10, 3.10, 4.7

Lines 269, 295, 296, 302, 307, 1171, 1196 and 1279 write `SRU.1.10`, `SRU.3.10`, `SRU.4.7`, `SRU.1.1`, `SRU.1.7–SRU.1.10`, while the *Needs:* lines of the same sections now write "SmoothRepresentationsOfLocalGroupsPartII §1.10", "§4.7". Both forms reach the same sections; one form throughout would spare a reader the comparison.

## Previous findings

- none: the previous review, of `0383a67`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Other side | Result |
| --- | --- | --- | --- | --- |
| §2.3 second statement and §8.1 → MetaplecticAutomorphicForms §3.45b (R01) | St of Sp₆ against split O₆; parameter S₇ = Sym⁶ | Atobe–Gan index l = 6 − 6 + 1 = 1 > 0; a nonzero lift needs a character in the parameter; Sym⁶ is irreducible of dimension 7, none | §3.45b concludes only under properties (i) and (ii); (ii) from the Check of §2.0, (i) stated nowhere | unsupported: R01 |
| §§1.6, 2.4 → SmoothRepresentationsOfLocalGroupsPartII §4.7 (Steinberg isolated, split rank ≥ 2) | G₂, PGSp₆, PGL₂ | ranks 2, 3, 1; §4.7 holds for 2 and 3, is stated false for rank 1 | Check of §1.6 (line 307): PGL₂ excluded, complementary series approach St | holds |
| §§2.4, 8.1 → §§5.4, 5.5 (irreducible unramified principal series, generic iff irreducible) | PGSp₆, adjoint, so clause (2) of §5.4 with no regularity; values on Satake parameter s̃ | 9 positive coroots of the dual B₃: 3 give λ_i^(±1), 6 give λ_i^(±1)λ_j^(±1); all of modulus strictly between q⁻¹ and q, none equal to q^(±1) | §5.4(2): irreducible iff no coroot value is q^(±1); §5.5: L(s) generic iff X(s) irreducible | holds |
| §§1.3–1.6, 3.11 → §§1.1, 1.7, 1.10 (weak containment, Fell topology, isolated summand) | St ⊕ ⨁ 1 (Check of §1.3, line 269); a compact factor | multiplicity of St among the trivial summands 0, in the sum 1: §1.10 returns the summand St, no convergent subsequence needed; dual of a compact group discrete | §1.10: σ isolated in Ĝ, or in a subset R containing the summands, and weakly contained in a Hilbert sum is a summand | holds |
| §1.5 → §3.10 (discrete series isolated in the tempered dual), §3.8 (generic representations are standard modules) | G₂ split simple, a_G* = 0 | §3.10 is isolation among tempered representations only; the Check of §1.5 (line 295) says the relative family may be nontempered, so §3.8 is needed for the exponents | §3.8: generic irreducible ≅ irreducible standard module, exponent with every s_α > 0 | consistent |
| §§2.0, 2.2, 2.3, 3.1, 3.9, 3.11, 3.15, 5.1–5.3, 6.1, 8.1, 8.2, 9.1 → EndoscopicTransferAndUnitaryTraceComparison §11.0g (tempered packets of bounded parameters) | Sp₂ = SL₂ with component group C₂; split SO₈; F = ℝ | SL₂: packet of 2, pairing bijective at a p-adic place, only injective at a real place; SO₈: packets are outer-automorphism orbits | §2.0 takes SO₈ parameters up to O₈(ℂ)-conjugacy; §11.0g covers every characteristic-zero local field, split Sp and quasi-split SO | holds |
| `griess_conjugacy`, `spin7_not_acceptable`, `spin7_not_acceptable_weilGroup` (Lean, unchanged) | elaborated at this head | three `declaration uses sorry` warnings at lines 124, 143, 158; no error | README §§0.0, 0.7, 0.8 unchanged | holds |

The rows of the previous review for untouched statements (§1.6 at the real places, §5.2, §6.4, §§2.5, 10.3, 10.4, 10.7, §3.13 and the three headlines) stand as in the previous review, of `0383a67`; the supplier sections they cite were opened again: AutomorphicFormsOnReductiveGroups §2.18 gained a clause on the real form, §2.21 is now stated for every real reductive group in the supplied class with compact Cartan subgroup containing the centre and keeps the genericity clause for split G₂(ℝ) and PGSp₆(ℝ), AutomorphicLFunctionsAndLocalFactorsPartII §10.8 changed one attribution, MetaplecticAutomorphicForms §3.45a is unchanged.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | SmoothRepresentationsOfLocalGroupsPartII §1.1 | yes | yes | definition of weak containment; read |
| 1.4 | SmoothRepresentationsOfLocalGroupsPartII §§1.10, 4.7, 4.8 | yes | yes | read |
| 1.5 | SmoothRepresentationsOfLocalGroupsPartII §§3.8, 3.10 | yes | yes | read |
| 1.6 | SmoothRepresentationsOfLocalGroupsPartII §§1.7, 1.10, 4.7 | yes | yes | read; ranks 2 and 3 |
| 1.6 | AutomorphicFormsOnReductiveGroups Layer 2 (§§2.4, 2.18, 2.21) | yes | yes | §§2.18, 2.21 read again; statements used unchanged |
| 2.0 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read; body still says ModularityAndLanglandsExtensions §3.15(c), C01 |
| 2.2 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 2.3 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 2.3 | ModularityAndLanglandsExtensions §§3.8, 3.17, 3.25, 5.1 | yes | exists | headings resolved, not re-read |
| 2.3 | AutomorphicLFunctionsAndLocalFactors AL.3 | yes | exists | not re-read |
| 2.3 | AutomorphicFormsOnReductiveGroups §2.5 | yes | exists | not re-read |
| 2.3 | MetaplecticAutomorphicForms §§3.10, 3.34, 3.41, 3.45b | yes | §3.45b: no | §3.45b is conditional at this head: R01; the others resolved |
| 2.4 | SmoothRepresentationsOfLocalGroupsPartII §§4.7, 5.5 | yes | yes | read |
| 2.5 | MetaplecticAutomorphicForms §3.45a | yes | yes | unchanged since the previous head |
| 2.5 | EndoscopicTransferAndUnitaryTraceComparison §10.30 | yes | exists | not re-read |
| 3.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 3.9 | EndoscopicTransferAndUnitaryTraceComparison §§11.0g, 10.30 | yes | yes | §11.0g read |
| 3.11 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 3.11 | SmoothRepresentationsOfLocalGroupsPartII §1.10 | yes | yes | read |
| 3.13 | AutomorphicLFunctionsAndLocalFactorsPartII §10.8 | yes | yes | statement unchanged since the previous head |
| 3.15 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 5.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 5.2 | AutomorphicFormsOnReductiveGroups §§2.18, 2.21 | yes | yes | read again |
| 5.2 | AutomorphicGaloisRepresentationsPartII AG2.2, AG2.5 | yes | exists | not re-read |
| 5.2 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 5.2 | ModularityAndLanglandsExtensions §§3.17, 3.25 | yes | exists | not re-read |
| 5.2 | Chebotarev Layer 10 | yes | exists | completed roadmap; not re-read |
| 5.3 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 6.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 6.4 | AutomorphicFormsOnReductiveGroups §§2.18, 2.21 | yes | yes | read again |
| 6.4 | ExceptionalThetaCorrespondencesForG2 Layers 8, 10 | yes | exists | not re-read |
| 6.4 | ModularityAndLanglandsExtensions §5.1 | yes | exists | not re-read |
| 8.1 | MetaplecticAutomorphicForms §§3.10, 3.41, 3.42, 3.45b | yes | §3.45b: no | R01 |
| 8.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 8.1 | ModularityAndLanglandsExtensions §§3.8, 3.17 | yes | exists | not re-read |
| 8.1 | AutomorphicLFunctionsAndLocalFactors AL.3, AL.3.3.8 | yes | exists | not re-read |
| 8.1 | SmoothRepresentationsOfLocalGroupsPartII §§5.4, 5.5 | yes | yes | read; bold-label units inside §5.3 |
| 8.2 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 9.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | read |
| 10.3 | MetaplecticAutomorphicForms §3.45a | yes | yes | unchanged since the previous head |
| 1.3 | AutomorphicFormsOnReductiveGroups Layers 0, 4 | yes | exists | layer headings resolved, not re-read; the Poincaré-series weak containment itself is a declared contract on Layer 4 (C02) |
| 1.4 | ExceptionalThetaCorrespondencesForG2 Layers 9, 10 | yes | exists | layer headings resolved, not re-read; citation unchanged by the diff |
| 1.5 | ExceptionalThetaCorrespondencesForG2 Layers 8, 10 | yes | exists | layer headings resolved, not re-read |
| 1.5 | SmoothRepresentationsOfLocalGroups SR.2 | yes | exists | SR.2.1–SR.2.3 resolved, not re-read |
| 2.0 | ExceptionalThetaCorrespondencesForG2 Layer 0 | yes | exists | layer heading resolved, not re-read |
| 2.0 | ModularityAndLanglandsExtensions §3.25; §3.15(c) in the statement | §3.25 yes; §3.15 no | §3.25: exists | §3.15 is a number that roadmap says is not used; the content is EndoscopicTransferAndUnitaryTraceComparison §11.0g: C01 |
| 2.0 | SmoothRepresentationsOfLocalGroups SR.3.3 | yes | exists | heading resolved (tempered representations and the Langlands classification), not re-read |
| 2.2 | MetaplecticAutomorphicForms §§3.34, 3.41 | yes | exists | headings resolved, not re-read |
| 2.4 | AutomorphicLFunctionsAndLocalFactors AL.1.4, AL.3 | yes | exists | headings resolved, not re-read |
| 2.4 | AutomorphicLFunctionsAndLocalFactorsPartII, the Shahidi spin-factor contract | no section | no | a declared contract on Layer 6, on `main` already: C02 |
| 2.4 | EndoscopicTransferAndUnitaryTraceComparison §10.30 | yes | exists | not re-read |
| 2.4 | MetaplecticAutomorphicForms, the complex theta contract | no section | no | a declared contract on Layer 3, on `main` already: C02 |
| 3.1 | AutomorphicLFunctionsAndLocalFactors AL.3 | yes | exists | not re-read |
| 3.1 | ExceptionalThetaCorrespondencesForG2 Layers 8, 10 | yes | exists | layer headings resolved, not re-read |
| 3.1 | ModularityAndLanglandsExtensions §§3.17, 3.25, 5.1 | yes | exists | headings resolved, not re-read |
| 3.11 | AutomorphicFormsOnReductiveGroups §2.5 | yes | exists | not re-read |
| 3.11 | AutomorphicLFunctionsAndLocalFactors AL.1.4 | yes | exists | not re-read |
| 3.11 | AutomorphicLFunctionsAndLocalFactorsPartII §10.0 | yes | exists | heading resolved, not re-read |
| 3.11 | BorelRegulators §3.1 | yes | exists | heading resolved, not re-read |
| 3.11 | ClassFieldTheory Layers 5, 10 | yes | exists | layer headings resolved, not re-read |
| 3.11 | ExceptionalThetaCorrespondencesForG2 Layers 5–8, §§5.1, 10.3, 10.4 | yes | exists | headings resolved, not re-read |
| 3.11 | ModularityAndLanglandsExtensions §§3.8, 3.17, 3.25, 5.1 | yes | exists | headings resolved, not re-read |
| 3.15 | AutomorphicGaloisRepresentationsPartII AG2.2 | yes | exists | heading resolved, not re-read |
| 3.15 | ExceptionalThetaCorrespondencesForG2 Layers 5–8, 10, §10.6 | yes | exists | headings resolved, not re-read |
| 3.15 | ModularityAndLanglandsExtensions §§2.43, 3.17, 3.25, 5.1 | yes | exists | headings resolved, not re-read |
| 5.1 | ModularityAndLanglandsExtensions, the classical-discrete-packets contract | no section | no | a declared contract, on `main` already: C02 |
| 5.3 | AutomorphicLFunctionsAndLocalFactors AL.3 | yes | exists | not re-read |
| 5.3 | ExceptionalThetaCorrespondencesForG2 Layer 8, §10.6 | yes | exists | headings resolved, not re-read |
| 5.3 | ModularityAndLanglandsExtensions §§3.17, 3.25 | yes | exists | headings resolved, not re-read |
| 6.1 | AutomorphicLFunctionsAndLocalFactorsPartII, the Shahidi spin-factor contract | no section | no | a declared contract on Layer 6, on `main` already: C02 |
| 6.1 | ExceptionalThetaCorrespondencesForG2 Layer 8 | yes | exists | layer heading resolved, not re-read |
| 6.1 | ModularityAndLanglandsExtensions §3.19 | yes | exists | heading resolved, not re-read |
| 8.2 | AutomorphicGaloisRepresentationsPartII AG2.2 | yes | exists | heading resolved, not re-read |
| 8.2 | AutomorphicLFunctionsAndLocalFactors AL.3 | yes | exists | not re-read |
| 8.2 | Chebotarev Layer 10 | yes | exists | completed roadmap; not re-read |
| 8.2 | ModularityAndLanglandsExtensions §§3.17, 3.25, 5.1 | yes | exists | headings resolved, not re-read |
| 9.1 | MetaplecticAutomorphicForms §§3.34, 3.42 | yes | exists | headings resolved, not re-read |
| 10.3 | EndoscopicTransferAndUnitaryTraceComparison §10.30 | yes | exists | not re-read |
| 10.4 | MetaplecticAutomorphicForms §3.45a | yes | yes | unchanged since the previous head |
| 10.4 | EndoscopicTransferAndUnitaryTraceComparison §§4.7a, 10.30, 10.31 | yes | exists | not re-read |
| 10.7 | MetaplecticAutomorphicForms §3.45a | yes | yes | unchanged since the previous head |
| 10.7 | EndoscopicTransferAndUnitaryTraceComparison §§4.7a, 10.30, 10.31 | yes | exists | not re-read |
| 10.7 | ModularityAndLanglandsExtensions §3.19 | yes | exists | not re-read |

- The change since `0383a67` in the folder is the citation rewrite of #4628, taken with `main`: against `main` the folder differs by the same 44 lines the previous review read, no heading, item or Lean declaration added or removed, 11 layers kept.
- Source locators checked against the text, for the three sampled targets that lie in changed sections (§§1.3, 2.0, 3.9): GS Propositions 10.5 and 10.7, pp. 28–29 (GS lines 1179, 1223); GS Main Theorem, pp. 3–4 (line 102); GS Theorem 12.3, p. 36 (line 1512); GS §3.4, pp. 12–13 (line 508); SV Theorem 16.3.2 and Remark 16.4.1 (SV lines 11075, 11239); ILM Proposition 4.5 and proof, printed pp. 18–20 (ILM line 923); GF §2.8, p. 7, and Lemma 2.5, p. 8 (GF lines 266, 321). 9 places. The other twelve sampled targets are in untouched text.
- Supplier sections opened at this head: SmoothRepresentationsOfLocalGroupsPartII §§1.1, 1.7, 1.10, 3.8, 3.10, 4.7, 4.8, 5.4, 5.5; EndoscopicTransferAndUnitaryTraceComparison §11.0g; MetaplecticAutomorphicForms §§3.41, 3.45a, 3.45b; AutomorphicFormsOnReductiveGroups §§2.18, 2.21; AutomorphicLFunctionsAndLocalFactorsPartII §10.8; ModularityAndLanglandsExtensions, the Scope sentence on §§3.12 and 3.15. 28 further cited headings resolved.
- Library declarations opened: none; the change alters no Lean text.
- Automatic checks: every check passes. Dependency check: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: three `declaration uses sorry` warnings, no error. The pull request changes 51 roadmap folders, all its own; nothing outside them.
- The pull request's text: the description says that #4628 is on `main`, that `main` is merged in and that each line both changed "has this pull request's text with main's citation", naming this README; the head agrees. It lists #5417 as also changing this folder; the two merge cleanly.

Overlap check: read ExceptionalThetaCorrespondencesForG2, AutomorphicLFunctionsAndLocalFactorsPartII and ModularityAndLanglandsExtensions; two objects are shared, each with one owner: the real unitarity bound and isolation for very regular discrete series (AutomorphicFormsOnReductiveGroups §§2.18, 2.21, cited here) and the generic local converse theorem for GL_n (AutomorphicLFunctionsAndLocalFactorsPartII §10.8, cited here). Arthur's local classification has one owner, EndoscopicTransferAndUnitaryTraceComparison §11.0g (C01). Nothing else is shared.

Source independence: changed passages only; the 40 changed lines replace section identifiers and add no prose, so no passage was to compare; 9 locators of 4 sources (GS, SV, ILM, GF) read at their places, none shared; largest share GS, 93 of 138 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: the roadmap plans the local Langlands correspondence for G₂ of Gan–Savin (2023) with its gamma-factor characterization (Gan–Savin 2023), built on the exceptional theta correspondences of Gan–Savin (2021), Chenevier–Gan (2023), Kret–Shin (2023) and Harris–Khare–Thorne (2019); rests on the README summary and sources GS, GF, HD, CG, KS, HKT.

## Not verifiable

- Atobe–Gan, Appendix B, Desideratum B.1(7) and Proposition 6.1: not among this roadmap's sources and not read; R01 rests on what MetaplecticAutomorphicForms §3.45b itself says of them, not on the paper.
- Griess and SpV are recorded as uncertified; only untouched text cites them.

## Source issues

- none

## For the human reviewers

- none
