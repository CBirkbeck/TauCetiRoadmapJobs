# Review of PadicMeasuresIwasawaAlgebras (pull request #3403 at b0ef9fd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `ee5214c`. The change adds §5.1a (the determinant of a bounded complex of finite projective modules whose cohomology is projective, identified with the alternating product of the determinants of its cohomology), one row of the table of downstream consumers and one clause of the scope list; the statement, its construction, its three Checks and its use in RationalTwoTorsionTwoConverse §2.7 were recomputed and hold. There are no findings; four small corrections (one on a sign that §5.1a leaves unpinned, one on the pull request's text, two on untouched text) and three format notes on untouched text, none blocking. The one source the new section cites could not be read, and that is left to the human reviewers.

## C01 — The compatibility of §5.1a with short exact sequences is true or off by −1 according to the sign of the connecting map, which the text does not fix

An implementer cannot tell which of two statements is asked for. The clause "it carries `detLine_shortExact` to the trivialization, by `detLine_acyclic`, of the long exact cohomology sequence" (§5.1a, line 3158) names neither the connecting homomorphism nor the degrees in which the terms of the long exact sequence are placed. Take P = [A --1--> A] in degrees −1, 0, P′ = A in degree 0 and P″ = A in degree −1. Then det P → A is 1 on e^∨ ⊗ e (the coefficient u^{−1} of the second Check with u = 1), the long exact sequence is the single map δ : H^{−1}(P″) = A → H⁰(P′) = A, and its trivialization has coefficient δ^{−1}. With the snake-lemma connecting map (lift e to P^{−1}, apply d) δ = 1 and the two sides agree, the two Koszul exchanges of the odd lines det P′ and det P″ cancelling; with the connecting map of the cone triangle, which differs by −1, the sides are 1 and −1. Mathlib's `CategoryTheory.ShortComplex.ShortExact.δ` (in `Mathlib/Algebra/Homology/HomologySequence.lean`) is the snake-lemma map.

The smallest change: say that the connecting maps are those of the snake lemma (Mathlib's `ShortExact.δ`), say where the terms sit (for example H^i(P′), H^i(P), H^i(P″) in degrees 3i, 3i + 1, 3i + 2), and add the instance above as a Check. The one consumer, RationalTwoTorsionTwoConverse §2.7, uses the comparison up to sign only, so nothing downstream depends on the choice.

## C02 — The title and description do not say that the pull request revises this roadmap

The title is "RationalTwoTorsionTwoConverse: roadmap" and the description speaks of that roadmap only. The head also changes PadicMeasuresIwasawaAlgebras, a roadmap on `main`: it adds §5.1a "Determinants of complexes with projective cohomology" to Layer 5, a row for RationalTwoTorsionTwoConverse §2.7 to the table of downstream consumers, and a clause to the scope list; no section is removed or renumbered and `Suggested.lean` is unchanged. A sentence that would be right: "It also revises PadicMeasuresIwasawaAlgebras, adding §5.1a (the determinant of a complex with projective cohomology, `detLine_cohomology`), which §2.7 uses over a fraction field."

## C03 — Untouched text: three items of §4.5 that the pinned Tau Ceti proves should name their declarations

For a separate pull request. In `README.md` §4.5, Fitt⁰ ⊆ Ann, Fitt⁰ of a product and Fitt⁰ = R iff M = 0 are proved at the pin (`TauCeti.fittingIdeal_zero_le_annihilator` in `TauCeti/RingTheory/FittingIdeal/Determinant.lean`, `TauCeti.fittingIdeal_prod_zero` in `.../FittingIdeal/Prod.lean`, `TauCeti.fittingIdeal_zero_eq_top_iff` in `.../FittingIdeal/BaseChange.lean`). Each item stays with its statement and gains an *In Tau Ceti:* line; the `sorry`'d restatement (`fittingIdeal_le_annihilator` in `Suggested.lean`) would then leave the Lean file.

## C04 — Untouched text: the matrix form of §6.5 cites a paragraph of Dasgupta–Kakde that only fixes notation

For a separate pull request. In `README.md` §6.5 (line 3741) the description of Fitt^i by (n − i)×(n − i) minors cites "Dasgupta–Kakde, Appendix B.2, first paragraph, p. 93", which line 2402 of the same README describes as the place of the convention Fitt = Fitt⁰. Stacks Lemma 15.8.2 (Tag 07Z8) with Definition 15.8.3 (Tag 07Z9), which §6.5a cites, is the locator for the minors.

## N01 — Untouched text: sub- and superscripts in TeX style outside code spans

Throughout `README.md` (for example `T^{p^n}` at line 110), and in the new §5.1a in the same style (`det_A(H^i(P))^{⊗(−1)^i}`, `u^{−1}`). It is the style of the whole file; Unicode or code spans are a matter for the file as a whole.

## N02 — Untouched text: `Suggested.lean` has admitted `example`s, `letI` in theorem signatures, and `[Fintype K]` beside `[Field K]`

For a separate pull request. An `example` closed by `sorry` (lines 180, 181, 202, 203 among others) tests nothing: prove it or keep it as a README Check. The `letI` binders at lines 50–60, 125 and 266 would be instance binders, and line 295 would use `[Finite K]`.

## N03 — Untouched text: a pull-request number stands in the README

For a separate pull request. "MassFormula #226" with its link appears in §6.3 (line 3637) and in the table of downstream consumers (line 4151); a roadmap is cited by name and section.

## Questions for the author

- Where in Knudsen–Mumford is the isomorphism det(P) ≅ ⊗ det(H^i(P))^{(−1)^i} for projective cohomology, and does the paper state its compatibility with short exact sequences? §5.1a cites "Knudsen–Mumford, Chapter I" twice with no page or statement number, while §5.1 cites the same paper by definition, theorem and page. The text could not be read here (the journal's page is not on a host the sources service accepts), so the page could not be supplied or checked.

## Previous findings

The previous AI review of this folder read another pull request (#3183, at `e072ab6`) and had no findings. Its small corrections on that pull request's description do not apply to this one. Its remarks on untouched text stand at this head and are carried: its C03 and C04 as C03 and C04, its N01, N02 and N03 as N01, N02 and N03 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §5.1a `detLine_cohomology`: det_A(P) ≅ ⊗ det(H^i)^{(−1)^i} | P = M[0]; P = M in degree −1; P = [A² → A], (x,y) ↦ x | M[0]: both det M, identity. Degree −1: both (det M)^{−1}. Third: H^{−1} = A, H⁰ = 0; both rank-one, parity 1 = 2 − 1 mod 2 | holds |
| §5.1a parity of the two sides | general P with projective cohomology | left Σ(−1)^i rk P^i; right Σ rk H^i; equal mod 2 since Σ(−1)^i rk P^i = Σ(−1)^i rk H^i locally | holds |
| §5.1a route: cocycles and coboundaries are projective summands | P in degrees a..b, descending | H^b = P^b/B^b projective ⇒ B^b summand; Z^{b−1} = ker(P^{b−1} → B^b) summand; H^{b−1} projective ⇒ B^{b−1} summand of Z^{b−1}; repeat | holds |
| §5.1a route: the splitting ⊕H^i[−i] → P is unique up to homotopy | H projective | Hom_K(H[−i], P) = Hom_A(H, H^i(P)) since Hom(H, −) is exact | holds |
| §5.1a base change of cohomology | A → A′, P homotopy equivalent to ⊕H^i[−i] | H^i(P ⊗ A′) = H^i(P) ⊗ A′; fails for [ℤ --2--> ℤ] ⊗ 𝔽₂ (H^{−1} = 𝔽₂ ≠ 0), where H⁰ is not projective | holds under the hypothesis; hypothesis needed |
| §5.1a Check 2: [A --u--> A], u a unit | u = 1; u general | right side empty product A; coefficient det(f)^{−1} = u^{−1}, as `detLine_acyclic` in §5.1 | agrees with §5.1 |
| §5.1a Check 3: [ℤ --2--> ℤ] | over ℤ, over ℚ | ℤ: H⁰ = ℤ/2 not projective. ℚ: acyclic, trivialization sends 1 to 2^{−1}, the a^{−1} of §5.1 | true |
| §5.1a compatibility with short exact sequences | P = [A --1--> A], P′ = A[0], P″ = A in degree −1 | snake δ = 1: sides 1 and 1; cone-triangle δ = −1: sides 1 and −1 | true for the snake map; C01 |
| Consumer row, RationalTwoTorsionTwoConverse §2.7 | Q a field, H^i ≠ 0 for i = 1, 2 only, each a line | 𝒟 = det^{−1} = ⊗ det(H^i)^{(−1)^{i+1}} = H¹ ⊗ (H²)^∨, as §2.7 line 841 states | consistent |

- Source locators: 1 in the change (Knudsen–Mumford, Chapter I, twice), not readable; the seeded sample falls in the change at §5.1a only.
- Library declarations opened at the pin: `CategoryTheory.ShortComplex.ShortExact.δ` (`Mathlib/Algebra/Homology/HomologySequence.lean`); `TauCeti.detLine` and `LinearMap.detLine` (`TauCeti/LinearAlgebra/Determinant/Line.lean`: determinant lines of a module and of a linear map, ungraded, no complexes and no cohomology comparison, so no duplication); the three Fitting-ideal theorems of C03. Mathlib has no determinant of a complex.
- Cross-roadmap citations resolved: RationalTwoTorsionTwoConverse §2.7 at this head (lines 830–916, its *Needs:* line and its supplier contract name §5.1a and `detLine_cohomology`); the five §5.1 names on the *Needs:* line of §5.1a are all in the API of §5.1.
- Record: against the merge base no layer, section or item is removed, renumbered or reduced; 5.1a is the one new heading. Nothing changes outside the roadmap folders the pull request owns.
- Dependency check: `depcheck: 50 roadmaps, 193 edges, 0 problem(s)`; no UPWARD and no CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 106 warnings, all "declaration uses `sorry`"; the file is unchanged against `main`, so no signature changed and no headline was added or removed.
- Duplication: a search of the roadmaps on `main` and at the open heads for the determinant of a complex through its cohomology finds §5.1a and its consumer only.

Overlap check: read PadicFunctionalAnalysis, ColemanPowerSeries and LocallyAnalyticDistributions (main), IntegralIwasawaTheory (open revisions), and SelmerIwasawaCohomology and RationalTwoTorsionTwoConverse in this pull request; nothing shared. Determinant lines of perfect complexes are this roadmap's §5.1 and §5.1a; SelmerIwasawaCohomology §3.14 and RationalTwoTorsionTwoConverse §2.7 cite them.

Source independence: changed passages only; 1 passage (§5.1a) with 1 source (Knudsen–Mumford), whose text could not be read, so 0 passages compared with a source text; largest share of locators not recounted for a change of one section; contents not compared, since the change adds, removes and reorders no layer.

Research link: Layer 5 is the determinant functor of Knudsen and Mumford (1976) on perfect complexes; §5.1a adds its evaluation through projective cohomology, which RationalTwoTorsionTwoConverse §2.7 uses over a fraction field for the class-dual coordinates of Selmer complexes. Rests on the README's §5.1 citations and its table of downstream consumers.

## Not verifiable

- Knudsen–Mumford, Chapter I, for §5.1a: the DOI resolves to the journal's own page, which the sources service does not classify, and no other legal copy was sought; the statement was checked by direct computation instead.
- The general truth of the short-exact-sequence compatibility of §5.1a beyond the instance of C01: no source was read for it.

Automatic checks set aside as false positives: none (the three that fired, TeX-style scripts in prose, admitted examples and signature form in the Lean file, are real and are N01 and N02; all but the TeX-style scripts of §5.1a lie in untouched text).

## Source issues

- none

## For the human reviewers

- Not tested: the only source §5.1a cites, Knudsen–Mumford (Math. Scand. 39, 1976), could not be read; its wording was not compared with `README.md` lines 3145–3173.
- Scope: the one consumer of the new §5.1a is RationalTwoTorsionTwoConverse, which the description says is a roadmap for a preprint of 7 October 2026; §5.1a itself is a standard statement on determinant functors.
