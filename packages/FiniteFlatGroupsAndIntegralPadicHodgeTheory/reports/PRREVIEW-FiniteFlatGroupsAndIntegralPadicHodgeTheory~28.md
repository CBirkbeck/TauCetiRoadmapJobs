# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 499 changed lines since `e63e000`. Accepted, with no finding: the eleven new units, the corrected Frobenius of the Breuil–Kisin twist in §R07.4.15 and the added list entries were checked statement by statement (degenerate cases, every Check recomputed, the derivations of §§R07.3.20–R07.3.22, R07.4.41, R07.4.42 at `p = 2`, R07.6.11 and R07.6.12 followed step by step); every supplier section and Tau Ceti declaration they name resolves, and the source locators read support the statements. Three small corrections remain (where Barthel–Livné's Proposition 18 is numbered, Schröer's hypothesis, and one sentence of the untouched torsion proof of §R07.4.15), with two format notes, none blocking; nothing is left for a human to decide.

## C01 — The Barthel–Livné reference entry credits Hu and Breuil–Paškūnas with a number neither of them cites

§R07.5.16 rests entirely on "Barthel–Livné 1994, Proposition 18" (line 8186). The reference entry (line 9751) says the numbering is as Hu (pp. 16, 29 of arXiv:0904.3991v3) and Breuil–Paškūnas (pp. 43–44) cite it, so a reader who checks the number there will not find it. Hu cites Barthel–Livné's Theorems 33–34 on p. 16, Theorems 30, 33 and 34 on p. 29, and Corollary 36 on p. 30. Breuil–Paškūnas cite Theorem 30 on p. 43, and Corollary 36 with Theorem 30 on p. 44. Neither text cites a Proposition 18 anywhere: their citations of Barthel–Livné are Propositions 1, 4, 8 and 14, Lemmas 2–3, Theorems 19, 25, 30, 33 and 34, and Corollary 36.

The statement exactly as §R07.5.16 gives it (`(π′)^{I₁}` of finite codimension in `I(σ)^{I₁}`) is cited as "prop. 18" in Colmez–Dospinescu–Nizioł 2023, proof of Proposition 1.17, p. 20 (arXiv:2204.11214v2). But that text's bibliography puts the number in the other Barthel–Livné paper, *Modular representations of GL₂ of a local field: the ordinary, unramified case*, J. Number Theory 55 (1995). The same text also assigns Prop. 8 and Th. 19 to the 1995 paper (p. 14), whereas Breuil–Paškūnas and Hu give those numbers to the Duke paper. The fix is to name Colmez–Dospinescu–Nizioł 2023, Proposition 1.17, proof, p. 20 as where Proposition 18 is cited, and say which of the two Barthel–Livné papers it belongs to. Hu's citation of Corollary 36 is on p. 30, not p. 29; Breuil–Paškūnas p. 44 already covers it.

## C02 — Schröer's Proposition 4.2 is stated over a perfect field, not only an algebraically closed one

The closing parenthesis of the proof sketch of §R07.6.12 (lines 8953–8954) says that Schröer proves the result "for local `L` over an algebraically closed field". A reader will therefore take the source to be narrower than this unit, but it is not. In the revised version of 4 January 2021 (arXiv:1906.04616v2, the 34-page manuscript the references cite), Proposition 4.2 (pp. 15–16) is stated in the setting fixed just before it: `k` a perfect field, `L` local, `L = L_mult × U`, and `U` containing `α_{pⁿ}` as a direct summand. Its conclusion is that `L` does not lift to `W₂`. Replace "over an algebraically closed field" by "over a perfect field".

## C03 — Untouched text: §R07.4.15, the torsion proof forgets that base change along `φ` twists the coefficients

This one is for a separate pull request: the sentence is not part of this change, and nothing in this change depends on it. The proof sketch of §R07.4.15 (line 5865) says that the zero sets of `𝔖/I` and `𝔖/φ*I` satisfy `Z′ = {x : x^p ∈ Z}` off the roots of `E`. But `φ(f)(u) = f^σ(u^p)`, so `Z′` consists of the `x` with `x^p` in the zero set of the `σ`-twisted ideal. For `I = (u − p[a])` with `a ∈ k ∖ F_p`, `φ(I) = (u^p − p[a^p])`, whose roots satisfy `x^p = p[a^p]`, not `x^p ∈ Z = {p[a]}`. The argument survives, because it uses only absolute values, and `σ` preserves them. The fix is to write `Z′ = {x : x^p ∈ Z^σ}`, with `Z^σ` the zero set of `I^σ` (which has the same absolute values as `Z`), and run the maximal-absolute-value step on absolute values. The pull request's description already points this out.

## N01 — Several Checks of the new units cite sections that their `*Needs:*` lines do not list

Examples: in §R07.4.42, §R07.1.26 and ProfiniteCohomology Layer 9 (line 7306); in §R07.6.12, §§R07.1.34 and R07.6.1 (lines 8960, 8968); in §R07.3.22, §§R07.5.6, R07.3.18 and R07.3.20; in §R07.5.17, PadicLocalLanglandsForGL2Qp §§2.6–2.7. Either add them, or mark them as used by the Checks only.

## N02 — Untouched text: the library-contract headings still name older pins

`### From Mathlib (pinned at 1b1ccf4)` and `### From Tau Ceti (pinned at 2fd255d)` (lines 9305, 9330) name older revisions than the repository's pins (`9a422c5`, `f98bd9c`). The entry this change adds under the second heading states `f98bd9c`, so the list now names two pins. Update the headings, or drop the pins from them.

## Questions for the author

- Which Barthel–Livné paper contains "Proposition 18": the Duke 1994 paper, or the 1995 J. Number Theory paper that Colmez–Dospinescu–Nizioł's bibliography names? Neither paper could be read legally (both are behind paywalls), so the number was checked only through the three texts that cite Barthel–Livné.

## Verified sound

Previous review: it read another pull request's head and raised no finding, so there is nothing to repair. Its six small corrections and its format note still stand in untouched text (lines 990, 1069, 1114, 1123, 4548, 9514) and are not repeated here.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.3.20 weight zero ⇒ inertia trivial | `M=W(k)/pⁿ`, `φ⁰=σ`; `k=F_p`, `φ⁰e=ae`; unipotent `F_p²` | `ℤ/pⁿ` trivial; line `x^p=ax`, Frobenius `↦a`; `(x,y)↦(x,x+y)`; inertia trivial in all | holds; `G_K` itself may act | none |
| §R07.3.20 `W_n(k̄)↪S/pⁿS` | `Σp^m[u_m]`, `u_m∈k̄` | `v_R(u)=0<mp` forces `u_{−m}=0`; so `W(k̄)∩pⁿS=pⁿW(k̄)`; lengths `Σa=length M` both sides | holds | none |
| §R07.3.21 rank one, weight `i` | `i=0`; `n=1`, `k=k̄`; `p=2` | `D⟨i⟩`: `Φ=λ̃σ`, jump `0` (Conventions twist); rescale `c^{p−1}λ=1` gives `M(1;i)`; `p=2` allows `i=0` only | holds | none |
| §R07.3.22 oriented splitting | `(j,i)=(0,1)`, `p=3`; Kummer `1+p`; `j=i` unipotent | `Fil^a` forced, `φ^a=0` off `j,i`, `M=N⊕φ^j(M)`; `1+p∉ℚ_p^{×p}`: nonsplit, `j>i`; `j=i` nonsplit | holds; both controls true | none |
| §R07.3.22 against finite flat groups | `0→ℤ/p→G→μ_p→0` over `W(k)` | `G⁰` has order `p`, maps isomorphically onto `μ_p`: split, matching `j=0<i=1` | consistent | none |
| §R07.4.15 formula, §R07.4.41 | `E=u−p`; `𝔖{1}⊗𝔖{−1}`; `ι₁` base change | `φ(E_r)=E_{r+1}/E` ⇒ `E^{−1}`; product `=1`; `φ(μ)^{−1}=ξ̃^{−1}μ^{−1}`, `θ̃(ξ̃)=Σζ_p^i=0` | pole along `E`; old formula gives a zero | none |
| §R07.4.41 `𝔖{n}`, unit `c_E` | `n=−1`; `n=0`; base change `e↦be` | `φ(e^∨)=c_E^{−1}Ee^∨`, cokernel `𝔖/E`, height 1 not 0; `c_E⁰=1`; `c_E↦φ(b)b^{−1}c_E` | holds | none |
| §R07.4.42, `p` odd | `W` trivial; Kummer class of `−p` | `ω≠1` ⇒ hypothesis holds, both sides `𝔽`; `X^{G_K}=0`, `π_1∈K_∞` ⇒ `X^{G_{K∞}}≠0` | holds; matches LLHLM Def. 7.2.9, Lemma 7.2.10(1) | none |
| §R07.4.42, `p=2` | character `ψ` of odd order | kernel field has odd degree `>1`; `[K′(π_n):K′]=2ⁿ` (`X^{2ⁿ}+2` Eisenstein) ⇒ `ψ|G_{K′∞}≠1` | derivation holds | none |
| §R07.4.43 | `𝒢=μ_{pⁿ}×ℤ/pⁿ`; `𝒢=0`; `μ_p` | `L=ℤ_p(−1)⊕ℤ_p`, `M=L/pⁿL`; `L=0`; `ℤ_p(−1)↠ℤ/p(−1)`; `ℚ_p/ℤ_p` injective gives the surjection | holds; HT weights `{−1,0}` | none |
| §R07.5.16 | `π′=I(σ)`; `π′=0`; `π′=T·I(σ)` | codim `0`; `Tᵐf` independent (free over `F̄_p[T]`) ⇒ infinite codim; matches CDN p. 20 wording | holds; number's source | C01 |
| §R07.5.17 | `σ` trivial, `λ=1`; `Sym^{p−1}`, `F=ℚ_p` | `St` sub, trivial quotient; `0→η∘det→Π(p−1)→St⊗η→0` (PadicLocalLanglandsForGL2Qp §2.7) | holds; BP p. 43, Hu p. 29 | none |
| §R07.5.18 | `Ind(χ⊗χ)`; central characters | contains `χ∘det`, infinite-dimensional; `Z` acts by `χ₁χ₂`, `χ²`, `χ²` | holds; BP Cor. 6.9 proof, same list | none |
| §R07.6.11 | `ℚ₂(√2)`; `ℚ₃(ζ₉)`; tame | `i_G=3`, `2u=6`, `u=3`; `6u=6+3+3`, `u=2`; `u=#G_0/e=1` | holds; `p∣e(p−1)u`, `p∣e(p−1)c`, gap `≤p−1` | none |
| §R07.6.12 | `n=1` via Oort–Tate; `k[ε]/ε²`; supersingular `E[p]` | `ab∈p²W₂=0≠w_p`; constant lift exists (`p=0`); `α_p²` killed by `F` but `#ker F_E=p` | holds; `v_p C(pⁿ,s)=n−v_p(s)` | C02 |
| §R07.4.15 torsion proof (untouched) | `I=(u−p[a])`, `a∈k∖F_p` | `φ(I)=(u^p−p[a^p])`: `x^p=p[a^p]`, not `x^p∈{p[a]}` | sentence false; absolute-value argument holds | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R07.4.41 | PrismaticCohomologyPartII §3.8 | yes, on main | yes: `A{1}=lim I_r/I_r²`, divided transitions, `φ*I_r≅I^{−1}I_{r+1}` and the projection isomorphisms | transversal prism; `(𝔖,E𝔖)` is one |
| §R07.4.42 (Check) | ProfiniteCohomology Layer 9 | yes | yes: Kummer isomorphism `K^×/K^{×n}≅H¹` | Check only |
| §R07.4.43 | AbelianSchemesAndArithmeticModuli §A4.5 `BarsottiTate.ofAbelian` | yes | yes: `A[p^∞]` of height `2g` | |
| §R07.5.17 | SmoothRepresentationsOfLocalGroups §SR.2.1 | yes | yes: unnormalised `Ind`, right translation, `SmoothRep.indFunctor` | |
| §R07.5.17 (Checks) | PadicLocalLanglandsForGL2Qp §§2.6–2.7 | yes | yes: `St=Ind(1⊗1)/1`; `Π(p−1,λ,χ)` has the character as sub | |
| §R07.5.18 | PadicLocalLanglandsForGL2Qp §2.9 | yes | yes: (iii) `I(σ)/(T)` reducible, supersingulars unclassified for `F≠ℚ_p` | |
| §R07.5.18 (Check) | PadicLocalLanglandsForGL2Qp §2.7 | yes | yes: the four classes of absolutely irreducibles | |
| §R07.6.11 | RamificationOfCompleteDiscretelyValuedFields §3a.1 | yes | yes: `#G_0=e`, `G_1` the Sylow `p`-subgroup of `G_0` | separable residue extension |
| Exact supplier contracts | PrismaticCohomologyPartII §3.8 | yes | yes, as above | does not cite this roadmap back |

- Source locators checked against the text: 6. LLHLM Def. 7.2.9 and Lemma 7.2.10(1), p. 107 (LLHLM2023 lines 4802–4808). Newton–Thorne Lemma 2.2, p. 7 (lines 315–329). Schröer Prop. 4.2, pp. 15–16 (lines 668–718; C02). Hu pp. 16, 29, 30 (lines 974–976, 1669–1718). Breuil–Paškūnas pp. 43–44 (lines 1699–1707). CDN Prop. 1.17 proof, p. 20 (line 779; C01).
- Tau Ceti declarations opened at `f98bd9c`: 11. `TauCeti.Prism.breuilKisin`, `TauCeti.Prism.isTransversal_breuilKisin`, `TauCeti.Prismatic.BKTwist.Ir`, `TauCeti.iwahoriOne` (upper unitriangular modulo the maximal ideal), `TauCeti.SmoothRep.indFunctor` (right translation), `TauCeti.TitsSystem.generalizedSteinberg` (left translation on `G⧸P_J`), `TauCeti.TitsSystem.steinbergRelations_compl_singleton` (relations = constants), `Representation.compactInduction_eq_sum_translate_compactInductionOfSmooth`, `TauCeti.FilteredFrobeniusModule.concentrated`, `TauCeti.FilteredFrobeniusModule.prod`; all with the stated meaning.
- Cross-roadmap citations resolved: the 9 in the table, plus the 6 consumer sections named in the new Downstream-consumers entries. Those are BreuilKisinModules §1.2, EnriquesSurfacesAndIntegralNonexistence §8.2, LocalGaloisDeformationRingsPartII §3.8, ModularityAndLanglandsExtensionsPartII §§9.2 and 12.2, and SmallRamificationAndAbelianVarietyBaseCasesPartII §§1.7, 2.3, 2.5 and 2.6; each cites the unit named. ModpRepresentationsOfGL2OverLocalFields keeps its gap tokens, as the description says.
- Record: the merge base has 7 layers, and none is removed or retitled. The 11 added headings take the next free ids (R07.3.20, R07.4.41, R07.5.16, R07.6.11 onward), none of which the merge-base README mentions. Of the 3 deleted lines, 2 are list lines extended by a sentence; the third is the corrected formula.
- Dependency check: `depcheck: 30 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. PrismaticCohomologyPartII cites nothing of this roadmap, and its suppliers mention it only in their consumer lists.
- Automatic checks: all passed (one note on the bare `import Mathlib`). Elaboration of `Suggested.lean`, which is unchanged: 7 `sorry` warnings, nothing else. No headline is added or touched, so the one-tactic probe was not rerun.
- Seeded sample: none of the 15 targets lies in a changed or affected passage. §R07.4.43 uses the crystalline comparison of §R07.4.19, not its "Integral Tate-module pairing". The sample was not re-read.
- Files changed outside the folder: all of them are in roadmap folders named as this pull request's own.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicPeriodRings; none of them states any of the eleven new units. PrismaticCohomologyPartII owns the Breuil–Kisin twist of a general transversal prism, and §R07.4.41 cites it rather than restating it. BreuilKisinModules, LocalGaloisDeformationRingsPartII, ModularityAndLanglandsExtensionsPartII, SmallRamificationAndAbelianVarietyBaseCasesPartII and EnriquesSurfacesAndIntegralNonexistence consume the new units. No open pull request drops an id this README cites, and none adds the same ids to it.

Source independence: changed passages only. 7 passages were compared with 6 sources: §R07.4.42 with LLHLM Lemma 7.2.10; §R07.4.43 (iii) with Newton–Thorne Lemma 2.2; §R07.6.12 (statement and proof) with Schröer Prop. 4.2, by a different route; §R07.5.16 with CDN p. 20; §R07.5.17 (ii) with Hu p. 29; §R07.5.18 with Breuil–Paškūnas p. 44 and CDN §1.2.1. None shares wording beyond what the statements force. Among the new locators, Barthel–Livné has the largest share (3 of 7). Contents were not compared, since no layer is added, removed or reordered.

Research link: the README places the roadmap in finite flat group schemes and integral `p`-adic Hodge theory (Raynaud 1974, Fontaine–Laffaille 1982, Fontaine 1985, Kisin 2006). The new units are the inputs that Newton–Thorne 2021 (symmetric power lifting), Le–Le Hung–Levin–Morra 2023 (local models), Barthel–Livné's mod-`p` classification and Schröer 2021 (Enriques surfaces) use. This rests on the README and the texts read.

## Not verifiable

- Barthel–Livné, Duke Math. J. 75 (1994), and J. Number Theory 55 (1995): both paywalled, so not read. Their numbers were checked only through Hu, Breuil–Paškūnas and Colmez–Dospinescu–Nizioł, which disagree on which paper Props. 8 and 18 and Th. 19 belong to.
- LLHLM Lemma 7.2.10(1): the source proves it by reference to the proof of LLHLM18, Lemma 3.11, which was not read. The README states it for odd `p` only, as resting on the source.
- Kisin 2006: recorded as uncertified; no changed passage cites it.
- Schröer 2021: the sources service refused the author-page URL the README gives, because the URL spells the name `schroeer`. The same revised version (4 January 2021, 34 pp.) was read on arXiv as 1906.04616v2.
- The 15 seeded sample targets: untouched and unaffected, so not re-read.

## Source issues

- none

## For the human reviewers

- none
