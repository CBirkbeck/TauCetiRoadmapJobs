# GATE-RealizationAndSimpleMindedCollections~2: answers to review comment-7875687713

The comment is an AI review of `f021d16` with one finding (F01) and two format notes (N01, N02);
they are H01–H03 below. Its "For the human reviewers" items (licence status of the Schnürer and
Dyer notes, the unread BBD and Beilinson texts) are notes addressed to people and ask nothing of
the text, so they get no section. The repairs are in commit `465abc42b` on the pull-request branch
(not pushed).

## H01 (tauceti-roadmap-app[bot]) — applied

§5.4 no longer lists §5.5 as a need. Its *Needs:* line changed from "§§4.5, 5.1, 5.3; §5.5 (for
the second item only); Part StableInfinityCategories §§3.3.1, 3.3.3, 3.5.1, 8.1.1; …" to "§§0.6,
4.5, 5.1, 5.3; Part StableInfinityCategories §§1.7, 2.3, 3.3.1, 3.3.3, 3.5.1, 8.1.1; …"
(`TauCetiRoadmap/RealizationAndSimpleMindedCollections/README.md`, §5.4). The cycle 5.4 → 5.5 → 5.4
is gone: §5.5 still needs §§4.1, 4.4, 5.4, and §5.4 now needs §§0.6, 4.5, 5.1, 5.3, none of which
needs §5.5.

The review's first option is the one taken, and a new route paragraph after the items of §5.4
justifies it. The second item (the `Ext` comparison and the equivalence criterion) needs no filtered
enhancement. Through §5.1, `h(real_C)` is a triangulated functor `F : DerivedCategory.Bounded A →
hC` (Part StableInfinityCategories §2.3.3; §1.7 for the triangulated `hC`), and `F ∘ singleFunctor A
0` is isomorphic to the inclusion of the heart. The comparison holds for every such `F`:
- In negative degrees both sides vanish.
- In degree 0 the comparison is bijective because `singleFunctor A 0` and `F ∘ singleFunctor A 0`
  are fully faithful.
- In degree 1 `F` sends the triangle of a short exact sequence to a distinguished triangle on the
  same sequence. Its third map is unique (Dyer, Lemma 1.4(f)), so the comparison is the identity
  under the identifications of §0.6.
- In degree 2 it is injective by the injectivity step of the proof of Psaroudakis–Vitória, Theorem
  3.11(iii), taken at `n = 2`.

§4.5 is already stated for every such `F`. The second option, a new §5.6, would have added a
section to plan something that has no mathematical cycle behind it, so it was not taken.

Every input the route uses was checked at the generality restated:
- The degree-1 step: Psaroudakis–Vitória prove (ii) for `n = 1` by identifying both sides with the
  Yoneda `Ext¹` of the heart (PsaroudakisVitoria lines 759–763). Only triangulatedness and the restriction to the
  heart are used.
- Uniqueness of the third map: if `(1, 1, h)` maps a triangle `X → Y → Z` with third map `w` to
  the same `(f, g)` with third map `w'`, then `(h − 1) ∘ g = 0`. So `h − 1` factors through
  `Hom(X[1], Z) = Hom(X, Z[−1]) = 0`, which gives `w = w'`.
- The degree-2 step: the injectivity half of PV's induction (PsaroudakisVitoria lines 774–784) does not use
  (Ef). At `n = 2` it uses only surjectivity of `Ext¹(A₂, Y)` and injectivity of `Ext¹(L, Y)`,
  both of them degree-1 statements.

The Check of §5.4 ("as the second item allows") still holds: for `k[y]` with `|y| = 2`, the
comparison `Ext² = 0 → Hom(k, k[2]) = k` is injective, and `Ext¹ = 0 = H¹(k[y])` is bijective.

## H02 (tauceti-roadmap-app[bot]) — applied

The count of §2.1 now has a locator. Old: "*Count* (`card_eq_of_isSimpleMinded` in
`Suggested.lean`): every simple-minded collection …". New: "*Count* (`card_eq_of_isSimpleMinded` in
`Suggested.lean`; Koenig–Yang, Corollary 5.5 with Proposition 5.4, there for finite collections; the
route below also rules out infinite ones): …" (README §2.1). The same locator is in the docstring of
`card_eq_of_isSimpleMinded` in `Suggested.lean`.

Checked against the source:
- Koenig–Yang, Corollary 5.5 (printed page 15; KoenigYang line 619) says that any two simple-minded
  collections in `Dᵇ(mod Λ)` have the same cardinality, deduced from Proposition 5.4 (KoenigYang line 609).
- Koenig–Yang's Definition 3.2 (KoenigYang line 192) defines simple-minded collections as finite lists, and
  its field is arbitrary (§2.1, KoenigYang line 103).
- So their statement agrees with Convention 11 and is the finite case of the README's statement.

## H03 (tauceti-roadmap-app[bot]) — applied

In §4.4 the sentence "Beilinson's Appendix asserts triangulatedness from the axioms without (fcat7);
no proof of that is known (Psaroudakis–Vitória, Remark 3.12(ii))" is now "Psaroudakis–Vitória
(Remark 3.12(ii)) take triangulatedness to be implicit in Beilinson's Appendix, whose axioms do not
include (fcat7), and know of no proof of it that does without (fcat7)". This matches PV, Remark
3.12(ii) (PsaroudakisVitoria lines 796–798), which calls the claim implicit in Beilinson's Appendix
and says that the only proof its authors know of uses (fcat7). It also matches PV Remark 3.10
(PsaroudakisVitoria line 700), which calls (fcat7) an extra axiom proposed by Schnürer. No other passage of the README
or of `Suggested.lean` makes a "no proof is known" claim (searched for "known").

## Adversarial pass on the changed statements

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §5.4 route, degree `< 0` | `X, Y` in the heart, `i = −1` | `Hom_{Dᵇ(A)}(X, Y[−1]) = 0`; `Y[−1] ∈ t.ge 1`, so `Hom_D(X, Y[−1]) = 0` | holds | none |
| §5.4 route, degree 1 | `C = Perf(k[y])`, `|y| = 2`, heart `Vect_k^{fd}`, `X = Y = k` | `Ext¹_{Vect}(k, k) = 0`; `Hom(k, k[1]) = H¹(k[y]) = 0` | bijective | none |
| §5.4 route, degree 2 | the same | `Ext²_{Vect}(k, k) = 0`; `Hom(k, k[2]) = H²(k[y]) = k` | injective, not surjective, as stated | none |
| §5.4 route, degree 2, general `α` | `0 → Y → A₁ → A₂ → X → 0`, `L = ker(A₂ → X)` | `α = δ ∘ γ`, `γ : X → L[1]`, `δ ∈ Ext¹(L, Y)`; `F(α) = 0` ⇒ `δ = ε' ∘ ρ[1]` ⇒ `α = ε' ∘ ρ[1] ∘ γ = 0` | holds with only degree-1 bijectivity | none |
| §5.4 route, degenerate `A = 0` | `C = 0` | every Hom is 0 on both sides | holds | none |
| §5.4 route, uniqueness of the third map | triangle `Y → M → X → Y[1]` in the heart | `Hom(Y, X[−1]) = 0` in the heart, so `h = 1` | holds | none |
| §2.1 locator | Koenig–Yang Corollary 5.5, Definition 3.2 | finite collections, any field `K` | the README adds the infinite case by the K₀ route | none |
| §4.4 Remark 3.12(ii) sentence | PV text | "implicit", "only proof … aware of … uses (vii)" | matches | none |

## Suggested.lean signatures

Only one docstring changed (`card_eq_of_isSimpleMinded`). No declaration's type changed, so the
elaborated signatures in `signatures.md` still hold. I compared that file with the README statements:
- The "looks dropped" leads are artefacts of matching unqualified names. Every theorem of the
  `Triangulated` and `Filtered` sections carries `[CategoryTheory.IsTriangulated C]`,
  `[CategoryTheory.IsTriangulated D]` or `[CategoryTheory.IsTriangulated DF]` in its elaborated
  type.
- The definitions that drop `IsTriangulated` (`extensionClosure`, `HasLengthHeart`,
  `IsMiddlingGood`) do not need it.
- `card_eq_of_isSimpleMinded` elaborates with `[Field k] [Ring A] [Algebra k A] [FiniteDimensional
  k A] [IsNoetherianRing A]`, as in README §2.1.

I did not elaborate a separate `#check` file, because the brief allows only the build command.

## Ownership and sources

- Ownership: no new object was added. The §5.4 route uses this roadmap's §§0.6 and 4.5 and the
  supplier StableInfinityCategories (Part of InfinityCategoryTheory, open roadmap pull request,
  §§1.7 and 2.3, read at its head: §2.3.3 "an exact functor … induces a triangulated functor
  hF : hC ⟶ hC′").
- Sources: Koenig–Yang and Psaroudakis–Vitória were read from the cached extractions. Dyer, Lemma
  1.4(f) is the citation §0.6 already makes, and its content was checked directly (above).
- No text is missing, and `needs-references.toml` was not written.

## Build and gate

- `lake build TauCetiRoadmap.RealizationAndSimpleMindedCollections.Suggested`: Build completed
  successfully (18264 jobs). The only warnings are `declaration uses 'sorry'` (9 theorems) and the
  module-system note about `import Mathlib`.
- Gate summary line:
  `gate RealizationAndSimpleMindedCollections: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL`.
  The one problem is `depcheck: NOT IN ORDER: RealizationAndSimpleMindedCollections (insert it after its last supplier)`.
  A roadmap at the design stage is not yet in the merge order, so this is not a defect of the
  README.
- Depcheck output: `NOT IN ORDER: RealizationAndSimpleMindedCollections (insert it after its last supplier)`
  / `depcheck: 51 roadmaps, 178 edges, 1 problem(s)`. It has no UPWARD and no CYCLE line.
- Section check: unavailable in this checkout (no `.github/scripts/check_sections.py`), as the gate
  notes. Reading the *Needs:* lines of Layers 4–5 at the new head shows no remaining mutual pair:
  - §4.4 needs §§0.6, 4.1–4.3, and §4.5 needs §4.4.
  - §5.4 needs §§0.6, 4.5, 5.1, 5.3.
  - §5.5 needs §§4.1, 4.4, 5.4, and §6.6 needs §§5.4, 6.3–6.5.
