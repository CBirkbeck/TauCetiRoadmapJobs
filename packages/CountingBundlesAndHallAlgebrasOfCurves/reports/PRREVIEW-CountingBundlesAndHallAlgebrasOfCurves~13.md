# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4856 at 70e094a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `6efc72c`. The change replaces the declared good-lines contract by citations of EndoscopicTransferAndUnitaryTraceComparison §3.20, a section this pull request adds; I read §3.20 at this head against the withdrawn contract and against what §7.3 takes from it (the stack of coherent canonical Higgs sheaves over every field, its good-line charts, the locally free open, the comparison with §3.6 when the characteristic does not divide r!), recomputed its chart rank and Checks, re-read §7.3's source locators, and found no finding. The folder and §3.20 are unchanged since the previous review, which also had no finding; its three small corrections and one format note are not repaired and are restated, none blocking: §3.20 is missing from the ownership bullet and from the *Needs:* line of §7.1 (C01), the description does not say what changes in this roadmap (C02), and two remarks on untouched text (C03, N01). Nothing is left for a human to decide.

## C01 — EndoscopicTransferAndUnitaryTraceComparison §3.20 is cited only in §7.3, though the ownership bullet and §7.1's route rest on what it now supplies

A reader of the scope section learns that the supplier's §§3.6 and 3.7 own the Higgs carriers, and cannot learn that the locally free open and its comparison with the Hitchin stack now belong to §3.20; an implementer of §7.1 is not pointed to the section that supplies its route. The ownership bullet (line 1449) names §3.6 ("the reductive bundle Higgs stack") and §3.7 only. The route of §7.1 (line 983) says "identify its locally free locus with the bundle carrier": that is §3.20(c), the open `Higgs^lf_α` with charts `[H_L^lf/GL_N]`, and §3.20(d), the isomorphism `M_{GL_r,Ω_X} ≅ ⊔_d Higgs^lf_(r,d)` for finite k with char(k) ∤ r!. The *Needs:* line of §7.1 (line 985) lists §3.6 and §3.7 only.

Two additions would fix this. Append to the bullet: "§3.20 owns the stack of coherent canonical Higgs sheaves with its good-line charts, its locally free open substack, and the identification of that open with the GL_r Hitchin stack of §3.6 over finite fields whose characteristic does not divide r!". Add "EndoscopicTransferAndUnitaryTraceComparison §3.20" to the *Needs:* line of §7.1; the Layer 7 dependency list (line 1048) already has it. §3.20 needs only §§3.1, 3.6, 3.7 of its own roadmap, AlgebraicModuliForArithmeticGeometry §1.3 and AlgebraicCurves Layer 4, so neither citation creates a cycle.

## C02 — The description does not say what changes in this roadmap

The description says that 53 gap declarations in 26 consumer roadmaps become citations and lists §3.20 among the new units, but names this roadmap only as one "also edited by #4811, for other gaps". A reader of this roadmap cannot tell from it that the contract `gap:fixed-source-good-lines` is withdrawn and replaced by citations of EndoscopicTransferAndUnitaryTraceComparison §3.20 in §7.3's *Needs:* line, the Layer 7 dependency list and the supplier paragraph. One line would do, for example "CountingBundlesAndHallAlgebrasOfCurves: `gap:fixed-source-good-lines` becomes EndoscopicTransferAndUnitaryTraceComparison §3.20 (§7.3 and the supplier paragraph)", or a table of the consumers with the gap each one closes.

## C03 — Untouched text: §0.2 (README lines 67–80) and `bundleDegree` in `Suggested.lean` restate a definition the pinned Tau Ceti has

The pinned Tau Ceti declares `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` in `TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`, with the same body as `bundleDegree` (the Euler characteristic of E minus r times that of the structure sheaf), and `vectorBundleDegree_congr`, `vectorBundleDegree_free` and `vectorBundleDegree_eq_eulerDegree_toInvertible`, which are three of the interface bullets of §0.2. §0.2 is this roadmap's own item and keeps its statement. For a separate pull request: an `*In Tau Ceti:*` line in §0.2 naming these declarations, and `absIndecCount` using `FixedRank.vectorBundleDegree k E` in place of the local copy.

## N01 — Untouched text: 96 README lines cite sources by line numbers of a private text extraction

Examples are "S16 line 2408" in §7.3 and "STACKS line 3033" in the same sentence. A reader holding the paper cannot resolve them; the section, tag and printed page stand beside each one, so the "; S16 line N" parts can be dropped in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Supplier paragraph (changed): §3.20(a) chart rank `N=d−r·deg L+r(1−g)` | P¹, V=O(d), L=O(−n); g=2, r=2, d=0, deg L=−3; N≤0 | P¹: N=d+n+1=h⁰(O(d+n)); g=2: N=0+6−2=4=χ(L⁻¹⊗V); N≤0, r≥1: no generation, empty | agrees with χ(L₁,F) of the §3.7 paragraph; none |
| Supplier paragraph: "for every field" vs §7.3 "in every characteristic" | char 2, r=2 | §3.20(a)–(c) carry no characteristic hypothesis; only (d) needs char∤r!=2 | all-characteristic carrier supplied; none |
| Supplier paragraph: comparison with §3.6 "when the characteristic does not divide r!" | r=1, 2, 3 | §3.6 needs char∤\|W\|, W=S_r: 1, 2, 6; §3.20(d): r!=1, 2, 6 | same excluded primes ∅, {2}, {2,3}; none |
| Supplier paragraph: locally free open, rank one | r=1, genus g; V=O((d−1)x)⊕k(x) | Higgs^lf_(1,d)=Pic^d×H⁰(Ω), dim g+g=2g=2D with D=g; torsion example has degree (d−1)+1=d | proper open, agrees with §7.3; none |
| Bounded-chart Check (line 1522) vs §3.20 Check | P¹, O(a)⊕O(−a), L=O(−n), a≥n+2 | h¹(O(n−a))=a−n−1≥1, outside chart of L; inside chart O(−m) for m≥a (h¹(O(m−a))=0) | both hold; none |
| §7.3 (sampled; *Needs:* changed, statement unchanged), S16 §6.2 p.337, §§6.10–6.11 pp.349–352 | r=1; g=2, r=2 | r=1: D=g, gerbe stack dim 2g−1; g=2, r=2: D=5, 2D=10, stack 9; S16 p.351: half dimension 1+(g−1)r² | README correct; S16 p.337 gives 2(g−1)r²=8 (source issue); none |
| Headline `nilpotent_matrix_count` | n=0, 1, 2 over 𝔽₂ | n=2: trace 0 and det 0 give 4=2²; n=1: 1=2⁰; n=0: 1=2^(0·0), with 0−1=0 in ℕ harmless | agrees; none |
| Headline `absIndecCount_eq_of_degree` | P¹, r=0, 1, 2 | r=1: one line bundle per degree, 1=1; r=2: 0=0; r=0: zero sheaf not indecomposable, 0=0 | agrees; none |
| C01: ownership of the locally free open | bullet line 1449 vs §3.20(c)–(d) | bullet names §§3.6, 3.7; §3.20(c) constructs Higgs^lf_α, (d) the comparison | omission; C01 |
| C03: `bundleDegree` vs pinned `vectorBundleDegree` | O(1) on P¹ | both χ(O(1))−1·χ(O)=2−1=1 | duplicate; C03 |

- Source locators checked in the text: S16 §6.2, p.337 (S16 lines 2402–2432: Higgs sheaves, the G_m-gerbe over a smooth connected scheme, Serre duality, (6.1)); S16 §6.3 (S16 lines 2436–2441: strong generation); S16 §§6.10–6.11, printed pp.349–352 (S16 lines 2927–3095: purity, half dimension 1+(g−1)r²); Stacks Tags 04DZ and 03SI (STACKS lines 3033, 3130). Of the 15 seeded targets only §7.3 lies in changed or affected text; the other 14 were not re-read.
- Cross-roadmap citations resolved at this head: EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.20 (headings at README lines 1241, 1275, 1686; §3.20 is new in this pull request, the roadmap is on main); its downstream-consumers paragraph names this roadmap as consumer of §3.20. No "locally-free-locus contract" wording is left in this README.
- Library declarations opened at the pin: `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`, `vectorBundleDegree_congr`, `_free`, `_eq_eulerDegree_toInvertible` (`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`).
- Automatic checks: all passed on this head. Dependency check: `depcheck: 47 roadmaps, 192 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. The 37 files the pull request changes are the READMEs of its own roadmap folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 89, 99). The file is unchanged by this pull request; the five elaborated signatures match the README statements, no binder lost. A one-tactic probe (`first | simp | rfl | infer_instance | decide`) on a copy closes neither theorem.
- Record: no heading, layer or item removed or retitled. The contract `gap:fixed-source-good-lines` becomes a supplied-section paragraph; the other gap contracts are unchanged.
- Previous review (at 34bb553, same text of this folder and of the supplier's): no findings. Its C01, C02, C03 and N01 are not repaired and are restated above; C01 lies in untouched lines the change affects, C03 and N01 in untouched, unaffected text.
- Downstream use: the stable canonical Higgs moduli H_(r,d) of §7.3, 6 clauses: curve X/k → Conventions; coherent Higgs stack of class (r,d) over every field → EndoscopicTransferAndUnitaryTraceComparison §3.20(a)–(b); locally free open → §3.20(c); semistable locus in one bounded chart → §3.7(a), §3.20(b); scalar-stabilizer coarse quotient → AlgebraicModuliForArithmeticGeometry §4.19 with `gap:reductive-character-git`; deformation complex → §7.1, SchemeAndStackFoundations §§4.1, 4.5.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems (on main and at its two open heads) and SymmetricFunctions; the list of roadmaps closest in results is empty. TopologicalMirrorSymmetryForHitchinSystems imports Higgs stacks from EndoscopicTransferAndUnitaryTraceComparison and the stable canonical GL carrier from §7.3 here; nothing shared. The locally free canonical Higgs bundle stack has one owner, EndoscopicTransferAndUnitaryTraceComparison §3.20, cited here. The other open pull request that changes this roadmap (#4811) edits 29 other lines of this README (the HabiroNahmSeries citations), none of the three changed here nor lines 985 and 1449; no conflict in this folder.

Source independence: changed passages only; 3 passages compared (the changed *Needs:* line of §7.3, the Layer 7 dependency line and the supplier paragraph) with 1 source (S16 §§6.2–6.3, p.337), none shared; largest share S16, 64 of 79 parenthesised locator groups; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements; Layers 7–8 give the Mozgovoy–Schiffmann Higgs count (MS14, 2014), Layer 10 Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §§1, 6.

## Not verifiable

- M20, FH58, SPR66, HES81: settled as uncertified and cited by locator only; no changed passage depends on their text.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in S16 at §6.2, p.337: the source says the stack of Higgs sheaves of class (r,d) has dimension 2(g−1)r²; it should be that this is its virtual dimension, the stable open having dimension 2(g−1)r²+1 (rank one: 2g−1); affects nothing.

## For the human reviewers

- none
