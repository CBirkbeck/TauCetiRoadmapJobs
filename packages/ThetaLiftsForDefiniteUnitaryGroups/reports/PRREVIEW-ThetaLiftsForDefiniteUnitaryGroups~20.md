# Review of ThetaLiftsForDefiniteUnitaryGroups (pull request #7284 at c72263e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaLiftsForDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of 6 changed lines since `5d4d636`. Both findings of the previous review are repaired: the Dependencies paragraph of Layer 6 now cites, with a section sign, exactly the five sections of AutomorphicLFunctionsAndLocalFactors that the *Needs:* lines of 6.5, 6.11 and 6.12 cite, and the supplier contract and step (5) of 6.5 no longer cite the whole of AL.1. Accepted; two small corrections and no format note, none blocking, and nothing is left for a human to decide.

## C01 — Step (5) of 6.5 now cites three supplier sections that the *Needs:* line of 6.5 does not list

Step (5) of the proof route of 6.5 (line 2023) takes the local Tate integrals and their values from "AutomorphicLFunctionsAndLocalFactors §§AL.1.1.2, AL.1.2.1 and AL.1.2.3", while the *Needs:* line of 6.5 (lines 2070–2071) lists only §§AL.1.3.2 and AL.1.3.4 of that roadmap. A reader who schedules 6.5 from its *Needs:* line is not told of the three sections its route names. Nothing is unsupported: AL.1.3.2 is stated for "the same local Tate zeta integral" as AL.1.1.2 and uses the factors of AL.1.2.1 and AL.1.2.3, so the three are reached through it. The *Needs:* line of 6.5 would read `AutomorphicLFunctionsAndLocalFactors §§AL.1.1.2, AL.1.2.1, AL.1.2.3, AL.1.3.2 and AL.1.3.4`.

## C02 — The supplier contract names 6.5 and 6.12 as the users of the Tate sections, and omits 6.11

In "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors" (line 2863) the rewritten entry ends "(6.5, 6.12)", but the *Needs:* line of 6.11 (line 2421) also cites §§AL.1.1.2 and AL.1.2.1. It would read "(6.5, 6.11, 6.12)".

## Previous findings

- R01 — repaired: the Dependencies paragraph of Layer 6 reads "AutomorphicLFunctionsAndLocalFactors §§AL.1.1.2, AL.1.2.1, AL.1.2.3, AL.1.3.2 and AL.1.3.4", the union of what the *Needs:* lines of 6.5, 6.11 and 6.12 cite.
- R02 — repaired: the list carries `§§`, as every other supplier of that paragraph does.
- C01 (previous) — repaired: the contract names the five sections and §AL.4.1.2; step (5) of 6.5 cites §§AL.1.1.2, AL.1.2.1 and AL.1.2.3. What the repair leaves is C01 and C02 above.
- C02 (previous) — repaired: the description's merge-order paragraph says this pull request lands before the other open pull request that changes this README.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Layer 6 Dependencies (changed) against the layer's *Needs:* lines | *Needs:* of 6.5, 6.11, 6.12 | 6.5: AL.1.3.2, AL.1.3.4; 6.11: AL.1.1.2, AL.1.2.1; 6.12: AL.1.1.2, AL.1.2.1, AL.1.2.3; union = the five cited; difference empty both ways | holds |
| 6.5 step (5): the global dual cone is the product of local Tate integrals, absolutely convergent at `ε₀ + 1 ≥ 3` | `ε₀ = 2`, unitary `ν`, unramified `v` | AL.1.1.2: convergence for `Re s > 0`, `3 > 0`; AL.1.2.1: value `(1 − ν_v(ϖ)q_v^{−3})⁻¹`; `Σ_v q_v^{−3} ≤ [E:ℚ]·ζ(3) ≈ 1.202·[E:ℚ]` | holds; *Needs:* line incomplete (C01) |
| 6.5 step (5), ramified `ν_v` | `ν_v` ramified, `f = 1_O` | AL.1.2.3: `L(s, ν_v) = 1`; AL.1.1.2 Check: `z(s, ω; 1_O) = 0`; factor of `L^T` is 1 | consistent with `L^T(ε₀ + 1, ν)` |
| Contract entry (changed): "zeta integrals, local factors, functional equation and Gauss sums" | the five headings at this head | AL.1.1.2 zeta integral; AL.1.2.1, AL.1.2.3 factors `(1 − tq^{−s})⁻¹` and 1; AL.1.3.2 `Z(f̂,χ⁻¹,1−s) = γ·Z(f,χ,s)`; AL.1.3.4 `𝔤·conj 𝔤 = 1` | true; users listed omit 6.11 (C02) |

The rows of the previous review for untouched statements stand as in that review, of `5d4d636`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 step (5) | AutomorphicLFunctionsAndLocalFactors §AL.1.1.2 | yes, at this head and on main | yes: the local Tate zeta integral, absolutely convergent for `Re s > 0` | C01 |
| 6.5 step (5) | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes | yes: unramified value `L(s, ω)` on `1_O` | C01 |
| 6.5 step (5) | AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 | yes | yes: ramified case, `L(s, ω) = 1` | C01 |
| 6.5 | MetaplecticAutomorphicForms §0.15 | yes, at this head | yes: the Schrödinger representation on `S(X)` of a polarised space, with its translation and phase formula (the Check's translate by `t u₀ ⊗ y`) | section untouched since `5d4d636` |
| 6.5 | MetaplecticAutomorphicForms §3.2a | yes | yes: split étale Hermitian spaces as `A ⊕ A^∨` with pairing `h((x,ℓ),(y,k)) = (ℓ(y), εk(x))` and the type-II oscillator model, as the Check quotes it | section untouched since `5d4d636` |
| 6.5 | ThetaKernelsForUnitaryDualPairs §3.45 | yes | yes: the Fock model, with density of the polynomial Fock vectors in the Schwartz space | untouched |
| 6.5 | ThetaKernelsForUnitaryDualPairs §3.47 | yes | yes: local complementary data, theta quotients and local matching data at split places | since `5d4d636` only a citation inside its existence argument was reworded; statement unchanged |
| 6.5 | ThetaKernelsForUnitaryDualPairs §5.7b | yes | yes: (ii), every Schwartz function at the split place is equivalent to one of full rank modulo coinvariants when `χ_W` is nontrivial there | untouched |
| 6.5 | ThetaKernelsForUnitaryDualPairs §5.7c | yes | yes: the cone maps, laws (L), clauses (b), (c) and the unramified values (d) | untouched |
| 6.5 | ThetaKernelsForUnitaryDualPairs §5.7d | yes | yes: local multiplicity bounds along an adapted line, clause (d) at real places on polynomial Fock vectors, and the Remarks | untouched |
| 6.5 | ThetaKernelsForUnitaryDualPairs §5.7e | yes | yes: the archimedean cone lemma, cases (A) (`μχ_W = 1`) and (B) (`μ = χ_W`), assigned to the pairs `(V, W)` and `(V′, W)` as 6.5 uses them | untouched |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.1.2, AL.1.2.1, AL.1.2.3 | yes | yes, as above (6.11, 6.12) | |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes: rank-one zeta integral, convergence for `Re(s) > −Re(t)`, functional equation (6.5) | |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 | yes | yes: the local Gauss sum and the transform of `ω⁻¹1_{O^×}` (6.5) | |
| Supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.4.1.2 | yes | yes: absolute convergence of partial Euler products for `Re(s) > c(π, r)` (3.3) | wording unchanged in substance |

- Supplier sections opened at this head: AL.1.1.2, AL.1.2.1, AL.1.2.3, AL.1.3.2, AL.1.3.4, AL.4.1.2 (six; the five of AL.1 have the same headings on main; the supplier's changes since `5d4d636` touch none of them). Also opened for the needs line of 6.5: MetaplecticAutomorphicForms §§0.15, 3.2a and ThetaKernelsForUnitaryDualPairs §§3.45, 3.47, 5.7b, 5.7c, 5.7d, 5.7e (eight).
- Source locators checked against the text: none lies in the changed lines; the README flags no locator as unverified; the seeded sample's targets are untouched (6.2–6.4, 6.6, 6.10, 6.12 lie in Layer 6, and only the Dependencies paragraph changed for them).
- Library declarations opened: none (the change cites none; `Suggested.lean` declares nothing).
- Record: 7 layers at the merge base and at the head; no heading, layer or Lean declaration added, removed or retitled.
- Fingerprints: the 18 units of this folder (Layer 6 and 6.1–6.12) are recorded as editorial; the change to each is the Dependencies citation, and for 6.5 also the citation in step (5); no hypothesis or conclusion changes, so editorial is right.
- Automatic checks: all passed. Dependency check: `depcheck: 55 roadmaps, 200 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. Sign check: `signs: 0 problem(s)`. `lake env lean` on `Suggested.lean`: exit 0, no message.
- Files outside the folder: the 35 changed files are `README.md` files of the folders the pull request carries as its own, and its fingerprint-change record; the parent's `metadata.toml` has `core = true`.
- The pull request's text against this head: for this folder the sentence on replacing whole-layer citations now holds (no citation of the whole of AL.1 remains), and the merge-order paragraph states the order against the other open pull request.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData, SiegelWeilAndRallisFormulasOnUnitaryGroups; nothing shared (the change adds citations and no object).

Source independence: changed passages only; 3 passages compared (the citation in step (5) of 6.5, the Dependencies paragraph of Layer 6, the contract entry: lists of section ids and one descriptive clause) with 1 source ([FormalProof]), none shared; largest share [FormalProof]; contents not compared, as no layer is added, removed or reordered.

Research link: The roadmap develops, for definite unitary groups, the global theta correspondence of unitary dual pairs (Kudla 1994; Harris–Kudla–Sweet 1996) and the Rallis inner product formula (Rallis 1984; Gan–Qiu–Takeda 2014), supplying the family's theta-chain roadmaps toward Alpöge's formal proof (2026). Rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source (one Dependencies citation). The theory is that of Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996), Rallis, Compositio Math. 52 (1984), Mínguez, Ann. Sci. ÉNS 41 (2008), venues as the previous review read them on the papers' first pages.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
