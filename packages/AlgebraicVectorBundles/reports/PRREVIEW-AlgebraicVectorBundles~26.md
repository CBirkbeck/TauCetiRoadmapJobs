# Review of AlgebraicVectorBundles (pull request #7915 at a2ea18b)
**Verdict:** accepted

**Summary.** An incremental re-review of the 21 lines of §4.3 changed since `ebd44f1`, and of the pull request's title and description against this head. Both small corrections of the previous review are repaired: the *Needs:* line of §4.3 now matches its route, and statement (c) now takes the points `x_i` as morphisms over `S` for one `K`-point of `S`. I recomputed (c) under the new wording and opened every newly named declaration at the pins. There are no findings, so the verdict is accepted; one format note is carried over, not blocking. Nothing is left for a human to decide.

## N01 — The roadmap's lists do not mention §4.3

Layer 4's Dependencies paragraph (lines 788–789) names inputs for §§4.1 and 4.2 only, the "From Mathlib" and "From Tau Ceti" contracts do not list the inputs that §4.3 alone uses (for example `InvertibleSheaf.zeroIdealSheaf`, `Polynomial.zeroSchemeIsoAdjoinRoot`, `Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`), and the Downstream consumers do not name TwistedBundlesAndHermitianPencilsPartII. A sentence at the end of each list would complete them; a supplier addition may add one.

## Previous findings

The previous report had no finding (R). Its other remarks:

- C01 — repaired: line 722 reads "linear scheme `linearSpec(L^∨)` of the Conventions"; the *Needs:* line (761) reads "§4.2; Tau Ceti `TauCeti.AlgebraicGeometry.linearSpec`, …" and names the four missing declarations.
- C02 — repaired: (c) now reads "`x_1, …, x_d : Spec K → X` morphisms over `S`, for the point `Spec K → S` given by `κ(s) ⊆ K`" (lines 747–748).
- N01 — not repaired: the Dependencies paragraph, the contracts and the Downstream consumers are unchanged; written again above as N01.

## Verified sound

| Statement | Instances tried | Left side computed | Right side computed | Result; change |
| --- | --- | --- | --- | --- |
| §4.3 set-up, `V(L) = linearSpec(L^∨)` | `L = 𝒪_S` | `linearSpec 𝒪 = 𝔸¹_S`; `T`-points `Hom(q^*𝒪, 𝒪_T) = Γ(T, 𝒪_T)` | sections of `q^*L = 𝒪_T` | agree with the Conventions' functor of points and `totalSpaceHomIso` |
| §4.3(c), new wording | `κ = ℚ(√2)`, `κ[T]/(T²) → κ × κ`, `u = √2`, `K = κ` | `K`-points over `S`: `pr₁, pr₂`; values `√2, √2` | hypothesis fails; `ν` not an isomorphism | statement holds; the earlier counterexample (`conj ∘ pr₁`) is excluded |
| §4.3(c), `K ⊋ κ(s)` | `S = Spec ℝ`, `Y = Spec ℝ[T]/(T²+1)`, `X = Spec ℂ`, `u = T`, `K = ℂ` | `ℂ`-points over `ℝ ⊆ ℂ`: `id`, `conj`; values `i, −i` | distinct; `ν` an isomorphism | agree |
| §4.3(c), positive and negative | `Spec ℤ[ω] → Spec ℤ[√−3]`, `u = √−3` | at 7: `2ω+1 = 5, 2`; at 2 (`K = 𝔽₄`): `1, 1` | isomorphism near 7; not at 2 | agree in both directions |
| §4.3(c), `d = 0, 1` | `d = 0`: `X = Y = ∅`; `d = 1` | no points needed; one point | `q`, `q∘ν` isomorphisms, so `ν` is | agree |
| §4.3(c) route, Nakayama step | cokernel `C` of `φ` at `𝒪_{S,s}`, `C ⊗ κ(s) = 0` | `C ≤ 𝔪·C`, `C` finitely generated, `𝔪 ≤ jacobson ⊥` | `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` gives `C = ⊥` | hypotheses match |
| §4.3(c) route, equal rank | surjection `R^d → R^d` | endomorphism after choosing bases | `OrzechProperty.bijective_of_surjective_endomorphism` | bijective; matches |
| §4.3(a), base change (named on the *Needs:* line) | `P = T² − 2` over `ℤ`, to `𝔽₂` | `ℤ[T]/(T²−2) ⊗ 𝔽₂ = 𝔽₂[T]/(T²)` | zero scheme of `T²` over `𝔽₂` | agrees with `zeroIdealSheaf_pullbackSections` (zero scheme of the pulled-back section is the comap) |

The rows for the untouched statements stand as in the previous review, of `ebd44f1`.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.3 | no other roadmap (§4.2 of this roadmap, and library declarations) | — | — | §4.1 is no longer listed |

- Library declarations opened at the pins, 15, all found under the names the README gives: `TauCeti.AlgebraicGeometry.linearSpec` (`VectorBundle/LinearScheme.lean`), `totalSpace`, `totalSpaceHomIso`, `FiniteLocallyFreeSheaf`, `InvertibleSheaf.zeroIdealSheaf` and `InvertibleSheaf.zeroIdealSheaf_pullbackSections` (`LineBundle/BaseIdeal/Basic.lean`), `relativeSpecEquiv` (`RelativeSpec/Equivalence.lean`), `Polynomial.zeroSchemeIsoAdjoinRoot`, `Polynomial.Monic.isFinite_zeroIdealSheaf`, `Polynomial.Monic.finrank_zeroIdealSheaf`; Mathlib `AdjoinRoot.powerBasis'`, `Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` (`RingTheory/Nakayama.lean`), `OrzechProperty.bijective_of_surjective_endomorphism` (`RingTheory/OrzechProperty.lean`).
- Source locators checked: 0; the changed passages cite no source, and the sampled targets 1.1–4.2 lie in untouched text. `linearSpec F = Spec_X Sym F` with its `T`-points is in the Conventions, as line 722 now says.
- Cross-roadmap citations resolved: the consumer TwistedBundlesAndHermitianPencilsPartII cites AlgebraicVectorBundles §4.3 for spectral covers, the characteristic polynomial and the local isomorphism; (a)–(c) cover each, and (c) now agrees with the consumer's convention of comparing values over one `K`-point of the base.
- Automatic checks: all passed at this head. My runs: `depcheck: 132 roadmaps, 633 edges, 0 problem(s)`; `sections: 0 finding(s) against 8894460201b2 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) gives seven `declaration uses 'sorry'` warnings and nothing else.
- Record and fingerprints: the change against the base is still one added heading, §4.3, with 63 added lines and no old line changed; no unit's fingerprint changes. Outside this folder the pull request changes only its own roadmap folder and its two other supplier folders. `metadata.toml` has `topic = "math.AG"` and `core = true`.
- Pull request text, read against this head: the title names the roadmap the pull request adds; the description lists this folder among the supplier additions ("new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes") and names "AlgebraicVectorBundles §4.3" as the section added. The head agrees: nothing for this folder is contradicted or left unstated. The two other open pull requests that change this folder add no §4.3 at their heads.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations and FunctorOfPoints on main; nothing shared. This roadmap owns §4.3; EndoscopicTransferAndUnitaryTraceComparison §3.8 (on main) uses a special case of §4.3(a) as an interface item and is no second owner.

Source independence: changed passages only; 3 passages (the set-up sentence, statement (c), the *Needs:* line) compared with the docstrings of the pinned declarations they name and with the consumer's §1.1; nothing shared beyond formulas and standard names. The changed passages cite no source; no layer is added, removed or reordered, so the arrangement was not compared.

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
