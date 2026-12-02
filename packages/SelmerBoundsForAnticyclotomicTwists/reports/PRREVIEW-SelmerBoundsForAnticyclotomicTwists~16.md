# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `3bbfe1e`. I read each of the eight renamed passages against CrystallineRepresentationsAndKisinModules §§2.1, 2.3, 5.1, 5.6, 5.8 and 5.9 at this head, the new sentence of 3.3a against the formal proof's `kisinModule` and `kisinLoc` at its pinned commit, and the title and description against the head. The mathematics is unchanged and the new sentence is true, so the folder is accepted with no finding. There is one small correction: the description announces a new title for CrystallineRepresentationsAndKisinModules that this head does not carry. There are two format notes, one on untouched text, and two facts for the human reviewers.

## C01 — The description says the title of CrystallineRepresentationsAndKisinModules changes, and at this head it does not

A reader of the description expects the supplier this README cites 31 times to carry a new title after the merge, and will look for it in the family index. The description says: "The title of CrystallineRepresentationsAndKisinModules becomes "Crystalline representations and value-field modules over Kummer charts", in its README, its `Suggested.lean` and the family index." At this head, line 1 of `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/README.md` is still "# Crystalline representations and Kisin modules", line 4 of its `Suggested.lean` is "# Crystalline representations and Kisin modules: target signatures", and line 362 of `TauCetiRoadmap/ShortGRH/README.md` still links "**Crystalline representations and Kisin modules**". The phrase "value-field modules over Kummer charts" occurs in three places in the family, none of them a title (the index's description at line 364, the heading of the supplier's Layer 5, and line 29 of this README).

Three further sentences follow from the same claim and are wrong at this head: the first row of the table lists "its title" among the places changed; "Fifteen section headings are retitled, and so is the title of CrystallineRepresentationsAndKisinModules" (fifteen headings are, the title is not); and "The family index follows in four places" (the index changes in three: the sentence on the chain identity at line 134, the entry for ThetaLiftChainsAndTheSeesawIdentity at line 277, and the description of this supplier at line 364). Either push the commit that retitles the roadmap in those three files, or strike the title from the description and write "three places". Nothing in this folder needs to change either way: this README cites the supplier by folder name and section only.

## N01 — The opening overview uses "value-field modules" with no gloss

Line 29 now ends "The proof uses value-field modules over Kummer charts." The term is the route's and is defined only in 3.3a and in the supplier's §5.6. A clause would place it for a reader of the overview, for example "(modules of periods on which every form takes values in the value field of the chart; they play the part of Breuil–Kisin modules and are not identified with them)".

## N02 — Untouched text: the *Origin* lines of 4.4 and 6.1 name Bloch and Kato (1990) with no locator

In `README.md`, 4.4 (line 1174) and 6.1 (line 1521), and in the References entry (line 1852). SelmerIwasawaCohomology §4.9, which this README cites, locates the same material in Bloch–Kato; giving the section or page each *Origin* line draws on would let a reader find it. For a separate pull request.

## Previous findings

- The previous review of this head had no finding and no small correction. Its first format note (the overview's unglossed "value-field modules", line 29) stands as N01; its second (the Bloch–Kato locator, lines 1174 and 1521, untouched text) stands as N02. Neither is repaired, the head being the same.
- The description has changed since that review, which quoted it as saying that the family index follows "in three places"; it now says four (C01).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.3a, lines 767–769: `𝒩(L)`, like `N(L)` of supplier §5.6, consists of elements whose form values lie in `𝒦₀` | `L = ℤ_p`, trivial action, jumps `{0}`; `x = E^{−1}` | `a(L) = 0`, so `N_A(L) = A_inf` (5.8 (f), (g)); `E·x = 1`, `μ(x) = ι_0(E)^{−1}μ(1) ∈ 𝒦₀`; `E^{−1} ∉ A_inf` | true; `E^{−1} ∈ 𝒩(L) ∖ N(L)`, so "localised" distinguishes the two |
| 3.3a, lines 769–770: [ShortProof] calls both Kisin modules; `𝒩(L)` is `kisinLoc` | `Lib/PadicHodge/Kisin/Modules.lean` at `72fead1` | `kisinModule = valueFieldPoints kisinAinf`, called the Kisin module; `kisinLoc = valueFieldPoints kisinLocAinf`, the same with every `φ^a E` inverted | true |
| 3.3a, lines 770–771: §5.6 sets the module against Breuil–Kisin modules; no section here identifies them | supplier §5.6 lines 1246–1252; "Kisin" in this README | supplier: "play the part", literature notion from FiniteFlatGroups… §R07.4.2, no identification; here lines 769, 770, 1047, 1853 only, none identifies | true |
| 3.3a, line 783: `𝒦₀` is the supplier's value field `𝒦_0` | supplier 5.1 (c), 2.1, 2.3 (b) | here: over the fixed field of `j(Γ′)`, by `Λ[[z]]` and the commutant `𝔅`; there: over `K′`, by `ι_0(S)` and `S_B`, `S_B` the commutant by 2.3 (b) | same field |
| *Needs* of 3.3a (line 900), renamed | supplier headings and 5.8 (a)–(i) at head | §§5.6, 5.8, 5.9 carry "value-field modules"; clauses (1)–(7) map to 5.8 (i), (f)+(g), (h), (d)+5.9 (b), (e), (a), (b); wording otherwise as at the merge base | name only |
| Sample 3.7, *Needs* (line 1060): membership criterion | supplier 5.9 (b) | `x ∈ N(L)` iff `τ^N x ∈ A_inf ⊗ L` and some `E^n λ(x)` is the image of an element of `S_B` for every crystalline `λ`; README identical with `𝔅 = S_B` | match |
| Sample 3.7, *Origin*: CEGS2022 §3.1 | CEGS2022 lines 813, 808, 35 | §3.1 is on extensions of Breuil–Kisin modules with descent data; the descent is tame (line 808); height one (line 35) | locator holds |
| Overview line 29; supplier contracts line 1770; References line 1834 | 3.3a "Points of a side"; supplier Layer 5 heading | points of a side lie in `𝒩(X_S)` over a Kummer chart; Layer 5 "…value-field modules over Kummer charts", §§5.6–5.9 exist | true |
| Headlines: twisting theorem (5.4; 2.7) and defect of the dual of a summand (4.6) | `Suggested.lean` docstring; file unchanged by the pull request | both named as not statable (no Selmer data, Stickelberger systems, `B_max` at the pins); no declaration in the file | consistent |
| Description: title of the supplier; index "in four places" | line 1 of the supplier's README, line 4 of its `Suggested.lean`, family index | title unchanged in all three; index hunks at lines 134, 277, 364 = 3 | contradicted: C01 |
| Description: "Fifteen section headings are retitled" | heading lines in the pull request's diff | 4 + 3 + 1 + 5 + 2 = 15 | true |

- Changed passages read in full: 8 (line 29; 3.3a *Origin* 751–753, paragraph 767–773, bullet 782–785, *Needs* 900; 3.7 *Needs* 1060; line 1770; line 1834). Merge base against head: 0 layers or headings removed, retitled or added; 0 Lean declarations changed.
- Source locators checked against the text: 2 (CEGS2022 line 813; [ShortProof] `Modules.lean` at `72fead1`). Of the seeded sample only 3.7 falls in changed text; 1.1, 1.3, 1.5, 2.3, 2.4, 2.5, 3.1, 3.3, 3.6, 4.3, 4.8, 5.3, 6.2, 6.3 are untouched and unaffected and were not re-verified.
- Cross-roadmap citations resolved at this head: CrystallineRepresentationsAndKisinModules §§2.1, 2.3, 5.1 (c), 5.6, 5.7, 5.8, 5.9, Layer 5. This README quotes none of the fifteen retitled headings ("seesaw", "odd classes" occur only in the folder name ThetaLiftChainsAndTheSeesawIdentity, lines 117 and 1825).
- Library declarations opened: none needed; `Suggested.lean` declares nothing, so there is no `#check` comparison and no one-tactic probe.
- Dependency check: `depcheck: 15 roadmaps, 198 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0. Automatic checks: all passed on this head. No file changes outside the ShortGRH folders named as the pull request's own.
- Overlap check: read SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies (open); CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules, GaloisRepresentationsOfUnitaryEigenforms, IdelicReciprocityCountsAndCyclotomicClassGroups (on `main` and at this head). The value-field module `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6 and cited here; the localised module `𝒩(L)` is owned here (3.3a) and occurs in no other roadmap. SelmerLengthBoundsAndLocalLifting uses Breuil–Kisin modules of the literature through prismatic `F`-crystals, a different object. Nothing else shared.

Source independence: changed passages only; 8 passages compared with 2 sources ([ShortProof] `Modules.lean`, CEGS2022 §3.1) and with the supplier's §5.6 (the project's own text), none shared beyond a declaration name; largest share [ShortProof], 45 of about 50 locators; no layer added, removed or reordered, so contents not compared.

Research link: Layers 2–5 bound twisted Selmer groups for the Ribet-type argument of CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). Nearest published results named: Bertolini–Darmon (1994), Mazur–Rubin (2005), Nekovář (2006), Caraiani–Emerton–Gee–Savitt (2022) §3.1. Rests on the README.

## Not verifiable

- [ShortProof] `Lib/PadicHodge/Kisin/Modules.lean` was read from the repository's own host through a fetcher that paraphrases: the definitions and docstrings of `kisinModule` and `kisinLoc` were compared in substance, not word for word.
- Bloch–Kato (1990), named without locator in 4.4 and 6.1: not opened. No changed text rests on it.

## Source issues

- none

## For the human reviewers

- Scope: about 45 of 50 source locators point to [ShortProof], an unrefereed Lean repository at a pinned commit (References, line 1847); most *Origin* lines read "particular to this proof".
- Naming: the description leaves the folder name CrystallineRepresentationsAndKisinModules for reviewers to decide, and claims a new title that this head does not carry (C01). This README cites the folder name 31 times.
- Not tested: [ShortProof] has the largest share of locators; one of its files was read. Wording and arrangement were not compared with the rest.
