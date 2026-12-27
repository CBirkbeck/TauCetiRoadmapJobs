# Review of LocalFieldsRamificationPartII (pull request #9181 at 135ae01)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains. The 139 changed lines since `2a39658` come from merging main; the completion comparison and the replacement of the characteristic-p supplier gap check out. There are three small corrections and two format notes, none blocking; no question remains for human reviewers beyond final approval.

## C01 — The seven fingerprint entries no longer classify this folder's changes

The classifications would not carry the recorded completion forward. In `goals/fingerprint-changes/DefectOfValuedFields-bc7bad19.toml`, lines 58–110, the seven entries for Layer 5 and §§5.1–5.6 retain earlier fingerprint pairs. For example, §5.1 records `da97729efd10 → e909013ded32`, whereas the present transition is `5e5ce9e60ef6 → 2187cd892a64`; Layer 5 records `3580366983fd → 1c46053011e8`, whereas its transition is `61bb20dbfffb → 4f1170cfe893`.

Refresh these entries with `tauceti-roadmap fingerprints --pr 9181 --kinds FILE`. Their intended `editorial` classification remains appropriate: the added Dependencies sentence specifies §5.7's inputs and changes no requirement of §§5.1–5.6.

## C02 — Three pull requests still assign different additions the id §5.7

`TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, line 1441, assigns §5.7 to *Graded rings of valuations*. In the same file at their heads, #8690 line 1385 assigns it to *Overrings and convex subgroups*, and #9170 line 1385 to *The graded ring of a valuation and Gauss valuations*. Every pull request after the first to merge renumbers its addition and its citations. The description now explicitly records this, including this folder's internal mentions, and states the order #8690 → #9170 → #9181; this is a remaining merge-time correction, not a blocker.

## C03 — Untouched text: README §2.1 and the supplier contracts retain two source-descent gaps

`TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, line 593 and lines 2033–2039, still requests finite-presentation descent and étale descent from SchemeAndStackFoundations rather than citing supplying sections. These passages are inherited from main. A separate pull request would state the general results as new sections at the end of that supplier's Layer 1 and cite them, or state them here. The former characteristic-p gap has been replaced by ProfiniteCohomology §11.9 and needs no correction.

## N01 — In §5.7(b), the letters for monomials, degrees and weights overlap

In `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, lines 1470–1488, `χ` names both the monomial basis and an injective map, while `γ` names both a degree and a weight. Distinct letters would remove this ambiguity.

## N02 — The README still does not name the Gauss-valuation target

`TauCetiRoadmap/LocalFieldsRamificationPartII/Suggested.lean`, line 250, declares `exists_gaussValuation_addMonoidAlgebra`; §5.7(b) of the README could name it so readers can match the statements.

## Previous findings

The review of `2a39658` had no P1 or P2 findings. Its other remarks are accounted for here:

- C01 — repaired: the description now lists the LocalFieldsRamificationPartII Dependencies, supplier-contract, consumer and reference additions before saying nothing else changes.
- C02 — partly repaired: the description names all three §5.7 adders, their merge order and the citations to renumber; the collision remains until rebasing (C02 above).
- C03 — partly repaired: ProfiniteCohomology §11.9 replaces the characteristic-p gap; the two inherited source-descent gaps remain (C03 above).
- N01 — not repaired: §5.7(b) still uses `χ` for two objects and `γ` for a degree and a weight (N01 above).
- N02 — not repaired: the README still contains no occurrence of `exists_gaussValuation_addMonoidAlgebra` (N02 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.5 and its supplier contract: characteristic-p cohomological bound | `F = 𝔽_p`; separably closed `F` | `H² = 0` in both; `cd_p = 1 ≤ 1` and `0 ≤ 1` | §11.9 supplies both conclusions | inherited citation repair |
| §4.1's root-control input to §4.6 | `f = g = X²−1`, 2-adic valuation | conjugate separation `v(2)=1`; tolerance `2>1` pairs `1` only with `1` | strict Krasner threshold retained | inherited consumer pointer |
| §4.6 separable closedness; `mem_range_algebraMap_completion_of_isSeparable` | complete `K = 𝔽₃((t))`, `x=t` | `x` has degree `1`; `algebraMap(t)=t`; range membership true | Lean hypotheses retain henselianity and ultrametricity | inherited target |
| §4.6 finite Galois correspondence and restriction | `K=𝔽₂((t))`, `E=𝔽₄((t))` | `K̂=K`; `E·K̂=E`; degrees `2=2`; groups `C₂=C₂` | bijection and restriction agree | inherited target |
| §4.6 approximation route and splitting field | `n=[F:K̂]`, `g` monic of degree `n`, close root `β` | `n ≤ [K̂(β):K̂] ≤ n`; thus degree `n`; splitting-field base change equals `F` | proves the needed normal extension exists | inherited route |
| §4.6 group comparison; `nonempty_absoluteGaloisGroup_completion_equiv` | complete `K=ℚ₇`; `E=K(√7)` | restriction fixes both automorphisms of `E/K`; `C₂ → C₂` is identity | full comparison specializes correctly | inherited target |
| §4.6 nonhenselian negative control | `K=ℚ`, 7-adic; `X²−2` | `3²−2=7`, derivative `6≠0 mod 7`; root in `ℚ₇`, absent in `ℚ`; quadratic counts `∞` versus `3` | henselianity is necessary | inherited Check |
| §4.6 incomplete positive control | henselization `H_p ⊂ ℚ_p` | completion `ℚ_p`; `H_p` countable, `ℚ_p` uncountable; restriction has kernel `1` and full image | completeness is unnecessary | inherited Check |
| §4.6 inseparable negative control | `F₀=𝔽_p(t,s^p)`, relative separable closure `K` in `𝔽_p((t))` | `[F₀(s):F₀]=p`; `[K(s):K]=p`; `s^p∈K`, `s∉K`; completion `𝔽_p((t))` | separable closedness does not imply algebraic closedness | inherited Check |
| §5.7(b), notation and Lean correspondence | trivial valuation, `M=ℕ`, additive weight `γ(n)=n` | `v_γ(1+X)=0`; `v_γ(X)=1`; `v_γ(X+X²)=1=0+1` | weight and degree distinguished mathematically | N01–N02 only |

The rows for untouched statements stand as in the previous review, of `2a39658`.

- Sources: checked gks26 Lemma 2.33 and Proposition 2.34 with its proof, printed pp. 18–19 (including the seeded §4.6 target); §4.1 changes only its consumer pointer. No locator is flagged unverified.
- Pinned declarations opened: Mathlib `IsKrasner` and `IsKrasner.of_completeSpace` (`Mathlib/Analysis/Normed/Field/Krasner.lean`, lines 57, 118), the completion's `NormedField` instance (`Mathlib/Analysis/Normed/Module/Completion.lean`, line 86), `spectralNorm.normedField` (`Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean`, line 749), `AlgEquiv.restrictNormalHom` (`Mathlib/FieldTheory/Normal/Defs.lean`, line 195), `Field.absoluteGaloisGroup` (its Mathlib file, line 44).
- Signatures: elaborated `#check @name` for all 19 declarations in one copy; the two inherited completion targets retain all three field hypotheses. Neither closes with `simp`, `rfl` or `infer_instance`; the library matches inspected supply no immediate proof.
- Checks: the worker's targeted build and supplier-gap check pass, with two inherited gaps and no new gap. Direct `lake env lean` elaboration succeeds with twelve `sorry` warnings only. My dependency check: `depcheck: 179 roadmaps, 1068 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against 7b4807105a16 (CYCLE, UNRESOLVED and HELD block)`.
- Base comparison: 152 insertions, no deletions; all seven layers and existing items retained. The 139-line incremental change is inherited from main; the PR's §5.7 addition is unchanged. No diff outside the five authorized folders and their fingerprint record. Metadata has `core = true`.
- Fingerprints: seven current transitions are unclassified because the recorded pairs are stale; their intended editorial kinds remain substantively correct. The title and description now accurately identify this folder's additions and its shared-folder order.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | ProfiniteCohomology §11.9 | yes, main, line 3175 | yes: `H²=0` and `cd_p≤1` in characteristic `p` | all fields, not just finite fields |
| Layer 3 Dependencies | ProfiniteCohomology Layer 11, §11.9 | yes, main, lines 2610, 3175 | yes | characteristic-p input now owned |
| Layer 3 Dependencies | ProfiniteProPGroups Layers 2, 5 and 6 | yes, Completed, lines 354, 885, 1246 | yes: Sylow theory, extension/cohomology interfaces and pro-p dimension | unchanged needs in edited paragraph |
| Scope comparison for 4.6 | DefectOfValuedFields §4.1 | yes, main, line 763 | yes: arbitrary-height separable closedness | comparison only; §4.6's proof uses local §4.1 |
| 5.7 | this layer's *The graded ring of a valuation and Gauss valuations* | yes, #9170, README line 1385 | yes: clauses (a)–(e) | title citation retained; merge order explicit |
| 5.7(b) | ClassicalAdicEtaleCohomology §5.3 | yes, main, lines 3055, 3091 | yes: multiplicative radius-one Gauss valuation | arbitrary ordered value group |

Affected consumers resolved: PadicallyClosedFields Layer 7, lines 473–486, and GaloisCharacterizationOfPadicallyClosedFields Layer 5, lines 678–693, explicitly apply §4.6 to henselian height-one fields. Their conclusions need precisely this completion comparison.

Overlap check: read DefectOfValuedFields, GaloisCharacterizationOfPadicallyClosedFields, RamificationOfCompleteDiscretelyValuedFields and AdicCoefficientsAndComparisonsPartII, with the graded-ring supplier at #9170. DefectOfValuedFields owns the arbitrary-height extension; this roadmap owns the height-one comparison, used by GaloisCharacterizationOfPadicallyClosedFields. RamificationOfCompleteDiscretelyValuedFields owns the complete discrete ramification theory; AdicCoefficientsAndComparisonsPartII consumes tameness for alterations. The graded-ring supplier remains #9170's named section. The recorded #8690/#9170 conflicts and shared id are addressed by the explicit merge order; no dropped cited id or second copy appears.

Source independence: changed passages only. Six passages compared with gks26 and Mathlib's spectral-norm text: mathematical statements, the approximation and inverse-limit steps, the two completion docstrings and the norm contract; no copied expression found. The largest source in the changed source-located mathematics is gks26; temkin17 remains the overall principal source as in the previous review. Contents not compared anew: no layer was added, removed or reordered.

Research link: §5.7 is the graded algebra of a valuation and its transcendence degree (Teissier 2003, §2.3 and Proposition 3.5, after Spivakovsky and Piltant), a tool of the valuative approach to local uniformization; the roadmap's tameness theorem is the input of Temkin 2017. Rests on the README and on Teissier 2003 as read.

Scope: mainstream mathematics — valuation theory. The headline tameness theorem is Temkin, Annals of Mathematics 186 (2017), 97–126, verified from the print's own header. §5.7 rests on Teissier, Fields Institute Communications (AMS, 2003), with the series named on the arXiv text's header. No cited author matches the pull request's author.

## Not verifiable

- Serre, *Galois Cohomology*, II §2.2, Proposition 3: settled as uncertified; the replacement supplier §11.9 and its stated route were read, not Serre's text.
- The previous review's source limitation for §5.7(b) and the first two clauses of (c) stands: these unchanged clauses have derivations, but no refereed locator was certified for them.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder flags SaturationAndQuantifierElimination's README and Suggested.lean; that folder is explicitly part of this pull request and has its own review.

## Filed text

Filed text: none found.

## Source issues

- **Misprint** in gks26 at Proposition 2.34, proof, printed p. 19: the source says the Krasner threshold maximizes over every automorphism, including the identity; it should exclude the identity, whose contribution is infinity; affects the proof.
- **Gap** in gks26 at Proposition 2.34, proof, printed p. 19: the source sends `K(β)` to `F` without establishing normality over `K`; it should use the splitting field and linear disjointness to identify it with `K(β)`; affects the proof.

## For the human reviewers

- none
