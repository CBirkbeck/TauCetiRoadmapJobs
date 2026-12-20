# Review of MetaplecticAutomorphicForms (pull request #7284 at 5d4d636)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 54 changed lines since `7bd4391`. Every changed citation was resolved against the cited roadmap at this head, the sampled target 8.73 was recomputed against its source, and `Suggested.lean` (unchanged) elaborates. One finding: the Dependencies paragraphs of Layers 0, 2 and 3 now name AnalyticNumberTheoryPartII §5.3g as the supplier of local Fourier analysis, but that section covers only completions of number fields, while these layers work over every local field of characteristic different from two and their own sections cite AutomorphicLFunctionsAndLocalFactors §AL.0.3.1. There are three small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — The Dependencies of Layers 0, 2 and 3 cite AnalyticNumberTheoryPartII §5.3g for local Fourier analysis that it does not supply in positive characteristic, and drop the section the layers' own targets use

A reader who schedules Layer 0 from its Dependencies paragraph (line 300) is sent to "AnalyticNumberTheoryPartII §5.3g (self-dual Haar measures, local Schwartz–Bruhat spaces, local Fourier inversion)". That section opens "Let `F` be a number field and `v` a place": it gives nothing over `𝔽_q((t))`. Layer 0 states its targets for "a local field of characteristic different from two" (0.15, line 229; 0.17, line 267), and the three sections of the layer that use Fourier analysis, 0.14, 0.15 and 0.17 (lines 223, 231, 269), all cite AutomorphicLFunctionsAndLocalFactors §AL.0.3.1; no section of Layer 0 cites §5.3g at all. §AL.0.3.1 itself says of positive characteristic "which §5.3g does not cover" and proves lattice duality, the self-dual measure and inversion there. The same substitution was made in Layer 2 (line 549: sections 2.1, 2.5, 2.6a and 2.8 cite §AL.0.3.1, only 2.8a cites §5.3g, for the real place) and in Layer 3 (line 1202: 3.3a, 3.3b and 3.44 cite §AL.0.3.1; only 3.46 cites §5.3g). Before the change these paragraphs said `AL.0`, which contained §AL.0.3.1.

The smallest repair is to name the section the targets use, and keep §5.3g only where a section uses it: in Layer 0, "AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 (self-dual Haar measures, local Schwartz–Bruhat spaces, local Fourier inversion)"; in Layer 2, "AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 (local Fourier inversion); AnalyticNumberTheoryPartII §5.3g (the real place in 2.8a)"; in Layer 3, "AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 (local Fourier inversion, change of additive character)" beside the existing closing sentence that gives §5.3g to 3.46–3.47.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 0 Dependencies | AnalyticNumberTheoryPartII §5.3g | yes | no | number fields only; 0.14, 0.15, 0.17 use §AL.0.3.1 over any local field (R01) |
| Layer 2 Dependencies | AnalyticNumberTheoryPartII §5.3g | yes | only for 2.8a | 2.1, 2.5, 2.6a, 2.8 use §AL.0.3.1 (R01) |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.5 | yes | yes | ε-factors; no Layer 2 section cites them (C01) |
| Layer 3 Dependencies | AnalyticNumberTheoryPartII §5.3g | yes | only for 3.46 | 3.3a, 3.3b, 3.44 use §AL.0.3.1 (R01) |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.4, AL.1.3.5 | yes | yes | ε, γ, Gauss sum, explicit ε, any local field |
| 4.1a (prose), Scope paragraph | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes | *Curve additive analysis*; replaces the wrong label `AL.3` |
| 4.1a | AdelicAlgebraicGroups §§0.2–0.3 | yes | yes | untouched citation; restricted product of Haar measures and finite change of local normalizations |
| Layer 4 Dependencies | AnalyticNumberTheoryPartII §§5.3g, 5.3h; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes | qualified "number-field"; §AL.0.3.1 of 4.5 omitted (C01) |
| 5.9 | AnalyticNumberTheoryPartII §§5.3g, 5.3h | yes | yes | number field; local and adelic `S(V)` |
| 5.9 | AutomorphicFormsOnReductiveGroups §2.7 | yes | yes | untouched citation; smooth Fréchet representations of moderate growth |
| 5.14a | AnalyticNumberTheoryPartII §§5.3h, 5.3g | yes | yes | imaginary quadratic field; vector-space Poisson |
| Layer 5 Dependencies | AnalyticNumberTheoryPartII §§5.3g, 5.3h | yes | yes | matches 5.1, 5.9, 5.14a |
| 6.10a (prose) | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.3.2, AL.2.1.4 | yes | yes | not on 6.10a's own *Needs:* line (C01) |
| 6.10a | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.4.2, AL.2.1.5 | yes | yes | local ε- and γ-factors; archimedean factors; Godement–Jacquet functional equation |
| 6.10a | AnalyticNumberTheoryPartI §2.3a | yes | yes | untouched citation; Hecke continuation and functional equation |
| 6.10a | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes | yes | untouched citation; modulus character, normalised parabolic induction |
| 6.10a | AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | untouched citation; characteristic-zero local intertwiners, normalizing factors, continuation; the cover case is 6.10a's own (Gan12) |
| 6.20 | AnalyticNumberTheoryPartII §5.3h | yes | yes | Poisson on `V_𝔸` with a pairing |
| 6.20 | IntegralLattices Layer 1 | yes | partly | untouched citation; Layer 1 is the lattice with its form; the finite discriminant group the statement names is its Layer 2 |
| Layer 6 Dependencies | AnalyticNumberTheoryPartII §§5.3g, 5.3h; AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.4.2, AL.2.1.4, AL.2.4.1 | yes | yes | incomplete against the sections (C01) |
| 7.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.4.2 | yes | yes | `Γ_ℝ(s+a)`; Hecke completion at `K=ℚ` (table below) |
| 7.5 | AnalyticNumberTheoryPartI §2.3a | yes | yes | Hecke completion and functional equation, used at `K=ℚ` |
| 7.48 | AnalyticNumberTheoryPartI §2.1a | yes | yes | `besselK`, complex order, `x>0` |
| 7.48 | AutomorphicSpectralTheory §§0.26–0.27 | yes | yes | untouched citation; Whittaker `M`, `W`; `K_ν(y)=√(π/(2y))W_{0,ν}(2y)` |
| 7.48 | AutomorphicFormsOnReductiveGroups §4.5 | yes | yes | untouched citation; Maass cusp forms, Fourier expansion, Hecke normalization |
| Layer 7 Dependencies | AnalyticNumberTheoryPartII §5.3g; AnalyticNumberTheoryPartI §§2.1a, 2.3a; AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.4.2, AL.1.6.1 | yes | yes | §5.3g, AL.1.3.1, AL.1.6.1 cited by no Layer 7 section (C01) |
| 8.28a | AutomorphicLFunctionsAndLocalFactors AL.2.2.4, AL.2.2.5 | yes | yes | Casselman's theorem; normalized Whittaker newvector (N01) |
| 8.28a | ModularForms Layer 4; ModularForms Layer 6 | yes | yes | untouched citation; primitive associates and conductor; Atkin–Lehner operators for the Fricke transform |
| 8.29 | AutomorphicLFunctionsAndLocalFactors AL.2.2.4, AL.2.2.5 | yes | yes | as for 8.28a |
| 8.29 | AutomorphicFormsOnReductiveGroups §§7.2–7.3 | yes | yes | untouched citation; `GL₂` adelization; Hecke and diamond normalization |
| 8.29 | ModularForms Layer 4; ModularForms Layer 6 | yes | yes | untouched citation; as for 8.28a |
| 8.76 | AutomorphicLFunctionsAndLocalFactors AL.2.2.4, AL.2.2.5 | yes | yes | as for 8.28a |
| 8.76 | AutomorphicSpectralTheory §§1.12–1.13 | yes | yes | untouched citation; induced sections with fixed normalization; transport between conventions |
| 8.76 | ModularForms Layer 4; ModularForms Layer 6 | yes | yes | untouched citation; as for 8.28a |
| 8.73 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.6 | yes | yes | local Rankin–Selberg factor; unramified test |
| 8.73 | GL2AutomorphicRepresentationsAndTransfer R17.4.13 | yes | yes | untouched citation; adjoint lift, good eigenvalues `α/β, 1, β/α` |
| 8.73 | ModularForms Layer 2; ModularForms Layer 7 | yes | yes | untouched citation; Hecke polynomiality and local comparison; L-series convergence |
| 8.85 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.6 | yes | yes | as for 8.73 |
| 8.85 | GL2AutomorphicRepresentationsAndTransfer R17.4.13 | yes | yes | untouched citation; adjoint lift |
| 8.79a | AutomorphicLFunctionsAndLocalFactors §§AL.3.5.3, AL.3.6.1 | yes | yes | global unfolding; continuation and poles |
| 8.79a | GL2AutomorphicRepresentationsAndTransfer R17.4.13 | yes | yes | untouched citation; Gelbart–Jacquet adjoint lift and its local factors |
| 8.79a | AutomorphicSpectralTheory §§1.3, 2.17 | yes | yes | untouched citation; chamber convergence with moderate growth; Fourier expansion of `E*(z,s)` (forwarded there to AnalyticNumberTheoryPartI §2.1b) |
| 8.80 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.2 | yes | yes | continuation; global functional equation |
| 8.80 | AutomorphicSpectralTheory §§2.4–2.4a | yes | yes | untouched citation; continuation and functional equation for linear groups; 8.80 states the cover adaptation itself |
| 8.80 | GL2AutomorphicRepresentationsAndTransfer R17.4.13 | yes | yes | untouched citation; adjoint lift |
| 8.87 | AutomorphicLFunctionsAndLocalFactors AL.1.2.3, AL.1.3.4, AL.1.3.5, AL.2.2.5, AL.3.3.7 | yes | yes | ramified Tate theory, Gauss sum, explicit ε, newvector, ramified test vector |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.2.2, AL.3.2.3, AL.3.3.6, AL.3.3.7, AL.3.6.1, AL.3.6.2 | yes | yes | omits ids of 8.79a and 8.87 (C01) |

## C01 — Several changed Dependencies paragraphs no longer list what their sections cite, and 6.10a's new sentence names sections its *Needs:* line lacks

The whole-layer citations were supersets; the replacements are not, so a reader who takes a layer's Dependencies paragraph as the layer's edge list misses sections. Comparing each paragraph with the *Needs:* lines of its layer at this head:

- Layer 3 (line 1202) omits §AL.1.2.5, which 3.45 cites (line 1125).
- Layer 4 (line 1344) omits §AL.0.3.1, which 4.5 cites (line 1280).
- Layer 6 (line 1884) omits §AL.0.3.1 (6.3, line 1633), §§AL.1.2.1, AL.1.3.2 and AL.2.1.5 and AnalyticNumberTheoryPartI §2.3a (6.10a, lines 1734–1736); it lists §AL.2.4.1, which no Layer 6 section cites.
- Layer 8 (line 3517) omits §AL.3.5.3 (8.79a) and §§AL.1.2.3, AL.1.3.4, AL.1.3.5 (8.87).
- Layer 2 lists §§AL.1.3.1 and AL.1.3.5, and Layer 7 lists §5.3g, §AL.1.3.1 and §AL.1.6.1, which no section of those layers cites.

In 6.10a the new sentence says that §AL.1.2.1, §AL.1.3.2 and §AL.2.1.4 supply the denominators and comparisons, while the *Needs:* line under it lists §§AL.1.3.1, AL.1.4.2 and AL.2.1.5. Add the three to that line (or cite in the sentence the sections the line has). For the paragraphs, add the omitted ids, and either drop the ones no section uses or add them to the section that does.

## C02 — The supplier table does not list several sections the change now cites

The row for AutomorphicLFunctionsAndLocalFactors under "Exact supplier contracts" (line 3573) was rewritten to name sections, but lacks §AL.1.6.1, §AL.2.4.1, §AL.3.3.6, §AL.3.5.3, §AL.3.6.1 and §AL.3.6.2, all cited by the changed lines (Layer 7 Dependencies; Layer 6 Dependencies; 8.73, 8.79a, 8.80, 8.85), and gives "§AL.3.2.3 Rankin–Selberg factors" alone for what 8.79a and 8.80 take from the global theory. The table has no row for AnalyticNumberTheoryPartI, whose §2.1a (K-Bessel kernel) and §2.3a (Hecke continuation) the change cites in 7.5, 7.48 and the Layer 7 Dependencies (6.10a cited §2.3a already). Add the six ids to the first row and a row "AnalyticNumberTheoryPartI | §2.1a the K-Bessel kernel; §2.3a completed Hecke L-functions and their functional equation".

## C03 — The description states no order against the other open pull request that changes the same lines

Pull request #3027 also edits this README, and a trial merge of its head with this one conflicts in nine passages, among them the Dependencies paragraphs of Layers 3, 4, 5 and 6, 4.1a, 5.9, the Scope paragraph and the AnalyticNumberTheoryPartII row of the supplier table (#3027 writes `§§5.3g–5.3h` where this head writes `§§5.3g and 5.3h`, and rewrites the Layer 6 paragraph). The description names neither the other pull request nor which is rebased on which. One sentence would do: "#3027 changes the same Dependencies lines of MetaplecticAutomorphicForms; whichever merges second is rebased and takes the other's citations."

## N01 — Four *Needs:* lines list the supplier's sections without a section sign

8.28a, 8.29 and 8.76 write "AutomorphicLFunctionsAndLocalFactors AL.2.2.4 and AL.2.2.5", and 8.87 "AutomorphicLFunctionsAndLocalFactors AL.1.2.3, AL.1.3.4, AL.1.3.5, AL.2.2.5 and AL.3.3.7", where the other changed lines write `§§`. Each id is still read as the supplier's (replacing one by a nonexistent id is reported as unresolved), so no edge is lost; `§§` before the lists would match the rest.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Layer 0 Dependencies: §5.3g supplies local Fourier analysis for the layer | `F=𝔽_q((t))`, q odd (char ≠ 2, allowed by 0.15, 0.17); `F=ℚ_p`; `F=ℝ` | §5.3g: "number field and a place" covers `ℚ_p`, `ℝ`, not `𝔽_q((t))`; §AL.0.3.1 covers all three and says §5.3g does not cover char p | fails for `𝔽_q((t))` | R01 |
| 8.73, `p∤D₀`: README quotient form against BFH90 (7.33) | `χ=χ_{D₀}(p)=±1`, `x=p^(2−k/2−s)`, `σσ′=p^(k−1)` | `(1−σ²x²)/(1−χσx)=1+χσx`; product `=1+χa(p)x−χa(p)p^(5−k/2−3s)−p^(6−4s)`; BFH90 line 2420 has the same four terms | agree | none |
| 8.73, `p∣D₀`: README formula with `χ=0` against BFH90 (7.34) | `y=p^(4−k−2s)`, `a(p²)=σ²+σσ′+σ′²` | README: `1−(σ²+σ′²)y−p^(3−2s)+(σ²+σ′²)p^(7−k−4s)+p^(6−4s)−p^(9−6s)`; source: `1−a(p²)y+a(p²)p^(7−k−4s)−p^(9−6s)`, equal since `p^(k−1)y=p^(3−2s)` | agree | none |
| 8.73 locator pp. 594–599 | (7.20), (7.33)–(7.34), `D=0` | (7.20) on printed 594; (7.33)–(7.34) on 598; `D=0` formulas on 599 (running head read at 599) | correct | none |
| 7.5 `b(d,s)`: `Λ(s,χ_d)` against AnalyticNumberTheoryPartI §2.3a and §AL.1.4.2 | `d=1`; `d=−4` | `d=1`: `π^(−s/2)Γ(s/2)ζ(s)=Γ_ℝ(s)ζ(s)`, `A=1`. `d=−4`: README `π^(−s/2)Γ((s+1)/2)4^(s/2)L`; §2.3a `4^(s/2)Γ_ℝ(s+1)L`; ratio `π^(1/2)`, the `π^(−α/2)` difference the README names | consistent | none |
| 7.48 kernel: §2.1a `besselK` | `ν=1/2` | `K_(1/2)(x)=√(π/(2x))e^(−x)`; complex order, `x>0`, as the Fourier expansion of a Maass form needs (`ν=it` or real) | supplies it | none |
| 6.10a: rank-one unramified factor from §AL.1.2.1 | ω unramified, `ω(ϖ)=t` | `z(s,ω;1_O)=Σ(tq^(−s))^n=(1−tq^(−s))^(−1)=L(s,ω)`, either characteristic | supplies the Hecke factor | C01 (Needs line) |
| 8.87 citations | ramified ω, conductor c | §AL.1.2.3: `L(s,ω)=1`; §AL.3.3.7: `Z(s,β,Φ)=L(s,π)` for the stated Φ; §AL.2.2.5: `W(1)=1` | supply ramified theory and test vectors | none |

- Source locators checked against the text: 4 (BFH90 (7.20), (7.33), (7.34), the `D=0` formulas, at BFH90 lines 2265, 2421, 2429, 2438–2446).
- Library declarations opened: none needed; the diff changes no Lean and no library citation.
- Cross-roadmap citations resolved at this head: 24 ids of AutomorphicLFunctionsAndLocalFactors, §§5.3g and 5.3h of AnalyticNumberTheoryPartII, §§2.1a and 2.3a of AnalyticNumberTheoryPartI; and the untouched citations on the changed sections' *Needs:* lines: AdelicAlgebraicGroups §§0.2–0.3, AutomorphicFormsOnReductiveGroups §§2.7, 4.5, 7.2–7.3, SmoothRepresentationsOfLocalGroups §SR.2.2, AutomorphicSpectralTheory §§0.26–0.27, 1.3, 1.12–1.13, 2.1–2.6, 2.4a, 2.17, GL2AutomorphicRepresentationsAndTransfer R17.4.13, ModularForms Layers 2, 4, 6, 7, IntegralLattices Layer 1; all exist.
- Record against the merge base: 0 headings removed or added, no layer or item removed, no id changed; `Suggested.lean` unchanged (0 declarations removed, added or restated).
- Dependency check: `depcheck: 52 roadmaps, 188 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/MetaplecticAutomorphicForms/Suggested.lean`: four `sorry` warnings, nothing else; no `set_option`.
- Trial merge of this README with the head of #3027: 9 conflicting passages; with #2772: clean (as listed).
- Changes outside the folder: all in folders that are the pull request's own.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory, ThetaKernelsForUnitaryDualPairs; nothing shared is created by this change (it moves no ownership: local Fourier analysis stays with AnalyticNumberTheoryPartII §5.3g at number-field places and AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 in positive characteristic; the K-Bessel kernel with AnalyticNumberTheoryPartI §2.1a).

Source independence: 2 passages compared with 1 source, none shared (changed passages only: the diff adds citations, no prose from a source; 8.73 compared with BFH90 §7); largest share BFH90, 92 of 271 locators; contents not compared, the diff adds, removes or reorders no layer.

Research link: The roadmap builds the Weil representation, metaplectic covers and theta correspondence (Weil 1964; Howe 1989; Kudla 1996) through to the genus-two Jacobi–Eisenstein analysis of Bump–Friedberg–Hoffstein (1990), which the README's downstream consumers use for nonvanishing of quadratic twists; README overview and BFH90 §7.

Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only). Headline sources: Bump–Friedberg–Hoffstein, Invent. Math. 102 (1990), verified on the GDZ record; Gross–Zagier, Invent. Math. 84 (1986), and Howe, Trans. AMS 313 (1989), verified from their first pages.

## Not verifiable

- The live description of the pull request beyond the text quoted to this review: C03 rests on that text.
- Which commit is the present head of #3027: the trial merge used the most recent head available here (16 December); all four heads available gave nine conflicts.
- The sampled targets outside the changed passages (0.8, 0.12, 1.1, 2.8a, 3.15, 3.27, 3.36, 5.5, 7.17, 7.32, 7.34, 8.13, 8.57, 8.79) were not re-read: the change does not touch or affect them.

## Source issues

- none

## For the human reviewers

- none
