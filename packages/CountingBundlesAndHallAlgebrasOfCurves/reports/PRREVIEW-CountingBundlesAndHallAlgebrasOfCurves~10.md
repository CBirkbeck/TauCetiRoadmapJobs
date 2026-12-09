# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 58 changed lines since `7d85c93`. The change replaces the declared complete-Adams gap with citations of HabiroNahmSeries §5.8 (16 *Needs:* lines, 8 dependency lists, the scope sentence and four supplier paragraphs). I checked that §5.8 at this head supplies each clause of the rewritten contract and covers every ring in which this roadmap takes Exp or Log, including Schiffmann's K_g[[z,T]]. The new "scale the filtration" wording is the right condition, not a weakening. The sampled targets in the changed sections (§0.1, §8.3, §11.6) agree with their sources. There are no findings. There are four non-blocking remarks: one small correction in the changed text (C01), one about the pull request's description (C02), and one small correction and one format note about untouched text for a later pull request (C03, N01). Nothing is left for a human to decide.

## C01 — The HabiroCyclotomicCompletions paragraph credits HabiroNahmSeries §5.8 with the reciprocal-coordinate Adams operations, which this roadmap defines in §0.1

An implementer who follows the supplier contract to build ψ_l on K_g will look in HabiroNahmSeries §5.8 and not find it. The paragraph "From TauCetiRoadmap.HabiroCyclotomicCompletions" (README line 1544) ends: "The inverse logarithm and the additional reciprocal-coordinate Adams operations belong to the extension of HabiroNahmSeries §5.8." Its second sentence likewise says §5.8 "extends these operations", meaning the substitutions q↦q^m, to the curve coefficient rings. But §5.8 takes the family (ψ_r) as a hypothesis: "let (ψ_r)_(r≥1) be ring endomorphisms of R with ψ₁=id, ψ_rψ_s=ψ_(rs) and the scaling condition". It constructs no operation on K_g. This roadmap's own §0.1 (line 49) defines them: "Adams ψ_l raises all torus coordinates to the l-th power and extends to K_g". The SchemeKTheoryOperations paragraph two lines above (line 1540) and the §5.1 paragraph ("the coefficient Adams structure on R_g is additional") say the same.

A possible wording for the two sentences: "HabiroNahmSeries §5.8 extends the plethystic exponential, with its inverse logarithm, to the curve coefficient rings, with agreement under the Laurent-series specialization; the reciprocal-coordinate Adams operations on K_g are those of §0.1, which §5.8 takes as its coefficient family."

## C02 — The pull request's title and description do not say that this roadmap on `main` is revised

The title ("…supplier gaps of the analytic, explicit and Diophantine number theory roadmaps") and the sentence "This pull request closes 47 of them in analytic, explicit and Diophantine number theory" do not cover this roadmap. The description names the suppliers but none of the 27 consumers it revises. As a result, a reader of the pull request cannot tell that this roadmap's `gap:complete-adams-series` now cites HabiroNahmSeries §5.8, or that its contract now asks for Adams operations that scale the filtration rather than continuous ones. One line under "Citations in 27 consumer roadmaps" would fix this, for example: "CountingBundlesAndHallAlgebrasOfCurves: `gap:complete-adams-series` becomes HabiroNahmSeries §5.8 (16 *Needs:* lines, the scope sentence and the HabiroNahmSeries, SchemeKTheoryOperations, HabiroCyclotomicCompletions and SchurWeyl contracts)". A title such as "Close 47 declared supplier gaps" would also stop excluding it.

## C03 — Untouched text: §0.2 (README lines 69–80) and `bundleDegree` in `Suggested.lean` (line 62) restate a definition that the pinned Tau Ceti now has

The pinned Tau Ceti (2fd255d) declares `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` in `TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`. Its body is the same as `bundleDegree`'s: `eulerCharBelow k X E.obj.obj 2 − r · eulerCharBelow k X (InvertibleSheaf.trivial X).obj 2`. The same file proves isomorphism invariance (`vectorBundleDegree_congr`), degree zero for the trivial bundle (`vectorBundleDegree_free`) and the rank-one comparison with `InvertibleSheaf.eulerDegree` (`vectorBundleDegree_eq_eulerDegree_toInvertible`). These are three of §0.2's API bullets. §0.2 is this roadmap's own item, so it keeps its statement. The smallest repair is an `*In Tau Ceti:*` line in §0.2 naming these declarations, plus `absIndecCount` in `Suggested.lean` using `FixedRank.vectorBundleDegree k E` in place of the local copy.

## N01 — Untouched text: about 95 README lines cite sources by the line numbers of a private text extraction

Examples are "S16 line 81" in §0.1 (line 49), "MS14 line 481" in §8.3 and "S16 line 3116" in §11.6, 152 occurrences in all. A reader holding the published paper cannot resolve them. The section, theorem and printed page already stand beside each one, so the `; S16 line N` parts can simply be dropped.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| HabiroNahmSeries §5.8 contract (changed, line 1536) | ℚ[[t]] with ψ_r(t)=t^r | Exp(t)=exp(∑t^r/r)=(1−t)⁻¹, t² coefficient 1; Exp(−t)=1−t, coefficient 0; Log((1−t)⁻¹)=∑_n(t^n/n)∑_{r∣n}μ(r)=t | agrees with §5.8 (i), (iv), and the line 1544 Check; none |
| "scale the filtration" replacing "continuous" (line 1536) | ψ_r=id on ℚ[[t]] (continuous, not scaling) | partial sums of ∑ψ_r(t)/r mod t²: t, 3t/2, 11t/6 — divergent; scaling ψ_r(t)=t^r converges | new wording is the needed condition; none |
| Consumer ring K_g[[z,T]] (S16 §1.4, pp.302–303) under §5.8 (iv) | R₀=K_g, t=(z,T), ψ_l(α_i)=α_i^l | F¹=(z,T)=S16's augmentation ideal; ψ_l(z^iT^j) has degree l(i+j)≥l(i+j) | hypotheses hold; none |
| §5.1/§5.8 (v) normalization L_n=(q−1)[t^n]Log F | F=(T;q)_∞; q=2 | log F=∑T^m/(m(q^m−1)) ⇒ Log F=T/(q−1), L₁=1, others 0; ψ₂((q−1)⁻¹)=1/3 vs (q−1)⁻²=1 | agrees with Conventions Check; none |
| §2.3 second form via §5.8 (iii) | x=∑A^{≥0}T^rz^d/(q−1) | ev(ψ_l x)=∑A_{X_{F_{q^l}}}^{≥0}T^{lr}z^{ld}/(q^l−1) gives the first identity; one line species, q=2: 1,1,2/3 both sides | agrees; none |
| §4.9 rank-one Check under §5.8 Log | N/N₀ ∈ 1+(T) | only r=1 reaches T¹: [T]Log=P(1)/((q−1)(1−z)); ×(q−1) → P(1)/(1−z) | agrees; none |
| §0.1 (sampled; *Needs:* changed) | g=1; g=0; q=2 | S16 §1.1 p.299 localizes ℚ[T_g]^{W_g} at q^l−1; §1.4: ψ_l raises α_i, z, T; a+q/a invariant, a not; R_0=ℚ[q^±] | agrees; none |
| §8.3 (sampled; *Needs:* changed) | y²+y=x³ over 𝔽₄; coprime conversion | MS14 Cor 4.5 p.9 Ω_K=qA; A=9, Ω=36, #H=4¹·9=36, stack mass 12; q↦char gives 18; (q−1)q^{(g−1)r²}H=q^D A | agrees; none |
| §8.2 ↔ §8.3 ↔ genus-one headline | same curve over 𝔽₂, (2,0) | mass 12+8+6+4=30 (4·3, (16/6)·3, (4/2)·3, (4/3)·3); 30−18−6=6=Ω(2,0); Ω=qA ⇒ A=3=P_E(1) | consistent; none |
| §11.6 (sampled; *Needs:* changed) | rank one; conjecture (ii) | S16 §8.1 (ii) p.353, Conj. 8.2–8.4 pp.354–355; A_{g,1,d}(0)=P(1) at α=0 is 1 = root multiplicity 1. (ii) asks less than S16 (no invariant representative) | agrees; none (untouched) |
| Headline `nilpotent_matrix_count` | n=0,1,2 over 𝔽₂ | n=2: a=0 gives 3 (bc=0), a=1 gives 1 (b=c=1): 4=2²; n=0,1: 1=q⁰ | agrees; none |
| Headline `absIndecCount_eq_of_degree` | P¹, r=0,1,2 | r=1: 1=1; r=2: 0=0 (indecomposables on P¹ are lines); r=0: 0=0 | agrees; none |
| Headline Schiffmann (§§4.9, 6.3; not statable, named in docstring) | formal pair (−1,−2), q=2 | A_{g,1,d}=P(1)=(1+1)(1+2)=6, README Examples 6 | agrees; none |
| C01: line 1544 attribution | §5.8 hypothesis vs §0.1 line 49 | §5.8: (ψ_r) given; §0.1: ψ_l defined on K_g | owner is §0.1; C01 |
| C03: `bundleDegree` vs pinned `vectorBundleDegree` | O(1) on P¹ | both bodies χ₂(E)−rχ₂(O): 2−1=1 | identical; C03 |

- Source locators checked in the text: 3, the sampled targets in changed sections. §0.1: S16 §1.1 p.299 (S16 lines 97–109) and §1.4 pp.302–303 (S16 lines 209–245). §8.3: MS14 Theorem 4.3 p.8, Corollaries 4.4–4.5 p.9 (MS14 lines 505–588). §11.6: S16 §8.1–8.3 pp.353–355 (S16 lines 3138–3221). The other 12 sampled targets lie in untouched, unaffected text.
- Cross-roadmap citations resolved: HabiroNahmSeries §5.8 at this head (clauses (i)–(vi) against each clause of line 1536) and §5.1 (L_n convention). SymmetricFunctions §4.5 on main was read for ownership. `roadmaps overlaps HabiroNahmSeries`: no other open pull request changes it.
- Library declarations opened at the pin: `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`, `vectorBundleDegree_congr`, `vectorBundleDegree_free`, `vectorBundleDegree_eq_eulerDegree_toInvertible` (`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`, pin 2fd255d).
- Gate (my run): every scanner 0 except outside-folder=44, all of them this pull request's own folders; the outside-folder diff with them excluded is empty. Dependency check: `depcheck: 48 roadmaps, 195 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. HabiroNahmSeries (merge order 369) precedes this roadmap (398), and both are on main.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with only `sorry` warnings at lines 89 and 99 (the file is unchanged by this pull request). `#check @` on all five declarations in a scratch copy: the types equal the README statements, and no binder is lost.
- One-tactic probes: `simp` makes no progress on `nilpotent_matrix_count`, and `simp [absIndecCount]` leaves both `Nat.card` sides of `absIndecCount_eq_of_degree`. No padding.
- Record: no heading, layer or item is removed or retitled. The complete-Adams gap contract becomes a supplied-section paragraph, and the other five declared gaps are unchanged.
- Previous review: its three findings were recorded as repaired, and the repairs stand at this head (ArtinAlgebras §§0.1, 0.3–0.4, 0.6 at README lines 173–189; the rank-one `fixedRankOneEquiv` bullet of §0.2; the Mellit bullet of the `Suggested.lean` docstring).

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems, GlobalShtukasAndFunctionFieldLanglands, SymmetricFunctions; nothing shared. The first consumes §§7.1 and 7.3, and the second is a supplier. SymmetricFunctions §4.5 owns the plethystic exponential on the completed ring of symmetric functions over a special λ-ring, a different object from the Exp/Log over arbitrary complete Adams-filtered algebras that HabiroNahmSeries §5.8 owns and this roadmap cites. No open pull request drops an id this roadmap cites, or changes this roadmap.

Source independence: changed passages only; 5 passages compared (the scope sentence at line 1451 and the supplier paragraphs at lines 1536, 1540, 1544, 1550) with 1 source (S16 §1.4, pp.302–303, where the Adams operators and Exp/Log are defined), none shared; largest share S16, 89 of 130 locators; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, Annals 2016) that absolutely indecomposable bundle counts over finite fields are specializations of universal elements of K_g; Layer 8 is the Mozgovoy–Schiffmann identity Ω_K = qA (MS14, 2014) for Higgs counts; Layer 10 is Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary, S16 §1 and MS14 §4.

## Not verifiable

- M20 (Theorems 1.1 and 5.2): settled uncertified and cited by locator only; no changed passage depends on its text.
- FH58, SPR66, HES81: settled uncertified; no changed passage depends on them.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review (so that no other roadmap is edited unseen) flagged the 44 files of the other roadmap folders this pull request changes; when run on this roadmap alone it does not know that the pull request names all of those folders as its own, each with a review of its own, so none of them is a change outside the folder.

## Source issues

- **Misprint** in MS14 at the proof of Theorem 4.3, p. 8: the source writes the stack count of the contribution of E with subscript D, after defining the stack of positive Higgs bundles with the canonical twist; it should be the canonical twist K, as the fibre Hom(E, E⊗K) in the same sentence shows; affects nothing.

## For the human reviewers

- none
