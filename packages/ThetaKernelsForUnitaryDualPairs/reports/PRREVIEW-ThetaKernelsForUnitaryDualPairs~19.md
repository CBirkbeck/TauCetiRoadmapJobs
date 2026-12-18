# Review of ThetaKernelsForUnitaryDualPairs (pull request #6707 at 6e1b7e6)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaKernelsForUnitaryDualPairs/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `d76762b`, and this round reads the pull request's title and description against the head. Every sentence of the description about this roadmap agrees with the head (the 5.7c *Needs:* line, the glosses of §3.47 and §4.4a (5), the citations of §3.47b and §3.3b from the sibling folders), and its counts and the states of the other parts of #3027 are true. There is no finding, so the folder is accepted; two small corrections (one in the description, one carried on untouched text), one carried format note and one carried question, none blocking. Nothing in the mathematics is left for a human to decide.

## C01 — The description's "SeesawForThetaChains 6.2c (§3.3b)" does not say whose §3.3b is meant

In the bullet on *Needs:* lines the other entries either name the supplier or cite an id only one roadmap has (`§AL.1.2.1`, `PerfectoidSpaces §P2.5`). A bare `§3.3b` is ambiguous here: MetaplecticAutomorphicForms has a §3.3b as well (this roadmap's 3.3b extends it), and 6.2c of SeesawForThetaChains already cites MetaplecticAutomorphicForms §3.3. At the head the line added is "ThetaKernelsForUnitaryDualPairs §§3.3b, 4.4a" (6.2c of SeesawForThetaChains, its *Needs:* line), used for the orthogonal-sum statement (a) with the two spaces exchanged. Writing "SeesawForThetaChains 6.2c (ThetaKernelsForUnitaryDualPairs §3.3b)" would settle it.

## C02 — Untouched text: `Suggested.lean`, module docstring: the account of what Tau Ceti has at the pin is out of date

Carried from the review of `d76762b`, unchanged. The docstring says that Tau Ceti has `TauCeti.HeisenbergGroup` (unipotent `3 × 3` matrices), "which is not the Heisenberg group of a symplectic space with its Schrödinger representation". The pinned Tau Ceti also has `LinearMap.schroedinger` in `TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Basic.lean`, the Schrödinger representation for a polarized space, and `TauCeti.fockHom` in `TauCeti/Algebra/Lie/GeneralLinear/Oscillator/DualPair.lean`, the Lie-algebra action on the polynomial Fock module. Neither is an action of a metaplectic group or of `U(V) × U(W)`, so no headline becomes statable; one clause naming the two carriers and saying so would repair the inventory. For a separate pull request.

## N01 — Untouched text: README 3.46a, *The form of the formal proof* (lines 484–485): the range "`ArchimedeanRallisFirst` to `ArchimedeanRallisFifth`" hides its third member

Carried. The third of the five is `ArchimedeanRallisUpDownLine` (the README itself names it elsewhere, line 1135), so a search for "Third" finds nothing. Naming it in the range would do.

## Questions for the author

- Untouched text, 3.47 *Status* (carried): is the identification of `Θ`, `Θ′` with `α_w ∘ det_a × β_w ∘ det_{a′}` in Kudla–Sweet (1997) at a place where `E = F × F`? Harris–Kudla–Sweet (1996) describes that paper as treating `U(n, n)` for a quadratic field extension (HKS96 lines 33, 287–290). Kudla–Sweet has no readable copy, so I could not settle it.

## Previous findings

- The review of `d76762b` had no finding (no R-numbered point). Its small correction (docstring) and format note (3.46a) are on untouched text, not repaired, and are carried as C02 and N01; its question is carried.

## Verified sound

| Statement | Instances tried | Values computed (this side / other side) | Result |
|---|---|---|---|
| 5.7c (d) via AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 (description: "5.7c (§AL.1.2.1)") | inert place, `q_F = 2`, `q_E = 4`, `μ(ϖ) = −1`, `z = 1` | cone on `1_{𝒪_E}`: `Σ_{n≥0}(−1/4)^n = 4/5` / §AL.1.2.1: `(1 + 1/4)^{−1} = 4/5` | match; the head's line cites §AL.1.2.1 |
| same, negative control | `μ` ramified | `∫_{𝒪_E^×} μ = 0`, integral `0` / `L = 1` | consistent: (d) assumes `μ` unramified |
| Description: irreducibility in §3.47 "for `ν` ramified or with `ν(ϖ) ≠ 1`" | README Summary (2), 3.47, docstring | README: "`ν` is ramified, or unramified with `ν(ϖ) ≠ 1`" / description and LocalFactorsOfTwistsAndTypes consumer line: the same two cases | agree |
| Description: gloss of §4.4a (5) in ThetaChainsOnDefiniteUnitaryGroups 3.3 | 4.4a, Characterisation (5) | README: `(g, h) ↦ Σ_ξ (ρ(w)ω′(g, h)φ)(ξ)` continuous / gloss: theta function of `ω(g, h)φ` continuous in `(g, h)` at every point | agree (`L²`-orbit-map wording gone) |
| SeesawForThetaChains 6.2c on §3.3b (a), spaces exchanged | `V′₀ = V_A ⊥ L`, `dim L = 1`, `dim V_A = a − 1`, `dim W₀ = d` | Lagrangian dimensions over `E`: `(a − 1)d + d = ad` / `V′₀ ⊗ W₀`: `ad` | consistent with a tensor product of two models; 3.3b states (a) and (b) |
| Description: "six corrected `*Needs:*` lines" | all `*Needs:*` lines the pull request changes | counted in the diff against `main`: D2.7, 5.7c, 6.12, 6.2c, 10.1 (DiscreteSeries…), 10.5 = 6 / description lists the same 6 | agree |
| Description: "No section is added, renumbered or relabelled" | headings and bold id labels in the diff against `main` | 0 heading lines added or removed in 13 READMEs / claim: none | agree |
| Description: other parts "#6696 and #6704 (merged), #6701, #6706" | the four pull requests | #6696 merged 2026-12-17, #6704 merged 2026-12-18, #6701 and #6706 open, #3027 open / as stated | agree |

Statements of the folder not touched stand as in the previous review, of `d76762b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7c | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes, `#### AL.1.2.1` on `main` (`328cbd6`) | yes: unramified `ω`, `z(s, ω; 1_O) = L(s, ω)` | the pull request's one changed line in this folder; unchanged since `d76762b` |

- Change since `d76762b`: 0 lines in the folder. Eight files changed in sibling folders; none changes a section this roadmap cites, and those that cite this roadmap (§§3.3b, 3.47, 3.47b, 4.4a, 5.7c) cite sections present at the head with the content used.
- Title and description: read whole (the description as quoted is identical to the live one). Sentences checked against the head: 6 that name this roadmap, the *Needs:* count, the "no section" sentence, the parts list. One small correction (C01).
- Cross-roadmap citations resolved: 1 on `main`; §3.47b and §4.4a (5) read at the head for the two sibling citations; ThetaChainsOnDefiniteUnitaryGroups §2.3b is a heading on `main`.
- Dependency check: `depcheck: 42 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing: no `#check` comparison, no one-tactic probe. The automatic checks all pass (they note the bare `import Mathlib`; no remark).
- Library declarations opened at the pin: 2 (`LinearMap.schroedinger`, `TauCeti.fockHom`), for C02.
- Seeded sample: no sampled target lies in changed text (there is none); the README flags no locator as unverified. Source locators checked this round: 0; venues read on first pages for the `Scope:` line: 4.
- Other changes of the pull request: only the folders it names (17 files).

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, MetaplecticAutomorphicForms, RowTowerAndRallisIdentities, LocalFactorsOfTwistsAndTypes, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData as in the previous review; the folder did not change, no object moved; nothing shared beyond the citations in place. Open pull request #3027 also changes this folder; the description states the order (whichever merges second is rebased on the first).

Source independence: changed passages only; none changed since `d76762b`, so 0 passages compared. Largest share of locators: the formal proof's Lean files. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 5–6 state, for unitary dual pairs, Weil's convergence criterion and the Siegel–Weil and Rallis inner product formulas in the convergent range (Weil 1965; Kudla–Rallis 1988; Ichino 2007; Gan–Qiu–Takeda 2014), inputs of the formal proof of the Riemann hypothesis for Dirichlet L-functions announced by Alpöge (2026). Rests on the README's References.

Scope: mainstream mathematics — the revision adds no section, target or source (one *Needs:* citation). Field: automorphic forms. Headlines: Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996); Rallis, Compositio Math. 51 (1984); Mínguez, Ann. Sci. ÉNS 41 (2008); Kudla–Rallis, J. reine angew. Math. 391 (1988), read on first pages; Gan–Qiu–Takeda as arXiv:1207.4709v3. No cited author is the pull request's.

## Not verifiable

- Kudla–Sweet 1997 (3.47): no readable copy; the subject of the carried question.
- Kudla94, Li89, Weil65, KV78, Paul98, Yamana14, GJ72, Rallis87, PSR87, Ichino07, Ichino04, KS97: settled as uncertified.
- The description's sentences on what #3027 keeps or leaves as on `main`: its head was not among the checkouts read this round.

## Source issues

- none

## For the human reviewers

- Scope fact: the source with the largest share of locators is the formal proof (README References, "FormalProof" and "Announcement"), a Lean repository announced in November 2026, not a refereed publication; published theta-correspondence literature carries the headline statements.
