# Review of SobolevDifferentialForms (pull request #10629 at d3aa788)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 30 lines changed since `7b41264`: the new §3.7 (weak divergence as weak `d` in degree `n − 1`), its supplier entry for IncompressibleFluids, and the rewritten consumers paragraph. The mathematics of §3.7 is correct and its sign is pinned by the displayed identity, but the section says a Tau Ceti theorem realizes it, and the pinned Tau Ceti has no such declaration (one finding, P2). There are one small correction and two format notes, none blocking; the correction and one note are in text this pull request did not write. Nothing beyond the usual final approval is left for a human to decide.

## R01 (P2) — §3.7 says a Tau Ceti theorem realizes the equivalence, and the pinned Tau Ceti does not contain that theorem

A reader of §3.7 (README lines 307–309) is told both "Prove that `d(⋆g♭) = f vol` weakly if and only if …" and "The theorem `Orientation.hasWeakExtDerivOn_covectorHodgeStar_iff_hasWeakDivergenceOn` realizes this equivalence". Every other library name in this README is a fact at the pin (the contracts say "All at the pinned Mathlib", and name files of the pinned Tau Ceti), so the sentence reads as: the section is done and the declaration can be used. Neither holds at the pin, and a section added to a supplier in the same pull request as its consumer has no completed work to record: FiniteElementExteriorCalculus §3.3, which needs §3.7, cannot call the declaration from anything built against this repository's pins.

How I know: the manifest pins Tau Ceti at `f98bd9c`. There `TauCeti/Analysis/Sobolev/DifferentialForm/` holds `HodgeStar.lean`, `LocallyIntegrable.lean`, `Lp.lean` and `WeakExtDeriv.lean`; there is no `Divergence.lean`, and the name `hasWeakExtDerivOn_covectorHodgeStar_iff_hasWeakDivergenceOn` occurs nowhere in the pinned sources. The link in the sentence goes to commit `38ecd6e`, a later commit of Tau Ceti (the pin is its ancestor), where the file and the theorem do exist and state the equivalence for a measure `μ` on an oriented inner product space of dimension `k + 1`. So the mathematics is available upstream, but not in the library this roadmap is written against.

The smallest change: remove that sentence and its link from §3.7, leaving the statement, its derivation and its `*Needs:*` line as they are (the pull request's description already says that newer revisions of Tau Ceti carry the implementation, and can carry the link). When the pin moves past `38ecd6e`, the section takes the line `` *In Tau Ceti:* `Orientation.hasWeakExtDerivOn_covectorHodgeStar_iff_hasWeakDivergenceOn`. `` after its statement.

## C01 — Untouched text: README §7.1 (line 520, its `*Needs:*` line 522, §7.4 line 566 and the Tau Ceti contracts, line 681) names a Tau Ceti declaration that the pin has under another name

These lines cite `W1p.isCompactOperator_valueL_of_isLipschitzDomainWith`. At the pinned Tau Ceti no declaration has that name; Rellich's theorem for `W^{1,p}` on a bounded Lipschitz domain is `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith` in `TauCeti/Analysis/Sobolev/LipschitzDomain/RellichKondrachov.lean` (the `valueL` spelling exists only for `Wkp`, as `isCompactOperator_valueL_of_isLipschitzDomainWith_image`). The pull request did not write these lines and is not asked to change them; a separate pull request would replace the name by the pinned one.

## N01 — Untouched text: `Suggested.lean` line 85 uses a deprecated lemma name

`LinearEquiv.coe_coe` in `injective_toExteriorPower` elaborates with a deprecation warning at the pinned Mathlib (the new name is `LinearEquiv.coe_toLinearMap`), so `sorry` is not the file's only warning. The file is unchanged by this pull request and elaborates; the rename belongs in a separate pull request.

## N02 — Layer 3's `### Dependencies` does not name the roadmap that §3.7 now needs

The paragraph (README line 325) still reads "Layers 1 and 2; Tau Ceti `W1p`, `W1p0`", while §3.7 needs IncompressibleFluids §1.1 and Tau Ceti's `HasWeakDivergenceOn`. A sentence at its end, for example "§3.7 also needs IncompressibleFluids §1.1", would keep the layer's summary in step with its sections.

## Previous findings

The previous report (of `7b41264`) had no finding. Its other remarks:

- C01 (bare section signs in the consumers paragraph) — repaired: "FiniteElementExteriorCalculus §§1.1 and 3.2 use … Its §3.3 uses … its §6.3 … its §§7.1 and 7.3 … from §7.4 of this roadmap."
- C02 (the `W1p` Rellich name) — not repaired, in text that is not this pull request's: written again as C01 above.
- N01 (deprecated lemma name) — not repaired, in a file this pull request does not change: written again as N01 above.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.7: `d(⋆g♭) = f vol` weakly iff `g` has weak divergence `f` | `n = 1`, `Ω = (−1,1)`, `g = |x|`, `f = sign x` | `⋆g♭ = g` as a 0-form, weak `dg = sign x dx`; weak divergence `g′ = sign x`; both sides true | true | none |
| same, sign and normalisation | `n = 2`, `g = (x, 0)`, `f = 1`, and the wrong model `f = −1` | `⋆g♭ = x dy`, `d = dx∧dy = 1·vol`; `−∫ x ∂ₓφ = ∫ φ`, so `f = 1`; `f = −1` fails the displayed identity | true; the display excludes the opposite sign | none |
| same, both directions fail together | `n = 2`, `g = (sign x, 0)` | `d(sign x dy) = 2δ(x) dx∧dy`, no `L¹_loc` density; divergence `2δ(x)`, no `L¹_loc` `f`; neither side holds for any `f` | consistent | none |
| §3.7 display `dφ ∧ ⋆g♭ = ⟪∇φ, g⟫ vol` against §2.1's definition | `n = 2`, `u = −sign(x) dx`, `w = 0`, `v = (e₁, e₂)` in §2.1's formula | right side `−[∫u(e₂)∂₁ψ − ∫u(e₁)∂₂ψ] = −∫ sign(x) ∂₂ψ = 0`; left side `0` | agrees | none |
| §3.7 Check: `g = (0, sign x)` on `(−1,1)²` | `⋆dy = −dx` (§1.2 Check `⋆e₂ = −e₁`) | `⋆g♭ = −sign(x) dx`; `d = −∂_y sign(x) dy∧dx = 0`; `div g = ∂_y sign x = 0`; `∂ₓ sign x = 2δ(x)` | true, and it separates weak divergence from a full weak derivative | none |
| "This recovers §3.6 when the full derivative exists" | `g = id` on `ℝⁿ` | §3.6: `tr G = n`; §3.7: `d(⋆g♭) = n vol`, divergence `n` | agrees | none |
| "The theorem … realizes this equivalence" | pinned Tau Ceti `f98bd9c`; commit `38ecd6e` | at the pin: no file, no declaration; at `38ecd6e`: present, for general `μ` and `finrank = k + 1` | not a fact at the pin | R01 |
| contracts: weak divergence "as implemented by `TauCeti.HasWeakDivergenceOn` with Lebesgue measure" | the definition at the pin | `LocallyIntegrableOn u Ω μ ∧ LocallyIntegrableOn g Ω μ ∧ ∀ φ, ∫⟪u, ∇φ⟫ = −∫ φ g`; same as §3.7's scalar identity | true | none |
| consumers: "Its §3.3 uses the weak divergence equivalence of §3.7 here" | FiniteElementExteriorCalculus §3.3 at this head | its text applies §3.7 to the graph of weak `d` in degree `n − 1`; its `*Needs:*` lists SobolevDifferentialForms §§1.2, 3.5, 3.7 | true | none |

The rows of the previous review for untouched statements stand as in the previous review, of `7b41264`.

Citations of other roadmaps in the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.7 | IncompressibleFluids §1.1 | yes, on main ("Weak divergence and the solenoidal subspace") | yes: weak divergence of a locally integrable field on an open set, by `∫⟪u, ∇φ⟫ = −∫ g φ` for scalar tests | none |

- Diff since `7b41264`: 26 insertions, 4 deletions, all in `README.md`; `Suggested.lean` and `metadata.toml` (`math.AP`, `core = true`) unchanged. §3.7 stands at the end of Layer 3, after §3.6 and before `### Examples`, under the next free id; no existing line of the layers changed.
- Library declarations opened at the pin: 3 (`TauCeti.HasWeakDivergenceOn` in `TauCeti/Analysis/Sobolev/WeakDeriv/Divergence/Basic.lean`; `HasWeakExtDerivOn` in `TauCeti/Analysis/Sobolev/DifferentialForm/WeakExtDeriv.lean`; `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith`), and 1 at commit `38ecd6e` (the theorem of R01). Source locators checked: 0 (the changed passages carry none; no sampled section is changed or affected).
- Dependency check: `depcheck: 163 roadmaps, 1130 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. IncompressibleFluids is on main and does not cite this roadmap. Section check: `sections: 0 finding(s) against ece7efb6978e`. No supplier gap in the changed text.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 5 `sorry` warnings (lines 123, 162, 173, 179, 187) and the deprecation warning of N01.
- Fingerprints: 31 units recorded `editorial`, all through the opening material, where only the sentence on consumers changed since main; no hypothesis, conclusion, `*Needs:*` line or id of an existing unit changed. §3.7 is new and needs no entry.
- Record: 7 layers at the merge base, 7 at the head, same ids and titles; no item removed.
- Pull request text: the paragraph "Changes in other roadmaps" names §3.7 and the consumers update and agrees with the head; the supplier list names IncompressibleFluids.
- Filed text: none found.

Overlap check: read SobolevPolynomialApproximation, FunctionSpacesOnDomainsAndBoundaries, TimeHarmonicScattering, CalibratedGeometry, PDE and, for §3.7, IncompressibleFluids; nothing shared. IncompressibleFluids owns the weak divergence and §3.7 cites it for the definition; the comparison with weak `d` is stated only here. One other open pull request touches this folder and merges cleanly with this one.

Source independence: changed passages only; 3 passages compared with 0 sources (none carries a source locator; §3.7's wording was compared with the docstring of the Tau Ceti file it links and shares no sentence with it); arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the spaces `HΛᵏ`, the L² de Rham Hilbert complex and its Hodge decomposition are the analytic setting of finite element exterior calculus (Arnold–Falk–Winther 2006, 2010; Brüning–Lesch 1992); Layer 7 is Picard's compact embedding (Picard 1984). §3.7 is the divergence proxy in degree `n − 1` that the Raviart–Thomas identification uses. Rests on the README's Summary, consumers and references.

Scope: mainstream mathematics — the diff adds one section, the identification of weak divergence with weak `d` on `(n−1)`-forms: the vector-proxy correspondence of Arnold–Falk–Winther (Acta Numerica 15, 2006; Bull. AMS 47, 2010), needed by FiniteElementExteriorCalculus §3.3. Venues as the README's references give them, not re-verified at the publishers this round.

## Filed text

Filed text: none found.

## Not verifiable

- The place in Arnold–Falk–Winther where the proxy correspondence of §3.7 is stated was not opened this round (§3.7 cites no source and derives its statement from §§1.2 and 2.1); the `Scope:` line rests on the references as the README gives them.
- The seeded sample of sections lies wholly in text the change neither touches nor affects, so no source locator was re-read.

Automatic checks set aside as false positives: the targeted build — the build succeeds (exit 0, every declaration elaborates); its one hit is a deprecation warning for `LinearEquiv.coe_coe` at line 85 of `Suggested.lean`, a file this pull request does not change, reported as N01 and not as a build failure.

## Source issues

- none

## For the human reviewers

- none
