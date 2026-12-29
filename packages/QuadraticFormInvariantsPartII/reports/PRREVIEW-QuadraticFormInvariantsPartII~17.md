# Review of QuadraticFormInvariantsPartII (pull request #7211 at 77ffc65)
**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `5a4b330`: they are the generated `PROGRESS.md` and `STATUS.md`, brought in by a merge of `main`; `README.md` and `Suggested.lean` are byte-for-byte as the previous review read them. Accepted: no finding. The merge also moved the Tau Ceti pin, so the file was elaborated again (exit 0, `sorry` the only warning) and every supplier citation of the pull request's sections was resolved again. Two small corrections, both in text the pull request did not write and both for a separate pull request; no format note; nothing is left for a human to decide.

## C01 — Untouched text: README §3.3 keeps the inherited supplier gap `gap:rost-cycle-modules`

The *Needs* line of 3.3 (lines 943–944) and the contract sentence "What MotivesAndAlgebraicCycles must provide" (line 2098) ask MotivesAndAlgebraicCycles for Rost's cycle modules over a perfect field, their Gersten resolution, homotopy invariance and contraction, and the cycle-module form of the unramified mod-two Milnor sheaf; no section of that roadmap states them at this head. The repair is to state the cycle-module package in MotivesAndAlgebraicCycles as a new section at the end of its Layer 0, after §0.5b, and cite that section from 3.3; or to state it in this roadmap if it is special to it. This is for a separate pull request.

## C02 — Untouched text: README §§5.1 and 5.3 and `Suggested.lean` do not name the Tau Ceti declarations that now realise them

The merge of `main` moved the Tau Ceti pin, and the pinned library now has `TauCeti.IsCi` (`TauCeti/FieldTheory/IsCi/Basic.lean`), whose body is word for word the `IsCi` that `Suggested.lean` defines at line 307, `TauCeti.isCi_one_of_finite` (`TauCeti/FieldTheory/IsCi/Finite.lean`), which is the statement of 5.3, and `TauCeti.quadraticPfister` (`TauCeti/LinearAlgebra/QuadraticForm/Witt/Pfister/Quadratic.lean`), the form `Suggested.lean` defines again at line 70. An implementer of `IsCi.of_trdeg` or of the roundness headline would therefore prove it about a private copy of a library definition. The items stay in the README with their statements; the repair is a line `*In Tau Ceti:*` under 5.1, 5.3 and the definition of the quadratic Pfister form naming these declarations, and the Lean headlines stated on `TauCeti.IsCi` and `TauCeti.quadraticPfister` in place of the two local definitions. This is for a separate pull request.

## Previous findings

- none: the previous report, of `5a4b330`, had no finding (R01, …). Its one small correction, on the inherited gap of §3.3, concerns untouched text and is C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.1/5.3, `IsCi 1 𝔽₂` (cited by the new `PROGRESS.md` text) | `d = 2`, `f = x² + xy + y²`, `N = 2` and `f + z²`, `N = 3` | `N = 2 = d`: values at `(1,0),(0,1),(1,1)` are `1,1,1`, no nonzero zero, bound `N > d` not met. `N = 3 > d`: `(1,0,1) ↦ 1 + 1 = 0` | Agrees; strict bound `dⁱ < N` is the right one | none |
| `IsCi` in `Suggested.lean` against `TauCeti.IsCi` at the new pin | bodies compared term by term | both: `∀ N d f, 0 < d → f.IsHomogeneous d → d ^ i < N → ∃ x ≠ 0, eval x f = 0`; pinned `isCi_zero_iff` gives `C₀ ↔` algebraically closed | Same definition | C02 |
| `exists_milnorK_addEquiv_quotient_fundamentalIdeal_pow` (3.5) at the new pin | `n = 0`; `K = ℝ`, `n = 1` | `degree K 0 ≅ ℤ` (`degreeZeroEquiv`), source `ℤ/2`, target `W/I = ℤ/2`; over `ℝ`: `{−1} ↦ ⟨1,1⟩ = 2 ≠ 0` in `I/I² = 2ℤ/4ℤ` | Agrees; carriers still at the pin | none |

The rows for the untouched statements stand as in the previous review, of `5a4b330`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | NormResidueIsomorphism §0.5 | yes | yes | that README is unchanged since `5a4b330` |
| 3.4 | NormResidueIsomorphism §7.4 | yes | yes | unchanged since `5a4b330` |
| 3.5 | NormResidueIsomorphism §§7.3–7.5 | yes | yes | unchanged since `5a4b330` |
| 3.5 | KTheoryFiniteLocalFields §3.0a | yes | yes | that README is unchanged since `5a4b330` |
| 6.3 | NormResidueIsomorphism §7.3 | yes | yes | unchanged since `5a4b330` |

- Changed lines read: 45, all in `PROGRESS.md` and `STATUS.md` (generated, from `main`); `README.md` and `Suggested.lean` have no changed line since `5a4b330`. The seeded sample has no target in a changed passage; no source locator was due.
- Supplier folders since `5a4b330`: the READMEs of NormResidueIsomorphism, KTheoryFiniteLocalFields and MotivesAndAlgebraicCycles are unchanged (NormResidueIsomorphism gained `core = true` in its metadata); SchemeAndStackFoundations changed through the merge of `main` and still has §§2.11 and 2.15 under their headings.
- Library declarations opened at the new pin: `TauCeti.MilnorK.symbol`, `.degree`, `.symbol_ofFn_mem_degree`, `.degreeZeroEquiv` (`TauCeti/RingTheory/MilnorK/Basic.lean`); `TauCeti.pfisterClass`, `TauCeti.pfisterClass_mem_fundamentalIdeal_pow` (`Witt/Pfister/Basic.lean`); `TauCeti.oneFoldPfisterClass`; `TauCeti.kummerClass`; `TauCeti.trivialF2TopPairing`; Mathlib `ModN`, `ModN.mkQ`; and those of C02.
- Dependency check: `depcheck: 169 roadmaps, 1176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 0e80dd520642 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed; the notes are the bare `import Mathlib` and the inherited gap (C01). No change outside the pull request's own folders and record.
- Elaboration of `Suggested.lean` at the new pin: exit 0, 20 `sorry` warnings and nothing else.
- Fingerprint record: 65 units of this folder, all recorded and read as editorial, none unclassified; the README is unchanged, so the kinds stand as checked at `5a4b330`. `metadata.toml` has `core = true`.
- Pull request text: the title and the `QuadraticFormInvariantsPartII` bullet read against the change from the merge base (one heading and one declaration added, none removed, no layer changed): every statement matches this head.

Filed text: none found.

Overlap check: read NormResidueIsomorphism, KTheoryFiniteLocalFields, LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariants and RealSurfacePeriodIndex as in the previous review; ownership is unchanged (NormResidueIsomorphism owns the norm-residue isomorphism, this roadmap the Witt-ring Milnor conjecture; Milnor K-theory itself is the pinned Tau Ceti's); nothing else shared. The two other open pull requests that change this folder merge cleanly with this one, and the description orders this pull request before the one that revises the roadmap.

Source independence: changed passages only; the diff changes no passage of `README.md` or `Suggested.lean`, so 0 passages were due and none compared; no layer added, removed or reordered, so shares and arrangement were not compared again.

Research link: Layer 3 states the Milnor conjecture on the Witt ring as Morel (2005) and Orlov–Vishik–Voevodsky (2007) prove it; Layers 4–6 give the inputs Dittmann–Pop (2023) use to characterise finitely generated fields, with Jannsen's Hasse principle (2016). Rests on the README overview and the cached texts.

Scope: mainstream mathematics — the change adds no section and no source; its one new target is the statement §3.5 already had. Headline sources: Morel, Rend. Sem. Mat. Univ. Padova 114 (2005); Orlov–Vishik–Voevodsky, Ann. of Math. 165 (2007); Jannsen, Ann. of Math. 183 (2016) (each venue read from the page header of the cached text); Dittmann–Pop, Ann. of Math. 198 (2023) (journal reference on the arXiv record); EKM, AMS 2008.

## Not verifiable

- `kato82`, `arason75`, `milnor70`: settled as uncertified and cited by locator only; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
