# Review of UnstableMotivicHomotopyTheory (pull request #7211 at 8cfbaaa)
**Verdict:** accepted

**Summary.** Accepted: the mapping-space correction preserves the homotopy-pullback theorem and correctly qualifies when all four corners are Kan. The deferred core metadata correction is resolved. One earlier small correction to the pull request description remains; there are no findings, no format notes and no questions left for human reviewers.

## C01 — The description still calls two suppliers on main an outstanding dependency

The description could make a reader wait for suppliers that have already landed. Its paragraph on this roadmap says: “both Parts are added by another open pull request, which therefore merges first”. Main contains `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/README.md`, including the seven cited sections beginning at lines 76–199, and `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/README.md`, whose §1.4.3 is at line 206. All eight sections state the cited inputs. Replace the quoted sentence with “Both Parts are on main.”

## Deferred findings

- D01 — resolved: `TauCetiRoadmap/UnstableMotivicHomotopyTheory/metadata.toml`, line 2, now says `core = true`.

## Previous findings

- C01 — not repaired: the description still says the two ModelCategoryTheory Parts are added by another open pull request; both are on main.
- C02 — repaired: the previously deferred core classification is now present in `metadata.toml`, line 2 (D01 resolved).

The previous review raised no P1 or P2 finding.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 target 9: pullback, fibration and Kan corners | Terminal C; F = discrete {0,1}; A = ∅; B = A′ = Δ[0] | B′ has two points; Map(B′,F) has 4 points; Map(B,F) × Map(A′,F) over Map(A,F) has 2×2 = 4 | Restriction 2 → 1 is a Kan fibration; all four corners are Kan | corrected claim holds |
| §0.1 target 9: arbitrary A′ need not give Kan corners | C = BC₂; A = B = ∅; A′ = *; projectively fibrant F with F^{C₂} = Δ[1] | B′ = *; pullback = Δ[1] ×_* * = Δ[1]; Λ²₀ with vertices (0,1,0) has 0 fillers | Homotopy pullback holds; two corners are not Kan | added qualification is justified |
| §1.2 target 1: mapping-cylinder use of §0.1 target 9 | F constant discrete {0,1}; an elementary square with every restriction the identity | F(W)^{Δ[1]} = 2; endpoints form the diagonal 2 → 4; pullback along identity 4 → 4 has 2 points | Map(K_Q,F) = 2 = F(X); comparison is identity | dependent use remains valid |

The rows for untouched statements stand as in the previous review, of `5a4b330`.

For the second row, start with Δ[1] with trivial C₂-action and attach free C₂-orbits of horn fillers until its underlying simplicial set is Kan. The added simplices have free action, so the fixed simplicial set remains Δ[1]. Thus Map(*,F) = Δ[1], while Map(∅,F) = *. This tests precisely the corner condition removed by the repair.

In general, the tensor–hom adjunction sends the pushout to a pullback. The simplicial model axiom gives the fibration Map(B,F) → Map(A,F); right properness of simplicial sets makes this a homotopy pullback without assuming Map(A′,F) is Kan. If A′ is cofibrant, its pushout B′ is cofibrant too. In §1.2 the cylinder uses h_W ⊠ ∂Δ[1] → h_W ⊠ Δ[1] and h_U ⨿ h_V, all cofibrant, so that use retains Kan corners.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | ModelCategories §6.1 | yes, main | yes: projective structures, generators and inherited properness | §§6.1.2–6.1.4, lines 694–721 |
| §0.1 | ModelCategories §6.2 | yes, main | yes: restriction and homotopy Kan extensions | §§6.2.1–6.2.2, lines 725–755 |
| §0.1 | ModelCategories §3.2 | yes, main | yes: homotopy cartesian squares | §3.2.7, lines 387–397 |
| §0.1 | ModelCategories §3.3 | yes, main | yes: pullback along a fibration in a right proper category | §3.3.4, lines 435–439; no fibrancy requirement on all corners |
| §0.1 | ModelCategories §4.1 | yes, main | yes: combinatorial and accessible model categories | §4.1.1, lines 472–480 |
| §0.1 | GeneralizedCohomology §2.1 | yes, main | yes: Kan–Quillen structure on SSet | lines 421–468 |
| §0.1 | GeneralizedCohomology §2.12 | yes, main | yes: right properness for arbitrary simplicial sets | lines 1978–1989 |

- Incremental re-review of 4 changed lines since `5a4b330`: §0.1 target 9 and core metadata; no section, target, source or Lean declaration added. The seeded sample intersects §0.1 only.
- Source verification: 3 locators in Lurie, *Higher Topos Theory*, author's 9 April 2017 version: Proposition A.2.4.4 and Remark A.2.4.5, printed p. 816; Remark A.3.1.6, printed pp. 851–852. They supply the properness criterion and mapping-space fibration.
- Supplier verification: 15 distinct sections read on main, including the seven above and all eight cited sections of KanQuillen and BousfieldLocalization behind the nine section-check messages.
- Pinned declarations opened: Mathlib `CategoryTheory.Enriched.FunctorCategory.enrichedHom`, `Mathlib/CategoryTheory/Enriched/FunctorCategory.lean:63`; Tau Ceti `SSet.modelCategoryQuillen.weakEquivalence_iff`, `TauCeti/AlgebraicTopology/SimplicialSet/WeakEquivalence.lean:72`.
- Automatic checks: the worker reports only the section-check failure below; the targeted build passes. Direct `lake env lean` also passes with only three `sorry` warnings. A separate `#check @name` probe printed all 7 signatures: binders agree with the unchanged README declarations, including finite coproducts for reflection; no signatures changed. Earlier one-tactic probes stand.
- Pull request title and its passages about this roadmap checked against the head; C01 persists. No changes outside the seventeen named folders and the authorized fingerprint record; no fingerprint classification is due for this new folder.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 160 roadmaps, 1115 edges, 0 problem(s)
```

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md:197: KanQuillen §1.4.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md:345: KanQuillen §1.4.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md:435: BousfieldLocalization §1.1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md:435: BousfieldLocalization §1.1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md:435: BousfieldLocalization §1.1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md:435: BousfieldLocalization §2.1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md:435: BousfieldLocalization §2.1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md:436: BousfieldLocalization §2.2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md:436: BousfieldLocalization §2.2.3: no roadmap has that name
sections: 9 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ModelCategories, GeneralizedCohomology, BousfieldLocalization and KanQuillen for the changed passage and outstanding correction; the general homotopy-cartesian criterion belongs to ModelCategories §3.3.4 and Kan–Quillen properness to GeneralizedCohomology §2.12, both already cited. The open/main object search found these owners; no ownership changes arise. Other overlap conclusions stand as in the review of `5a4b330`.

Source independence: changed passages only: 1 mathematical passage compared with 1 source, HTT, at the three locators above; no copied expression or reuse. No layer changed, so arrangement was not compared again. Previous count and result retained: HW19 and MV99 each supplied 49 of about 125 locators; arrangement independent.

Research link: Layers 0–2 and 5 are the model-categorical foundations that Haesemeyer–Weibel (2019, Chapters 12–13) set up for the proof of the norm residue theorem; Layers 3–4 are Morel–Voevodsky's (1999) purity and classifying-space theorems, which Voevodsky (2003) uses to construct reduced power operations. Rests on the README Summary and on the sources read.

Scope: mainstream mathematics — headline targets in Morel–Voevodsky, Publ. Math. IHÉS 90 (1999); Haesemeyer–Weibel, Princeton University Press (2019); Voevodsky, Publ. Math. IHÉS 98 (2003) and J. K-Theory 5 (2010); venues verified by Crossref DOI records and the Numdam and arXiv texts at the previous head; no source author matches kim-em.

## Filed text

Filed text: none found.

## Not verifiable

- No new limitation in the changed passage; the earlier source limitations below concern untouched text and were not reopened.
- Blander, *Local projective model structures on simplicial presheaves*, §1.2 target 6: paywalled, not read in the previous review.
- Quillen, *Homotopical Algebra*, Chapter II §4, §0.3 target 7: not read in the previous review.
- Printed Haesemeyer–Weibel numbering: earlier reviews read the authors' 27 June 2018 version, whose numbering the README specifies.

Automatic checks set aside as false positives: the section check — all nine unresolved-citation messages concern KanQuillen §1.4.3 or BousfieldLocalization §§1.1.1, 1.1.2, 1.1.3, 2.1.1, 2.1.3, 2.2.1 and 2.2.3. Both Parts and all eight sections exist on main and supply the stated inputs; the check resolves against the older merge base, which lacks them.

## Source issues

- none

## For the human reviewers

- none
