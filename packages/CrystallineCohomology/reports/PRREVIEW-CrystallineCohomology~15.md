# Review of CrystallineCohomology (pull request #4801 at bd5c946)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 321 changed lines since `8767275`. The four new sections of Layer CR.5:log-algebra (log étale cancellation; Kato's structure theorem at a geometric point and at a point with a Zariski chart; log regularity on a chart and its generization; Tor-independence of log regular charts), the new supplier entry, the new consumer entry, the references and the pull request's text were read and recomputed; every statement and Check holds on the instances computed, and the readable locators (Abramovich–Temkin 2.3.9 and 2.3.11, Illusie Exposé VI §1.6, Nizioł 4.3, Illusie–Temkin Exposé VIII 3.4.3 and §3.4.5) support them. No finding. There are three small corrections (one in untouched text) and four format notes (two in untouched text); none blocks. One fact is left to the human reviewers: Kato's *Toric singularities* could not be read.

## C01 — The supplier contracts do not record what the four new sections consume

A reader who checks the contracts against the pinned libraries is misled twice.

The subsection *From Tau Ceti* (line 400) names its pin as `a91d3aa` and lists none of the Tau Ceti declarations on the *Needs:* lines of CR.5:log-algebra.8 and .9 (`TauCeti.exists_residueFieldSection`, `MvPowerSeries.eval₂_surjective`, `AddSubmonoid.FG.ringKrullDim_addMonoidAlgebra`, `TauCeti.ringKrullDim_eq_of_hasGoingDown_of_map_maximalIdeal_eq`, and the five `TauCeti.StrictHenselization.*` declarations). `TauCeti/RingTheory/StrictHenselization/Quotient.lean` does not exist at `a91d3aa`; all nine declarations exist at `f98bd9c`, the commit the repository pins.

The new entry for SchemeAndStackFoundations §0.12 (line 577) says "CR.5:log-algebra.9 uses it". *Kato's structure theorem at a point* in CR.5:log-algebra.8 uses it as well (its proof identifies `O_{X,x̄}` with the strict henselization of A, and §0.12 is on its *Needs:* line).

The smallest change: list the nine declarations under *From Tau Ceti* with the pin the repository uses, and write "CR.5:log-algebra.8 (at a point) and .9 use it".

## C02 — The description says SchemeAndStackFoundations §0.12 is "used in .9" only

The description's sentence on the new supplier reads "the étale local ring at a geometric point as the strict henselization of the Zariski local ring, used in .9". At this head §0.12 is also on the *Needs:* line of *Kato's structure theorem at a point* in CR.5:log-algebra.8. "used in .8 and .9" would be right. The rest of the description's account of this folder (four sections added, a supplier, a consumer, four references, nothing changed or renumbered) agrees with the head: 321 insertions, no deletion.

## C03 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, the citations of PadicPeriodRings §2.1 for `C_K` (lines 116, 505, 9530, 9554, 9568) should cite §1.1

On main, PadicPeriodRings §1.1 (*The Galois action on the completed algebraic closure*) constructs `PadicFieldCompletion`; §2.1 uses it and proves functoriality and the comparison with `ℂ_p`. A reader who follows the citation for the construction lands one layer late. No statement becomes false. Writing §1.1 in those places repairs it.

## N01 — *Log étale cancellation* (CR.5:log-algebra.7) is the only target of the layer without a source locator; its proof sketch is complete, and a locator for the statement would match the other targets.

## N02 — The opening paragraph of Layer CR.5:log-algebra (line 7604) lists the layer's contents and stops at semistable formal charts; naming the subjects of the four new sections would keep it a guide to the layer.

## N03 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, citation of *Crystalline cup products* (line 3062): the chapter name "Cohomology on Sites" is written twice.

## N04 — Untouched text: the overview bullet at line 119 says PadicPeriodRings owns its period carriers in "Layers 5–7"; on main its de Rham period rings are Layer 3, so "Layers 3 and 5–7" would be complete.

## Questions for the author

- Which part of Kato, *Toric singularities*, (6.1) gives the vanishing of `Tor_i` for every `i ≥ 1` stated in CR.5:log-algebra.10? Nizioł (proof of Proposition 4.3) cites (6.1)(iii) and Illusie–Temkin (§3.4.5) cite (6.1)(ii), both for `Tor₁`. The statement for every i is true (see the table), so nothing depends on the answer but the locator; Kato's paper is paywalled and the part number could not be checked.

## Previous findings

The previous review of this folder (at `cff639b`; the folder is unchanged since) had no finding. Its remarks:

- C01 (supplier contracts): not repaired; line 400 still names `a91d3aa` and line 577 still reads "CR.5:log-algebra.9 uses it". Restated as C01.
- C02 (the description did not mention the revision of CrystallineCohomology): repaired. The description now has the paragraph beginning "The pull request also revises CrystallineCohomology, a roadmap on main", and its validation sentence speaks of "the two roadmap folders". One clause remains, C02 above.
- C03 (PadicPeriodRings §2.1 → §1.1), untouched text: not repaired; restated as C03.
- N01, N02: not repaired; restated. N03 and N05 (untouched text): not repaired; restated as N03 and N04.
- N04 (pages of Bhatt–Morrow–Scholze Theorem 2.10, untouched text): not re-read this round and not restated.

## Verified sound

| Statement | Instances tried | Left side (computed) | Right side (computed / source) | Result; change |
| --- | --- | --- | --- | --- |
| Log étale cancellation (.7) | root covers, exponents n=2, m=3 over chart ℕ, 6 invertible | h∘g: base change along 1↦6 | g: exponent 3, 3 invertible, Kummer étale directly | Agree; none |
| .7 negative Check | h: 𝔸¹→Spec k, g origin, T=Spec k[ε] | g∘c sends x to 0 for every ring map k→k[ε], also non-k-linear ones | b sends x to ε≠0; lifts for h: x↦λε, not unique | Check true; none |
| Kato's structure theorem at x̄ (.8), mixed char. | ℤ_(p)^sh trivial log; (ℤ_(p), 1↦p) | ker(C(k)[[T]]→Â)=(p−T); ker(C(k)[[ℕ]]→Â)=(p−e¹); p∉ker | AT Lemma 2.3.9(2): θ≡p mod (M⁺,t), any such θ generates | Agree; none |
| .8, equal char. | xy=0 at 0 and at (a,0); cone ⟨(2,0),(1,1),(0,2)⟩ | k[[x,y]]; k[[ℕ]][[T]]; k[[u,v,w]]/(uw−v²), dim 2, emb. dim 3 | rank P^gp + n = 2+0; 1+1; 2+0 | Agree; none |
| .8, "Â contains a field" | char k=0; char k=p with p=0 in A; p≠0 | ℚ⊂A; 𝔽_p⊂A; no field in Â | Illusie VI §1.6 (i)/(ii): equal / unequal characteristic | Same dichotomy; none |
| .8 at a point: `M̄_x → M̄_x̄` | SNC chart ℕ² at origin of ℚ[x,y]; nodal cubic at o | ℕ²→ℕ² identity; ℕ→ℕ² diagonal | injective always; onto iff Zariski chart | Agree; hypothesis needed |
| .8 at a point, coefficient fields | 𝔽_p[s,t]_(t): 𝔽_p(s), 𝔽_p(s+t) in 𝔽_p(s)[[t]] | unique lift of s in second field is s+t≠s; both give k[[ℕ]]≅Â | "for every coefficient field" | Agree; none |
| .8 nodal cubic Check | f=y²−x²(x+1) in ℚ[x,y]_(x,y) | f irreducible (x²(x+1) not a square), f∈𝔪²; A/f not regular | 𝔪/𝔪² has dim 2, f contributes 0, so f and one element cannot generate | Check true; none |
| Chart criterion (.9) | k[x,y]_(x,y), ℕ², at (y) and at 𝔪 | (y): F=ℕe₁, quotient k(x), 1=0+1; 𝔪: 2=0+2 | rank(ℤ²/ℤe₁)=1; rank ℤ²=2 | Agree; none |
| Generization (.9) | chart 1↦xy at (x) and at 𝔪; P=0 | (x): k(y), 1=0+1, log regular; 𝔪: A/(xy) nodal, not regular | converse fails; P=0 is localization of regular rings | Agree; AT Thm 2.3.11 hypotheses = chart criterion at x |
| Generization, reduction step | P_F ≅ P_F^× ⊕ Q | P_F^×=F^gp, P_F/P_F^×=P/F sharp fs, gp free | Q→A chart, Q∖{0}→𝔪 | Sound; none |
| Tor-independence (.10), all i | Â=R/(θ), R=C(k)[[Q]][[T]] flat over ℤ[Q] | Tor_i=0 for i≥2; Tor₁=ker(θ on R/JR)=0, θ acts as p on free graded pieces | statement: Tor_i=0, i≥1 | True for every i; question on Kato part number |
| .10 Checks | 𝔽_p[t] vs ℤ[t]/p and ℤ[t]/t^m; k[t]/t² vs ℤ[t]/t | A[p]=A≠0; A[t^m]=0; (k[t]/t²)[t]=tA≠0 | dim 0 ≠ 0+1, not log regular | Checks true; none |
| .10 reduction | I∩F≠∅; I∩F=∅ | ℤ[P_F]⊗ℤ[P]/I = 0; = ℤ[P_F]/(I+P_F), I+P_F=P_F^×⊕J | flat base change along ℤ[P]→ℤ[P_F]←ℤ[Q] | Sound; none |
| SchemeAndStackFoundations §0.12 (line 577) | main | target *Scheme.isHenselization_strictLocalRing* present in §0.12 | cited for .9; used by .8 at a point too | Resolves; C01 |
| From Tau Ceti pin | `a91d3aa` vs `f98bd9c` | `StrictHenselization/Quotient.lean` absent at `a91d3aa` | present at `f98bd9c` (repository pin) | C01 |
| ToroidalEmbeddings consumer entry | its 4.4, 5.3, 9.1, 9.2 at this head | cite .7; .10; .8 and .9; .8 | consumer entry says the same | Agree; none |
| `exists_frobenius_block_basis` (unchanged) | slope 1/2 | b₀↦b₁↦p·b₀, F²=p | slope 1/2 | Stands |
| `PhiNModule.N_pow_finrank_eq_zero` (unchanged) | rank 1, φv=p^a v, Nv=cv | Nφ=pφN gives c=pσ(c), v(c)=v(c)+1 | c=0, N¹=0 | Stands |

- Source locators checked against the text: 8 (Abramovich–Temkin arXiv:1407.2629v4 §2.3.8, Lemma 2.3.9, §2.3.10, Theorem 2.3.11, AT lines 324–366; Illusie Exposé VI §1.6, ILO12 lines 3100–3110; Illusie–Temkin Exposé VIII Lemma 3.4.3 and §3.4.5, ILO12 lines 4913–4934; Nizioł Proposition 4.3 and its proof, lines 518–553). None of the 15 seeded targets lies in a changed or affected passage; no README locator is flagged as unverified.
- Library declarations opened at the pins: 11 (Tau Ceti `exists_residueFieldSection` in `RingTheory/LocalRing/CoefficientField.lean`, `MvPowerSeries.eval₂_surjective` in `RingTheory/MvPowerSeries/Evaluation/Basic.lean`, `AddSubmonoid.FG.ringKrullDim_addMonoidAlgebra`, `ringKrullDim_eq_of_hasGoingDown_of_map_maximalIdeal_eq`, `StrictHenselization.indEtale`, `isNoetherianRing`, `maximalIdeal_eq_map`, `quotientAlgEquiv`, `isRegularLocalRing_iff`; Mathlib `Algebra.HasGoingDown.of_flat`, `AlgebraicGeometry.UniversallyOpen.of_flat`), all present under the cited names.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §0.12 on main; ToroidalEmbeddings 4.4, 5.3, 9.1, 9.2 at this head; PadicPeriodRings §§1.1, 2.1, Layer 3 on main. The targets of this README the new text cites (*Étale log structures*, *Characteristic monoids*, *Integral*, *Fine* and *Saturated monoids*, *Log charts*, *Log smooth morphisms*, *Kummer étale morphisms*, *Divisorial log structures*, *Log regular schemes*) exist and say what is used.
- Record: against `8767275`, 0 headings, layers or Lean declarations removed or retitled; 4 sections added; no deletion.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. No path changed outside the two roadmap folders of the pull request.
- Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: two warnings, both `declaration uses sorry` (lines 49 and 82). The file is unchanged against the merge base; the elaborated signatures show no lost binder.
- Overlaps: eight other open pull requests change this roadmap and each merges cleanly with this head; no cited id is dropped, no second copy. The open WeakFactorizationOfBirationalMaps declares a gap on CrystallineCohomology for Kato's completed local structure, which CR.5:log-algebra.8 states.
- Downstream use: ToroidalEmbeddings 9.1, log regular pair ⇒ formal-local toric description, 4 clauses: log regular pair → CR.5:log-algebra.4; `P = M̄_x̄` fs and sharp → .8 first bullet; `Â ≅ k[[P]][[T]]` → .8 equal-characteristic bullet; log regular at every point → .9 generization.

Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. Among the roadmaps on main that mention log regularity (also AdicCoefficientsAndComparisonsPartII, EtaleDualityAndPerverseSheavesPartII), none states log étale cancellation, Kato's structure theorem, generization or Tor-independence; they cite CR.5:log-algebra.4. Owner of the four objects: CrystallineCohomology.

Source independence: changed passages only; 6 passages compared with 3 sources (the two statements and the proof sketch of .8 with Abramovich–Temkin Lemma 2.3.9 and Illusie VI §1.6; the generization and its proof sketch with Abramovich–Temkin §2.3.10 and Theorem 2.3.11; the Tor statement with Nizioł 4.3 and Illusie–Temkin 3.4.3), none shared beyond forced formulas; largest share in the changed passages Kato 1994 and Abramovich–Temkin, 4 each of 12 locators, Kato not readable; contents not compared, since no layer is added, removed or reordered.

Research link: CR.5:log-algebra.8–10 are Kato's toric singularities (Kato 1994), used by Nizioł's log blow-ups (2006), Illusie–Temkin's proof of Gabber's modification theorem (2014) and Abramovich–Temkin's torification (2017); the roadmap's purpose is Hyodo–Kato theory. Rests on the README and on Abramovich–Temkin and the Gabber volume as read.

## Not verifiable

- Kato, *Toric singularities* (Amer. J. Math. 116, 1994), (3.2), (6.1), (7.1): paywalled, no legal copy found. The numbers (3.2), (7.1) and (6.1) are corroborated by Abramovich–Temkin §§2.3.8–2.3.10, Illusie VI §1.6, Nizioł 4.3 and Illusie–Temkin §3.4.5.
- The printed page ranges of Exposés VI and VIII in Astérisque 363–364: only arXiv:1207.3648v1 was read; its section numbers agree with those cited.
- The earlier format note on the pages of Bhatt–Morrow–Scholze Theorem 2.10 (untouched text) was not re-read.

## Source issues

- **Gap** in Kato 1994 at Proposition (7.1): the source's argument that log regularity passes to generizations is reported insufficient by Abramovich–Temkin §2.3.10, after Gabber (Kato's text not read); it should be completed as in Gabber–Ramero Theorem 9.5.47 or Ogus Theorem IV.3.6.2; affects the proof; corrected in print at Abramovich–Temkin, Theorem 2.3.11.

## For the human reviewers

- Kato, *Toric singularities* (1994), carries 4 of the 12 locators of the new sections and could not be read legally; wording and locators there were checked only through Abramovich–Temkin, Illusie, Nizioł and Illusie–Temkin.
