# Review of DGAndStableInfinityCategories (pull request #7173 at eb10d7e)
**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 137 lines changed since `c1990d8`: the roadmap now states in its own sections the general results it had cited from three roadmaps that are still open pull requests, and the new statements, their locators and the four new supplier citations are correct. No finding. There is one small correction (the `Sp`-module statement of §3.2 cites a source that proves it in `Pr^L`, not in `Pr^L_ω`) and two format notes, none blocking. The title and description agree with this head. Left to the human reviewers: the two unsourced steps of §4.4, the preprint status of the comparison theorem's source, and the deliberate restatement of results that three open roadmaps also state.

## C01 — In §3.2, item 2, HA Proposition 4.8.2.18 gives the `Sp`-module description in `Pr^L`, and the step down to `Pr^L_ω` is no longer cited or named

A reader who opens the locator (line 447) finds the statement for `Mod_{Sp}(Pr^L) → Pr^L` with essential image the stable presentable ∞-categories (HA p. 722), not for `Pr^L_ω`. Until this head the sentence also cited the statement for every regular `κ` in another roadmap; with that citation dropped, the restriction to compactly generated categories and compact-preserving functors has no support in the text. The statement is true: `Sp` is compactly generated, `Σ^∞ : Spaces → Sp` preserves compact objects and `Sp ⊗ Sp ≃ Sp` is an equivalence in `Pr^L_ω`, so `(Sp, S)` is an idempotent object of the symmetric monoidal subcategory `Pr^L_ω` (item 1), and HA Propositions 4.8.2.4 and 4.8.2.10, which the proof of 4.8.2.18 uses, apply there. One clause saying this ("in `Pr^L`; the idempotent object `(Sp, S)` lies in `Pr^L_ω`, so the same argument applies there") would make the locator match the claim.

## N01 — §4.4 still needs §5.1 for one sentence, which makes Layer 4 depend on Layer 5

Unchanged since the previous review: the `*Needs:*` line of §4.4 lists §5.1 only because item 2 ends with "is presentable, being equivalent to `Hmo_∞` (§§4.3, 5.1)", a fact used only by the first bullet of §5.3, item 2. Moving the sentence there would let Layer 4 be built before Layer 5. No cycle arises as it stands.

## N02 — The general theorems now stated here sit inside sections on other subjects

The triangulated homotopy category of a stable ∞-category (in §2.2), limits and filtered colimits of `Cat^ex_∞` and the idempotent-completeness criterion (in §3.1), and presentability of the underlying ∞-category of a combinatorial model category (in §5.1) are each one sentence of a section whose `*Needs:*` line serves the whole section. Sections of their own would let them be scheduled and, later, replaced by a citation one at a time; this is an offer, not a request.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `c1990d8`) had no finding; its small correction and format note are accounted for.

- C01 (previous) — repaired: "it preserves geometric realizations and filtered colimits … so it is accessible; being a limit-preserving accessible functor between presentable ∞-categories, it has a left adjoint (EnhancedDerivedSheaves §E3.2, the adjoint functor theorem)" (§5.3, item 2). §E3.2 is on the `*Needs:*` line and in the contracts.
- N01 (previous) — not repaired: written again as N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.2 `hC` triangulated for stable `C` (HA 1.1.2.14) | zero category; `D∞(k)`, `k` a field; nerve of a nonzero abelian category | `0` trivially triangulated; `k → 0 → k[1]` gives the triangle with `Σ = [1]`; abelian nerve not stable, so excluded | holds; HA p. 27 read | none |
| §3.1 limits and filtered colimits of `Cat^ex_∞` (HA 1.1.4.4, 1.1.4.6) | empty limit; product of two stable categories | terminal `Δ[0]` has a zero object and is stable; product stable, projections exact | holds; HA p. 35 read, inclusion into `Cat∞` preserves both | none |
| §3.1 idempotent completeness (HA 1.2.4.6) | even-dimensional subcategory of `D∞(k)` | `k ⊕ k` splits outside it on both sides: neither `C` nor `hC` idempotent complete | holds; HA p. 69 read | none |
| §3.1 `Ind_ω` equivalence onto `Pr^L_ω` (HA 5.3.2.9 (1)) | finite sets; finite spaces | `Ind(Fin) = Set`, compact objects finite sets; compact spaces are retracts of finite ones, so idempotent completeness is needed and stated | holds; HA p. 900 read | none |
| §3.2 item 1 (HA 5.3.2.9 (2), 5.3.2.11 (1), (2), (4), 4.8.1.15) | unit `Spaces`; `Spaces ⊗ Spaces` | `Spaces ⊗ C ≃ C`; compact objects of `Spaces` need retracts of `pt ⊠ pt` colimits, as the README says | holds; HA pp. 712, 900–901 read | none |
| §3.2 item 2 (HA 4.8.2.18) | `Sp ⊗ Sp`; `Sp ⊗ Spaces` | `Sp`; `Sp ≠ Spaces`, so `Spaces` is not an `Sp`-module; `Σ^∞` preserves compacts, so `(Sp, S)` is idempotent in `Pr^L_ω` | holds; source states it in `Pr^L` | C01 |
| §5.1 presentability (HA 1.3.4.22) | Kan–Quillen structure on simplicial sets; topological spaces | `Spaces` presentable; Quillen structure on spaces not combinatorial though its ∞-category is presentable: one implication only, as stated | holds; HA p. 118 read | none |
| §5.3 item 2, `G` has a left adjoint | `Mod_{Hk}(Sp) → Sp` | preserves limits and all colimits, adjoint `Hk ∧ −`; EnhancedDerivedSheaves §E3.2 asks accessible and limit-preserving, both named | holds | none |
| §7.2 (now cites §3.1) | `K^b(proj R)` | idempotent complete on both sides | holds | none |

The rows for the untouched statements stand as in the previous review, of `c1990d8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GeneralizedCohomology §2.11 | yes | yes | Joyal model structure; unchanged citation |
| 2.2 | EnhancedDerivedSheaves §E0.4 | yes | yes | stability, cofibres, pullback and pushout squares |
| 3.1 | GeneralizedCohomology §2.11 | yes | yes | `Ind` of a stable category; unchanged citation |
| 3.1, 3.2 | EnhancedDerivedSheaves §§E0.4, E1.3, E5:abstract.2, E5:abstract.4, E5:presentability.1–2 | yes | yes | compact objects, `PrL`, the tensor product of presentable ∞-categories with unit `Spaces` and stable unit `Sp`, spectra |
| 5.1 | ModelCategories §4.1.1 | yes | yes | combinatorial: cofibrantly generated and locally presentable |
| 5.1 | EnhancedDerivedSheaves §E0.8 | yes | yes | accessible functors, presentable quasicategories |
| 5.1 | GeneralizedCohomology §2.11; DGAInfinity §§5.1, 5.5, 6.5 | yes | yes | unchanged citations |
| 5.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | left adjoint exactly when accessible and limit-preserving, between presentable quasicategories |
| 5.3 | EnhancedDerivedSheaves §§E5:abstract.2, E5:abstract.5 | yes | yes | unchanged citations |
| 6.1 | DGAInfinity §§7.1–7.2; GeneralizedCohomology §2.11 | yes | yes | unchanged citations |
| 7.3 | GeneralAlgebraicKTheoryPartII §3.1 | yes | yes | unchanged citation |

The rows marked unchanged were read in the review of `c1990d8`; this round the section check resolved their ids on main, and §§E0.4, E0.8, E3.2, E5:presentability.1–2 and ModelCategories §4.1.1 were read again.

Overlap check: read LocalizationOfDGCategories, DerivedInfinityCategories, EnrichedHomotopyTheory, RealizationAndSimpleMindedCollections, MonoidalModelCategories (open) and EnhancedDerivedSheaves, DGAInfinity, ModelCategories (main), as in the previous review, and searched main for the nine results now stated here. Projective structure, Tabuada's structure, Toën's `Hqe`: shared with LocalizationOfDGCategories, owner this roadmap (D01). The results of HA 1.1.2.14, 1.1.4.4, 1.1.4.6, 1.2.4.6, 1.3.4.22, 5.3.2.9, 5.3.2.11 and 4.8.2.18: no roadmap on main states them (EnhancedDerivedSheaves §E0.6 uses the first for complexes only); StableInfinityCategories, DerivedInfinityCategories and PresentableNCategories, all still open pull requests, state them, and the README states them itself and says under Scope and ownership where they belong, as the rule for a supplier that is still a pull request directs. Nothing else shared.

Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`.

Section check: `sections: 0 finding(s)`; the thirteen unresolved lines of the previous head are gone with the citations.

- Source locators checked against the text this round: HA 9 (Theorems 1.1.2.14 and 1.1.4.4, Propositions 1.1.4.6, 1.3.4.22, 4.8.1.15 and 4.8.2.18, Lemmas 1.2.4.6, 5.3.2.9 and 5.3.2.11; statement and printed page each).
- Cross-roadmap citations of the changed sections: the 11 rows above; the README no longer names any roadmap that is not on main as a supplier.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else; the file did not change since `c1990d8`.
- The title and description were read against this head: the list of suppliers, "Every roadmap it consumes is on main", the list of results stated here that three open roadmaps also state (§§2.1, 2.2, 3.1, 3.2, 5.1), the declarations of `Suggested.lean` and the two unsourced steps of §4.4 all agree with the files. No change outside the folder.

Source independence: changed passages only: 7 passages compared with 1 source (HA, the statements at the nine locators above), none shared beyond forced wording (longest: about eight words of the statement of Proposition 1.3.4.22); largest share and the comparison of contents as in the previous review (Cohn; independent), no layer added, removed or reordered.

Research link: Layer 5 is Cohn's comparison (arXiv, 2013) of Tabuada's Morita homotopy theory of dg categories (2005) with `Perf(k)`-linear idempotent-complete stable ∞-categories, the setting of Blumberg–Gepner–Tabuada (2013, 2014) and of Toën's derived Morita theory (2007). Rests on the README's sources and on Cohn §5, read.

Scope: mainstream mathematics — Faonte (Theory Appl. Categ. 32, 2017) and Blumberg–Gepner–Tabuada (Geom. Topol. 17, 2013), journal references read on arXiv's listings; Toën (Inventiones, per its arXiv comment); Keller (ICM 2006 proceedings). Cohn's comparison is an arXiv-only preprint, counted together with these refereed sources for its notions.

## Not verifiable

- The items of the previous review stand (Hovey, Bondal–Kapranov, the printed numbering of Schwede–Shipley, Haugseng, some journal venues, §4.4 item 3); nothing new this round.

## Source issues

- **Error** in HA at Lemma 5.3.2.11 (1), p. 901: the source says the κ-compact objects of the tensor product are generated under κ-small colimits by tensors of κ-compact objects; it should be, at `κ = ω`, under finite colimits and retracts (already for spaces); affects nothing.

## For the human reviewers

- §4.4, items 2 and 3, each contain a step that the README says it states without a source (the Yoneda embeddings as morphisms of Cohn's Notation 3.20; pointwise-cofibrant replacement compatible with the action). The comparison theorem of §5.3 depends on both.
- The comparison theorem's only source is Cohn's preprint arXiv:1308.2587v2 (dated 12 Sep 2016 on its first page, no journal reference); an earlier review recorded an arXiv administrators' note of text overlap with arXiv:1001.2282.
- Since `c1990d8` the README states itself nine general results (in §§2.1, 2.2, 3.1, 3.2, 5.1) that the open roadmaps StableInfinityCategories, DerivedInfinityCategories and PresentableNCategories also state, and names them under Scope and ownership; whichever merges second would cite the other.
