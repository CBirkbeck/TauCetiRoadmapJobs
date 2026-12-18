# Review of ThetaLiftsForDefiniteUnitaryGroups (pull request #6707 at 6e1b7e6)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaLiftsForDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `d76762b`: the *Needs:* line of 6.12 now also lists ThetaKernelsForUnitaryDualPairs §3.47b, which repairs the one small correction of the previous review. I checked that §3.47b is on `main`, that it states the local matching at real places that 6.12 fixes, and that its hypotheses are among those 6.12 assumes; I also read the pull request's title and description against this head and found them accurate for this folder. Accepted, with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous review had no finding (R-numbered). Its one small correction, C01 — repaired: "*Needs:* 6.2, 6.4, 6.5, 6.11; AutomorphicLFunctionsAndLocalFactors §§AL.1.1.2, AL.1.2.1 and AL.1.2.3; HermitianFormsAndLattices §4.7; ThetaKernelsForUnitaryDualPairs §§3.47 and 3.47b." The repair introduces no new problem.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.12, the real-place matching data it fixes, against ThetaKernelsForUnitaryDualPairs §3.47b (the new citation) | `a = 6`, `a′ = 2`, `V` positive, `V′` negative (`Q = P′ = 0`), `κ = −10` | §3.47b asks `a + a′ = 8` even, `−κ = 10 > 8`, `2·0 + 1 = 1 < min(2, 2)`; 6.12 asks `2(p+q)+1 = 1 < ε₀ = 2` and `< a′ = 2` | hypotheses of 6.12 (through 6.11) cover those of §3.47b |
| same, the type `La` is defined | same instance: `P_W = 8`, `Q_W = 0` | `L₊ = (10 − 8)/2 = 1`, `L₋ = (10 + 8)/2 = 9`, both positive integers | holds |
| same, negative control | `a = 4`, `a′ = 2`, `Q = P′ = 0` | `ε₀ = 1`; `1 < min(1, 2)` fails, and 6.12's `2(p+q)+1 < ε₀` fails too (`ε₀ ≥ 2` is needed) | excluded on both sides alike |
| 6.12, Euler factors at `T` (the citation §AL.1.2.3, unchanged since `d76762b`, re-resolved) | `ν_w` ramified at `v ∈ T` | §AL.1.2.3 on `main`: `F` nonarchimedean, `ω` ramified, `L(s, ω) = 1`; so the product over `T` is `1` | holds |

The rows of the previous review for the statements this change does not touch stand as in the previous review, of `d76762b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.12 | AutomorphicLFunctionsAndLocalFactors §AL.1.1.2 | yes, on main | yes: the local Tate zeta integral `z(s, ω; f)`, used at exponents `ε₀ ≥ 2`, `ε₀ + 1 ≥ 3` | unchanged since `d76762b` |
| 6.12 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes, on main | yes: the unramified factor `L(s, ω)`, the factors of `L^T` at `P` outside `T` | unchanged |
| 6.12 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 | yes, on main | yes: `ω` ramified gives `L(s, ω) = 1` | unchanged |
| 6.12 | HermitianFormsAndLattices §4.7 | yes, on main | yes, as the previous review read it (lattices at split places, skew-Hermitian forms) | unchanged |
| 6.12 | ThetaKernelsForUnitaryDualPairs §3.47 | yes, on main and at this head | yes: local complementary data, matching at split places, the scaling of the zeta integrals | unchanged |
| 6.12 | ThetaKernelsForUnitaryDualPairs §3.47b (added) | yes, on main and at this head: "3.47b Local matching at real places" | yes: for a local complementary datum over `ℝ` with `a + a′` even, `−κ > a + a′`, `2(Q + P′) + 1 < min((a − a′)/2, a′)`, the spectrum, the unique irreducible quotients and the infinitesimal character of `Θ`, `Θ′` | the statement of 6.12 cites it for "the local matching data at the real places" |

- Supplier sections opened this round: ThetaKernelsForUnitaryDualPairs §§3.47, 3.47b (on main and at this head; this pull request changes neither); AutomorphicLFunctionsAndLocalFactors §§AL.1.1.2, AL.1.2.1, AL.1.2.3 and HermitianFormsAndLattices §4.7 (headings on main). The supplier contract "§§3.47–3.47c" and the Layer 6 Dependencies already list §3.47b; 6.2 and 6.11, which 6.12 needs, already need it, so the build order is unchanged.
- Source locators checked against the text: none lies in the changed line; the README flags no locator as unverified, and none of the seeded sample's targets is in the changed or dependent text.
- Library declarations opened: none (the change cites none; `Suggested.lean` declares nothing, its docstring naming each headline as not statable).
- Record: 7 layers at the merge base and at the head; no heading, layer or Lean declaration added, removed or retitled; the folder differs from `main` in the one *Needs:* line of 6.12.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 149 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: exit 0, no message.
- The pull request's text against this head: the bullet "ThetaLiftsForDefiniteUnitaryGroups 6.12 (§AL.1.2.3 and ThetaKernelsForUnitaryDualPairs §3.47b)" is the change; "No section is added, renumbered or relabelled" and "the corrected text cites only sections that are on `main`" hold for this folder (§AL.1.2.3 and §3.47b are on main); the paragraph on the differences from the other open pull request names the 6.12 line and §3.47b. The title describes the change. No file outside the folders the pull request names as its own changes.
- The other open pull request that changes this roadmap now differs from this head on the 6.12 line; the description says so and its merge-order paragraph states that whichever merges second is rebased onto the first.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData, SiegelWeilAndRallisFormulasOnUnitaryGroups; nothing shared (the change adds a citation and no object).

Source independence: changed passages only; 1 passage compared (the *Needs:* line of 6.12, a list of section ids) with 1 source ([FormalProof]), none shared; largest share [FormalProof], 34 locator lines; contents not compared, as no layer is added, removed or reordered.

Research link: The roadmap develops, for definite unitary groups, the global theta correspondence of unitary dual pairs (Kudla 1994; Harris–Kudla–Sweet 1996) and the Rallis inner product formula (Rallis 1984; Gan–Qiu–Takeda 2014), supplying the family's theta-chain roadmaps toward Alpöge's formal proof (2026). Rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source (one *Needs:* citation). The theory is that of Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996), Rallis, Compositio Math. 52 (1984), Mínguez, Ann. Sci. ÉNS 41 (2008), venues read on the papers' first pages; Gan–Qiu–Takeda read as arXiv:1207.4709v3.

## Not verifiable

- none in the changed passage.

## Source issues

- none

## For the human reviewers

- none
