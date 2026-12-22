# Review of GrossZagierAndArithmeticHeights (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted. The two passages that changed since the last review, the comparison of multiplicative measures in the Conventions and the source locator of §4.7, are correct against Cai–Shu–Tian and against AnalyticNumberTheoryPartII §5.3j. There are no findings, small corrections or format notes. The fingerprint classification could not be checked, and nothing is left for a human to decide.

## Previous findings

The previous report had no findings, small corrections or format notes, so nothing is carried over. The three earlier remarks it recorded as repaired lie in text that has not changed since.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: d^×a gives O_v^× volume N(𝔇_v)^(−1/2) | ℚ(i) above 2: q=2, N(𝔇_v)=4 | L(1,1_v)(1−q⁻¹)·4^(−1/2)=2·½·½=½; N(𝔇_v)^(−1/2)=½; §5.3j's own Check gives ½ | equal | none |
| Conventions: d^×a=d^×x_v at real places; product \|d_F\|^(−1/2) for totally real F | v real; v complex as control | real: L(1,1_v)=π^(−1/2)Γ(1/2)=1; complex: L(1,1_v)=1/π, so d^×a is 1/π times §5.3j's | true; "totally real" is needed | none |
| Conventions: Vol(GL₂(O_v)) from the same measures | any q, δ | L(1)(1−q⁻¹)(1−q⁻²)\|δ\|²=(1−q⁻²)\|δ\|²; L(2,1_v)⁻¹\|δ\|² is the same | equal | none |
| Conventions: the constants from Layer 4 on use d^×a; tested on §4.7(a) | q=3, σ_v=Ind(1,1), different exponent 0, 1, 2 | α(W₀)\|δ\|^(1/2) with d^×a: 1, 1, 1; with unit mass on O_v^×: 1, √3, 3 | d^×a is the right measure | none |
| §4.7(c), γ from Lemma 3.5 (the corrected locator) | q=3, B_v division, K_v inert, n=1, c=0, e(R)=−1 | L(1,1_v)(1+q⁻¹)=(3/2)(4/3)=2; Vol(O_B^×)/Vol(U₀(ϖ))=(q+1)/(q−1)=2 | equal | none |

The rows for untouched statements stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, Characters, signs and measures | AnalyticNumberTheoryPartII §5.3j | yes, on main and at this head | yes | It gives O_v^× mass 1, dx/∣x∣ on ℝ, and N(𝔇_v)^(−1/2)d^×x_v and ∣d_F∣^(−1/2)d^×x for the self-dual version. |
| 4.7 | AutomorphicLFunctionsAndLocalFactors §AL.2.2.5 | yes, same text on main and at this head | yes | It defines W^♮: the K₁-fixed Whittaker vector with W(1)=1 for a conductor-O character, for every generic irreducible π of GL₂. |
| 4.7 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.4 | yes, same text on main and at this head | yes | It gives convergence and invariance of the pairing for unitary generic π. Its measure is unnormalized; at q=3 its value 3, times L(1,1_v)=3/2, is the 9/2 of the first Check of 4.7. |
| 4.7 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes, same text on main and at this head | yes | It gives L(s,π×π′), hence L(s,σ_v,ad)=L(s,σ_v×σ_v^∨)/L(s,1_v), ramified factors included. |
| 4.7 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.6 | yes, same text on main and at this head | yes | It gives the unramified test integral. For ramified σ_v, the equality of the newvector integral with L(s,σ_v) is stated in AL.3.3.5, which AL.3.3.6 cites on its needs line. |

- Source locators: five checked in Cai–Shu–Tian. §2, p. 13 (`cst line 808`); the volumes in §3.2, p. 23 (`cst line 1453`); Lemma 3.5 in §3.2, p. 23 (`cst line 1455`); Proposition 3.11, p. 26; Lemma 3.13, p. 30. §3.3 begins on p. 24, so the change from §3.3 to §3.2 is right. No sampled target's own text changed.
- Library: no declaration is named in the changed passages, and none was newly opened.
- Cross-roadmap citations: one is new and it resolves. Eleven roadmaps named in this README changed since the last review; none lost a section it cites, and AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 now uses the unit-mass measure that the Conventions compare with d^×a.
- Elaboration: `Suggested.lean` elaborates with the `sorry` warning on line 43 as its only message. Its one declaration is unchanged and agrees with §0.2; the earlier one-tactic assessment stands.
- Automatic checks: all passed at this head, the targeted build and the supplier-gap check included. Rerun: `depcheck: 74 roadmaps, 299 edges, 0 problem(s)`; `sections: 0 finding(s)`. The 33 other README files the pull request changes are its own and are reviewed separately.
- Record and pull-request text: two lines replaced, both identical to main and brought in by the merge of main; no heading, target, supplier or Lean declaration added or removed; `core = true` is present. The title and description still describe this folder's change, and the merge-order paragraph covers the conflict with #4629.
- Filed text: none found.

Overlap check: read HeegnerPointEulerSystems, GrossZagierAndArithmeticHeightsPartII, ModularIwasawaMainConjectures; nothing shared that the changed passages touch. The idelic measure belongs to AnalyticNumberTheoryPartII §5.3j and is cited, not restated.

Source independence: changed passages only: 2 passages compared with 1 source (cst), none shared beyond formulas and standard names; largest share gz86, 146 of about 260 locator lines, as counted in the previous reviews; contents not compared again because no layer was added, removed or reordered.

Research link: the README's summary and sources: the Gross–Zagier formula (Gross–Zagier 1986), its extension to Shimura curves over totally real fields (Yuan–Zhang–Zhang 2013) with explicit constants (Cai–Shu–Tian 2014), the Waldspurger period formula (Waldspurger 1985) and the anticyclotomic p-adic formula of Bertolini–Darmon–Prasanna (2013).

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Gross–Zagier, Invent. Math. 84 (1986), and Yuan–Zhang, Annals of Math. 187 (2018), venues read on the first pages of the cached texts; Yuan–Zhang–Zhang, Princeton University Press (2013), as the README gives it.

## Not verifiable

- Fingerprint classification: no fingerprint report could be made for this head, so the kinds given in the pull request's record were neither confirmed nor guessed.

## Source issues

- none

## For the human reviewers

- none
