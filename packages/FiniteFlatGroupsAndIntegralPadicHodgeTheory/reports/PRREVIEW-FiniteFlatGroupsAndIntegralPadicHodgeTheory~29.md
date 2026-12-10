# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 499 changed lines since `e63e000`. Accepted, with no finding: the eleven new units, the corrected Frobenius of the Breuil–Kisin twist in §R07.4.15 and the added list entries were recomputed statement by statement (degenerate cases, every Check, the derivations of §§R07.3.20–R07.3.22, R07.4.41, R07.4.42 at `p = 2`, R07.6.11 and R07.6.12), every supplier section and Tau Ceti declaration they name was opened, and the readable source locators support the statements. Three small corrections remain (what the Barthel–Livné reference entry says about where its numbers are cited, Schröer's hypothesis, and one sentence of the untouched torsion proof of §R07.4.15), with two format notes, none blocking; nothing is left for a human to decide.

## C01 — The Barthel–Livné reference entry says Hu and Breuil–Paškūnas cite Proposition 18; neither does

§R07.5.16 rests entirely on "Barthel–Livné 1994, Proposition 18" (line 8186), and the reference entry (line 9751) says that Proposition 18, Theorem 30, Theorems 33–34 and Corollary 36 are numbered as Hu (pp. 16, 29 of arXiv:0904.3991v3) and Breuil–Paškūnas (pp. 43–44) cite them. A reader who looks for Proposition 18 in those two texts will not find it. Hu cites, from the Duke paper, Propositions 1, 4, 8, 14(2) and 32, Lemmas 2–3, Theorems 25, 30, 33 and 34 (Theorems 33–34 on p. 16; 30, 33, 34 on p. 29) and Corollary 36 (on p. 30, not p. 29). Breuil–Paškūnas cite Proposition 8 (p. 39), Theorem 19 (p. 40), Theorem 30 (pp. 43, 44, 47) and Corollary 36 (p. 44).

The statement of §R07.5.16, in exactly its form, is cited as "prop. 18" in Colmez–Dospinescu–Nizioł 2023, proof of Proposition 1.17, p. 20 (arXiv:2204.11214v2). That text's bibliography attaches the number, together with Prop. 8 and Th. 19, to the other Barthel–Livné paper (J. Number Theory 55 (1995)), whereas Hu and Breuil–Paškūnas both give Prop. 8 and Th. 19 to the Duke paper. The smallest change: in the reference entry, say that Proposition 18 is cited in Colmez–Dospinescu–Nizioł 2023, proof of Proposition 1.17, p. 20, keep Hu and Breuil–Paškūnas for Theorems 30, 33–34 and Corollary 36, and give Hu's page for Corollary 36 as 30.

## C02 — Schröer's Proposition 4.2 is stated over a perfect field, not only an algebraically closed one

The closing parenthesis of the proof sketch of §R07.6.12 (lines 8953–8954) says the source treats "local `L` over an algebraically closed field", which makes the source look narrower than the unit. In the version of 4 January 2021 (arXiv:1906.04616v2), the paragraph before Proposition 4.2 (p. 15) fixes a perfect field `k`, with `L = L_mult × U`, and the proposition assumes that `U` contains `α_{pⁿ}` as a direct summand and concludes that `L` does not lift to `W₂`. Replace "over an algebraically closed field" by "over a perfect field".

## C03 — Untouched text: §R07.4.15, the torsion proof forgets that base change along `φ` twists the coefficients

For a separate pull request: the sentence is not part of this change and nothing in the change depends on it. The proof sketch (line 5865) says the zero sets of `𝔖/I` and `𝔖/φ*I` satisfy `Z′ = {x : x^p ∈ Z}` off the roots of `E`. But `φ(f)(u) = f^σ(u^p)`, so `Z′` is the set of `x` with `x^p` in the zero set of the `σ`-twisted ideal: for `I = (u − p[a])` with `a ∈ k ∖ F_p`, `φ(I) = (u^p − p[a^p])`, whose roots satisfy `x^p = p[a^p]`, not `x^p ∈ Z = {p[a]}`. The argument survives, since it uses only absolute values and any extension of `σ` to `K̄` preserves them. Write `Z′ = {x : x^p ∈ Z^σ}`, with `Z^σ` the zero set of `I^σ`, and run the maximal-absolute-value step on absolute values. The pull request's description already records the point.

## N01 — Several Checks of the new units cite sections their `*Needs:*` lines do not list

In §R07.4.42, §R07.1.26 and ProfiniteCohomology Layer 9 (lines 7302–7306); in §R07.6.12, §§R07.1.34 and R07.6.1; in §R07.3.22, §§R07.5.6, R07.3.18 and R07.3.20; in §R07.3.20, §§R07.3.9 and R07.1.26; in §R07.5.17, PadicLocalLanglandsForGL2Qp §§2.6–2.7. Add them, or mark them as used by the Checks only.

## N02 — Untouched text: the library-contract headings name older pins

`### From Mathlib (pinned at 1b1ccf4)` and `### From Tau Ceti (pinned at 2fd255d)` (lines 9305, 9330) name older revisions than the repository's pins (`9a422c5`, `f98bd9c`); the entry this change adds under the second heading states `f98bd9c`, so that list now names two pins. Update the headings or drop the pins from them.

## Questions for the author

- Which Barthel–Livné paper contains "Proposition 18"? Hu and Breuil–Paškūnas give Prop. 8 and Th. 19 to the Duke 1994 paper, which supports the README's attribution, but Colmez–Dospinescu–Nizioł's bibliography gives Prop. 8, Th. 19 and Prop. 18 to the 1995 J. Number Theory paper. Both Barthel–Livné papers are behind paywalls and were not read.

## Verified sound

Previous review: it read this same head and raised no finding, so there is nothing to repair. Its three small corrections and two format notes describe text that is unchanged; each was checked again against the text and the sources and is restated above.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.3.20 weight zero ⇒ inertia trivial | `M=W(k)/pⁿ`, `φ⁰=σ`; `k=F_p`, `φ⁰e=ae` | `W_n(k̄)^{σ=1}=ℤ/pⁿ`; `x^p=ax` has `p` solutions, Frobenius `x↦ax`, nontrivial for `a≠1` | holds; `G_K` may act | none |
| §R07.3.20 `W_n(k̄)↪S/pⁿS` | `Σp^m[u_m]`, `u_m∈k̄`; `[x]^m/p^m` | `v_R(u)=0<mp` forces `u_{−m}=0`; `v_R(x^m)=mp` matches §R07.3.6; lengths equal, so `N^{F=1}=U_S(M)` | holds | none |
| §R07.3.21 rank one, weight `i` | `i=0`; `p=2`; solve `f(ẽ)=tⁱu` | `Φ(tⁱu)=pⁱtⁱσ(u)`, so `σ(u)=λ̃u`, `u∈W(k̄)^×`; action `χ_pⁱ·(g(u)/u)`; `p=2` leaves `i=0` | holds | none |
| §R07.3.22 oriented splitting | `(j,i)=(0,1)`, `p=3`; unit `1+p`; `j=i` unipotent | `φ^j|_N=pφ^{j+1}=0`, `L=φ^j(M)` a line off `N`; `(1+pℤ_p)^p=1+p²ℤ_p∌1+p`; `(x,y)↦(x,x+y)` nonsplit | holds; controls true | none |
| §R07.3.22 against finite flat groups | `0→ℤ/p→G→μ_p→0` over `W(k)` | connected part maps isomorphically to `μ_p`: split, matching sub weight `0`, quotient weight `1` | consistent | none |
| §R07.4.15 formula, §R07.4.41 | `E=u−p`; `𝔖{1}⊗𝔖{−1}`; `ι₁` | `φ(E_r)=E_{r+1}/E` gives `E^{−1}`; product `1`; `φ(μ)^{−1}=ξ̃^{−1}μ^{−1}`, `θ̃(ξ̃)=Σζ_pⁱ=0` | pole along `E`; agrees with §R07.4.16 (`ℤ_p(2)` meromorphic) | none |
| §R07.4.41 `𝔖{n}`, `c_E` | `n=−1`; `n=0`; `e↦be` | `φ(e^∨)=c_E^{−1}Ee^∨`, cokernel `𝔖/E`, height 1 not 0; `c_E⁰=1`; `c_E↦φ(b)b^{−1}c_E` | holds | none |
| §R07.4.42, `p` odd | `W` trivial; Kummer class of `−p`; `K′` descent | `ω≠1`: both sides `𝔽`; `X^{G_K}=0`, `X^{G_{K∞}}≠0`; `K′∩K_∞=K` so `G_{K′}`, `G_{K∞}` generate `G_K` | holds; LLHLM Def. 7.2.9, Lemma 7.2.10(1) | none |
| §R07.4.42, `p=2` | `ψ` of odd order `>1` | kernel field odd degree; `[K′(π_n):K′]=2ⁿ` (`X^{2ⁿ}+2` Eisenstein); so `ψ|G_{K′∞}≠1`, `W^{G_{K′∞}}=0` | derivation holds | none |
| §R07.4.43 | `𝒢=μ_{pⁿ}×ℤ/pⁿ`; `𝒢=0`; `μ_p` | `L=ℤ_p(−1)⊕ℤ_p`, `M=L/pⁿL`; `L=0`; `ℤ_p(−1)↠ℤ/p(−1)`; weights `{−1,0}` with `HT(χ_p)=+1` | holds; NT Lemma 2.2 same argument | none |
| §R07.5.16 | `π′=I(σ)`; `π′=0`; `π′=T·I(σ)` | codim `0`; `Tᵐf` independent, infinite codim; CDN p. 20 states the same | holds; citation trail | C01 |
| §R07.5.17 | `σ` trivial, `λ=1`; `Sym^{p−1}`; `J=∅` | `St` sub, trivial quotient; `0→η→Π(p−1)→St⊗η→0`; `{s}ᶜ=∅` for one simple reflection, relations = constants | holds; BP p. 43, Hu p. 29 | none |
| §R07.5.18 | `Ind(χ⊗χ)`; central `ϖ`-scalar `≠1`; centres | contains `χ∘det`, infinite-dimensional; Serre weights of §R07.5.15 allow any `ϖ`-scalar, so twists are covered; `χ₁χ₂`, `χ²`, `χ²` | holds | none |
| §R07.6.11 | `ℚ₂(√2)`; `ℚ₃(ζ₉)`; tame; unramified | `2u=2+2+2`, `u=3`; `6u=6+3+3`, `u=2`; `u=#G_0/e=1`; `u=0`; `p∣eu`, `p∣e(p−1)c`, gap `≤p−1` | holds | none |
| §R07.6.12 | `n=1` Oort–Tate; `k[ε]/ε²`; supersingular `E[p]`; `k` imperfect | `ab=0≠w_p`; constant lift (`p=0`); `ker F_E` order `p`; `v_pC(pⁿ,s)=n−v_p(s)`; `W₂[p]=VW₂≠pW₂` if imperfect | holds | C02 |
| §R07.4.15 torsion proof (untouched) | `I=(u−p[a])`, `a∈k∖F_p` | `φ(I)=(u^p−p[a^p])`: `x^p=p[a^p]`, not `x^p∈{p[a]}` | sentence false; absolute-value argument holds | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R07.4.41 | PrismaticCohomologyPartII §3.8 | yes, on main | yes: `A{1}=lim I_r/I_r²` along divided transitions; `φ*I_r≃I^{−1}I_{r+1}` induces `φ*A{1}/φ*I_r≃I^{−1}A{1}/φ*I_r` | transversal prism; does not cite this roadmap back |
| §R07.4.42 (Check) | ProfiniteCohomology Layer 9 | yes | yes: Kummer isomorphism `K^×/K^{×n}≅H¹(Γ, μ_n)` | Check only |
| §R07.4.43 | AbelianSchemesAndArithmeticModuli §A4.5 `BarsottiTate.ofAbelian` | yes | yes: `A[p^∞]=(A[p^r])_r` of height `2g` | |
| §R07.5.17 | SmoothRepresentationsOfLocalGroups §SR.2.1 | yes | yes: unnormalised `Ind`, right translation, `SmoothRep.indFunctor` | |
| §R07.5.17 (Checks) | PadicLocalLanglandsForGL2Qp §§2.6–2.7 | yes | yes: `St=Ind(1⊗1)/1`; both exceptional sequences with their orientation | |
| §R07.5.18 | PadicLocalLanglandsForGL2Qp §2.9 | yes | yes: (iii) `I(σ)/(T)` not irreducible, supersingulars unclassified for `F≠ℚ_p` | |
| §R07.5.18 (Check) | PadicLocalLanglandsForGL2Qp §2.7 | yes | yes: the four classes of absolutely irreducibles | |
| §R07.6.11 | RamificationOfCompleteDiscretelyValuedFields §3a.1 | yes | yes: `#G_0=e` for separable residue extension; `G_0/G_1` of order prime to `p` | |
| Exact supplier contracts | PrismaticCohomologyPartII §3.8 | yes | yes, as above | |

- Source locators read against the text: 7. LLHLM23 Def. 7.2.9 and Lemma 7.2.10(1), p. 107 (LLHLM23 lines 4802–4808). Newton–Thorne Lemma 2.2, p. 7 (lines 315–329). Schröer Prop. 4.2, p. 15 (lines 668–679; C02). Hu pp. 16, 29, 30 (lines 974–976, 1669–1682, 1717; C01). Breuil–Paškūnas pp. 39–44 (lines 1553, 1564, 1699–1707). CDN23 §1.2.1 p. 14 and Prop. 1.17 proof, p. 20 (lines 543–547, 779, bibliography 2854–2857).
- Tau Ceti declarations opened at `f98bd9c`: 10. `TauCeti.Prism.breuilKisin`, `TauCeti.Prism.isTransversal_breuilKisin`, `TauCeti.Prismatic.BKTwist.Ir` (the product of `φ^s(I)A`, `s < r`), `TauCeti.iwahoriOne`, `TauCeti.SmoothRep.indFunctor`, `TauCeti.TitsSystem.generalizedSteinberg` (left translation on `G⧸P_J`), `TauCeti.TitsSystem.steinbergRelations_compl_singleton`, `Representation.compactInduction_eq_sum_translate_compactInductionOfSmooth`, `TauCeti.FilteredFrobeniusModule.concentrated`, `TauCeti.FilteredFrobeniusModule.prod`; each has the stated meaning.
- Cross-roadmap citations resolved: the 9 of the table, and the consumer sections of the new Downstream-consumers entries (BreuilKisinModules, EnriquesSurfacesAndIntegralNonexistence §8.2, LocalGaloisDeformationRingsPartII §3.8, ModularityAndLanglandsExtensionsPartII, SmallRamificationAndAbelianVarietyBaseCasesPartII), each of which cites the unit named. ModpRepresentationsOfGL2OverLocalFields keeps its tokens, as the description says. The source locators of the new units are those the consumers' READMEs give.
- Record: 7 layers at the merge base, none removed or retitled; 11 headings added at the ends of Layers R07.3–R07.6 with the next free ids (after R07.3.19, R07.4.40, R07.5.15, R07.6.10); of the 3 deleted lines, 2 are Dependencies lines extended by a sentence and the third is the corrected formula. No gap token and no record line in the added text.
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`). Elaboration of `Suggested.lean`, unchanged by this pull request: 7 `sorry` warnings, nothing else. No headline is added or touched, so the one-tactic probe was not rerun.
- Seeded sample: none of the 15 targets lies in a changed or affected passage; they were not re-read.
- The pull request's text against the folder: the eleven units, the corrected formula, the first citation of PrismaticCohomologyPartII and the kept tokens of ModpRepresentationsOfGL2OverLocalFields are all stated. Files changed outside the folder all lie in the roadmap folders named as this pull request's own.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicPeriodRings; none states any of the eleven new units. PrismaticCohomologyPartII owns the Breuil–Kisin twist of a transversal prism, and §R07.4.41 cites it; PadicLocalLanglandsForGL2Qp owns the `ℚ_p` classification, and §§R07.5.17–R07.5.18 cite it for `F = ℚ_p`. No open pull request drops an id this README cites, and none adds the same ids to this folder.

Source independence: changed passages only. 7 passages compared with 6 sources (§R07.4.42 with LLHLM23 Def. 7.2.9 and Lemma 7.2.10; §R07.4.43 with Newton–Thorne Lemma 2.2; §R07.6.12 with Schröer Prop. 4.2, by a different route; §R07.5.16 with CDN23 p. 20; §R07.5.17 with Hu p. 29; §R07.5.18 with Breuil–Paškūnas p. 44 and CDN23 §1.2.1), none shared beyond what the statements force. Largest share of the new locators: Barthel–Livné, 3 of 7, not readable. Contents not compared, since no layer is added, removed or reordered.

Research link: the README places the roadmap in finite flat group schemes and integral `p`-adic Hodge theory (Raynaud 1974, Fontaine–Laffaille 1982, Fontaine 1985, Kisin 2006). The new units are inputs used by Newton–Thorne 2021, Le–Le Hung–Levin–Morra 2023, Barthel–Livné 1994 and Schröer 2021. Rests on the README and the texts read.

## Not verifiable

- Barthel–Livné, Duke Math. J. 75 (1994) and J. Number Theory 55 (1995): both paywalled and not read. Proposition 18, Theorem 30, Theorems 33–34 and Corollary 36 were checked only through Hu, Breuil–Paškūnas and Colmez–Dospinescu–Nizioł, which disagree on which paper holds Prop. 8, Th. 19 and Prop. 18.
- LLHLM23 Lemma 7.2.10(1): the source proves it by reference to the proof of LLHLM18, Lemma 3.11, which was not read; the README states the odd-`p` case as resting on the source.
- Kisin 2006: recorded as uncertified; no changed passage cites it.
- Schröer 2021: read as arXiv:1906.04616v2 (the version of 4 January 2021), not from the author-page URL the README gives.
- The 15 seeded sample targets: untouched and unaffected, so not re-read.

## Source issues

- none

## For the human reviewers

- none
