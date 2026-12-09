# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 58 changed lines since `7d85c93`. The change turns the declared complete-Adams gap into citations of HabiroNahmSeries §5.8 (16 *Needs:* lines, 8 dependency lists, the scope sentence and four supplier paragraphs); the folder is unchanged since the previous review, which had no findings. I read §5.8 at this head against each clause of the rewritten contract and against the rings in which this roadmap takes Exp and Log, recomputed the sampled target in changed text (§5.8, Schiffmann's Lemma 5.5) on five partitions, and found no finding. Three small corrections and one format note remain, none blocking: one in the changed text (C01), one on the pull request's description (C02), and two on untouched text for a later pull request (C03, N01). Nothing is left for a human to decide.

## C01 — The HabiroCyclotomicCompletions paragraph credits HabiroNahmSeries §5.8 with the reciprocal-coordinate Adams operations, which this roadmap's §0.1 defines

An implementer who follows the supplier contract to find ψ_l on K_g will look in HabiroNahmSeries §5.8 and not find it there. The paragraph "From TauCetiRoadmap.HabiroCyclotomicCompletions" (README line 1544) ends "The inverse logarithm and the additional reciprocal-coordinate Adams operations belong to the extension of HabiroNahmSeries §5.8", and says before that that §5.8 "extends these operations to the curve coefficient rings". §5.8 takes the family as a hypothesis ("let (ψ_r)_(r≥1) be ring endomorphisms of R with ψ₁=id, ψ_rψ_s=ψ_(rs) and the scaling condition") and constructs nothing on K_g; §0.1 of this README (line 49) is where "Adams ψ_l raises all torus coordinates to the l-th power and extends to K_g", and the SchemeKTheoryOperations paragraph at line 1540 says the same.

A wording that is true: "HabiroNahmSeries §5.8 extends the plethystic exponential, with its inverse logarithm, to the curve coefficient rings, with agreement under the Laurent-series specialization; the reciprocal-coordinate Adams operations on K_g are those of §0.1, which §5.8 takes as its coefficient family."

## C02 — The pull request's title does not cover this roadmap, and the description does not say what changes in it

The title speaks of gaps "of the analytic, explicit and Diophantine number theory roadmaps", and the description says the pull request "closes 47 of them in analytic, explicit and Diophantine number theory"; this roadmap is none of these, and the 27 consumers are not named. A reader cannot tell that this roadmap's complete-Adams gap is now HabiroNahmSeries §5.8, nor that its contract now asks for Adams operations that scale the filtration where it asked for continuous ones. One line under "Citations in 27 consumer roadmaps" would do, for example: "CountingBundlesAndHallAlgebrasOfCurves: the complete-Adams gap becomes HabiroNahmSeries §5.8 (16 *Needs:* lines, the scope sentence and four supplier paragraphs)".

## C03 — Untouched text: §0.2 (README lines 69–80) and `bundleDegree` in `Suggested.lean` (line 62) restate a definition the pinned Tau Ceti has

The pinned Tau Ceti declares `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` in `TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean` with the body `eulerCharBelow k X E.obj.obj 2 - r * eulerCharBelow k X (InvertibleSheaf.trivial X).obj 2`, which is `bundleDegree`'s body, and the same file has `vectorBundleDegree_congr`, `vectorBundleDegree_free` and `vectorBundleDegree_eq_eulerDegree_toInvertible`, three of §0.2's interface bullets. §0.2 is this roadmap's own item and keeps its statement; the repair is an `*In Tau Ceti:*` line in §0.2 naming these declarations, with `absIndecCount` in `Suggested.lean` using `FixedRank.vectorBundleDegree k E` in place of the local copy.

## N01 — Untouched text: about 97 README lines cite sources by line numbers of a private text extraction

Examples: "S16 line 81" in §0.1, "S16 line 2107" in §5.8, "S16 line 2034" in §5.10. A reader holding the paper cannot resolve them; the section, equation and printed page stand beside each one, so the "; S16 line N" parts can be dropped.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §5.8 positive-arm product (sampled; *Needs:* changed), S16 Lemma 5.5, p.333 | λ=(2), (1,1), (2,1), (2,2), (3) | exponent sum vs ∑ q^(−1−leg)z^arm over arm>0: q⁻¹z; 0; q⁻²z; (q⁻¹+q⁻²)z; q⁻¹z+q⁻¹z² on both sides | agrees with source and Check; none |
| HabiroNahmSeries §5.8 contract (changed, line 1536) | ℚ[[t]], ψ_r(t)=t^r | ∑t^r/r=−log(1−t): Exp(t)=(1−t)⁻¹ (t² coeff 1), Exp(−t)=1−t (0), Log((1−t)⁻¹)=t | §5.8 (i), (ii), (iii), (vi) cover each clause; none |
| "scale the filtration" replacing "continuous" (line 1536) | ψ_r=id on ℚ[[t]] | partial sums of ∑ψ_r(t)/r mod t²: t, 3t/2, 11t/6: divergent; with ψ_r(t)=t^r, r-th term in F^r | new wording is the needed hypothesis; none |
| Consumer ring K_g[[z,T]] (S16 §1.4, pp.302–303) under §5.8 (iv) | R₀=K_g, t=(z,T), ψ_l(α_i)=α_i^l | F¹=zK_g[[z,T]]+TK_g[[z,T]] is S16's domain of Exp; ψ_l(z^iT^j)=z^(li)T^(lj) ∈ F^(l(i+j)) | hypotheses hold; none |
| §5.8 (v) coefficient family against §5.1 | F=(T;q)_∞ | log F=∑T^m/(m(q^m−1))=∑ψ_m(T/(q−1))/m, so Log F=T/(q−1), L₁=1; ψ₂((q−1)⁻¹)=1/3 at q=2 | agrees; none |
| §5.10 (cites §5.8) | λ empty; one box | empty: Exp(Xz/((q−1)(1−z))); one box: q^(g−1)J_(1)H_(1)=P(1)/((q−1)(1−z)) with J_(1)=q^(1−g)P(1)/(q−1), H_(1)=1/(1−z) | consistent with §5.9; none |
| Headline `nilpotent_matrix_count` | n=0,1,2 over 𝔽₂ | n=2: 0, E₁₂, E₂₁, all-ones: 4=2²; n=1: 1=2⁰; n=0: 1=2⁰ (0·(0−1)=0 in ℕ) | agrees; none |
| Headline `absIndecCount_eq_of_degree` | P¹, r=0,1,2 | r=1: 1=1 for all d; r=2: 0=0; r=0: zero sheaf excluded, 0=0 | agrees; none |
| Headline Schiffmann (§§4.9, 6.3; not statable, named in docstring) | rank one, pair (−1,−2), q=2 | A=P(1)=(1+1)(1+2)=6 | agrees with Examples; none |
| C01: line 1544 attribution | §5.8 hypothesis vs §0.1 line 49 | §5.8: (ψ_r) given; §0.1: ψ_l defined on K_g | owner is §0.1; C01 |
| C03: `bundleDegree` vs pinned `vectorBundleDegree` | O(1) on P¹ | both χ₂(E)−rχ₂(O)=2−1=1 | same body; C03 |

- Source locators checked in the text: S16 Lemma 5.5 and (5.17), printed p.333 (S16 lines 2108–2130); S16 §1.4, pp.302–303 (S16 lines 223–247) for the Adams operators, Exp and Log. Of the 15 sampled targets only §5.8 lies in changed text; the other 14 are in untouched, unaffected text.
- Cross-roadmap citations resolved: HabiroNahmSeries §5.8 at this head, clauses (i)–(vi), and its "Downstream consumers" line naming this roadmap; SchemeKTheoryOperations §§6.2.1–6.2.2 (headings present at this head and on main); HabiroNahmSeries, SchemeKTheoryOperations and HabiroCyclotomicCompletions are all on main.
- Library declarations opened at the pin: `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` and `vectorBundleDegree_congr`, `_free`, `_eq_eulerDegree_toInvertible` (`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`).
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 195 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. Files changed outside the pull request's own roadmap folders: none.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 89, 99); the file is unchanged by this pull request. The five elaborated signatures equal the README statements, no binder lost.
- One-tactic probe (`first | simp | rfl | infer_instance | decide`) on a scratch copy closes neither theorem. No padding.
- Record: no heading, layer or item removed or retitled; the complete-Adams gap paragraph becomes a supplied-section paragraph, and no "complete-Adams" wording is left in the README; the other five gap contracts are unchanged.
- Previous review: no findings; its C01, C02, C03 and N01 are not repaired (the folder and the description are unchanged) and are restated above.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems, GlobalShtukasAndFunctionFieldLanglands, SymmetricFunctions; nothing shared. No open pull request changes this roadmap or drops an id it cites; HabiroNahmSeries §5.8 is the single owner of Exp/Log over complete Adams-filtered algebras, and this roadmap cites it.

Source independence: changed passages only; 5 passages compared (the scope sentence at line 1451 and the supplier paragraphs at lines 1536, 1540, 1544, 1550) with 1 source (S16 §1.4, pp.302–303), none shared; largest share S16, 84 of 102 parenthesised locators; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements of K_g; Layer 8 is the Mozgovoy–Schiffmann Higgs count (MS14, 2014); Layer 10 is Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §1.

## Not verifiable

- M20, FH58, SPR66, HES81: settled as uncertified and cited by locator only; no changed passage depends on their text.

## Source issues

- none

## For the human reviewers

- none
