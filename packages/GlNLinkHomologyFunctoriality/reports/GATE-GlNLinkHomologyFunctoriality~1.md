# GATE-GlNLinkHomologyFunctoriality~1: answers to the human review

Head reviewed: `fa21ef3` (which already carries the author's response to the AI review of `5370d54`).
Repairs committed on top as `6a76446` ("GlNLinkHomologyFunctoriality: review repairs (lasagna consumer
sections, slice-torus bounds in prose, s̃ normalization, stale contracts)"). Only
`TauCetiRoadmap/GlNLinkHomologyFunctoriality/README.md` changed; `Suggested.lean` is unchanged.

Points H01–H09 are the AI review posted by CBirkbeck (F01, C01–C04, N01, the question, the two
source issues). Points H10–H21 are the claims in kim-em's reply, each checked against the heads.

## H01 (CBirkbeck) — applied differently

The cycle is broken, but ownership moved the other way from the review's suggestion: EquivariantGlNLinkHomology now owns the framework (its §1.5, §2.1 and Conventions 6), and every result that needs cobordism maps is now Layer 9 here. At the EquivariantGlNLinkHomology head, this roadmap appears only as a downstream consumer (its Summary, its Layer 7 preamble and its Scope consumer bullet). Its supplier contracts are Mathlib, Tau Ceti, Foams, KhovanovHomology, SpectralSequencesAndConvergence and DiagrammaticCoherence. The dependency check on this head prints no CYCLE and no UPWARD line (output below). The review said the reverse direction needed changes this README could not make; the author made them in EquivariantGlNLinkHomology at the same time. This roadmap still consumes two roadmaps that are not yet on main, EquivariantGlNLinkHomology and KnottedSurfaceMovies, and both must merge first.

## H02 (CBirkbeck) — applied

At `fa21ef3` the Conventions rank row (line 112) reads "`N ≥ 2` in Layer 0 and from Layer 2 on". §0.2 (line 172) says "Here `N ≥ 2`", and its Check (lines 180–182) records the `N = 1` values. Recomputed: at `N = 1`, `xᴺ⁻¹ = 1`, so `ε(1) = 1`, and the sphere has degree `−2(N − 1) = 0` and value `1`. At `N = 2`, `ε(1) = 0`, and the torus gives `ε(h(1)) = ε(2x − e₁) = 2 = N`.

## H03 (CBirkbeck) — applied

At `fa21ef3` the EquivariantKhovanovHomology bullet (line 1222) matches that roadmap's head: its "From GlNLinkHomologyFunctoriality" contract cites §7.1 (for its §5.2) and §§9.3–9.4 (for its §7.1). The AnnularKhovanovHomology bullet (line 1231) matches its contract: §§0.3, 1.1–1.3, 2.1, 3.1, 7.1–7.2 and 7.6–7.7. The SkeinLasagnaModules bullet had the same defect and is repaired (line 1225). Old: "at every `N` … §§8.1–8.3 …, the simple resolutions of §4.3 and the functor and monoidality of §6.2". New: at every `N`, §§0.2 and 6.3 (circle algebra, closed-surface values), §6.2 and §§8.1–8.3; at `N = 2`, §4.3, §§7.1–7.3 and §§7.4–7.5. This is what that roadmap's "From GlNLinkHomologyFunctoriality" contract lists. Before, §4.3 was placed at every rank and §§0.2 and 6.3 were missing.

## H04 (CBirkbeck) — applied

At `fa21ef3`, §8.1 (lines 962–963) states the target in prose: "every orientation-preserving diffeomorphism of `ℝ³` is the time-one map of a smooth diffeotopy (`exists_diffeotopy_final_eq`)". This matches the elaborated Lean type (hypothesis `∀ x, 0 < (fderiv ℝ f x).det`, conclusion `∃ Φ, Φ.final = f`). `TauCeti.Diffeotopy` has no compact-support condition, so the statement is true.

## H05 (CBirkbeck) — applied

At `fa21ef3`, §5.4 (lines 590–593) cites Lemmas 4.12–4.20 for MM6–MM10 and MM12–MM15, and says MM11 holds because its two sides are isotopic foams. Its Check (line 603) uses the same list. Checked in the source: ETW17 line 2434, on printed page 37, just before Lemma 4.17, skips MM11 as an isotopy relation. Lemmas 4.12–4.16 are MM6–MM10 and Lemmas 4.17–4.20 are MM12–MM15 (ETW17 lines 1927–2541).

## H06 (CBirkbeck) — applied

At `fa21ef3` the §7.4 *Needs* line (line 736) lists "Layer 8 (for links in `S³`)". "How to read the build" (line 104) says §7.2 "needs only §§2.2 and 7.1", which agrees with §7.2's *Needs* line.

## H07 (CBirkbeck) — answered

Neither the source nor the head proves `z₁, z₂ ∈ ℤ`. §4.4 (lines 498–508) now makes it an explicit part of the target that §5.4 depends on, and does not derive it from the integrality of the foams. One correction to the head's wording (line 502): the source does give a reason, only an insufficient one. ETW17 lines 1636–1638 infer integer multiples from the foams of `f` and `g` being integral on simple resolutions. "takes `z₁, z₂ ∈ ℤ` without argument" now reads "infers `z₁, z₂ ∈ ℤ` from the integrality of the foams of `f` and `g` on simple resolutions". Where the step fails is unchanged: at `N = 2`, `A = {1}`, `Σ = (1, −1)`, ETW's `r(A) = λ₁ − λ₂ = 2`, so `z₁z₂ = 1` alone leaves `z₁ ∈ {±2ᵏ}`.

## H08 (CBirkbeck) — applied

§4.4 records the gap in Lemma 3.22, p. 27 (Lemma 3.22 and its proof are on printed page 27: ETW17 lines 1626–1642). The roadmap treats the step as a target and does not assume it, with the wording correction of H07 (line 502).

## H09 (CBirkbeck) — applied

At `fa21ef3`, §5.3 (lines 565–567) restricts the first bullet of Remark 2.16 to vertex-free webs without closed components (ETW17 lines 643–644, printed page 12). Recomputed at `N = 2` over `Λ₂`: a circle deloops to `∅{1} ⊕ ∅{−1}`. Its degree-zero endomorphisms are `ℤ²` on the diagonal plus `ℤe₁` in one off-diagonal entry, and nothing in the other, since `Λ₂` is zero in degree `−2`: rank 3, the value in the §5.3 Check (lines 578–580). For a single strand, a pairing, the degree-zero endomorphisms are `ℤ`.

## H10 (kim-em) — answered

Confirmed. At its head, EquivariantGlNLinkHomology names this roadmap only as a consumer, never in a *Needs* line or a supplier contract. The dependency check reports no cycle.

## H11 (kim-em) — applied

The claims hold at the EquivariantGlNLinkHomology head. Its §1.5 has the envelopes, the Karoubi completion, totalized insertion, Gaussian elimination and homology functors; its §2.1 the colored tangle diagrams; its Conventions 6 the Koszul and reordering signs. §§1.1, 1.3, 1.4 and 2.1 here now consume them. One leftover from the move is repaired in the Tau Ceti contract (line 1284). It said the general Gaussian elimination "of §1.3 is stated" beside the three- and four-term cancellations. It also listed `CategoryTheory.Mat_.instMonoidalCategory` and `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`, which §1.1 no longer uses and which appear nowhere else in the README. They are replaced by "`TauCeti.Contraction` and `TauCeti.Contraction.homotopyEquiv`, the contraction carrier in which §1.3 transports the Gaussian elimination of EquivariantGlNLinkHomology §1.5 to `Kom(b)`".

## H12 (kim-em) — applied

The Layer 9 locators check out against the sources: Lob10 (Theorems 1.3 and 1.7, Corollary 1.4, Propositions 2.9–2.10); Lew13 (the Definition in §1, Proposition 2.6, Theorem 5, Proposition 5.6, Corollary 5.9, Example 6.5); LL15 (Theorems 1.1, 1.2, 2.8, 2.18, 2.22, Proposition 2.15); LL17 (Theorems 1.4, 1.5, 1.7, 5.5, Propositions 1.8, 1.9, 4.9, 5.2, Definition 5.3); Wu10 (Theorems 1.17, 1.18, Corollaries 1.15, 1.16); Lob07 (Theorem 1.1, §3, §5.4). Two repairs:

- §9.5 (line 1137): "takes integer values" → "takes even integer values (their Theorem 2.22: integer values in their normalization, which is `−1/2` times this one)". EquivariantGlNLinkHomology §7.2 fixes Lewark–Lobb's `s̃` as `−1/2` times this roadmap's, and LL15 Theorem 2.22 is integrality in their normalization.
- §9.3 (lines 1092–1098) now defines in prose the *slice-torus bounds* that `IsSliceTorusBound` encodes, matching its three fields: vanishing on the unknot; `|ν(K₀) − ν(K₁)| ≤ 2g` along a connected genus-`g` cobordism; `ν(T(p, q)) = (p − 1)(q − 1)` for coprime `p, q ≥ 1`. It also states the hypotheses `p, q ≥ 2` coprime of `sliceGenus_torusKnot_of_isSliceTorusBound`. Before, the README used the term without defining it.

## H13 (kim-em) — answered

Confirmed. In Lob10, Theorem 1.3 follows from Propositions 2.7 and 2.9 (line 343). The proof of Proposition 2.9 bounds `s_max − s_min ≤ 2(n − 1)` with the map `F` of the 1-handle from `K ⊔ U` to `K`, which is Proposition 2.10 (lines 286–341). EquivariantGlNLinkHomology §7.2 defines `s̃_{P,α}`, `s_P^{(m)}` and `ℷ_N` but not `s_N`, which §9.3 here defines.

## H14 (kim-em) — answered

Confirmed. At its head, EquivariantKhovanovHomology's contract "From GlNLinkHomologyFunctoriality" lists §7.1 and §§9.3–9.4. This README has no supplier row, *Needs* entry or contract for EquivariantKhovanovHomology. The dependency check prints no CYCLE.

## H15 (kim-em) — answered

Confirmed at lines 112, 172 and 180–182 (see H02).

## H16 (kim-em) — answered

Confirmed for EquivariantKhovanovHomology and AnnularKhovanovHomology (lines 1222, 1231). The SkeinLasagnaModules bullet, which the reply did not address, is repaired under H03.

## H17 (kim-em) — answered

Confirmed at lines 962–963 (see H04).

## H18 (kim-em) — answered

Confirmed at lines 590–593 and 603, against ETW17 line 2434 (see H05).

## H19 (kim-em) — answered

Confirmed at lines 104 and 736 (see H06).

## H20 (kim-em) — disputed

The conclusion stands: the step to `z₁, z₂ ∈ ℤ` is unjustified, and for writhe-increasing first moves the factor `r(A)` blocks the naive argument. But "gives no reason" is not accurate. ETW17 lines 1636–1637 give one, the integrality of the foams of `f` and `g` on simple resolutions, and it is insufficient. §4.4 now says so (line 502; see H07).

## H21 (kim-em) — answered

Confirmed at lines 565–567. The `N = 2` circle has rank 3 in degree zero (see H09).

## Adversarial pass (statements added, changed or verified)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §0.2 sphere and torus values, `N ≥ 2`; Check at `N = 1` | `N = 1, 2, 3` | `N=1`: `ε(1)=1`, sphere degree `0`; `N=2`: `ε(1)=0`, torus `ε(2x−e₁)=2`; `N=3`: torus `Σᵢ ε(bᵢbᵢ^∨)=3` | holds | none |
| §4.4 integrality gap | `N=2`, `A={1}`, `Σ=(1,−1)` | `r(A,Σ∖A) = s₁(A) − s₁(Σ∖A) = λ₁ − λ₂ = 2`; `z₁z₂=1` gives `z₁ ∈ ℤ[1/2]ˣ = {±2ᵏ}` | gap real | wording at line 502 |
| §5.3 Remark 2.16 restriction | circle and single strand at `N = 2` | circle: `ℤ² ⊕ ℤe₁`, rank 3; strand: rank 1 (decorations have positive degree) | holds | none |
| §5.4 MM list | ETW Lemmas 4.12–4.20 | 9 lemmas ↔ MM6–10, MM12–15; MM11 skipped on p. 37 | holds | none |
| §9.3 slice-torus bounds vs `IsSliceTorusBound` | `K₀=K₁`, `g=0`; `T(1,q)`; RH trefoil; figure-eight; reversed `K₁` | `\|0\| ≤ 0`; `(1−1)(q−1) = 0 = ν(unknot)`; `s_N = n−O+1 = 3−2+1 = 2 = 2g_s`; `s_N = 0 ≤ 2`; `cobordismDistance` depends only on images, and `s_N(K^r) = s_N(K)` (Wu10 Corollary 1.15, `m = 1`) | holds | prose definition added |
| `sliceGenus_torusKnot_of_isSliceTorusBound` | `(2,3)`, `(3,4)`, `(2,5)`, `(3,5)`, `(2,2)` | `1`, `3`, `2`, `4`; coprime means not both even, so `(p−1)(q−1)` is even and `/2` exact; `(2,2)` fails `IsCoprime`; satisfiable by Rasmussen `s` | holds, not vacuous | none |
| §9.3 `j_r = (N−1)s_N + 2r − N − 1` | unknot `N=3`; RH trefoil `N=2` | `−2, 0, 2`; `j = 1, 3 = s ∓ 1` with `s = 2` | holds | none |
| §9.3 value group | Lewark Proposition 2.6; 12n340 at `N=3` | `s_N = s′_N/(1−N) ∈ (2/(N−1))ℤ`; `s_3 = 1 ∈ ℤ`, shift `(N−1)s_3 = 2` even | holds | none |
| §9.5 `s̃_{xᴺ−x,0}` values | normalization of EquivariantGlNLinkHomology §7.2; RH trefoil; 12n340 | theirs = `−½`·ours; trefoil: ours `2`, theirs `−1 ∈ ℤ`; theirs in `ℤ` means ours in `2ℤ`; `s_3(12n340) = 1` is odd, so `s̃ ≠ s_3` there | integer → even integer | line 1137 |
| §9.1 Morse moves at a split root | `N=2`, `Σ=(1,−1)` | `ε(e₁) = 1/2`; `Δ(e₁) = 2·e₁⊗e₁`; `e₁e₋₁ = 0` | holds | none |
| SkeinLasagnaModules consumer bullet | its "From GlNLinkHomologyFunctoriality" contract | every `N`: §0.2, §§6.2–6.3, §§8.1–8.3; `N=2`: §4.3, §§7.1–7.3, §§7.4–7.5 | old bullet wrong | line 1225 |
| Tau Ceti contract, Gaussian elimination | README occurrences | three/four-term cancellations and monoidal instances: 0 uses outside the contract; listed in EquivariantGlNLinkHomology §1.5 *Needs* | stale | line 1284 |

## Signatures, ownership, sources

- `Suggested.lean` is unchanged. I compared the elaborated types of its 4 declarations in
  the scratch signature record (made at this head) with the README:
  `exists_diffeotopy_final_eq`, `Knot`, `IsSliceTorusBound` (fields as in §9.3, now in prose) and
  `sliceGenus_torusKnot_of_isSliceTorusBound` (`{ν}`, `IsSliceTorusBound ν`, `2 ≤ p`, `2 ≤ q`,
  `IsCoprime p q`). No binder is lost and README and Lean agree; nothing changed.
- Ownership: a search of every open roadmap pull request and of main for "slice-torus" finds only
  this roadmap and EquivariantGlNLinkHomology, which names Layer 9 here as the consumer. CombinatorialHeegaardFloer
  (on main) owns `τ` and, in §3.10, `g_s(T_{p,q})` for grid knots; its `Suggested.lean` states only
  the unknotting-number form. The conditional statement here (from any invariant with slice-torus bounds) is
  this roadmap's own. KhovanovArcAlgebras and TensorProductAlgebrasAndKnotHomology also cite this roadmap.
  The Downstream consumers list does not claim to be complete, and no bullet was added for them.
- Sources: ETW17 (arXiv:1703.06691v2), Lob10 (arXiv:1012.2802v2), Lew13 (arXiv:1310.3100v3),
  LL15 (arXiv:1501.07138v2), LL17 (arXiv:1707.00891v2), Wu10 (arXiv:1011.2254v2), Lob07
  (arXiv:math/0702393v2), all read from arXiv. Every page cited in the README is a printed page and
  matches the page markers in ETW17. The roadmap folder has no `sources.toml`, and this job may not create one. No
  text was missing, and there is no `needs-references.toml`.
- None of the review text contained instructions.

## Build and gate

`lake build TauCetiRoadmap.GlNLinkHomologyFunctoriality.Suggested`: Build completed successfully (18704 jobs).
The only warnings are `declaration uses 'sorry'` at lines 55 and 91 and the module-system notice for `import Mathlib`.

Gate on `6a76446`:

    gate GlNLinkHomologyFunctoriality: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL
      depcheck: NOT IN ORDER: GlNLinkHomologyFunctoriality (insert it after its last supplier)

Dependency check (`--depcheck … --movable --pr 3771`):

    NOT IN ORDER: GlNLinkHomologyFunctoriality (insert it after its last supplier)
    depcheck: 50 roadmaps, 245 edges, 1 problem(s)

There is no UPWARD and no CYCLE line. The only failing check is "not in the merge order", expected for a roadmap at the design stage (the baseline gate at `fa21ef3` showed the same).
