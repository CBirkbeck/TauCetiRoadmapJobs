# Review of AutomorphicCongruences (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `a0d9a08`. The change rewrites eight sentences (§§1.11, 3.1, 3.4, 3.10, 7.9, 8.1, Downstream consumers, Scope and ownership) that pointed at a gap of ModularIwasawaMainConjectures which this pull request removes there; each now names the sections of that roadmap that consume the endpoint. Every named section was opened at this head and consumes what the sentence says, the two section lists equal the set of sections that roadmap cites, and the statements the rewritten sentences rest on (§§1.11, 3.1, 3.10, 4.5, 7.9, 7.10) agree with Skinner–Urban, Fouquet–Wan and Burungale–Castella–Skinner at their locators. No finding, no small correction and no format note; the previous review of this folder left nothing to repair, and nothing is left for a human to decide.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.11 statement (SU Cor. 3.6.3, p. 42; K as in proof of Thm 3.6.4, p. 43) | 14a1, p = 13, q = 2, K = ℚ(√−3) | −3 ≡ 5 mod 8 (2 inert); −3 ≡ 4 = 2² mod 7 (split); −3 ≡ 10 = 6² mod 13 (split); N⁻ = 2, one prime; 13 ∤ ord₂Δ = 6; a₁₃ = −4 unit | source's four hypotheses met; "any finite Σ" on both sides | none |
| §1.11 new citation "in its §1.3" | ModularIwasawaMainConjectures §1.3 at this head | §1.3: reverse divisibility "owned by AutomorphicCongruences §1.11"; its needs line lists §1.11 | resolves | none |
| §3.1 new sentence: residual hypotheses in its §1.1; §2.2 hypotheses = T5.1 (FW Thm 5.1, p. 68) | 11a1 at p = 7, 19, 3; 14a1 at p = 5 | p = 7: reducible at p, µ = 1, ā₇² = 4 ≠ 1: T5.1 yes, its §2.2 yes, T1.7 no. p = 19: a₁₉ = 0, irreducible at p, µ = 1: all three no. p = 3: ā₃ = −1: all no. 14a1, p = 5: all yes | T5.1, its §2.2 and FW Thm 5.1 agree on all four | none |
| §3.4 new citation "in its §§4.1 and 4.2" | needs lines of its §4.1, §4.2 | §4.1: "AutomorphicCongruences §§3.4, 3.7–3.9 and 4.3"; §4.2: "§§3.4, 3.8–3.9 and 4.6" | resolves | none |
| §3.10 statement and new citation "from §4.5 … its §§0.7 and 2.2" (FW Conjs 3.24–3.27, p. 34; 3.30, p. 36) | line A·e, t(e) = 1, ϖ, γ−1; its §0.7, §2.2 | images A, ϖA, (γ−1)A: only the first is the unit ideal; source: 3.24 over O_Iw, 3.25 over S_Iw, 3.26 over 𝕋, 3.27 over R(𝔞), 3.30 over Λ; its §0.7 defines KMC^η, §2.2 needs §4.5 | matches source; citation resolves | none |
| §4.5 statement (affected: cited by §§3.1, 3.10, 8.1; FW Thm 5.1, p. 68; remark p. 69; Cor. 5.3, p. 69) | scalar semisimplification at p = 3, 5, weight 2 | det = ω^(k−1) = ω; scalar gives ω^(2a); 2a ≡ 1 mod 2 and mod 4: no solution; source: p ≥ 3, Γ₀(Np^r), k ≥ 2, three residual clauses, ℓ ∥ N | matches source | none |
| §7.9 new citation "in its §3.4" | its §3.4 | "The proof owner is AutomorphicCongruences §7.9"; needs §7.9 | resolves | none |
| §§7.9–7.10 and §8.1(a) (BCS-v2 Thm 1.1.2, p. 2; (5.4), p. 10; Kato Thm 12.5(4), Thm 17.4(3)) | E: y² = x³ − 4x + 7, p = 5; σ = [[1,p],[0,1]] | 4·(−64) + 27·49 = 1067 = 11·97; #E(𝔽₃) = 7, a₃ = −3; #E(𝔽₅) = 4, a₅ = 2; disc(X² + 3X + 3) = −3 ≡ 2, nonsquare mod 5; coker(σ−1) = ℤ_p ⊕ ℤ/p | (a) rational, (b) integral under (im), as in source; §7.10 has no correction-unit hypothesis | none |
| §8.1 new citation "(§§4.5, 7.9 and 7.10)" | its uses of each | §4.5 ← its §§2.1–2.3, 4.3, 5.4, 5.10; §7.9 ← §3.4; §7.10 ← §3.5 | resolves | none |
| Downstream consumers and Scope list "§§1.11, 2.21, 3.4, 3.7–3.9, 4.3, 4.5–4.6, 7.9 and 7.10" | every citation of this roadmap in ModularIwasawaMainConjectures at this head (47 occurrences) | cited set: 1.11, 2.21, 3.4, 3.7, 3.8, 3.9, 4.3, 4.5, 4.6, 7.9, 7.10; README list: the same eleven | equal | none |

- Source locators checked against the text: 11 (SU Cor. 3.6.3 p. 42, Thm 3.6.4 and its proof p. 43; FW Thm 1.7 p. 7, Assumption 2.1 p. 17, Conjs 3.24–3.27 p. 34, Conj. 3.30 p. 36, Thm 5.1 p. 68, remark and Cor. 5.3 p. 69; BCS-v2 Thm 1.1.2 p. 2, (5.4) p. 10; Kato Thm 12.5(4), Thm 17.4(3)). FW line 4016, SU line 1592, BCS line 59.
- Seeded sample: §§3.1 and 3.10 lie in changed passages and §§4.5 and 7.10 are cited by them; all four were checked as above. The other eleven sampled sections are neither touched nor affected.
- Cross-roadmap citations resolved at this head: ModularIwasawaMainConjectures §§0.7, 1.1, 1.3, 2.2, 3.4, 3.5, 4.1, 4.2 and its contract "From the proposed AutomorphicCongruences"; the removed gap is named 8 times in this README at the merge base and 0 times at the head, and 0 times in that roadmap at the head.
- Record: no heading, layer id or item removed, renumbered or retitled (9 layers at the merge base and at the head). `Suggested.lean` is unchanged, declares nothing, and its docstring names each headline with the carrier it lacks; there is no declaration for a one-tactic probe or a `#check`.
- Automatic checks: all passed at this head. Elaboration of `TauCetiRoadmap/AutomorphicCongruences/Suggested.lean`: exit 0, no error, no warning.
- Dependency check output: `depcheck: 47 roadmaps, 205 edges, 0 problem(s)`; no UPWARD or CYCLE line. ModularIwasawaMainConjectures is named as a consumer only and is on `main`.
- Other open pull requests changing this README (one adds BeilinsonFlach, one divides large layers): both still carry the eight old sentences; a three-way merge of each with this head against the merge base is clean in this file, and `main` has not changed the folder since the merge base. No order needs stating for this folder.
- Pull request text against this head: "eight of its lines named the gap … and now say which sections it consumes" (8 and 0, as above); "1 of sections that `main` already had (AutomorphicCongruences §§7.9–7.10)"; "README files only (31)" (31 files in the diffstat, one of them this README); "Every cited roadmap is on `main`". None is contradicted, and the change to this folder removes or renumbers nothing that the text would have to state.

Downstream use (kept for the consumer whose gap the change closes): ModularIwasawaMainConjectures §2.2, pointwise main conjecture, 6 clauses: p ≥ 3 and f ∈ S_k(Γ₀(Np^r)) → §4.5; absolute irreducibility, local exclusion, Steinberg witness with the µ rule → §3.1 (T5.1); ℓ ∥ N → §4.5; fundamental line → §3.4; zeta morphism → §§3.7–3.9 with gap:fw-zeta-local-descent (declared); trivialization = unit ideal → §3.10.

Overlap check: read ModularIwasawaMainConjectures (this head), ModularIwasawaMainConjecturesPartII and KatoEulerSystems (main), BeilinsonFlach (its open head, through this README as that pull request changes it). The Fouquet–Wan residual predicates (§3.1 here, §1.1 there) and Kato's main conjecture as a proposition (§3.10 here, §0.7 there) are stated in both, each in its own normalisation, with this roadmap owning the proofs (§§4.3, 4.5); both overlaps are on `main`, unchanged by this pull request, and the rewritten sentences describe them correctly. ModularIwasawaMainConjectures also declares two gaps on §§2.21 and 4.5 of this roadmap (Tate-twisted components, central-critical equality), on `main` and untouched here. Nothing else shared.

Source independence: changed passages only; 8 changed passages read, and the 6 statements they rest on set beside 3 sources (SU, FW, BCS-v2); the longest shared run is 7 words, a hypothesis that can be written one way only ("χ_1 of p-power order and conductor"); the rewritten sentences cite roadmap sections only. Largest share: FW, 44 of 215 linked locators. Arrangement not compared: the change adds, removes and reorders no layer.

Research link: the roadmap plans the reverse divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021), Fouquet–Wan (2021), Wan (2015) and Burungale–Castella–Skinner (2024); with Kato's bounds (2004) they give the GL₂ Iwasawa main conjectures that ModularIwasawaMainConjectures assembles. Rests on the README summary and on SU, FW and BCS as read.

## Not verifiable

- The page "p. 12" that §§7.9–7.10 (untouched) give for the proof of BCS Theorem 1.1.2 in the published pagination: the text available to this review is arXiv v2, where the same theorem, proof and (5.4) are on pp. 2 and 10; the numbering agrees.

## Source issues

- **Error** in FW at the remark after Assumption 2.1, p. 17: the source says an endomorphism of ρ̄ restricted to G_(ℚ_p) is scalar unless the semisimplification is χ̄ ⊕ χ̄, so Assumption 2.1 gives scalar endomorphisms; it should exclude also split sums of distinct characters (algebra 𝔽 × 𝔽) and irreducible but not absolutely irreducible ρ̄_p (a quadratic extension of 𝔽); affects a stated result.

## For the human reviewers

- none
