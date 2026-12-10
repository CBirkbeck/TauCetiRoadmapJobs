# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4856 at 146eab3)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since `70e094a`, and a first reading of the title and description as they now stand. The two changed lines add EndoscopicTransferAndUnitaryTraceComparison §3.20 to the *Needs:* line of §7.1 and to the ownership bullet, which is what the previous review asked for; §3.20 is unchanged since that review and states what both lines say of it, and every sentence of the description about this roadmap agrees with the head. No finding; two small corrections and one format note, all on text this pull request does not touch, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: §0.2 and `bundleDegree` in `Suggested.lean` restate a definition the pinned Tau Ceti has

The pinned Tau Ceti declares `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` in `TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`, with the body of `bundleDegree` (the Euler characteristic of E minus r times that of the structure sheaf; on O(1) over P¹ both give 2−1=1), and `vectorBundleDegree_congr`, `vectorBundleDegree_free` and `vectorBundleDegree_eq_eulerDegree_toInvertible`, which are three of the interface bullets of §0.2. §0.2 is this roadmap's own item and keeps its statement. For a separate pull request: an `*In Tau Ceti:*` line in §0.2 naming these declarations, and `absIndecCount` stated with `FixedRank.vectorBundleDegree k E` in place of the local copy.

## C02 — Five supplier contracts of this roadmap stay declared, as on `main`

The supplier contracts still carry `gap:coherent-ext-serre-duality` (SchemeAndStackFoundations), `gap:reductive-character-git` (AlgebraicModuliForArithmeticGeometry), `gap:complete-adams-series` (HabiroNahmSeries), `gap:macdonald-admissibility` (QSeriesPartitionsAndMockModularForms) and `gap:affine-bundle-compact-shift` (EtaleDualityAndPerverseSheaves), and the *Needs:* lines of §§7.1 and 7.3 still say "and its coherent-duality contract" and "and its reductive-character-GIT contract". All five are on `main` and this pull request does not claim to close them. Each is repaired as the good-lines contract was here: state it in the supplier as a new section at the end of its layer and cite that section, or state it in this roadmap if it is special to it.

## N01 — Untouched text: README lines cite sources by line numbers of a private text extraction

Examples are "S16 line 2365", "MS14 line 219" and "MS14 line 386" in the locator sentence of §7.1. A reader holding the paper cannot resolve them; the section, theorem and printed page stand beside each one, so the "; S16 line N" parts can be dropped in a separate pull request.

## Previous findings

The review of `70e094a` had no finding (no R-numbered point). Its small corrections and format note:

- C01 of that review — repaired: the *Needs:* line of §7.1 now ends its supplier run with "EndoscopicTransferAndUnitaryTraceComparison §3.20", and the ownership bullet says "§3.20 owns the stack of coherent canonical Higgs sheaves with its good-line charts, its locally free open substack, and the identification …".
- C02 of that review — repaired: the description now has a bullet for this roadmap, "gap fixed-source-good-lines … becomes a citation of that roadmap's new §3.20", naming §§7.1 and 7.3, the Layer 7 dependencies, the supplier contract and the scope list.
- C03 of that review — not repaired (untouched text): restated as C01 above.
- N01 of that review — not repaired (untouched text): restated as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §7.1 *Needs:* (changed): route step "identify its locally free locus with the bundle carrier" vs §3.20(c)–(d) | r=1; r=2, 3 | r=1: Higgs^lf_(1,d)=Pic^d×H⁰(Ω), dim g+g; (d) needs char∤r!: 2, 6 = Weyl order of GL_2, GL_3 in §3.6 | §3.20 supplies the step; none |
| Ownership bullet (changed): "good-line charts" vs §3.20(a) rank `N=d−r·deg L+r(1−g)` | g=1, r=2, d=3, deg L=0; P¹, O(d), L=O(−n) | g=1: N=3=χ(L⁻¹⊗V)=3; P¹: N=d+n+1=h⁰(O(d+n)) | agree; none |
| Ownership bullet: "over finite fields whose characteristic does not divide r!" vs §3.20 hypotheses | char 2, r=2 | (a)–(c) carry no characteristic hypothesis; only (d) excludes char 2 | bullet matches; none |
| §7.1 (sampled; statement unchanged): bound d>binom(r,2)(2g−2), MS14 Corollary 3.3, p.6 | r=1; r=2, g=2 | MS14: degree >binom(r,2)·l, l=deg K=2g−2; r=1: d>0; r=2, g=2: d>2, HN gap ≤2 gives μ_min>(d−2)/2>0 | agrees; none |
| §7.1 Check: Higgs self-Ext of k_x has dimensions 1, 2, 1 vs MS14 Corollary 2.2 | T=k_x, θ=0 | χ=1−2+1=0; MS14: χ=−l·rk·rk=0 for rank 0 | agrees; none |
| §7.1: long exact sequence and degree-two Ext, MS14 Theorem 2.1, p.4 | columns Hom, Ext¹ | seven-term sequence ending Ext¹(E,F(D))→Ext²→0; homological dimension 2 | agrees; none |

The rows for untouched statements stand as in the previous review, of `70e094a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | EndoscopicTransferAndUnitaryTraceComparison §3.20 | yes (new in this pull request; unchanged since `70e094a`) | yes | (c) locally free open as the stack of canonical Higgs bundles; (d) comparison with §3.6 |
| §7.1 | EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7 | yes | yes | §3.7 defines coherent canonical Higgs sheaves, slope stability with μ=+∞ on torsion |
| §7.1 | AutomorphicSpectralTheory §§6.22c, 6.24 | yes | yes | §6.22c: θ-invariant HN filtration; §6.24: two-term complex `[Hom(B,A)→Hom(B,A)⊗ω]`, same differential sign |
| §7.1 | GlobalShtukasAndFunctionFieldLanglands §§0.1, 0.5–0.6, 0.13 | yes | yes (headings: bundles on the curve, slopes and HN data, bounded loci, mass identities) | unchanged citation |
| §7.1 | SchemeAndStackFoundations §§1.18–1.21, 2.18, 2.20, 3.3, 3.6–3.7 | yes | yes, except coherent Serre duality without local freeness, which stays a declared contract | C02 |
| §7.3 | EndoscopicTransferAndUnitaryTraceComparison §§3.6–3.7, 3.20 | yes | yes | (a)–(b) charts and semistable open in one chart, (c) open |
| §7.3 | AlgebraicModuliForArithmeticGeometry §§1.3, 4.19 | yes | yes, except character-linearized GIT, which stays a declared contract | C02 |
| §7.3 | SchemeAndStackFoundations §§1.18–1.21, 4.1, 4.5, 4.14 | yes | yes (headings: stacks, thickenings, obstruction theories, Quot schemes) | unchanged citation |

- Source locators checked in the text: MS14 §2.1, Theorem 2.1 and Corollaries 2.2–2.4, printed p.4 (MS14 lines 219–240); MS14 Corollary 3.3, printed p.6 (MS14 lines 386–398). Of the 15 seeded targets, §§7.1 and 7.3 lie in changed lines; §7.3's locators were read by the previous review and its statement is unchanged; the other 13 were not re-read.
- Cross-roadmap citations resolved at this head: 8 groups (table above); EndoscopicTransferAndUnitaryTraceComparison §3.20 read in full, its text identical to the one the previous review read; its downstream-consumers paragraph names this roadmap for §3.20.
- Title and description: read live at this head. The bullet on this roadmap names five places (the *Needs:* lines of §§7.1 and 7.3, the Layer 7 dependencies, the supplier paragraph, the ownership bullet): these are the five changed lines against `main`, and no other line of the folder changes. No heading, layer or Lean declaration is removed or added. The new-units table lists §3.20. The sentence that #4811 also edits this README is true; a trial merge of the two heads conflicts only in `TauCetiRoadmap/QSeriesPartitionsAndMockModularForms/README.md`, not in this folder.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 34 roadmaps, 174 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 89, 99); the file is unchanged by this pull request.
- Changes outside the folder: every file the pull request changes is a `README.md` or `Suggested.lean` of one of its own roadmap folders.
- Record: no layer or item removed or retitled against the merge base.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems and SymmetricFunctions as in the previous review; the list of roadmaps closest in results is empty; nothing shared. The locally free canonical Higgs bundle stack has one owner, EndoscopicTransferAndUnitaryTraceComparison §3.20, cited here. Two-adder note: §2.17 of that supplier is added by several open pull requests (the second to merge renumbers its addition and its citations); this roadmap cites only §3.20, which no other open pull request adds.

Source independence: changed passages only; 2 passages compared (the changed *Needs:* line of §7.1 and the ownership bullet) with 2 sources (MS14 §§2–3; S16 §6.2), none shared; largest share S16, as in the previous review; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements; Layers 7–8 give the Mozgovoy–Schiffmann Higgs count (MS14, 2014), Layer 10 Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §§1, 6.

## Not verifiable

- M20, FH58, SPR66, HES81: settled as uncertified and cited by locator only; no changed passage depends on their text.
- The description's counts over the whole pull request (58 declarations, 55 units, 26 consumers) were not recounted here; only its sentences about this roadmap were checked.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in S16 at §6.2, p.337: the source says the stack of Higgs sheaves of class (r,d) has dimension 2(g−1)r²; it should be that this is its virtual dimension, the stable open having dimension 2(g−1)r²+1 (rank one: 2g−1); affects nothing.

## For the human reviewers

- none
