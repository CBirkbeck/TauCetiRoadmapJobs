# Review of KacMoodyPartII (pull request #7176 at 6a0d666)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since `eb1b299`. The one finding of the previous review is repaired: the Dependencies paragraph of Layer 7 now cites QuantumEnvelopingAlgebras §§1.0–1.3 and 5.3 with a sign, and the repository's citation reader returns all three ids. The second changed line (the note on Lusztig 1993 in the references) only gains the same sign, and both sections it names exist and carry the locators. There are no findings, no small corrections and two format notes on untouched text; three points of coordination remain for the human reviewers.

## N01 — Untouched text: README 4.1 (line 622) and 6.3 (line 968)

The locator "(Joseph 1995, §6.4)" stands alone on line 622, and line 968 runs to 118 characters.

## N02 — Untouched text: README 1.4 (line 373)

Lusztig's form on `V(λ)` is cited as "(Lusztig 1993)" with no chapter or section.

## Previous findings

- R01 — repaired: "Layers 0–3 and 5; QuantumEnvelopingAlgebras §§1.0–1.3 and 5.3. §7.8 also uses 6.3–6.4." (README line 1331); the citation reader now returns three citations where it returned two.
- N01, N02 of the previous report: untouched text, carried as N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 7 Dependencies line (changed) | `read_citations` then `drop_ambiguous` of `.github/scripts/gen_umbrella.py`, own ids of this README (5.3 among them) | old wording: 2 citations kept (5.3 dropped); head wording: 3 kept (1.0, 1.3, 5.3) | supplier edge to `U̇` (QuantumEnvelopingAlgebras §5.3) restored | none |
| References note on Lusztig 1993 (changed) | QuantumGroupsAtRootsOfUnity on main, §§5.1 and 6.1 | §5.1 cites "Theorem 4.1.2 and Corollary 4.1.3" for `Θ`; §6.1 cites 27.1.3 for morphisms of based modules | as the README says | none |

The rows of the previous review, of `eb1b299`, stand for every untouched statement: the diff changes no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 7 Dependencies | QuantumEnvelopingAlgebras §§1.0–1.3 and 5.3 | yes (main) | yes: pairing on `f` (1.0), presentation and `[Eᵢ, x⁻]` (1.1), `Δ` on divided powers (1.2), triangular decomposition (1.3), `U̇`, `U̇_A` (5.3) | as verified section by section in the previous review; now read in full by the tools |
| References (Lusztig note) | QuantumGroupsAtRootsOfUnity §§5.1 and 6.1 | yes (main) | yes: the two Lusztig locators are cited there | not a supplier edge; a provenance note |

- Source locators checked this round: 0 against a source text (the diff changes no locator); 2 against the roadmap the note names (QuantumGroupsAtRootsOfUnity §§5.1, 6.1 on main).
- Cross-roadmap citations resolved: 2 (the table above).
- Record: the diff removes no heading, layer id or item; nothing outside the folder changed.
- Dependency check: `depcheck: 47 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since `eb1b299`): 13 `sorry` warnings and nothing else; no `set_option`.
- Automatic checks: all passed; the only note is the bare `import Mathlib` (form).
- Pull request text against this head: no sentence contradicted; the description's "QuantumEnvelopingAlgebras 1.0–1.3 and 5.3" is prose of the description, not a Needs or Dependencies line, and names the same sections.

Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity, KacMoody (scopes as in the previous review; the diff changes no ownership). `U̇`, `Δ`, the form on `f`: QuantumEnvelopingAlgebras, cited. `Θ`, `ψ` on `U̇_A`, based modules and `V(λ₁)⊗⋯⊗V(λ_r)` in finite type: owned here by the Scope bullet, still stated in QuantumGroupsAtRootsOfUnity (human reviewers).

Source independence: changed passages only: 2 passages (a Dependencies line and a provenance note), neither with source wording; nothing to compare with a source. Largest share: Lusztig 1993 (not read), then Bao–Wang 2016. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 7 states Bao–Wang 2016's canonical bases of `^ωV(λ₁) ⊗ ⋯ ⊗ V(λ_ℓ)` (Theorems 2.7, 2.9), extending Lusztig 1992/1993, Chapter 27, beyond finite type. These are the bases Webster's categorification realises (Bao–Wang 2016, Theorem 2.12), and Bao–Wang 2018 builds its ıcanonical bases on based modules. Rests on Bao–Wang 2016 §§1, 2.4 and the README.

Scope: mainstream mathematics — Layer 7 states Bao–Wang, Amer. J. Math. 138 (2016), 1731–1738, extending Lusztig, Introduction to Quantum Groups, Birkhäuser (1993), Ch. 27, with `Θ` as in Bao–Wang, Invent. Math. 213 (2018); both journal venues were verified from their arXiv journal references; no source author matches the pull request's author.

## Not verifiable

- Lusztig 1993, all Layer 7 locators: no legal copy; checked only against the citations in Bao–Wang 2016, Bao–Wang 2018 and QuantumGroupsAtRootsOfUnity, as the README itself says.
- Lusztig 1992 (PNAS) and Webster 2015: not read; cited only for scope.

## Source issues

- none

## For the human reviewers

- Coordination: QuantumGroupsAtRootsOfUnity on main (2.1, 5.1, 6.1, last item of 6.2) still states as its own targets what this roadmap's Scope now records as owned by Layer 7, and cites no Layer 7 section. Removing the second owner needs a revision of that roadmap.
- Coordination: #7243 also revises this folder (integrality of the global basis over `ℤ[v, v⁻¹]` for every symmetrizable datum) and conflicts in both files. Once both are merged, Layer 7's restriction of `𝕜 = ℤ` to finite type (7.8, and the Scope's "would need them") is to be reconciled by whichever is rebased second.
- Not tested: Lusztig 1993, the most cited source of Layer 7, could not be read. Wording and arrangement were compared with Bao–Wang 2016, Bao–Wang 2018 and Watanabe only (previous review).
