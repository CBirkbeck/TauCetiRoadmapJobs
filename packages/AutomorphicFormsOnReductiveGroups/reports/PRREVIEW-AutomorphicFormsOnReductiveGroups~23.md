# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at ec19fa8)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 13 lines changed since `70e094a`, together with the pull request's title and description. The isolation statement of §2.21 is now stated for every group of the supplied class with a compact Cartan subgroup, and the generalisation is correct (the compact centre is exactly what the real-root step needs; the `GL₂(ℝ)` control is true); the new Taïbi locator, the ClassicalGroups §3.3 citation and the description all agree with this head. There is no finding and no small correction; one format note is carried over. The two points for the human reviewers stand.

## N01 — §2.18 does not say what "real" means for `Λ` when the centre is not compact

In `regular_integral_unitary_discreteSeries` (line 596) `Λ` is "real, integral", for every group of the supplied class. For `GL₂(ℝ)` the reading matters: `D_k(0)⊗|det|^{it}` has a parameter that is real on the roots and does not lie in the real form `i𝔱₀^*⊕𝔞₀^*` of §2.10. Would add "real, that is, in the real form of §2.10". (§2.21, which now assumes a compact centre, has no such ambiguity.)

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: "Let `G` be a real reductive group in the supplied class with a compact Cartan subgroup, which contains the centre, so that the centre is compact" (line 608); the `GL₂(ℝ)` twists are given as the control.
- C02 — repaired: the step now carries "Taïbi, … §4.2.1, p.44, deduces from Kostant, Theorem 3.9, and Vogan, … Theorem 6.2", read at its locator; a reference entry is added.
- C03 — repaired: "ClassicalGroups §3.3 for the irreducible rational representation of `GL_g(ℂ)` of highest weight `k`, whose restriction to `U(g)` is `F_k`; LieGroups Layer 6 for the maximal torus of `U(g)`" (line 1326), and likewise in the Layer 6 dependencies and the supplier contract.
- C04 — repaired: the description's Sources note lists the texts of §§2.18, 2.21 and 2.24, and its list of targets resting on a source names the Gelfand–Kirillov step of §2.21.
- C05 — repaired: the description says that #3027 "is rebased on this pull request before either merges; its §6.8a then stands before §6.9, and §6.9 cites §6.8a for that identification".
- N01 — not repaired: "a representative `Λ` that is real, integral" (line 596); written again above as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.21 `regular_discreteSeries_isolated` (general) | `SL₂(ℝ)`; `GL₂(ℝ)`; `U(1,1)`; compact `G`; compact torus; `G₂`, `C₃` | `SL₂`: `|ρ₀||β∨|=(|α|/2)(2/|α|)=1`, `D₂^±` at pairing `1` not `>1`, not isolated; `GL₂`: centre noncompact, twists converge; compact: dual discrete; no roots: `C′=0`, vacuous bound; `√28` | holds |
| §2.21 route, real-root step under the new hypothesis | `𝔤` reductive with centre `𝔷` | compact Cartan ⇒ `𝔷⊆𝔨`; `𝔞≠0` ⇒ not maximally compact ⇒ real `β`; `|⟨wΛ,β∨⟩|≤|ρ₀||β∨|≤C′_G<⟨Λ,γ∨⟩` | contradiction as claimed; fails for `GL₂` only through `𝔷⊄𝔨` |
| §2.21 Check on `SL₂(ℝ)` | `D₂^±`, `D₃^±` | pairings `k−1`: `1` (limit of complementary series at `ν=1`), `2>1` isolated; threshold `<1` would include `D₂^±` | sharp, as the Check says |
| §2.21 `regular_discreteSeries_generic` (hypotheses unchanged) | `SL₂`; `G₂` | one of `D_k^±` generic; `12/4=3` members; Taïbi p.44: generic member ↔ all simple roots noncompact, quasi-split with Whittaker datum | holds; step now sourced |
| §6.9 `F_k` through ClassicalGroups §3.3 | `g=1`; `g=2`, `k=(1,0)` | `GL₁`: `z↦z^k` restricts to `e^{ikθ}`; standard representation of `GL₂(ℂ)` restricts irreducibly to `U(2)` (Zariski dense) | citation fits; §3.3 is over `ℂ`, rational, dominant weights |

Rows for untouched statements stand as in the previous review, of `70e094a`.

- Source locators checked against the text: 1 new (`taibi-level-one-dimensions` lines 2005–2030: §4.2.1, printed p.44, quasi-split with a fixed Whittaker datum, Kostant Theorem 3.9 and Vogan Theorem 6.2 named there). The others of §2.21 are unchanged since the previous review.
- Seeded sample: none of the 15 targets lies in a passage changed since `70e094a` (§§2.14, 2.23 and 2.24 have rows in the previous report; the rest is text that review passed). The README flags no locator as unverified.
- Cross-roadmap citations resolved on `main`: RepresentationTheory/ClassicalGroups §3.3 (`rational_irreducible_classification`, base field `ℂ`); RepresentationTheory/LieGroups Layer 6 (maximal tori, the Weyl group); SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7. The citations of §2.21 in LocalLanglandsCorrespondenceForG2 (line 302) remain valid: split `G₂(ℝ)` and `PGSp₆(ℝ)` are instances of the general statement.
- Dependency check: `depcheck: 36 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the file is unchanged. The elaborated type of `compactFinite_dense_locallyConvex` keeps all its binders. The automatic checks all passed.
- Title and description against the head: 37 README files changed and no Lean file, as stated; the 13 new units of this roadmap match the 13 headings added; ClassicalGroups, NoncommutativeGeometry and SmoothRepresentationsOfLocalGroupsPartII are named as first-time suppliers; the sources of §§2.18, 2.21, 2.24 and the order with #3027 are stated. No sentence contradicts the head. No change lies outside the folders named for this pull request.
- Record check: 8 layers at the merge base and at the head, none removed or retitled; the base lines touched are extended, nothing removed.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SmoothBanachRepresentations and AutomorphicSpectralTheoryPartII (on `main`), and this roadmap at #3027's head; #3027's §6.8a and this head's §6.9 both identify holomorphic discrete series with lowest-weight modules, this roadmap owns both and the description now gives the order; nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (Taïbi §4.2.1), none shared (the README's clause is a one-line paraphrase with its locator); largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1. Rests on the sources read.

## Not verifiable

- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only; checked as stated in Taïbi, §4.2.1, p.44, and Nelson–Venkatesh, §11.4.2, p.61.
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous review).
- Gan–Savin: read only as arXiv v2 (previous review).

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
