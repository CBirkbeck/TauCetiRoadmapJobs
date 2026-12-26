# Review of G2TensorCategoryReconstruction (pull request #6762 at a01076c)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs are correct. The twist of §4.1 is now `λ²` with the balancing computation and a Check, and the converse of the rank-two classification is stated in `Suggested.lean`; I derived it from the pentagon and triangle equations of the pinned F-symbols and it holds. There are one small correction and one format note, none blocking, and two facts for the human reviewers.

## C01 — The converse `rankTwo_fSymbols_invariants` holds over every field, so its two field hypotheses are not needed

Section 4.1 (lines 353–356) and the theorem (`Suggested.lean`, line 84) ask for an algebraically closed field of characteristic zero, while the existence half beside it is stated over any field. An implementer would look for where closure or the characteristic enters, and it enters nowhere.

Writing the block for three copies of `X` with output `X` as `[[x,b],[c,y]]` and `g` for the one entry with output `1`, the pentagon equations of `TauCeti.FSymbols` at the rules `X²=1+X` first give that every entry with a unit among the three inputs is an invertible idempotent, hence `1`. The remaining ones include `1=x²+bcg`, `x=bcg`, `b(x+gy)=0`, `bc=g²x` and `by=gby`. So `x²+x=1`, hence `x≠0` and `bc≠0`; then `x=−gy` gives `y≠0`, so `g=1`, `y=−x` and `bc=x`. Only division by nonzero elements is used. The gauge that brings `b` to `1` is also a division.

Would you drop `[CharZero F] [IsAlgClosed F]` (and the import that serves them) and the phrase in §4.1, or keep the phrase only for the sentence on the two Galois-conjugate classes, which does need the two roots to be distinct (they coincide in characteristic 5, where `a=2`)?

## N01 — The new Check of §4.1 writes exponents in TeX form outside a code span

Lines 401–402 have `e^{3πi/5}`, `e^{6πi/5}` and `e^{−4πi/5}` in running text; put them in code spans or write `exp(3πi/5)`.

## Previous findings

- R01 — repaired: "the R-symbols give the inverse braiding, so the braiding eigenvalues are λ⁻² on the 1 channel and λ⁻¹ on the X channel … hence θ_X=λ²", with a Check at `λ=e^{3πi/5}`.
- R02 — repaired: `rankTwo_fSymbols_invariants` is stated; the docstring now says "the pins supply `TauCeti.DeligneProduct` with its monoidal structure. The ribbon classification needs the braiding on that product."
- C01 — repaired: "[G], Eq. (1.9), p. 5 and §1.8, p. 9."
- C02 — repaired: "Its Λ₂ is our short fundamental weight Λ₁, and its Λ₁ is our long fundamental weight Λ₂."
- C03 — repaired: "For the generic family, prove that its based representation ring has trivial automorphism group and deduce that its marked and unmarked classifications agree", with [G3], proof of Theorem 6.9, p. 37.
- N01 — repaired: the docstring writes `TauCeti.BraidGroup`.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `rankTwo_fSymbols_invariants` (§4.1 converse) | all 44 nontrivial pentagon instances at `X²=1+X`, any field; zero F excluded by invertibility | unit entries `u=u²`, `u≠0`, so `1`; `x²+x=1`, `g=1`, `y=−x`, `bc=x` | true over every field; not closable in one tactic (needs six pentagon instances) | C01 |
| §4.1 gauge class of the supplier's Fibonacci entry | `[[a,a],[1,−a]]` against `[[a,1],[a,−a]]` | diagonals `a,−a` both; off-diagonal products `a·1` and `1·a` | same invariants | none |
| §4.1 twist | balancing on channels `1` and `X`; `a=φ⁻¹`, `λ=e^{3πi/5}` | `1=θ²λ⁻⁴`, `θ=θ²λ⁻²` give `θ=λ²`; `λ+λ⁻¹=2cos(3π/5)=−0.618=−a`; `θ=e^{6πi/5}=e^{−4πi/5}` | agrees; supplier's Conventions: `φ = R • (β.hom ≫ φ)`, so braiding acts by `R⁻¹` | none |
| §4.1 Check, inverse braiding | `λ ↦ λ⁻¹` | `λ²+aλ+1` and `Φ₁₀` invariant; twist `λ⁻²=e^{4πi/5}` | true | N01 |
| §0.2 locators (sample) | [G] v1 Eq. (1.9), §1.8 | (1.9) on printed p. 5, restriction rule; §1.8 "Path representations" on printed p. 9 | resolve | none |
| §5.2 generic family | [G3] proof of Theorem 6.9; G₂ dimensions | printed p. 37: tensoring far from the walls gives `dim W` summands; dimensions `1, 7, 14, 27, 64, 77, 77` — `7` and `14` occur once | supported | none |
| §5.2 `k=12`; [Gn] entry | [Gn] Theorem 3.G2 | printed p. 15; symmetries only at affine levels 3 and 4; products there written with its `Λ₂` as generator | supported; exchange of labels stated | none |
| §5.2 `k=1,2,4` opening sentence | against the targets that follow it | "test whether … is realised", then three "prove" targets with `Q′=Q, Q⁻¹, −Q` | consistent | none |
| Module docstring, Layer 4 | pinned Tau Ceti, `DeligneProduct` folder | `Basic`, `Monoidal`, `Rigid`, `Semisimple`, `Currying`, `SingleObj`; no `BraidedCategory` instance | docstring correct | none |

The rows of the previous review for untouched statements stand as in that review, of `50c7507`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 4.1 | PresentationsOfMonoidalCategories §§1.1, 1.2, 2.2, 2.3, 3.2, 4.1, 4.2, 5.1, 5.2 | yes, main | yes | R-symbol direction and Fibonacci entry read in its Conventions |
| 4.1 | PivotalSpherical §§6.1, 6.2 | yes, main | yes | |
| 4.1 | TensorMoritaAndCentres §§0.2, 1.1, 3.1 | yes, main | yes | |
| 4.1 | BraidedFusionAndModularData §§2.3, 3.1, 3.3 | yes, main | yes | |

- Source locators checked against the text this round: 4 ([G] v1 Eq. (1.9) and §1.8; [Gn] Theorem 3.G2; [G3] proof of Theorem 6.9), each with its printed page; all resolve.
- Library declarations opened at the pin: `TauCeti.FusionRules`, `TauCeti.PreFSymbols` with `PentagonAt` (TauCeti/CategoryTheory/Monoidal/FSymbols/Pre.lean), `TauCeti.FSymbols`, `TauCeti.RSymbols` (…/FSymbols/Defs.lean), the files of TauCeti/CategoryTheory/Linear/DeligneProduct.
- Cross-roadmap citations resolved: 5 rows above (the section whose text changed); §5.2 cites no other roadmap.
- Dependency check: `depcheck: 153 roadmaps, 790 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`; citations of CubicBraidAlgebrasAndPathRigidity and G2PolynomialRecognitionAndDeformations read at the heads of the pull requests that add them.
- Elaboration of `Suggested.lean`: `sorry` the only warning (three theorems). Elaborated types compared with §4.1: the new theorem keeps `[Field F] [CharZero F] [IsAlgClosed F]`; index types of its rows and columns match `Left` and `Right`. Fingerprints: no unit of this folder changes. The only change outside the folder is in BraidedFusionAndModularData, the pull request's own.
- Pull request text: eighteen sections and three admitted statements counted and agree; no sentence contradicted by this head.
- Filed text: none found.

Overlap check: read CubicBraidAlgebrasAndPathRigidity, G2PolynomialRecognitionAndDeformations, TypeAFusionReconstruction, PresentationsOfMonoidalCategories, OcneanuRigidity, QuantumGroupModularData; the change adds no object; F- and R-symbol model: PresentationsOfMonoidalCategories, cited; rank-two classification: this roadmap.

Source independence: changed passages only: 3 passages compared with 3 sources ([G], [G3], [Gn]), none shared; largest share G with G3 (Martirosyan–Wenzl), as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the reconstruction theorem of Martirosyan–Wenzl (2025) for ribbon categories with G₂ fusion rules, built on their path-rigidity paper (2020); Layer 4 uses Ostrik (2003) and Tuba–Wenzl (2005); Layer 5 connects to Kuperberg's spiders (1996), Gannon (2002) and Snyder–Spencer (2026). Rests on the sources read.

Scope: mainstream mathematics — the headline reconstruction is Martirosyan–Wenzl, arXiv:2510.09922 (a preprint), counted with refereed literature stating its notions: Tuba–Wenzl, J. reine angew. Math. 581 (2005), read from its erratum; Kuperberg, Comm. Math. Phys. 180 (1996), and Rowell, J. Pure Appl. Algebra 212 (2008), from the arXiv records; no cited work is the pull request author's.

## Not verifiable

- The reference [14], Lemma 6.4, that [G3] cites for the braided autoequivalence at `k=12`: not opened; the target there is unchanged in content.
- That the head merges cleanly with main and elaborates on the author's machine, as the description says: not reproduced beyond the elaboration at the pins here.

## Source issues

- none

## For the human reviewers

- Section 5.2's statements at `3∤k` (automorphisms at `k=1, 2, 4`, the identification `C(Q)≃C(−Q)` at `k=4`, triviality for `k≥5`) are in no source and contradict [G3] Theorem 6.9; the earlier review reproduced the computation for `−2≤k≤30` only.
- Both files carry an author line naming AI tools, the README's with an e-mail address (last line of the README, line 2 of `Suggested.lean`); whether roadmap files carry such a line is yours to decide.
