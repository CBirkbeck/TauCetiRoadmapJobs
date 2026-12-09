# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `6efc72c`. The change withdraws the declared good-lines contract and cites EndoscopicTransferAndUnitaryTraceComparison §3.20, which this pull request adds; I read §3.20 at this head clause by clause against the withdrawn contract and against what §7.3 takes from it (the coherent Higgs stack over every field, its good-line charts, the locally free open, the comparison with §3.6 when the characteristic does not divide r!), recomputed its chart rank and Checks, and found no finding. There are three small corrections and one format note, none blocking: §3.20 is missing from the ownership bullet and from the *Needs:* line of §7.1, whose route uses it (C01); the description does not say what changes in this roadmap (C02); and two remarks on untouched text carried over from the last review (C03, N01). Nothing is left for a human to decide.

## C01 — EndoscopicTransferAndUnitaryTraceComparison §3.20 is cited only in §7.3, though the ownership bullet and §7.1's route rest on what it now supplies

A reader of the scope section, which lists the constructions that "belong to the named suppliers", learns that the supplier's §§3.6 and 3.7 own the Higgs carriers. That reader cannot learn that the locally free open, with its comparison to the Hitchin stack, now belongs to §3.20. And an implementer of §7.1 is not pointed to the section that supplies its route. The bullet at line 1449 names §3.6 ("the reductive bundle Higgs stack") and §3.7 ("the all-field coherent canonical Higgs carrier … and the bounded Quot presentations of Higgs sheaves") only. The route of §7.1 (line 983) says "identify its locally free locus with the bundle carrier". That is §3.20(c), the open `Higgs^lf_α` with charts `[H_L^lf/GL_N]`, together with §3.20(d), the isomorphism `M_{GL_r,Ω_X} ≅ ⊔_d Higgs^lf_(r,d)` for finite k with char(k) ∤ r!. Yet the *Needs:* line of §7.1 (line 985) lists only §3.6 and §3.7.

Two additions would fix this. First, append to the bullet: "§3.20 owns the stack of coherent canonical Higgs sheaves with its good-line charts, its locally free open substack, and the identification of that open with the GL_r Hitchin stack of §3.6 over finite fields whose characteristic does not divide r!". Second, add "EndoscopicTransferAndUnitaryTraceComparison §3.20" to the *Needs:* line of §7.1; the Layer 7 dependency list (line 1048) already has it. §3.20 needs only §§3.1, 3.6 and 3.7 of its own roadmap, AlgebraicModuliForArithmeticGeometry §1.3 and AlgebraicCurves Layer 4, so neither citation creates a cycle. Both lines are untouched by the diff, but they record the ownership that this change sets up.

## C02 — The description does not say what changes in this roadmap

The bullet "Citations in 25 consumer roadmaps" names none of the 25 roadmaps. A reader of this roadmap therefore cannot tell from the description that its contract `gap:fixed-source-good-lines` is withdrawn and replaced by citations of EndoscopicTransferAndUnitaryTraceComparison §3.20. Those citations are in §7.3's *Needs:* line, the Layer 7 dependency list and the supplier paragraph. One line under that bullet would do, for example "CountingBundlesAndHallAlgebrasOfCurves: `gap:fixed-source-good-lines` becomes EndoscopicTransferAndUnitaryTraceComparison §3.20 (§7.3 and the supplier paragraph)". A list of the 25 consumers, with the gap each one closes, would do as well.

## C03 — Untouched text: §0.2 (README lines 67–80) and `bundleDegree` in `Suggested.lean` restate a definition the pinned Tau Ceti has

The pinned Tau Ceti declares `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` in `TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`. Its body, `eulerCharBelow k X E.obj.obj 2 - r * eulerCharBelow k X (InvertibleSheaf.trivial X).obj 2`, is the body of `bundleDegree`. The same file has `vectorBundleDegree_congr`, `vectorBundleDegree_free` and `vectorBundleDegree_eq_eulerDegree_toInvertible`, which are three of the interface bullets of §0.2. §0.2 is this roadmap's own item and keeps its statement. For a separate pull request, the repair is an `*In Tau Ceti:*` line in §0.2 naming these declarations, with `absIndecCount` using `FixedRank.vectorBundleDegree k E` in place of the local copy.

## N01 — Untouched text: about 95 README lines cite sources by line numbers of a private text extraction

Examples are "S16 line 2408" in §7.2 and §7.3 and "S16 line 2365" in §7.1. A reader holding the paper cannot resolve these. The section, equation and printed page stand beside each one, so the "; S16 line N" parts can be dropped in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Line 1520 (changed): §3.20(a) chart rank `N=d−r·deg L+r(1−g)` | P¹, V=O(d), L=O(−n); g=2, r=2, d=0, deg L=−3 | P¹: N=d+n+1=h⁰(O(d+n)); g=2: N=0+6−2=4=χ(L⁻¹⊗V) | agrees with χ(L,F) of the §3.7 paragraph; none |
| Line 1520: §3.20(a)–(c) over every field vs §7.3 "in every characteristic" | char 2, r=2 | §3.20(a)–(c): no characteristic hypothesis; only (d) needs char∤r!=2 | §7.3's all-characteristic carrier supplied; none |
| Line 1520: comparison with §3.6 | r=2, r=3 | §3.6 needs char∤\|W\|, W=S_r: \|W\|=2, 6; §3.20(d) char∤r!: 2, 6 | same excluded primes {2}, {2,3}; none |
| Line 1520: locally free open, rank one | r=1, genus g; V=O((d−1)x)⊕k(x) | Higgs^lf_(1,d)=Pic^d×H⁰(Ω), dim g+g=2g=2D (§7.3 Check D=g); torsion example degree (d−1)+1=d | proper open, agrees with §7.3; none |
| §3.20 Check and README line 1522 (bounded charts) | P¹, O(a)⊕O(−a), L=O(−n), a≥n+2 | h¹(O(n−a))=a−n−1≥1, outside chart; chart O(−m) needs m−a≥0 for generation | both Checks hold; none |
| §7.3 (*Needs:* changed, statement unchanged), S16 §6.2 p.337, §§6.10–6.11 pp.349–352 | r=1; g=2, r=2 | r=1: D=g, stack dim 2g−1; g=2,r=2: D=5, 2D=10, stable stack 2D−1=9=2(g−1)r²+1 | README correct; S16 p.337 gives 8 (source issue); none |
| Headline `nilpotent_matrix_count` | n=0,1,2 over 𝔽₂ | n=2: a=d, a²=bc gives 3+1=4=2²; n=1: 1=2⁰; n=0: 1=2^(0·0)=1 | agrees; none |
| Headline `absIndecCount_eq_of_degree` | P¹, r=0,1,2 | r=1: one line bundle per degree, 1=1; r=2: 0=0 (splitting); r=0: zero sheaf not indecomposable, 0=0 | agrees; none |
| Headline Schiffmann count (not statable; named in docstring) | genus one, pair (−1,−2), q=2 | P(1)=(1+1)(1+2)=6, as in Worked examples | agrees; none |
| C01: ownership of the locally free open | bullet line 1449 vs §3.20(c)–(d) | bullet: §§3.6, 3.7; §3.20(c) constructs Higgs^lf_α, (d) the comparison | omission; C01 |
| C03: `bundleDegree` vs pinned `vectorBundleDegree` | O(1) on P¹ | both χ₂(O(1))−1·χ₂(O)=2−1=1; bodies identical | duplicate; C03 |

- Source locators checked in the text: S16 §6.2, p.337 (S16 lines 2408–2432: Higgs stacks, the gerbe over a smooth scheme, Serre duality, (6.1)); S16 §6.3, p.337 (S16 lines 2436–2441: strong generation); S16 §§6.10–6.11, pp.349–352 (S16 lines 2969–3072: purity, Lagrangian half dimension 1+(g−1)r²). None of the 15 seeded targets lies in changed or affected text; they were not re-read.
- Cross-roadmap citations resolved at this head: EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.20 (headings at README lines 1241, 1275, 1686; §3.20 is new in this pull request, the roadmap is on main). The supplier's downstream-consumers paragraph names this roadmap as the consumer of §3.20. No "locally-free-locus contract" wording is left in this README.
- Library declarations opened at the pin: `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`, `vectorBundleDegree_congr`, `_free`, `_eq_eulerDegree_toInvertible` (`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`).
- Automatic checks: all passed on this head. Dependency check: `depcheck: 48 roadmaps, 195 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. No file changed outside the pull request's own roadmap folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 89, 99). The file is unchanged by this pull request. The five elaborated signatures match the README statements, with no binder lost. A one-tactic probe (`first | simp | rfl | infer_instance | decide`) on a copy of the file closes neither theorem.
- Record: no heading, layer or item is removed or retitled. The contract `gap:fixed-source-good-lines` becomes a supplied-section paragraph, and the other five gap contracts are unchanged. The board's plan still lists the slug; this is bookkeeping, not a remark.
- Previous review (of another pull request touching this folder): it had no findings. Its C01 and C02 concern that pull request's text, which is not in this head. Its C03 and N01 lie in untouched text, are not repaired, and are restated above.
- Downstream use: the stable canonical Higgs moduli H_(r,d) of §7.3, 6 clauses: curve X/k → Conventions; coherent Higgs stack of class (r,d) over every field → EndoscopicTransferAndUnitaryTraceComparison §3.20(a)–(b); locally free open → §3.20(c); semistable locus in one bounded chart → §3.7(a), §3.20(b); scalar-stabilizer coarse quotient → AlgebraicModuliForArithmeticGeometry §4.19 with `gap:reductive-character-git`; deformation complex → §7.1, SchemeAndStackFoundations §§4.1, 4.5.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems (on main and at the heads of its two open pull requests) and SymmetricFunctions; the list of roadmaps closest in results is empty. TopologicalMirrorSymmetryForHitchinSystems imports Higgs stacks from EndoscopicTransferAndUnitaryTraceComparison §§3.6–3.14 and the canonical stable GL carrier from §7.3 here, so nothing is shared. The locally free canonical Higgs bundle stack has one owner, EndoscopicTransferAndUnitaryTraceComparison §3.20, and this roadmap cites it. The other open pull request that changes this roadmap edits different lines, and its head does not conflict with this one in this folder.

Source independence: changed passages only; 3 passages compared (the changed *Needs:* line 1023, dependency line 1048 and supplier paragraph line 1520) with 1 source (S16 §§6.2–6.3, p.337), none shared; largest share S16, 64 of 79 parenthesised locator groups; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that absolutely indecomposable bundle counts on curves over finite fields are specializations of universal elements of K_g; Layers 7–8 give the Mozgovoy–Schiffmann Higgs count (MS14, 2014), and Layer 10 gives Mellit's integrality and degree independence (M18, 2018; M20, 2020). This rests on the README summary and S16 §§1, 6.

## Not verifiable

- M20, FH58, SPR66, HES81: settled as uncertified and cited by locator only; no changed passage depends on their text.

Automatic checks set aside as false positives: the check for files changed outside the roadmap folder, run by hand without the pull request's list of its own folders, listed the README files of the 36 other roadmap folders that this pull request owns.

## Source issues

- **Error** in S16 at §6.2, p.337: the source says the stack of Higgs sheaves of class (r,d) has dimension 2(g−1)r²; it should be that this is its virtual dimension, the stable open alone having dimension 2(g−1)r²+1 (rank one: 2g−1); affects nothing.

## For the human reviewers

- none
