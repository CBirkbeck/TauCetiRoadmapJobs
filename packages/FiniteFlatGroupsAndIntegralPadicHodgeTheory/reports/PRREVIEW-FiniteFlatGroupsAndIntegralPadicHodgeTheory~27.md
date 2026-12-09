# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4880 at e0cd262)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 93 changed lines since `a7c9b7b`. Accepted, with no finding: each statement the change moves from finite `K/ℚ_p` to a complete discretely valued field with perfect residue field was recomputed on the general base and holds there, the two facts that need finite `K` (the unramified class in `H¹_f(K,ℚ_p)`, the splitting `K⊗E=∏E`) are now so restricted, and every changed supplier citation resolves at this head. There are six small corrections (sentences left in the finite-`K` wording, a source cited for a wider hypothesis than it has, an old heading anchor) and one format note, none blocking; nothing is left for a human to decide.

## C01 — Seven untouched sentences still say the period interfaces are finite-`K` specializations, against the changed text beside them

A reader of §R07.P5 is told in one paragraph "Use this implication on the general-base arithmetic interface" (line 1097) and seventeen lines later that `crystalline_isDeRham` is "specialized here to finite `K`" (line 1114), and cannot tell which base §§R07.P2–R07.P5 and §R07.3.0 are stated on. The others: "The `O_{ℂ_p}` carrier `A_cris`" (line 990, against `O_{C_K}` at line 973); "§R07.P4 (finite-`K` fixed-field interface)" (line 1123); "with finite `K/ℚ_p` comparisons supplied by §R07.3.0 … agrees on finite `K` with §R07.P2" (§R07.3.3, lines 4320–4322); "agree through §R07.3.0 for finite `K`" (line 4548); "with finite-`K` comparison in §R07.3.0" (line 5786); "Section R07.3.0 compares the finite-`K` crystalline and semistable realizations" (scope, line 8796, against "gives the general-base arithmetic realization comparisons" in the supplier contract). None is false, since finite `K` is a special case; each describes the text before this change. Replace "finite `K`" by the general base in each, and `ℂ_p` by `C_K` at line 990.

## C02 — The supplier contract for NoncommutativeAndEquivariantIwasawa still states the finite-`K` hypothesis and the old stage titles

§R07.P3 now applies `blochKatoExp` and the continuous sections to a `p`-divisible group over the integers of any p-adic field, but the contract it rests on still says they are supplied "for every finite `K/ℚ_p`" (Exact supplier contracts, line 9036), so the contract assumes less than the section uses. The supplier does provide the general case at this head: its §F.6 constructs them "for every p-adic field `K`, finite coefficient field `L/ℚ_p`" (NoncommutativeAndEquivariantIwasawa README, line 3919). Write "for every p-adic field `K`" in the contract.

The same bullet cites "Section F.6 stage 1, *Field Robba and étale prefix*" and "stage 2, *Slope and local-monodromy prefix*" (lines 9039 and 9044); the supplier's headings at this head are §F.6.1 *Field Robba and étale realization* and §F.6.2 *Field slopes and local monodromy*, as the changed lines of §§R07.4.4, R07.4.7 and R07.4.8 already say. The half-edited scope sentence "use §§F.6.1–F.6.2 (the Cohen-ring étale equivalence and the Robba carriers) and stage 2 (degrees, slopes, …)" (lines 8788–8790) names §F.6.2 twice; "use §F.6.1 (…) and §F.6.2 (…)" would be right.

## C03 — The definition of §R07.P5a is cited to a source that makes it only for finite unramified extensions of `ℚ_ℓ`

The changed sentence reads "For `K=W(k)[1/p]` with perfect `k`, define `IsTorsionCrystalline` …" and keeps the locator "Liu–Tian–Xiao–Zhang–Zhu, Definition 2.2.4 and footnote `4`" (line 1133), so a reader takes the source to define the predicate on this base. In the source the definition stands under the hypothesis that `F_w` is a finite unramified extension of `ℚ_ℓ` (arXiv:1912.11942v3, the sentence before Definition 2.2.4, p. 13 of the preprint). The extension is harmless: the definition uses only the rational crystalline predicate, and the closure properties listed (isomorphism, scalar restriction, finite products, subquotients) are lattice arguments that do not see `k`. Add a clause such as "the source states it for finite `k`; the same definition is used here for perfect `k`".

## C04 — The renamed heading of §R07.3.0 drops the anchor other heads link to

The heading "R07.3.0 Finite-`K` comparison of period rings and realizations" becomes "R07.3.0 Comparison of period rings and realizations" (line 4155); the id and the subject stay, but the anchor `#r0730-finite-k-comparison-of-period-rings-and-realizations` is gone. This pull request updates the three links in HilbertModularVarietiesAndShimuraCurves (README lines 3692, 3959, 3995), so nothing on its own head breaks; the copies of that README in the other open revisions (#4186, #4189, #4349, #4355, #4396, #4628, #4629) still link to the old anchor. A line `<a id="r0730-finite-k-comparison-of-period-rings-and-realizations"></a>` before the heading, with a blank line between, keeps them valid.

## C05 — The second Check of §R07.3.0 no longer tests anything

After the change it reads "`K = Frac W(F_p(t)^perf)` … the arithmetic comparison preserves the structures on the native period carriers" (lines 4189–4190). The identity comparison satisfies this for every `K`, so the Check cannot tell a correct `periodComparison` from a wrong one. One that could fail, and that PadicPeriodRings §2.1 already records: this `K` has no valued embedding into Mathlib's `PadicComplex p`, because its residue field is transcendental over `𝔽_p`, so the comparison with Mathlib's carrier of the first Check does not exist here and the statement must be made on `C_K`.

## C06 — The description does not say that §R07.3.0's heading and target were renamed

The description's sentence on this roadmap ("The finite-flat, deformation and Néron comparisons cite the general period constructions…") is accurate but leaves out a change a consumer must know: the target `finiteKPeriodComparison` is now `periodComparison` and is stated for every p-adic field, and the heading of §R07.3.0 lost "Finite-`K`". Add a sentence saying so, and that NeronModelsAndSemistableAbelianVarieties and HilbertModularVarietiesAndShimuraCurves were updated to the new name and anchor.

## N01 — An unbalanced code span in §R07.P4

In "over a p-adic field `K`: (B_dR^+)^G_K=B_dR^G_K=K` and `B_cris^G_K=K₀`" (line 1069) the opening backtick before `(B_dR^+)` was lost, so the first identity renders as prose and " and " as code.

## Verified sound

Previous review: its report (of another pull request's head) had no finding, no small correction and no format note; nothing to repair.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.P2 base: p-adic field of PadicPeriodRings, `C_K`, comparison with `PadicComplex p` from §2.1 | finite `K`; `Frac W(F̄_p)`; `Frac W(𝔽_p(s)^perf)` | Supplier Conventions define the term; §2.1 builds `C_K≃ℂ_p` from an embedding `K→ℂ_p`; third field has none (residue field transcendental) | "A specified valued embedding" is the right condition; holds | none |
| §R07.P3 Check `G=ℚ_p/ℤ_p` | finite `K`; `k` algebraically closed | `D_dR/Fil⁰=K/K=0`, `H¹_e=0` for all `K`. `H¹_f(K,ℚ_p)=Hom(G_k,ℚ_p)`: `ℚ_p` for finite `k`, `0` for `k=F̄_p` | finite-`K` restriction on `H¹_f` is needed and now present | none |
| §R07.P3 Check `G=μ_{p^∞}` (finite `K`) | `K=ℚ_p` | `dim H¹(ℚ_p,ℚ_p(1))=2`; `D_dR/Fil⁰` dim 1; image = units⊗ℚ, dim 1; uniformizer class outside | holds | none |
| §R07.P3: `p`-divisible `G` over `O_K`, `T` from §R07.1.8 | base of §R07.1.8; base of supplier §F.6 | §R07.1.8: henselian local domain, fraction field of characteristic 0 ⊇ any `O_K`; §F.6: "for every p-adic field `K`" | both inputs cover the general base | C02 (contract wording) |
| §R07.P4 fixed fields over a p-adic field | `K=ℚ_p`; ramified finite `K`; `K=Frac W(F̄_p)` | `B_dR^{G_K}=K`; `B_cris^{G_K}=K₀`: `ℚ_p`; `K₀⊊K`; `K₀=K` infinite over `ℚ_p` | holds (Tate's `H⁰(C_K(i))` needs only perfect `k`) | N01 |
| §R07.P5 crystalline ⇒ de Rham on the general base | `V=0`; `ℚ_p(1)` | both 0; `D_cris=K₀t⁻¹`, `D_dR=Kt⁻¹`, dim 1 = dim V, jump −1 | supplier §7.3 states it for every such `K` | C01 |
| §R07.P5a predicates for `K=W(k)[1/p]`, perfect `k` | zero module; `ℤ/p^m(1)`; `μ₃` over `ℚ₃`; submodule and quotient of `R″/R′` | `R′=R″=0`; `p^mℤ_p(1)⊆ℤ_p(1)`; `X²+3X+3` Eisenstein, inertia nontrivial; sub = `R‴/R′`, quotient = `R″/R‴` | definition and closure claims hold for every perfect `k`; source has finite `k` only | C03 |
| §R07.P7.1 de Rham ⇔ `D_dR` free of rank `dim_E V` over `K⊗E`, general `K` | `E(1)`; `K=Frac W(F̄_p)` with `E=ℚ_p(√p)` and `E=ℚ_{p²}` | `(K⊗E)t⁻¹`, rank 1; `K⊗E=K(√p)` field; `K×K`. `B_dR⊗_K D≅B_dR⊗V` free over `B_dR⊗E` forces equal rank on each factor | holds without finiteness of `K` | none |
| §R07.P7.1 labelled weights | finite `K`, `E⊇` all embeddings; `K=Frac W(F̄_p)` | `K⊗E=∏_τ E`, `[K:ℚ_p]` factors; for infinite `K` the factors are fields ≠ `E` | restriction "When `K/ℚ_p` is finite and `E` contains all embeddings" is needed and present | none |
| §R07.P7.2 Sen operators "for the finite-base, embedding-labelled specialization" | `χ_p` | weight `+1` on both sides, as §R07.P7.1 | scope matches the labelled weights it uses | none |
| §R07.3.0 `periodComparison`, general `K` | `K=K₀` (`e=1`); `e=2`; `ℚ_p(1)` | `N=N_p`; `N=2N_p`; `φ=p⁻¹σ`, jump −1, dual `pσ`, jump 1 | conventions agree with supplier Conventions (`e N_p`, `e=ord_K(p)`) | C04, C05 |
| §§R07.4.4, R07.4.7, R07.4.8: NoncommutativeAndEquivariantIwasawa §§F.6.1–F.6.2 | headings and content at this head | §F.6.1 "Field Robba and étale realization": Cohen-ring equivalence for every `F`, Robba rings for every `C`; §F.6.2 "Field slopes and local monodromy": degrees, Dieudonné–Manin, filtration, bounded descent | numbers and titles match; `C=K₀`, `q=p`, `e_C=1` is an instance | C02 |

- Source locators checked against the text: 1 (Liu–Tian–Xiao–Zhang–Zhu, Definition 2.2.4 and footnote 4, in arXiv:1912.11942v3: the definition's three parts and the weight convention `HT(ℚ_ℓ(1))=−1` are as cited). Of the 15 sampled targets only "Integral crystalline coefficient predicates" lies in a changed or affected passage; the README flags no locator as unverified.
- Supplier sections opened at this head: PadicPeriodRings Conventions, §2.1 and the headings of §§0.1–7.4; NoncommutativeAndEquivariantIwasawa §F.6 (period sequences, finite complex), §§F.6.1–F.6.3; this README's §R07.1.8.
- Cross-roadmap citations resolved: the 10 changed citations (PadicPeriodRings §2.1, §§7.1–7.2, §§6.1–6.3, 7.1–7.4, §7.3; NoncommutativeAndEquivariantIwasawa §F.6.1, §F.6.2 in seven places); `periodComparison` as cited by NeronModelsAndSemistableAbelianVarieties (5 places) and the anchor cited by HilbertModularVarietiesAndShimuraCurves (3 places) at this head.
- Record: 7 layers at the merge base, none removed, retitled or added; no item removed; §R07.3.0 keeps its id and subject under a generalised statement; `Suggested.lean` unchanged, and none of its 27 declarations states a changed passage, so README and Lean generality still agree.
- Dependency check: `depcheck: 36 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 7 `sorry` warnings, nothing else.
- Files changed outside the folder: all lie in the roadmap folders named as this pull request's own; none elsewhere.
- Headline theorems and the one-tactic probe: not rerun, since `Suggested.lean` is unchanged and no headline statement is touched.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicPeriodRings; PadicPeriodRings owns the general-base period rings, functors, rational predicates and crystalline ⇒ de Rham, NoncommutativeAndEquivariantIwasawa owns `blochKatoExp` and the Robba and slope theory, and this roadmap imports them and owns the integral predicates of §R07.P5a and `periodComparison`; nothing else shared. The open pull requests listed as changing this roadmap conflict in other folders' files only; no id this README cites is dropped by an open pull request or defined only by an open revision.

Source independence: changed passages only; 6 changed passages compared with 1 source (Liu–Tian–Xiao–Zhang–Zhu at Definition 2.2.4), none shared beyond what the definition forces; the other changed lines are supplier citations and base conventions in the roadmap's own words; largest share of locators not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: the README's purpose and sources place it in finite flat group schemes and p-divisible groups (Tate 1967, Raynaud 1974, Oort–Tate 1970) and integral p-adic Hodge theory (Fontaine–Laffaille 1982, Breuil 2000, Kisin 2006), used for modularity lifting and Fontaine's ramification bounds; rests on the README.

## Not verifiable

- Liu–Tian–Xiao–Zhang–Zhu, printed pages 124–125 of Invent. Math. 228: only the arXiv version was read (Definition 2.2.4 on its p. 13); the published page numbers were not checked.
- Kisin, *Crystalline representations and F-crystals* (2006): recorded as uncertified (paywalled); no changed passage cites it.
- The other 14 sampled targets: not re-read, since they lie in untouched text the change does not affect.

## Source issues

- none

## For the human reviewers

- none
