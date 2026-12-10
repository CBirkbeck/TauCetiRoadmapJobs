# Review of CohomologyComparisonsPartII (pull request #5289 at 75e1bfe)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `e63e000`. The change adds §4.6, the bounded Fontaine–Messing comparison for p-adic formal schemes that are étale locally completions of the charts of 4.4, plus three list lines. I checked it against Colmez–Nizioł (§2.2.2, Theorems 4.14, 4.16 and the proof of Theorem 5.4), against its supplier ClassicalAdicEtaleCohomology §4.1 on `main` and against its consumer ProetaleCohomologyOfPAdicCurvesAndTowers §5.3. The statement is true and the route is CN's own way of building the formal period map (Čech gluing of local Galois-cochain maps, then K(π,1)). There is no finding. There are three small corrections: the local period map is attributed to 4.2, which does not construct it; at p=2 the constants depend on the chart dimension, which a non-quasi-compact 𝔛 need not bound; and one sentence of the description is inexact. There are two format notes, one of them on untouched text. Nothing is left for a human to decide.

## C01 — 4.2 does not construct the map that 4.6 glues on completed charts; 4.6 uses the local Fontaine–Messing map into Galois cochains

A reader who looks in 4.2 for the map that 4.6 glues finds a construction for log schemes that are log-syntomic over W(k). That notion includes "locally of finite presentation" (EN §2.1, p. 4). The target of 4.2 is the algebraic nearby-cycle complex i*Rj_*. Neither Spf R nor Spec R, for the completed ring R, is an input of that kind. The map that lands in continuous cochains of G_R is the local Fontaine–Messing map Syn(R,r)_n → C(G_R, ·). It is built from A_cris(R) and the filtered Poincaré lemma. CN Theorem 4.16 compares it with the Lazard map of Theorem 4.14, and the route of 4.4 already uses it.

Line 467 says "On each Spf R the undivided period map of 4.2 lands in continuous cochains of the Galois group G_R". It would be accurate as "On each Spf R the local Fontaine–Messing map of CN Theorem 4.16, formed from the fundamental sequences used in 4.2, maps the undivided complex to continuous cochains of the Galois group G_R …". This changes no locator.

## C02 — At p=2 the exponents of 4.6 depend on the chart dimension, which a non-quasi-compact 𝔛 need not bound

4.4 makes c_p depend on the chart dimension d when p=2. The dependence comes from the 2^(2(d+1)) zigzag of CN Proposition 3.10 (p. 34), which the README takes in through the contract `local-period-frobenius-change`. 4.6 explicitly admits 𝔛 that are not quasi-compact. Take 𝔛 to be the disjoint union over all d≥1 of Spf V⟨x₁,…,x_d⟩; these are smooth charts with a=b=0. Then "killed by p^(Nr+c_p) with the N and c_p of 4.4" names no single exponent at p=2. The route's "one constant serves all of them" (line 472) holds only point by point: the stalk bound is the one for the chart dimension at that point. Stalk exponents that grow without bound give no annihilator of the sheaf, as ⊕_i ℤ/p^i shows.

The same dimension enters A at p=2. CN obtains A in the proof of Theorem 5.4(ii) (p. 55) by descent from that bound, so the uniformity of A in 𝔛 at p=2 rests on the printed statement of CN Theorem 1.1(ii) and not on its proof (see Source issues). You could add "of bounded relative dimension when p=2" to the hypotheses. Alternatively, say that at p=2 the exponents are those of the relative dimension near the point. The consumer's Stein spaces have fixed dimension, so its §5.3 is unaffected. 4.4 has the same wording for schemes.

## C03 — The description says §4.6 "cites no locator beyond those §4.4 gives", but it cites CN §2.2.2, which 4.4 does not give

4.4 cites CN §2.2.1, Theorem 1.1 and §5.1.2 in its statement, and Theorems 4.14 and 4.16 in its route. CN §2.2.2 enters the README through its local-period contracts. A more accurate wording would be "cites no locator beyond those the README already gives (§4.4 and its local-period contracts)".

## N01 — The *Needs:* line of 4.6 names §4.4 for proof steps that 4.4 takes from contracts

The route of 4.6 uses these steps of 4.4's proof: CN Theorems 4.14 and 4.16 on completed charts, the K(π,1) step and the ramified descent. Behind them are the contracts `local-period-*`, `local-period-kpi1` and `local-period-descent`. The route deliberately avoids `local-period-approximation` and `local-period-etale-gaga`. Line 474 lists only §4.4, whose own *Needs:* includes those two contracts. Naming the contracts the route uses would show an implementer what 4.6 needs. §4.4 should stay in the line, since the constants of 4.6 are those of 4.4.

## N02 — Untouched text: README, throughout (e.g. lines 848 and 918), source locators given as lines of a text extraction

This was carried from the previous review and is not repaired. Line 918 still has "EN line 299–308" and "MathlibBDeRhamReview line 55, MathlibBDeRhamReview line 79, MathlibBDeRhamReview line 92". The same style runs through the README on `main`, and a reader holding the paper or the Mathlib file cannot resolve such locators. The repair is the source's own theorem, section or page and the declaration's name. §4.6 itself cites only by section and theorem number. This is a remark for a separate pull request.

## Previous findings

The previous report (the review of this folder on another pull request, at `dbc05b1`) had no finding.

- N01 (format note), not repaired (untouched text): "(MathlibBDeRhamReview line 55, MathlibBDeRhamReview line 79, MathlibBDeRhamReview line 92)" and "EN line 299–308" remain at line 918. It is N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §4.6 main bound, r=0 | p=2,3; 𝔛=Spf V | a=0, L_EN(0)=ℤ_p, ω_0=id; only q=0; S′_n(0)=Fib(1−φ on O_cr,n); target λ_*ℤ/p^n, stalk ℤ/p^n | Consistent with exact r≤p−2 range of 4.3 |
| §4.6 main bound, p=2, r=1 | lattice and range | a=⌊1/1⌋=1, L_EN(1)=(2·1!)⁻¹ℤ_2(1)=(1/2)ℤ_2(1); q∈{0,1}; 4.3 excludes r=1 (p−2=0) | Bounded only, as stated |
| §4.6 refined bound, chart dimension | d=1,2,…; p=2 vs p odd | CN Prop. 3.10 error 2^(2(d+1)): 2^4, 2^6, … unbounded at p=2; for p odd 2 is a unit, error 1 | p=2 needs bounded d → C02 |
| §4.6 stalk passage (route, line 472) | uniform vs growing exponents | kernel of filtered colimit = colimit of kernels, each killed by p^A ⇒ killed by p^A; exponents i: ⊕ℤ/p^i not killed by any p^m | Holds with one constant per point |
| §4.6 local step on Spf R (CN Thm 4.14, 4.16, p. 49–50) | R of CN §2.2.2 | Thm 4.14: τ≤r Syn(R,r)_n ≃ τ≤r RΓ_cont(G_R,ℤ/p^n(r)), error p^(Nr+c_p); Thm 4.16: α̃^FM p^(Nr+c_p)-equal to α^Laz | Supports the route; map source → C01 |
| §4.6 K(π,1) and descent | CN diagram (5.6), §5.1.4, Lemma 5.9; §5.2.3 p. 63 | bottom row of (5.6) is Syn(Â)→G_R̂→(Sp R̂[1/p])_tr, f iso; §5.2.3 glues local maps over Čech covers | Route matches CN's formal construction |
| §4.6 bullet 2 (completion of a scheme) | X=Spec A, A étale over chart | stalk i*R^qj_* = H^q((Spec O^sh[1/p])_tr); formal stalk colim H^q((Sp B̂[1/p])_tr); CN map g (rigid GAGA) iso | Targets agree; statement is 4.4's |
| §4.6 notation 𝔛_0 | n=0 junk value | 𝔛⊗ℤ/p⁰=∅ would be empty; Conventions line 27 fix X0 = special fibre; étale sites of mod π, mod p, X_red agree (ClassicalAdicEtaleCohomology §4.1) | No defect |
| §4.6 Check 1: h>1 | V=ℤ_p[√p], e=2, π=√p | base change of xy=p is xy=π², h=2≤e=2; not regular at origin, still admitted | True |
| §4.6 Check 2: Drinfeld half-plane | K=ℚ_p | special fibre a tree of ℙ¹_{𝔽_p}, each meeting p+1 others; double points xy=p; smooth points opens of {x unit}; infinitely many components | True; not quasi-compact |
| Line 876 contract line | ClassicalAdicEtaleCohomology §4.1 on main | étale morphisms of type-(S) formal schemes; X_et; Et/X≃Et/X_0 and X_et≃(X_red)_et; d(f); λ_X:d(X)_et→X_et with λ_* | All four clauses present |
| Line 819 consumer line | ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 at this head | its *Needs:* lists CohomologyComparisonsPartII §4.6; uses Nr+c_p uniformly over pieces of fixed dimension | True |
| Line 489 Dependencies line | §4.6 *Needs:* | ClassicalAdicEtaleCohomology §4.1 is the only new supplier of 4.6 | True |
| §3.2 (sample; cited by 4.6) | EN §2.1, eq. (2.1), pp. 4–5 | S_n=Cone(J^⟨r⟩→O, 1−φ_r)[−1], S′_n=Cone(J^[r]→O, p^r−φ)[−1] (p. 4); Rε_* on p. 5; r=0: J^⟨0⟩=J^[0]=O, φ_0=φ | Locators and Check correct |
| §4.4 (sample; constants of 4.6) | CN Thm 1.1 p. 2, §2.2.1 p. 10, §5.1.2 p. 54; EN Thm 2.3 p. 8 | (i) p^(Nr+c_p), c_p on p (d if p=2); (ii) N(e,p,r); enough roots δ_K+[K:F_i(K)]<e/(2p); EN lattice ℤ/p^n(r)′ | Locators correct; p=2 source gap noted |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.6 (*Needs:*, statement) | ClassicalAdicEtaleCohomology §4.1 (main) | yes | yes: λ_X:d(X)_et→X_et, X_et≃Et/X_0≃(X_red)_et | 𝔛 is locally noetherian adic, hence of type (S) |
| Exact supplier contracts, line 876 | ClassicalAdicEtaleCohomology §4.1 (main) | yes | yes, clause by clause | — |
| Layer 4 Dependencies, line 489 | ClassicalAdicEtaleCohomology §4.1 (main) | yes | yes | — |
| Downstream consumers, line 819 | ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 (this head; on main) | yes | yes: cites §4.6 for the formal bound | consumer later in merge order (288 vs 219) |

- Source locators checked against the text: 14. CN: Theorem 1.1 p. 2; §2.2.1 p. 10; §2.2.2 p. 10; Proposition 3.10 p. 34; Theorems 4.14 and 4.16 pp. 49–50; §5.1.2 and Theorem 5.4 with proof pp. 54–55; §§5.1.3–5.1.6 pp. 55–57; §5.2.3 p. 63. EN: §2.1 and (2.1) p. 4; Proposition 2.1 p. 5; Theorems 2.2–2.3 pp. 7–8.
- Library declarations opened: none. The change adds no Lean name and `Suggested.lean` declares nothing, so there is no `#check` or padding probe to run.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §4.1 (main, read in full), ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 and its contract entry (this head); ClassicalAdicEtaleCohomology cites this roadmap 0 times (no cycle).
- Record against `e63e000`: 23 insertions, 0 deletions; no layer or unit removed or renumbered; id 4.6 is the next free one (the other occurrences of "4.6" are NN Proposition 4.6).
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: ClassicalAdicEtaleCohomology 82 < CohomologyComparisonsPartII 219 < ProetaleCohomologyOfPAdicCurvesAndTowers 288.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyComparisonsPartII/Suggested.lean` exits 0 with no output (unchanged file; no declaration, no `set_option`).
- Changes outside the folders the pull request names: none. Open pull requests that list this roadmap (two tree-wide revisions) conflict with this one only in other folders.
- Downstream use: ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 integral comparison, 4 clauses: formal semistable pieces over O_K′ → §4.6 hypothesis (h=e(K′/K)≤e(K′)); lattice L_EN → §4.1; exponent Nr+c_p for K′ with enough roots → §4.6 (fixed dimension); formal nearby cycles → §4.6 target Rλ_* (ClassicalAdicEtaleCohomology §4.1).

Overlap check: read PadicHodgeRegulators, CohomologyComparisons and ProetaleCohomologyOfPAdicCurvesAndTowers (the third list is empty), and the supplier ClassicalAdicEtaleCohomology. None of them states the integral bounded comparison of 4.6. CohomologyComparisons §3.8 (smooth proper formal, AMMN) and §4.10 (rational overconvergent, proper smooth rigid) are other comparisons. PadicHodgeRegulators and ProetaleCohomologyOfPAdicCurvesAndTowers consume Fontaine–Messing maps on formal semistable schemes from this roadmap. ClassicalAdicEtaleCohomology §4.6 owns semistable formal schemes over finite K/ℚ_p and their nearby cycles Rλ_*; 4.6 uses a wider class of hypotheses without restating it. Owner of 4.6: this roadmap.

Source independence: changed passages only; 7 passages compared (the §4.6 statement, its two bullets, its route, its two Checks, the contract line) with 3 sources (CN, EN, TsujiNearby) and the supplier ClassicalAdicEtaleCohomology §4.1. The longest shared run is 6 words ("the p-adic completion of an"), a standard phrase. The largest share of the README's locators is AM, 117 of 461. No layer was added, removed or reordered, so the contents were not compared.

Research link: §4.6 extends the bounded Fontaine–Messing nearby-cycle comparison of Colmez–Nizioł (2015, Theorem 1.1; their formal version in §5.2.3) to formal schemes. ProetaleCohomologyOfPAdicCurvesAndTowers uses it, following Colmez–Dospinescu–Nizioł, for Stein spaces and Drinfeld towers. The layer rests on Ertl–Nizioł (2016) and Tsuji (2000). This rests on the README and CN.

## Not verifiable

- Whether the dimension dependence of c_2 (and so of A at p=2) is needed, or is only an artefact of CN's proof. The sources give only the upper bound, so C02 asks for a precise statement and is not a finding.
- BesserII remains settled as uncertified; no changed line uses it.
- The description's counts for the other folders of the pull request were not recomputed.

Automatic checks set aside as false positives: none of the worker's checks failed. The citation resolver's lead that "HuberKings §2.2" (README line 216) names no roadmap is a source key, not a roadmap citation.

## Source issues

- **Gap** in CN at Theorem 1.1(ii), p. 2: the source says the general-K exponent N(e,p,r) does not depend on X; it should depend on the dimension d at p=2, since its proof (Theorem 5.4(ii), p. 55) descends from the bound of (i), whose c_2 depends on d; affects a stated result.
- **Gap** in EN at Theorem 2.3, p. 8: the source restates CN's enough-roots bound as p^(Nr) with N independent of p and X; it should keep CN's additive c_p, which depends on d at p=2 (CN Theorem 1.1(i), Proposition 3.10); affects a stated result.

## For the human reviewers

- none
