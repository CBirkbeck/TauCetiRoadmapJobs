# Review of SobolevDifferentialForms (pull request #10629 at 7b41264)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `ece7efb`. The change rewrites two passages of `TauCetiRoadmap/SobolevDifferentialForms/README.md`, the last sentence of the Summary's paragraph on neighbouring roadmaps and the paragraph under `## Downstream consumers`; it adds no section, target, source or Lean declaration, and every consumer it names was opened and uses what the text says. Accepted: no finding, two small corrections (one in untouched text) and one format note (untouched text), none blocking. Nothing beyond the usual final approval is left for a human to decide.

## C01 — The consumers paragraph cites two roadmaps' sections with the same bare sign, so three of its four citations read as sections of this roadmap that say something else

In `## Downstream consumers` (README lines 583–586) the parenthesised sections "(§§1.1 and 3.2)", "(§6.3)" and "(§§7.1 and 7.3)" are sections of FiniteElementExteriorCalculus, while "from §7.4" in the next sentence is this roadmap's own. A reader of this README takes a bare `§` as its own: there §3.2 is "Zero boundary values" (gluing is §5.4), §6.3 does not exist (Layer 6 has 6.1 and 6.2), and §§7.1 and 7.3 are Gaffney on the cube and Picard's embedding, not the Hodge theory and finite-dimensional harmonics of §§6.1 and 7.4. I checked the intended reading against the consumer: FiniteElementExteriorCalculus §1.1 needs §1.1 here, its §3.2 needs §§2.1, 3.1, 3.4, 5.1 and 5.4, its §6.3 needs §§2.1 and 4.1, and its §§7.1 and 7.3 need §§6.2 and 7.4.

The smallest change names the roadmap at each parenthesis, for example "(FiniteElementExteriorCalculus §§1.1 and 3.2)", "(its §6.3)", "(its §§7.1 and 7.3)", and "from §7.4 of this roadmap".

## C02 — Untouched text: README §7.1 (line 504 and its `*Needs:*` line) names a Tau Ceti declaration that the pin has under another name

§7.1 cites `W1p.isCompactOperator_valueL_of_isLipschitzDomainWith` twice. At the pinned Tau Ceti no declaration has that name; Rellich's theorem for `W^{1,p}` on a bounded Lipschitz domain is `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith` in `TauCeti/Analysis/Sobolev/LipschitzDomain/RellichKondrachov.lean` (the `valueL` spelling exists only for `Wkp`, as `TauCeti.Wkp.isCompactOperator_valueL_of_isLipschitzDomainWith_image`). The pull request did not write this line and is not asked to change it; a separate pull request would replace the name by the pinned one.

## N01 — Untouched text: `Suggested.lean` line 85 uses a deprecated lemma name

`simp only [..., LinearEquiv.coe_coe]` in `injective_toExteriorPower` elaborates with a deprecation warning at the pinned Mathlib (the new name is `LinearEquiv.coe_toLinearMap`), so `sorry` is no longer the file's only warning. The file is unchanged by this pull request and still elaborates; the rename belongs in a separate pull request.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §7.4 Poincaré inequality `‖u‖ ≤ c‖du‖` on `HΛᵏ ∩ (ker d)ᗮ`, cited by the new consumers text | `Ω = (0,1)`, `k = 0`, `u = cos πx` (mean zero) | `‖u‖² = 1/2`, `‖du‖² = π²/2`; holds with `c = 1/π`; constants excluded by `(ker d)ᗮ` | true | none |
| same, on `HΛᵏ₀ ∩ (ker d)ᗮ` | `Ω = (0,1)`, `k = 0`, `u = sin πx`; `k = 1` | `‖u‖² = 1/2`, `‖du‖² = π²/2`, `c = 1/π`; at `k = 1`, `d = 0`, `(ker d)ᗮ = 0`, `0 ≤ 0` | true | none |
| "MixedAndNonconformingFiniteElements §8.1 uses the continuous Poincaré inequality from §7.4" | hypothesis of that §8.1 against §7.4 | §8.1 assumes `‖z‖ ≤ c_P‖dz‖` on `(ker d)ᗮ`; its `*Needs:*` cites §7.4 for it; same form | true | none |
| "finite-dimensional harmonics" (§7.4) used by FiniteElementExteriorCalculus §§7.1, 7.3 | `Ω = (0,1)`, both complexes | `HΛ`: `ker d` on 0-forms = constants, dim 1; 1-forms all exact, dim 0. `HΛ₀`: 0 and `L²/{u' : u ∈ H¹₀}` = constants, dim 1 | agrees with the Check `1, 0` and `0, 1` | none |
| "the Gram fibre, weak derivative and gluing theorem for its assembled spaces" | sections the consumer's `*Needs:*` lines cite | §1.1 Covectors (Gram product), §2.1 weak `d`, §5.4 gluing; all exist at this head with those subjects | true | C01 (which roadmap the bare signs mean) |
| Summary: "uses the weak complex for conforming assembly and Hodge approximation" | consumer's Summary and supplier list | its §3.2 realises assembled spaces in `HΛᵏ`; its §§7.1, 7.3 use §§6.2, 7.4 | true | none |

Citations of other roadmaps in the changed passages (they are consumer statements, not `*Needs:*` items):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | FiniteElementExteriorCalculus §§1.1 and 3.2 | yes, in this pull request | yes: §1.1 needs §1.1 here; §3.2 needs §§2.1, 3.1, 3.4, 5.1, 5.4 | C01 |
| Downstream consumers | FiniteElementExteriorCalculus §6.3 | yes | yes: needs §§2.1 and 4.1 (pullback) | C01 |
| Downstream consumers | FiniteElementExteriorCalculus §§7.1 and 7.3 | yes | yes: both need §§6.2 and 7.4 | C01 |
| Downstream consumers | MixedAndNonconformingFiniteElements §8.1 | yes, on main | yes: needs §7.4 for the Poincaré inequality | none |

- Previous review: it read another pull request's head and recorded no finding, so there is nothing to check as repaired.
- Diff: 6 insertions, 6 deletions in `README.md` (lines 42–43 and 583–586); `Suggested.lean` and `metadata.toml` (`math.AP`, `core = true`) unchanged; no heading, layer or Lean declaration removed, added or retitled; nothing changed outside the folder beyond `TauCetiRoadmap/FiniteElementExteriorCalculus/` and the pull request's own fingerprint record.
- Dependency check: `depcheck: 160 roadmaps, 1110 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against ece7efb6978e`. No supplier gap in the changed text (no `gap:` token, no "must provide").
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 5 `sorry` warnings (lines 123, 162, 173, 179, 187) and the deprecation warning of N01.
- Fingerprints: 31 units recorded `editorial`. The only text shared by all of them that changed is the Summary sentence on consumers; no hypothesis, conclusion, `*Needs:*` line or id changed, so `editorial` is right for each.
- Library declarations opened at the pin: 3 (`TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith`, `TauCeti.W1p0.isCompactOperator_valueL`, `TauCeti.Wkp.isCompactOperator_valueL_of_isLipschitzDomainWith_image`). Source locators checked: 0, since the changed passages cite no source and no sampled section is changed or affected.
- Pull request text: the paragraph "Changes in other roadmaps" (consumers description updated, 31 editorial fingerprint changes, no target changed) agrees with the head; the title and the rest describe the other folder.
- Record: 7 layers at the merge base, 7 at the head, same ids and titles; no item removed.
- Filed text: none found.

Overlap check: read SobolevPolynomialApproximation, FunctionSpacesOnDomainsAndBoundaries, CalibratedGeometry, PDE (their scope and ownership lines on this roadmap); nothing shared. SobolevPolynomialApproximation and FunctionSpacesOnDomainsAndBoundaries hand Sobolev spaces of forms to this roadmap; CalibratedGeometry's forms are smooth forms on manifolds. One other open pull request touches this folder and merges cleanly with this one.

Source independence: changed passages only; 2 passages compared with 0 sources (neither carries a source locator or follows a source's wording); arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the spaces `HΛᵏ`, the L² de Rham Hilbert complex and its Hodge decomposition are the analytic setting of finite element exterior calculus (Arnold–Falk–Winther 2006, 2010; Brüning–Lesch 1992); Layer 7 is Picard's compact embedding (Picard 1984). Rests on the README's Summary, consumers and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets rest on Arnold–Falk–Winther (Acta Numerica 15, 2006; Bull. AMS 47, 2010), Brüning–Lesch (J. Funct. Anal. 108, 1992), Picard (Math. Z. 187, 1984); venues as the README's references give them, not re-verified at the publishers this round.

## Filed text

Filed text: none found.

## Not verifiable

- The venues of the four references were not opened at their publishers this round (the change adds no source); the `Scope:` line says so.
- The seeded sample of sections lies wholly in text the change neither touches nor affects, so no source locator was re-read.

Automatic checks set aside as false positives: the targeted build — the build succeeds (exit 0, every declaration elaborates); its one hit is a deprecation warning for `LinearEquiv.coe_coe` at line 85 of `Suggested.lean`, a file this pull request does not change, and it is reported as N01, not as a build failure.

## Source issues

- none

## For the human reviewers

- none
