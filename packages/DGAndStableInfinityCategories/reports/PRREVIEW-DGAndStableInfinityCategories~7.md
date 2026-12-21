# Review of DGAndStableInfinityCategories (pull request #7173 at c5ebbba)
**Verdict:** accepted

**Summary.** Accepted: the compact-preserving restriction in §3.2 now has the missing argument, and the ownership update agrees with LocalizationOfDGCategories. There are no findings, one small correction to the PR description, and two carried format notes, none blocking. The earlier questions for human reviewers remain; D01 is resolved.

## C01 — The description still presents the LocalizationOfDGCategories overlap as unresolved

The description says LocalizationOfDGCategories “states the same projective model structure, Tabuada's model structure and Toën's description of `Hqe`” and says both consumers “can later take” these results. The ownership paragraph of `TauCetiRoadmap/DGAndStableInfinityCategories/README.md`, lines 914–918, now records an existing supply relationship. At the head of #3788, `TauCetiRoadmap/LocalizationOfDGCategories/README.md`, lines 299–303, 344–352 and 362–370, explicitly assigns these results here and cites them. Say that LocalizationOfDGCategories already consumes §§1.1–1.3 and 5.1; retain the prospective wording only for RealizationAndSimpleMindedCollections.

## N01 — The presentability sentence in §4.4 still creates a forward dependency

In `TauCetiRoadmap/DGAndStableInfinityCategories/README.md`, lines 647–649, moving the presentability consequence to §5.3, where it is used, would remove §4.4's need for §5.1. There is no cycle; this remains an optional scheduling improvement.

## N02 — The general results remain grouped inside broader sections

The general results in §§2.2, 3.1 and 5.1 could have sections of their own for independent scheduling and later replacement by supplier citations. This remains the previous report's optional suggestion.

## Deferred findings

- D01 — resolved: LocalizationOfDGCategories §§1.1, 1.3 and 1.4 now assign ownership here and cite §§1.1–1.3 and 5.1.

## Previous findings

The report at `eb10d7e` had no R findings.

- C01 — repaired: §3.2, lines 450–457, distinguishes HA's statement in `Pr^L` and applies Propositions 4.8.2.9–4.8.2.10 inside `Pr^L_ω` after checking compact preservation.
- N01 — not repaired: §4.4 still derives presentability from §5.1; carried as N01.
- N02 — not repaired: the general results remain in §§2.2, 3.1 and 5.1; carried as N02.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.2: the unit functor preserves compact objects | empty space; point; two-point space | `Σ∞₊∅ = 0`, `Σ∞₊* = S`, `Σ∞₊{0,1} = S ∨ S`; all compact | finite colimits and retracts extend this to compact spaces | C01 repaired |
| §3.2: `Sp` is compactly generated | zero spectrum; `Hℤ[−1]` | all homotopy groups of zero vanish; `π₋₁(Hℤ[−1]) = ℤ`, detected by `S[−1]` | shifts of the compact sphere detect zero | none |
| §3.2: idempotence restricts to `Pr^L_ω` | `Sp ⊗ Sp`; its unit-induced map | source `Sp`, target `Sp`; map is an equivalence, hence preserves compact objects in both directions | algebra structure obtained from HA 4.8.2.9 | none |
| §3.2: module essential image | `C = Sp`, `Spaces`, zero category | `C ⊗ Sp = Sp`, `Sp`, zero respectively; unit maps are equivalences exactly in the first and third cases | stable objects selected; spaces excluded | none |
| §3.2: restricted symmetric monoidal structure | `Sp ⊗ D∞(𝔽₂)`; `Sp ⊗ 0` | `D∞(𝔽₂)`; zero; both equal the other factor | unit remains `Sp`; compact-preserving morphisms retained | none |
| Ownership paragraph: morphisms in `Hqe` are `π₀` of §5.1's mapping spaces | one-object dg category `k = 𝔽₃` | `Map(k,k) ≃ B(𝔽₃×)` has one component; `Hqe(k,k)` has one element | matches the consumer's §1.4 | D01 resolved |

The rows for untouched statements stand as in the previous review, of `eb10d7e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | EnhancedDerivedSheaves §E1.3 | yes | yes | enhanced derived category, stability and presentability |
| 3.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | operadic algebras and modules |
| 3.2 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | symmetric monoidal derived tensor product |
| 3.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | compact objects, finite colimits, retracts and Ind |
| 3.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | `PrL`, spectra and tensor product of presentable categories |

Overlap check: re-read LocalizationOfDGCategories (#3788) and EnhancedDerivedSheaves; the scope comparisons with DerivedInfinityCategories, EnrichedHomotopyTheory, RealizationAndSimpleMindedCollections, MonoidalModelCategories, DGAInfinity and ModelCategories stand as in `eb10d7e`. The projective structure, Tabuada structure and Toën mapping-space description are owned here and now explicitly consumed by LocalizationOfDGCategories. No new construction or ownership was introduced.

Dependency check: `depcheck: 59 roadmaps, 208 edges, 0 problem(s)`.

Section check: `sections: 0 finding(s) against 18f1497a6cb5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

- Sources: checked HA Propositions 4.8.2.9–4.8.2.10 (p. 719), 4.8.2.18 (p. 722), and 1.4.3.7 with its proof (p. 152), September 2017 version, from the author's page.
- Supplier citations: all five citations of the changed §3.2 read on main; the three consumer sections in #3788 read at its supplied head.
- Lean: unchanged file elaborates with ten `sorry` warnings only; a separate `#check @name` probe for all 15 declarations also succeeds, with no lost required binder or changed type.
- Automatic checks: the worker records all passed, including the targeted build and supplier-gap check; the general-gate rerun has all zero counts except the default-order issue below.
- PR text: title and substantive description agree apart from C01; no section, target, supplier or Lean declaration added or removed this round; no changes outside the folder.

Source independence: changed passages only: the three parts of the new §3.2 argument compared with one source (HA), with no borrowed prose beyond mathematical terminology; ownership wording checked against the consumer. Largest source share and independent arrangement stand as in `eb10d7e` (Cohn); no layer added, removed or reordered.

Research link: Layer 5 is Cohn's comparison (arXiv, 2013) of Tabuada's Morita homotopy theory of dg categories (2005) with `Perf(k)`-linear idempotent-complete stable ∞-categories, the setting of Blumberg–Gepner–Tabuada (2013, 2014) and of Toën's derived Morita theory (2007). Rests on the README's sources and on Cohn §5, read.

Scope: mainstream mathematics — Faonte (Theory Appl. Categ. 32, 2017) and Blumberg–Gepner–Tabuada (Geom. Topol. 17, 2013), journal references read on arXiv's listings; Toën (Inventiones, per its arXiv comment); Keller (ICM 2006 proceedings). Cohn's comparison is an arXiv-only preprint, counted together with these refereed sources for its notions.

## Not verifiable

- Earlier limitations stand: Hovey, Bondal–Kapranov, the printed numbering of Schwede–Shipley, Haugseng, some journal venues and §4.4 item 3; no newly needed text was unavailable.

The general-gate rerun reported `NOT IN ORDER: DGAndStableInfinityCategories (insert it after its last supplier)`; a new roadmap need not already be listed. The prescribed candidate-order run reports zero problems, as quoted above; no UPWARD or CYCLE line occurred.

## Source issues

- **Misprint** in HA at Proposition 4.8.2.4 (2), p. 717: the source says tensoring by `E` acts on every ∞-category `M`; it should be a left `C`-tensored ∞-category `M`; affects nothing.
- **Misprint** in HA at the paragraph following Proposition 4.8.2.7, p. 718: the source says the local-algebra condition is an equivalence `A → E ⊗ E`; it should be `A → E ⊗ A`; affects nothing.
- **Misprint** in [HA](https://www.math.ias.edu/~lurie/papers/HA.pdf) at the proof of Proposition 4.8.2.10, p. 719: the source says the free-module functor tensors with `F`; it should be tensoring with the algebra `A`; affects nothing.

## For the human reviewers

- §4.4 items 2–3 explicitly lack sources for Yoneda embeddings as morphisms of Cohn's Notation 3.20 and pointwise-cofibrant replacement compatible with the action. The comparison theorem of §5.3 depends on both.
- The comparison theorem's only source is Cohn's preprint arXiv:1308.2587v2 (dated 12 Sep 2016 on its first page, no journal reference); an earlier review recorded an arXiv administrators' note of text overlap with arXiv:1001.2282.
- Nine general results in §§2.1, 2.2, 3.1, 3.2 and 5.1 also occur in the open roadmaps StableInfinityCategories, DerivedInfinityCategories and PresentableNCategories, named under Scope and ownership. Whichever merges second would cite the other.
