# Review of DecoratedRadoGroups (pull request #7666 at f025a58)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `8c9484b`. The one changed sentence, in the Downstream consumers paragraph, now names TwoStepNilpotentGaloisGroups (added by the same pull request) as the roadmap that applies Layer 5; it was checked against that roadmap's README at this head and is true, and no statement, section, target, source or Lean declaration changes. Accepted, with no finding and no small correction; one format note on untouched text, not blocking, and one fact for the human reviewers.

## N01 — Untouched text: `README.md`, Downstream consumers, "is distinguished" does not say from what

The second sentence of the paragraph (line 716) reads "`ℚ(√−7)` meets the others at every `ℓ` and is distinguished (KP Cor. 1.5)". The content is right (only "2 inert" fails for `ℚ(√−7)`); it would spare the reader a lookup to say "… and its group `G²_{ℚ(√−7)}` is isomorphic to none of those of the five fields below (KP Cor. 1.5)", as the Summary of TwoStepNilpotentGaloisGroups already does. This sentence is not part of the change; it is a remark for a separate pull request.

## Previous findings

The previous review, of the pull request that added this roadmap, accepted it with no finding; there is nothing to repair. Its format note is N01 above (the sentence is untouched), and its question on two attributions to the printed version of KP (5.2 and 5.10) concerns untouched text that this change does not affect.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Downstream consumers, first sentence (changed): TwoStepNilpotentGaloisGroups applies Layer 5 | that README's `*Needs:*` lines and its "From DecoratedRadoGroups" contracts | cites §§5.2, 5.3, 5.5, 5.7, 5.8, 5.9, 5.10 (its 1.3, 1.4, 1.6, 1.7, 2.6, 2.8, 2.9), and also §§1.2, 1.4, 4.3–4.5; every cited heading exists here | true; "applies Layer 5" names the main use, not the only one | none |
| Same sentence: `G_K^2(ℓ)` weakly Rado under the conditions of KP Thm. 1.2 | consumer's Summary, 1.6 (odd `ℓ`), 2.8 (`ℓ = 2`); `ℚ(√−3)` at `ℓ = 3` | consumer: class number prime to `ℓ`, `2` inert at `ℓ = 2`, `K ⊗ ℚ₃ ≇ ℚ₃(ζ₃)` at `ℓ = 3`; same three conditions (`Cl(K)[ℓ] = 0` iff `ℓ ∤ h`); `ℚ(√−3)` excluded at `3` on both sides | the two READMEs agree | none |
| Last sentence (cited by the change): with 5.9, the five fields `p = 11, 19, 43, 67, 163` | each `p` at `ℓ = 2`, `3` and `ℓ ∤ 6` | `h = 1`; `p ≡ 3 mod 8` for all five, so `2` inert; `−p mod 3 = 1, 2, 2, 2, 2`, so `3` unramified and `K ⊗ ℚ₃ ≠ ℚ₃(√−3)` | all five admissible at every `ℓ`; matches the consumer's 3.2 | none |
| `ℚ(√−7)` (untouched, same paragraph) | `ℓ = 2`, `3` | `h = 1`; `−7 ≡ 1 mod 8`, `2` splits; `−7 ≡ 2 mod 3`, inert | only "2 inert" fails, as the sentence says | N01 |

The rows for the untouched statements stand as in the reviews of the pull request that added the roadmap.

- Source locators checked against the text: none opened again; the changed sentence adds no locator (its "KP (§§6–8)", "KP Thm. 1.2" and "KP Cor. 1.5" stood at the merge base and were read against arXiv:2301.10342v1 in the previous review). The sampled sections lie in untouched text.
- Cross-roadmap citations resolved: the changed sentence names one roadmap, TwoStepNilpotentGaloisGroups, as a consumer; its README at this head was read (Summary, 1.6, 1.7, 2.8, 2.9, Scope and ownership, "From DecoratedRadoGroups"), 16 lines citing this roadmap, every cited section id found here. No `*Needs:*` line or Dependencies paragraph of this roadmap changes, so there is no supplier citation to tabulate.
- Dependency check: `depcheck: 69 roadmaps, 252 edges, 0 problem(s)`, no UPWARD or CYCLE line (the consumer is named only under Downstream consumers and is no supplier). Section check: `sections: 0 finding(s) against 8c9484b1fba1`. Citation signs: 0 problems.
- Elaboration: `Suggested.lean` (unchanged) elaborates with exit code 0 and 20 `sorry` warnings, nothing else; no declaration added, removed or restated, so the one-tactic probe and the `#check` comparison were not repeated.
- Record: the README at the merge base and at the head have the same 5 layers and the same headings; no layer, item or section tag is removed or renamed. No unit changes fingerprint, so no record file is needed.
- The pull request's text: "DecoratedRadoGroups' *Downstream consumers* now names this roadmap (no section text changed)" describes this folder's change exactly. Outside the two roadmap folders the pull request changes nothing.
- `metadata.toml`: `topic = "math.NT"`, `core = true`, unchanged.
- Filed text: none found.

Overlap check: read RandomGraphs, InfinitaryLogic (completed), StructuralRamseyAndTopologicalDynamics, ProfiniteProPGroups (completed), and TwoStepNilpotentGaloisGroups of this pull request; the undecorated Rado graph is RandomGraphs' and Tau Ceti's; decorated graphs, groups on `(Ω, f, g)` and the weak Rado conditions are DecoratedRadoGroups', and TwoStepNilpotentGaloisGroups says so in its scope and owns only the arithmetic; nothing shared.

Source independence: changed passages only: 1 passage compared with 1 source (KP, as read in the previous review), none shared: the new words are a roadmap's name; largest share KP, 45 of 47 locators; contents not compared again (the change adds, removes and reorders no layer).
Research link: The headline targets are the group-theoretic half of Koymans–Pagano 2024, who use them to show that the maximal two-step nilpotent quotients of the absolute Galois groups of five imaginary quadratic fields are isomorphic, a negative result in the line of Neukirch–Uchida; rests on the README and on KP §1.
Scope: mainstream mathematics — Koymans–Pagano, Mathematische Zeitschrift 306 (2024), art. 31, Springer, states every headline target and central notion; venue verified from the Crossref record of DOI 10.1007/s00209-023-03424-1, text read as arXiv:2301.10342v1. The pull request's author matches neither author. Rado 1964 and Erdős–Rényi 1963 are background only.

## Filed text

Filed text: none found.

## Not verifiable

- KP was not opened again in this review: the changed sentence adds no locator, and the locators beside it were read against arXiv:2301.10342v1 in the previous review. The Math. Z. text, its page numbers and its footnotes remain unread (paywall).
- Whether TwoStepNilpotentGaloisGroups proves what it states (that `G_K^2(ℓ)` is weakly Rado) is the subject of that folder's own review; here only its statements and its citations of this roadmap were read.

## Source issues

- none

## For the human reviewers

- The changed sentence names TwoStepNilpotentGaloisGroups, which is not on `main` and is added by this same pull request (`TauCetiRoadmap/TwoStepNilpotentGaloisGroups/`); the sentence is true only if that folder merges with it, so the two folders should be approved together.
