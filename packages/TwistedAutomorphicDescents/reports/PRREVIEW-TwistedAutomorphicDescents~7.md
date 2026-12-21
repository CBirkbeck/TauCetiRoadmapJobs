# Review of TwistedAutomorphicDescents (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `7bd4391`. The change rewrites ten citation lines of the README (the proof route and Needs line of §3.3, the Needs lines of §§4.2, 4.3 and 5.1, the Dependencies paragraphs of Layers 3, 4 and 5, one sentence of the scope section and one line of the supplier contracts) so that they name sections of AutomorphicLFunctionsAndLocalFactors instead of whole layers; every section now cited exists at this head and states what the citing section uses, and no statement, heading or Lean declaration changes. Accepted; two small corrections and two format notes, none blocking, and nothing is left for a human to decide beyond the final approval.

## C01 — Three passages that summarise this roadmap's use of AutomorphicLFunctionsAndLocalFactors no longer agree with the Needs lines they summarise

A reader who takes the Layer 3 Dependencies paragraph, the supplier-contract list or the scope sentence as the list of what is consumed gets a different list from each. The Needs line of §3.3 (line 472) now cites AutomorphicLFunctionsAndLocalFactors §§AL.4.2.5 and AL.4.2.6, but the Dependencies paragraph of Layer 3 (line 534), which this change also rewrites, does not name them, and neither does the "Consume …" list under "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors" (line 1131). In the other direction, the rewritten scope sentence (line 1064) names §§AL.3.2.3 and AL.3.3.2, which no Needs line of the roadmap cites, and gives AL.4.2.1 for "factor operations", while the section of the supplier that states the operations on factors is AL.4.2.2 (which the contract list consumes) together with AL.4.2.5 for the signed Asai case.

The smallest repair: add "AutomorphicLFunctionsAndLocalFactors §§AL.4.2.5 and AL.4.2.6 (signed Asai parameter factors and regularity)" to the Layer 3 Dependencies paragraph and "AL.4.2.5, Conjugate-dual parameters and signed Asai factors; AL.4.2.6, Regularity of tempered signed Asai factors at the edge" to the contract list; in the scope sentence either add AL.4.2.2 and AL.4.2.5–AL.4.2.6, or cite AL.3.2.3 and AL.3.3.2 on the Needs line that uses them (§3.5 would be the natural place if they are used).

## C02 — Untouched text: the supplier contracts for `gap:all-place-signed-factors` and `gap:type-poles-and-cross-factor` (README, "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors", lines 1133–1135), and the 16 other supplier gaps the roadmap has on main

The roadmap carries 18 supplier gaps from main ("What … must provide" lines and `gap:` tokens on Needs lines); this change adds none and removes the one sentence of §3.3 that asked the supplier for exports. The repair for each is the standing one: state the statement in the supplier as a new section at the end of its layer and cite it, or state it here if it is special to this roadmap.

Two of them are now partly out of date against the changed text. The proof route of §3.3 says that AL.4.2.5 and AL.4.2.6 supply the signed Asai parameter factors and their tempered regularity (they do: AL.4.2.6 proves holomorphy and nonvanishing on `Re(s) > 0` for bounded parameters, ramified, split, dyadic and archimedean cases included), while the contract for `gap:all-place-signed-factors` still lists "signed Asai factors, tempered positive-half-plane regularity" among what must be provided and names AL.4.2.1 alone. The contract for `gap:type-poles-and-cross-factor` now names §§AL.3.6.1 and AL.4.2.1, while the Needs lines of §§4.3 and 5.1 attach that gap to §§AL.3.6.1–AL.3.6.3 without AL.4.2.1. A separate pull request could narrow the first contract to what AL.4.2.5–AL.4.2.6 do not state (the tensor factors at all places, standard-module multiplicativity, the unipotent-radical representation) and give the second the same sections as the Needs lines.

## N01 — In the Needs line of §5.1 (line 683) and the Layer 5 Dependencies (line 837) a group title trails three section ids

"§§AL.3.6.1, AL.3.6.2, AL.3.6.3, Poles, functional equations and the closed boundary" reads as if the title belonged to AL.3.6.3; it is the title of the group AL.3.6. The form used in §4.3, "§§AL.3.6.1–AL.3.6.3 (continuation, poles, the functional equation and boundary nonvanishing; …)", would do here too.

## N02 — Untouched text: 61 locators of the form "JZ2020 line N" in the README (for example in §§3.3, 4.2 and 4.3)

A line number of a text extraction names a place only the extraction's holder can find. Each stands beside a locator a reader can use (the equation or proposition number and the printed page), so deleting the "line N" items loses nothing; a matter for a separate pull request.

## Verified sound

The diff changes no statement, so the rows are the statements of the changed sections (all three fall in the seeded sample) and the supplier statements the changed text cites.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.3 local ratio, sign of the Asai factor against AL.4.2.5 (2) | m=1, m=2; floor(m/2) variant | (−1)^1=−, (−1)^2=+; AL.4.2.5 gives adjoint of U(m) as As^{(−1)^m}: − and +; floor(1/2)=0 gives + (wrong) | agree | none |
| §3.3 Check, split U(1,1), T=1/2 | τ=(1,1), φ_π=(1,1); dualised variant | (1−T)⁻²=4, (1−T²)⁻¹=4/3, ratio 3; (1+T)⁻²=4/9, ratio 1/3 | Check true, separates the variants | none |
| §3.3 route: "AL.4.2.5 and AL.4.2.6 supply the signed parameter factors and their tempered edge regularity" | μ conjugate-orthogonal character, E/F unramified, q=2; nontempered β=1/4 | As⁻(μ)=η, L(1,η)=(1+1/2)⁻¹=2/3; As⁺(μ)=1, ζ_F(1)=2, pole only at s=0; β=1/4 gives pole at s=1/2>0 | AL.4.2.6 states exactly this; boundedness needed | none |
| §4.3 maximal pole (JZ2020 Prop. 5.2, p.784) against AL.3.6.1 and AL.3.6.3 | distinct conjugate-self-dual τ_i≠τ_j; t=s−1/2 | pole of L(s,τ_i×τ_j^c) at 1 iff τ_i≅τ_j: none; no zero on Re(s)=1; t⁻²·3 → order 2, coefficient 3; t⁻²·t → order 1 | agree with source line 1986–1987 and Prop. 5.2 | none |
| §4.2 leading coefficient | A/t²+B/t+C, r=2; order-one pole, r=2 | coefficient A; coefficient 0 | Checks true | none |
| §5.1 residual parameter (JZ2020 (6.1), p.792) | a=6, H_W=SO₃ | form dimension 2·6+3=15; standard dimension 12+2=14; odd SO: 2a+(m−1)=14 | agree | none |
| AL.3.6.1 Check cited by §§4.2–4.3 | n=m=1, π₁=1, π₂=\|·\|^{2i} | poles at s=−2i and 1−2i; σ=−2 | consistent with the pole criterion | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes (head and main) | yes: transport of supplied parameter comparisons | all-place supplement is the inherited gap |
| 3.3 | AutomorphicLFunctionsAndLocalFactors §§AL.4.2.5, AL.4.2.6 | yes (head and main) | yes: signed Asai factors of Weil–Deligne representations; regularity on Re(s)>0 | new citation |
| 3.3 | AutomorphicLFunctionsAndLocalFactors AL.4.1.1 | yes | yes: unramified Euler factor | untouched |
| 3.3, 5.1 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, 11.0g, 11.2–11.4 | yes | headings resolved; statements not re-read | untouched citation |
| 3.3, 5.1 | ModularityAndLanglandsExtensions §§3.8, 3.16–3.18, 3.23 | yes | headings resolved; statements not re-read | untouched citation, inherited gaps |
| 3.3, 5.1 | GanGrossPrasadUnitaryGroups §§4.3–4.4 | yes | headings resolved (tensor L-representation; fixed-pair conjecture) | untouched citation |
| 4.2 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1–AL.3.6.3 and AL.4.2.1 | yes | yes: continuation and pole criterion, global functional equation, boundary nonvanishing, for unitary cuspidal GL_n×GL_m | type-factor poles are the inherited gap |
| 4.2, 4.3 | AutomorphicSpectralTheory §§0.15, 2.4–2.7, 2.13, 2.4a, 2.14 | yes | headings resolved; statements not re-read | untouched citation |
| 4.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1–AL.3.6.3 | yes | yes: distinct blocks give regular nonzero cross factors at 1 | — |
| 4.3 | ModularityAndLanglandsExtensions §3.3–3.4 | yes | headings resolved (twisted square factors; type of a self-dual cuspidal representation) | untouched citation |
| 5.1 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.2, AL.3.6.3 | yes | yes, as for 4.3 | N01 |
| scope | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2, AL.3.6.2, AL.4.2.1 | yes | local Rankin–Selberg factor, local and global functional equations, transport | C01 |
| supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.4.2.1 | yes | as above | C02 |

- Source locators checked against the text: JZ2020 (Annals of Mathematics 191 (2020), 739–827) for §3.3 ((4.8)–(4.9) p.766; (4.47) p.780; (4.48) p.781; (5.3)–(5.4) p.783; (5.13) p.787), §4.3 (Proposition 5.2, p.784, with the preceding calculation) and §5.1 (§6.1 p.792; (6.3) p.795; §6.3 p.803): all found at the printed pages given. The other twelve sampled targets lie in text the change neither alters nor affects.
- Record comparison: the README at the merge base and at the head have the same 8 layers and the same headings; no layer, item or anchor removed or retitled.
- Cross-roadmap citations resolved: 13 rows above, each heading opened at this head; the sections of AutomorphicLFunctionsAndLocalFactors also exist on main.
- Dependency check: `depcheck: 55 roadmaps, 195 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/TwistedAutomorphicDescents/Suggested.lean`: no error and no warning; the file is unchanged by the pull request and declares no theorem, so there is no `#check` comparison or one-tactic probe to make.
- Fingerprints: 25 units of this folder change fingerprint, all recorded editorial; the statements are unchanged line for line and only Needs lines, a proof-route sentence and Dependencies paragraphs differ, so editorial is right.
- Pull request text: the bullet "Replace whole-layer and multi-layer citations across AL.0–AL.5 with the specific results each roadmap uses" describes this folder's change; no whole-layer citation of that supplier remains in this README. No section, declaration or supplier is added or dropped. `metadata.toml` has `core = true`. No file outside the roadmap folders and the pull request's own fingerprint record changes.
- Overlap check: read GanGrossPrasadUnitaryGroups, AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactorsPartII (also MetaplecticAutomorphicForms and ModularityAndLanglandsExtensions); nothing shared: GanGrossPrasadUnitaryGroups owns the unitary Bessel data and names this roadmap as a consumer, this roadmap owns the orthogonal ones, and the change adds no object.

Source independence: changed passages only: 10 changed lines compared with 1 source (JZ2020), none shared (they are citation lists and one sentence naming supplier sections); largest share JZ2020; the diff adds, removes or reorders no layer, so the arrangement was not compared.
Research link: The roadmap formalises the twisted automorphic descent and the reciprocal Bessel-period non-vanishing of Jiang–Zhang (2020), resting on Ginzburg–Rallis–Soudry descent (2011), the Gan–Gross–Prasad conjectures (2012) and local multiplicity one (Aizenbud–Gourevitch–Rallis–Schiffmann 2010; Sun–Zhu 2012); from the README's summary and sources and JZ2020 §§5–6.
Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only); the headline source is Jiang–Zhang, Annals of Mathematics 191 (2020), 739–827, venue read from the article's first page; no cited manuscript or repository is the pull request author's.

## Not verifiable

- The statements of the untouched citations of EndoscopicTransferAndUnitaryTraceComparison, ModularityAndLanglandsExtensions, GanGrossPrasadUnitaryGroups and AutomorphicSpectralTheory on the changed Needs lines were resolved to their headings only; the change does not alter them.
- Ownership against open pull requests was checked only through the overlap report and the folders this pull request carries.

## Source issues

- none

## For the human reviewers

- none
