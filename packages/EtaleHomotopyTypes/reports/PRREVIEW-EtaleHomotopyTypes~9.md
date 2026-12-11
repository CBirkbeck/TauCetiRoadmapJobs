# Review of EtaleHomotopyTypes (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 74 changed lines since `88b1f7a`. The change turns 8 of the roadmap's 30 declared supplier gaps into citations: three Tau Ceti declarations at the pin and four new supplier sections (AdicSpacesPartII §§R0.19.11–R0.19.12, EnhancedDerivedSheaves §E5:presentability.5, LocalPurity §2.3). Each was opened at this head and states what the citing section uses, and no finding was raised. There are three small corrections and one format note, none blocking: the 22 gaps inherited from `main`, an adapter sentence in the new EnhancedDerivedSheaves contract that does not say which pro-category it works in, and two remarks on untouched text. Nothing is left for a human to decide.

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

For `pro-level-representations` part of the work exists at the pin, in `TauCeti/CategoryTheory/Pro/LevelRepresentation.lean`: `TauCeti.Pro.exists_nonempty_arrow_mk_iso_lim_map` represents a single morphism levelwise, and `TauCeti.Pro.exists_cofinite_directed_nonempty_iso_comp_lim` a finite composable chain over a cofinite directed index. §1.4 (line 163) uses no more than a level presentation of one morphism over a cofinite index, so its token could become a citation of these. §0.2 uses squares, which are not chains, so the gap is still needed there.

## C02 — The adapter sentence in the EnhancedDerivedSheaves contract applies `TauCeti.Pro.isIso_reindex` without saying it works in the ordinary pro-category

The last sentence of the entry for §E5:presentability.5 (line 1040) says that a diagram over a small cofiltered category "is first restricted to the opposite of a cofinite directed poset", and justifies this with `TauCeti.Pro.isIso_reindex`. It follows the coherent mapping formula, so a reader takes it to apply to a diagram valued in the ∞-category C.

`TauCeti.Pro.isIso_reindex` is stated for `TauCeti.Pro C` with `C : Type u` and `[Category.{v} C]` an ordinary category (`TauCeti/CategoryTheory/Pro/Reindex.lean`). For a diagram in an ∞-category it gives only an isomorphism in the pro-category of the homotopy category, which the Conventions say does not determine the coherent pro-object. The rest of the sentence is right: `SSet.isCardinalFiltered_nerve_iff` is a statement about preorders, which is why the detour through a poset is needed.

The smallest repair is to say that the restriction is made on the strict pro-simplicial set, in `TauCeti.Pro SSet`, before passing to the coherent side. Alternatively, for a diagram that is already coherent, cite the ∞-categorical cofinality of an initial functor between ordinary cofiltered categories.

## C03 — Untouched text: README §2.2, the proof route (line 260), uses invariance of derived limits under initial restriction, which no cited item states

The route opens with "Pass to a cofinite directed presentation", and the statement (line 258) says the vanishing "is invariant under pro-isomorphism". Both need that the native right-derived limits of a diagram over I agree with those of its restriction along an initial functor from αᵒᵖ. `TauCeti.Pro.isIso_reindex` and `TauCeti.Pro.isIso_reindexNatTrans` give an isomorphism of pro-objects only, and the gaps they replace asked for no more; the nonabelian lim¹ defined through `gap:nonabelian-lim1` raises the same question for homotopy limits. The finite predecessor products G_i* need the cofinite index, so the route cannot skip the step.

The change rewrote this Needs line without changing what it supplies, so this is a remark for a separate pull request: add the invariance of derived limits under restriction along an initial functor between cofiltered categories as a step of §2.2, or cite a provider.

## N01 — Untouched text: README, source locators written as lines of a text extraction, and line numbers after library file names

Throughout the layers the README gives locators such as "SS line 1493" after the source's own number (251 of them, the same count as on `main`; for example §1.3, line 151, and the §3.8a paragraph at line 500), and the entries under "From Tau Ceti" (lines 971–976) give line numbers of library files. A reader holding the published text cannot resolve the first kind, and the second drifts with the next library commit. The source's own theorem number and printed page, and the declaration's name and file, already stand beside each; in a separate pull request the line references could simply be dropped.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract on `TauCeti.Pro.isIso_reindex`, `isIso_reindexNatTrans` (line 977) | G = 𝟭; G : {∗} → ℕᵒᵖ at 0, F_n = ℤ/2ⁿ | `reindex_id` = 𝟙; non-initial G: Hom(mk F, ℤ/2) = colim Hom(ℤ/2ⁿ,ℤ/2) has 2 elements, Hom(ℤ/1,ℤ/2) has 1 | holds; `[G.Initial]` needed and present | none |
| Contract on `TauCeti.IsCofiltered.exists_cofinite_directed` (line 978) | I = ℕᵒᵖ; α empty | α = ℕ: n has n+1 elements below; statement gives `Nonempty α`, `LocallyFiniteOrderBot α`, `G.Initial` | matches the contract's wording | none |
| Contract on AdicSpacesPartII §R0.19.12 (line 984) | constants on discrete sets of 2 and 3 points, C = `SSet.{u}` | Hom = 3² = 9 before and after `ULift`; (i) fully faithful, (ii) constants, (iii) presentations, (iv) projections | states the use | none |
| Contract on AdicSpacesPartII §R0.19.11 (line 988) | constant C₂ ↪ S₃; tower ℤ/2 with zero maps → trivial tower | index 3, injective level map; source pro-trivial, so mono and level map 1 → 1 injective | states §1.2's use, cofinite index included | none |
| Contract on EnhancedDerivedSheaves §E5:presentability.5 (line 1040) | I = J = Δ[0]; C = Δ[0]; C = ∅; α = ∅ | formula = Map_C(x,y), full faithfulness of ι; point; Pro(∅) empty; finite subsets of ∅-poset unbounded, excluded by `Nonempty α` | holds; adapter carrier unclear | C02 |
| Contract on LocalPurity §2.3 (line 1082) against SGA2 XIV Cor. 1.19 | node xy = 0 over k, Y = origin | SGA2 line 6545: flat, separable fibres, Y_s rare, (a) or (b); node: sections of X ⊔ X: 2 over X, 4 over U; neither clause holds | matches | none |
| §3.8a relative Abhyankar step, LocalPurity §2.3 (line 500) | root cover over S′ = Spec k[ε]/(ε²) | smooth ⇒ flat, fibres smooth hence normal, unibranch: clause (b); Y′₁ a divisor in each fibre; depth along Y′₁ = 0 + 1 = 1 < 2 | covered; relative form needed | none |
| Sample §2.2 (Needs changed) | constant ℤ/2 on ℕᵒᵖ; ℤ ←p ℤ ←p … | lim¹ = 0; lim¹ = ℤ_p/ℤ ≠ 0, so finiteness needed; SS Lemma A.7, p. 856 (SS line 1573) uses cofinite directed index | statement holds; one step unsupplied | C03 |
| Sample §3.1 (Needs changed) | A¹ over ℂ → Spec ℂ | ordinary pullback 1 component; rigid pullback one copy per geometric point; IEt Def. 5.1, 5.3, Prop. 5.5 (IEt lines 599, 624, 634) | matches | none |
| Sample §6.1 (route, Needs changed) | BC_p; BC_q; ∏ K(𝔽ₚ,n) | p-group; q-group, not p-finite; π_n = 𝔽ₚ for all n, no bound; BHH Def. 7.3.1, p. 68 (BHH line 2427) | matches | none |
| Sample §6.2 (Needs changed) | BC_q, q ≠ p; bound N on test set | H*(BC_q;𝔽ₚ) = 𝔽ₚ in degree 0 only; K(C_p,N+1) undetected; BHH Def. 7.3.2, p. 69; IC Thm 2.2, p. 4 (IC line 185) | matches | none |
| Sample §6.3 (route, Needs changed) | K = Kₚ | BHH Thm 7.1.2, p. 63 (BHH line 2226): L_K Pro(S)_∞ ≃ Pro((K^nil)_∞) for a small set of fibrant K | matches | none |
| Sample §6.9 (Needs changed) | conjugation on 𝔾ₘ | i ↦ −i; loop ↦ inverse, −1 on π₁ | Check consistent; FGV not read | none |
| §3.6 higher groups (citation swap) | ℙ¹ over ℂ | π₂ pro-group = H₂ = (ℤ/n(1))ₙ after cofinite reindexing; step unchanged | holds | none |
| Headline `geometric_product_formula` (§3.8a) | 𝔾ₘ × 𝔾ₘ over ℂ; Y = Spec K | ℤ̂(1) × ℤ̂(1); π₁(X) × 1 | unchanged | none |
| Headline `finiteEtale_product_formula` (§3.9a) | Y₁ = Y₂ = Spec ℝ | C₂ ×_{C₂} C₂ of order 2 | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§0.1, 0.2, 1.2, 1.4, 1.6, 2.1, 2.2, 3.0a, 3.1, 3.2, 3.6, 6.2, 6.3 | AdicSpacesPartII §R0.19.9 | yes | yes: Pro carrier, Hom formula | unchanged |
| §§0.1, 3.0a, 3.1, 6.2, 6.3 | AdicSpacesPartII §R0.19.12 | yes, README line 7904 | yes: fully faithful enlargement, constants, presentations, projections | new |
| §1.2 | AdicSpacesPartII §R0.19.11 | yes, README line 7839 | yes: monomorphism ≅ injective level map, cofinite index | new |
| §§0.1, 0.2, 2.1, 2.2, 3.6, 6.1, 6.5 | AlgebraicTopology Stages 6 and 8 | yes | unchanged | inherited gaps |
| §§0.2, 6.2 | GeneralizedCohomology §G2.1 | yes | unchanged | inherited gap |
| §§0.2, 6.2, 6.9 | BordismFormalGroups §F6.5 | yes | unchanged | — |
| §1.6 | StableHomotopyKTheory §§1.19–1.23, 1.28–1.34 | yes | unchanged | inherited gap |
| §§2.2, 3.0a, 6.1, 6.5 | ProfiniteProPGroups Layers 0, 3, 4 | yes | unchanged | — |
| §§3.1, 3.6, 3.8a | EtaleCohomologyFoundations §§F.0.2, F.0.4, F.2.3, F.3 | yes | unchanged | inherited gaps |
| §§3.1, 3.6, 3.8a | SchemeAndStackFoundations §§0.9–0.12 | yes | unchanged | inherited gap |
| §3.2 | EnhancedDerivedSheaves §E2.6 | yes | unchanged | — |
| §§6.1, 6.2, 6.3, 6.5, 6.9 | EnhancedDerivedSheaves §§E0.2–E0.5, E0.8 | yes | yes: localizations (E0.3), nerve lemma (E0.8) | unchanged |
| §§6.1, 6.2, 6.3, 6.5, 6.9 | EnhancedDerivedSheaves §E5:presentability.5 | yes, README line 1779 | yes: universal property, mapping formula, universe comparison | new; C02 |
| §3.8a | ResolutionOfSingularitiesCharacteristicZero §§5.1–5.5, 6.1–6.2 | yes | unchanged | — |
| §3.8a | CrystallineCohomology CR.5:log-algebra.4 | yes | unchanged | — |
| §3.8a | LocalPurity §2.2 | yes, README line 560 | unchanged | inherited gap |
| §3.8a | LocalPurity §2.3 | yes, README line 619 | yes: clause (b), smooth fibres | new |
| §6.9 | ComplexComparisonPartII §C-1.1 | yes | unchanged | — |

- Earlier findings: the previous review, of head bcc3230, was an acceptance with no finding, so there was nothing to repair. The folder is unchanged since that head; its three small corrections stand as C01–C03 here. Since then EnhancedDerivedSheaves §E5:presentability.5 changed only in a proposed name (*SSet.IsCofiltered*) and its supplier entries; the three statements this roadmap cites read as before.
- Source locators checked against the text: 9. SS Lemma A.7, p. 856 (SS line 1573); IEt Definitions 5.1, 5.3 and Proposition 5.5, pp. 13–14 (IEt lines 599, 624, 634); BHH Definition 7.3.1, p. 68, Definition 7.3.2, p. 69, Theorem 7.1.2, p. 63 (BHH lines 2427, 2437, 2226); IC Theorem 2.2, p. 4 (IC line 185); SGA2 XIV Corollary 1.19 (SGA2 line 6545). Of the seeded sample, §§2.2, 3.1, 6.1, 6.2, 6.3 and 6.9 lie in changed text and were read; §§0.3, 1.8, 2.3, 2.8, 2.9, 3.9a, 3.9c, 4.0a and 6.8 are untouched and unaffected and were not re-read.
- Library declarations opened at the pin f98bd9c: `TauCeti.Pro.reindex`, `reindex_id`, `isIso_reindex`, `isIso_reindexNatTrans` (`TauCeti/CategoryTheory/Pro/Reindex.lean`); `TauCeti.IsCofiltered.exists_cofinite_directed` (`TauCeti/CategoryTheory/Filtered/CofiniteDirected.lean`); `exists_nonempty_arrow_mk_iso_lim_map`, `exists_cofinite_directed_nonempty_iso_comp_lim` (`TauCeti/CategoryTheory/Pro/LevelRepresentation.lean`); `SSet.isCardinalFiltered_nerve_iff` (`TauCeti/AlgebraicTopology/SimplicialSet/CardinalFiltered.lean`).
- Cross-roadmap citations resolved: 18 rows above, all present at this head; the name `VanishingCycles.lisseDirectImageTransport` of §3.9d is a proposed name of EtaleCohomologyFoundations §F.3 (its README line 1087), in untouched text.
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/EtaleHomotopyTypes/Suggested.lean` gives two `declaration uses sorry` warnings (lines 121 and 141) and nothing else. `Suggested.lean` is not in the diff; its three elaborated signatures were compared with §§3.0b, 3.8a and 3.9a and are unchanged.
- Record: no heading, layer or item removed or retitled (7 layers at the merge base and at the head); 30 distinct gap tokens at the merge base, 22 at the head. The pull request's description agrees with the head for this folder: two gaps closed on Tau Ceti declarations, six on the new sections, `pro-level-representations` listed as staying declared.
- Downstream use: the geometric product formula (§3.8a), its changed clause only: relative étale depth on the root cover → LocalPurity §2.3, clause (b); relative homotopical purity → inherited gap on LocalPurity §2.2; the other clauses are unchanged.
- Overlap check: read KanQuillen (open), StableHomotopyKTheory, EllAdicHomotopyTypesAndWeights, GeneralizedCohomology; nothing shared. None owns pro-object reindexing, universe enlargement of Pro or the coherent pro-completion; EllAdicHomotopyTypesAndWeights consumes §§0.1 and 0.5, whose statements are unchanged. Two other open pull requests conflict with this one in other folders only, not in this one.

Source independence: changed passages only: 7 passages (the contract entries at lines 977, 978, 984, 988, 1040 and 1082, and the changed sentence of the §3.8a route) compared with 2 sources (SGA2 XIV 1.19, SS Appendix A) and with the Tau Ceti docstrings; none shared beyond what the statements force; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 3–4 state, on Isaksen's rigid pro-space, the SGA 1 XIII product formula and the arithmetic relative-mapping theorems of Schmidt–Stix (2016); Layer 6 gives the p-profinite comparison and Galois action used by Feng–Galatius–Venkatesh (2022, Appendix A) for symplectic K-theory. This rests on the README's summary and its sources SS and FGV.

## Not verifiable

- FGV (§§6.1, 6.2, 6.9), AM (§3.6) and Giraud, SGA4 (§3.8a) are cited by locator only; no changed passage alters what is taken from them.
- Ownership against open pull requests was checked through the index of open heads of 2026-12-10T23:40:08Z.

## Source issues

- none

## For the human reviewers

- none
