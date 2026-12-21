# FIX-RT-TwistedBundlesAndHermitianPencils~1

This round resolves red-team round 1 of the roadmap, passes a and b. Pass a raises one finding
(F01, P2), two small corrections and one format note. Pass b raises no finding, but five small
corrections and seven format notes. Where the two passes overlap, each item is settled once:

- a/F01 with b/C04 (the route of 2.3);
- a/C02 with b/C03 (the end goal in the Summary);
- a/N01 with b/N04 (a long Lean line);
- a's question on WeilConjectures §7.12 with b/C01.

Files changed, all under `packages/TwistedBundlesAndHermitianPencils/`:

- `README.md`:
  - the Summary;
  - Conventions (v) and the "Section ids" paragraph;
  - 2.1(d);
  - the first Check of 2.2;
  - the route, *Needs:* line and Dependencies sentence of 2.3;
  - one Example of Layer 3;
  - the second Check of 4.2;
  - three paragraphs of Scope and ownership;
  - the contracts of EtaleCohomologyFoundations, SchemeAndStackFoundations, GroupSchemesOverABase
    and MotivesAndAlgebraicCycles;
  - the OAI26lib reference.
- `Suggested.lean`: one docstring line broken in two. No declaration changed.
- `sources.toml`: `cited_for`, the two `version_note`s and the OAI26lib `locator`.
- `additions/ell-adic-kummer-sequence-and-tate-module-of-brauer-group.md`: four proposed names now
  in code font.

`metadata.toml`, `design/plan.json`, `additions.json` and the GroupSchemesOverABase unit are
unchanged.

## RT-TwistedBundlesAndHermitianPencils~1a/F01, RT-TwistedBundlesAndHermitianPencils~1b/C04 (P2) — applied

Old: the route of 2.3(a) took the projection formula and tr_X ∘ h_* = tr_C from
EtaleCohomologyFoundations §F.6. New: h_* is the pushforward of MotivesAndAlgebraicCycles §2.2,
defined for every morphism of smooth projective schemes, on the étale realisation of
MotivesAndAlgebraicCycles §2.7. The *Needs:* line, the Dependencies sentence and the contracts add
MotivesAndAlgebraicCycles §§2.2 and 2.7 and EtaleCohomologyFoundations §F.4.2.

**Verification.** The finding is right.

- **What §F.6 states.** EtaleCohomologyFoundations §F.6 on main (heading "Smooth purity, Gysin
  maps and cycle classes") defines "the Gysin map of a smooth pair `i : Z → X`" and proves its
  projection formula `i_*(a ∪ i^*b) = i_*a ∪ b`. Its other Gysin morphism, for lci morphisms, has
  no projection formula and no trace statement.
- **Why that is not enough.** In 2.3(a), h : C → X is any curve on X. That includes the
  normalisation of a singular curve, which is used in (c), as well as finite covers and constant
  maps.
- **What MAC §2.2 states.** MotivesAndAlgebraicCycles §2.2 on main constructs "pushforward for
  `f:X→Y` … as Poincaré adjoint of pullback, with degree `2(e-d)` and twist `e-d`". It proves
  "functoriality, projection formula, agreement with cycle pushforward", the traces, and "the
  fundamental class maps to `1`".
- **Why MAC §2.2 applies here.** MotivesAndAlgebraicCycles §2.7 makes étale cohomology such a
  realisation. Its trace is §0.11's, normalised by Tr c₁(O(1)) = 1, the convention of this
  roadmap. For h : C → X with dim X = d, the degree is 2(d − 1) and the twist is d − 1, so
  h_*1 ∈ H²ᵈ⁻²(X, ℚ_ℓ(d − 1)), as 2.3(a) writes it.
- **The filed text.** The filed text cites exactly "ECF §F.6, MAC §2.2" for this step. It lists
  MAC §§2.2 and 2.7 in the Needs of its §2. The package had dropped the citation, and this restores
  it.
- **The levels.** §2.7 uses the derived limit. The levels H^i(X, μ_(ℓⁿ)^(⊗j)) are finite
  (EtaleCohomologyFoundations §F.3), so it agrees with the plain limit of Conventions (v)
  (EtaleCohomologyFoundations §F.4.2). That is the identification 5.3 already makes, and it is why
  §F.4.2 joins the *Needs:* line.

**Why not b/C04's graph factorisation.** b/C04's alternative is also correct: factor h through its
graph C → C × X, a smooth pair, and then the projection. Its second step, however, needs the
pushforward along the smooth proper projection and its projection formula, which §F.6 does not
state either. MAC §2.2 gives both steps at once and is the filed citation. The route therefore
names it, and says that for a closed immersion with smooth image the pushforward is §F.6's Gysin
map.

**Pattern.** I searched the README for every other use of a pushforward, a Gysin map or §F.6:

- 2.3(b)–(c) and the d ≥ 3 remark in the route of 2.4 rest on 2.3(a), and now inherit the right
  citation.
- The ECF contract line for §F.6 read "the projection formula and Gysin maps", which overstated
  what §F.6 gives. It now reads "smooth purity and Poincaré duality, and the Gysin maps of smooth
  pairs with their projection formula".
- No other section pushes forward along a morphism that is not a closed immersion. 5.3 uses
  cl = c₁ for divisors (EtaleDualityAndPerverseSheaves §1.3) and the realisation of §2.7, both
  already cited.

## RT-TwistedBundlesAndHermitianPencils~1a/C01 (small correction) — applied

Old (2.1(d)): "… Pic⁰(C) is ℓ-divisible by (a) and §1.1(a). Both follow from H²(C, 𝔾_m) = 0 …".
New: "… The first follows from H²(C, 𝔾_m) = 0 …".

**Check.** Take L of degree 0. By (a), c₁(L) ↦ deg L = 0 in ℤ/ℓⁿ, and the trace is injective, so
c₁(L) = 0 in H²(C, μ_(ℓⁿ)). By §1.1(a), L = M^(⊗ℓⁿ), and deg M = 0. The vanishing of H²(C, 𝔾_m)
is not used. It gives T_ℓ = 0, and on its own it gives only Pic/ℓⁿ ≅ H²(C, μ_(ℓⁿ)), not
divisibility.

## RT-TwistedBundlesAndHermitianPencils~1a/C02, RT-TwistedBundlesAndHermitianPencils~1b/C03 (small correction) — applied

Old: the Summary named only the divisor statement. New, as its second sentence: "From that divisor
statement DivisorClassesOnSurfacesOverFiniteFields is planned to deduce, for abelian varieties over
global function fields, finite Tate–Shafarevich groups and the Birch and Swinnerton-Dyer formula."

**Source and wording.**

- The filed "Why it matters" names both end goals, the second through that roadmap.
- That roadmap's triage on the board (B2) states finiteness of Ш and the BSD formula, given the
  divisor statement for surfaces.
- It is not on main, so the clause says "planned".

**Length.** To keep the overview near its earlier length, the displayed sequence
0 → lim Pic/ℓⁿ → … was dropped from the sentence on what SchemeAndStackFoundations supplies. That
sentence still names the ℓ-adic Kummer sequence, and Layer 1 states the sequence. The overview
counts 431 words (527 tokens with symbols), against 405 (512) before.

## RT-TwistedBundlesAndHermitianPencils~1a/N01, RT-TwistedBundlesAndHermitianPencils~1b/N04 (format note) — applied

Old: line 29 of the module docstring of `Suggested.lean` ran to 149 characters. New: it is broken
after "`H²(C, h⁻¹μ_n)`,". Every line of the file is now at most 100 characters, and the text is
unchanged.

## RT-TwistedBundlesAndHermitianPencils~1b/C01 (small correction) — applied

Old (first Check of 2.2): "for X smooth proper and geometrically connected over that finite
field, (b) is the injectivity of WeilConjectures §7.12". New: "for X the base change of a smooth
proper geometrically connected surface over that finite field, …".

**Evidence.** WeilConjectures §7.12 on main is headed "Numerical divisor descent and surface
invariant comparisons". It extends the projective quotient "to smooth proper surfaces over finite
fields", and its API bullets work on smooth proper surfaces. The "In particular" paragraph of 2.2
already says "surface".

This also answers pass a's question for the author.

## RT-TwistedBundlesAndHermitianPencils~1b/C02 (small correction) — applied

Old (Scope): "§5.3 reaches the same predicate through the strong property, by a route independent
of that roadmap's" and "All of them rest on the cochain model of RankGapsOnThickCrosses". New: "§5.3
reaches the same predicate from the strong property" and "All of them are planned on the cochain
model of RankGapsOnThickCrosses, in TwistedBundlesAndHermitianPencils, Part IV, …".

**Evidence.** The filed "Relation to DivisorClassesOnSurfacesOverFiniteFields" says that roadmap
reaches (C_ℚ) from the strong form "with four further inputs", the passage 5.3(a) makes. So "a
route independent" was unsupported. On the board, DivisorClassesOnSurfacesOverFiniteFields has
only `target.md`, and RankGapsOnThickCrosses is not on main. The new sentences claim nothing about
their text.

## RT-TwistedBundlesAndHermitianPencils~1b/C05 (small correction) — applied

Old (Scope, library paragraph): "Strong.lean and SurfaceStrongProof.lean state and prove the forms
of 4.2 and 5.1 over such a field". New: "… the forms of 4.2, 5.1 and 5.2 over such a field, the last
under the exclusion interface (in SurfaceStrongProof.lean, the lemma surface_piece and the instance
of the class SurfaceStrong)". The References and the OAI26lib `locator` name both.

**Evidence.** I opened the recorded file (OAI26lib, SurfaceStrongProof.lean; extraction lines
124–154):

- `surface_piece` treats Krull dimension 0, 1 and 2 under `[Exclusion]`. In dimension 2 it uses
  `Exclusion.bound`, `br_birational` and `strong_of_bound`, as the route of 5.2 does.
- `instance : SurfaceStrong` assembles the components.

This carries the filed §5(b) status, "proved in the collection's Lean development".

## RT-TwistedBundlesAndHermitianPencils~1b/N01 (format note) — disputed

**Evidence.** The section check reads a *Needs:* line against main, and it does not apply this
package's additions. I tested the id form on a scratch copy of the README:

- 0.1's line read "GroupSchemesOverABase §§4.6 and 4.10".
- 1.1's line read "SchemeAndStackFoundations §§2.1, 2.11, 2.22 and 2.26".

The check on that copy gave:

```
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md:187: GroupSchemesOverABase §4.10: not in the README
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md:253: SchemeAndStackFoundations §2.26: not in the README
sections: 2 finding(s) against c1c913c51960 (…)
```

UNRESOLVED blocks submission. So until the port, the *Needs:* lines name the new sections by layer
and title. The routes, the Dependencies, the Scope and the contracts already cite them by id, and
the additions check reads those (it reports no problem). After the port the four lines can take the
ids.

## RT-TwistedBundlesAndHermitianPencils~1b/N02 (format note) — applied

Old: "§2.26, the section this roadmap adds at the end of SchemeAndStackFoundations Layer 2" (Scope
and contracts), and likewise for §4.10. New: "at the end of SchemeAndStackFoundations Layer 2" in
Scope, and "at the end of Layer 2" and "at the end of Layer 4" in the contracts. These say where
the sections stand.

## RT-TwistedBundlesAndHermitianPencils~1b/N03 (format note) — applied differently

Old (second Check of 4.2): "… by the Riemann hypothesis of the Weil conjectures; …". New: "… of the
Weil conjectures (DeligneWeightsAndPurity §4.3, for a model of X over a finite field); …". The other
Checks keep their owners where they are and their *Needs:* lines are unchanged.

**Why the Checks' owners stay out of the *Needs:* lines.** The brief says a *Needs:* line lists
what a target's statement and route need, and holds prerequisites only. The scheduler reads every
item on it as a need. The comparisons in the Checks of 0.1, 2.2 and 4.3 already name their owners
at the claim:

- AlgebraicModuliForArithmeticGeometryPartII §2.12(b);
- WeilConjectures §7.12;
- SchemeAndStackFoundations §5.10;
- EtaleCohomologyFoundations §0.9;
- SchemeAndStackFoundations §2.16.

Listing them would hold those sections behind ones that neither their statement nor their route
uses. Only the 4.2 Check had no owner named, and DeligneWeightsAndPurity §4.3 ("The Weil theorem for
smooth projective varieties", on main) is that owner.

## RT-TwistedBundlesAndHermitianPencils~1b/N05 (format note) — applied

`cited_for` now lists only where each source is cited:

- OAI26TCD: Scope and References.
- OAI26lib: 3.1, 3.2, 4.1, 4.5, Scope and References.

Each source was checked by a grep of the README per section. Both `version_note`s now say "the
roadmaps DivisorClassesOnSurfacesOverFiniteFields and RankGapsOnThickCrosses cite … under the same
key", in place of board paths. Both board manifests record the same keys, with the same OAI26TCD
hash.

## RT-TwistedBundlesAndHermitianPencils~1b/N06 (format note) — applied

Old: *kummer_transition*, *ellAdic_kummer_sequence*, *ellAdic_tower_strict* and
*ellAdic_kummer_kernel* were in italics, in the §2.26 unit and in the SchemeAndStackFoundations
contract. New: they are in code font, as SchemeAndStackFoundations writes `brauer_kummer_sequence`,
which its `Suggested.lean` also does not declare. The full gate reports `readme-ids-missing=0`.

## RT-TwistedBundlesAndHermitianPencils~1b/N07 (format note) — applied

Conventions (v) now defines Hⁱ(X, ℤ_ℓ(j)) and Hⁱ(X, ℚ_ℓ(j)) for every integer j, through the
twists (ℤ/ℓⁿ)(j) of EtaleCohomologyFoundations §F.0.3. For j = 1 these are the old groups, and 2.3
uses j = d − 1 and j = d. A sentence under "Section ids" says that the title names the series.

## Questions for the author (pass b)

- **4.1 and 4.3 cite no source.** Their definitions, Frobenius germs from models and relative
  groups H^i(X, j_!j^*A), are this roadmap's own and written from the mathematics. They rest on the
  cited supplier sections (SchemeAndStackFoundations §§0.9 and 0.29, EtaleCohomologyFoundations
  §§0.7, F.0.4 and F.10.2). The library's Frobenius-germ and scheme-pair files are not recorded
  texts and are not cited. No change.
- **3.2's Example omits "noetherian".** Applied: the Example now reads "For a noetherian regular
  integral X …", which agrees with 3.1 and PurityForFlatCohomology §7.9.

## Checks run

**Lean.** `lake env lean <Suggested.lean>`, run from the content checkout:

```
…/Suggested.lean:62:8: warning: declaration uses `sorry`
```

There is no other message. No `TauCeti.*` object file was missing.

**`#check` pass.** I appended
`#check @TauCetiRoadmap.TwistedBundlesAndHermitianPencils.exists_pow_eq_pow_of_numericallyTrivial`
to a scratch copy and elaborated it once:

```
∀ (k : Type u_1) [inst : Field k] [IsAlgClosed k] {X : Scheme} (x : X ⟶ Spec ↧k) [IsProper x],
  ∃ m, 0 < m ∧ ∀ (a : TauCeti.AlgebraicGeometry.LineBundleClass X),
    TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial k x a → ∀ (n : ℕ), ↑n ≠ 0 → ∃ b, a ^ m = b ^ n
```

This is unchanged and agrees with README 0.1. No binder was lost.

**Depcheck.**

```
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

There is no UPWARD line and no CYCLE line. MotivesAndAlgebraicCycles was already a supplier (5.3),
so the edge count is unchanged.

**Sections.**

```
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Full gate on a scratch copy** of README, Suggested.lean and metadata.toml: every count is 0
except `git=1`. That failure ("not a git repository") is an artefact of the scratch copy.

**Additions.** The worker's `additions.package_problems` on the package returns `[]`. The §2.26
and §4.10 ids are still the next free ids on main (c1c913c): Layer 2 of SchemeAndStackFoundations
ends at §2.25, and Layer 4 of GroupSchemesOverABase ends at §4.9. Neither id is mentioned in those
READMEs.

**Citation leads** (`roadmaps resolve`): the same two as before, SchemeAndStackFoundations §2.26
and GroupSchemesOverABase §4.10. Both are this package's own additions. No Lean name was found
missing.

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | MotivesAndAlgebraicCycles §2.2 | yes (main) | yes: pushforward for every `f:X→Y` as Poincaré adjoint, projection formula, agreement with cycle pushforward, fundamental class ↦ 1 | over algebraically closed k, char F = 0; extended to all smooth projective schemes by components |
| 2.3 | MotivesAndAlgebraicCycles §2.7 | yes (main) | yes: étale realisation with §0.11's trace (Tr c₁(O(1)) = 1), Poincaré duality and Gysin maps from §F.6 | geometric cohomology; k algebraically closed here |
| 2.3 | EtaleCohomologyFoundations §F.4.2 | yes (main) | yes: `RΓ(X,K_Zℓ) ≅ Rlim RΓ(X,K_n)` | with finite levels (§F.3) the derived limit is the plain one |
| 2.3 | EtaleCohomologyFoundations §F.6 | yes (main) | yes: smooth purity and Poincaré duality, Gysin maps of smooth pairs | no longer cited for a general h |
| 2.3 | EtaleCohomologyFoundations §§0.11, F.3; EtaleDualityAndPerverseSheaves §1.3; SchemeAndStackFoundations §5.1; AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes (main) | yes | unchanged citations |
| Conventions (v) | EtaleCohomologyFoundations §F.0.3 | yes (main) | yes: `Λ(m)` for every integer m, dual powers, coefficient reductions | not a Needs line |
| 4.2 (Check) | DeligneWeightsAndPurity §4.3 | yes (main) | yes: eigenvalues of geometric Frobenius on Hⁱ(X, ℚ_ℓ) of smooth projective X₀ over 𝔽_q are Weil q-numbers of weight i | Check only |
| 2.2 (Check) | WeilConjectures §7.12 | yes (main) | yes, for surfaces | the Check now says surface |

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.3(a) with the pushforward of MAC §2.2 | ℙ², h a line, y = c₁(O(1)) | tr_C(h^*y) = degree of O(1) on the line = 1; h_*1 = c₁(O(1)), tr_X(y ∪ y) = 1 | holds | route |
| same | nodal cubic D ⊂ ℙ², h : ℙ¹ → D the normalisation (not a closed immersion) | h birational onto D, so h_*[ℙ¹] = [D] and cl = 3c₁(O(1)); tr_C(h^*y) = deg h^*O(1) = 3 = tr_X(y ∪ 3y) | holds | none |
| same | h : ℙ¹ → L ⊂ ℙ², z ↦ z², onto a line | h_*[ℙ¹] = 2[L]; tr_C(h^*y) = 2 = tr_X(y ∪ 2y) | holds | none |
| same | h constant | h^*y factors through H²(point) = 0; h_*[C] = 0 and, in MAC's degree 2(d − 1), h_*1 factors through H⁻²(point) = 0 | 0 = 0 | none |
| same, d = 1 | X a curve, h : C → X finite of degree e | tr_C(h^*y) = e·tr_X(y); h_*[C] = e[X], cl = e ∈ H⁰(X, ℚ_ℓ(0)); tr_X(y ∪ e) = e·tr_X(y) | holds | none |
| same, d = 0 | X = Spec k | every curve constant; H²(X, ℚ_ℓ(1)) = 0 and H⁻²(X, ℚ_ℓ(−1)) = 0 | 0 = 0; twist −1 now defined | Conventions (v) for every j |
| same, twist and degree | MAC §2.2: degree 2(e − d), twist e − d for f : X → Y | from dim 1 to dim d: degree 2(d − 1), twist d − 1 | matches H²ᵈ⁻²(X, ℚ_ℓ(d−1)) | none |
| Conventions (v), every j | j = 1; j = 0 on ℙ¹; j = 2 on ℙ²; j = −1 on Spec k̄ | reduction of (ℤ/ℓⁿ⁺¹)(1) is ζ ↦ ζ^ℓ (§F.0.3, independence of n), the old tower; H⁰(ℙ¹, ℤ_ℓ(0)) = ℤ_ℓ; H⁴(ℙ², ℤ_ℓ(2)) = ℤ_ℓ·c₁(O(1))²; H⁰(Spec k̄, ℤ_ℓ(−1)) = Hom(ℤ_ℓ(1), ℤ_ℓ) ≅ ℤ_ℓ | consistent; the colimit variant ℚ_ℓ/ℤ_ℓ(j) is excluded by "lim" | definition added |
| 2.1(d), attribution | elliptic curve E; degree-0 L | Pic⁰ = E(k), ℓ-divisible; c₁(L) ↦ 0 ∈ ℤ/ℓⁿ, so L = M^(⊗ℓⁿ) by §1.1(a), with deg M = 0 | the divisibility uses (a) and §1.1(a), not H²(C, 𝔾_m) = 0 | sentence |
| 2.2, first Check | ℙ¹ × ℙ¹ from 𝔽_q | Num = ℤ², ρ = b₂ = 2, Num ⊗ ℚ_ℓ ≅ H²(X, ℚ_ℓ(1)) | holds for surfaces, the scope of §7.12 | "surface" |
| 3.2, Example | Spec R, R a DVR, U = Spec K | Br(R) → Br(K) injective | holds with "noetherian", as 3.1 asks | word added |
| 4.2, second Check | ℙ² over 𝔽̄_p with model ℙ²_(𝔽_p), n = 1 | F₁^* on H²(ℙ², ℚ_ℓ) is geometric Frobenius, eigenvalue p of absolute value p¹ (DWP §4.3, weight 2); F₁^*x = x forces x = 0 since p ≠ 1 | the Check's claim holds | owner named |
| Summary, end goal | DivisorClassesOnSurfacesOverFiniteFields triage, B2 and the scope list | finiteness of Ш and BSD for every abelian variety over every global function field of characteristic p, given the divisor statement | agrees; not on main, so "planned" | sentence |
| Scope, 5.3 sentence | 5.3(a) | strong at ℓ ⇒ CH¹(X₀) ⊗ ℚ_ℓ → H²(X, ℚ_ℓ(1))^(Gal) onto | "from the strong property" is exact | clause dropped |
| Scope, library 5.2 | OAI26lib SurfaceStrongProof.lean, lines 124–154 | dimension cases 0, 1, 2 under `[Exclusion]`; instance `SurfaceStrong` | agrees with 5.2's route | sentence |

## Beyond the filed text

- Conventions (v) defines the twists Hⁱ(X, ℚ_ℓ(j)) for every integer j. The filed Conventions (i)
  define only twist 1, and 2.3 uses j = d − 1 and j = d.
- 2.3 cites EtaleCohomologyFoundations §F.4.2 for the identification of the plain limit with the
  realisation of MotivesAndAlgebraicCycles §2.7.
- The second Check of 4.2 names DeligneWeightsAndPurity §4.3.
- The 3.2 Example says "noetherian".
- One sentence on the series' title.

## Doubts about the filed text

None new.

## For the maintainer

- **No section ids or cited names changed.** No Lean declaration changed.
- **New supplier edges.** 2.3 now cites MotivesAndAlgebraicCycles §§2.2 and 2.7 and
  EtaleCohomologyFoundations §F.4.2. Both roadmaps are on main and already suppliers.
- **After the port.** The *Needs:* lines of 0.1, 1.1, 1.2 and 1.3 can cite GroupSchemesOverABase
  §4.10 and SchemeAndStackFoundations §2.26 by id (b/N01). Until then the section check refuses the
  ids.
- **The §2.26 unit.** It now writes its four proposed names in code font, in the supplier's style.
  No other line of either unit changed, and the ids stand.
- **Ownership.** This round introduces no new object, only citations of existing sections and a
  notation for twists. No owner search against the open pull requests was needed.
- **Untrusted text.** Nothing in the reviews, the sources or the sibling READMEs read as an
  instruction.

## Filed text

| filed section | status |
|---|---|
| §2(a) (curves) | reworded: 2.1(d) attributes the vanishing of H²(C, 𝔾_m) to T_ℓ = 0 only (a/C01) |
| §2(b) (curve detection) | corrected: F03 (REV-PKG~2), unchanged; its first Check now restricts the comparison with WeilConjectures §7.12 to surfaces (b/C01) |
| §2(c) (projection formula) | reworded: 2.3(a)–(b); the route again cites MotivesAndAlgebraicCycles §2.2 (with §2.7) beside EtaleCohomologyFoundations §F.6, as filed (a/F01) |
| §5(b) (exclusion gives the strong statement), status | same: 5.2; the Scope now records the filed status "proved in the collection's Lean development" for it (b/C05) |
| Conventions (i) (ℓ-adic notation) | reworded: Conventions (v), extended to every twist j (b/N07) |
| Relation to DivisorClassesOnSurfacesOverFiniteFields; Why it matters (end goals) | reworded: the Scope sentence on DivisorClassesOnSurfacesOverFiniteFields (b/C02); the Summary names both end goals (a/C02, b/C03) |
| §6 (cochain gerbes) | NOT CARRIED, as settled in an earlier round; only the Scope's wording changed ("planned on the cochain model", b/C02) |
