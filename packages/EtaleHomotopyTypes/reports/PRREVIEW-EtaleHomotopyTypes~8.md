# Review of EtaleHomotopyTypes (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 74 changed lines since `88b1f7a`. The change closes 8 of the roadmap's 30 declared supplier gaps. It cites three Tau Ceti declarations at the pin and four new supplier sections: AdicSpacesPartII §§R0.19.11–R0.19.12, EnhancedDerivedSheaves §E5:presentability.5 and LocalPurity §2.3. Each replaces a gap token where that token stood, and each states what the citing section uses. No finding was raised. There are three small corrections and no format notes, none of them blocking: the 22 gaps inherited from `main`; one adapter sentence in the new EnhancedDerivedSheaves contract that does not say which pro-category it works in; and, in untouched text, a step of §2.2 that no citation supplies. Nothing is left for a human to decide.

## C01 — 22 supplier gaps inherited from `main` remain declared

The README still declares these gaps, all of them present on `main`:

- `pro-level-representations`
- `kan-quillen-properness`
- `simplicial-postnikov`, `simplicial-moore-postnikov`, `simplicial-local-whitehead`, `simplicial-covering-classification`
- `local-coefficient-representability`
- `surjective-nerve-fibration`
- `reedy-homotopy-limits`, `nonabelian-lim1`, `bk-homotopy-limit-spectral-sequence`, `bk-tower-convergence`, `multisimplicial-diagonal`
- `topological-hypercover-realization`
- `connected-etale-components`, `elementary-fibration-carrier`
- `nonabelian-proper-base-change`, `proper-surjective-torsor-descent`, `nonabelian-local-acyclicity`, `constructible-set-subsheaves`, `constructible-set-continuity`
- `relative-homotopical-purity`

The repair for each is the same as for a new gap: state it in its supplier as a new section at the end of the layer whose subject it is, and cite that section; or state it here if it is special to this roadmap.

For `pro-level-representations` part of the work already exists at the pin:

- `TauCeti.Pro.exists_nonempty_arrow_mk_iso_lim_map` gives a level representation of a single morphism.
- `TauCeti.Pro.exists_cofinite_directed_nonempty_iso_comp_lim` does the same for a finite composable chain, on a cofinite directed index. Both are in `TauCeti/CategoryTheory/Pro/LevelRepresentation.lean`.

§1.4 (line 163) needs no more than this. A pro-covering is by definition isomorphic to a level map, so its cofinite presentation follows from `TauCeti.IsCofiltered.exists_cofinite_directed` and `TauCeti.Pro.isIso_reindexNatTrans`. The token in §1.4 could therefore become a citation. §0.2 uses lifting squares, which are not chains, so the gap is genuinely needed there.

## C02 — The adapter sentence in the EnhancedDerivedSheaves contract applies `TauCeti.Pro.isIso_reindex` without saying it lives in the ordinary pro-category

The sentence at the end of the supplier entry for §E5:presentability.5 (line 1040) says that a diagram over a small cofiltered category "is first restricted to the opposite of a cofinite directed poset", and it justifies this with `TauCeti.Pro.isIso_reindex`. The sentence follows the coherent mapping formula, so a reader will take it to apply to a diagram valued in the ∞-category C.

`TauCeti.Pro.isIso_reindex` is a statement about `TauCeti.Pro C` for an ordinary category `C : Type u` with `[Category.{v} C]` (`TauCeti/CategoryTheory/Pro/Reindex.lean`). For a diagram in an ∞-category it only gives an isomorphism in the pro-category of the homotopy category. The Conventions say that this pro-category does not determine the homotopy-coherent pro-object.

The rest of the sentence is right. `SSet.isCardinalFiltered_nerve_iff` covers preorders only, and that is why the detour through a poset is needed.

The smallest repair would be to say that the restriction is made on the strict pro-simplicial set, in `TauCeti.Pro SSet`, before passing to the coherent side. Alternatively, for a diagram that is already coherent, cite the ∞-categorical cofinality of an initial functor between ordinary cofiltered categories, whose comma categories are cofiltered and hence weakly contractible.

## C03 — Untouched text: README §2.2, the proof route (line 260)

The route opens with "Pass to a cofinite directed presentation", and the statement (line 258) asserts that the vanishing "is invariant under pro-isomorphism". Both rely on one fact: the native right-derived limits of a diagram over I agree with those of its restriction along an initial functor from αᵒᵖ. Equivalently, derived limits are invariants of the pro-object.

No cited item states this:

- `TauCeti.Pro.isIso_reindex` and `TauCeti.Pro.isIso_reindexNatTrans` give only an isomorphism of pro-objects.
- The gap they replace asked for no more.
- The nonabelian lim¹ defined through `gap:nonabelian-lim1` raises the same question for homotopy limits.

The finite predecessor products G_i* need the cofinite index, so the route cannot skip this step. Since the change rewrote this Needs line without changing what it supplies, this is a remark for a separate pull request: add the invariance of derived limits under initial restriction as a step of §2.2, or cite a provider.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract on `TauCeti.Pro.isIso_reindex`, `TauCeti.Pro.isIso_reindexNatTrans` (line 977) | G = 𝟭 I; G : {∗} → ℕᵒᵖ at 0 with F_n = ℤ/2ⁿ; carrier `ULiftHom.{w} C` | `reindex_id` gives 𝟙; G not initial (no 0 → 1 in ℕᵒᵖ), source (ℤ/2ⁿ) ≇ trivial ℤ/1; probe: `IsIso (reindex G F)` elaborates for I : Type (max v w) | holds; initial hypothesis needed | none |
| Contract on `TauCeti.IsCofiltered.exists_cofinite_directed` (line 978) | I = ℕᵒᵖ; α = ∅ | α = finsets of ℕ with a greatest element, finitely many below each; probe gives `Pro.mk F ≅ Pro.mk (G ⋙ F)`; nonempty needed (∅ unbounded) | holds | none |
| Contract on AdicSpacesPartII §R0.19.12 (line 984) | `SSet.{u}`, w = u+1; constants on 2- and 3-vertex discrete sets | Hom = 3² = 9 in both universes, E bijective; (i)–(iv) cover fully faithful enlargement used by §§0.1, 3.0a, 3.1, 6.2, 6.3 | states the use | none |
| Contract on AdicSpacesPartII §R0.19.11 (line 988) | tower ℤ/2 with trivial maps into trivial tower; constant C₂ ↪ S₃ | identity germ trivial, so source ≅ 1, image diagram trivial, injective; one-object index, inclusion injective | states §1.2's use (mono ↦ injective level map, cofinite index) | none |
| Contract on EnhancedDerivedSheaves §E5:presentability.5 (line 1040) | C = Δ[0]; C = ∅; I = J = Δ[0]; nerve of α directed versus α = ∅ | Map = point = lim colim of points; Pro(∅) empty; formula = full faithfulness of ι; ω-filtered iff finite subsets bounded, fails for ∅ | holds; adapter carrier unclear | C02 |
| Contract on LocalPurity §2.3 (line 1082) against SGA2 XIV Cor. 1.19 | node xy=0 over k, Y = origin; node over a DVR, Y = section | SGA2 line 6545: flat, separable fibres, Y_s rare, a) or b) ⇒ étale depth ≥ 2; node: 2 sections over X, 4 over U | matches; Check true | none |
| §3.8a relative Abhyankar step with LocalPurity §2.3 | root cover X′₁ → S′ local noetherian; S′ = Spec k[ε]/(ε²) | X′₁ smooth over S′ ⇒ flat, geometrically reduced fibres; Y′₁ fibrewise divisor (rare); smooth fibres unibranch ⇒ clause (b); local ring depth 1 there | covered | none |
| §2.2 reduction to cofinite index (Needs rewritten) | constant ℤ/2 over ℕᵒᵖ; restriction along initial G | lim¹ = 0 both sides; pro-iso given, equality of native R^s lim not stated anywhere cited | step unsupplied, inherited | C03 |
| §3.6 higher groups, pro-Hurewicz after cofinite reindexing | ℙ¹ over ℂ Check | H₂ = (ℤ/n(1))ₙ, H³(ℙ¹,ℤ) = ℚ/ℤ(−1); citation swap only | unchanged step | none |
| §6.1 route, localization "supplied by" EnhancedDerivedSheaves | E0.3 heading | E0.3 "… cores and localizations" (line 99) | true | none |
| Sample §0.1 (Needs changed) | shift tower on N(ℕ) | n_i = n₀ − i fails for i > n₀; no compatible vertex | Check true | none |
| Sample §1.2 (Needs changed) | Sing S¹, U = 2ℤ; U = 0 | degree-2 cover; universal cover, infinite fibre | Checks true | none |
| Sample §1.6 (Needs changed) | G = (ℤ/pʳ); G = 1 | π₁ = the inverse system ≠ ℤ_p; B1 contractible | Checks true | none |
| Headline `geometric_product_formula` (§3.8a) | Gₘ × Gₘ over ℂ; X = Spec K | ℤ̂(1)²; π₁(Spec K) = 1, product = π₁(Y) | unchanged | none |
| Headline `finiteEtale_product_formula` (§3.9a) | Y₁ = Y₂ = Spec ℝ | C₂ ×_{C₂} C₂ = diagonal, 2 elements | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§0.1, 0.2, 1.2, 1.4, 1.6, 2.1, 2.2, 3.0a, 3.1, 3.2, 3.6, 6.2, 6.3 | AdicSpacesPartII §R0.19.9 | yes, README 7498 | yes: Pro carrier, Hom formula | unchanged |
| §§0.1, 3.0a, 3.1, 6.2, 6.3 | AdicSpacesPartII §R0.19.12 | yes, README 7904 | yes: fully faithful enlargement, constants, presentations, projections | new |
| §1.2 | AdicSpacesPartII §R0.19.11 | yes, README 7839 | yes: mono ≅ level injective map, cofinite index, larger universe | new |
| §§0.1, 0.2, 2.1, 2.2, 3.6, 6.1, 6.5 | AlgebraicTopology Stages 6 and 8 | yes, README 107, 112 | unchanged | inherited gaps |
| §§0.2, 6.2 | GeneralizedCohomology §G2.1 | yes, README 420 | unchanged | inherited gap |
| §§0.2, 6.2, 6.9 | BordismFormalGroups §F6.5 | yes, README 3213 | unchanged | — |
| §1.6 | StableHomotopyKTheory §§1.19–1.23, 1.28–1.34 | yes, README 247, 360 | unchanged | inherited gap |
| §§2.2, 3.0a, 6.1, 6.5 | ProfiniteProPGroups Layers 0, 3, 4 | yes, Completed README 189, 437, 706 | unchanged | — |
| §§3.1, 3.6, 3.8a | EtaleCohomologyFoundations §§F.0.2, F.0.4, F.2.3, F.3 | yes, README 264, 419, 891, 990 | unchanged | inherited gaps |
| §§3.1, 3.6, 3.8a | SchemeAndStackFoundations §§0.9–0.12 | yes, README 767, 1174, 1292 | unchanged | inherited gap |
| §3.2 | EnhancedDerivedSheaves §E2.6 | yes, README 2344 | unchanged | — |
| §§6.1, 6.2, 6.3, 6.5, 6.9 | EnhancedDerivedSheaves §§E0.2–E0.5, E0.8 | yes, README 99–245 | yes; E0.3 localization, E0.8 nerve lemma | unchanged |
| §§6.1, 6.2, 6.3, 6.5, 6.9 | EnhancedDerivedSheaves §E5:presentability.5 | yes, README 1779 | yes: universal property, mapping formula, universe comparison | new; C02 |
| §3.8a | ResolutionOfSingularitiesCharacteristicZero §§5.1–5.5, 6.1–6.2 | yes, README 814, 866 | unchanged | — |
| §3.8a | CrystallineCohomology CR.5:log-algebra.4 | yes, README 8060 | unchanged | — |
| §3.8a | LocalPurity §2.2 | yes, README 560 | unchanged | inherited gap |
| §3.8a | LocalPurity §2.3 | yes, README 619 | yes: clause (b), smooth fibres | new |
| §6.9 | ComplexComparisonPartII §C-1.1 | yes, README 189 | unchanged | — |

- Earlier findings: the previous review, of an earlier head, was an acceptance with no open finding; there was nothing to repair.
- Source locators checked against the text: 8. I01 §4 from p. 6 (I01 line 281), Def. 5.1 p. 8 (line 340), Cor. 7.5 p. 13 (line 578); SS Prop. A.2 p. 854 (line 1475), Lemma A.4 p. 854 (line 1493), Lemma A.14 pp. 862–863 (lines 1833–1857), p. 822 (line 228), p. 826 (line 373); SGA2 XIV Cor. 1.19 p. 176 (line 6545). The sample targets in untouched text (§§0.3, 1.7, 1.8, 2.5, 2.6, 3.0b, 4.0b, 4.6, 4.7, 6.7, 6.8) were not re-read.
- Library declarations opened at the pin f98bd9c: `TauCeti.Pro.reindex`, `isIso_reindex`, `isIso_reindexNatTrans` (Pro/Reindex.lean); `TauCeti.Pro` (Pro/Basic.lean); `IsCofiltered.exists_cofinite_directed` (Filtered/CofiniteDirected.lean); `levelArrowIso`, `exists_nonempty_arrow_mk_iso_lim_map`, `exists_cofinite_directed_nonempty_iso_comp_lim` (Pro/LevelRepresentation.lean); `SSet.isCardinalFiltered_nerve_iff` (SimplicialSet/CardinalFiltered.lean). A Lean probe combining them elaborated with no error.
- Cross-roadmap citations resolved: 18 rows above, all present at this head. The new suppliers are on `main`, and their ids are free on `main` (8671a3a).
- Dependency check: `depcheck: 30 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration: `lake env lean TauCetiRoadmap/EtaleHomotopyTypes/Suggested.lean` gives two `declaration uses sorry` warnings (lines 121, 141) and nothing else. `Suggested.lean` is not in the diff, and its three elaborated signatures are unchanged.
- Record: no heading, layer or item removed or retitled; 30 gap tokens at the merge base, 22 at this head.
- Downstream use: the geometric product formula (§3.8a), its changed clause only. The relative étale depth on the root cover is supplied by LocalPurity §2.3, clause (b). Relative homotopical purity remains an inherited gap on LocalPurity §2.2. The other clauses are unchanged.
- Overlap check: read KanQuillen (open), StableHomotopyKTheory, EllAdicHomotopyTypesAndWeights and GeneralizedCohomology. None of them owns pro-object reindexing, universe enlargement of Pro or the coherent pro-completion. EllAdicHomotopyTypesAndWeights consumes §0.1's reindexing and change-of-universe interfaces, which are unchanged in substance. Nothing is shared.

Source independence: changed passages only: 7 passages (the contract entries at lines 977, 978, 984, 988, 1040 and 1082, and the changed route sentence of §3.6) compared with 2 sources (SGA2 XIV 1.19, SS Appendix A) and with the Tau Ceti docstrings; none shared beyond forced statements; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 3–4 restate, on Isaksen's rigid pro-space, the SGA 1 XIII product formula and the arithmetic relative-mapping theorems of Schmidt–Stix (Annals 2016). Layer 6 gives the p-profinite comparison and Galois action that Feng–Galatius–Venkatesh (2022, Appendix A) use for symplectic K-theory. This rests on the README's summary and on sources SS and FGV.

## Not verifiable

- AM, BK, FGV, SGA4, SGA5, Giraud and Fr are cited by locator only. No changed passage relies on their text.
- Ownership against open pull requests was checked through the service's index of 2026-12-10T16:04:30Z.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap's own folder, which keeps other roadmaps from being edited without a review, flagged this pull request's own edits to 11 other roadmap folders when run from this review against the current `main`. The pull request revises those folders, and each has a review of its own. The flagged edits include the placement of AdicSpacesPartII §R0.19.11 at the end of the R0.19 run.

## Source issues

- none

## For the human reviewers

- none
