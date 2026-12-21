# Review of AutomorphicGaloisRepresentations (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 7 lines changed since `c72263e`. The previous review had no finding, and its two small corrections and its format note are all taken up: the build guide now names §0.7's use of §3.10, §0.7's `*Needs:*` line opens with its own §3.10, and the description's merge-order paragraph names the open pull request that rewrites the same lines. No statement changed. One small correction on untouched text, not blocking; nothing is left for a human to decide.

## C01 — Untouched text: the Layer 3 Dependencies paragraph lists three suppliers' sections without a section sign

`README.md`, `### Dependencies` of Layer 3 (line 1998), unchanged from `main`: "HilbertModularVarietiesAndShimuraCurves R18.2, R18.4–R18.5; GL2AutomorphicRepresentationsAndTransfer R16.3, R17.3–R17.5; … AutomorphicGaloisRepresentationsPartII AG2.0 and AG2.P". After a roadmap's bare name, the ids after the first (`R18.4`, `R17.3`, `AG2.P`) carry no sign of their own, and the tools that build the merge order from these paragraphs may read them as this roadmap's own and drop the supplier edge. The sections themselves exist and are cited correctly on the `*Needs:*` lines of Layer 3. Writing "HilbertModularVarietiesAndShimuraCurves §§R18.2, R18.4–R18.5", "GL2AutomorphicRepresentationsAndTransfer §§R16.3, R17.3–R17.5" and "AutomorphicGaloisRepresentationsPartII §§AG2.0 and AG2.P" removes the doubt.

## Previous findings

- none: the previous report (of `c72263e`) had no finding. Its C01 is repaired (line 90: "Prerequisites generally point to earlier sections. The tensor identification in §0.7 uses the Hilbert attachment of §3.10."); its C02 is repaired (the description's merge-order paragraph now names #7288 and the edges §0.7 → §3.10 and §4.2 → §§0.7, 3.10 to carry forward); its N01 is repaired (line 1169: "*Needs:* §3.10 (the tensor identification); ShimuraVarieties …"). No repair introduced a new problem.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.7 | ShimuraVarieties Layers 1–4 and §§8.18–8.23 | yes (headings at this head) | yes: complex tower, canonical models, minimal compactification for the `B=M₂` branch | item unchanged; line reordered |
| §0.7 | PELModuli M0–M4 | yes (Layer M0 and following) | yes | item unchanged |
| §0.7 | HilbertModularVarietiesAndShimuraCurves §R18.1.7 | yes ("Quaternionic PEL bridge instance") | yes: the auxiliary PEL comparison | item unchanged |
| §0.7 | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5, F.6, F.7, F.8 | yes (headings F.4.0, F.4.6, F.5–F.8) | yes | item unchanged |
| §0.7 | LefschetzPencilsAndVanishingCycles LPV.0–LPV.2 | yes (Layers LPV.0, LPV.1, LPV.2) | yes: nearby cycles, monodromy operator | item unchanged |
| §0.7 | DeligneWeightsAndPurity §§4.3, 7.15 | yes (both headings at this head) | yes: Weil theorem, purity for proper smooth varieties | item unchanged; this pull request's change to that folder is elsewhere (near its line 2910) |
| §0.7 | ArithmeticGaloisRepresentations §2.6 | yes ("Monodromy filtration and purity") | yes | the trailing own-section item moved off this entry |

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.7 → §3.10 edge (changed `*Needs:*` line and build guide) | needs of §3.10 read; section check | §3.10 needs §§3.7, 3.3a and suppliers, neither §0.7 nor §4.2; `sections: 0 finding(s)` | no cycle; §3.10 constructs `ρ_{π,λ}`, which the tensor comparison of §0.7 names | none |
| §0.7 Check, product of two elliptic `H¹` factors | good reduction, `q=3`, `E=11a1` twice | `|α|=|β|=√3`; `|αβ|=3=q^{2/2}` | weight 2, as the Check says | none |
| §0.7 tensor comparison against §3.10's polynomial | parallel weight 2 (`w=0`), `F=ℚ`-shaped instance 11a1, `p=3` | `X²+X+3`: disc `−11<0`, roots of modulus `√3`; tensor of two such has modulus `3=q` | matches degree-two cohomology weight | none |
| §3.10 Check, `π_Δ` at 2 | `t₂=−24`, `s₂=2¹⁰` | `X²+24X+2048`; `24²=576<8192`; root modulus `2^{11/2}=q^{(w+1)/2}`, `w=10` | agrees with §4.2's bound | none |
| §0.7 Check, split multiplicative factor | Tate curve `H¹`, tensor with a second factor | `N≠0` on `H¹`; `N⊗1+1⊗N≠0` on the tensor | monodromy retained, as stated | none |

The rows for untouched statements stand as in the previous review, of `c72263e`.

- Source locators checked against the text: none new (the diff changes one sentence of the build guide and the order of one `*Needs:*` line; no locator is added or changed; no seeded-sample target lies in the changed lines).
- Library declarations opened: none (no Lean and no library citation changed).
- Cross-roadmap citations resolved: 7 (the rows above, headings read at this head).
- Dependency check: `depcheck: 64 roadmaps, 252 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7`. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicGaloisRepresentations/Suggested.lean`: one warning, `declaration uses sorry` (line 89), no error. The file is unchanged since the merge base.
- Record: 0 headings and 0 Lean declarations removed, added or restated; no layer removed, retitled or added. `metadata.toml` has `core = true`.
- Pull request text: the bullet on this roadmap ("§4.2 needs §0.7, and §0.7 needs §3.10 for the tensor identification. Remove the negative reference to §4.2") agrees with the head; the merge-order paragraph names #7288, whose head still conflicts with this one in this README (the build-guide sentence and the `*Needs:*` lines of §§0.7 and 4.2), as that paragraph says.

Overlap check: the diff adds no section, target or object, so nothing new can be shared; PadicFamilies, ClassicalSerreModularity, PotentialModularityAndCompatibleSystems, SerreWeightAndLevelOptimisation and AlgebraicModularFormsAndSerreWeights were not re-read for scope. One other open pull request ("Tighten up crystalline-period citations") changes this README and conflicts with this head; the description states the order. The conflicts reported with two further open pull requests lie in other folders.

Source independence: changed passages only; 2 changed passages (one sentence of the build guide, one reordered `*Needs:*` item) compared with 0 sources, none shared; largest share of locators not recounted and contents not compared, since the diff adds, removes or reorders no layer.

Research link: the layers build the Galois representations of Hilbert modular forms and their local–global compatibility, irreducibility and Ramanujan bounds, as in Carayol (1986), Saito (2009), Blasius (2006) and Skinner (2009); this rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources as the README gives them include Carayol, Ann. Sci. École Norm. Sup. (4) 19 (1986), venue read from the Numdam article identifier and the printed running heads; other venues not re-verified in this review of a change.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, because the head conflicts with the branch it merges into, so there is no merge to check. The kinds the pull request's record gives were not checked.
- Skinner, Remark, p. 256 (cited in §3.14): the text is not in the sources cache; the statement it supports is unchanged since the previous review.

## Source issues

- none

## For the human reviewers

- none
