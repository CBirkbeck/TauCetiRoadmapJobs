# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at edc08cd)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 134 lines that add §§4.12, 4.13, 4.15, 4.16, 6.31, 11.5, 11.6 and 11.15. Four findings: the central element `z_φ` of §11.5 is defined with dimensions where multiplicities are meant, which puts the two members of a stable discrete packet of `U(2)` on one form and contradicts the section's own Check; §4.13 asserts the group form of the Jacquet–Rallis fundamental lemma at `p = 2`, which the cited passage does not cover; two properties of §11.5 have no locator; and two *Needs:* lines cite a supplier section for an object it does not state. Two small corrections and four format notes (three carried over) do not block. One licence question remains for the human reviewers.

## R01 (P1) — The element `z_φ` of §11.5 is `Σ_i m_i a_i` with `m_i` the multiplicity of `M_i`, not `Σ_i (dim M_i) a_i`

The pair `(φ, η)` is attached to the form `V` through `η(z_φ)`, so with the wrong `z_φ` the correspondence of §11.5 sends representations to the wrong unitary group, and every consumer that reads the form off `η(z_φ)` inherits the error.

The statement (line 4667) reads "`η(z_φ)`, where `z_φ = Σ_i (dim M_i)a_i`, determines the discriminant of `V`". The element is the image of `−1` in the component group: Beuzart-Plessis, *Endoscopie et conjecture locale raffinée*, Introduction and §7.1(3)–§7.2 (Beu12 lines 58 and 2210–2225), where the centralizer is `∏ O(ℓ_j) × ∏ Sp(ℓ_j) × ∏ GL(ℓ_i)` with `ℓ_j` the multiplicities, and `−1 ∈ O(ℓ_j)` has determinant `(−1)^{ℓ_j}`. Two instances for `U(2)`: for `M_φ` irreducible of dimension 2, the README's formula gives `z_φ = 2a₁ = 0`, so both characters of `S_φ = ℤ/2` would lie on the quasi-split form and none on the anisotropic one, whereas `z_φ = a₁` and the packet has one member on each form. For `M_φ = 2μ₁`, the formula gives `z_φ = a₁ ≠ 0`, while the second Check of the same section (line 4676) computes `z_φ = 2a₁ = 0`, correctly, with the multiplicity. The formula and the Check agree only when every `m_i ≡ dim M_i` mod 2.

The smallest change: "`z_φ = Σ_i m_i a_i`, the image of `−1`, where `m_i` is the multiplicity of `M_i` in `M_φ`". The dimension is right where it stands in (d), `a_i ↦ ω_{E/F}(a)^{dim M_i}`.

## R02 (P2) — §4.13 asserts the group form of the Jacquet–Rallis fundamental lemma in residue characteristic 2, and the cited passage gives it there only for the Lie algebra

§4.13 (line 2087) states the matching of the unit of `G′(O_F)` with the unit on `U_{h₀}(O_F)` and zero on the other form for "any residue characteristic, `p = 2` included", and §6.31 uses it at every inert place outside `S`.

The locator is "Theorem 1 and the group comparison, p. 3" of Beuzart-Plessis's new proof. Theorem 1 there (Beu19 line 99) is the Lie-algebra statement, for `h_n(O_F)` and `gl_n(O_F)` under conjugation by `U_{n−1}` and `GL_{n−1}`, with no restriction on the residue characteristic. The passage to groups is one sentence (Beu19 line 105) referring to §2.6 of Yun's paper, and Yun's local setting assumes a residue field of odd order (arXiv:0901.0900v3, §2.1, line 274 of the cached text) and splits `O_E` into the two eigenspaces of the involution, which needs 2 invertible. So at `p = 2` the cited chain proves the Lie-algebra identity only.

Either state the group form for odd residue characteristic and the Lie-algebra form in every residue characteristic (§6.31 is unaffected: its finite set `S` then contains the dyadic inert places), or keep `p = 2` and add the step that carries the lattice-counting reduction to dyadic unramified `E/F`, with a locator or as part of the route. The first Check (surjectivity of the trace for `n = 1`) does not replace that step for general `n`.

## R03 (P2) — Properties (b) (contragredients) and (d) of §11.5 have no locator, and the cited sections do not contain them

An implementer cannot find where the behaviour of `η` under the contragredient and under a change of Whittaker datum is proved, and both carry a sign convention that the statement fixes.

§11.5 cites KMSW §§0.4.4 and 1.2.4 and Beuzart-Plessis, *Endoscopie*, §7.2 (line 4671). KMSW §0.4.4 is about centralizers of parameters and Levi subgroups (KMS+14 lines 1065–1110) and §1.2.4 about the image of the base-change maps of parameters (lines 2518–2560); §7.2 of *Endoscopie* states the correspondence and its three endoscopic conditions (Beu12 lines 2222–2280). None of them states how `η` changes when `𝔴` is conjugated by `a ∈ F^×`, or what the pair of `π^∨` is; §7.7 of *Endoscopie*, which the README cites in §4.12 but not here, proves only that each packet on the quasi-split form has exactly one member with a Whittaker model of a given type (Lemme 7.7.1). The clause in (b), that the contragredient of a `𝔴`-generic representation is generic for the conjugate datum, accounts for the base point `η = 1` only.

Give a locator for each of the two properties, or add a route sentence deriving them from the character identities of (e) and the dependence of the Whittaker-normalized transfer factor of §4.12 on the datum.

## R04 (P2) — Two *Needs:* lines cite a supplier section for an object that section does not state

In §4.16 (line 2128) the *Needs:* line cites "AutomorphicSpectralTheory §§2.26–2.27 for the archimedean Harish-Chandra Schwartz spaces". Those sections define `Ξ_G` and the Harish-Chandra algebra `𝒞(G)`. The spaces of §4.16 are the Schwartz spaces of rapidly decreasing functions: Theorem 5.3.1(ii) of the Plancherel paper is stated for `S(G(F))`, which that paper defines at archimedean places as the Schwartz space in the sense of Aizenbud and Gourevitch (Beu18 lines 765–776, 4485). `𝒞(G)` is strictly larger, and relative orbital integrals are not defined on it, so a reader who follows the citation states density and continuity on the wrong space. AutomorphicFormsOnReductiveGroups §0.3 owns the rapidly decreasing Schwartz algebra and says that it is not `𝒞(G)`; cite it (this roadmap does not cite that roadmap yet, and it already names this one as a consumer), or define the local space in a clause of §4.16. The same citation would serve the "adelic Schwartz test" of §6.31 and the "Schwartz tests" of §11.15, which cite nothing for the space.

In §11.6 (line 4693) the *Needs:* line cites "AutomorphicLFunctionsAndLocalFactors AL.3 for Asai and Rankin–Selberg poles and strong multiplicity one". AL.3 has the Rankin–Selberg pole criterion (AL.3.6.1) and strong multiplicity one (AL.3.7) and does not mention Asai functions; the signed Asai representations and factors are AL.4.2.5. Cite AL.4.2.5 for the Asai functions whose pole defines the sign condition.

## C01 — The transfer factor `Ω` of §4.13 is not in the source that §4.13 cites

§4.13 (line 2085) uses "the transfer factor `Ω` of the cited source"; its only source is the fundamental-lemma paper, which defines the Lie-algebra sign `ω(X)` (p. 2) and no factor on the group. `Ω` is equation (5.3.2), p. 83, of the Plancherel paper, cited from §4.15 on. Adding that locator to §4.13 would do.

## C02 — The paragraph on the classification hypothesis names §§11.2–11.4 only

The closing paragraph of the supplier contracts (line 5862) says that all packet, pairing and multiplicity assertions "in §§11.2–11.4 and their consumers in §§13.5–13.9" carry the unitary classification contract as a hypothesis. §§11.5, 11.6 and 11.15 now make such assertions too, on the same contract (their opening sentences say so). The paragraph would be right with "§§11.2–11.6 and 11.15".

## N01 — Two dependencies of earlier new units are still missing from the dependency lists

The *Needs:* line of §6.30 does not list §1.8, whose CM field part `(c)` uses, and Layer 2's Dependencies do not name ReductiveGroupsPartII §RG2.4.4, which the *Needs:* line of §2.21 cites.

## N02 — The AdelicAlgebraicGroups contract still gives the range §§2.1–2.4, of which §§2.1 and 2.3 are cited nowhere by section

Writing "§2.1" in the Hypotheses of §6.5, or "§§2.2, 2.4 and 4.1" in the contract, would make the two agree.

## N03 — The EtaleCohomologyFoundations contract does not name §0.8, which the *Needs:* line of §7.10 cites

## N04 — The supplier contracts do not name the sections the new units cite

`## Exact supplier contracts` lists AutomorphicSpectralTheory §§2.1–2.6, 4.1–4.6 and 6.5–6.19 and AutomorphicLFunctionsAndLocalFactors AL.1–AL.3; the new units cite AutomorphicSpectralTheory §§2.26–2.27 and Layer 3 (Arthur truncation) and AutomorphicLFunctionsAndLocalFactors AL.4. The layer Dependencies were extended; the contracts were not.

## Previous findings

- none: the previous report (of `6844336`) had no finding and no small correction.
- N01, N02, N03 (format notes) — not applied: the passages are unchanged; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §11.5, `z_φ` | `U(1)`; `U(2)` with `M = μ₁⊕μ₂`, `M = 2μ₁`, `M` irreducible | README formula: `a₁`; `a₁+a₂`; `a₁`; `0`. Image of `−1`: `a₁`; `a₁+a₂`; `0`; `a₁` | false in the last two; its Check 2 uses the right value | R01 |
| §11.5 (d), (b) | `n` even, `M_i` conjugate-symplectic | `det M_i` on `F^×` is `ω^{dim M_i}`, so the twist `a_i ↦ ω(a)^{dim M_i}` is a character; `a = −1` in (b) | consistent; no locator | R03 |
| §4.12, Check on `e(U(2))` | nonarchimedean `F`, both forms | ranks 1 and 0: `(−1)^{1−0} = −1`; §1.13 formula `(−1)^{r(G*)−r(G)}` | agrees | none |
| §4.13, fundamental lemma | source hypotheses at `p = 2` | Lie algebra: Theorem 1, no restriction. Group: via Yun §2.6, setting `q` odd | group form at `p = 2` not covered | R02 |
| §4.15 | Theorem 5.3.1(i) | both directions of transfer for `S(G(F)) = ⊕_V`, `F` `p`-adic, p. 84 | agrees | none |
| §4.16 | Theorem 5.3.1(ii); BPCZ §10.3.4 | dense subspaces only; transfers may be chosen with zero on the other forms; space is `S`, not `𝒞` | statement agrees; *Needs:* names `𝒞(G)` | R04 |
| §6.31 | BPCZ Proposition 10.1.6.1, proof | identity (10.1.6.4) `I(f) = Σ_{h∈H°} J^h(f_h)` under unit tests at inert places outside `S₀`, base change at split ones; finiteness of `H°` | agrees | none |
| §11.6, sign condition | `N` and `N_i`, `κ = 1` | constituent sign `κ(−1)^{N−N_i}·(−1)^{N_i−1} = (−1)^{N−1}`; KMSW Theorem* 1.7.1 for generic `ψ`, pure inner twists | agrees | R04 (citation only) |
| §11.15, Check on measures | Haar measure of `H_h` doubled | orbital integrals ×4, `f_h` ÷4, `J_σ` functional ×2, `J_σ(f_h)` ÷2, `κ` ×2; source: `κ_V J_π(f_V) = I_{BC(π)}(f′)`, Theorem 5.5.1; density Theorem 5.5.3 | agrees | none |

The rows for the untouched statements stand as in the previous review, of `6844336`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.13 | AdelicAlgebraicGroups §2.2 | yes: "2.2 Parabolic modulus and homogeneous integration" | yes | item "Invariant measure on a coset space" |
| §4.16 | AutomorphicSpectralTheory §§2.26–2.27 | yes | no | they define `𝒞(G)`; §4.16 uses the rapidly decreasing Schwartz space (R04) |
| §6.31 | AdelicAlgebraicGroups Layer 2 | yes: "characters, quotient measures and Tamagawa measures" | yes | §§2.2, 2.4, 2.9 |
| §6.31 | AutomorphicSpectralTheory Layer 3 | yes: §3.2 "Arthur truncation operator" | yes | the relative truncation is the target of §6.31 itself |
| §11.5 | AutomorphicLFunctionsAndLocalFactors AL.4 | yes: AL.4.2, AL.4.2.5 | yes | conjugate-dual parameters and operations |
| §11.6 | AutomorphicLFunctionsAndLocalFactors AL.3 | yes | partly | AL.3.6.1 and AL.3.7 yes; Asai is AL.4.2.5 (R04) |
| §11.15 | AutomorphicSpectralTheory §2.27 | yes: "Harish-Chandra's Plancherel formula" | yes | |
| §11.15 | AutomorphicLFunctionsAndLocalFactors AL.3 | yes: AL.3.1, AL.3.8 | yes | Whittaker models, adjacent-rank periods |
| Layers 4, 6, 11 Dependencies | the same sections | yes | as above | the added sentences repeat the *Needs:* lines |

- Source locators checked against the text: 11 (Beu19 Theorem 1 and p. 3; Beu18 Theorem 5.3.1(i), (ii), (5.3.2), Theorems 5.5.1 and 5.5.3, (5.6.3), Proposition 5.6.1; BCZ20 §§2.3.2–2.3.3, Proposition 10.1.6.1 and proof, §§10.3.3–10.3.5; Beu12 §§7.1–7.2, 7.7, 8.3; KMS+14 §§0.4.4, 1.2.4, Theorem* 1.7.1).
- Cross-roadmap citations resolved: 8, in the table above; internal sections cited by the new units (§§1.13, 2.1, 2.3, 2.4, 2.6, 2.9, 2.11, 2.13, 4.6, 4.7, 4.9, 4.10a, 11.0d, 11.0e, 11.2–11.4, Layer 10) all exist.
- Library declarations opened: none; the change touches no Lean statement.
- Dependency check: `depcheck: 36 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` (unchanged, no declaration) elaborates with no error and no warning; nothing to `#check` or probe.
- Folder against the merge base: 343 insertions, 12 deletions, all in `README.md`; 0 headings removed, 16 added; no layer removed or retitled.
- Pull request text: the description's table of new units lists §§4.12, 4.13, 4.15, 4.16, 6.30, 6.31, 11.5, 11.6, 11.15 for this roadmap and its Scope paragraph names them among the units for GanGrossPrasadUnitaryGroups; no sentence about this folder is contradicted by this head.
- Overlap facts: no cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap; #3027 conflicts with this head in this README and the description states the order ("whichever merges second").

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, ModularityAndLanglandsExtensions; nothing shared. GanGrossPrasadUnitaryGroups, the consumer of the new units, cites them and restates none; its own text gives `z_φ` as the image of `−Id` with multiplicities.

Source independence: 8 passages compared with 5 sources (changed passages only), none shared; contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the new units are the Jacquet–Rallis transfer and unitary classification inputs of Beuzart-Plessis–Chaudouard–Zydor (2020). Rests on the README summary and references.

## Not verifiable

- The description was read from the live pull request, whose head has moved past `edc08cd`; sentences written for the later head were not separated from the others.
- Yun's reduction from the Lie algebra to the group (§2.6) was read in the arXiv version only; whether its argument extends to residue characteristic 2 was not decided (R02 rests on its stated setting).
- The seeded-sample targets (§§1.12, 2.2, 2.21, 3.4, 3.7, 3.16a, 4.11, 8.22, 10.10, 10.19, 10.29, 12.12, 12.13, 12.22, 14.4) are unchanged since the head the previous review read and were not re-verified in a review of the change.

## Source issues

- **Gap** in Beu19 at Section 1, p. 3: the source says the Lie-algebra theorem, proved in every residue characteristic, implies the group version by Yun's §2.6; it should say that Yun's reduction is written for odd residue characteristic; affects a stated result.

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
