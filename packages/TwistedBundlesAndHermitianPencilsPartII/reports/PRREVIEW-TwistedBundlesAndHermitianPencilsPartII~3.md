# Review of TwistedBundlesAndHermitianPencilsPartII (pull request #7915 at a2ea18b)
**Verdict:** accepted

**Summary.** Accepted with no findings: an incremental re-review of the 14 lines changed since 77b9f38 and of the pull request's title and description. The four changed passages (the sentence on values in Convention (i), the finiteness citation in the route of 2.2(e), two library paths) are correct, and the description now agrees with the head: it names the three supplier READMEs, the two suppliers that must merge first and the ids other open pull requests also add. Two small corrections and two format notes remain, none blocking. One licence question is left for the human reviewers.

## C01 — Other open pull requests add the same two supplier ids

This pull request adds AlgebraicModuliForArithmeticGeometry §1.10, and so does #7685 (with §§1.8–1.9, on other subjects); it adds SchemeAndStackFoundations §4.26, and so do #7690, #8268 and #8589, each with a different section. The second to merge renumbers its addition and its citations. The description now says this and names the places in this README whose citations follow (2.1, 2.2, the Conventions, Layer 2's Dependencies, the Scope and the supplier contracts); nothing more is asked before the merge.

## C02 — The supplier contract still gives SchemeAndStackFoundations §4.27(b) its hypothesis "projective", which the section no longer has

Under "From TauCetiRoadmap.SchemeAndStackFoundations" (line 1316) the summary of §4.27(b) reads "for X projective, geometrically normal and geometrically connected over k of dimension at least 2". At this head §4.27(b) is stated for the section's standing X (connected and proper over k, with an ample L) without "projective". The summary is a true special case, and 2.2(f) uses only (a), so no result is touched; dropping "projective" makes the contract match the section it summarises.

## N01 — In the added AlgebraicVectorBundles §4.3, the *Needs:* line still has no blank line before it

In `TauCetiRoadmap/AlgebraicVectorBundles/README.md` the *Needs:* line follows the last line of the route for (c) directly, so it renders inside that paragraph. A blank line before it, inside the new unit, fixes this.

## N02 — The docstring of `exists_frobenius_factorization` uses the title of 4.1(d) for 4.1(f)

Unchanged: the docstring (`Suggested.lean` line 241) is headed "README 4.1(f), explicit parametrisation"; in the README that is the title of 4.1(d), and 4.1(f) is the hypersurface form. It would read "README 4.1(f), the hypersurface form of 4.1(d)".

## Previous findings

The previous report had no finding (no R01); its small corrections and format notes are accounted for here.

- C01 (values in Convention (i)) — repaired: "For f : Y → X and K-points t′, t″ of Y with f∘t′ = f∘t″ = t, the values … both lie in t^*L, and, read after one generator of t^*L, whether they are equal or distinct does not depend on that generator."
- C02 (finiteness attributed to StableReduction §2.5) — repaired: "p is finite (Tau Ceti `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`)"; StableReduction §2.5 stays on the *Needs:* line for relative ampleness.
- C03 (two adders of one id) — not repairable before a merge; stated in the description now; written again as C01.
- C04 (summary's "Fermat rather than Hermitian") — repaired: "ends at a Hermitian surface in diagonal (Fermat) form".
- C05 (Validation "0 path(s)" outside the folder) — repaired: "outside the roadmap folder the diff changes only the three supplier READMEs named above".
- C06 (merge order named no prior pull request) — repaired: the description and its generated blocks list #7673 and #7685 before this pull request.
- C07 (two library paths) — repaired: "the class Spectral of Book.lean" and "FunctionFieldBSD/SurfaceFlags/Over.lean (origin)".
- N01 — not repaired: written again as N01.
- N02 — not repaired: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Convention (i), values over one K-point | X = Spec 𝔽₄ over 𝔽₂, Y = X ⊔ X, section (ω, ω²), t′, t″ the two points over t = id | generator 1: ω, ω², distinct; generator ω: 1, ω, distinct; generator c: a/c = b/c iff a = b | holds | none |
| Convention (i), the earlier counterexample | Y = X = Spec 𝔽₄, t′ = id, t″ = Frobenius | f∘t′ ≠ f∘t″, so the pair is excluded; with f∘t′ = f∘t″ and f = id, t′ = t″ and the values agree | holds | none |
| Convention (i), zero section | any Y, s = 0 | both values 0 under every generator | holds | none |
| 2.2(e), finiteness of p | p : S → ℙ²_k, S proper over k, p^*O(1) ≅ L ample | lemma at the pin: `[IsProper f]`, `(LineBundleClass.pullback f L).IsAmple` ⊢ `IsFinite f`; p proper since S is proper and ℙ²_k separated | holds | none |
| 3.2 Locator, path rule of Convention (iv) | "FunctionFieldBSD/SurfaceFlags/Over.lean"; "Book.lean" | begins with FunctionFieldBSD/, so read under lean/OAI/AlgebraicGeometry/FunctionFieldBSD; bare name read under SurfaceDeformation; filed text has SF/Over.lean and SD/Book.lean | consistent | none |
| Contract for SchemeAndStackFoundations §4.27(b) | section at this head | section: connected proper X, no "projective"; contract: "X projective" | true special case, out of date | C02 |

The rows for untouched statements stand as in the previous review, of `77b9f38`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | SchemeAndStackFoundations §4.13 | main | yes | `bertini_smoothness`, Serre's criterion |
| 2.2 | SchemeAndStackFoundations §4.27 | added here | yes | (a), Stacks 0FD9; id as C01 says |
| 2.2 | ModularCurves §0.9 | main | yes | regularity and flatness |
| 2.2 | StableReduction §2.5 | main | yes | relative ampleness; finiteness now cited from Tau Ceti |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | projection formula with degree |

- Changed passages: four, all in the README (Convention (i), Convention (iii), the route of 2.2, the Locator of 3.2); `Suggested.lean` and `metadata.toml` (`core = true`, math.AG) are unchanged since `77b9f38`.
- Library declarations opened at the pin: `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback` (TauCeti/AlgebraicGeometry/LineBundle/FinitePullback.lean), statement read; the Tau Ceti and Mathlib names the repairs added to the *Needs:* lines of AlgebraicVectorBundles §4.3 and SchemeAndStackFoundations §4.27 (`linearSpec`, `zeroIdealSheaf_pullbackSections`, `relativeSpecEquiv`, `LineBundleClass.IsAmple.pullback`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `OrzechProperty.bijective_of_surjective_endomorphism`) all exist.
- Source locators: StacksVarieties Lemmas 48.1 (0FD7), 48.2 (0FD8) and 48.3 (0FD9), which the repaired SchemeAndStackFoundations §4.27 names, found at StacksVarieties lines 5076, 5111 and 5173; OAI26lib Main.lean uses `Spectral` (line 92) and `pencil` (line 99).
- The description against the head: the *Needs:* lines of 4.2 and 4.3 cite TwistedBundlesAndHermitianPencils and those of 1.2, 3.1 and 4.2 RankGapsOnThickCrosses, as it says; the eleven other suppliers are on main; the supplier diffs add exactly AlgebraicModuliForArithmeticGeometry §1.10, AlgebraicVectorBundles §4.3 and SchemeAndStackFoundations §§4.26–4.27; #7685 adds §§1.8–1.10 and #7690, #8268, #8589 each a §4.26, as it says; the summary block's endpoint, Brauer and purity sentences agree with 4.1, 4.2 and the Scope's relation to the manuscript.
- Automatic checks: all passed at this head. Re-run here: "depcheck: 130 roadmaps, 627 edges, 0 problem(s)"; "sections: 0 finding(s)", with RankGapsOnThickCrosses (#7685 at 0b32a83) and TwistedBundlesAndHermitianPencils (#7673 at 2c3f882) read at their heads. No supplier gap in the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives four warnings, each "declaration uses `sorry`", and nothing else.
- Filed text: one paragraph and two locators compared (the conventions, §10 and §13 of board issue 40708); departures: none. The filed locator of §13 names the same file (SurfaceFlags/Over.lean), and the finiteness of §10 stays cited from Tau Ceti, as the previous review recorded.
- Fingerprints: no unit of the folder changes fingerprint against main; the roadmap is new.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, TwistedBundlesAndHermitianPencilsPartIII, LogCalabiYauPairs, DynamicalDegreesOfRationalMaps, AlgebraicModuliForArithmeticGeometryPartII as the previous review did; nothing shared, and the change adds no object. Shared new ids in two suppliers: C01.

Source independence: changed passages only — 4 passages compared with 2 sources (OAI26lib, StacksVarieties), none shared; the arrangement was not compared again (no layer added, removed or reordered). Largest share as before: OAI26lib, about 58 of 72 locators.

Research link: the roadmap supplies the surface geometry (positioning, pencil, Fermat endpoint with H²(𝔾_m)[n] = 0) for the deformation argument toward the Tate conjecture for divisors over finite fields in OAI26TCD (OpenAI, 2026), §8 and Theorem 3.11; the endpoint makes explicit Shioda's 1974 unirationality of Fermat surfaces of degree p^ν + 1. Rests on the README and OAI26TCD §8.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics, personal-mathematics and importance tests. The positioning, the pencil, the endpoint and the lattice are carried by OAI26lib (openai/math: Position, Pencil, HermitianSurfaces/Chern, HermitianSpec). Field: algebraic geometry. No author match (OpenAI and the Stacks authors, against CBirkbeck). The lowest rung is Mathlib's finite flat morphisms.

## Not verifiable

- The declarations `origin` (FunctionFieldBSD/SurfaceFlags/Over.lean) and the class `Spectral` (Book.lean) were not reread in the library this round: the text held for OAI26lib is Main.lean alone, and the sources service read no further file of the repository. The previous review found both declarations in those files; the earlier path SurfaceDeformation/SurfaceFlags/Over.lean does not exist in the repository.
- The changes since `77b9f38` inside the added AlgebraicVectorBundles §4.3 and SchemeAndStackFoundations §§4.26–4.27 were read only where this roadmap cites them (the hypotheses of §4.3(c) and of §4.27); each of those folders has a review of its own.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `PlaneSheet` and `exists_planeSheet_birational` follow the shape of OAI26lib's `Sheet` (SurfaceDeformation/Sheet.lean) and `Surface.position` (Position.lean). That repository, openai/math, is under Apache-2.0 with the copyright line left blank. Names and binders differ.
