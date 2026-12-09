# Review of MetaplecticAutomorphicForms (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 65 changed lines since `6efc72c`. I checked the four added sections (2.8a, 3.45, 3.45a, 3.45b) and the two added consumer sentences. In 2.8a I recomputed every identity, branch and matrix convention, against Kudla96 I.2 for the operators. I also checked the two cases of the argument for 3.45, the twist of the compactly induced module in 3.45a, the Gan–Savin locators of 3.45a and 3.45b, and every supplier section the new units cite. All of it holds, so there is no finding. There are five small corrections: the Steinberg vanishing of 3.45b rests on a sentence of Gan–Savin that asserts it without proof; 2.8a and 3.45 have no locator; 3.45 duplicates 3.9a(ii) of the open revision #3027; the list of consumers leaves out the use of 2.8a; and, in untouched text, the stale supplier contracts reported last round. There are also two format notes. None of these blocks, and nothing is left for a human to decide.

## C01 — 3.45b rests on a clause of Gan–Savin that asserts the Steinberg vanishing without proof

An implementer of 3.45b has nothing to follow. The section gives no route, and none of its *Needs:* (3.10, 3.34, 3.41, 3.42) yields the vanishing. The cited place, GS23b, proof of Lemma 12.5 (arXiv v2, p. 37; GS23b lines 1456–1459), states that the Steinberg representation of PGSp₆ does not take part in the theta correspondence with PGSO₆. It then uses the fact, with no argument and no reference.

The statement is true. Atobe–Gan (2017), Theorem 4.1(1) (arXiv v1, p. 11), with `n=6`, `ε₀=1` and `m` even, gives `κ=1`. The parameter `S₇` of St contains no character `χ_V`, so `l(π)=−1` and the first occurrence is 8 in both towers. The smallest repair would cite a proof. Atobe–Gan Theorem 4.1(1) is one, but it goes through the local Langlands parametrization of `Sp₆`, which 3.41 states as a hypothesis. 3.45b would then either carry the same hypothesis or name a route through Kudla's filtration (3.12) that avoids it.

## C02 — 2.8a and 3.45 state theorems with no source locator

These are the only units of the change without a locator, so a reader cannot place either result in the literature. Their proof inputs are complete, so nothing is unsupported. I checked some places that could be cited. For the operators 2.8a matches, Kudla96 I.2, Proposition 2.3 (p. 8) puts the kernel `ψ(−xy)` over `[[0,−1],[1,0]]`, and p. 9 gives the operators over `m(a)` and `n(b)`. For the field case of 3.45, Li89 Theorem A (p. 237) is the stable-range theorem. The contract that 3.45 replaces in HodgeClassesForJacquetLanglands cited IP23, proof of Lemma 9.1, p. 57; I did not read that text.

## C03 — 3.45 and 3.9a(ii) of the open revision #3027 state the same stable range, and no merge order is given

The two pull requests together would leave this README with two statements of one result. #3027, an open revision of this roadmap, adds 3.9a. Its part (ii), at line 840 of its head, gives `Θ_{W_r}(π)≠0` for every irreducible `π` of `U(V)` once `W_r` has an isotropic subspace of dimension `dim_E V`. It covers nonarchimedean `F` of characteristic zero, with `E` a field or `F×F`. At `dim_E V=1` this is 3.45 at the finite places, including the non-unitary characters of the split case; the only addition in 3.45 is the archimedean places. The two heads do not conflict textually in this folder. The description names its overlaps with #4811 and #4352 but not this one.

Whichever merges second would state 3.45 at the finite places as the case `dim_E V=1` of 3.9a(ii), keeping its archimedean part and the Check on splitness, or would have 3.9a(ii) cite 3.45. The description would say which.

## C04 — The Downstream consumers paragraph leaves out QSeriesPartitionsAndMockModularForms' use of 2.8a

A reader of the paragraph (line 3486) learns only that QSeriesPartitionsAndMockModularForms uses "the classical multiplier and Fourier conventions of Layer 7". At this head that roadmap cites 2.8a in the *Needs:* of its 5.2 (the eta multiplier) and five other places, and its contract for this roadmap restates 2.8a (its line 1750). Adding "and the classical square-root model of 2.8a" to that sentence would fix it.

## C05 — Untouched text: the supplier contracts and 4.1a give owners of the number-field Fourier analysis that the *Needs:* lines no longer use

I raised this last round and it is not repaired. In `## Exact supplier contracts` (line 3535), the AutomorphicLFunctionsAndLocalFactors row still names AL.0 headings that roadmap does not have ("*Characters, trace duality and self-dual measures*", "*Adelic Schwartz spaces, Poisson summation and partial transforms*"). It also puts *Curve additive analysis* in AL.3. That section is §AL.0.6.1, and AL.3 is Rankin–Selberg theory. The text of 4.1a (lines 1185 and 1187) does the same. AnalyticNumberTheoryPartII §§5.3g–5.3h (cited in seven *Needs:* lines) and AnalyticNumberTheoryPartI §2.3a (6.10a) do not appear in the contracts. This pull request did not write any of that text, so it belongs in a separate pull request.

## N01 — The third Check of 3.45 uses 3.18, which the *Needs:* line of 3.45 does not list; "3.18 (Check only)" would record it.

## N02 — The second Check of 2.8a is Mathlib's `jacobiTheta_S_smul` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean`), since `(−iτ)^{1/2}=e^{−πi/4}√τ` for principal roots; naming it would tie the Check to the library.

## Questions for the author

- Which version of GS23b are the pages of 3.45a and 3.45b read from? In arXiv v2 the proof of Lemma 12.5 is on p. 37 and the proof of Theorem 12.6 on p. 38, so "p. 37" in 3.45b matches arXiv but "pp. 38–39" in 3.45a does not. LocalLanglandsCorrespondenceForG2 cites the proof of Lemma 12.4 on p. 37 and Lemma 12.5 with its proof on pp. 37–38, where arXiv v2 has p. 36 and pp. 36–37. That points to the published version, which the References entry names, being one page later. If so, 3.45b's page would be p. 38 there. The sources service could not read the publisher's copy.

## Previous findings

- The previous report had no finding. It accepted, with three non-blocking remarks.
- Its C01 (the supplier contracts and 4.1a still give the old AL owners): not repaired; line 3535 still reads "*Characters, trace duality and self-dual measures*". Written again as C05, as untouched text.
- Its C02 (missing locators in 1.5, 3.9a, 6.4a, 6.4b; the KV78 page in 2.5a) and N01 (the `n=0` Check of 3.9a): those sections exist only in the open revision #3027. They are neither on `main` nor at this head, so they do not apply here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 2.8a group law and extension | the cocycle of `j`; the loop `k_θ`, `θ∈[0,2π]` | `((φ₁∘g₂)φ₂)²=j(g₁,g₂τ)j(g₂,τ)=j(g₁g₂,τ)`; the root of `e^{iθ}` runs from 1 to −1; `(1,−1)g=g(1,−1)=(g,−φ)` | holds |
| 2.8a operators against Kudla's convention | `m(a)`, `n(b)`, `S`, with 0.15 and `T_g(w)=wg⁻¹` | `a^{1/2}G_τ(xa)=a^{1/2}G_{a²τ}`, so `φ=a^{−1/2}`; `e(bx²/2)G_τ=G_{τ+b}`; Kudla96 Prop. 2.3 at `S`: kernel `ψ(−xy)`, which is `F_S` | holds |
| 2.8a value at `S̃` | Gaussians `G_τ`, principal roots | `F_S G_τ=(−iτ)^{−1/2}G_{−1/τ}`; `(−iτ)^{−1/2}=e^{πi/4}τ^{−1/2}`; so `e^{−πi/4}F_S G_τ=τ^{−1/2}G_{Sτ}` | holds |
| 2.8a relations in `Mp₂(ℤ)` | `τ=i` | `√(−1/i)·√i=e^{iπ/4}e^{iπ/4}=i`; `(S̃T̃)³`: `2^{1/4}e^{iπ/8}·2^{−1/4}e^{iπ/8}·e^{iπ/4}=i`; `ω(Z)=−iF_S²: f↦−if(−x)` | holds |
| 2.8a proof input | unitarity; products | `‖G_τ‖²=(2 Im τ)^{−1/2}`, `Im gτ=Im τ/|cτ+d|²`, so `|κ|^{−2}=|cτ+d|`; `κ⁻²/j` is a character of `S_ψ`, `z↦z⁻²` on the circle, trivial on `Mp(W)` | holds |
| 2.8a Checks | `G_i=e^{−πx²}`; θ inversion; cocycle | `Si=i`, `√i=e^{πi/4}`; Mathlib factor `(−iτ)^{1/2}=e^{−πi/4}√τ`; `s(−1)²=(1,i·i)=(1,−1)`; `j(Tg,τ)=j(g,τ)` | all true |
| 3.45, `E` a field | `h∈E¹`, `μ` with `μ|E¹=νη⁻¹` | `h·(μf)=ν(h)μ(h)⁻¹μf=η(h)μf`; `|det_F h|=|N h|=1`; `μ` exists by Pontryagin extension from a closed subgroup | holds |
| 3.45, `E=F×F` | `a↦(a,a⁻¹)` on `F²` | `φ↦T(φ(·,0))` is equivariant when `T∈S′(ην⁻¹)`; AL.1.2.5 on `main`: dimension 1 for every quasi-character, `ℝ` and `ℂ` included | holds |
| 3.45 Checks | `η=ν`; `F=ℝ`; 3.18 with `n=1` | `φ(0)` transforms by `ν`; `x^k` has weight `−k`, `x̄^k` weight `k`, so all of `ℤ`; conservation `m⁺+m⁻=4`, `m⁺=0` gives `m⁻=4` | true |
| 3.45a twist | `ξ` on `R`; the Hom identity | `ξ|_R=χ(ν_G)χ(ν_H)⁻¹=1`; `f↦ξf` intertwines `Ω⊗ξ` with `Ω`; `Θ(σ⊗χ∘ν_G)=Θ(σ)⊗χ⁻¹∘ν_H` | holds |
| 3.45a restriction and Checks | `g=diag(a,1,1,1)`; `χ=|·|^s` | multiplier of `Λ²g` is `a=det g`; `Λ²(ᵗg⁻¹)` gives `a⁻¹`, the same under quadratic `χ`; nonquadratic means `q^{2s}≠1`, so `|z|^{2s}≢1` | true |
| 3.45b vanishing | Atobe–Gan Thm 4.1(1): `n=6`, `ε₀=1`, `m` even | `κ=1`; `S₇` contains no `χ_V`, so `l=−1` and `m_down=m_up=8>6`; GS23b only asserts it | true; support thin (C01) |
| 3.45b Checks and `St` | `SL₂`; dichotomy 3.42 | constants lie in `Ind(δ^{−1/2})`, so `St⊂Ind(δ^{1/2})`; generic, so lifts to `PGSO₈`, then `PGO₈`; none to `PGO_{5,1}` (`8+8=16`) | true |
| 1.3, 3.3 (sample, cited by new units) | what 2.8a and 3.45 use | 1.3: normalizer with circle kernel, strong topology; 3.3: unitary `χ_V`, `χ_W`, `E` a field or split, `ℝ` and `ℂ` included | supply it |
| Downstream consumers (changed line) | the three consumers at this head | HodgeClassesForJacquetLanglands 6.1: `U(1)` to split rank two at every place, as in 3.45; LocalLanglandsCorrespondenceForG2 uses 3.45a and 3.45b as stated; QSeriesPartitionsAndMockModularForms 5.2 uses 2.8a, not listed | C04 |

- Source locators checked against the text: GS23b proof of Lemma 12.5 and proof of Theorem 12.6 (arXiv v2), compared with the gap contracts on `main` that gave them; Kudla96 I.2 Lemma 2.2, Proposition 2.3 and p. 9; Li89 Theorem A; Atobe–Gan Theorem 4.1 (for the repair of C01).
- Library declarations opened at the pin: Mathlib `jacobiTheta_S_smul` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean`); neither pinned Mathlib nor pinned Tau Ceti has a metaplectic group.
- Cross-roadmap citations resolved: AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1, AL.1.2.5 (with AL.1.1.3) and SmoothRepresentationsOfLocalGroups §SR.2.1 on `main`. On the consumer side: HodgeClassesForJacquetLanglands 6.1, LocalLanglandsCorrespondenceForG2 (the routes and contracts that cite 3.45a and 3.45b) and QSeriesPartitionsAndMockModularForms 5.2 and its contract, each read at this head against the gap contract it replaces on `main`.
- Record: the head removes or retitles no layer, item or heading; 64 lines are added and one changed (Downstream consumers).
- Dependency check: `depcheck: 48 roadmaps, 190 edges, 0 problem(s)`.
- Automatic checks: all pass. `Suggested.lean` is unchanged and elaborates with four `sorry` warnings only; a `#check @` probe of all 11 declarations elaborates with the same types. Nothing changed outside the pull request's own roadmap folders.
- Pull request text: the table row (§2.8a, §3.45, §3.45a, §3.45b), the note that 3.45b rests on a cited source, and "no Lean file changes" all match the head. Only the overlap with #3027 is unstated (C03).
- Ownership: no roadmap on `main` or open head states the square-root model, the line stable range (apart from the #3027 revision of this same roadmap), the similitude twist or the Steinberg vanishing; each closes a gap that its consumer on `main` declared against this roadmap.

Overlap check: read ThetaKernelsForUnitaryDualPairs and this roadmap at the head of #3027, AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory and HalfIntegralWeightModularForms. The only shared object is the unitary stable range: this roadmap owns it in both texts (3.45 here, 3.9a(ii) in #3027), and ThetaKernelsForUnitaryDualPairs cites it (C03). Nothing else is shared.

Source independence: changed passages only; 5 passages compared with 3 sources (3.45a statement and proof input, and 3.45b, with GS23b; the operator formulas of 2.8a with Kudla96 I.2; 3.45 with Li89 Theorem A). Nothing is shared beyond formulas and the dozen-word statement of 3.45b. Largest share: BFH90, 94 of about 280 parenthesized locators, as at the merge base. Contents were not compared, since the diff adds, removes or reorders no layer.

Research link: 3.45 supplies the local nonvanishing in the toric theta lifting of Ichino–Prasanna (IP23, Lemma 9.1) that HodgeClassesForJacquetLanglands uses. 3.45a and 3.45b are the twist and first-occurrence inputs of Gan–Savin's local Langlands correspondence for G₂ (2023, §12). Layers 3–6 carry Gan–Takeda (2016) and Gan–Qiu–Takeda (2014). Rests on the README and GS23b.

## Not verifiable

- GS23b, published version (Forum Math. Pi 11, e28): the sources service does not classify the publisher's host. I read arXiv v2, so the page numbers of 3.45a and 3.45b are unconfirmed for the published version (question above).
- IP23, proof of Lemma 9.1 (the locator the closed HodgeClassesForJacquetLanglands contract gave for 3.45): not read.
- Atobe–Gan, published version (Invent. Math. 210, 2017): read as arXiv v1; the page numbers of the published version were not checked.
- Seeded sample: of its fifteen targets only 2.8a is changed (checked above). 1.3 and 3.3 were read for what the new units use. The other twelve are untouched and were not re-read against their sources.

Automatic checks set aside as false positives: when run by hand, the check for files changed outside the roadmap folder lists the 36 other roadmap folders this pull request changes; they are its own, and each has a review of its own.

## Source issues

- **Gap** in GS23b at proof of Lemma 12.5, p. 37 (arXiv v2): the source asserts, without argument or reference, that the Steinberg representation of PGSp₆ has zero theta lift to PGSO₆; it should cite a proof, for instance Atobe–Gan (2017), Theorem 4.1(1); affects the proof.

## For the human reviewers

- none
