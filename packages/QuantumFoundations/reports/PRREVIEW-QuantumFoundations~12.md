# Review of QuantumFoundations (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 53 lines changed since `84083f4`. The previous review had no finding; its one small correction (§9.1 sent the reader to NoncompactQuantumSymmetry M3.2 for a covered-circle convention that M3.1 fixes) is repaired: the sentence and the *Needs:* line of §9.1 now name M3.1, and M3.1 at this head states the convention. The other changed lines are the generated progress and status files, identical to `main`'s. Accepted, with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- (The previous report had no finding R01, ….) Its small correction C01 — repaired: §9.1 now reads "compare with M3.2's direct integral and its radial measure and with M3.1's covered-circle convention", and its *Needs:* line cites "NoncompactQuantumSymmetry M3.1, M3.2" (README lines 884, 890).

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| §9.1's comparison with M3.1's covered-circle convention (cover character `e^(inθ)`, `φ = 2θ`, helicity `n/2`, central character `(−1)^n`) | j = ½; j = 1; the central element | j = ½: n = ±1, helicities ±½, `(−1)^n = −1 = (−1)^(2j)`; j = 1: n = −2, 0, 2, helicities −1, 0, 1, `(−1)^n = +1`, descends to SO(2) | consistent with §9.1's m = −j…j |
| §9.1's normalization `D_j(s_z(θ)) = exp(−iθS_z)` against M3.1's parameter | rotation angle 2π; weight m | `exp(−2πi·m) = (−1)^(2j)`, so §9.1's θ is the rotation angle, M3.1's φ; M3.1's cover parameter is φ/2 and `−I` sits at φ/2 = π, `e^(inπ) = (−1)^n` | the two are different parameters, which is what "compare" asks for; no equality is asserted |
| §9.1's use of M3.2 (unchanged wording apart from the split) | `V_1` restricted to the circle | weights −1, 0, 1 each once (3 = dim); M3.2 states `L²(ℝ³;V_j)`, radii r > 0, `r²dr`, and cites M3.1 for the labels | holds |

The rows of the previous review for the untouched statements stand as in that review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 (body; *Needs:*) | NoncompactQuantumSymmetry M3.1 | yes, "M3.1 Euclidean groups and their genuine representations", in Layer 6 at this head | yes: the ordinary character `e^(inφ)`, the cover's `e^(inθ)` with `φ = 2θ`, helicity `n/2`, central character `(−1)^n` | the new item |
| §9.1 (body; *Needs:*) | NoncompactQuantumSymmetry M3.2 | yes, "M3.2 The spatially localized Euclidean model" | yes: localized model, decomposition over r > 0 and circle characters, `r²dr` | unchanged item |
| §9.1 *Needs:* | CompactGroups Layer 2 | yes, `TauCetiRoadmap/RepresentationTheory/CompactGroups/README.md`, "Layer 2: complete reducibility" | yes (Haar averaging and invariant complements) | unchanged item; folder not changed by the pull request |
| §9.1 *Needs:* | UnboundedOperators UO-A07, UO-B03 | yes, §1.7 "Multiplier model (UO-A07)" and §2.3 "Strong commutation (UO-B03)" | yes | unchanged items; folder not changed by the pull request |
| §9.1 *Needs:* | Tau Ceti `TauCeti.Sl2Std`, `TauCeti.finrank_eq_of_hasPrimitiveVectorWith`, `TauCeti.lie_h_basisOfHasPrimitiveVectorWith` | yes, at the pin | yes | unchanged items |

- Change since `84083f4`: `README.md` 2 lines (the sentence and the *Needs:* line of §9.1); `PROGRESS.md` and `STATUS.md`, both generated and byte-identical to `main`'s. `Suggested.lean` and the pins are unchanged. Against the merge base the folder differs in three README lines only; 10 layers at both, no heading or declaration removed, added or retitled.
- NoncompactQuantumSymmetry's README changed since `84083f4` only in two *Needs:* paragraphs (M3.1's and M3.3's); the M3.1 and M3.2 statements §9.1 uses are as before.
- Source locators: the changed lines carry none, and none of the 15 seeded targets lies in a changed passage (§§9.3, 9.4, 9.6, 9.7 are untouched and do not cite M3.1 or M3.2); the README flags no locator as unverified.
- Library declarations opened at the pin: `Sl2Std` (TauCeti/Algebra/Lie/Sl2/Standard.lean), `finrank_eq_of_hasPrimitiveVectorWith`, `lie_h_basisOfHasPrimitiveVectorWith` (TauCeti/Algebra/Lie/Sl2/WeightString.lean). Five citation groups resolved (table above).
- Dependency check: `depcheck: 37 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. NoncompactQuantumSymmetry precedes QuantumFoundations in the merge order and both are on main.
- Automatic checks: every check passed on this head. The pull request's changes outside this folder all lie in the folders it lists as its own.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuantumFoundations/Suggested.lean` exits 0 with six `declaration uses sorry` warnings and nothing else. The `#check @` comparison and the one-tactic probe were not repeated (file unchanged); the downstream-use check is not part of an incremental re-review.
- Pull-request text: the description has no entry of its own for this roadmap; its general sentence "Citations elsewhere that name a single section's title or object now name that section" covers the three changed lines, M3.1 included, and "NoncompactQuantumSymmetry: 6 → 5" matches M3.1–M3.5. No sentence is contradicted by this folder.

Overlap check: read UnboundedOperators, VonNeumannAlgebras, RelativisticQuantumFieldTheory (main) and QuantumHarmonicOscillator (open) as listed closest; the change moves no ownership: the covered-circle convention and the localized Euclidean decomposition are owned by NoncompactQuantumSymmetry M3.1 and M3.2 and cited here; nothing shared.

Source independence: changed passages only; 2 changed README lines compared, neither of them source wording (each adds the supplier id M3.1), 0 sources involved; arrangement not compared (no layer added, removed or reordered).

Research link: the end theorems are the Hilbertization and state-space characterizations of Kakutani–Mackey (1944), Alfsen–Shultz (1978, 1998), Iochum–Shultz (1983) and Connes (1974), and the ray-symmetry theorems of Uhlhorn (1963) and Gehér; rests on the README's summary and References.

## Not verifiable

- Alfsen–Shultz 1978 and 1998, Iochum–Shultz 1983, Davies–Lewis 1970, Łuczak–Podsędkowska 2015, Gudder–Boyce 1970: recorded as uncertified; no changed line cites them.
- The description's tree-wide counts from its sectioning script concern other folders and were not reproduced.

## Source issues

- none

## For the human reviewers

- none
