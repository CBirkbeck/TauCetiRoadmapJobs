# Review of SchemeAndStackFoundations (pull request #8015 at 461e0b6)
**Verdict:** accepted

**Summary.** An incremental re-review of the 67 lines of §2.31 (universe invariance of sheaf cohomology) changed since `0a8d8fc`. The one finding of the previous review is repaired: §2.31 now cites Tau Ceti's `CategoryTheory.Sheaf.H.uliftEquiv` for the isomorphism and keeps as its target only the three compatibilities the library lacks, and every declaration it names was opened at the pins. No finding remains; there is one small correction and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — The route for the pullback compatibility rests on the universality of `Hⁱ(C', −)` as a `δ`-functor, which no section or pinned declaration provides

The route of §2.31 says (lines 7270–7271) "The compatibility with pullback follows from the universality of `Hⁱ(C', −)` as a `δ`-functor on sheaves with values in `u`". The fact is true (the category has enough injectives), but neither pin has a notion of universal `δ`-functor for `Sheaf.H`, and no section of this README states it, so an implementer who follows the route first has to build that theory. It is not needed: by Tau Ceti's `CategoryTheory.Sheaf.H.pullback_apply` the pullback of a class `x` is `mk₀(c)` composed with the image of `x` under `f⁻¹`, and by `uliftEquiv_apply` the lift is of the same shape, so both composites are computed in `Ext` by `mapExactFunctor_comp` and `mapExactFunctor_mk₀` (already on the Needs line), Mathlib's `CategoryTheory.Abelian.Ext.comp_mapExactFunctor` (composition of two exact functors) and `CategoryTheory.Abelian.Ext.mapExactFunctor_comp_mk₀_natTransApp` (a natural transformation between exact functors, here `f⁻¹(G↑) ≅ (f⁻¹G)↑`), together with the stated compatibility of the two maps of constant sheaves.

The smallest change: replace the universality sentence by that computation and add the two Mathlib names to the Needs line; or keep the sentence and say where universality comes from.

## N01 — One line of the route is 150 characters long

Line 7270 ("the free abelian sheaves … follows from the universality of") was left unwrapped by the rewrite; the rest of the paragraph is wrapped at 100.

## Previous findings

- R01 — repaired: "The lift induces isomorphisms `Hⁱ(C, G) ≅ Hⁱ(C, G↑)` … Tau Ceti's `CategoryTheory.Sheaf.H.uliftEquiv`"; the target is now *H_uliftEquiv_compat* (naturality, connecting maps, pullback); §§2.2, 2.5 and the Čech lemma left the Needs line.
- N01 — repaired: after the Needs paragraph, "The second Check uses the Kummer sequence of §2.11; the statement and its route do not."

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| isomorphism cited as `Sheaf.H.uliftEquiv` | pin, hypotheses side by side; small étale site of `X : Scheme.{u}` | README: morphisms in `u`, essentially `u`-small dense subsite; pin: `Category.{v} C`, cover-dense functor, `EssentiallySmall.{v} D`; étale instance at `uliftFunctor.{u+1, u}` | cited correctly; description matches `uliftEquiv_apply` | none |
| naturality in `G` | `φ : G → G'`, class `x`; one-point site, `G = ℤ → ℤ/2` | `mk₀(κ)·Φ(x·mk₀φ) = mk₀(κ)·Φ(x)·mk₀(Φφ)` by `mapExactFunctor_comp`, `_mk₀`; degree 0: `ℤ → ℤ/2` both sides | holds; route's lemmas give it | none |
| compatibility with `δ` | `(Spec ℝ)_ét`, `μ_2 → 𝔾_m → 𝔾_m` | `δ x = x·e_S` (Mathlib `H.δ` is `extClass.postcomp`); `Φ(e_S) = e_{ΦS}` by `mapExactFunctor_extClass`; `H¹(μ_2) = ℤ/2` both sides, `δ(−1) ≠ 0` | holds; "lift then zero" fails | none |
| compatibility with pullback | `Spec ℂ → Spec ℝ`, `G = ℤ/2`, degree 1; `X = ∅` | `ℤ/2 → 0` in both universes; all groups `0` on `∅`; both composites equal by the `Ext` computation of C01 | holds | C01 (route only) |
| route: `H.map` is composition with a degree-zero class | Mathlib `Sheaf.H.map` at the pin | `(Ext.mk₀ f).postcomp _ (add_zero n)` | as the README says | none |
| Checks 1 and 2 (unchanged) | one-point site, `G = ℤ`; `Spec ℝ`, Kummer | `ℤ` vs `ULift ℤ`, zero map not bijective; `ℤ/2`, nonzero class | true, discriminate | none |

The rows of the previous review for untouched statements stand as in the previous review, of `0a8d8fc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.31 | §2.1 | yes | yes: `Sheaf.H.pullback` with `pullback_naturality`, `pullback_δ` and the map of constant sheaves | own section |
| §2.31 (Check only) | §2.11 | yes | yes: Kummer sequence | own section; outside the Needs line |
| DivisorClassesOnSurfacesOverFiniteFields §10.2 | SchemeAndStackFoundations §2.31 | yes, at this head | yes: "compatibly with the same maps" (pullback, Kummer connecting maps) | consumer; unaffected by the rename of the target |

- Filed text: none found.
- Library declarations opened at the pins (13): Tau Ceti `Sheaf.H.uliftEquiv`, `uliftEquiv_apply`, `preservesInjectiveObjects_sheafCompose_addCommGrpCat_uliftFunctor` (`TauCeti/CategoryTheory/Sites/SheafCohomology/ULift/CoefficientChange.lean`), the two small-étale instances (`TauCeti/AlgebraicGeometry/Sites/Etale/ULift.lean`), `Sheaf.H.pullback`, `pullback_apply`, `pullback_naturality`, `pullback_δ` (`.../SheafCohomology/Pullback.lean`); Mathlib `Abelian.Ext.mapExactFunctor_comp`, `_mk₀`, `_extClass`, `mapExactFunctor_comp_mk₀_natTransApp` (`Mathlib/Algebra/Homology/DerivedCategory/Ext/Map.lean`), `Sheaf.H.δ`, `Sheaf.H.δ_naturality` (`.../SheafCohomology/ExactSequences.lean`), `Sheaf.H.map`. Every name the changed text cites exists under the namespace written.
- Source locators: the changed passage cites no source; the seeded sample (§§0.14, 0.20, 0.27, 1.10, 1.11, 1.19, 2.1, 2.4, 2.9, 2.11, 2.16, 4.6, 4.14, 5.2, 5.9) lies outside the changed passages and was not re-checked; of §2.1 only the pullback compatibilities §2.31 uses were read.
- Placement and form: against `main` the folder gains 73 lines and loses none; §2.31 still ends Layer 2 before `### Examples`; no record line, gap wording, HTML comment or list line added; no unit of the folder changes fingerprint; nothing changed outside the pull request's three folders and its record file.
- Automatic checks: dependency check `depcheck: 160 roadmaps, 1151 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 46c633c7ae03`; citation-sign check `signs: 0 problem(s)`; the worker's checks, with the targeted build and the supplier-gap check, passed. `Suggested.lean` is unchanged from `main` and elaborates with `sorry` as the only warning.
- Pull request's text: title and description agree with the head for this folder ("adds §E.8 and §2.31"; "Nothing else in SchemeAndStackFoundations changes"); the shared-folder order is stated.
- Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared. No other open pull request or board package adds §2.31; the owner of the bare isomorphism is the pinned Tau Ceti, now cited.

Source independence: changed passages only; 1 passage (the rewritten statement and route of §2.31) compared with 3 texts (the module docstrings of Tau Ceti's `ULift/CoefficientChange.lean` and `Etale/ULift.lean`, and Mathlib's `Ext/Map.lean`); nothing shared beyond declaration names and standard phrases; no source cited; arrangement not compared (no layer added, removed or reordered).

Research link: §2.31 serves DivisorClassesOnSurfacesOverFiniteFields §10.2, which identifies the Kummer packages behind the Tate conjecture for divisors over finite fields (Tate 1966; Milne 1975) with Mathlib's étale cohomology taken one universe up; rests on this README's Layer 2 and the consumer's README.

Scope: mainstream mathematics — §2.31 is the coefficient-universe form of the invariance of cohomology under change of universe. SGA 4 presupposes it (Springer LNM 269, 1972; venue checked via Crossref). The Stacks project proves it for partial universes (Lemma 59.20.6, read in the cached book).

## Not verifiable

- SGA 4's own locator for the independence of cohomology from the universe: not fetched; the scope line rests on the Stacks book's Lemma 59.20.6, as in the previous reviews.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
