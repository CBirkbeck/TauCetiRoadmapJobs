# Review of MathematicalQuantumTheoryDictionary (pull request #8629 at 506f2c7)
**Verdict:** accepted

**Summary.** Accepted for a human's final approval: there is no finding. This is an incremental re-review of the 43 lines changed since `f80640e`; the six small corrections of the previous review are repaired, and the new sentence on the agreement of the Pimsner–Popa and Kosaki indices (4.5, used in 4.9) was read in Baillet–Denizeau–Havet and holds as stated. One small correction and one format note remain, neither blocking: the description says that nothing but new sections changes in the supplier folders, while the head also rewrites a scope sentence and a Lean comment of WienerChaosAndMalliavinCalculus; and the deprecated `fourierCoeff` is still named. Nothing is left for a human to decide.

## C01 — The description says that nothing but §7.4 changes in WienerChaosAndMalliavinCalculus, while the head also rewrites one of its existing sentences, adds five entries to its supplier list and changes a comment of its Lean file

A reader of the description expects the three supplier folders to gain sections and list lines and to lose or alter nothing. Its paragraph on supplier additions ends: "`TauCetiRoadmap/WienerChaosAndMalliavinCalculus` (§7.4): new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes." At this head the pull request also

- replaces an existing sentence of that README's scope paragraph, "This roadmap consumes §1.3, Layer 3 and §6.1, and only in Layer 7", by one that names §§5.4, 6.1 and 6.4 (the sentence would be false beside §7.4 otherwise, so the new wording is the true one, but it is a change to old text and not an addition);
- adds five entries (StochasticCalculus §§3.2, 3.3, 5.4 and 6.4 for §7.4) to that README's list of what it takes from StochasticCalculus;
- replaces the section comment "Supplier names used in the README" of `TauCetiRoadmap/WienerChaosAndMalliavinCalculus/Suggested.lean` by a plain comment;
- adds the record `goals/fingerprint-changes/Subfactors-af818cc3.toml`, which classifies the change to the Subfactors supplier contract as `strengthened`.

Text that would be right: "`TauCetiRoadmap/WienerChaosAndMalliavinCalculus` (§7.4, at the end of Layer 7, together with the entries for StochasticCalculus §§3.2, 3.3, 5.4 and 6.4 in its supplier contract; its scope sentence on what it consumes from StochasticCalculus is reworded to name §§5.4 and 6.4, and one comment of its `Suggested.lean` changes). The pull request also adds the fingerprint-change record for Subfactors." Whether an existing sentence of that roadmap may be reworded in this pull request is for the review of that folder; here only the description is at issue.

## N01 — `fourierCoeff` is a deprecated alias at the pinned Mathlib

The needs line of 5.2 (line 1012) and the Mathlib supplier contracts (line 1397) name `fourierCoeff`; at the pin it is a deprecated alias of `AddCircle.fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean`). Name `AddCircle.fourierCoeff`. Raised in the two previous reviews; unchanged.

## Previous findings

The previous review, of `f80640e`, had no finding (P1 or P2); its small corrections and its format note are accounted for here.

- C01 — repaired: the Summary now reads "a dictionary of the core of that vocabulary", and the scope section names what is left out, with Gui, §1.2, Theorem II, and Bauerschmidt–Crawford–Helmuth, §1.1, (1.1), both read.
- C02 — repaired: 6.3 now says that Lieb–Solovej, (1), and Nicola–Riccardi–Tilli, (1.1), "state the entropy and the inequality for `S_Φ` itself, against Haar probability", with the qubit value `1/4`.
- C03 — repaired: the Conventions point to "(3.1)", whose third API bullet holds the statement; 7.1 cites Bauerschmidt–Brydges–Slade, §11.3.2, alone for the degree-zero part.
- C04 — repaired: the description now ends "nothing outside this folder changes except the supplier additions named above"; what those additions are is misdescribed for one folder (C01 of this report).
- C05 — repaired: the description names SegalBargmannSpaceAndCoherentStates (#3282) as the one open prerequisite, in the prose and in the list of open suppliers.
- C06 — repaired: 4.5 states that the two indices agree "when `N` is an infinite factor and `M` acts on a separable Hilbert space", with locators read (below), and 4.9 says why its inclusions are of that kind.
- N01 — not repaired: `fourierCoeff` stands in 5.2 and in the supplier contracts; kept as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.5, agreement of the two indices (new sentence) | `N` infinite, `M = N ⊗ M₂`, `E = id ⊗ tr`; `ℂ ⊂ M₂`; `Ind(E) = ∞` | Kosaki `4`; Bell projection `p`: `E(p) = 1/4`, so `λ ≤ 1/4`, and `4E − id ≥ 0` gives `λ = 1/4`; finite case `λ = 1/2 ≠ 1/4`; `λ > 0` forces finite index | holds; the hypothesis "infinite" is needed | none |
| 4.5, the source of that sentence | BDH Théorème 3.5 a), Remarque 3.8, Propositions 3.22, 3.28 | `inf{K : K·E − id c.p.} = ‖Ind(E)‖`; weakly finite ⇒ one-vector basis ⇒ finite; projection `q` with `E(q) = Ind(E)⁻¹` for scalar index | supports the sentence | none |
| 4.9, the μ-index is that of Kawahigashi–Longo–Müger (new paragraph) | net of type III factors; trivial net | factor `A(E) ⊇ A(I₁)` of type III: `1 ∼ p < 1` in `A(I₁)`, so `A(E)` infinite, `H₀` separable (4.2); `ℂ ⊆ ℂ`: `λ = 1`, `Ind = 1` | holds | none |
| 4.5 index law, against the changed Subfactors §2.7 | `Ind(E₁) = 4`, `Ind(E₂) = ∞`; `Ind = 1`, `1` | §2.7 sends `1` to `c₁c₂` with `c·∞ = ∞`: `∞`; `1` | the cited section states what 4.5 uses | none |
| 6.3 Wehrl normalisation (changed sentence; sample) | qubit `N = 2`, `M = 1` | `u` uniform on `[0,1]`: `∫₀¹(−t log t)dt = 1/4`; README's `dim H_M = 2` times it: `1/2` | holds; LS (1) and NRT (1.1) integrate against normalised Haar measure | none |
| Conventions pointer to 3.1 | symmetric integrand | `∫∫_(s<t) = I_T/2`, third API bullet of 3.1 | pointer right | none |
| 7.1 attribution (changed) | BBS §11.3.2 | degree-zero part named there; body and soul are the roadmap's names | holds | none |
| Summary and scope (changed) | Gui Theorem II; BCH (1.1) | hypotheses on energy-bounded intertwining operators with the strong intertwining property; forest measure with weights `β`, `h` | the text now says both are outside | none |
| References, Baillet–Denizeau–Havet | source header | Compositio Math. 66 no. 2 (1988), from p. 199 | holds | none |

The rows for untouched statements stand as in the previous review, of `f80640e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | Subfactors §§2.5 and 2.7 | yes, at this head | yes | inverse weight with no trace; `(E₁ ⊗ E₂)⁻¹ = E₁⁻¹ ⊗ E₂⁻¹`, scalar values multiply with `c·∞ = ∞` |
| 4.5 | VonNeumannAlgebras §§11.2 and 11.4 | yes, on main | yes | tensor products of weights; operator-valued weights and spatial derivatives |
| 7.1 | SymplecticFieldTheory §0.3 | yes, on main | yes | the free supercommutative algebra, for comparison |

- Source locators checked against the text: 9 (BDH88 Théorème 3.5, Remarque 3.8, Propositions 3.22 and 3.28; Gui26 §1.2, Theorem II; BauerschmidtCrawfordHelmuth24 §1.1, (1.1); NicolaRiccardiTilli26 (1.1) and Theorem 1.1; LiebSolovej16 (1)); the seeded sample falls in the changed text at 6.3 and 4.9 only.
- Library declarations opened at the pin: `AddCircle.fourierCoeff` and its deprecated alias `fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean`).
- Cross-roadmap citations resolved: the 3 rows above; sections 4.9 and 6.3 cite this roadmap and Mathlib only.
- Automatic checks, rerun at this head: the dependency check prints `depcheck: 158 roadmaps, 826 edges, 0 problem(s)`; the section check prints `0 finding(s)`, with SegalBargmannSpaceAndCoherentStates read at its open head; no supplier gap. The one check that failed concerns old lines changed in WienerChaosAndMalliavinCalculus: it is real and is C01.
- Elaboration: `Suggested.lean`, unchanged since `f80640e`, elaborates with its five `sorry` warnings and nothing else.
- Outside the four roadmap folders and the fingerprint-change record the pull request changes nothing. No unit of this folder changes fingerprint.
- Filed text: one section's changed passages compared (the Wehrl entropy of the filed Layer 3, board issue 41469: the normalisation and the qubit value `1/2` are as filed), with the μ-index as filed (the minimal Jones–Kosaki index); departures: none.
- `metadata.toml` is unchanged: `topic = "math.MP"`, no `core` key.

Overlap check: read Subfactors, QuantumFoundations, RelativisticQuantumFieldTheory, HartreeFockTheory, ConstructiveQuantumFieldTheory, as in the previous review; nothing shared, and the change adds no object.

Source independence: changed passages only; 6 passages compared with 5 sources (BDH88, Gui26, BauerschmidtCrawfordHelmuth24, NicolaRiccardiTilli26, LiebSolovej16), none shared; the change adds, removes and reorders no layer, so the arrangement stands as compared in the previous review (largest share CKLW18: independent).

Research link: Layers 1–3 hold the notions in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula and Sellke (2024) the almost-quartic bound; Layers 4–5 those of Kawahigashi–Longo–Müger (2001), Carpi–Kawahigashi–Longo–Weiner (2018) and Gui (2026); Layer 6 those of Nicola–Riccardi–Tilli (2026); Layer 7 those of Bauerschmidt–Crawford–Helmuth (2024). From the README and those sources, read.

Scope: mainstream mathematics — mathematical physics with theorems: Brooks–Seiringer, Comm. Math. Phys. 404 (2023) and Publ. Math. IHÉS (2024); Bley–Thomas, Comm. Math. Phys. 350 (2017); Kawahigashi–Longo–Müger, Comm. Math. Phys. 219 (2001); Carpi–Kawahigashi–Longo–Weiner, Mem. AMS 254 (2018); venues read in Brooks's, Gui's and Sellke's bibliographies; no cited author is the pull request's author.

## Not verifiable

- Kosaki's paper was not opened: that Baillet–Denizeau–Havet's index is Kosaki's on factors was read in their text after Remarque 3.8, not in Kosaki's.
- Kawahigashi–Longo–Müger's own reference for their index (Longo's survey) was not opened; their §2 definition through the best constant was read in the previous review.

## Source issues

- **Gap** in BDH88 at Remarque 3.8, printed p. 223: the source says the two norms coincide whenever `N` is properly infinite, referring to Proposition 3.28; it should carry the separability hypothesis of Propositions 3.22 and 3.28; affects nothing.

## For the human reviewers

- none
