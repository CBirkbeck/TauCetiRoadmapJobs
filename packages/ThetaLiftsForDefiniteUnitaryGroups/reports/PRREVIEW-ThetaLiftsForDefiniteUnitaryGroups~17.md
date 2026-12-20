# Review of ThetaLiftsForDefiniteUnitaryGroups (pull request #7284 at 5d4d636)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaLiftsForDefiniteUnitaryGroups/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 2 changed lines since `7bd4391`. The one changed line, the Dependencies paragraph of Layer 6, now names three sections of AutomorphicLFunctionsAndLocalFactors (the local ε- and γ-factors, the explicit ε-factors, the archimedean ε-factor) that no section of Layer 6 uses, and omits the five sections that the *Needs:* lines of 6.5, 6.11 and 6.12 cite; the list is also written without a section sign. Changes are needed: two findings, both repaired by rewriting that one citation; two small corrections and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous review of this folder had no finding and no small correction left open.

## R01 (P2) — The Dependencies paragraph of Layer 6 cites three sections of AutomorphicLFunctionsAndLocalFactors that Layer 6 does not use, and omits the five it does use

A reader who schedules Layer 6 from its Dependencies paragraph (line 2522) is sent to the ε-factor theory, which nothing in the layer needs, and is not told of the Tate integrals and L-factors that 6.5, 6.11 and 6.12 rest on. The paragraph now reads "AutomorphicLFunctionsAndLocalFactors AL.1.3.1, AL.1.3.5 and AL.1.4.3". In the supplier, at this head and on `main`, these are "The local ε- and γ-factors", "Explicit local ε-factors" and "The archimedean standard epsilon factor". Layer 6 has thirteen *Needs:* lines; the three that cite this supplier are those of 6.5 (§§AL.1.3.2 and AL.1.3.4: the rank-one local zeta integral with its functional equation, and the local Gauss sum), 6.11 (§§AL.1.1.2 and AL.1.2.1: the local Tate zeta integral and the unramified factor) and 6.12 (§§AL.1.1.2, AL.1.2.1 and AL.1.2.3, the last being the ramified factor `L(s, ω) = 1`). None of AL.1.3.1, AL.1.3.5, AL.1.4.3 occurs anywhere else in the README, and no statement or route of Layer 6 evaluates an ε-factor: the only γ-factor in the layer (step (4) of 6.5) is taken from ThetaKernelsForUnitaryDualPairs §5.7c(b). The text at the merge base, "AL.1", was coarse but true; the replacement is not.

The smallest change: in that paragraph write `AutomorphicLFunctionsAndLocalFactors §§AL.1.1.2, AL.1.2.1, AL.1.2.3, AL.1.3.2 and AL.1.3.4`, the union of what the three *Needs:* lines cite.

## R02 (P2) — The new list of supplier sections carries no section sign

The Dependencies paragraph is read mechanically, and a list of another roadmap's sections after a bare roadmap name ("AutomorphicLFunctionsAndLocalFactors AL.1.3.1, AL.1.3.5 and AL.1.4.3", line 2522) is the form in which the second and later ids can be read as this roadmap's own or dropped; every other supplier in the same paragraph is written with `§§`. The repair of R01 as written there (`AutomorphicLFunctionsAndLocalFactors §§AL.1.1.2, …`) settles this too.

## C01 — Untouched text: `README.md`, the supplier contract "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors" (line 2863) and step (5) of 6.5 (line 2023) still cite the whole of AL.1

The description says whole-layer citations are replaced by the specific results each roadmap uses; in this folder the contract still reads "AL.1: Tate's local theory (6.5, 6.12)" and step (5) of 6.5 cites "AutomorphicLFunctionsAndLocalFactors AL.1" for the absolute convergence of the local Tate integrals. Neither line is changed by this pull request and neither blocks. For a separate change: the contract would name §§AL.1.1.2, AL.1.2.1, AL.1.2.3 (6.11, 6.12) and §§AL.1.3.2, AL.1.3.4 (6.5), and step (5) would cite §AL.1.1.2; alternatively the description would say that in this folder only the Dependencies paragraph of Layer 6 was changed.

## C02 — The description states no order against the other open pull request that changes this README

The open pull request "RiemannHypothesisForDirichletLFunctions: published theory to the general roadmaps" (#3027) also changes this folder's `README.md` (at the head I could read, its Dependencies paragraph of Layer 6 still says "AL.1" in a README of different length), and a trial merge of the two heads reports conflicts in this file among others. The description would say which of the two is rebased on the other.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Layer 6 Dependencies (changed) against the layer's *Needs:* lines | all 13 *Needs:* lines of 6.1–6.12 | cited there: AL.1.1.2, AL.1.2.1, AL.1.2.3, AL.1.3.2, AL.1.3.4; cited in Dependencies: AL.1.3.1, AL.1.3.5, AL.1.4.3; intersection empty | fails: R01 |
| 6.12, Tate integrals at exponents `ε₀`, `ε₀ + 1` (what Layer 6 takes from AL.1) | `ε₀ = 2` | §AL.1.1.2/§AL.1.3.2: absolute convergence for `Re(s) > −Re(t)`; unitary `ν`: `2 > 0`, `3 > 0`; no ε-factor enters | holds; needs AL.1.1.2, not AL.1.3.1 |
| AL.1.3.1 (newly cited), dependence on `ψ` | `ω = 1`, `β = ϖ` in (3.29) | `|ϖ|^{s−1/2}·ω(ϖ) = q^{1/2−s}`; the Check states `ε(s, 1, ψ_ϖ) = q^{1/2−s}ε(s, 1, ψ)` | consistent |
| AL.1.3.5 (newly cited) against AL.1.3.2 | quadratic unit character of `ℚ₃`, `ω(3) = 1`, `c = 1`, `ν = 0 → 1` | (3.29) with `β = 3`: `3^{1/2−s}·(−i·3^{1/2−s}) = −i·3^{1−2s}`; both sections state `−i·3^{1−2s}` | consistent |
| AL.1.4.3 (newly cited) | `I_0 = 1 ⊕ sgn`; formula `i^{w+1}` at `w = 0` | product `1·i = i`; formula gives `i^1 = i` | consistent; an archimedean ε-factor, used nowhere in Layer 6 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.1.3.1 | yes, on main and at this head | no: ε- and γ-factors; no section of Layer 6 uses them | R01 |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.1.3.5 | yes, on main and at this head | no: explicit ε-factors; not used | R01 |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.1.4.3 | yes, on main and at this head | no: archimedean standard ε-factor; not used | R01 |

- Supplier sections opened: AutomorphicLFunctionsAndLocalFactors AL.1.1.2, AL.1.2.1, AL.1.2.3, AL.1.3.1, AL.1.3.2, AL.1.3.4, AL.1.3.5, AL.1.4.3 (headings on main at `2419f61` and at this head; statements of AL.1.3.1, AL.1.3.2, AL.1.3.5, AL.1.4.3 read at this head).
- Source locators checked against the text: none lies in the changed line; the README flags no locator as unverified. Of the seeded sample, 6.1, 6.2, 6.7 and 6.11 lie in Layer 6; their statements are untouched, and only their *Needs:* lines were read against the changed paragraph.
- Library declarations opened: none (the change cites none; `Suggested.lean` declares nothing).
- Record: 7 layers at the merge base and at the head; no heading, layer or Lean declaration added, removed or retitled.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 189 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: exit 0, no message.
- Files outside the folder: all 29 changed files are `README.md` files of the folders the pull request carries as its own; the parent's `metadata.toml` has `core = true`.
- The pull request's text against this head: for this folder the sentence "Replace whole-layer and multi-layer citations … with the specific results each roadmap uses" is what R01 contradicts; C01 and C02 are the other two points.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData, SiegelWeilAndRallisFormulasOnUnitaryGroups; nothing shared (the change adds citations and no object).

Source independence: changed passages only; 1 passage compared (the Dependencies paragraph of Layer 6, a list of section ids) with 1 source ([FormalProof]), none shared; largest share [FormalProof]; contents not compared, as no layer is added, removed or reordered.

Research link: The roadmap develops, for definite unitary groups, the global theta correspondence of unitary dual pairs (Kudla 1994; Harris–Kudla–Sweet 1996) and the Rallis inner product formula (Rallis 1984; Gan–Qiu–Takeda 2014), supplying the family's theta-chain roadmaps toward Alpöge's formal proof (2026). Rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source (one Dependencies citation). The theory is that of Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996), Rallis, Compositio Math. 52 (1984), Mínguez, Ann. Sci. ÉNS 41 (2008), venues as the previous review read them on the papers' first pages.

## Not verifiable

- The head of the other open pull request that changes this README was read from the copy available here, which may be behind its live head; C02 rests on that copy and on the trial merge.

## Source issues

- none

## For the human reviewers

- none
