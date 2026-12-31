# Review of AlgebraicVectorBundles (pull request #7915 at f0368bc)
**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines of this folder changed since `a2ea18b`. All of them are in the generated progress and status files that a merge of `main` brought in; the README, `Suggested.lean` and the pull request's own text of §4.3 are unchanged. The same merge moved the Mathlib and Tau Ceti pins, so I opened again every declaration that §4.3 names, reran the checks and the elaboration, and recomputed two statements. There are no findings, so the verdict is accepted; one format note is carried over, not blocking. Nothing is left for a human to decide.

## N01 — The roadmap's lists do not mention §4.3

Layer 4's Dependencies paragraph names inputs for §§4.1 and 4.2 only, the "From Mathlib" and "From Tau Ceti" contracts do not list the inputs that §4.3 alone uses (for example `InvertibleSheaf.zeroIdealSheaf`, `Polynomial.zeroSchemeIsoAdjoinRoot`, `Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`), and the Downstream consumers do not name TwistedBundlesAndHermitianPencilsPartII. A sentence at the end of each list would complete them; a supplier addition may add one.

## Previous findings

The previous report had no finding (R). Its other remark:

- N01 — not repaired: the Dependencies paragraph, the contracts and the Downstream consumers are unchanged (the README did not change since `a2ea18b`); written again above as N01.

## Verified sound

| Statement | Instances tried | Left side computed | Right side computed | Result; change |
| --- | --- | --- | --- | --- |
| §4.3(a), local model (declarations reopened at the new pins) | `R = ℤ`, `L = 𝒪`, `P = T² − 2`; base change to `𝔽₂`; `d = 0` | `ℤ[T]/(T²−2)`, basis `1, T`, rank 2; over `𝔽₂`: `𝔽₂[T]/(T²)`, rank 2; `d = 0`: `P = 1`, `X_P = ∅` | `AdjoinRoot.powerBasis'` has dimension `natDegree = 2`; `finrank_zeroIdealSheaf` needs `Nontrivial R`, as the text says; rank 0 | agree; none |
| §4.3(b), characteristic polynomial and scaling | `X = Spec(k×k)`, `u = (α, β)`; `e ↦ w·e` | matrix `diag(α, β)`: `T² − (α+β)T + αβ`; `P_u(u) = (0, 0)` | after scaling: `c_1 ↦ w⁻¹c_1`, `c_0 ↦ w⁻²c_0`, so `a_i = c_i e^{d−i}` unchanged | agree with the Checks; none |
| §1.3, tensor of sections of `O` (the status file now calls Layer 1 complete) | `X` a point with ring `ℤ`, coordinates 2 and 3 | `O ⊗ O ≅ O` sends `2·1 ⊗ 3·1` to coordinate `6` | product of coordinates `2·3 = 6`; the wrong model "sum" gives 5 | agree with the README's formula; none |

The rows for the untouched statements stand as in the previous review, of `a2ea18b`.

Supplier citations of the changed section: the diff changes no section. For the pull request's §4.3, as before:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.3 | no other roadmap (§4.2 of this roadmap, and library declarations) | — | — | unchanged since `a2ea18b` |

- What changed: `PROGRESS.md` (7 lines added) and `STATUS.md` (36 lines), both generated files that `main` carries; `README.md` and `Suggested.lean` are identical to `a2ea18b`. The pull request's change to this folder against its merge base is still the 63 added lines of §4.3, no old line changed, no heading removed.
- Library declarations opened at the new pins, 15, all found under the names §4.3 gives: Tau Ceti `linearSpec` (`AlgebraicGeometry/VectorBundle/LinearScheme.lean`), `totalSpace` (`VectorBundle/Geometric/Basic.lean`), `totalSpaceHomIso` (`VectorBundle/TotalSpace/FunctorOfPoints.lean`), `FiniteLocallyFreeSheaf` (`VectorBundle/FiniteLocallyFree.lean`), `InvertibleSheaf.zeroIdealSheaf` and `zeroIdealSheaf_pullbackSections` (`LineBundle/BaseIdeal/Basic.lean`), `relativeSpecEquiv` (`RelativeSpec/Equivalence.lean`), `Polynomial.zeroSchemeIsoAdjoinRoot`, `Polynomial.Monic.isFinite_zeroIdealSheaf`, `Polynomial.Monic.finrank_zeroIdealSheaf` (`EffectiveCartierDivisor/AffineLine.lean`); Mathlib `AdjoinRoot.powerBasis'`, `Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `OrzechProperty.bijective_of_surjective_endomorphism`.
- Source locators checked: 0; the changed files cite no source and the seeded sample (1.1–4.3) lies in text the diff does not touch.
- Cross-roadmap citations resolved: TwistedBundlesAndHermitianPencilsPartII at this head still cites AlgebraicVectorBundles §4.3 (and §§4.1, 4.2), which this head has.
- Automatic checks: all passed at this head. My runs: `depcheck: 165 roadmaps, 1143 edges, 0 problem(s)`; `sections: 0 finding(s) against c2642d634799 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration at the new pins: `lake env lean` on `Suggested.lean` gives seven `declaration uses 'sorry'` warnings and nothing else.
- Record and fingerprints: no layer or item removed or retitled; no unit's fingerprint changes. Outside this folder the pull request changes only its own roadmap folder and its two other supplier folders. `metadata.toml` has `topic = "math.AG"` and `core = true`.
- Pull request text, read against this head: the title names the roadmap the pull request adds; the description lists this folder among the supplier additions and names "AlgebraicVectorBundles §4.3" as the section added, with nothing else changed in the folder. The head agrees.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations and FunctorOfPoints on main; nothing shared. This roadmap owns §4.3; the two other open pull requests that change this folder merge cleanly with this one and add no §4.3.

Source independence: changed passages only; the diff adds no passage of the roadmap's prose (generated progress and status text from `main` only), so 0 passages were compared; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §4.3(a)–(b) are the spectral covers of Beauville–Narasimhan–Ramanan (1989) over an arbitrary base, on which Hitchin-fibration work rests (Ngô, as used in EndoscopicTransferAndUnitaryTraceComparison §3.8); TwistedBundlesAndHermitianPencilsPartII §1.1 consumes §4.3. Rests on the README and the consumer's text.

Scope: mainstream mathematics — algebraic geometry. §4.3 restates spectral covers and characteristic polynomials of Beauville–Narasimhan–Ramanan, J. reine angew. Math. 398 (1989), 169–179 (venue verified on the MathDoc and IAS repository records; text not opened), over any base. Its local isomorphism criterion follows from Nakayama's lemma. No cited author matches the pull request's author.

## Not verifiable

- Beauville–Narasimhan–Ramanan (1989): venue from bibliographic records only, carried from the previous review; §4.3 does not cite it, so nothing in the roadmap depends on its text.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
