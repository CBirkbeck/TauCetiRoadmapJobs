# Review of QuantumFoundations (pull request #8629 at 506f2c7)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `f80640e`: the folder `TauCetiRoadmap/QuantumFoundations/` is byte for byte what the previous review accepted, so this round read the pull request's title and description against the head. Accepted: no finding. What the description says of this folder (§§8.5 and 8.6 at the end of Layer 8, one sentence in the VonNeumannAlgebras supplier contract, two references) agrees with the head; its account of the pull request's other changes is incomplete, which is one small correction. One format note is carried from the previous review. Nothing is left for a human to decide.

## C01 — The description's "nothing else in those folders changes" is not true of WienerChaosAndMalliavinCalculus, and it does not name the fingerprint-change record

A reader of the description expects each supplier folder to gain one section and the lines listed for it, and nothing outside the roadmap folders. The sentence "`TauCetiRoadmap/WienerChaosAndMalliavinCalculus` (§7.4): new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes" is true of QuantumFoundations and Subfactors as listed, but the head changes more in the third folder: the sentence of its README on what it consumes from StochasticCalculus is rewritten (from "§1.3, Layer 3 and §6.1" to "§1.3, Layer 3, §§5.4, 6.1 and 6.4"), four entries (StochasticCalculus §§3.2, 3.3, 5.4, 6.4) are added to its supplier contract, and one comment line of its `Suggested.lean` is replaced. The pull request also adds `goals/fingerprint-changes/Subfactors-af818cc3.toml`, which the description does not mention, while its validation line says "nothing outside this folder changes except the supplier additions named above".

Text that would be right: "… and `TauCetiRoadmap/WienerChaosAndMalliavinCalculus` (§7.4, at the end of Layer 7, together with the StochasticCalculus sections it uses in the scope sentence and the supplier contract, and one comment line of its `Suggested.lean`)", and in the validation line "… except the supplier additions named above and the fingerprint-change record `goals/fingerprint-changes/Subfactors-af818cc3.toml`".

## N01 — Two Checks use a section that their *Needs:* line treats differently from the statement

Carried unchanged. §8.6's *Needs:* line (line 901) lists §8.2, which only the free-particle Check uses; §8.5's second Check (line 885) uses the `D_fin` of §6.4, which its line does not list. Marking each as used by the Check only would keep §8.6 from being scheduled behind §8.2.

## Deferred findings

- D01 — stands

## Previous findings

- N01 (the previous report had no finding; this was its one format note) — not repaired: line 901 still reads "*Needs:* §8.2; UnboundedOperators §2.5." and line 885 still names "`D_fin` the finite-particle vectors of §6.4"; written again as N01.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| §8.6 effective mass, which the description calls "the energy–momentum relation with the effective mass" | `E(p) = c + ‖p‖²/(2m)` with `m = 2`, `p = 1`; radial profile `E_r(r) = c + r²/(2m)` | `E(1) − E(0) = 1/4`, quotient `1/(2·1/4) = 2 = m`; `E_r″(0) = 1/m = 1/2`, `1/E_r″(0) = 2` | both sides `2`; holds |
| §8.5 Lee–Low–Pines unitary, "takes the total momentum to multiplication by `p`" (description) | `U = e^(ix·P_f)`, `Ψ` in the core | `−i∂_j(U⁻¹Ψ) = U⁻¹(−P_(f,j) − i∂_j)Ψ`, so `P_tot,j = −i∂_j + P_(f,j) ↦ −i∂_j ↦ p_j` under `F_1 ⊗ 1` | holds |

The rows for the untouched statements stand as in the previous review, of `f80640e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.5 | UnboundedOperators §2.3 | yes, "2.3 Strong commutation (UO-B03)" | yes | heading found again on `main`; content as read at `f80640e` |
| §8.5 | UnboundedOperators §2.5 | yes, "2.5 Joint PVM and joint calculus (UO-B04)" | yes | as above |
| §8.5 | UnboundedOperators §6.2 | yes, "6.2 Joint-PVM tensor calculus (UO-F02)" | yes | as above |
| §8.5 | UnboundedOperators §6.3 | yes, "6.3 Tensor spectra and evolution (UO-F03)" | yes | as above |
| §8.5 | VonNeumannAlgebras Layer 1 | yes | yes | as above |
| §8.5 | VonNeumannAlgebras Layer 2 | yes | yes | as above |
| §8.5 | VonNeumannAlgebras V4.0.Fields | yes, the labelled paragraph of Layer 4 | yes | as above |
| §8.6 | UnboundedOperators §2.5 | yes | yes | as above |

- Change since `f80640e`: none in `TauCetiRoadmap/QuantumFoundations/` (empty diff); against the merge base the folder still changes `README.md` only, 42 insertions and 1 line grown at its end, two headings added, no layer removed or retitled, no Lean declaration touched. `metadata.toml` is `math.MP` with no `core` key, unchanged.
- Changes outside the folder: the pull request's eight files all lie in the four roadmap folders it carries or are its fingerprint-change record; none elsewhere.
- Source locators read this round: 0 (no passage changed; no seeded target lies in changed text; the README flags no locator as unverified).
- Cross-roadmap citations resolved this round: 8 headings found again on `main` (table above); library declarations opened: 0 (no Lean statement changed).
- Dependency check: `depcheck: 159 roadmaps, 832 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 2c7145c1eba5`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuantumFoundations/Suggested.lean` gives six `declaration uses sorry` warnings and nothing else. Fingerprints: no unit of this folder changes fingerprint, so there is no record kind to read.
- Pull request text: the title names MathematicalQuantumTheoryDictionary only and the description states the revision of this roadmap; its sentence on this folder agrees with the head; C01 is the one sentence the head contradicts. Overlap: the open revision that also changes this roadmap still merges cleanly and adds no §8.5 or §8.6.
- Filed text: none found.

Overlap check: read UnboundedOperators, VonNeumannAlgebras, RelativisticQuantumFieldTheory and NoncompactQuantumSymmetry (main, and the open revision that also changes this roadmap), and the consumer MathematicalQuantumTheoryDictionary; tensor sums are UnboundedOperators §§6.2–6.3 (cited), the joint PVM UnboundedOperators §2.5 (cited), decomposable fields VonNeumannAlgebras V4.0.Fields (cited); nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage of the folder changed since `f80640e`; the previous comparison (6 passages of §§8.5–8.6 with 2 sources, none shared) stands; arrangement not compared (no layer added, removed or reordered).

Research link: the end theorems are those of Kakutani–Mackey (1944), Alfsen–Shultz (1978, 1998), Iochum–Shultz (1983), Connes (1974) and Uhlhorn (1963); the added §§8.5–8.6 are the fibre-decomposition and effective-mass notions of Dybalski–Spohn (2020) and Brooks–Seiringer (2024) on the polaron. Rests on the README's summary and §1 of the two papers.

Scope: mainstream mathematics — Alfsen–Shultz, Acta Math. 140 (1978); Iochum–Shultz, J. Funct. Anal. 50 (1983) (manifest DOIs); Connes, Ann. Inst. Fourier 24 (1974) (Numdam). Added §§8.5–8.6: Dybalski–Spohn, Ann. Henri Poincaré 21 (2020); Brooks–Seiringer, Publ. Math. IHÉS 140 (2024) (arXiv journal references read). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The printed versions of Dybalski–Spohn and Brooks–Seiringer Part II: only arXiv v1 of each was read (in the previous review), so the section-level locators are assumed unchanged in print.
- Alfsen–Shultz 1978 and 1998, Iochum–Shultz 1983, Davies–Lewis 1970, Łuczak–Podsędkowska 2015 and Gudder–Boyce 1970 are recorded as uncertified; no changed line cites them.

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap folder reported the README and the Lean file of WienerChaosAndMalliavinCalculus as changes that are not supplier additions; that folder is one this pull request carries and has a review of its own, so for the review of this folder it is no outside change (what the description says of it is C01).

## Source issues

- none

## For the human reviewers

- none
