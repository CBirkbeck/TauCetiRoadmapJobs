# Review of MetaplecticAutomorphicForms (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 25 lines changed since `5d4d636`. The one earlier finding is repaired: the Dependencies paragraphs of Layers 0, 2 and 3 again name AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 for local Fourier analysis over every local field and keep AnalyticNumberTheoryPartII §5.3g only where a section uses it. One small correction (three Dependencies paragraphs and the supplier table still omit ids their sections cite) and one format note remain, neither blocking; nothing is left for a human to decide.

## C01 — The Dependencies paragraphs of Layers 3, 4 and 8, and the supplier table, still omit sections that their own targets cite

A reader who takes a layer's Dependencies paragraph as its list of supplier edges misses these. Comparing each paragraph with the *Needs:* lines of its layer at this head:

- Layer 3 (line 1202) omits AutomorphicLFunctionsAndLocalFactors §AL.1.2.5, which 3.45 cites (line 1125); the row of that roadmap in the supplier table (line 3574) omits it too ("§§AL.1.2.1, AL.1.2.3, AL.1.3.1–AL.1.3.5").
- Layer 4 (line 1344) omits §AL.0.3.1, which 4.5 cites (line 1280).
- Layer 8 (line 3517) omits §AL.3.5.3 (8.79a, line 3425) and §§AL.1.2.3, AL.1.3.4 and AL.1.3.5 (8.87, line 3503).

Layers 0, 2, 6 and 7 now agree with their sections exactly. Adding the six ids to the three paragraphs, and §AL.1.2.5 to the table row, finishes it.

## N01 — Two citations carry the plural sign before a single id

The closing sentence of the Layer 3 Dependencies (line 1202) reads "AutomorphicLFunctionsAndLocalFactors §§AL.1.3, AnalyticNumberTheoryPartII §5.3g and …", and the Scope paragraph (line 3527) "AutomorphicLFunctionsAndLocalFactors §§AL.0, with …". Each names one unit, so `§AL.1.3` and `Layer AL.0` (or `§AL.0`) would read correctly; no edge is lost as written.

## Previous findings

- R01 — repaired: Layer 0 "AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 (self-dual Haar measures, local Schwartz–Bruhat spaces and local Fourier inversion)"; Layer 2 adds "AnalyticNumberTheoryPartII §5.3g (real Fourier inversion in 2.8a)"; Layer 3 cites §AL.0.3.1, §5.3g only for 3.46–3.47.
- C01 (previous) — partly repaired: Layers 2, 6 and 7 and the *Needs:* line of 6.10a now match their sections; Layers 3, 4 and 8 still omit ids (C01 above).
- C02 (previous) — repaired: the table row now lists "§§AL.3.2.3, AL.3.3.6, AL.3.5.3, AL.3.6.1 and AL.3.6.2", and a row for AnalyticNumberTheoryPartI §§2.1a and 2.3a is added; §AL.1.6.1 and §AL.2.4.1 are no longer cited anywhere.
- C03 (previous) — repaired: the description's merge-order paragraph says "Land this PR before #3027 and #4629, which also edit the automorphic citations".
- N01 (previous) — repaired: 8.28a, 8.29, 8.76 and 8.87 now write `§§` before the lists.

The supplier citations of the changed passages, resolved at this head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 0 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | yes | every local field; lattice duality, self-dual measure and inversion in positive characteristic; cited by 0.14, 0.15, 0.17 |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | yes | cited by 2.1, 2.5, 2.6a, 2.8 |
| Layer 2 Dependencies | AnalyticNumberTheoryPartII §5.3g | yes | yes | real place, used by 2.8a only |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | yes | cited by 3.3a, 3.3b, 3.44 |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.4, AL.1.3.5; §AL.1.3 | yes | yes | ε- and γ-factors, Gauss sum, explicit ε; §AL.1.2.5 of 3.45 omitted (C01); sign (N01) |
| Layer 3 Dependencies | AnalyticNumberTheoryPartII §5.3g; AutomorphicSpectralTheory §2.26 | yes | yes | number-field places, for 3.46–3.47 |
| 6.10a | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.3.2, AL.2.1.4 | yes | yes | unramified Tate factor; rank-one functional equation; standard local factor (table below) |
| 6.10a | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.4.2, AL.2.1.5 | yes | yes | untouched ids on the changed line |
| 6.10a | AnalyticNumberTheoryPartI §2.3a | yes | yes | Hecke completion `Λ_H(ω,s)` and its functional equation |
| 6.10a | SmoothRepresentationsOfLocalGroups §SR.2.2; AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | untouched citations on the changed line |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1, AL.1.2.1, AL.1.3.1, AL.1.3.2, AL.1.4.2, AL.2.1.4, AL.2.1.5; AnalyticNumberTheoryPartI §2.3a | yes | yes | equals the ids of 6.3 and 6.10a |
| Layer 7 Dependencies | AnalyticNumberTheoryPartI §§2.1a, 2.3a; AutomorphicLFunctionsAndLocalFactors §AL.1.4.2 | yes | yes | equals the ids of 7.5 and 7.48 |
| 8.28a, 8.29, 8.76 | AutomorphicLFunctionsAndLocalFactors §§AL.2.2.4, AL.2.2.5 | yes | yes | Casselman's newvector theorem; normalized Whittaker newvector |
| 8.28a | ModularForms Layer 4; ModularForms Layer 6 | yes | yes | untouched citations on the changed line: normalized newforms with their conductor (§4.1); normalized Atkin–Lehner operators, the Fricke operator at `Q=N` (§6.1) |
| 8.29 | AutomorphicFormsOnReductiveGroups §§7.2–7.3 | yes | yes | untouched citation on the changed line: `GL₂` adelization with its level and central characters; Hecke normalization `R_pφ_f=p^(1−k/2)φ_{T_pf}` |
| 8.29 | ModularForms Layer 4; ModularForms Layer 6 | yes | yes | untouched citations on the changed line: the newform `f` of conductor `M` and its Fricke transform, as for 8.28a |
| 8.76 | AutomorphicSpectralTheory §§1.12–1.13 | yes | yes | untouched citation on the changed line: induced spherical sections with a fixed inducing character; transport between induction normalizations |
| 8.76 | ModularForms Layer 4; ModularForms Layer 6 | yes | yes | untouched citations on the changed line: newform and Fricke transform of the BFH datum, as for 8.28a |
| 8.87 | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.3, AL.1.3.4, AL.1.3.5, AL.2.2.5, AL.3.3.7 | yes | yes | ramified Tate theory, Gauss sum, explicit ε, newvector, ramified test vector |
| Scope paragraph | AutomorphicLFunctionsAndLocalFactors Layer AL.0, §AL.0.6.1 | yes | yes | sign (N01) |
| Supplier table | AnalyticNumberTheoryPartI §§2.1a, 2.3a | yes | yes | `besselK` for complex order and `x>0`; Hecke continuation |
| Supplier table | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.6, AL.3.5.3, AL.3.6.1, AL.3.6.2 | yes | yes | local factor, unramified test, unfolding, poles, functional equation; §AL.1.2.5 omitted (C01) |

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Layer 0 Dependencies: the cited section supplies local Fourier analysis for the layer | `F=𝔽_q((t))`, q odd; `ℚ_p`; `ℝ` | §AL.0.3.1 covers all three (positive characteristic proved there); §5.3g covers only the last two, and is no longer cited for Layer 0 | holds | none (R01 repaired) |
| 6.10a, new *Needs:* id §AL.1.3.2 (rank-one functional equation) | ω trivial, ψ of conductor O, `f=1_O` | `f̂=1_O`; `Z(f,s)=(1−q^(−s))⁻¹`; `Z(f̂,1−s)=(1−q^(s−1))⁻¹`; `γ=ε·L(1−s)/L(s)` with `ε=1` gives the same ratio | supplies it | none |
| 6.10a, new *Needs:* ids §AL.1.2.1 and §AL.2.1.4 | ω unramified, `ω(ϖ)=t`, `n=1` | `z(s,ω;1_O)=Σ(tq^(−s))^n=(1−tq^(−s))⁻¹`; §AL.2.1.4 at `n=1`: `P_π(X)=1−tX`, `P_π(0)=1` | agree, either characteristic | none |
| Layer 7 Dependencies and table: AnalyticNumberTheoryPartI §2.3a for `Λ(s,χ_d)` of 7.5 | `K=ℚ`, `d=1` | `A=1`, `Γ_ℝ(s)ζ(s)=π^(−s/2)Γ(s/2)ζ(s)`, root number 1 | supplies it | none |

The rows for untouched statements stand as in the previous review, of `5d4d636`.

- Source locators checked against the text: none; the diff changes no locator and no statement, and no target of the seeded sample falls in a changed passage.
- Library declarations opened: none needed; the diff changes no Lean and no library citation.
- Cross-roadmap citations resolved at this head: 24 distinct ids of AutomorphicLFunctionsAndLocalFactors cited by the README (all headings found), AnalyticNumberTheoryPartI §§2.1a and 2.3a, AnalyticNumberTheoryPartII §§5.3g and 5.3h.
- Each layer's Dependencies paragraph compared with the supplier ids of its *Needs:* lines: Layers 0, 1, 2, 5, 6, 7 equal; Layers 3, 4, 8 differ as in C01.
- Record against the merge base: 0 headings removed or added, no layer or item removed, no id changed; `Suggested.lean` unchanged.
- Fingerprint changes: 284 units of this folder, all recorded and read as editorial; the changes are citation lines and Dependencies paragraphs, with no hypothesis or conclusion altered.
- Dependency check: `depcheck: 55 roadmaps, 199 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. Sign check of the citations: `signs: 0 problem(s)`.
- Elaboration of `TauCetiRoadmap/MetaplecticAutomorphicForms/Suggested.lean`: four `sorry` warnings, nothing else; no `set_option`. The automatic checks all passed. No change outside the pull request's own folders.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory, ThetaKernelsForUnitaryDualPairs; nothing shared is created by this change (local Fourier analysis stays with AnalyticNumberTheoryPartII §5.3g at number-field places and AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 over every local field; the K-Bessel kernel with AnalyticNumberTheoryPartI §2.1a).

Source independence: 0 passages compared with 0 sources (changed passages only: the diff changes citations of other roadmaps and adds no prose from a source); largest share BFH90, 92 of 271 locators; contents not compared, the diff adds, removes or reorders no layer.

Research link: The roadmap builds the Weil representation, metaplectic covers and theta correspondence (Weil 1964; Howe 1989; Kudla 1996) through to the genus-two Jacobi–Eisenstein analysis of Bump–Friedberg–Hoffstein (1990), which the README's downstream consumers use for nonvanishing of quadratic twists; README overview and BFH90 §7.

Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only). Headline sources: Bump–Friedberg–Hoffstein, Invent. Math. 102 (1990), verified on the GDZ record; Gross–Zagier, Invent. Math. 84 (1986), and Howe, Trans. AMS 313 (1989), verified from their first pages.

## Not verifiable

- The seeded sample (0.8, 1.2, 1.3, 3.10, 3.36, 4.7, 5.5, 5.13, 6.12, 7.24, 7.31, 7.32c, 8.17, 8.56, 8.77) was not re-read: none of these targets lies in a changed passage or depends on one.
- The trial merge with the head of #3027 was not repeated: the description now states the order.

## Source issues

- none

## For the human reviewers

- none
