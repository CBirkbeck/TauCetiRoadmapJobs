# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 60 changed lines since `a0d9a08`. The folder is identical to the head the previous review read, but the sections it now cites were repaired since, so the four citations that replace supplier gaps (the parent's §§5.9, 5.10 and 5.12, and ModularityAndLanglandsExtensions §2.53) were resolved again at this head, compared with every use here, and checked against their sources at the locators. Hypotheses, prime ranges and weight conventions agree, and there is no finding: the roadmap is accepted, with four small corrections and no format notes, none blocking. One question for the author concerns the case p = 2 of a contract that stays declared; nothing is left for a human to decide.

## C01 — The capture contract still asks the parent for two of its seven clauses, which the parent's §5.9 states

An implementer of gap:capture-formalism would supply again what §5.9 gives. The parent's §5.9 defines capture by the vanishing of the common kernel of all continuous equivariant maps M→V_i*, shows the equivalence with the quotient formulation, and notes that a captured module is O-torsion free: these are the first two clauses of the contract (line 520). The other five (density of the evaluation map, products, passage from O[[H]] to projectives, coefficient extension, tensor stability) are not in §5.9. In §3.1 (line 140) the definition of capture is still imported "from CompletedCohomologyAndLocalGlobalCompatibility §5.3 via gap:capture-formalism", although the parent's §5.3 itself now takes capture from its §5.9.

The smallest repair is one sentence appended to the contract at line 520, as this change does for its other partly covered contracts: §5.9 gives the definition by the common kernel and the torsion-freeness of captured modules, and the contract asks for the remaining clauses. Line 140 would then cite §5.9 for the kernel characterisation.

## C02 — The contract for gap:crystalline-closure-components does not say which part of the framed trianguline variety the parent already states

The contract (line 526) asks for a statement at every prime, "proved on the framed trianguline variety at benign points", with supplier section §5.2a, and this change rewrites its last clause to cite §5.12. A reader who follows it to §5.2a finds a construction that keeps §5.1's hypotheses, among them p∤2n. The variety without global hypotheses is the parent's §5.11, which at this head is stated for odd p only (it says that the case p = 2 is not stated there). So for odd p the contract's first input exists and is not named, and for p = 2 the variety itself is part of what the contract asks, which the contract does not say.

The repair would be to list the inputs at line 526 as: the framed trianguline variety of §5.11 for odd p, and the same statement at p = 2 as part of this contract; the accumulation of crystalline points at benign points (IYE Proposition 5.9); and §5.12. The section list at line 512 would add §5.11. The slug and the declared supplier section stay.

## C03 — In the paragraph "From §5.10" (line 524), bare section numbers point at two different roadmaps

"From §5.10" is the parent's section; in the same paragraph "attached to ξ in §1.1" and "the induction comparison of §3.2" are this roadmap's. The parent's §1.1 is the completed cohomology of the modular tower and its §3.2 a Hecke-valued determinant, so a reader who takes all three as the parent's is sent to the wrong statements. The ambiguity is new: the words that used to open the paragraph named the parent as the provider, so bare numbers read as this roadmap's. Write "this roadmap's §1.1" and "§3.2 above".

The two weight dictionaries agree: with a_i = k_i − (d−i) and highest weight λ_i = −a_{d+1−i} here, the parent's §5.2 gives h_i = −λ_{d+1−i} + d − i = a_i + d − i = k_i; for d = 2, k = (2,0): λ = (0,−1), h = (2,0).

## C04 — Untouched text: README, throughout: 103 locators give line numbers of a text extraction that a reader holding the paper cannot resolve

Most stand beside a published locator, for example "EP Proposition 3.1, p. 351 (EP lines 612–617)", and can simply be dropped. Five give only a line number, and each has a published replacement:
- "DPS line 1900" (§3.4): the proof of DPS Theorem 7.4.
- "DPS line 1961" (§3.4): the proof of DPS Corollary 7.7.
- "IYE line 224" (contract at line 526, and the IYE reference entry): IYE §2.1.
- "IYE line 1033" (line 528): the proof of IYE Proposition 5.10.
- "BIPD lines 436–437" (line 528): the proof of BIPD Theorem 4.2, p. 10.

This text predates the change and is for a separate pull request.

## Questions for the author

- Is the framed trianguline variety available at p = 2 in the form gap:crystalline-closure-components needs? The §5.2 local route and the every-prime headline use that contract at p = 2 (BIPD Theorem 3.3 takes it from IYE Proposition 5.10, with no condition on p, BIPD lines 349–354). IYE Proposition 5.9 is quoted from Breuil–Hellmann–Schraen (IYE line 1020), and the parent's §5.11 now records that their construction is proved under a standing hypothesis p > 2. I could not settle whether the Breuil–Hellmann–Schraen results that IYE Propositions 5.9–5.10 use hold at p = 2: neither of their papers is among the texts available to this review. If they do not, the contract should say that its p = 2 case needs an argument beyond the cited sources.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| "From §5.9" (line 522) vs parent §5.9 at this head | trivial 𝐆; 𝐆=𝔾_m, one character; 𝐆=Res GL_d | trivial: M=O, kernel of O→L is 0; 𝔾_m: kernel = augmentation ideal ∋ [1+p]−[1] ≠ 0; 𝐆(ℤ_p)=GL_d(O_F)=K | Same hypotheses on both sides; EP Prop. 3.1, p. 351 (EP lines 612–617) | C01 only |
| "From §5.10" (line 524) vs parent §5.10 | V=0; d=2, k=(2,0); general d; Steinberg inflation | V=0: zero ring; λ=(0,−1) → h=(2,0)=k; h_i=a_i+d−i=k_i; St inflation meets N≠0, clause (3) silent | (1)–(3), p∤2d, HT(ε)=−1 agree; EP Thm 5.3 proof p. 365 (lines 1204–1209); CEGGPS Lemma 4.17(1) pp. 62–64 | C03 |
| "From §5.12" (line 528) vs parent §5.12 | d=1; F=ℚ_p, d=2, lift ε⊕1 | d=1: conditions empty, all benign; ε⊕1: eigenvalue ratio p^{±1}=p^{±f}, not benign, benign points only nearby | Every p, every ρ̄ on both sides; NAK Lemma 4.2, pp. 120–121 (NAK lines 1356 ff.) | none |
| "From §2.53" (line 600) vs ModularityAndLanglandsExtensions §2.53 | d=1; d=2, det weight 0; p=2 | d=1: ρ=ψ; weights sum to weight of ψ: {1,−1} allowed, {0,0} excluded; §2.53 says "every prime p, including p=2" | Agree, coefficient extension on both sides; BIPD Prop. 2.6–2.7, pp. 6–7 (lines 243–313) | none |
| §5.2 local route (line 319) | p=2, d=1, F=ℚ_2 | μ_2∞(ℚ_2)={±1}: two characters χ, two components; Cor. 2.8 gives a regular crystalline point for each | Uses §2.53 exactly as BIPD Cor. 2.8 uses Prop. 2.7 (BIPD lines 314–319, 349–354) | question on p=2 input |
| §5.3 (lines 335, 342) | d=1; Vχ vs Steinberg-inflated test | d=1: N=0 automatic; Vχ: every π an irreducible principal series, N=0, clause (3) applies; St test: N≠0 occurs | §5.10(3) used only where its hypothesis holds; p∤2d on both sides | none |
| §5.4 (line 350), headline | d=1; d=2, E/F unramified, ψ=ψ^c | d=1: E=F, Σspcd_k=Σ_k; ψ=χ∘N: Ind ψ=χ⊕χη reducible, excluded by irreducibility | §5.10 at p∤2d; EP Thm 5.3 (line 1202) | none |
| §6.1 local route (line 376), headline | d=1; closed Z ⊇ benign points, x∉Z | d=1: benign=crystalline; complement of Z is an admissible open neighbourhood of x, §5.12 puts a benign point in it: contradiction | §5.12 suffices at every prime | none |
| §6.5 (line 453) | p=5, d=2, E=ℚ_5(√5); p=3, d=3 | 5∤2·2: allowed, E tame, √5 minimal (v=1 prime to e=2); 3 divides 2·3: outside p∤2d | §5.10 on U^{m+1}(𝔄)⊆K as stated | none |
| §3.2 Check (line 181) | H=1, B=O[[x]], M=B/(x²) | Ann_B M=(x²); x≠0, x²=0 in the faithful quotient | Check true; reducedness is an arithmetic input (§5.10), as the line says | none |
| gap:capture-formalism (line 520) vs §5.9 | the seven clauses | clauses 1–2 stated in §5.9; clauses 3–7 absent there | Partly provided | C01 |
| gap:crystalline-closure-components (line 526) vs §§5.2a, 5.11 | d=1; d=2, F=ℚ_p; p=2 | §5.11: dim = d²+[F:ℚ_p]d(d+1)/2: 2 and 7; stated for odd p only; §5.2a keeps p∤2d | Variety named nowhere in the contract; p=2 not stated by the parent | C02, question |

- Previous review: no finding to repair; its four small corrections are not taken up (the folder is unchanged since the head it read) and are repeated above, C02 adjusted because the parent's §5.11 is now stated for odd p only.
- Source locators read in the cached texts this round: 9 (EP Prop. 3.1, Cor. 3.2, Thm 5.3 with its proof; CEGGPS Lemma 4.17(1); NAK Lemma 4.2; BIPD Props 2.6, 2.7, Cor. 2.8, Thm 3.3, proof of Thm 4.2; IYE Props 5.9–5.10). All match. The sampled targets 1.1, 1.2, 2.1, 2.2, 3.4, 4.1, 6.2 and 6.4 lie in untouched text the change does not affect; 3.1, 3.2, 5.2, 5.3, 5.4, 6.1 and 6.5 are in the table.
- Cross-roadmap citations resolved at this head: CompletedCohomologyAndLocalGlobalCompatibility §§5.9, 5.10, 5.11, 5.12 and ModularityAndLanglandsExtensions §2.53, all sections this pull request adds to roadmaps on main; no open pull request drops an id this README cites.
- Record: no heading, layer, item or Lean declaration removed or added; 13 contracts remain declared; the four closed slugs appear nowhere in the README.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 166 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (unchanged): exit 0, no message. It has no declaration, so the `#check` comparison and the one-tactic probe do not apply; a search of the pinned Mathlib and Tau Ceti for a framed deformation ring, a crystalline predicate or a patched module found none, as its docstring says.
- Pull request text against this folder: no supplier added or dropped, no section or declaration removed, README files only, every cited roadmap on main; no sentence about this folder is contradicted. The folder is the same at the branch tip.
- Downstream use: §5.2 local route, 5 clauses: ψ with prescribed χ → PadicHodgeTheory §3.6; regular crystalline lift with determinant ψ → ModularityAndLanglandsExtensions §2.53; components of the rigid fibre → gap:framed-ring-components, gap:berthelot-points-components; closure a union of components → gap:crystalline-closure-components; passage to Spec R → DeformationAndDerivedPatchingAlgebra §4.4.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2Qp, PotentialAutomorphyInfrastructurePartII, HilbertModularVarietiesAndShimuraCurvesPartII; capture by algebraic representations, smooth tests, the framed trianguline variety and local benign points are the parent's (§§5.9–5.12), cited here; the crystalline lift with prescribed determinant is ModularityAndLanglandsExtensions §2.53, cited here; local faithfulness and the density theorems are this roadmap's; nothing else shared.

Source independence: changed passages only; 7 passages (README lines 319, 335, 376, 522, 524, 528, 600) compared with 5 sources (EP, CEGGPS, NAK, BIPD, IYE), none shared beyond forced vocabulary (longest run 5 words, "irreducible rational representations of 𝐆_L", EP line 614); largest share EP, 49 of 133 locators; no layer added, removed or reordered, so contents not compared.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023, §6) and Emerton–Paškūnas (2020, Theorems 5.1, 5.3), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022, Theorem 3.3, Corollary 5.2); README summary and EP §5, BIPD §§2–4 read this round.

## Not verifiable

- Breuil–Hellmann–Schraen, the two papers behind IYE Propositions 5.9–5.10: not among the cached texts, so whether their results hold at p = 2 was not checked (see the question above).

## Source issues

- none

## For the human reviewers

- none
