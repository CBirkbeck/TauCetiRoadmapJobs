# Review of SobolevDifferentialForms (pull request #10629 at fd6e478)
**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `d3aa788`. The one finding of the previous review is repaired: §3.7 no longer says that a Tau Ceti theorem realizes the weak divergence equivalence, and now reads as a target with its derivation and its `*Needs:*` line; Layer 3's Dependencies paragraph names the inputs of §3.7. No finding remains; there are one small correction and one format note, both in text this pull request did not write and neither blocking. Nothing beyond the usual final approval is left for a human to decide.

## C01 — Untouched text: README §7.1 (line 519, its `*Needs:*` line 521), §7.4 (line 565) and the Tau Ceti contracts (line 680) name a Tau Ceti declaration that the pin has under another name

These lines cite `W1p.isCompactOperator_valueL_of_isLipschitzDomainWith`. At the pinned Tau Ceti no declaration has that name; Rellich's theorem for `W^{1,p}` on a bounded Lipschitz domain is `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith` in `TauCeti/Analysis/Sobolev/LipschitzDomain/RellichKondrachov.lean`. The pull request did not write these lines and is not asked to change them; a separate pull request would replace the name by the pinned one.

## N01 — Untouched text: `Suggested.lean` line 85 uses a deprecated lemma name

`LinearEquiv.coe_coe` in `injective_toExteriorPower` elaborates with a deprecation warning at the pinned Mathlib (the new name is `LinearEquiv.coe_toLinearMap`), so `sorry` is not the file's only warning. The file is unchanged by this pull request and elaborates; the rename belongs in a separate pull request.

## Previous findings

- R01 — repaired: §3.7 now reads "Prove that `d(⋆g♭) = f vol` weakly if and only if `g` has weak divergence `f`. Identify the scalar tests in both directions."; the sentence naming the theorem and its link are gone, and the name occurs nowhere in the folder's README.
- C01 (the `W1p` Rellich name) — not repaired, in text that is not this pull request's: written again as C01 above.
- N01 (deprecated lemma name) — not repaired, in a file this pull request does not change: written again as N01 above.
- N02 (Layer 3's Dependencies) — repaired: "Layers 1 and 2; Tau Ceti `W1p`, `W1p0`. §3.7 also uses IncompressibleFluids §1.1 and Tau Ceti `HasWeakDivergenceOn`."

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.7 as it now reads: `d(⋆g♭) = f vol` weakly iff `g` has weak divergence `f` | `n = 1`, `Ω = (−1,1)`, `g = |x|`, `f = sign x` | `⋆g♭ = g` as a 0-form, weak `dg = sign x dx = f vol`; `−∫ |x| φ′ = ∫ sign(x) φ`; both sides hold | true | none |
| §3.7, the scalar identity `∫ f φ = −∫ ⟪g, ∇φ⟫` and its sign | `n = 2`, `g = (x, 0)`; `f = 1` and the wrong sign `f = −1` | `⋆g♭ = x dy`, `d = 1·vol`; `−∫ x ∂ₓφ = ∫ φ`, so `f = 1` passes and `f = −1` fails | true; the display fixes the sign | none |
| Layer 3 Dependencies: "§3.7 also uses IncompressibleFluids §1.1 and Tau Ceti `HasWeakDivergenceOn`" | §3.7's `*Needs:*` line; the pinned Tau Ceti; IncompressibleFluids on main | `*Needs:*` lists §1.2, §2.1, IncompressibleFluids §1.1, `HasWeakDivergenceOn`; the declaration is in the pin; §1.1 defines weak divergence on an open set | agrees | none |
| R01's subject: a library claim in §3.7 | search of the folder's README for the theorem name and for commit `38ecd6e` | 0 occurrences of either | no claim about the library remains in §3.7 | repaired |

The rows of the previous review for untouched statements stand as in the previous review, of `d3aa788`.

Citations of other roadmaps in the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.7 | IncompressibleFluids §1.1 | yes, on main ("Weak divergence and the solenoidal subspace") | yes: weak divergence as a predicate on a locally integrable field and a locally integrable scalar on an open set | none |

- Diff since `d3aa788`: 3 insertions, 4 deletions, all in `README.md` (§3.7 and Layer 3's Dependencies); `Suggested.lean` and `metadata.toml` (`math.AP`, `core = true`) unchanged. No section, target or source added.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.HasWeakDivergenceOn` (present); the theorem name of the earlier R01 (absent from the pin and now absent from the README). Source locators checked: 0 (the changed passages carry none, and no sampled section other than §3.7 is touched; §3.7 cites no source).
- Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against ece7efb6978e`. No supplier gap in the changed text; the Dependencies sentence writes the other roadmap with its full name and a section sign.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 5 `sorry` warnings (lines 123, 162, 173, 179, 187) and the deprecation warning of N01.
- Fingerprints: 31 units recorded `editorial` and read so; against main the existing units differ only through the opening material (the consumer sentence) and, for Layer 3, the sentence added to its Dependencies naming the inputs of the new §3.7. No hypothesis, conclusion, `*Needs:*` line or id of an existing unit changed; §3.7 is new and needs no entry.
- Record: 7 layers at the merge base, 7 at the head, same ids and titles; no item removed. Consumers paragraph rechecked against FiniteElementExteriorCalculus at this head: its §§1.1, 3.2, 3.3, 6.3, 7.1 and 7.3 cite this roadmap as the paragraph says.
- Pull request text: the description says that neither pin has the weak divergence equivalence, that the supplier sections are explicit targets, that the Layer 3 dependency summary names the inputs of §3.7 and that the 31 fingerprint changes are editorial; each agrees with this head. No change outside the folders the pull request owns.
- Filed text: none found.

Overlap check: read SobolevPolynomialApproximation, FunctionSpacesOnDomainsAndBoundaries, TimeHarmonicScattering, CalibratedGeometry, PDE and, for §3.7, IncompressibleFluids; nothing shared. IncompressibleFluids owns the weak divergence and §3.7 cites it for the definition; the comparison with weak `d` is stated only here. One other open pull request touches this folder and merges cleanly with this one.

Source independence: changed passages only; 2 passages compared with 0 sources (neither carries a source locator; the change removes a sentence and adds one sentence of dependencies); arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the spaces `HΛᵏ`, the L² de Rham Hilbert complex and its Hodge decomposition are the analytic setting of finite element exterior calculus (Arnold–Falk–Winther 2006, 2010; Brüning–Lesch 1992); Layer 7 is Picard's compact embedding (Picard 1984). §3.7 is the divergence proxy in degree `n − 1` that the Raviart–Thomas identification uses. Rests on the README's Summary, consumers and references.

Scope: mainstream mathematics — the diff adds one section, the identification of weak divergence with weak `d` on `(n−1)`-forms: the vector-proxy correspondence of Arnold–Falk–Winther (Acta Numerica 15, 2006; Bull. AMS 47, 2010), needed by FiniteElementExteriorCalculus §3.3. Venues as the README's references give them, not re-verified at the publishers this round.

## Filed text

Filed text: none found.

## Not verifiable

- The place in Arnold–Falk–Winther where the proxy correspondence of §3.7 is stated was not opened (§3.7 cites no source and derives its statement from §§1.2 and 2.1); the `Scope:` line rests on the references as the README gives them.
- Of the seeded sample only §3.7 lies in the changed text, and it carries no source locator, so no locator was re-read.

Automatic checks set aside as false positives: the targeted build — the build succeeds (exit 0, every declaration elaborates); its one hit is a deprecation warning for `LinearEquiv.coe_coe` at line 85 of `Suggested.lean`, a file this pull request does not change, reported as N01 and not as a build failure.

## Source issues

- none

## For the human reviewers

- none
