# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `3bbfe1e`. I checked each renamed passage against CrystallineRepresentationsAndKisinModules §§5.1, 5.6, 5.8 and 5.9 at this head. I also checked the new sentence of 3.3a against the formal proof's `kisinLoc` and `kisinModule` at the pinned commit, and the title and description against the head. Every renamed passage still says what it said, and the new sentence of 3.3a is true. Accepted, with no finding and no small correction. There are two format notes, one of them on untouched text. Two facts are left for the human reviewers, one of them whether the supplier's folder keeps the name "Kisin".

## N01 — The opening overview now uses "value-field modules" without saying what they are

The Summary ends its second paragraph (line 29) with "The proof uses value-field modules over Kummer charts." The term belongs to the route and is defined only in 3.3a, so a reader of the overview meets a word they cannot place. A clause would place it, for example: "value-field modules over Kummer charts (modules of periods on which every form takes values in the value field of the chart; they play the part of Breuil–Kisin modules, but no section identifies them with those)".

## N02 — Untouched text: the *Origin* lines of 6.1 and 4.4 name Bloch and Kato (1990) with no locator

This is in README.md, 6.1 (line 1521) and 4.4 (line 1174), and the References entry gives no locator either. SelmerIwasawaCohomology §4.9, which this README already cites, gives §3.7, Proposition 3.8, Corollary 3.8.4 and Example 3.9, pp. 352–359. Citing the place in Bloch–Kato that each *Origin* line draws on would let a reader find it. This is for a separate pull request.

## Previous findings

- The previous review (of #3298) had no finding and no small correction. Its one format note was the missing Bloch–Kato locator in 6.1: "*Origin:* adapted from the finite local condition `H¹_f` of Bloch and Kato (1990)" (line 1521). It is not repaired. It lies in text that this change does not touch, so it is carried over as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.3a (line 767): `𝒩(L)`, like `N(L)` of §5.6, consists of elements whose form values lie in `𝒦₀` | `L = ℤ_p`, trivial action, jumps `{0}`; `x = E^{−1}` | `a(L) = 0`, `N_A(L) = A_inf`, `N(L)` free of rank 1 (5.8 (i)); `E` a unit of `𝕎`, `E ∤ τ^N`; so `E^{−1} ∈ 𝒩(L) ∖ N(L)`; both satisfy `μ(x) ∈ 𝒦₀` | true; "localised" is apt |
| 3.3a: [ShortProof] calls both Kisin modules, `𝒩(L)` being `kisinLoc` | `Lib/PadicHodge/Kisin/Modules.lean` at the pinned commit | `kisinModule`: "Kisin module of `L`", value-field points of `kisinAinf`; `kisinLoc`: the Kisin module with every `φ^a E` inverted, value-field points of that saturation | true |
| 3.3a: §5.6 sets the value-field module against Breuil–Kisin modules; no section here identifies them | supplier §5.6 at head, lines 1246–1252; "Breuil" in this README | supplier: "plays the part", literature notion via FiniteFlatGroups… §R07.4.2, no identification; here 3 hits (lines 770, 1047, 1853), none identifies | true |
| 3.3a: `𝒦₀` is "the value field" | this README, line 783; supplier 5.1 (c) | here: generated over the fixed field of `j(Γ′)` by `Λ[[z]]` and the commutant `𝔅`; there: over `K′` by `S_B·ι_0(S)`, `S_B` the commutant of 2.3 | same field |
| *Needs* of 3.3a (line 900), renamed | supplier headings at head | 5.6 "…forms and value-field modules", 5.8 "The frame theorem for value-field modules", 5.9 "Value-field modules through crystalline forms…"; clauses (1)–(7) unchanged | name only |
| *Needs* of 3.7 (line 1060), membership criterion | supplier 5.9 (b) | `x ∈ N(L)` iff `τ^N x ∈ A_inf ⊗ L` and `E^n λ(x)` is the image of an element of `S_B` for every crystalline `λ`; README the same with `𝔅 = S_B` | match |
| Overview, line 29 | 3.3–3.7 | points of a side are elements of `𝒩(X_S)` over a Kummer chart (3.3a, "Points of a side") | true |
| Supplier contracts (line 1770), References (line 1834) | supplier Layer 5 at head | "Period matrices, frames and value-field modules over Kummer charts"; §§5.6–5.9 exist with the new titles | true |
| Headline: twisting theorem (5.4; general form 2.7) | `Suggested.lean` docstring; pinned libraries | no Selmer data, Stickelberger systems or admissible data at the pins; named as not statable; file unchanged by the pull request | consistent |
| Headline: defect of the dual of a summand (4.6) | pinned Mathlib `1b1ccf4b`, Tau Ceti `2fd255d9` | no `B_max`, `B_cris` or Kisin-module definition found; named as not statable | consistent |
| Sample 3.7, *Origin*: CEGS2022 §3.1 | CEGS2022 line 813 | §3.1 treats extensions of Breuil–Kisin modules with descent data; the descent is tame, and the paper's stacks have height ≤ 1 | locator holds |
| Description: "Fifteen headings are retitled"; "The family index follows in three places" | heading hunks of the pull request; hunks of the family index | 4 + 3 + 1 + 5 + 2 = 15 headings; index hunks at lines 134, 277, 364 | true |

- Changed passages read in full: 8 (overview line 29; 3.3a *Origin* line 751, new paragraph lines 767–773, definition bullet lines 782–785, *Needs* line 900; 3.7 *Needs* line 1060; supplier contracts line 1770; References line 1834). Merge base against head: 0 layers removed, retitled or added; 0 headings changed; 0 Lean declarations changed.
- Source locators checked: [ShortProof] `Lib/PadicHodge/Kisin/Modules.lean` at `72fead1` (`kisinLoc`, `kisinModule`); CEGS2022 line 813 (§3.1). Untouched sample targets (1.1, 1.2, 2.4, 2.5, 3.5, 3.6, 4.1, 4.2, 4.6, 4.8, 5.2, 5.3, 6.2) fall outside the changed text and were not re-verified.
- Cross-roadmap citations resolved at this head: CrystallineRepresentationsAndKisinModules §§2.3, 5.1 (c), 5.6, 5.7, 5.8, 5.9 and Layer 5. The pull request retitles 15 headings. This README cites none of them by a quoted title, apart from the group label of §§5.6–5.9, which follows the rename. The other sibling sections cited here (CongruencesOfTwistedThetaLifts §§1.1–1.5, 3.1; GaloisRepresentationsOfUnitaryEigenforms §10.7; ThetaLiftChainsAndTheSeesawIdentity §2.10) are not retitled.
- Library: pinned Mathlib and Tau Ceti searched for crystalline period rings and Kisin-module definitions: none.
- Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0. It declares nothing, so there is no `#check` comparison and no one-tactic probe.
- Automatic checks: every check passed on this head. The pull request changes no file outside the ShortGRH folders that the brief names as its own.
- Overlap check: I read SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts and LengthBoundsInPadicFamilies (open), and CongruencesOfTwistedThetaLifts and CrystallineRepresentationsAndKisinModules (on `main` and at this head). I searched GaloisRepresentationsOfUnitaryEigenforms and IdelicReciprocityCountsAndCyclotomicClassGroups for the objects. Two objects are shared. The value-field module `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6, which this README cites. The localised module `𝒩(L)` is owned here (3.3a); the supplier has no localised variant. Nothing else is shared.

Source independence: changed passages only. I compared 8 passages with 1 source ([ShortProof], the docstrings of `kisinLoc` and `kisinModule`) and with the supplier's §5.6, which is the project's own text; nothing is shared beyond the declaration name. The largest share of locators is [ShortProof]'s, about 45 of 60 source mentions. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the bounds of Layers 2–5 feed Ribet's method in CongruencesOfTwistedThetaLifts toward the family's one-sided prime-sum bound. Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). The nearest published results the README names are Bertolini–Darmon (1994), Mazur–Rubin (2005), Nekovář (2006) and Caraiani–Emerton–Gee–Savitt (2022) §3.1. This line rests on the README.

## Not verifiable

- Bloch–Kato (1990), named with no locator in 4.4 and 6.1: not in the manifest and not opened. Nothing changed rests on it.
- [ShortProof] `Lib/PadicHodge/Kisin/Modules.lean` was read through a fetcher that paraphrases. The docstrings of `kisinLoc` and `kisinModule` were therefore compared in substance, not word for word.

## Source issues

- none

## For the human reviewers

- Scope: about 45 of 60 source mentions point to [ShortProof], an unrefereed Lean repository at a pinned commit (References, line 1847). Most *Origin* lines read "particular to this proof".
- Naming: the description leaves to the reviewers whether to rename the folder CrystallineRepresentationsAndKisinModules. This README cites that name 31 times. No roadmap on `main` outside ShortGRH cites it.
- Not tested: [ShortProof] has the largest share of the locators, and only one of its files was read. Wording and arrangement were not compared with the rest of it.
