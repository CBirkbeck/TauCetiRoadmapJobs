# Review of BraidedFusionAndModularData (pull request #6418 at 158e1d9)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 48 lines the folder changed since `831061e`, none of which is a statement. The pull request's own part of that change is the removal of two trailing blank lines from each of `README.md` and `Suggested.lean`; the rest (`PROGRESS.md`, `STATUS.md`, the `core = true` key) came with the merge of main. The two small corrections of the previous review to the description are repaired, and the fourteen fingerprint changes of this folder are correctly recorded as editorial. One small correction, not blocking: the description gives no merge order against two further open pull requests whose changes to this README conflict with this one. Nothing new is left for a human beyond the facts listed at the end.

## C01 — The description states no order against #7707 and #9792, which now conflict with this pull request in this README

The description's integration order names #6762, #6773 and #6845. Two other open pull requests revise `TauCetiRoadmap/BraidedFusionAndModularData/README.md` and do not merge with this head: a three-way merge of this head's README with each of theirs, over the README on main, leaves two conflict regions each time. With #7707 they are the opening paragraphs (both rewrite the sentence on which layers work over which field) and the reference list; with #9792 they are the place after §3.3, where it adds §3.4 and this pull request adds Layer 4, and the reference list. No section id collides: #7707 adds §1.3, #9792 adds §§1.3, 1.4 and 3.4, this pull request adds §0.3 and Layer 4.

A sentence in the description saying which of the three merges first, and that the others rebase their changes to this README on it, would settle it. One point of substance for whoever rebases: #7707's §1.3 relates the invertible objects of a nondegenerate braided fusion category to `Aut_⊗(id_C)` with no positivity hypothesis, and §4.6 here constructs `G(C) ≃ Aut_⊗(Id_C)` for a pseudounitary modular category over ℂ. Once both are in one README, the later text would cite the other's section for the part they share and keep only what it adds (in §4.6, the formula `S_XY/(d_X d_Y)` for the scalar and the duality with `U(C)`).

## Previous findings

The previous report had no finding; its two small corrections are accounted for here.

- C01 — repaired: the description now reads "Against main it adds §0.3 and a new Layer 4 (§§4.1–4.7), rewrites §3.2 under its id, and adds `ProjectivelyCentralize`, `twist_pow_eq_one`, `projectivelyCentralize_or_sMatrix_eq_zero` and `cyclotomic_character_values`".
- C02 — repaired: the description now says "the arXiv v2 [GN] theorem numbers for §§4.4–4.6", which is what the README's reference entry gives.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2, the presentation `⟨s,t | (st)³=s², s⁴=1⟩` and its quotient (a unit whose own text the pull request rewords; recorded editorial) | `s=[[0,−1],[1,0]]`, `t=[[1,1],[0,1]]` in `SL₂(ℤ)` | `st=[[0,−1],[1,1]]`, `(st)³=−I=s²`, `s⁴=I`; modulo `⟨s²⟩`: `s²=1`, `r³=1` with `r=st` | holds; same requirement as on main, written out | none |
| §3.2, `(ST)³ = τ₋ S²` with the inverse-twist `T` | semion: `S=[[1,1],[1,−1]]`, `θ=i`, `T=diag(1,−i)` | `(ST)³=(2−2i)·I`; `τ₋=1−i`, `S²=2I`, product `(2−2i)·I`; `S⁴=4I=D²I` | holds | none |
| `twist_pow_eq_one` (§4.1; `Suggested.lean` lost two blank lines only) | trivial; Fibonacci; `sVec` | `N=1`; `θ_τ⁸=θ_τ³` so `N=5`; `θ=1,−1`, `N=2`, `det S=0` | holds; elaborated type unchanged | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `831061e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | PivotalSpherical §6.1 | yes, at this head | yes | §6.1 states that the double-dual trace of a simple object is a unit and equals the pivotal dimensions' product; reread for the fingerprint kind, the section itself is unchanged since `831061e` |
| §3.2 | FuchsianOrbifolds Layer 2 | yes, on main | yes | cited on main already, in the section's text; the head moves it onto the needs line |

- Folder diff since `831061e`: `README.md` −2 and `Suggested.lean` −2, all four trailing blank lines; `PROGRESS.md`, `STATUS.md` (generated) and `metadata.toml` (`core = true`, correct for a `math.QA` roadmap in algebra) differ only through the merge of main: against the merge base `ece7efb` the pull request changes `README.md` and `Suggested.lean` alone.
- Fingerprint changes: 14 units of this folder, all recorded editorial and read so by the check. Twelve change only through the opening material (one sentence on §4.7, one on Layer 4, one notation line for the double left dual); §1.1 gains the citation of PivotalSpherical §6.1 with the statement unchanged; §3.2 is reworded with the same four requirements (the two matrix identities, the homomorphism to the projective linear group through the pinned presentation, the comparison with the `PSL₂(ℤ)` quotient). README at `ece7efb` and at the head compared for each; none requires more, none lost a hypothesis. Kinds correct.
- Merge base against head, layer by layer: 4 layers kept with their ids and titles, 0 headings removed, Layer 4 and §0.3 added; no completed item reduced.
- Dependency check: `depcheck: 160 roadmaps, 1080 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 18 `sorry` warnings, nothing else.
- No file changes outside the ten roadmap folders of the pull request and its fingerprint record.
- Pull request text: title and every sentence about this folder read against the head (the merge of main, the removed blank lines, the 42 classified fingerprints, the additions against main); one small correction above.
- Source locators: none in changed text; the seeded sample falls in no changed passage. Filed text: none found.

Overlap check: read PivotalSpherical, ConcreteFusionCategories, QuantumGroupModularData, FiniteGroupDoubleSubcategories, and the heads of #7707 and #9792 for this roadmap; nothing shared with another roadmap beyond what the previous review settled (the braided spherical cover is PivotalSpherical §6.8's, cited from §4.1; the level form of cyclotomicity is ModularCategoryCongruenceAndGalois Layer 3's, as §4.7 says); inside this roadmap, #7707's §1.3 and §4.6 here share the map from invertible objects to tensor automorphisms of the identity (C01).

Source independence: changed passages only: 0 passages changed, none to compare; largest share EGNO, about 29 of 48 locators; the diff adds no layer, so the arrangement was not compared again.

Research link: Layer 4 states the Anderson–Moore–Vafa finite-order theorem (Vafa 1988; EGNO §8.18), the centralizer results of Drinfeld–Gelaki–Nikshych–Ostrik (2010), the nilpotent modular results of Gelaki–Nikshych, and the cyclotomicity of characters of fusion Grothendieck rings (EGNO Theorem 9.3.11), used by FusionArithmeticAndLifting. Rests on the README and on EGNO, DGNO and GN as read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015), venue read from the book's title pages; Drinfeld–Gelaki–Nikshych–Ostrik and Gelaki–Nikshych read as arXiv texts, their journals not verified; no cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read.
- The original articles EGNO's notes credit for Theorems 8.14.7 and 9.3.11 were not read.
- The description's validation claims (the build of seven modules in 19,984 jobs, counts of controls, edge counts, finite-field cases) concern runs that were not repeated here, beyond the elaboration of this folder's `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** About 29 of the README's 48 source locators are to one textbook (EGNO 2015), read from an author's page; §§4.4–4.6 rest on Gelaki–Nikshych, cited as arXiv:math/0610726v2 by its theorem numbers; Vafa 1988 is cited and was not read.
- **Authorship.** The README (lines 22–25) states that drafting was AI-assisted; the description says the contribution was aided by Muse Spark, Codex and Claude.
