# Review of TightBindingCoherenceConstant (pull request #5259 at dda5e32)

**Verdict:** accepted

**Summary.** Accepted: the two sentences that pointed to the roadmap `OpenTightBindingChain`, which is neither on main nor an open pull request, now describe the object itself, the open tight-binding chain `-t A(P_d)`, and that is the Hamiltonian the consumer's Layer 5 works on. Nothing else changed; the folder elaborates with `sorry` as its only warning, and the description still agrees with the head. There is no finding, no small correction and no format note. The questions for the human reviewers (scope, the Apache-2.0 reuse) stand.

## Previous findings

The previous report had no finding (R); its one small correction is accounted for here.

- C01 — repaired: README lines 5 and 74 now read "the open tight-binding chain `-t A(P_d)`" and "which works on the open tight-binding chain `-t A(P_d)`"; no line of the folder names `OpenTightBindingChain`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary and scope: Layer 5 of TightBindingAlphaModel works on the chain `-t A(P_d)` (lines 5, 74) | the consumer's Conventions at its open head; `d = 4` | consumer: `openHamiltonianC t d` complexifies `-t • openChainAdj d`; its §5 has `H\|1⟩ = −t λ₁(P_d)\|1⟩`, `⟨1\|H\|1⟩ = −φ t` at `d = 4`, with `λ₁(P_4) = 2cos(π/5) = 1.618034` | agrees | none |
| §2.1 reading of `chainSpectralGap` on `-t A(P_N)`, `t > 0` (line 45, same object as the changed text) | `N = 2, 4` | lowest energies `−t, +t` (gap `2t`; formula `2.000000`); `−φt, −(φ−1)t` (gap `t`; formula `1.000000`) | agrees | none |
| §1.1 values of `C_N(d)²` (cited by the changed Summary paragraph) | `d = 2, 3, 4, 5` | `1, 1, 1.017029, 1.037037`; `(99 − 42√5)/5 = 1.017029` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `6682c91`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary (line 5) | TightBindingAlphaModel Layer 5 (consumer pointer, open head) | yes | yes: Robertson relation in the fundamental mode and the maximal-current identities, on `H = -t • openChainAdj d` | not a supplier citation |
| Scope and ownership (line 74) | TightBindingAlphaModel Layer 5 (consumer pointer, open head) | yes | yes, as above | that roadmap still names `OpenTightBindingChain` for its chain; this README no longer does |
| Summary (line 5) | GraphSpectra (Tau Ceti `SimpleGraph.adjSpectrum_pathGraph`) | yes, on main and at the pin | yes | unchanged by the diff |

- The diff since `6682c91` is 2 lines replaced in `README.md` (lines 5 and 74); nothing changed outside the folder, and the pull request changes no other folder.
- Cross-roadmap citations resolved: 2 (TightBindingAlphaModel Layer 5 at its open head; GraphSpectra on main); none found nowhere.
- Description read against the head: it adds the folder (not on main; 33 declarations, 15 headings added), names both layers' statements as the head has them and one supplier; the change touches nothing it describes.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and nothing else; no `set_option`, no sorried data.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read TightBindingAlphaModel (the only close roadmap, open); `theta`, `coherenceConstantSq`, `chainSpectralGap` and the mass constant are owned here and cited there as the supplier's; nothing else shared.
- Source independence: changed passages only; 2 passages compared with 1 source (physlib's `MaxCurrentState` files, as read in the previous reviews), none shared (each is a five-word description of an object); largest share physlib, 4 of 5 source lines; no layer added, removed or reordered, so the arrangement was not compared again. Brouwer–Haemers could not be read.
- Research link: none found in refereed literature. The constant is the uncertainty ratio of the maximal-current state of the open tight-binding chain as formalised in physlib (Nava-Hernandez, 2026); the path spectrum is Brouwer–Haemers (2012) §1.4.4. Rests on the README's sources and the physlib files read.

## Not verifiable

- Brouwer–Haemers, *Spectra of Graphs*, §1.4.4, p. 9: paywalled, no legal copy obtained; the fact cited is the Tau Ceti theorem `SimpleGraph.adjSpectrum_pathGraph`, opened in the previous review.
- The description's sentence that Tau Ceti pull requests #54296 and #55909 implement Layers 1–2: their content was not read, and the pinned Tau Ceti has none of these declarations.

Automatic checks set aside as false positives: the README's backticked `mandelstamTammRatio_maxCurrentState` was read as a declaration this roadmap claims, because it begins with the roadmap's own `mandelstamTammRatio`; it is a physlib lemma, cited as a source in §2.4 and the references.

## Source issues

- none

## For the human reviewers

- **Scope.** The only sources for the constant are six files of physlib's `PhyslibAlpha/` by one author (2026); no refereed text stating the results on `C_N(d)` was found. Its named consumer is the open roadmap `TightBindingAlphaModel`, by the same author.
- **Scope.** That consumer cites `OpenTightBindingChain`, `StaggeredMassBipartiteLattices` and `LatticeTransferMatrixZ2Gauge` as suppliers; their pull requests (#5258, #5260, #5261) are closed without merging.
- **Licence.** `Suggested.lean` follows physlib (Apache-2.0) lemma for lemma with other names; `coherenceConstantSq` has the same right-hand side as `uncertaintyRatio_sq_eq` (`MaxCurrentState/Variances.lean`), and `mandelstamTammRatio` shares its name with `Current/MandelstamTamm.lean`.
- **Not tested.** Brouwer–Haemers §1.4.4 was not read (paywalled); it carries one of the five source lines, so the wording and arrangement checks ran against physlib only.
