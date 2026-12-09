# Review of DiophantineApproximationAndTranscendence (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `7d85c93`. The change adds §5.8, with the Bombieri–André and Katz theorems as stated targets, four Checks, two reference entries and the matching scope, dependency and supplier-contract sentences; I checked the previous round's findings, every statement and Check of §5.8 by computation, its supplier sections and pinned declarations, the Katz and CDT locators, the record against the merge base and the build. The three earlier findings are repaired and no finding remains: accepted, with four small corrections (one primary locator, an id collision with open pull requests, two stale sentences of the description) and no format note. Nothing is left for a human to decide.

## C01 — The Bombieri–André target's only locator is a paper that applies the theorem and does not prove it

An implementer of the second paragraph of §5.8 (README line 3842) is sent to CDT, proof of Theorem 7.3.3, for a theorem whose proof is not there, and §5.8 gives no route for it; this is the one input of the section that is neither derived in the text nor located at a proof. The README is honest about it ("as CDT applies it"), and the statement agrees with CDT's use: Galochkin's condition gives Bombieri's condition of finite generic global inverse radius. CDT's proof names the primary source at that step: Dwork, Gerotto and Sullivan, *An introduction to G-functions* (1994), Theorem VII.2.1, with the two conditions at VII.2.(2.1), p. 226, and VII.2.(2.3), p. 227 (CDT line 2553–2558 of the extraction). Adding that locator, marked as the one CDT gives, and a References entry, would do. I could not read that book, so its numbering is CDT's.

## C02 — Eight open pull requests add a different §5.8 at the same place, and no merge order is stated for this README

At the end of Layer 5, #4172 and the seven pull requests built on it (#4186, #4189, #4349, #4355, #4396, #4628, #4629) add "### 5.8 Chudnovsky's theorem" and "### 5.9 André's theorem and the Galochkin–Chudnovsky theorem" (read at the head of #4172). This pull request adds a §5.8 with another subject, and ModularFormsPartII §7.9 and its contract, in this pull request, cite it by that number. The description's general sentence that whichever merges second is rebased covers the textual conflict but not the duplicate id. Say which merges first; if those go first, this section would become §5.10 and the ModularFormsPartII citations would follow.

## C03 — The description names suppliers of §5.8 that the head no longer cites

The description says "DiophantineApproximationAndTranscendence §5.8 on PCurvature §§1.1, 1.5 and ConformalMappingPartII §0.3" and "PCurvature and ConformalMappingPartII already cite other sections of DiophantineApproximationAndTranscendence, so those pairs of roadmaps now cite each other". At this head §5.8 needs PCurvature §§1.1, 1.3–1.5 and ComplexComparisonPartII §C5.6, and does not cite ConformalMappingPartII. ComplexComparisonPartII does not cite this roadmap, and PCurvature names it only in its scope paragraph, as the owner of §§5.1–5.3, not as a supplier. The sentence would read: "DiophantineApproximationAndTranscendence §5.8 on PCurvature §§1.1, 1.3–1.5 and ComplexComparisonPartII §C5.6", with this pair dropped from the roadmaps said to cite each other.

## C04 — The description's account of the added lines does not fit this README

"The only other added lines are reference-list entries for sources the new units cite and one line per supplier naming the new consumer." Here no line names ModularFormsPartII as a consumer ("Downstream consumers" is unchanged), while the change also extends the ownership sentence of Scope and ownership, the Layer 5 Dependencies paragraph and two paragraphs of the supplier contracts. Either add the consumer line, or say in the description what was added to this README.

## Verified sound

Previous findings, at this head: R01 (the two theorems stated nowhere) repaired: §5.8 now has "Prove the Bombieri–André theorem in the following form" and "Prove Katz's local monodromy theorem in the following form", each with hypotheses and a locator, and cites ComplexComparisonPartII §C5.6 (C01 above is what remains). R02 (density over primes of K) repaired: the hypothesis is now "for every rational prime p outside a set of Dirichlet density zero and every prime 𝔭 of 𝒪_K above p", with the ℚ(√2) system as a negative-control Check. R03 (mutual supply with ConformalMappingPartII) repaired: the README no longer names that roadmap. C01 (id collision) stands, as C02. C02 (Dependencies and contracts) repaired. C03 (consumer line) stands, as C04. N01 (Catalan numbers) repaired.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §5.8 statement | T=1−z, M=1; T=2z, M=1; T=z, M=√2 | residues −1 at 1, 1 at ∞; 1/2 at 0, −1/2 at ∞; √2: condition fails | holds |
| "for every such P" | y′=y/(2z), P=1 and P=z | residues 1/2 and −1/2; both rational, same exp(2πiμ)=−1 | holds |
| Bombieri–André form | §5.3's q_s≤C^s against the sum over finite v | Σ_v max_(m≤s) log⁺\|P_m\|_v ≤ log q_s ≤ s·log C, plus s·Σ log⁺(1/\|T\|_v) | size finite; agrees with CDT's use |
| p-curvature of the reduction is −G_p | §1.4 recursion Γ_(k+1)=D(Γ_k)+ΓΓ_k with Γ=Gᵀ (dual) | Γ_mᵀ satisfies G_(m+1)=G_m′+G_mG; dual has ψ=G_pᵀ; §1.3 duals give −G_p | holds |
| G_(pk) ≡ G_p^k | (D+Γ)^(pk)=((D+Γ)^p)^k, D^p=0 on 𝔽_𝔭(z) | Γ_(pk)=Γ_p^k, transposed | holds |
| bound log(1/R_v)≥log p/(p−1) | \|G_(pk)\|_v=1 | \|P_(pk)/T^(pk)\|_v=p^(v_p((pk)!)); v_p((pk)!)/(pk)→1/(p−1) | holds |
| S has Σ log p/p<∞ and density 0 | weight [K_v:ℚ_p]/[K:ℚ]≥1/[K:ℚ] | Σ_(bad p) log p/(p−1) ≤ [K:ℚ]·(Bombieri sum); 1/p ≤ (log p/p)/log 2 | holds |
| Katz, irregular case | basis t^(−ν)(B+O(t)), B mod 𝔭 nilpotent for infinitely many p | det(X−B)≡Xⁿ mod infinitely many primes, so =Xⁿ | matches (13.0.9)–(13.0.14) |
| Katz, rational exponents | d mod every prime above p in 𝔽_p, p outside density 0 | residue degree 1 at all primes of ℚ(d) above p; p splits in L; 1/[L:ℚ]=1 | holds |
| monodromy sign | y′=(λ/t)y; C5.6 Check "residue a has monodromy exp(−2πia)" | connection d−λ·dt/t, a=−λ, monodromy exp(2πiλ); y=t^λ agrees | holds |
| Fuchs's criterion and indicial polynomial | (1−z)y′−y at 1, ∞; y′−y at ∞ | 1≤1; 1≤1, root 1; 2>1 irregular; residue = companion matrix of indicial polynomial | holds |
| Check 1 | T=1−z, M=1 | dy/dt=−y/t; dy/dt=y/(t(1−t)); solution c/(1−z) | true |
| Check 2 | T=2z, M=1 | P_m=2^m·binom(1/2,m): 1, −1/2, 1/2, −5/8; q_s=2^(s−1); exponents 1/2, −1/2 | true |
| Check 3 | T=M=1 | q_s=s!; dw/dt=−w/t², w=e^(1/t) | true |
| Check 4 | K=ℚ(√2), T=z, M=√2 | ψ=(c−c^p)z^(−p): 0 at degree one, 2c·z^(−p) at inert; log∏p^(v_p(s!)) ≥ Σ_(inert p≤s)(s/p−1)log p ~ (s/2)log s | true |

- Source locators checked against the text: Katz 1970, (9.1) (Katz 1970 line 1230–1240, printed p. 209), Theorem 11.9 (line 1434, pp. 214–215), Theorem 11.10 (line 1575, p. 218), Theorem 13.0 and proof (lines 1824–1922, pp. 225–228); CDT, proof of Theorem 7.3.3 (CDT lines 2534–2567). No target of the seeded sample is §5.8 or cites it, so the sample lies outside the changed text.
- Library declarations opened at the pin: `NumberField.Set.hasDirichletDensity_zero_of_summable` (`TauCeti/NumberTheory/ArithmeticDirichletSeries/DirichletDensity/Negligible.lean`), `NumberField.Chebotarev.hasDirichletDensity_splitCompletely` (`TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean`), `NumberField.Set.HasDirichletDensity` (`Mathlib/NumberTheory/NumberField/DirichletDensity.lean`); each says what the contract says. No p-curvature or regular-singularity carrier exists at the pins.
- Cross-roadmap citations resolved on main: PCurvature §§1.1, 1.3, 1.4, 1.5 and its scope paragraph (which leaves the Galochkin–nilpotence relation outside that roadmap); ComplexComparisonPartII §C5.6 (canonical logarithmic extension, monodromy conjugate to exp(−2πi·Res), uniqueness under the strip condition). Neither folder is changed by this pull request. At this head: ModularFormsPartII §7.9 and its contract for §5.8.
- The record: from the merge base to the head no layer or item is removed, retitled or renumbered (6 layers, one heading added). No id this README cites is dropped by an open pull request. No change outside the pull request's own folders.
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`.
- Automatic checks: all passed; the only note is the bare `import Mathlib`. The 7 Lean names the citation resolver did not find are declared in `Suggested.lean`, in untouched text.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 46 `sorry` warnings and nothing else. The change does not touch the Lean file; §5.8 is not a headline of the summary and its carriers are not at the pins.
- Downstream use: ModularFormsPartII's contract for §5.8, 4 clauses: a system over ℚ̄(x) with Galochkin's condition → §5.3; regular singular at every point → §5.8 (Katz form); rational exponents → §5.8; quasi-unipotent local monodromy → §5.8 through ComplexComparisonPartII §C5.6.

Overlap check: read SubspaceTheorem, HeightsAndUnits and LinearFormsInLogarithms; nothing shared with §5.8. On main only PCurvature, ModularFormsPartII and this roadmap name the Bombieri–André theorem; PCurvature disclaims it and ModularFormsPartII cites §5.8, so this roadmap is its single owner. The §5.8 and §5.9 that #4172 adds (Chudnovsky's theorem; André's theorem on E-functions) are other statements.

Source independence: changed passages only; 7 passages of §5.8 (statement, the Bombieri–André paragraph, the nilpotence paragraph, the Katz paragraph, the closing paragraph, the fourth Check, the contract sentence) compared with 2 sources (Katz 1970 §§9, 11, 13; CDT, proof of Theorem 7.3.3), none shared beyond theorem names and formulas; largest share of the README's locators E19, 164 of about 440; contents not compared, since no layer is added, removed or reordered.

Research link: §5.8 is the step from Galochkin's condition to quasi-unipotent monodromy that Calegari, Dimitrov and Tang (2025) use for their Theorem 7.3.3, through Katz (1970); ModularFormsPartII §7.9 consumes it. The summary's headlines are Roth, Schmidt's Subspace theorem, Evertse–Schlickewei–Schmidt (2002), Baker and Siegel–Shidlovskii. Rests on the README and on CDT's proof.

## Not verifiable

- CDT's journal pages 690–691: the copy read is arXiv v4, where the proof of Theorem 7.3.3 is on its pp. 53–54; the content was checked there, the journal pagination was not.
- Dwork–Gerotto–Sullivan 1994, Theorem VII.2.1 (the primary source of the Bombieri–André theorem, as CDT cites it): not in the sources cache and I know no open copy; the README does not cite it (C01).

## Source issues

- none

## For the human reviewers

- none
