# Review of DecoratedRadoGroups (pull request #7666 at b41e6ac)
**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `f025a58`, all in the Downstream consumers paragraph of `README.md`. The rewritten sentence on `ℚ(√−7)` now says what distinguishes that field, as the previous format note suggested; it was recomputed and read against KP Cor. 1.5 and is true, and no statement, section, target, source or Lean declaration changes. Accepted, with no finding and no small correction; one format note, not blocking, and one fact for the human reviewers.

## N01 — The symbol `G^2_{ℚ(√−7)}` is used without being introduced in this README

In the last sentence of Downstream consumers (line 717) the README writes `G^2_{ℚ(√−7)}`, while the only related symbol it has is `G_K^2(ℓ)` four lines above, with the indices in the other order and a prime attached. The meaning is recoverable from the preceding sentence; it would read more easily as "its maximal two-step nilpotent quotient `G_{ℚ(√−7)}^2`".

## Previous findings

The previous review, of `f025a58`, had no finding (no R-numbered remark), so there is nothing to repair. Its one format note is settled:

- N01 of the previous review — repaired: "`ℚ(√−7)` has class number `1` and `2` splits in it, and its group `G^2_{ℚ(√−7)}` is isomorphic to none of those of the five fields (KP Cor. 1.5)."

The repair introduces no new problem beyond the notation remark N01 above.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Downstream consumers, last sentence (changed): `ℚ(√−7)` has class number 1 and `2` splits | `d = −7` at `2` and `3` | `h(−7) = 1`; `−7 ≡ 1 mod 8`, so `2` splits; `−7 ≡ 2 mod 3`, so `3` inert and `K ⊗ ℚ₃` unramified, not `ℚ₃(ζ₃)` | true; of the three conditions of KP Thm. 1.2 only "2 inert" fails, at `ℓ = 2` | none |
| Same sentence: `G^2` of `ℚ(√−7)` is isomorphic to none of those of the five fields (KP Cor. 1.5) | KP Cor. 1.5 and §8.3 in arXiv:2301.10342v1 (KP lines 205–206, 1629–1633) | source: for `K` among `ℚ(√−p)`, `p = 11, 19, 43, 67, 163`, the group of `ℚ(√−7)` is not isomorphic to `G_K^2` as a topological group; README: the same five fields | source supports the sentence as written | none |
| "The condition at `2` cannot be dropped" (changed position, same claim) | drop "2 inert" from the conditions; `K₁ = ℚ(√−7)`, `K₂ = ℚ(√−11)` | both `h = 1`, both unramified at `3`: every remaining condition holds at every `ℓ`, yet Cor. 1.5 gives non-isomorphic `G^2` | the weakened statement would be false; the claim is true | none |
| Middle sentence (moved, wording unchanged): with 5.9, the five fields | each `p ∈ {11, 19, 43, 67, 163}` | `h = 1`; `p ≡ 3 mod 8`, so `2` inert; `−p mod 3 = 1, 2, 2, 2, 2`, so `3` unramified | all five meet the three conditions at every `ℓ`; "those of the five fields" in the next sentence has a referent | none |

The rows for the untouched statements stand as in the previous review, of `f025a58`.

- Source locators checked against the text: 1 (KP Cor. 1.5, with its proof in §8.3), in arXiv:2301.10342v1; the seeded sample lies wholly in untouched text and was not read again.
- Library declarations opened: none; the diff touches no Lean statement and no library name.
- Cross-roadmap citations resolved: the changed lines add none. The paragraph names TwoStepNilpotentGaloisGroups as a consumer; that README at this head (its Summary, 3.2 and its statement of KP Cor. 1.5) says the same of `ℚ(√−7)`: `h = 1`, `2` splits, not isomorphic to the five. No `*Needs:*` line or Dependencies paragraph changes, so there is no supplier citation to tabulate.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 133 roadmaps, 638 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 8c9484b1fba1`. No new supplier gap.
- Elaboration: `Suggested.lean` (unchanged since the merge base) elaborates with exit code 0 and 20 `sorry` warnings, nothing else; no declaration added, removed or restated, so the one-tactic probe and the `#check` comparison were not repeated.
- Record: the head has the same 5 layers and the same headings as the merge base; no unit changes fingerprint, so no record file is owed. `metadata.toml`: `topic = "math.NT"`, `core = true`, unchanged.
- The pull request's text: "its sentence on KP Cor. 1.5 says what distinguishes `ℚ(√−7)` (no section text changed)" describes this folder's change at this head. Outside the two roadmap folders the pull request changes nothing.
- Filed text: none found.

Overlap check: read RandomGraphs, InfinitaryLogic, ProfiniteProPGroups, and TwoStepNilpotentGaloisGroups of this pull request; the undecorated Rado graph is RandomGraphs' and Tau Ceti's; decorated graphs, groups on `(Ω, f, g)` and the weak Rado conditions are DecoratedRadoGroups'; TwoStepNilpotentGaloisGroups owns only the arithmetic; nothing shared. Two other open pull requests change this roadmap (one of the same author, on how KP is cited); both merge cleanly with this head.

Source independence: changed passages only: 1 passage compared with 1 source (KP Cor. 1.5 and §8.3), none shared (the sentence states two arithmetic facts and the corollary in the roadmap's words); largest share KP, 45 of 47 locators; contents not compared again (the change adds, removes and reorders no layer).
Research link: The headline targets are the group-theoretic half of Koymans–Pagano 2024, who use them to show that the maximal two-step nilpotent quotients of the absolute Galois groups of five imaginary quadratic fields are isomorphic, a negative result in the line of Neukirch–Uchida; rests on the README and on KP §1.
Scope: mainstream mathematics — Koymans–Pagano, Mathematische Zeitschrift 306 (2024), art. 31, Springer, states every headline target and central notion; venue verified from the Crossref record of DOI 10.1007/s00209-023-03424-1, text read as arXiv:2301.10342v1. The pull request's author matches neither author. Rado 1964 and Erdős–Rényi 1963 are background only.

## Filed text

Filed text: none found.

## Not verifiable

- The Math. Z. text of KP (paywall) was not read; Cor. 1.5 was read in arXiv:2301.10342v1, the only arXiv version.
- Whether TwoStepNilpotentGaloisGroups proves what it states is the subject of that folder's own review; here only its statements about `ℚ(√−7)` and the five fields were read.

## Source issues

- none

## For the human reviewers

- The Downstream consumers paragraph names TwoStepNilpotentGaloisGroups, which is not on `main` and is added by this same pull request (`TauCetiRoadmap/TwoStepNilpotentGaloisGroups/`); the sentence is true only if that folder merges with it, so the two folders should be approved together.
