# Review of EntropyProfilesAndGaussianModelsPartII (pull request #7129 at 25ecefc)
**Verdict:** accepted

**Summary.** Accepted: no findings. This is an incremental re-review of the 16 lines changed in the module docstring of `Suggested.lean`, and of the pull request's title and description as they stand now. The three small corrections of the previous review are repaired: the docstring now names the base notions it formalises from prose, each with a section of the base that does define it, and the description agrees with the head. Two format notes of the previous review are not taken up and are repeated; neither blocks. One licence question remains for the human reviewers.

## N01 — 11.2(b) could cite the Tau Ceti lemma that does its first step

Not changed since the previous review. `IsFoelner.tendsto_card_smul_symmDiff_div_card` (`TauCeti/GroupTheory/Amenable/Foelner.lean`) turns a counting-measure Følner family of finite sets into real cardinality ratios tending to 0, the first step of the route of 11.2(b). Would you cite it there and under From Tau Ceti?

## N02 — `Alphabet.IsSeedModel.exists_of_countable` does not apply to the mixed alphabet without an instance supplied by hand

Not changed since the previous review. Instance search does not unfold `Alphabet.mixed`, so `Countable Alphabet.mixed.Coord` is not found, and the step of the existence chain from the binary to the mixed alphabet needs `inferInstanceAs (Countable (ℕ × ℕ))` first. A sentence in the theorem's docstring, or the two instances for `Alphabet.binary` and `Alphabet.mixed`, would save the next reader the search.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: the description now says "Planned roadmaps use it" and "For weighted sums of one law's copies, the central limit theorem extends Tau Ceti's Lindeberg–Feller theorem to quadratic-growth test functions", as the README's Downstream consumers and 1.2 do.
- C02 — repaired: the description lists the five open suppliers and the three on main, and says the others are "planned roadmaps or neighbours named for comparison, not prerequisites"; the list equals the README's eight `From TauCetiRoadmap.…` subsections.
- C03 — repaired: the docstring lists the base's prose-only notions by section (1.1, 2.1, 4.1, 4.2, 4.6, 8.1–8.4, 9.1, 10.2); all 25 declarations without a companion are covered, and each section defines what is attributed to it.
- N01 — not repaired: no citation of `IsFoelner.tendsto_card_smul_symmDiff_div_card` in 11.2 or under From Tau Ceti. Repeated above as N01.
- N02 — not repaired: no `Countable` instance for `Alphabet.mixed` and no sentence in the docstring. Repeated above as N02.

## Verified sound

| statement | instances tried | values computed (left / right) | result |
| --- | --- | --- | --- |
| docstring: row allocations and E(v, w) "(8.2)" against `IsRowAllocationOf`, `allocationEntropy` | v = (1 1), w = (1/2 1/2); v = (2), w = (1); v = (0) | E = 2·negMulLog(1/2) = log 2 = log(1+1); E = log 2 + 0 = log 2; no allocation (w = 0, row sum 0 ≠ 1) | Lean body is the base's 8.2; Gibbs bound attained at w = abs(v)/Σ abs(v) |
| docstring: binary and mixed alphabets "(1.1)" against `Alphabet.binary`, `Alphabet.mixed` | (0, b), (1, b) | sizes 0 + 2 = 2 and 1 + 2 = 3; base 1.1 Check: s(0, b) = 2, s(1, b) = 3 | agree |
| docstring: count of prose-only base notions | declaration names here against the base's companion file at its head ab2688a | 37 names shared with that file (bodies compared in the previous review); 25 base notions here with no companion; the docstring's list covers 25 of 25 | docstring accurate |
| docstring: section numbers | base README at ab2688a | 𝒢 in 2.1; finitely supported, nonnegative in 4.1; one-step, transport, lift, Σ_j in 4.2; block copies 4.6; Q-admissible, blocks, column scaling 8.1; CA 8.3; PD, unit, scale, pair, GF 8.4; icr_F 9.1; quadrant ranks 10.2 | every locator right |

The rows of the previous review for the statements the change does not touch stand as in the previous review, of `359863a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| module docstring of `Suggested.lean` | EntropyProfilesAndGaussianModels 1.1 | yes | yes | binary and mixed alphabets |
| module docstring | EntropyProfilesAndGaussianModels 2.1 | yes | yes | renaming group 𝒢 |
| module docstring | EntropyProfilesAndGaussianModels 4.1 | yes | yes | finitely supported, nonnegative |
| module docstring | EntropyProfilesAndGaussianModels 4.2 | yes | yes | one-step paths, transport, lifts, finite sums |
| module docstring | EntropyProfilesAndGaussianModels 4.6 | yes | yes | block-copy data, pow_c |
| module docstring | EntropyProfilesAndGaussianModels 8.1 | yes | yes | column functionals, Q-admissibility, block systems, column scaling |
| module docstring | EntropyProfilesAndGaussianModels 8.2 | yes | yes | row allocations, E(v, w) |
| module docstring | EntropyProfilesAndGaussianModels 8.3, 8.4 | yes | yes | CA in 8.3; PD, GF with unit, scale, pair in 8.4 |
| module docstring | EntropyProfilesAndGaussianModels 9.1 | yes | yes | icr_F |
| module docstring | EntropyProfilesAndGaussianModels 10.2 | yes | yes | Gaussian quadrant ranks |
| module docstring | ContinuousRankLatticesAndFiltrations 9.4, 12.5, 12.1 | yes | yes | unchanged text, as in the previous review |
| module docstring | RealisationOfMatrixRankFunctionals 2.1 | yes | yes | unchanged text, as in the previous review |

- Source locators checked against the text: none in the changed passage (it cites no source); the seeded sample does not fall in it. The sample stands as read at `359863a`.
- Library declarations opened at the pins: none new; the changed passage names no library declaration.
- Cross-roadmap citations resolved: the 12 rows above, at the suppliers' present open heads.
- Title and description read against the head: the supplier list (five open, three on main) equals the README's supplier contracts; each named supplier's status confirmed; the four headline paragraphs agree with the README's Summary; the folder's three files and "adds a roadmap" agree with the change.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 9 `sorry` warnings and nothing else. The change is in a comment, so no signature changed.
- Dependency check: `depcheck: 40 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line; nothing changed outside the folder.

Overlap check: read EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII (open), ChannelCoding, EntropyAndSourceCoding (main); the change adds no object, and the result of the previous review stands: the closed-system realisation and scalar laws from dense generation (6.1–6.5) are owned by this roadmap; nothing else shared.

Source independence: changed passages only: 1 passage (the docstring's list of notions) compared with the base roadmap's prose it summarises and with no source, none shared; largest share AAC26, 100 of 100 file locators, as in the previous review; the arrangement was not compared again, since the change adds, removes and reorders no layer.

Research link: the headline targets are the Gaussian-model chain, representation theorem and rigidity of the Alpöge–Anonymous–Claude Lean development (AAC26, 2026, project 11-abc-roth-subspace-class-groups; read in GM/GaussianGeometry.lean, SRI/SubEqApp.lean, SRI/IdealBound.lean), on which its arithmetic Gaussian geometries rest; Layer 1 is a corollary of Lindeberg–Feller. Rests on the README and the source read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs") meets published mathematics, personal mathematics and fit: seed models, representation, rigidity, Gaussian geometries and the chain are AAC26's (read at 91ea0fd). Field: probability and lattice theory. No author name matches CBirkbeck. The ring, alphabet and Følner generalisations extend carried notions.

## Not verifiable

- The description's sentence on how many review rounds preceded the port: it describes the process, not the folder, and nothing in the head bears on it.

## Source issues

- none

## For the human reviewers

- Licence: `Alphabet.IsGaussianGeometry`, `Alphabet.IsSeedModel` and `Alphabet.IsRepresentedModel` in `TauCetiRoadmap/EntropyProfilesAndGaussianModelsPartII/Suggested.lean` have the field content of AAC26's structures (GM/GaussianGeometry.lean, SRI/RepresentsColumnFunctional.lean, SRI/RepresentedGaussianModel.lean) under other names; the README records AAC26 as Apache-2.0.
