# Review of KanQuillen (pull request #4663 at a271281)
Folder: `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 14 lines changed since `695da53`. The change repoints the gluing lemma from Part ModelCategories §3.2.5 to §3.3.5, and that is the right section: each of the four proof routes pushes out along one monomorphism only, which §3.2.5 at this head no longer covers. There are no findings and three small corrections, none blocking: since `695da53` the pinned Tau Ceti moved to `f98bd9c`, which contains every declaration the README, `Suggested.lean` and the description call "not yet at the pin", so the restated class and those sentences are out of date. The points for the human reviewers are below.

## C01 — `Suggested.lean` restates a class that the pinned Tau Ceti now declares, and its docstring says the class is not at the pin

The nine statements are about `TauCetiRoadmap.ModelCategoryTheory.KanQuillen.IsWeakHomotopyEquivalence` (line 61), a copy, so an implementer who proves them does not obtain statements about the library's class, and the library's lemmas about it do not apply to them without a bridge. The module docstring (lines 18–22) says the class is "on Tau Ceti `main` … and not yet at the pin". At the pin of this head (`f98bd9c`), `SSet.IsWeakHomotopyEquivalence` is in `TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`, with the same single field, `Function.Bijective (mapπ₀ ((pre f).app Z))` for every Kan complex `Z` of the same universe.

The smallest change: import `TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence`, delete the class at lines 57–63, and drop the docstring's paragraph about the restatement. I tried this on a copy: with `open SSet` already in the file, the nine statements elaborate unchanged against the library's class (nine `sorry` warnings, nothing else). Two reasons in the list of headlines not stated are out of date in the same way: `SSet.modelCategoryQuillen.llp_rlp_I` is at the pin (`TauCeti/AlgebraicTopology/SimplicialSet/Factorization.lean`), and so is the last-vertex map `TauCeti.SSet.lastVertex` (`TauCeti/AlgebraicTopology/SimplicialSet/Subdivision.lean`); what `SSet.exInfty` still lacks at the pins is the comparison `X ⟶ Ex X` and the sequential colimit, which neither library has.

## C02 — The README lists as "Not yet at the pin" declarations that are at the pin

A reader of the supplier contracts is told that 22 Tau Ceti declarations cannot be used yet. Under "From Tau Ceti", the list headed "Not yet at the pin, on Tau Ceti `main`" (line 794), the Conventions bullet on weak homotopy equivalences ("on Tau Ceti `main` and not yet at the pin", line 76) and the Scope paragraph ("Tau Ceti `main`, not yet at the pin: the two weak factorization systems …", line 752) describe the pin `2fd255d`. At `f98bd9c` I found each of the nine files and each declaration named: `Factorization.lean` (5), `WeakHomotopyEquivalence.lean` (5), `AnodyneExtensions/WeakHomotopyEquivalence.lean` and `AnodyneExtensions/Cylinder.lean` (3), `WeakHomotopyEquivalence/TrivialFibration.lean` (2), `WeakHomotopyEquivalence/Realization.lean` (1), `KanComplex/HomotopySequence.lean` (4), `Fiber.lean` (1), `Subdivision.lean` (1). Move the list under "At the pin" and drop the three "not yet at the pin" clauses.

## C03 — The description names a pin that is no longer the pin

"Tau Ceti declarations not yet at the pinned revision `2fd255d`: …" and "`Suggested.lean` therefore restates `SSet.IsWeakHomotopyEquivalence`": the manifest at this head pins Tau Ceti at `f98bd9c`, which has those declarations. Once C01 and C02 are applied the paragraph can read: "The Tau Ceti declarations the supplier contracts cite are at the pinned revision `f98bd9c`; `Suggested.lean` imports the modules it uses."

## Questions for the author

- Are the cocycle classification of §5.3.3 and the mapping complex of §5.3.7 in May §23, or in §24 (the section on `K(π, n)` and cohomology)? I could not read May: no legal copy was found. (Carried from the earlier reviews; the change does not bear on it.)

## Previous findings

The previous review, of `695da53`, had no finding, no small correction and no format note to carry.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.4.2, *Needs:* now §3.2.6, §3.3.5 | cell attachment for `X = Δ[1]/∂Δ[1]`; `X = ∅`; `T = ℕ` | span `A_!Δ[1] ⟵ A_!∂Δ[1] ⟶ A_!Δ[0]`: left leg a cofibration, right leg image of a non-monomorphism; objects cofibrant as `A_!∅` is initial; `∅`: identity of the initial object | §3.2.5 at head needs both legs cofibrations, so does not apply; §3.3.5 (one side) does; §3.2.6 with `T = ℕ` nonempty covers the sequence |
| §3.4.1, *Needs:* now §3.2.6, §3.3.5 | same attachment, pulled back along `T ⟶ S` | pullback preserves the monomorphism `∂Δ[1] ⊆ Δ[1]` only; all simplicial sets cofibrant | §3.3.5 applies, §3.2.5 does not |
| §3.5.1, §3.5.3, *Needs:* now §3.2.6, §3.3.5 | pushout of `J(j, −) · (∂Δ[n] ⟶ Δ[n])` along an arbitrary map | one leg a levelwise monomorphism, the attaching leg arbitrary; nerve of `Δ ↓ −` and the diagonal preserve colimits and monomorphisms | §3.3.5 is the form used |
| Supplier contracts, Part ModelCategories | each section named, at this head | §3.2.2–§3.2.4 homotopy cocartesian squares; §3.2.6 well-ordered colimits; §3.3.5 gluing lemma, legs toward one side; §3.2.5 cited nowhere in the README now | every citation resolves with the subject given |
| `IsWeakHomotopyEquivalence` in `Suggested.lean` (C01) | the copy against the pinned class; the file with the copy deleted and the module imported | both: one field, bijectivity of `mapπ₀ ((pre f).app Z)` for Kan `Z` in universe `u`; probe: nine `sorry` warnings only | same body; the restatement is no longer needed |

The rows for the statements the change does not touch stand as in the previous review, of `695da53`.

- Source locators: the changed lines carry none; the seeded sample meets the change only in the *Needs:* lines of §3.5, which cite no source.
- Library declarations opened at the pin `f98bd9c`: the 22 Tau Ceti declarations of the "Not yet at the pin" list, in their nine files; Mathlib `SSet.ex` and `SSet.sdExAdjunction` in `Mathlib/AlgebraicTopology/SimplicialSet/Subdivision.lean`. No comparison `X ⟶ Ex X` and no `Ex^∞` at either pin. No statement of `Suggested.lean` is proved at the pin; one direction of `isWeakHomotopyEquivalence_iff_weakEquivalence` is `SSet.modelCategoryQuillen.weakEquivalence_of_isWeakHomotopyEquivalence`, which the supplier contracts already name.
- Cross-roadmap citations resolved at this head: Part ModelCategories §2.1.1, §2.3.2, §3.1.4, §3.2.2–§3.2.4, §3.2.6, §3.3.1, §3.3.2, §3.3.4, §3.3.5, §4.1.1, §6.1.3, §6.2.2; Part ModelCategories changed since `695da53` (§3.2.5 narrowed to cofibrant spans, §3.3.5 new) and renumbers nothing else this README cites.
- Dependency check output: `CYCLE through open pull requests: KanQuillen (#4663) cites CylinderModelStructures; CylinderModelStructures (#4662) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `CYCLE through open pull requests: KanQuillen (#4663) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `CYCLE through open pull requests: KanQuillen (#4663) cites ReedyCategories; ReedyCategories (#4661) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `depcheck: 34 roadmaps, 155 edges, 3 problem(s)`. No UPWARD line.
- Elaboration of `Suggested.lean` at this head, on the new toolchain and pins: nine `sorry` warnings (lines 74, 83, 89, 95, 102, 109, 116, 125, 135), nothing else. `#check` of `isWeakHomotopyEquivalence_of_isPushout` in the probe: `IsPushout f i j g → ∀ [Mono i] [IsWeakHomotopyEquivalence f], IsWeakHomotopyEquivalence g`, as in the README.
- Against its base the pull request changes this folder, the EnrichedCategories folder (reviewed apart) and 11 lines of the family index; the family index did not change since `695da53`.
- Pull request text read against this head: the paragraph on the pin is out of date (C03); nothing else contradicted, and the change adds or drops no supplier roadmap, section of this README or declaration.

Overlap check: scopes as read for the previous review, not reread, since the change touches no owned object: CylinderModelStructures, MonoidalModelCategories, EnrichedHomotopyTheory (open, this series), SimplicialCategories (open, #2269), StableHomotopyKTheory and GeneralizedCohomology (main); shared: the Kan–Quillen model structure, owned on main by GeneralizedCohomology §G2.1 and compared in §6.1.1; Quillen's Theorem A, whose form for classifying spaces is owned on main by StableHomotopyKTheory §2.31 and whose simplicial form is §3.5.2 here; the folder itself, also added by #2269, which the description says this series supersedes.

Source independence: changed passages only; 6 passages compared (five *Needs:* lines and the supplier-contract paragraph for Part ModelCategories), all lists of section numbers with no source wording, none shared; largest share Kerodon, about 50 of about 98 locators; no layer was added, removed or reordered, so the arrangement stands as compared before: independent. May, Goerss–Jardine, Hirschhorn, Bousfield–Kan and Quillen could not be read.

Research link: Layers 1–2 are Quillen's model structure on simplicial sets (1967) by the route of Cisinski (2019, §3.1) through Kan's `Ex^∞`; §3.5.2 is Theorem A of Quillen (1973); §4.4 is the case of spaces of Lurie, *Higher Topos Theory* (2009), Lemmas 6.5.3.10–6.5.3.11. Rests on the README's References and the texts read.

## Not verifiable

- Bousfield–Kan, XII.5.2 and Hirschhorn, §18.9, for §3.5.3: no legal copy; the statement was checked by its own proof route.
- May, §8 and §23; Goerss–Jardine, §VI.2; Quillen, Theorem A: as in the earlier reviews, cited by locator.

Automatic checks set aside as false positives: the three reported cycles through open pull requests, which arise only because the older pull request that this series is to supersede carries its own copies of the KanQuillen and ModelCategories folders (the stack itself is linear); one Tau Ceti name of the supplier contracts (the lemma that homotopy equivalences are weak homotopy equivalences, a library declaration at the pin) read as a name this roadmap's Lean file should declare.

## Source issues

- none

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.1 (G2.1) on main and §1.2.1 here each construct the Kan–Quillen model structure, by different routes; §6.1.1 proves them equal. Which roadmap keeps the construction is undecided.
- **Scope.** Pull request #2269 also adds `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`; the description says this series "will eventually supersede #2269". One of the two must be closed or rebased.
- **Not tested.** The Tau Ceti pin moved from `2fd255d` to `f98bd9c` since the previous review and now has the 22 declarations formerly missing; `Suggested.lean` line 61 still restates `IsWeakHomotopyEquivalence` (C01). This acceptance leaves that copy in place.
- **Licence.** Kerodon was read from a cached copy of kerodon.net, a host in no licence class of the sources service; Cisinski's book from the author's page, whose cover sheet forbids redistribution.
- **Not tested.** May, Goerss–Jardine, Hirschhorn, Bousfield–Kan and Quillen (1973) were not read; six targets of Layer 5 and §3.5.1–§3.5.3 rest on them by locator.
