# Review of QuantumFoundations (pull request #8629 at 7f4d15a)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `506f2c7`: the folder `TauCetiRoadmap/QuantumFoundations/` is byte for byte what the previous review accepted, so this round read the pull request's title and description against the head. Accepted: no finding and no small correction. The description's account of the other folders, which the previous review found incomplete, now agrees with the head. One format note is carried from the previous review. Nothing is left for a human to decide.

## N01 — Two Checks use a section that their *Needs:* line treats differently from the statement

Carried unchanged. §8.6's *Needs:* line (line 901) lists §8.2, which only the free-particle Check uses; §8.5's second Check (line 885) uses the `D_fin` of §6.4, which its line does not list. Marking each as used by the Check only would keep §8.6 from being scheduled behind §8.2.

## Deferred findings

- D01 — stands

## Previous findings

- C01 (the previous report had no finding; this was its one small correction) — repaired: the description now reads "the change is to its README only, and its `Suggested.lean` is unchanged" and names "the fingerprint-change record `goals/fingerprint-changes/Subfactors-af818cc3.toml`"; both agree with the head.
- N01 (its one format note) — not repaired: line 901 still reads "*Needs:* §8.2; UnboundedOperators §2.5." and line 885 still names "`D_fin` the finite-particle vectors of §6.4"; written again as N01.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| §8.6 effective mass, which the description calls "the energy–momentum relation with the effective mass" | `E(p) = c + ‖p‖²/(2m)` with `m = 3`, `‖p‖ = 2`; radial profile `E_r(r) = c + r²/6` | `E(p) − E(0) = 4/6 = 2/3`, quotient `4/(2·2/3) = 3 = m`; `E_r″(0) = 1/3`, `1/E_r″(0) = 3` | both sides `3`; holds |
| §8.6 Check, `E(p) = ‖p‖ + ‖p‖²` has `M_eff = 0`, not `1/2` | `‖p‖ = 1/100` and `‖p‖ = 1/10000` | quotient `‖p‖/(2(1 + ‖p‖))` is `1/202` and `1/20002`; profile's `1/E_r″(0) = 1/2` | limit `0 ≠ 1/2`; the Check holds |
| §8.5 Lee–Low–Pines unitary, "the total momentum with the Lee–Low–Pines unitary" (description) | `Ψ = ψ ⊗ g`, `g` a one-particle Schwartz vector, `U = e^(ix·P_f)` | `(UΨ)(x) = ψ(x)g(· + x)`; `−i∂_j(UΨ) = U(−i∂_jψ ⊗ g + ψ ⊗ P_jg)`, so `U P_tot,j U⁻¹ = −i∂_j`, which `F_1 ⊗ 1` takes to `p_j` | holds |

The rows for the untouched statements stand as in the previous review, of `506f2c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.5 | UnboundedOperators §2.3 | yes, "2.3 Strong commutation (UO-B03)" | yes | heading found again on `main`; content as read in the earlier review |
| §8.5 | UnboundedOperators §2.5 | yes, "2.5 Joint PVM and joint calculus (UO-B04)" | yes | as above |
| §8.5 | UnboundedOperators §6.2 | yes, "6.2 Joint-PVM tensor calculus (UO-F02)" | yes | as above |
| §8.5 | UnboundedOperators §6.3 | yes, "6.3 Tensor spectra and evolution (UO-F03)" | yes | as above |
| §8.5 | VonNeumannAlgebras Layer 1 | yes, "Layer 1: Operator topologies and the bicommutant theorem" | yes | as above |
| §8.5 | VonNeumannAlgebras Layer 2 | yes, "Layer 2: Elementary algebra, corners, and tensors" | yes | as above |
| §8.5 | VonNeumannAlgebras V4.0.Fields | yes, the labelled paragraph "V4.0.Fields — Hilbert and operator fields" | yes | as above |
| §8.6 | UnboundedOperators §2.5 | yes | yes | as above |

- Change since `506f2c7`: none in `TauCetiRoadmap/QuantumFoundations/` (empty diff); against the merge base the folder still changes `README.md` only, 42 insertions and 1 line grown at its end (the VonNeumannAlgebras supplier contract), two headings added (§§8.5, 8.6), two references, no layer removed or retitled, no Lean declaration touched. `metadata.toml` is `math.MP` with no `core` key, unchanged.
- Changes outside the folder: the pull request's seven files lie in the four roadmap folders it carries or are its fingerprint-change record; the diff against `main` with those excluded is empty.
- Pull request text, read against the head sentence by sentence: this folder (§§8.5 and 8.6 at the end of Layer 8, one sentence in the VonNeumannAlgebras supplier contract, two references) agrees; Subfactors (§2.7, a consumer entry, one supplier-contract sentence, one reference; 99 insertions, no deletion) agrees; WienerChaosAndMalliavinCalculus (§7.4 and four supplier-contract entries; README only, 54 insertions, no deletion) agrees; the record file is named. MathematicalQuantumTheoryDictionary cites QuantumFoundations §§8.5 and 8.6 from its *Needs:* lines, as the description says.
- Source locators read this round: 0 (no passage changed; no seeded target lies in changed text; the README flags no locator as unverified).
- Cross-roadmap citations resolved this round: 8 (table above), on `main` at `8c4420f`; library declarations opened: 0 (no Lean statement changed).
- Dependency check: `depcheck: 158 roadmaps, 1037 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 2c7145c1eba5`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuantumFoundations/Suggested.lean` gives six `declaration uses sorry` warnings and nothing else. Fingerprints: no unit of this folder changes fingerprint, so there is no record kind to read. Overlap: the open revision that also changes this roadmap still merges cleanly and adds no §8.5 or §8.6.
- Filed text: none found.

Overlap check: read UnboundedOperators, VonNeumannAlgebras, RelativisticQuantumFieldTheory and NoncompactQuantumSymmetry (main, and the open revision that also changes this roadmap), and the consumer MathematicalQuantumTheoryDictionary; tensor sums are UnboundedOperators §§6.2–6.3 (cited), the joint PVM UnboundedOperators §2.5 (cited), decomposable fields VonNeumannAlgebras V4.0.Fields (cited); nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage of the folder changed since `506f2c7`; the earlier comparison (6 passages of §§8.5–8.6 with 2 sources, none shared) stands; arrangement not compared (no layer added, removed or reordered).

Research link: the end theorems are those of Kakutani–Mackey (1944), Alfsen–Shultz (1978, 1998), Iochum–Shultz (1983), Connes (1974) and Uhlhorn (1963); the added §§8.5–8.6 are the fibre-decomposition and effective-mass notions of Dybalski–Spohn (2020) and Brooks–Seiringer (2024) on the polaron. Rests on the README's summary and §1 of the two papers.

Scope: mainstream mathematics — Alfsen–Shultz, Acta Math. 140 (1978); Iochum–Shultz, J. Funct. Anal. 50 (1983) (manifest DOIs); Connes, Ann. Inst. Fourier 24 (1974) (Numdam). Added §§8.5–8.6: Dybalski–Spohn, Ann. Henri Poincaré 21 (2020); Brooks–Seiringer, Publ. Math. IHÉS 140 (2024) (arXiv journal references read). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The printed versions of Dybalski–Spohn and Brooks–Seiringer Part II: only arXiv v1 of each was read (in an earlier review), so the section-level locators are assumed unchanged in print.
- Alfsen–Shultz 1978 and 1998, Iochum–Shultz 1983, Davies–Lewis 1970, Łuczak–Podsędkowska 2015 and Gudder–Boyce 1970 are recorded as uncertified; no changed line cites them.

## Source issues

- none

## For the human reviewers

- none
