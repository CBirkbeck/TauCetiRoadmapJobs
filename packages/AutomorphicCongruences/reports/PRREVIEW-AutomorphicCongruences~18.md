# Review of AutomorphicCongruences (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `a0d9a08`. The eight rewritten sentences (§§1.11, 3.1, 3.4, 3.10, 7.9, 8.1, Downstream consumers, Scope and ownership) used to send the reader to a ModularIwasawaMainConjectures gap that this pull request removes from that roadmap; they now name the sections of ModularIwasawaMainConjectures that consume each endpoint. Each named section was resolved at this head and does consume what the sentence says. The two section lists agree with that roadmap's supplier contract. The removed gap had asked for the integral BCS endpoint without correction-unit hypotheses, and §7.10, which this pull request leaves untouched, already states it under (im) alone. The SU, BCS and FW statements carried in the rewritten paragraphs, and the sampled §3.4, match their sources. No finding, small correction or format note; the previous review of this folder left nothing to carry, and nothing is left for a human to decide.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.11 statement (SU Cor. 3.6.3, p. 42; choice of K from proof of Thm 3.6.4, p. 43) | 11a1, p = 7, K = ℚ(√−3); Σ = ∅; source hypotheses | −3 ≡ 2² mod 7 (split); −3 ≡ 8 mod 11, squares 1,3,4,5,9 (inert); N⁻ = 11; χ = 1 = ω⁰; source: same four hypotheses, "any finite Σ" | matches source; Σ = ∅ admitted on both sides | none |
| §1.11 new citation "its §1.3" | ModularIwasawaMainConjectures §1.3 at this head | §1.3 states the product reverse divisibility "owned by AutomorphicCongruences §1.11"; its needs line lists §1.11 | resolves | none |
| §3.1 new sentence: residual hypotheses in its §1.1; §2.2 = T5.1 | 11a1, p = 7 (reducible at 7, μ trivial at 11); 14a1, p = 5 (irreducible at 5, μ nontrivial) | MIMC §2.2: abs. irreducible, LocExc_p, FWexp_ℓ(μ), μ ≠ 1 if irreducible, ℓ ∥ N; FW Thm 5.1 p. 68: same; T5.1: same; 11a1 admitted by both, excluded by T1.7 | agrees | none |
| §3.4 statement (sample; FW §3.3, Lemma 3.17, Defs 3.18–3.19, Prop. 3.20, pp. 31–32) | [A →d A], degrees 0,1, d = ϖ, unit, 0; rank T^(I_ℓ) jump | d = ϖ: Det ↦ ϖA, Det⁻¹ ↦ ϖ⁻¹A; d unit: A; d = 0: no trivialization; Σ-partial line: any ψ; full line: Iwasawa-suitable ψ only (Prop. 3.20) | matches source; README rightly narrower than the remark after FW Def. 3.18 | none |
| §3.4 new citation "its §§4.1 and 4.2" | MIMC §4.1, §4.2 needs lines | §4.1: "AutomorphicCongruences §§3.4, 3.7–3.9 and 4.3"; §4.2: "§§3.4, 3.8–3.9 and 4.6" | resolves | none |
| §3.10 new citation "from §4.5 … its §§0.7 and 2.2" | MIMC §0.7, §2.2 | §0.7 defines KMC^η, = FW Conj. 1.5/3.24 (p. 34); §2.2 needs "AutomorphicCongruences §4.5", concludes FW Conj. 3.24 | resolves | none |
| §7.9 new citation "its §3.4" | MIMC §3.4 | "The proof owner is AutomorphicCongruences §7.9"; needs §7.9 | resolves | none |
| §8.1 statement (a) (BCS-v2 Thm 1.1.2, p. 2) | E: y² = x³ − 4x + 7, p = 5; 11a1, p = 5; p = 3 | #E(𝔽₃) = 7, a₃ = −3; #E(𝔽₅) = 4, a₅ = 2 (ordinary); Δ = −16·1067 = −16·11·97; Frob₃ disc. −3 ≡ 2 mod 5, nonsquare, E[5] irreducible; 11a1: E[5] reducible, excluded; p = 3 excluded | matches source (a) rational, (b) under (im) | none |
| §8.1 new citation "(§§4.5, 7.9 and 7.10)" | MIMC uses of each | §4.5 ← MIMC §§2.2, 2.3, 4.3; §7.9 ← §3.4; §7.10 ← §3.5 | resolves | none |
| Downstream consumers and Scope list "§§1.11, 2.21, 3.4, 3.7–3.9, 4.3, 4.5–4.6, 7.9, 7.10" | MIMC supplier contract at this head; every MIMC needs line naming this roadmap | contract: 1.11; 2.21; 3.4, 3.7–3.9; 4.3, 4.5–4.6; 7.9–7.10. Needs lines: same set, nothing outside it | lists equal | none |
| §7.10 (untouched; affected, since the removed gap claimed it lacked the full range) | hypotheses against BCS Thm 1.1.2(b) | §7.10: p > 3, good ordinary, E[p] irreducible, (im); integral comparison via declared gap:kato-neron-saturated-comparison; no correction-unit hypothesis. BCS (b): the same | full source range; closing the gap is sound | none |

- Source locators checked against the text: 6 (SU Cor. 3.6.3 p. 42, Thm 3.6.4 and proof p. 43; BCS-v2 Thm 1.1.2 and Remark 1.1.3 p. 2, proof p. 10; FW Lemma 3.17–Prop. 3.20 pp. 31–32; FW Thms 1.6–1.7 pp. 6–7; FW Thm 5.1 p. 68; FW Conj. 3.24 p. 34).
- Seeded sample: only §3.4 lies in a changed passage; it was checked as above. None of the other fourteen sampled sections is touched or affected.
- Cross-roadmap citations resolved at this head: ModularIwasawaMainConjectures §§0.7, 1.1, 1.3, 2.2, 3.4, 3.5, 4.1, 4.2, the supplier contract "From the proposed AutomorphicCongruences", and the absence of any remaining mention of the removed gap in either README.
- Record: no heading, layer id or item removed or renumbered. The merge-base README had eight sentences naming the removed gap, and the head has none. `Suggested.lean` is unchanged: it declares nothing, and its module docstring names every headline as not statable.
- Automatic checks: all passed at this head. My own rerun of the gate, which did not pass the list of this pull request's folders, flagged the 30 sibling folders as outside the folder; this brief names all 30 as the pull request's own, and nothing else changed outside them. Elaboration of `TauCetiRoadmap/AutomorphicCongruences/Suggested.lean`: exit 0, no error and no warning.
- Dependency check output: `depcheck: 48 roadmaps, 208 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Other open pull requests changing this README: one adds the BeilinsonFlach roadmap and changes §§2.15–2.16, the Scope table and the BeilinsonFlach contract; the other divides large layers and changes the needs lines of §§1.8 and 2.6, the Layer 1 dependencies, §3.2 and one Scope table row. Neither touches the eight rewritten lines, and both merge cleanly with this head inside this folder. The second conflicts with this pull request only in HeegnerPointEulerSystems and PotentialAutomorphyInfrastructurePartII, which have their own reviews.
- Pull request text against this head: "eight of its lines named the gap … and now say which sections it consumes" (8 at the merge base, 0 at the head); "1 of sections that `main` already had (AutomorphicCongruences §§7.9–7.10)" and "Every cited roadmap is on `main`" both hold. No sentence is contradicted and no change goes unstated.

Downstream use: (the downstream-use check is for full reviews; one line is kept for the consumer whose gap this change closes) ModularIwasawaMainConjectures §3.5, integral BCS main conjecture, 7 clauses: E/ℚ → EllipticCurves Layer 2; p > 3 good ordinary → hypothesis of §7.9; E[p] irreducible → §7.9; (im) → §§7.6, 7.10; X_ord(E/ℚ_∞) → SelmerIwasawaCohomology §§2.8a, 2.9, 2.12; char_Λ → PadicMeasuresIwasawaAlgebras §4.6; Néron-normalized L_p(E/ℚ) → ModularSymbolsPadicLFunctions §§1.1, 2.5 with gap:msd-neron-periods; integral equality → §7.10 with gap:kato-neron-saturated-comparison (declared).

Overlap check: read ModularIwasawaMainConjectures (at this head), ModularIwasawaMainConjecturesPartII and KatoEulerSystems (main), BeilinsonFlach (at its open head). ModularIwasawaMainConjecturesPartII does not cite this roadmap. KatoEulerSystems names it as a consumer only. BeilinsonFlach owns the general Beilinson–Flach construction, and this roadmap keeps the CM specialization (§§2.15–2.16). Two objects are stated both here and in ModularIwasawaMainConjectures, each roadmap in its own normalisation: the Fouquet–Wan residual predicates (§3.1 here, its §1.1) and Kato's main conjecture as a proposition (§3.10 here, its §0.7). Its §2.2 transports §4.5 of this roadmap. Both overlaps already exist on `main`, this pull request does not change them, and the rewritten sentences of §§3.1 and 3.10 describe them accurately. Nothing else is shared.

Source independence: changed passages only; 8 changed passages read; 3 were set beside 3 sources (§1.11 beside SU Cor. 3.6.3, §8.1 beside BCS-v2 Thm 1.1.2 and FW Thms 1.6–1.7, sampled §3.4 beside FW §3.3). The longest shared run is 7 words, a hypothesis that can be written one way only ("χ_1 of p-power order and conductor"). The rewritten sentences themselves cite only roadmap sections. Largest share: FW, 44 of 178 linked locators. Arrangement not compared, since the change adds, removes and reorders no layer.

Research link: the roadmap plans the reverse divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021), Fouquet–Wan (2021), Wan (2015) and Burungale–Castella–Skinner (2024). With Kato's bounds (2004) they give the GL₂ Iwasawa main conjectures, which ModularIwasawaMainConjectures assembles. This rests on the README summary and on SU, FW and BCS as read.

## Not verifiable

- none

## Source issues

- **Misprint** in FW at Definition 3.18, p. 31: the source says the full fundamental line tensors the local factors X_ℓ over every ℓ ∈ Σ; it should run over ℓ ∈ Σ prime to p, the only ℓ for which X_ℓ is defined; affects nothing.
- **Gap** in FW at the remark after Definition 3.18, p. 31: the source says that, by Lemma 3.17, every ring map induces a base-change isomorphism of the full fundamental line; it should say this only for the Σ-partial line, because inertia invariants need not commute with base change, and Proposition 3.20 needs Iwasawa-suitability; affects nothing.

## For the human reviewers

- none
