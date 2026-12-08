# Review of ToricWeakFactorization (pull request #4746 at 62a78f3)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 21 lines changed since `4016394` finds no findings. The three small corrections of the previous review are repaired: the barycentric steps of 7.1 now name the complex each step subdivides and satisfy the hypothesis on S (recomputed on the orthant and on glued quadrants), the supplier contract for WeilConjectures §6.3 now says what that section states and what this roadmap assumes of it, and the description lists its dependencies; the title and description agree with this head. Two format notes are carried over, neither blocking, and the two reused examples remain for the human reviewers.

## N01 — The condition of Abramovich–Matsuki–Rashid (2.2.1) is called π-strongly convex there

2.1 (README line 349) and the docstring of `IsPiStrictlyConvex` (`Suggested.lean` line 130) credit the term π-strictly convex to (2.2.1); the source's (2.2.1) says "π-strongly convex" and uses "π-strictly convex" from Definition 3.1 on. Citing "(2.2.1), there called π-strongly convex; Definition 3.1" would let a reader find the word.

## N02 — The ℤ³ circuit of the second Check of 2.4 is Abramovich–Matsuki–Rashid, Example 1.3, and carries no locator

The vectors `v₁, …, v₄`, the two pairs of maximal cones and the lifted cone with heights 0, 0, 1, 1 (README lines 465–470) are those of the source's Example 1.3 and the cobordism that follows it; the determinants and the index-two remark are the README's own. A locator "(Abramovich–Matsuki–Rashid, Example 1.3)" would credit it, as the Check of 3.1 credits Matsuki.

## Previous findings

The previous review, of `4016394`, had no findings (no R-numbered point); its small corrections and format notes are accounted for here.

- C01 — repaired: the description now reads "Dependencies (the roadmaps whose sections the README consumes …): ConeComplexesAndSubdivisions, an open pull request, … and, on main, ScatteringDiagrams §1.1 … and WeilConjectures §6.3 … and §6.4".
- C02 — repaired: "§6.3 states it as a target of the proof route of its rational cycle comparison without fixing the form of projectivity; this roadmap assumes it in the function form of Conventions".
- C03 — repaired: "for d from the largest dimension of a cone of D down to 2, of the complex given by the steps for larger dimensions along its cells that are the d-dimensional cones of D", with the reason the hypothesis on S holds.
- N01 — not repaired: README 2.1 still cites "(Abramovich–Matsuki–Rashid, (2.2.1)" for π-strictly convex; written again as N01.
- N02 — not repaired: the ℤ³ Check of 2.4 still has no locator; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.1, barycentric steps (changed bullet) | orthant of `ℤ³`; quadrant; two quadrants glued along both rays; D with rays only | d = 3: star at (1,1,1), cones ⟨eᵢ,eⱼ,b⟩, each with one 2-face of the orthant; d = 2: S = three 2-faces, 6 cones = B. Quadrant: 2 cones. Glued: 4 cones ⟨rᵢ,b(Qⱼ)⟩. Rays only: empty range, B(D) = D | holds | none |
| 7.1, hypothesis on S at step d (changed bullet) | cone ⟨γ, b(τ₁), …, b(τ_k)⟩, dim γ ≤ d < dim τ₁ | a face holding some b(τᵢ) meets the relative interior of τᵢ, of dimension > d; other faces are faces of γ; d-dimensional only if γ itself | holds | none |
| 7.1, top step and regularity | step d = max dim; regular D | a d-dimensional cone has itself as its only d-face; star of a regular complex at a barycentre of a regular cell stays regular (supplier §5.1, last bullet) | holds | none |
| Contract WeilConjectures §6.3, consumed by 1.4 (changed bullet) | §6.3 on main, third API bullet; 1.4 route; Scope line on §6.3 | §6.3: "A proof route for the rational cycle comparison constructs a regular projective subdivision of every complete fan", "Include these … as targets"; no form of projectivity defined; 1.4 and Scope say "function form of Conventions" | agrees | none |
| 7.2 (cites the changed bullet) | route `D → B(B(D))`, `D_f → B(B(D_f))` | two applications of the 7.1 bullet; each B(·) regular and projective over its base (supplier §§5.1, 6.3), composition by §6.2 | holds | none |

The rows for the untouched statements stand as in the previous review, of `4016394`.

- Changed passages: two (the second API bullet of 7.1; the §6.3 bullet of "From TauCetiRoadmap.WeilConjectures"); no Lean statement changed; no file changed outside the folder. Of the seeded sample only 7.4 depends on a changed passage (it cites 7.1 for pullbacks, not the barycentric bullet); unaffected.
- Source locators read for the changed passages: abramovich-temkin2019 Lemma 3.4.1 (1), (2) and the proof of Lemma 3.4.2 (lines 706–755), §3.2 (6) (lines 622–624): the source states the barycentric subdivision as a sequence of simultaneous star subdivisions without the step-by-step hypothesis; the README's justification is its own.
- Cross-roadmap citations resolved again: ConeComplexesAndSubdivisions at its open head (§5.1 defines B by stars at barycentres in decreasing dimension down to the rays; §6.3 the generalized form; §§0.2, 1.1, 1.3, 1.4, 2.1, 3.1, 3.3, 4.1–4.4, 5.1, 5.2, 6.1–6.3, 8.1–8.3 all present); WeilConjectures §§6.2, 6.3, 6.4 on main.
- Automatic checks: all passed, none set aside. Dependency check output: `depcheck: 44 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives six `sorry` warnings and nothing else (unchanged file).
- Pull request text against the head: title (adds a roadmap) and description read sentence by sentence; the summary block's three paragraphs, the dependency sentence (ConeComplexesAndSubdivisions open; ScatteringDiagrams §1.1 for 0.4; WeilConjectures §6.3 for 1.4 and §6.4 for the Checks of 1.4 and 5.1; consumers TopologicalMirrorSymmetryForHitchinSystems and MotivesAndAlgebraicCycles; WeilConjectures §6.2 and ShimuraCompactifications §0.16 for toric schemes) and the folder's contents (README, `Suggested.lean`, `metadata.toml`; 23 declarations, none removed) agree with the README. Nothing contradicted, nothing unstated.
- Overlap check: read ConeComplexesAndSubdivisions, LogCalabiYauPairs, AnalyticToricGeometry, ScatteringDiagrams (as in the previous review; the change touches no ownership). Closed stars, star subdivisions at points, projective and barycentric subdivisions: owner ConeComplexesAndSubdivisions; common refinement of two fans: owner ScatteringDiagrams §1.1. Nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (abramovich-temkin2019 §3.2 (6), Lemma 3.4.1) and with WeilConjectures §6.3, none shared; largest share amr1999, 32 of about 105 citations, and contents compared with amr1999: independent, as in the previous review (the change adds, removes or reorders no layer).

Research link: Layers 5–6 are the fan form of the projective toroidal weak factorization of Abramovich–Karu–Matsuki–Włodarczyk 2002 (Theorem 2.7.1), the combinatorial step of weak factorization of birational maps; Layer 7 is Abramovich–Temkin 2019, Lemmas 3.3.1–3.5.1, for qe schemes. Rests on the sources read (akmw2002 §2.7, abramovich-temkin2019 §3) and the README's Downstream consumers.

## Not verifiable

- morelli1996, wlodarczyk1997, sumihiro1974 (uncertified) and deconcini-procesi1985 (waived): the attributions in 1.1, 1.3, 4.5 and 6.2 that rest on them alone were not read (untouched by this change).
- The description's sentence on AI assistance (the number of review rounds) is about the process and cannot be checked against the folder.

## Source issues

- none

## For the human reviewers

- The Check of 3.1 (README lines 514–520) restates, with credit and with its own coordinates, the six-cone example of matsuki2000, item 3 (a π-nonsingular, non-collapsible cobordism over the fan of ℙ²).
- The second Check of 2.4 (README lines 465–470) uses the vectors and the lifted cone of amr1999, Example 1.3, without a locator (N02); the determinant and index computations are the README's own.
