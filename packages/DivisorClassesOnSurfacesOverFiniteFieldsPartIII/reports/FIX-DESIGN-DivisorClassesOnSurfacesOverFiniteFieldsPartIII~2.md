# FIX-DESIGN-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2

Repair of the design after the review REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFieldsPartIII (two findings F01, F02; small corrections C01–C03; notes N01–N03; one question for the author). Files changed: `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/design/README.md`, `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/design/plan.json`, `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/sources.toml`.

## F01 (P2) — applied

Verified: the filed §6(b) ends with the clause on the pullback of a generic flat monomorphism along a strict localisation, and the design's 3.1(b) stopped before it, while the routes of 3.4(a), 3.4(b) and the localization addition used it.

Old → new: 3.1(b) ends "…noetherian valuation domain;" → adds "Consequently, for `X` locally noetherian and irreducible, a flat monomorphism `a : Spec K′ → X` from a field and a geometric point `x̄` with `O^sh_(X,x̄)` a noetherian domain, the pullback of `a` along `Spec O^sh_(X,x̄) → X` is `Spec Frac O^sh_(X,x̄)`; in particular for `η` and a base". The route derives it from the clause before it (as the review proposes), with the place computation `O^sh_v ⊗_(O_v) K = O^sh_v[1/ϖ]`.

Pattern: the routes that use the fact now cite it: 3.4(a) (`T = Spec Frac O^sh` is the pullback of `η`), 3.4(b) (`T′ = Spec Frac O^sh`). The localization addition to NeronModelsAndSemistableAbelianVarieties cannot cite this roadmap (a consumer), so it gets a one-clause derivation instead: `O^sh_v` is a discrete valuation ring with the same uniformiser, so `O^sh_v ⊗_(O_v) K = O^sh_v[1/ϖ] = K^sh_v`. New Check (adversarial pass): at the node of the irreducible nodal cubic, `O^sh` has two minimal primes and the pullback is the spectrum of a product of two fields, so the domain hypothesis is needed. Plan 3.1.b updated with the clause and the Check.

## F02 (P2) — applied

Verified: the filed text takes the model from "RPC §4(e), given (R₀)". At the head of its open pull request, ResolutionInPositiveCharacteristic §9.2(c), *Models over a curve*, states it, given (R₀)_k of its §8.1. Its port and red-team reports map filed §4(a)–(h) to 9.1(a), 9.1(b), 9.2(a), 9.2(b), 9.2(c), 9.3(a), 9.4(c), 9.3(b), and filed §3 to 8.1. ResolutionInPositiveCharacteristic is earlier in the merge order than DivisorClassesOnSurfacesOverFiniteFields.

Old → new (outside Needs lines, as the review asks; the stated route keeps DivisorClassesOnSurfacesOverFiniteFields §5.1(a)):
- 4.2 locator: "takes its model from the resolution statement (R₀) instead" → "takes its model instead from the models over a curve of ResolutionInPositiveCharacteristic §9.2(c), given (R₀)_k of ResolutionInPositiveCharacteristic §8.1".
- 5.2 locator paragraph: new sentence: the library's proof of (a) takes its model from ResolutionInPositiveCharacteristic §9.2(c), given (R₀)_k of its §8.1.
- 5.3(v): now gives both halves. The route stated here uses the manuscript's model through DivisorClassesOnSurfacesOverFiniteFields §5.1(a); the formal library takes it from ResolutionInPositiveCharacteristic §9.2(c), given (R₀)_k.

Pattern: the filed §4 "Lean's own route" also cites "RPC §4(h)" for lifting the valuation, and the design had dropped that too. The 2.1 paragraph on the library's routes now names "the lifting of valuation-ring points of ResolutionInPositiveCharacteristic §9.3(b), given (R₀) (DivisorClassesOnSurfacesOverFiniteFields §10.6)". Plan 5.3 statement updated.

## Small corrections and notes (all applied; none disputed)

- C01: in 4.1, `H¹(B, E)` is now shown torsion through 2.2 (`⊕_v H¹(Spec κ(v), i_v⁻¹E)`) and Galois cohomology of finite fields (SchemeAndStackFoundations §2.15 `etale_galois_comparison`; Stacks, Lemma 59.57.6, Tag 0DV3). The torsion addition is named as the general form, the library's class. Needs, Layer 4 Dependencies and plan prerequisites: the addition is replaced by SchemeAndStackFoundations §2.15. The `gaps` entry `torsion-above-non-torsion-locus` stays, because the filed text asks for it, and its `neededBy` is now empty.
- C02: in 5.1, the two middle steps ("strong places the image in the span", "descent") are replaced by one step citing TwistedBundlesAndHermitianPencils §5.3(a), which I read at its pull request's head: same hypotheses, `CH¹(X₀) = Pic X₀`. One sentence records that section's route and the library's averaging route, which is clause (b) of the GaloisActionOnEtaleCohomology addition. That addition keeps both filed clauses; its entry is still needed by 5.1 for clause (a).
  - Updated with it: Needs (TwistedBundlesAndHermitianPencils §§4.2 and 5.3), Dependencies, the TwistedBundlesAndHermitianPencils contract, Scope (§§1.2, 1.3 and GaloisActionOnEtaleCohomology §2.2 are no longer used by 5.1), the quadric Check's wording, and the plan's 5.1 prerequisites and supplier sections.
- C03: verified at SchemeAndStackFoundations §3.4 on main (`picard_excision_sequence`: `X` integral, locally noetherian, locally factorial; `U` the complement of one integral closed subscheme of codimension one). The addition now says it extends that surjectivity to flat monomorphisms. Its Check now reads "complement of an integral closed subscheme of codimension one in an integral, noetherian, locally factorial scheme": the addition asks `Y` noetherian, so §3.4's case is contained in it only when the complement is noetherian. The plan's `needs` for `pic-onto-flat-monomorphism` is corrected the same way.
- N01: the Conventions bullet on Jacobian retracts now says DivisorClassesOnSurfacesOverFiniteFieldsPartII is a planned roadmap and the section id cited from it is that of its filed text.
- N02: "quantified over all primes at once" → "quantified over all characteristics at once".
- N03: "`Pic B` contains the degree" → "`Pic B` is not zero, its degree map to `ℤ` being nonzero".

## The question for the author (torsion addition beyond noetherian local rings)

The route covers it, and the README sentence now says why. `R^q g_*V` is the sheafification of `U ↦ H^q(U ×_X ⊔ Spec κ(ξ), V)` (SchemeAndStackFoundations §2.1 `higherDirectImage_iso_sheafify`, read on main). `Spec κ(ξ) → X` has one-point image, so it is quasi-compact. For an affine étale `U`, `U ×_X Spec κ(ξ)` is therefore quasi-compact and étale over `κ(ξ)`: a finite disjoint union of spectra of finite separable extensions. Its cohomology with `ℚ`-vector-space coefficients vanishes in positive degree (Stacks 59.57.6(2), Stacks line 4176). No stalk formula, and so no noetherian local ring, is used.

The other steps need only that the underlying space is noetherian:
- finitely many generic points;
- the scheme is quasi-compact and quasi-separated, every open being quasi-compact;
- the constructible-topology argument on an affine `U`.

The statement is unchanged.

## Checks

Dependency check (on the final README):

```
candidate: DivisorClassesOnSurfacesOverFiniteFieldsPartIII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFields (the intake inserts it when its design is accepted)
depcheck: 116 roadmaps, 527 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (on the final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
sections: 0 finding(s) against 04518f14cd8d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Also run:
- `signs` on the README: `signs: 0 problem(s)`.
- `sources check` on `sources.toml`: `0 problem(s)`; Stacks `cited_for` gains 4.1.
- The worker's plan validator: no problems.
- The process-residue scan: no hits.

A design has no `Suggested.lean`, so nothing was elaborated.

New cross-roadmap citations, each read at its source:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 (library route, prose) | ResolutionInPositiveCharacteristic §9.3(b) | open pull request head | yes: lift of a valuation-ring point to a smooth H-projective model, given (R₀)_k | filed "RPC §4(h)" |
| 4.2, 5.2, 5.3(v) (locator prose) | ResolutionInPositiveCharacteristic §§9.2(c), 8.1 | open pull request head | yes: flat surjective geometrically connected model over a curve with the given generic fibre, given (R₀)_k | filed "RPC §4(e)", "(R₀)" |
| 4.1 | SchemeAndStackFoundations §2.15 | main | yes: `etale_galois_comparison` | C01 |
| 5.1 | TwistedBundlesAndHermitianPencils §5.3(a) | open pull request head | yes: strong ⇒ `CH¹(X₀) ⊗ ℚ_ℓ` onto Galois invariants, `CH¹ = Pic` | C02 |

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1(b) last clause | `η` of a base at a place; at the generic geometric point; `X = Spec k`; `X = Spec ℤ_p` at the closed point | `O^sh_v[1/ϖ] = Frac O^sh_v`; `K^s ⊗_K K = K^s`; `k^s`; `ℤ_p^sh[1/p] = Frac` | holds | stated |
| 3.1(b) domain hypothesis | nodal cubic `y² = x²(x+1)` at the node, char ≠ 2 | `√(x+1) ∈ O^sh` (Hensel), two minimal primes; `O^sh ⊗ K` has exactly the two minimal primes, product of two fields | hypothesis needed | Check added |
| 3.1(b), non-reduced `X` | `Spec k[ε]/ε²` | `k` not flat over `k[ε]` (`Tor₁ ≠ 0`): no flat monomorphism from a field | vacuous, consistent | none |
| 4.1, torsion of `H¹(B, E)` | `E = (i_v)_*ℤ`, `E = (i_v)_*ℤ/n` | `Hom_cont(Ẑ, ℤ) = 0`; `ℤ/n`; both torsion | 2.2 suffices | route changed |
| 5.1 via TBHP §5.3(a) | `ℙ²_k`; non-split quadric; `Y = ∅` | invariants `ℚ_ℓ·h = c₁(O(1))`; `ℚ_ℓ(a+b)`, `a+b = c₁(O(1,1))`; `0` | the cited statement gives `w` with `c₁(w) = y` | route changed |
| Pic addition vs §3.4 | §3.4's case with `X` not quasi-compact | complement need not be noetherian, so it is not covered | "extends" made precise; Check asks a noetherian scheme | wording |
| Torsion addition, `R^q g_* = 0` | non-noetherian local rings | for affine étale `U`, `U ×_X Spec κ(ξ)` = finite étale over `κ(ξ)`; `H^q(−, ℚ-space) = 0`, `q > 0` | holds | sentence clarified |
| 2.1 Check, `Pic B ≠ 0` | `B = ℙ¹_k` | `deg O(v) = [κ(v):k] ≥ 1` | holds | wording |
| NM addition stalk | `O_v` a DVR | `m_v O^sh_v = m^sh` (Tau Ceti `maximalIdeal_eq_map`), so `ϖ` uniformises `O^sh_v` | holds | parenthetical added |

## Beyond the filed text

- 3.1(b): the nodal-cubic Check.
- The NeronModelsAndSemistableAbelianVarieties addition: the one-clause derivation of `O^sh_v ⊗ K = K^sh_v`.
- The SchemeAndStackFoundations torsion addition: one clarified route sentence.
- 5.1: citation of TwistedBundlesAndHermitianPencils §5.3(a) (C02).

## For the maintainer

- No section id, layer id or declaration name changed. Nothing other roadmaps cite was renamed.
- ResolutionInPositiveCharacteristic is now named in prose only (locators of 2.1, 4.2, 5.2, 5.3(v)), not on any Needs line, so it adds no supplier edge. It is earlier in the merge order than this roadmap's last supplier.
- The planned SchemeAndStackFoundations addition "torsion of cohomology above the non-torsion locus" is no longer on any target's route. Its plan entry is kept, `neededBy` empty, because it is a filed addition and the review asked for it to stay. The package still writes it.
- Clause (b) of the GaloisActionOnEtaleCohomology addition is now recorded only as the library's route. The entry stays whole as filed.
- Ownership against open pull requests: checked for the objects touched here, against ResolutionInPositiveCharacteristic and TwistedBundlesAndHermitianPencils. They are cited, not restated.

## Filed text

| Filed section | Where in the design | Status |
|---|---|---|
| §4, the Lean's own route ("RPC §4(h)") | 2.1, paragraph on the library's routes | reworded: the filed citation follows the text to ResolutionInPositiveCharacteristic §9.3(b) |
| §6(b) | 3.1(b) | same (its last clause, the pullback along a strict localisation, is now carried; F01) |
| §6 SSF §3.4 addition | SchemeAndStackFoundations Layer 3 addition | same statement; its relation to §3.4 made precise (C03) |
| §8(b) | 4.1 | same statement; the torsion step of the route goes through 2.2 (C01) |
| §8 SSF §2.14 addition | SchemeAndStackFoundations Layer 2 addition | same statement; one route sentence clarified |
| §9(a), step (1) | 5.2(a) route and locator paragraph; 4.2 locator | reworded: the stated route takes the model from DivisorClassesOnSurfacesOverFiniteFields §5.1(a); the filed citation follows the text to ResolutionInPositiveCharacteristic §9.2(c), given (R₀)_k of its §8.1, recorded as the library's source of the model (F02) |
| §9(c) | 5.1 | same statement; route cites TwistedBundlesAndHermitianPencils §5.3(a) (C02) |
| §9, "Resolution on this route" | 5.2, locator paragraph | reworded: names ResolutionInPositiveCharacteristic §9.2(c) given (R₀)_k (F02) |
| §9, GAEC §2.5 addition | GaloisActionOnEtaleCohomology Layer 2 addition | same (both clauses kept) |
| §10(v) | 5.3(v) | reworded: both halves (F02) |
