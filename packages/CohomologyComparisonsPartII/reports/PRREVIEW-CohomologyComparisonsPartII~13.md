# Review of CohomologyComparisonsPartII (pull request #5289 at c5d74b7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `e63e000`. The change adds §4.6 (the bounded Fontaine–Messing comparison for p-adic formal schemes that are étale locally completions of the charts of 4.4) and four list lines; the folder is identical to the one the previous review read. I checked §4.6 against Colmez–Nizioł (§2.2.2, Theorems 1.1, 4.14, 4.16, 5.4 with its proof, §§5.1.3–5.1.5, §5.2.3), against the supplier ClassicalAdicEtaleCohomology §4.1 on `main` and against the consumer ProetaleCohomologyOfPAdicCurvesAndTowers §5.3. The statement is supported and its route is the one CN describe for formal schemes. There is no finding. Three small corrections and two format notes stand as before (one format note is on untouched text); none blocks. Nothing is left for a human to decide.

## C01 — The map that 4.6 glues on Spf R is not constructed in 4.2; it is the local Fontaine–Messing map into Galois cochains

A reader who follows "the undivided period map of 4.2" (line 467) arrives at a construction for log schemes log-syntomic over W(k) with target i*Rj_* on X0_et. Spf R of a completed chart is not such an input, and 4.2 produces no map into continuous cochains of G_R. The map meant is the local one, Syn(R,r)_n → C(G_R, ·), which CN Theorem 4.16 (p. 50) compares with the Lazard map of Theorem 4.14 and which CN §5.2.3 (p. 63) glues over Čech covers exactly as 4.6 does.

The sentence would be accurate as "On each Spf R the local Fontaine–Messing map of CN Theorem 4.16, built from the fundamental sequences used in 4.2, sends the undivided complex to continuous cochains of the Galois group G_R …". No locator changes.

## C02 — At p=2 the exponents of 4.6 depend on the chart dimension, which a non-quasi-compact 𝔛 need not bound

4.4 lets c_p depend on the chart dimension d when p=2 (CN Theorem 1.1(i), p. 2; the source is the 2^(2(d+1)) of CN Proposition 3.10, p. 34). 4.6 admits 𝔛 that are not quasi-compact, for instance the disjoint union over d≥1 of Spf V⟨x₁,…,x_d⟩. For such 𝔛 at p=2, "killed by p^(Nr+c_p) with the N and c_p of 4.4" names no single exponent, and the route's "one constant serves all of them" (line 472) holds only near each point: stalk bounds that grow with d do not give an annihilator of the sheaf (⊕_i ℤ/p^i is killed by no p^m). The general constant A is obtained in CN by descent from the same bound (proof of Theorem 5.4(ii), p. 55), so at p=2 its independence of 𝔛 rests on the printed statement of CN Theorem 1.1(ii) alone.

Either add "of bounded relative dimension when p=2" to the hypotheses of 4.6, or say that at p=2 the exponent is that of the relative dimension near the point. The consumer's spaces have fixed dimension, so its §5.3 is unaffected.

## C03 — The description says §4.6 "cites no locator beyond those §4.4 gives", but §4.6 cites CN §2.2.2, which 4.4 does not

4.4 cites CN §2.2.1, Theorem 1.1, §5.1.2 and Theorems 4.14 and 4.16. CN §2.2.2 is in the README only through its local-period contracts. The sentence would be right as "cites no locator beyond those the README already gives (§4.4 and its local-period contracts)".

## N01 — The *Needs:* line of 4.6 lists §4.4 for steps that 4.4 itself takes from contracts

The route of 4.6 uses the completed-chart comparison, the K(π,1) step and the ramified descent, that is the contracts `local-period-kpi1`, `local-period-descent` and the chain behind CN Theorems 4.14 and 4.16, and it says it does not use `local-period-approximation` or `local-period-etale-gaga`. Line 474 names only §4.4, whose own *Needs:* includes those two. Listing the contracts the route uses, beside §4.4 (kept for the constants), would tell an implementer what 4.6 really waits on.

## N02 — Untouched text: README, throughout (for example lines 288, 359 and 429), source locators given as lines of a text extraction

Locators such as "EN line 299–308" or "CN line 2600" name a place in a file a reader does not have; the same holds for the "MathlibBDeRhamReview line 55" style in the supplier contracts. The source's own theorem, section or printed page, and for a library file the declaration's name, is what a reader can resolve. §4.6 itself cites only by section and theorem number. This is a remark for a separate pull request.

## Previous findings

The previous review (at `75e1bfe`; the folder has not changed since) had no finding. Its remarks, all still open because the text is the same:

- C01 (4.2 does not construct the local map): not repaired; line 467 still reads "On each Spf R the undivided period map of 4.2 lands in continuous cochains of the Galois group G_R". C01 above.
- C02 (dimension dependence at p=2): not repaired; line 467 still reads "killed by p^(Nr+c_p) with the N and c_p of 4.4". C02 above.
- C03 (description sentence): not repaired; the description still says "cites no locator beyond those §4.4 gives". C03 above.
- N01 (*Needs:* of 4.6): not repaired; line 474 is "*Needs:* §3.2; §4.1; §4.2; §4.4; ClassicalAdicEtaleCohomology §4.1." N01 above.
- N02 (extraction-line locators, untouched text): not repaired. N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §4.6 bound at r=0 | p=2,3; 𝔛=Spf V | a=⌊0/(p−1)⌋=0, L_EN(0)=ℤ_p; only q=0; source Fib(1−φ:O→O), target λ_*ℤ/p^n | Consistent with exact range of 4.3 (0≤r≤p−2) |
| §4.6 bound at p=2, r=1 | lattice, degrees | a=1, p^a a!=2, L_EN(1)=(1/2)ℤ_2(1); q∈{0,1}; 4.3 excludes r=1 since p−2=0 | Bounded only, as stated |
| §4.6 lattice L_EN vs CN's ℤ_p(r)′ | p=2,r=2; p=3,r=4 | CN: p^(−a); L_EN: (p^a a!)⁻¹; cokernel exponent v_p(a!): v_2(2!)=1, v_3(2!)=0; depends on (p,r) only | Absorbed in A(e,p,r) and in Nr (v_p(a!)≤r) |
| §4.6 refined bound and dimension | d=1,2,3 at p=2; p odd | CN Prop. 3.10: 2^(2(d+1)) = 2^4, 2^6, 2^8 at p=2; a unit for p odd | Unbounded in d at p=2 → C02 |
| §4.6 passage to stalks (line 472) | uniform vs growing exponents | filtered colimit of groups killed by p^A is killed by p^A; exponents i give ⊕ℤ/p^i, killed by no p^m | Holds with one constant; needs bounded d at p=2 |
| §4.6 local step (CN Thm 4.14, 4.16, pp. 49–50) | R of CN §2.2.2 | 4.14: τ≤r Syn(R,r)_n ≃ τ≤r RΓ_cont(G_R,ℤ/p^n(r)) up to p^(Nr+c_p), enough roots; 4.16: FM map p^(Nr+c_p)-equal to Lazard map | Supports route; map is not 4.2's → C01 |
| §4.6 gluing, K(π,1), descent | CN §5.2.3 p. 63; §5.1.4 p. 56; Lemma 5.9 p. 57; diagram (5.6) | §5.2.3: local Galois-cochain maps glued over Čech covers, then K(π,1); bottom row of (5.6) is the completed-chart map with f an isomorphism | Route is CN's formal construction |
| §4.6 second bullet (completion of a scheme) | A étale over a chart of 4.4 | (5.6): middle vertical iso by Lemma 5.8 (approximation), g iso by rigid GAGA §5.1.5; Syn(A)=Syn(Â) | Targets identified; statement reduces to 4.4 |
| §4.6 charts vs CN §2.2.2 (p. 10) | h∈[1,e]; boundary | CN: R□ with x_(d+1)x_(a+1)…x_(a+b)=ϖ^h, R the p-adic completion of an étale R□-algebra, log from special fibre and x_(a+b+1)…x_d=0 | Matches hypothesis of 4.6 |
| §4.6 site identification | 𝔛 locally Spf R, R noetherian p-adic | type (S) by noetherianity; supplier §4.1: Et/𝔛≃Et/𝔛_0, λ:d(𝔛)_et→𝔛_et, (λ_*F)(Y)=F(d(Y)) | Supplier states what is used |
| §4.6 Check 1 (h>1) | V=ℤ_p[√p], e=2 | xy=p over ℤ_p base-changes to xy=π², h=2≤e=2 | True |
| §4.6 Check 2 (Drinfeld half-plane) | K=ℚ_p | special fibre: tree of ℙ¹ over 𝔽_p, p+1 crossings per component, infinitely many components; double points étale locally xy=p | True; not quasi-compact |
| §3.2 (sample; cited by 4.6) | r=0 | S′_n(0)=Fib(1−φ:O→O)=S_n(0) since J^[0]=J^⟨0⟩=O; EN §2.1 (2.1) | Consistent with 4.6's use |
| §4.1 (sample; lattice of 4.6) | p=2,r=2; p=3,r=4 | a=2: p^a a!=8, L_EN=(1/8)ℤ_2(2); p=3: 18 vs 9, 2 a 3-adic unit so L_EN=L_CN | Checks true |
| §4.4 (sample; constants of 4.6) | CN Thm 1.1 p. 2, §2.2.1 p. 10, Thm 5.4 p. 54 | (i) p^(Nr+c_p), c_p on p and on d if p=2; (ii) N(e,p,r); enough roots: δ_K+[K:F_i(K)]<e/(2p); Thm 5.4(ii) has N(K,p,r) | Locators correct |
| Line 489 (Dependencies) | *Needs:* of 4.6 | the only supplier new to Layer 4 is ClassicalAdicEtaleCohomology §4.1 | True |
| Line 819 (consumer) | ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 at this head | its *Needs:* lists CohomologyComparisonsPartII §4.6; its contracts cite §4.6 for the formal bound | True |
| Lines 874–876 (contract) | ClassicalAdicEtaleCohomology §4.1 on main | étale morphisms of type-(S) formal schemes; X_et; Et/X≃Et/X_0 and X_et≃(X_red)_et; d(f); λ_X with λ_* | Each clause present |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.6 (statement and *Needs:*) | ClassicalAdicEtaleCohomology §4.1 (main) | yes | yes: λ_X:d(X)_et→X_et and X_et≃Et/X_0≃(X_red)_et for type (S) | 𝔛 is locally noetherian, hence of type (S); no quasi-compactness imposed there either |
| Layer 4 Dependencies, line 489 | ClassicalAdicEtaleCohomology §4.1 (main) | yes | yes | — |
| Exact supplier contracts, line 876 | ClassicalAdicEtaleCohomology §4.1 (main) | yes | yes, clause by clause | — |
| Downstream consumers, line 819 | ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 (this head; on main) | yes | yes: §5.3 cites §4.6 | consumer is later in the merge order (288 after 219) |

- Source locators checked against the text: 13, all in CN: Theorem 1.1 p. 2; §2.2.1 and §2.2.2 p. 10; Proposition 3.10 p. 34; Theorems 4.14 and 4.16 pp. 49–50; Theorem 5.4 and its proof pp. 54–55; Lemma 5.8, §5.1.4, §5.1.5, Lemma 5.9 pp. 55–57; §5.2.3 p. 63.
- Library declarations opened: none; the change names no Lean declaration and `Suggested.lean` declares none, so there is no signature to compare and no one-tactic probe to run.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §4.1 (main, read in full); ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 and its contract entries (this head). ClassicalAdicEtaleCohomology does not cite this roadmap (0 occurrences), so no cycle.
- Record against `e63e000`: 23 insertions, 0 deletions; no layer, unit or line removed or renumbered. Id 4.6 is the next free id of Layer 4; the only other "4.6" in the README is NN Proposition 4.6. 4.6 stands after 4.5 and before the layer's Examples. No record line and no declared-gap wording in the added text.
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: ClassicalAdicEtaleCohomology 82, CohomologyComparisonsPartII 219, ProetaleCohomologyOfPAdicCurvesAndTowers 288.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyComparisonsPartII/Suggested.lean` exits 0 with no output; the file is unchanged, has no `set_option` and no sorried data.
- Changes outside the folders the pull request names: none. The two open tree-wide revisions that touch this pull request conflict with it in other folders only.
- Downstream use: ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 integral comparison, 4 clauses: formal semistable pieces over O_K′ → §4.6 hypothesis (charts with h≤e); lattice (p^a a!)⁻¹ℤ_p(r) → §4.1; exponent Nr+c_p for K′ with enough roots → §4.6 (fixed dimension); formal nearby cycles Rλ_* → §4.6 with ClassicalAdicEtaleCohomology §4.1.

Overlap check: read PadicHodgeRegulators, CohomologyComparisons and ProetaleCohomologyOfPAdicCurvesAndTowers (the third list is empty), and the supplier ClassicalAdicEtaleCohomology; nothing shared. A search of the roadmaps on main and at the open heads finds the bounded formal comparison stated only here; ProetaleCohomologyOfPAdicCurvesAndTowers consumes it, and ClassicalAdicEtaleCohomology §4.6 owns semistable formal schemes and their Kummer symbols over finite K/ℚ_p, not a period comparison. Owner of the comparison of 4.6: this roadmap.

Source independence: changed passages only; 7 passages compared (the statement of 4.6, its two bullets, its route, its two Checks, the contract line) with 2 sources (CN, EN) and with ClassicalAdicEtaleCohomology §4.1, none shared beyond the standard phrase "the p-adic completion of an" (6 words); largest share of the README's locators AM, as in the previous count (117 of 461); no layer added, removed or reordered, so contents were not compared.

Research link: §4.6 is the formal-scheme form of the bounded Fontaine–Messing comparison with p-adic nearby cycles of Colmez–Nizioł (2015, Theorem 1.1 and §5.2.3), on the lattice of Ertl–Nizioł (2016, Theorem 2.3); ProetaleCohomologyOfPAdicCurvesAndTowers uses it for Stein spaces. Rests on the README and on CN as read.

## Not verifiable

- Whether the dependence of c_2, and hence of A at p=2, on the dimension is real or an artefact of CN's proof: the source gives only upper bounds. C02 therefore asks for a precise statement and is not a finding.
- BesserII stays uncertified; no changed line uses it.
- The description's counts for the other folders of the pull request were not recomputed here.

Automatic checks set aside as false positives: no check failed. The citation resolver's lead that "HuberKings §2.2" (line 216) names no roadmap is a reference key of this README, not a roadmap citation.

## Source issues

- **Gap** in CN at Theorem 1.1(ii), p. 2: the source says the general exponent N(e,p,r) is independent of X; it should record a dependence on the dimension d at p=2, since the proof (Theorem 5.4(ii), p. 55) descends from the bound of (i), whose c_2 depends on d; affects a stated result.
- **Misprint** in CN at Theorem 5.4(i), p. 54: the source says the constants N and c_p are universal; it should say, as Theorem 1.1(i) does, that c_p depends on p and, for p=2, on d; affects nothing.

## For the human reviewers

- none
