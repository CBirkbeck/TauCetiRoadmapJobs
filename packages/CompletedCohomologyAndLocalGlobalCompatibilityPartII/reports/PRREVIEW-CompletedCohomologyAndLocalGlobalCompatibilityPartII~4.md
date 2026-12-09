# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 60 changed lines since `a0d9a08`. Four supplier gaps (algebraic capture, smooth-test quotients, local benign points, crystalline lifts with prescribed determinant) are now citations of the parent's §§5.9, 5.10, 5.12 and ModularityAndLanglandsExtensions §2.53. Each of these sections was checked against the contract it replaces, against every use of it in this roadmap, and against its source at the locator. Hypotheses, prime ranges and weight conventions agree (the parent's §5.2 dictionary returns h = k for every weight). There is no finding: the roadmap is accepted, with four small corrections and no format notes, none blocking, and nothing left for a human to decide.

## C01 — The capture contract still asks the parent for two of its seven clauses, which the parent's new §5.9 now states

An implementer of gap:capture-formalism would supply again what §5.9 already gives. In this roadmap, the proof sketch of §3.1 (line 142) still credits the kernel characterisation of capture to the gap. The parent's §5.9 defines capture as the vanishing of the common kernel of all continuous equivariant maps M→V_i*. It shows this is equivalent to the quotient formulation, and it notes that a captured module is O-torsion free. These are the first two clauses of the contract at line 520. The other five clauses are not in §5.9: density of the evaluation map, products, passage from O[[H]] to projectives, coefficient extension, and tensor stability.

The smallest repair follows what this pull request does for its other partly covered contracts: append one sentence to the contract at line 520. It would say that §5.9 gives the definition by the common kernel and the torsion-freeness of captured modules, and that the contract asks for the remaining clauses. Line 142 would then cite §5.9 for the kernel characterisation.

## C02 — The contract for gap:crystalline-closure-components names §5.12 as an input but not §5.11, the parent's framed trianguline variety at every prime

The contract asks for a result at every prime, "proved on the framed trianguline variety at benign points", with supplier section §5.2a (line 526). A reader who follows it finds a construction that keeps §5.1's hypotheses: §5.2a says to retain §5.1's globalisation, adequacy, local-type, projectivity and coefficient-field hypotheses, and §5.1 assumes p∤2n. The new §5.11 states the same variety with none of §5.1's hypotheses, p dividing 2n included. The change rewrites this line to cite §5.12 but leaves §5.11 out, and the parent's consumer list credits §5.11 only to TriangulineVarietyAndItsLocalModel.

The repair would be to list the inputs at line 526 as the framed trianguline variety of §5.11, the accumulation of crystalline points at benign points (IYE Proposition 5.9) and §5.12. The section list at line 512 would add §5.11. The slug and the declared supplier section stay as they are.

## C03 — In the paragraph "From §5.10" (line 524), bare section numbers point at two different roadmaps

In "From §5.10", §5.10 is the parent's section. In the same paragraph, "attached to ξ in §1.1" and "the induction comparison of §3.2" refer to this roadmap. The parent's §1.1 is "Completed cohomology of the modular tower" and its §3.2 is the Hecke-valued Galois determinant. The ambiguity is new: the text that used to open the paragraph ("What CompletedCohomologyAndLocalGlobalCompatibility must provide") made bare numbers read as this roadmap's. Write "this roadmap's §1.1" and "§3.2 above".

The two weight dictionaries do agree. For d=2 and k=(2,0), the highest weight of πalg is (0,−1), and the parent's §5.2 sends λ_alg=(a,b)=(0,−1) to h=(1−b,−a)=(2,0)=k.

## C04 — Untouched text: README, throughout: 103 locators give line numbers of a text extraction that a reader holding the paper cannot resolve

Most occurrences sit beside a published locator, for example "EP Proposition 3.1, p. 351 (EP lines 612–617)", and can simply be dropped. Six give only a line number, so a reader has no locator at all; each has a published replacement:
- "DPS line 1900" (§3.4): the proof of DPS Theorem 7.4.
- "DPS line 1961" (§3.4): the proof of DPS Corollary 7.7.
- "IYE line 224" (contract at line 526): IYE §2.1. The same pointer appears in the IYE reference entry (line 625).
- "IYE line 1033" (contract at line 528): the proof of IYE Proposition 5.10.
- "BIPD lines 436–437" (contract at line 528): the proof of BIPD Theorem 4.2, p. 10.

This text predates the change and is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| "From §5.9" (line 522) vs parent §5.9 | trivial 𝐆; 𝐆=𝔾_m with finitely many characters; 𝐆=Res_{O_F/ℤ_p}GL_d | trivial: M=O captured, kernel 0; 𝔾_m: trivial character's kernel is augmentation ideal ∋[1+p]−[1]≠0; 𝐆(ℤ_p)=GL_d(O_F)=K | Same hypotheses (𝐆_L split connected reductive); EP Prop. 3.1, p. 351, EP line 616 | C01 only |
| "From §5.10" (line 524) vs parent §5.10 | V=0; H=K, V=σ(τ); d=2 Steinberg inflation; d=2, k=(2,0) | V=0: zero ring, no points; St inflation in St_G (N≠0) and unramified PS (K₁-invariants 1⊕St); λ=(0,−1)→h=(2,0)=k | (1)–(3), p∤2d, faithful quotient agree; EP Thm 5.3 proof p. 365; CEGGPS Lemma 4.17(1) p. 62, 4.18 pp. 65–66 | C03 |
| "From §5.12" (line 528) vs parent §5.12 | n=1; F=ℚ_p, n=2, lift ε⊕1 of ω̄⊕1 | n=1: every point benign; ε⊕1: eigenvalue ratio p^{±1}=p^{±f}, f=1, not benign, benign points nearby | Every p and ρ̄ on both sides; NAK Lemma 4.2, pp. 120–122, NAK lines 1356–1418 | none |
| "From §2.53" (line 600) vs ModularityAndLanglandsExtensions §2.53 | n=1; n=2 with ψ of weight 0; p=2 | n=1: ρ=ψ; weights sum to w: w=0 allows {1,−1}, excludes {0,0}; BIPD imposes no condition on p | Agree; BIPD Prop. 2.7 p. 7, Prop. 2.6 p. 6; EG Thm 6.3.2 p. 165 | none |
| §5.2 local route (line 319), sampled | p=2, d=1, F=ℚ_2, trivial ρ̄ | μ_2∞={±1}: two χ; ψ(x)=x^n on ℤ_2^× has ψ(−1)=(−1)^n, so even/odd n reach both components | Each component gets a regular crystalline point; BIPD Cor. 2.8 p. 7, Thm 3.3 p. 8, Lemma 5.1/Cor. 5.2 p. 11 | none |
| §3.2 (lines 160, 181, 183), sampled | H=1, B=O[[x]], M=B/(x²); V=0 | Ann_B M=(x²): x≠0, x²=0, so reducedness comes from §5.10, not finiteness; V=0 gives 0 | Check holds; CEGGPS §1.8 p. 15; BIP §6 p. 48 (M∞(Θ)); EP Prop. 2.11 p. 345 | none |
| §5.3 (lines 335, 342), sampled | d=1; d=2 Steinberg-inflated test vs Vχ | d=1: N=0 automatic; St-inflated test: some π has N≠0, so §5.10(3) silent; Vχ: every π irreducible PS, N=0 | §5.10(3) gives N=0 exactly when needed; EP Thm 5.1 proof pp. 363–364, Thm 5.3 p. 365; BIP Thm 6.1 p. 46 | none |
| §5.4 (line 350), headline | d=1; d=2, E/F unramified, ψ=χ∘N_{E/F} | d=1: E=F, Σspcd_k=Σ_k; d=2: Ind ψ=χ⊕χη reducible, irreducible iff ψ≠ψ^c | Uses §5.10 only for p∤2d; EP Prop. 3.19 p. 356 | none |
| §6.1 local route (line 376), headline | p=2, d=1; closed Z∌x | d=1: benign = crystalline; complement of Z is an admissible open neighbourhood of x and contains a benign point, contradiction | §5.12 suffices at every prime | none |
| §6.5 (line 453), sampled | p=5, d=2, E=ℚ_5(√5); p=3, d=3, E=ℚ_3(3^{1/3}) | e=2, f=1, 5∤4: tame; gcd(2,1)=1, √5 minimal; 3 divides 6: outside | §5.10 on U^{m+1}(𝔄)⊆K, p∤2d; EP Lemma 3.16 p. 355, Prop. 3.19 p. 356; BIP Remark 6.2 p. 46 | none |
| §4.2 faithfulness, headline (untouched) | R=O[[x]]/(x(x−ϖ)) with both components; B=O[[x]]/(x²) | Ann=(x)∩(x−ϖ)=0; nilradical (x)≠0 without reducedness | Unaffected by the change; BIP Thm 6.8 p. 49 | none |
| §6.3 inertial types, headline (untouched) | d=1, F=ℚ_p, trivial τ | weight 0 fixed: unramified locus, proper; weights varying: Cτ=X□ | Unaffected; uses parent §5.2, not §5.10 | none |
| gap:capture-formalism (line 520) vs §5.9 | the seven clauses | clauses 1–2 (kernel form, torsion-free) in §5.9; clauses 3–7 absent | Partly provided | C01 |
| gap:crystalline-closure-components (line 526) vs §§5.2a, 5.11 | n=1; n=2, F=ℚ_p | §5.11: dim X_tri=n²+[F:ℚ_p]n(n+1)/2: n=1 gives 1+[F:ℚ_p]=dim T̂; n=2 gives 7; §5.2a keeps p∤2n | Every-prime variety is §5.11 | C02 |

- Previous review (of the folder when it was added): no findings to carry.
- Source locators read in the cached text: 22 (EP Lemma 2.7 p. 344, Prop. 2.11 p. 345, Prop. 3.1 p. 351, Lemma 3.16 p. 355, Prop. 3.19 p. 356, Thm 5.1 pp. 363–364, Thm 5.3 p. 365; CEGGPS §1.8 p. 15, Lemma 4.17 p. 62, Lemma 4.18 pp. 65–66; NAK Lemma 4.2 pp. 120–122; BIPD Props 2.6–2.7, Cor. 2.8, Thm 3.3, Lemma 5.1, Cor. 5.2; EG Thm 6.3.2 p. 165; BIP Thm 6.1, Remark 6.2, p. 48, Remark 6.10). All match. The sampled targets 1.1, 2.1, 2.2, 3.3–3.5, 4.1, 4.2, 5.1, 6.3 and 6.4 lie in untouched text that the change does not affect, and were not re-read.
- Cross-roadmap citations resolved at this head: CompletedCohomologyAndLocalGlobalCompatibility §§5.9, 5.10, 5.11, 5.12 (README lines 2367, 2384, 2403, 2418); ModularityAndLanglandsExtensions §2.53 (line 1244). Both roadmaps are on main and earlier in the merge order. No open head gives either roadmap a different §5.9–§5.12 or §2.52–§2.53: #4628 and #4629 were checked for the parent; #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629 and #4770 for ModularityAndLanglandsExtensions.
- Record: no heading, layer or item removed; 13 contracts remain, every one a `What … must provide (gap:…)` line; the four closed slugs appear nowhere in the README.
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (unchanged): exit 0, no message. The file has no declarations, so the `#check` comparison and the one-tactic probe do not apply. Its docstring's reasons still hold: the pinned Tau Ceti has no framed deformation ring.
- Pull request text, read against this folder: it adds no supplier, removes no section or declaration, changes "README files only", and "every cited roadmap is on main" is true here. No sentence is contradicted.
- Downstream use: §5.2 local route, 5 clauses: ψ with prescribed χ → PadicHodgeTheory §3.6; regular crystalline lift with det ψ → ModularityAndLanglandsExtensions §2.53; components of the rigid fibre → gap:framed-ring-components and gap:berthelot-points-components; closure is a union of components → gap:crystalline-closure-components; Jacobson passage to Spec R → DeformationAndDerivedPatchingAlgebra §4.4.
- Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2Qp, PotentialAutomorphyInfrastructurePartII, HilbertModularVarietiesAndShimuraCurvesPartII and ModpRepresentationsOfGL2OverLocalFields. Shared objects and their owners:
  - capture, algebraic capture, benign loci and local benign accumulation: the parent (§§5.2a, 5.3, 5.9, 5.12), cited here;
  - the crystalline lift with prescribed determinant: ModularityAndLanglandsExtensions §2.53, cited here;
  - rank-two benign density: PadicLocalLanglandsForGL2Qp §3.6a;
  - general local density and faithfulness: this roadmap.

  Nothing else is shared.

Source independence: changed passages only; 7 passages (README lines 319, 335, 376, 522, 524, 528, 600) compared with 5 sources (EP, CEGGPS, NAK, BIPD, BIP). The longest shared run is 5 words of forced statement vocabulary ("irreducible rational representations of 𝐆_L", EP line 614). The largest share is EP, 50 of 137 theorem-type locators. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 4–6 are the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023, §6) and Emerton–Paškūnas (2020, Theorems 5.1 and 5.3), together with the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022, Theorem 3.3 and Corollary 5.2). This rests on the README summary and on BIP §6, EP §5 and BIPD §§3, 5, read this round.

## Not verifiable

- none: every locator in the changed passages was read in the cached text.

## Source issues

- none

## For the human reviewers

- none
