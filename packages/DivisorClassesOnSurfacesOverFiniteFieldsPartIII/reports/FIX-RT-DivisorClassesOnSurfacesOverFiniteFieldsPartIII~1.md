# FIX-RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~1

Repair after red-team round 1. Pass a (`RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~1a`, verdict needs_changes) has one finding F01 (P2), small corrections C01–C03 and notes N01–N02. Pass b (`RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~1b`, verdict accepted) has small corrections C01–C05 and notes N01–N03. Where they overlap: ~1a/C01 = ~1b/C01; ~1a/C02 covers ~1b/C04 and ~1b/N03; ~1a/N01 = ~1b/N01; ~1a/N02 = ~1b/N02. Pass a's table calls F01 "R01"; it is the same finding.

Files changed: `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`, `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/Suggested.lean` (module docstring only), `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/additions/split-low-degree-leray.md`, `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/sources.toml` (`cited_for` of MilneADT). `additions.json`, `design/plan.json`, `metadata.toml` and the other units are unchanged.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~1a/F01 (P2) — applied

Verified. All four declarations are at the pinned Tau Ceti: `CategoryTheory.Sheaf.H.lerayEdge_one_injective` (TauCeti/CategoryTheory/Sites/SheafCohomology/Leray/Edge/Basic.lean), and `exact_lerayEdge_one_lerayFiveTermMap`, `exact_lerayFiveTermMap_lerayTransgression` and `exact_lerayTransgression_lerayEdge_two` (…/Leray/FiveTerm/Basic.lean). They are stated for an adjunction `pb ⊣ pf` of abelian sheaves with `pb` exact and the comparison of constant sheaves an isomorphism. The filed §4 says the same: "Tau Ceti has the exact sequence …; the clause on a retraction is what this addition adds".

Old → new:
- Unit §2.26: "Prove: (a) the sequence … is exact …; (b) suppose moreover …" → "Recall that the sequence … is exact … (Tau Ceti's five-term exactness, the four names) …, which this section takes as given. Prove: suppose moreover …". The surjectivity now names "the edge map … of the spectral sequence of §2.2".
- README 3.2(d): "(SchemeAndStackFoundations §2.26(a))" → the five-term sequence of SchemeAndStackFoundations §2.2, recalled in §2.26 (`exact_lerayEdge_one_lerayFiveTermMap`).
- Contract §2.26: "recalls …, and states: given moreover …".

Pattern: every mention of §2.26 was checked. The 3.2 `*Needs:*` line and its Dependencies sentence now name the Tau Ceti exactness. The unit's Check on `ℙ¹_k` notes the injectivity from the recalled sequence. Unchanged because already right: README lines 500, 642, 906 and Scope, which already lists the four names under "Already in the library". The NM §6.16 unit cites the five-term sequence through SchemeAndStackFoundations §2.2, not through §2.26.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~1a/C01, RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~1b/C01 (small correction) — disputed

The section check, which this brief makes binding, applies no supplier unit. So a `*Needs:*` citation of an id that only a unit of this package adds is `UNRESOLVED`, and the brief calls that line a defect of the README.

Evidence: a scratch copy of the package with only the 2.1 line changed to "SchemeAndStackFoundations §§2.1 and 2.27; NeronModelsAndSemistableAbelianVarieties §6.16" gives:

```
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:299: NeronModelsAndSemistableAbelianVarieties §6.16: not in the README
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:299: SchemeAndStackFoundations §2.27: not in the README
sections: 2 finding(s) against 426e65cc3034 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The package report records 8 such lines for all five clauses. Pass a's own wording puts the change at the port ("When the package is ported, after the units are applied"). Meanwhile each `*Needs:*` clause names the section by its title, which is the unit's title, and the routes, Dependencies paragraphs, Scope and contracts carry the ids. For the port, the five clauses become:
- 2.1: SchemeAndStackFoundations §§2.1 and 2.27; NeronModelsAndSemistableAbelianVarieties §6.16;
- 2.3: SchemeAndStackFoundations §§0.14, 0.31, 1.15, 2.3, 2.11 and 2.27; NeronModelsAndSemistableAbelianVarieties §6.16;
- 3.2: SchemeAndStackFoundations §§2.1, 2.2, 2.11 and 2.26;
- 3.4: SchemeAndStackFoundations §3.9;
- 5.1: GaloisActionOnEtaleCohomology §2.7; MotivesAndAlgebraicCycles §7.28.

## Small corrections and notes applied

- ~1a/C02, ~1b/C04, ~1b/N03:
  - JacobianChallenge §D.8 is now on the `*Needs:*` line of 4.2, and on that of 3.5 marked "(the Jacobian of the second Check)". It is in both Dependencies paragraphs.
  - The route of 4.2(b) now names the Jacobian of §D.8 and its points over every field over `K`; I read §D.8 on main.
  - The contract says where §E.2 and §D.8 are used.
  - SchemeAndStackFoundations §2.11 is on the `*Needs:*` line of 1.2, and the Dependencies paragraph says "the third in a Check". I did not write a bare `§2.11` there, since a bare id reads as this roadmap's own.
  - DivisorClassesOnSurfacesOverFiniteFields §4.2 is on the `*Needs:*` line of 2.3 and in its Dependencies sentence. At the open head, its Check gives `Ш = Br(E₀ × ℙ¹) = Br(E₀) = 0` for the constant curve.
- ~1a/C03: verified in MilneADT. II §2 fixes a global field, number field or function field (MilneADT line 6063). §5 takes `𝒜` an abelian scheme over an open `U` (line 7232). Lemma 5.5 and (5.5.1) are at lines 7365–7379, where `K_v` is the fraction field of `O^h_v`, and I 3.10 gives the passage to completions (line 7380).
  - 2.1: "over number rings" → "for an abelian scheme over an open subscheme, over number fields and function fields alike".
  - 2.3(b): the same locator is added, with I, Remark 3.10, p. 47, for completions.
  - `sources.toml`: MilneADT `cited_for` gains "2.3".
- ~1b/C02: verified. The stalk computation shows `res` is an isomorphism for every `i`. It does not show anything about the map of 3.1(c), whose target is `R¹f′_*(j⁻¹𝔾_(m,X))`. The Check now says that pullback, the map `res` of 3.2, identifies `i⁻¹R¹f_*𝔾_m` with `R¹f′_*𝔾_(m,X′)` for every `i`. It also says why this is not the map of (c): for a closed point of a base, the stalks of `j⁻¹𝔾_(m,X)` are units of strict henselizations of the surface, one dimension larger.
- ~1b/C03: verified. `Witness` in OAI26lib (TateShafarevich/Retract.lean) quantifies over every field and endomorphism, and `Witness.retract` uses it at one geometric point. The closing sentence of the route of 3.5 now says that (c) uses the witness only at `K′ = k^s` and for automorphisms. The definition keeps the quantification of the library and of DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a), so that the conclusion of that section is a witness as it stands. The third Check of 3.5 stays: it is true and tests the definition.
- ~1b/C05: verified. 1.1(b) and the Conventions define `K_v = Frac Ô_v` with Mathlib's `AdicCompletion`, and Tau Ceti has `TauCeti.Place.Completion` (FieldTheory/FunctionField/Place/Completion/Basic.lean, line 50). The docstring of `Suggested.lean` now names two missing things, the abelian étale sheaf and the restriction maps, and says the completions are definable. The conclusion that no headline is statable is unchanged.
- ~1a/N02, ~1b/N02: JR now takes "a natural number `n ≠ 0`". It says that the integer `n ≠ 0` of DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a) (read at its open head: "an integer `n ≠ 0`") becomes `|n|` on replacing `b` by `−b`. Same pattern in 3.5(b), whose "This is the conclusion of … §3.8(a)" now adds "with `b` replaced by `−b` when the integer there is negative". The filed §7(b) has `n ∈ ℕ` for the witness, as the README does.
- ~1a/N01, ~1b/N01: nothing to change. The second of two adders of SchemeAndStackFoundations §§2.26–2.28, 3.9 to merge renumbers its addition and its citations; for this package that includes the citation of SchemeAndStackFoundations §2.27 inside the unit for NeronModelsAndSemistableAbelianVarieties §6.16.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| SSF §2.26 unit, recalled sequence and split clause | `f = id`; `ℙ¹_k → Spec k` with a rational point; the real conic `x² + y² + z² = 0` | `R¹id_* = 0`: `H¹ ↠ 0`, `0 ↪ H²`. `E_2^(0,1) = ℤ`, and `d_2 : ℤ → Br(k)` is `0` because the edge `Br k → Br ℙ¹_k` is split by the point, so `Pic ℙ¹_k = ℤ ↠ ℤ`; the kernel is the image of `H¹(k, 𝔾_m) = 0`, so the map is bijective. Conic: the edge on `H²` kills the quaternion class, `d_2 : ℤ ↠ ℤ/2`, image `2ℤ` | holds; the section is needed | (a) recalled, not proved |
| 3.2(d) route | `ℙ¹_k`; `f = id_S` | `ker(ℤ → ℤ) =` image of `0`; `R(id) = 0`, `edge : Pic S → 0` with kernel `Pic S =` image of `H¹(S, 𝔾_m)`, consistent with the hypothesis `H¹(S, 𝔾_m) = 0` | holds | citation only |
| 3.1 last Check | `f : ℙ¹ × B → B`; `i = id`; `i : Spec κ(v) → B` | stalks `Pic ℙ¹_(O^sh) = Pic(O^sh) ⊕ ℤ = ℤ` on both sides, `O(1) ↦ O(1)`, so `res` is bijective. `(j⁻¹𝔾_(m,X))_x̄′ = (O^sh_(X,x))^×` has dimension 2 at a closed point and 1 at the generic point of the fibre, against 1 and 0 for `O^sh_(X′,x′)` | holds | reworded as C02 asks |
| 4.2(b) route with JacobianChallenge §D.8 | `C = E` elliptic with origin `O` | `Pic E_(K^s) = E(K^s) ⊕ ℤ` via `L ↦ (L − deg L·[O], deg L)`; `a(x) = [x] − [O]`, `b ∘ a = 1`, `n = 1`; `J(K′) = Pic⁰ E_(K′)` because the rational point makes the Picard functor a sheaf | holds | citation added |
| JR, natural `n` | Part II witness with `n = −2`; `n = 0` | `(−b)(a(x)) = 2x`, so `|n| = 2 ∈ ℕ`; `n = 0` is excluded by `n ≠ 0` | holds | wording |
| 3.5 route remark | `Gal(k^s/k)` acting on `A(k^s)` and `Pic C_(k^s)` | only `K′ = k^s` and automorphisms over `k` enter `etale_galois_comparison` | holds | wording |
| Milne locators in 2.1 and 2.3(b) | `K` a number field; `K` a function field; `U = X` | II §2 and §5 cover both; (5.5.1) uses henselian `K_v`; I 3.10 gives injectivity into `H¹(K̂_v, A)` | holds | locator corrected and added |
| `Suggested.lean` docstring | `K_v` | `Frac (AdicCompletion (maximalIdeal O_v) O_v)` and `TauCeti.Place.Completion` both exist at the pins; the sheaf and restriction maps do not | holds | docstring corrected |

Every Check of the changed sections was recomputed against the changed statements: the three Checks of the §2.26 unit, the four of 3.1, the three of 3.2 and the three of 3.5. None contradicts a statement.

## Checks

**Elaboration.** `lake env lean packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/Suggested.lean`, run from the content checkout: exit 0, no messages. The file declares nothing, so the `#check @name` comparison has nothing to compare. The only change is the module docstring. The supplier declaration in `additions/pic-onto-flat-monomorphism.lean` is unchanged.

**Dependency check.**

```
depcheck: 125 roadmaps, 573 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
sections: 0 finding(s) against 426e65cc3034 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## For the maintainer

- No Lean name changes. No name that another roadmap cites changes. No id changes.
- At the port, once the units are applied, the five `*Needs:*` clauses listed under C01 should take the ids.
- The unit for SchemeAndStackFoundations §2.26 now states only the split clause, as the filed §4 has it, and recalls the five-term exactness from Tau Ceti. Its id, title and place in `additions.json` are unchanged.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §4, the SSF §2.2 addition | unit `additions/split-low-degree-leray.md` (SchemeAndStackFoundations §2.26) | reworded: the exact sequence is recalled from Tau Ceti and the retraction clause is the statement, as the filed text says ("Tau Ceti has the exact sequence …; the clause on a retraction is what this addition adds") |
| §5(d) route | README 3.2(d) | reworded: the kernel of the edge is cited to the five-term sequence (SchemeAndStackFoundations §2.2, recalled in §2.26); the statement is unchanged |
| §7(b), Witness; §7 route (c) | README 3.5(b), route of 3.5 | same statement (`n ∈ ℕ`); a sign remark is added. The filed route remark ("This is why the Lean's Jacobian retracts ask every field `K′` and every field endomorphism") is reworded as ~1b/C03 asks; it is a remark on the route, not a statement |
| §9(b), Jacobian retracts (`n ≠ 0`) | README Conventions (JR), 5.2(c) | reworded: `n` is a natural number `≠ 0`, matching the filed Witness `n ∈ ℕ`, with the sign remark |

## Beyond the filed text

- Citations added on `*Needs:*` lines for items the Checks and the routes already used: SchemeAndStackFoundations §2.11 (1.2), DivisorClassesOnSurfacesOverFiniteFields §4.2 (2.3), JacobianChallenge §D.8 (3.5, 4.2), and Tau Ceti `CategoryTheory.Sheaf.H.exact_lerayEdge_one_lerayFiveTermMap` (3.2).
- Milne, II Lemma 5.5 and I Remark 3.10, cited in 2.3(b). Both are already in References and `sources.toml`.

## Doubts about the filed text

- none
