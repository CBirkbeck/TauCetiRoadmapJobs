# Review of CrystallineCohomology (pull request #4801 at cff639b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 321 changed lines since `8767275`. This round read the four new sections of Layer CR.5:log-algebra (log étale cancellation; Kato's structure theorem at a geometric point and at a point with a Zariski chart; log regularity on a chart and its generization; Tor-independence of log regular charts), the new supplier entry for SchemeAndStackFoundations §0.12, the new consumer entry, the new references and the pull request's text. Every new statement and Check holds on the instances computed, and the locators that can be read legally support them: Abramovich–Temkin Lemma 2.3.9 and Theorem 2.3.11, Illusie Exposé VI §1.6, Nizioł Proposition 4.3, Illusie–Temkin Exposé VIII Lemma 3.4.3 and §3.4.5. No finding. There are three small corrections, one of them in untouched text, and five format notes, three of them in untouched text; none blocks. One fact is noted for the human reviewers: Kato's *Toric singularities*, which carries the most locators in the new text, could not be read.

## C01 — The supplier contracts do not record what the four new sections consume

A reader who checks the contracts against the pinned libraries is misled about which Tau Ceti commit the new sections need, and about which of them use SchemeAndStackFoundations §0.12.

- **From Tau Ceti.** This subsection names its pin as `a91d3aa`. It lists none of the Tau Ceti declarations that the *Needs:* lines of CR.5:log-algebra.8 and .9 now use (`TauCeti.exists_residueFieldSection`, `MvPowerSeries.eval₂_surjective`, `AddSubmonoid.FG.ringKrullDim_addMonoidAlgebra`, `TauCeti.ringKrullDim_eq_of_hasGoingDown_of_map_maximalIdeal_eq` and the five `TauCeti.StrictHenselization.*` lemmas). The files that hold them (for example `TauCeti/RingTheory/StrictHenselization/Quotient.lean` and `TauCeti/RingTheory/LocalRing/CoefficientField.lean`) do not exist at `a91d3aa`. They do exist at the Tau Ceti commit the repository pins, `f98bd9c`.
- **SchemeAndStackFoundations §0.12.** The new entry (line 577) says that "CR.5:log-algebra.9 uses it". The proof of *Kato's structure theorem at a point* in CR.5:log-algebra.8 uses it as well: it identifies the strict local ring with the strict henselization of the Zariski local ring, and §0.12 appears on that item's *Needs:* line.

A fix would list these declarations under *From Tau Ceti*, with the pin the repository uses, and would read "CR.5:log-algebra.8 (at a point) and .9 use it".

## C02 — The description does not say that the pull request revises CrystallineCohomology

A reader of the description learns only that a new roadmap is added. The text describes only `TauCetiRoadmap/ToroidalEmbeddings` ("Roadmap folder `TauCetiRoadmap/ToroidalEmbeddings` (README, `Suggested.lean`, `metadata.toml`)"), and its validation sentence states that the pull request changes no file outside that folder. At this head the pull request also changes `TauCetiRoadmap/CrystallineCohomology/README.md` (321 lines added, none removed). That change consists of four new sections CR.5:log-algebra.7–10 in Layer CR.5:log-algebra, a new supplier (SchemeAndStackFoundations §0.12, in the supplier contracts and in the layer's Dependencies), a ToroidalEmbeddings entry under Downstream consumers, and four references. No section, layer or Lean declaration of CrystallineCohomology is removed or renumbered.

A sentence such as the following would be right: "It also revises CrystallineCohomology on main: 321 added lines and no line removed. They add Layer CR.5:log-algebra §§7–10 (log étale cancellation; Kato's structure theorem for completed local rings of log regular schemes, also at a point with a Zariski chart; log regularity on a chart and its generization; Tor-independence of log regular charts), SchemeAndStackFoundations §0.12 as a supplier, and ToroidalEmbeddings as a consumer. Nothing is removed or renumbered." The validation sentence would then say that the change outside the ToroidalEmbeddings folder is this one file.

## C03 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, the five citations of PadicPeriodRings §2.1 for `C_K` (lines 116, 505, 9530, 9554, 9568) should cite §1.1

On main, PadicPeriodRings §1.1 is the section that constructs `PadicFieldCompletion`, the valued completion `C_K` of a normed algebraic closure. §2.1 uses it and proves functoriality and the comparison with `ℂ_p`. A reader following the citation therefore lands on the wrong section. Nothing stated becomes false, since §2.1 needs §1.1. The fix is to write §1.1 in those five places. This remark is carried over from the previous review and is not repaired.

## N01 — *Log étale cancellation* (CR.5:log-algebra.7, line 8454) is the only target of the layer without a source locator. Its proof sketch is complete, but a textbook locator for the statement would match the rest of the layer.

## N02 — The opening paragraph of Layer CR.5:log-algebra (line 7604) lists the layer's contents and stops at semistable formal charts. Adding "log étale cancellation, Kato's structure theorem for completed local rings, generization of log regularity and Tor-independence" would keep it a guide to the new sections.

## N03 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, citation of *Crystalline cup products* (line 3062): the chapter name "Cohomology on Sites" is written twice.

## N04 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, *Crystalline Leray spectral sequence* (line 3351): "proof of Theorem 2.10, pp.17–19" should read pp.16–17. In the linked copy of Bhatt–Morrow–Scholze, Theorem 2.10 and the start of its proof are on printed p.16, the proof ends on p.17, Lemma 2.12 (used in that proof) runs over pp.17–18, and p.19 opens §3.

## N05 — Untouched text: the overview bullet (line 119) says that PadicPeriodRings owns its period carriers in "Layers 5–7". On main, its de Rham period rings are Layer 3, so "Layers 3 and 5–7" would be complete.

## Questions for the author

- Which part of Kato, *Toric singularities*, (6.1) states the vanishing of `Tor_i` for every `i ≥ 1` cited in CR.5:log-algebra.10? Nizioł (proof of Proposition 4.3) cites (6.1)(iii), and Illusie–Temkin (Lemma 3.4.3, §3.4.5) cite (6.1)(ii), both for `Tor₁` only. The statement for every `i` is true: on the completed local presentation, multiplication by θ is injective on `B/IB`, since `B/IB` is the completion of a module free over `C(k)` and θ's leading term `≡ p` is a nonzerodivisor on the graded pieces. Kato's paper sits behind a paywall, so the part number could not be checked.

## Previous findings

The previous review of this folder belonged to another pull request on this roadmap. It had no finding. Its remarks, all in text that this change does not touch or affect:

- C01 (PadicPeriodRings §2.1 → §1.1): not repaired. Lines 116, 505, 9530, 9554 and 9568 still cite §2.1. Restated as C03.
- N01 ("Cohomology on Sites, Cohomology on Sites"): not repaired; line 3062. Restated as N03.
- N02 (BMS pages): not repaired; line 3351 still reads "pp.17–19". Re-read this round and restated with the pages as N04.
- N03 ("Layers 5–7"): not repaired; line 119. Restated as N05.

## Verified sound

| Statement | Instances tried | Left side (computed) | Right side (computed / source) | Result; change |
| --- | --- | --- | --- | --- |
| Log étale cancellation (.7) | root covers n=2, m=3 over S with chart ℕ, 6 invertible | h∘g = root cover of exponent 6 (base change along 1↦2 then 1↦3) | g = root cover of exponent 3; 3 invertible, so Kummer étale directly | Agree; none |
| Log étale cancellation, negative Check (.7) | h: 𝔸¹_k→Spec k, g = origin, T = Spec k[ε] | lifts of the origin for h: x↦λε, λ∈k, so not unique | g∘c is x↦0 ≠ ε for every c; g is not log étale | Check true; none |
| Kato's structure theorem at x̄ (.8), mixed characteristic | ℤ_(p)^sh with trivial log; (ℤ_(p), 1↦p); ℤ₂[[x,y]]/(xy−2) with ℕ² | ker(C(k)[[T]]→Â) = (p−T); ker(C(k)[[e]]→Â) = (p−e) | AT L2.3.9(2): θ ≡ p, any such θ generates; 2−e₁e₂ ≡ 2 | Agree; none |
| Kato's structure theorem at x̄ (.8), equal characteristic | xy=0 at 0 and (a,0); A₁ cone ⟨(2,0),(1,1),(0,2)⟩ | Â = k[[ℕ²]]; k[[ℕ]][[T₁]]; k[[u,v,w]]/(uw−v²): dim 2, embedding dim 3 | rank P^gp + n: 2+0; 1+1; 2+0 | Agree; none |
| Kato's structure theorem at a point (.8) | ℚ[x,y] at 0; ℤ_(p) at p; 𝔽_p[s,t] at (t) | coefficient fields ℚ; ℤ_p = C(𝔽_p); 𝔽_p(s) ≠ 𝔽_p(s+t) | k(x) not separably closed; both maps k[[ℕ]]→Â are isomorphisms | Agree; none |
| Zariski chart needed (.8) | nodal cubic y²−x²(x+1) at o | M̄_o = ℕ (f prime in a UFD), M̄_ō = ℕ²; diagonal map | with P = ℕ: A/fA not regular, but 2 = 1 + 1 holds | Check true; none |
| Chart criterion (.9) | k[x,y]_(x,y) with ℕ² at (y); generic point | (y): F = ℕe₁, quotient k(x), dim 1 | 0 + rank(ℤ²/ℤe₁) = 1; generic: 0 = 0 + 0 | Agree; none |
| Generization (.9) | chart ℕ, 1↦xy; trivial log | at (x): k(y), 1 = 0+1; at closed point A/(xy) is nodal | the converse fails; P=0 gives Serre's localization of regularity | Agree; AT Thm 2.3.11 hypotheses match |
| Tor-independence (.10) | 𝔽_p[t], 1↦t, I = m+ℕ; k[t]/(t²) | Tor₁(A, ℤ[t]/p) = A ≠ 0; Tor₁ against t^m vanishes (t^m injective) | k[t]/t²: Tor₁ = tA ≠ 0, dim 0 ≠ 0+1 | Agree; the second Check shows log regularity is needed |
| SchemeAndStackFoundations §0.12 (line 577) | heading and target on main | §0.12 *Scheme.isHenselization_strictLocalRing* to `StrictHenselization.algebra O_{S,x} κ^sep` | used by .8 (at a point) and .9 | Resolves; C01 for ".9 only" |
| From Tau Ceti pin (C01) | `git cat-file` at a91d3aa vs f98bd9c | 5 of 5 sampled files absent at a91d3aa | all present at f98bd9c (lake-manifest pin) | Stale pin; C01 |
| ToroidalEmbeddings consumer line | its 4.4, 5.3, 9.1, 9.2 at this head | 4.4 cites .7; 5.3 cites .10; 9.1 cites .8, .9; 9.2 cites .8 | consumer line in this README says the same | Agree; none |
| PadicPeriodRings §2.1 (C03) | main, §1.1 and §2.1 | §1.1 constructs `PadicFieldCompletion` | README cites §2.1 for the construction | Wrong section; C03 |
| BMS Theorem 2.10 pages (N04) | linked copy, printed folios | statement and proof start p.16; proof ends p.17 | README: pp.17–19 | Wrong pages; N04 |
| `exists_frobenius_block_basis` (unchanged) | slope 1/2 block (num 1, den 2) | b₀ ↦ b₁ ↦ p·b₀, so F² = p | slope 1/2 | Stands as before |
| `PhiNModule.N_pow_finrank_eq_zero` (unchanged) | dimension 1, φv = p^a v, Nv = cv | p^a c = p·σ(c)·p^a gives v_p(c) = v_p(c)+1 | so c = 0, and N¹ = 0 | Stands as before |

- Source locators checked against the text (none of the 15 seeded targets lies in a changed or affected passage; no README locator is flagged as unverified): Abramovich–Temkin arXiv:1407.2629v4 Lemma 2.3.9 (AT line 335), §2.3.10 (line 355), Theorem 2.3.11 (line 362); Illusie Exposé VI §§1.3, 1.6 (ILO12 lines 3064, 3100); Illusie–Temkin Exposé VIII Lemma 3.4.3 and §3.4.5 (ILO12 lines 4913, 4931); Nizioł, Proposition 4.3 and its proof (Niziol06 lines 518–554); BMS Theorem 2.10 (BMS1 lines 763–809). That is 8 locators. Kato 1994 (3.2), (6.1), (7.1) are corroborated only through AT, ILO12 and Nizioł.
- Library declarations opened at the pins: Tau Ceti `exists_residueFieldSection` (`RingTheory/LocalRing/CoefficientField.lean`), `MvPowerSeries.eval₂_surjective` (`RingTheory/MvPowerSeries/Evaluation/Basic.lean`), `AddSubmonoid.FG.ringKrullDim_addMonoidAlgebra` (`Algebra/MonoidAlgebra/KrullDimension.lean`), `ringKrullDim_eq_of_hasGoingDown_of_map_maximalIdeal_eq` (`RingTheory/KrullDimension/Fiber.lean`), `StrictHenselization.indEtale`, `isNoetherianRing`, `maximalIdeal_eq_map`, `quotientAlgEquiv`, `isRegularLocalRing_iff`; Mathlib `AlgebraicGeometry.UniversallyOpen.of_flat`, `Algebra.HasGoingDown.of_flat`, `IsRegularLocalRing`, `CategoryTheory.Tor`. 13 declarations, all present with the cited names.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §0.12 on main; ToroidalEmbeddings 4.4, 5.3, 9.1, 9.2 and its contract *From TauCetiRoadmap.CrystallineCohomology* at this head; PadicPeriodRings §§1.1, 2.1 and Layer 3 on main.
- Record of the roadmap: against `8767275`, 0 headings, 0 layers and 0 Lean declarations are removed or retitled; 4 sections and 321 lines are added.
- Automatic checks: all substance and form checks passed. The full gate's only failure is the three ToroidalEmbeddings paths outside this folder, which this brief names as the pull request's own; the `import Mathlib` note is about form. Dependency check output: `depcheck: 32 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: two warnings, both `declaration uses sorry` (lines 49 and 82). The file is unchanged against the merge base, so the signatures and the one-tactic probe stand as before.
- Overlaps: seven other open pull requests change this roadmap, and all merge cleanly with this one. At their heads Layer CR.5:log-algebra has six sections, so the new ids 7–10 collide with nothing. No cited id is dropped and there is no second copy.
- Downstream use: ToroidalEmbeddings 9.1, log regular pair ⇒ formal toroidal embedding, 4 clauses: log regular pair → CR.5:log-algebra.4; `P = M̄_x̄` fs and sharp → .8, first bullet; `Ô_{X,x} ≅ k[[P]][[t]]` for k algebraically closed → .8, equal-characteristic bullet (strict and Zariski completions agree); log regular at every point → .9, generization.

Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV and AInfCohomology. None states log étale cancellation, Kato's structure theorem, generization or Tor-independence; AInfCohomology's *Log regularity and the divisorial log structure* (Kato 11.6) is a different object. AdicCoefficientsAndComparisonsPartII §4.2 uses the `Tor₁` vanishing inside a proof route without owning it. The open WeakFactorizationOfBirationalMaps declares gap:kato-completed-local-structure on CrystallineCohomology, which CR.5:log-algebra.8 now provides. Owner of all four objects: CrystallineCohomology.

Source independence: changed passages only. 8 passages compared with 3 sources (both statements of .8 and the proof sketch of .8 against AT Lemma 2.3.9 and its outline; the statement and proof sketch of the generization against AT Theorem 2.3.11; the Cohen-ring bullet against Illusie VI §1.6; the Tor statement against Nizioł 4.3 and Illusie–Temkin VIII 3.4.3), none shared beyond forced formulas. Largest share in the changed passages: Kato 1994, 5 of 13 locators (not readable); roadmap-wide Stacks Project, 191 of about 530 (an earlier count). Contents were not compared, since no layer is added, removed or reordered.

Research link: CR.5:log-algebra.8–10 are Kato's theory of toric singularities (Kato 1994), the input of Nizioł's log blow-ups (2006), Illusie–Temkin's Gabber modification theorem (2014) and Abramovich–Temkin's torification (2017); the roadmap's goal is Hyodo–Kato theory (Hyodo–Kato 1994). This rests on the README and on AT and ILO12 as read.

## Not verifiable

- Kato, *Toric singularities* (Amer. J. Math. 116, 1994), (3.2), (6.1), (7.1): the journal and JSTOR are paywalled and no legal copy was found (sources cache, author pages). Only the theorem numbers are corroborated, by AT 2.3.8–2.3.10, ILO12 VI 1.3 and 1.6, Nizioł 4.3 and ILO12 VIII 3.4.3.
- The published page ranges of Exposés VI and VIII in Astérisque 363–364 (77–97, 103–160): only the arXiv v1 of the volume was read (pp. 69–80 and 85–130 there), and its section numbers match those the README cites.
- A textbook locator for log étale cancellation: Ogus's book was not found on his author page (HTTP 404), and other copies are third-party.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder under review, run by hand, lists the three ToroidalEmbeddings files; the pull request owns that folder too, so they are not changes outside it.

## Source issues

- **Gap** in Kato 1994 at Proposition (7.1): the source's proof that log regularity passes to generizations does not suffice, as Abramovich–Temkin §2.3.10 report from Gabber (Kato's text itself not read); it should be completed as in Gabber–Ramero Theorem 9.5.47, Ogus Theorem IV.3.6.2 or Abramovich–Temkin Theorem 2.3.11; affects the proof; corrected in print at Abramovich–Temkin, Theorem 2.3.11.

## For the human reviewers

- Kato, *Toric singularities* (1994), carries 5 of the 13 locators in the new sections and could not be read legally (paywalled). The wording and arrangement of those passages were not compared with it; AT 2.3.9 and 2.3.11, Illusie VI §1.6 and Nizioł 4.3 were compared instead.
