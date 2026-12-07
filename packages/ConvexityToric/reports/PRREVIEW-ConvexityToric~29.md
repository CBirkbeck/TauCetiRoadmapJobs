# Review of ConvexityToric (pull request #4352 at cdf5b6b)
Folder: `TauCetiRoadmap/SymplecticGeometry/ConvexityToric/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 134 changed lines since `5bf1356`. The change to this folder is a word-for-word replacement of "moment" by "momentum" (67 lines, 69 words) in prose, three headings and comments of `Suggested.lean`; no statement, hypothesis, locator, Lean declaration, layer id or supplier changes, the file elaborates with `sorry` as its only warning, and the dependency check reports no problem. Accepted, with one small correction (the rename also altered the title of a cited paper) and one format note, neither blocking. Two points are left for the human reviewers: the one-word edit to the completed AnalyticToricGeometry roadmap, and the choice of terminology itself.

## C01 — The rename changed the title of Lerman's paper, which the description says is left alone

A reader who searches for the reference as the README now gives it will not find it. In the References, line 1138, the head reads "Lerman, *Gradient flow of the norm squared of a momentum map*, Enseign. Math. 51 (2005), 117–127". The paper's title, read on its first page (arXiv:math/0410568v2, the version published in Enseign. Math. (2) 51), is "Gradient flow of the norm squared of a moment map". The description lists "Cited paper titles" among what is unchanged; the Guillemin–Sternberg, Kirwan and Delzant titles on lines 1135, 1136 and 1143 were indeed kept, this one was not.

Restore "moment map" inside this title. The description's sentence is then true of this folder as written.

## N01 — Three headings change their words, so their link anchors change

"Layer 2: Morse–Bott and momentum map topology", "2.1 Momentum components and equivariant perfection" and "3.3 The word121 Bott–Samelson momentum polygon" keep their ids and subjects, but a link to the former anchors would no longer land. I found no such link on main or at the head of any open roadmap pull request, and the two citations of the Layer 2 title by name in BordismFormalGroups (lines 138 and 3680) are renamed in the same pull request. A line `<a id="…"></a>` with the old anchor before each heading would keep outside links safe; it is optional here.

## Verified sound

| Statement (changed passage) | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Check, sign of the momentum equation on ℂ (line 193) | σ=dx∧dy, field (−y,x) and (y,−x) | ι_Xσ = −y dy − x dx = d(−\|z\|²/2); reversed gives d(+\|z\|²/2); +\|z\|²/2 fails for positive rotation | true | none |
| 1.1 Check, equivariance not implied (line 197) | ℝ² translations, ξ=e₂, g=e₁ | μ(g+x)(ξ)−μ(x)(ξ)=σ(e₂,e₁)=0·0−1·1=−1≠0 | true | none |
| 1.1 Check, preservation not implied (line 203) | ℤ/2, (x,y)↦(x,−y), Lie algebra 0 | pullback of dx∧dy is −dx∧dy; μ=0 satisfies the other clauses | true | none |
| 3.1 torus convexity (line 407), Cannas da Silva Thm 27.1, p. 169 | source hypotheses against README | source: compact connected M, torus, Hamiltonian; levels connected, image = hull of fixed-point images; printed page 169 | supported | none |
| 3.1 "full K-momentum image need not be convex" (line 426) | K=SU(2), coadjoint orbit of ν≠0 | image is the round sphere of radius \|ν\| in ℝ³, not convex | true | none |
| 3.2 U(n) pairing (line 481) | X=i·diag(θ), ⟨H,X⟩=−i tr(HX) | −i·i·Σ H_jj θ_j = Σ H_jj θ_j, so μ = diagonal of H | true | none |
| 3.3 weighted momentum, trace and fixed values (lines 538, 584–590) | rows (e₁,13,e₃), (e₂,12,e₁), (e₂,23,e₂); a=0,b=c=1 | (a+b,0,b+c), (b+c,a+b,0), (0,a+b+c,b); each sums to a+2b+c; at a=0,b=c=1 rows are permutations of (2,1,0) | true | none |
| 3.3 Check on CP¹ (line 639) | line through (1,w) | projector diagonal (1/(1+\|w\|²), \|w\|²/(1+\|w\|²)); quadratic term −\|w\|²; weight −1 on w forces σ(∂x,∂y)=−2; FS area-1 value 1/π, so σ=−2π ω_FS | true | none |
| 4.1 Check, S² with height momentum (line 703) | unit sphere, rotation about the axis | area 4π pushed to [−1,1] uniformly: density 4π/2=2π; trivial action: point mass 4π | true | none |
| 5.1 Delzant level convention (line 852) | reversed action z↦e^(−iθ)z on ℂ | field (y,−x), contraction d(\|z\|²/2), matching μ_j=½\|z_j\|²+λ_j and the 1.1 Check | consistent | none |
| References, Lerman 2005 (line 1138) | title on the paper's first page | paper: "…of a moment map"; head: "…of a momentum map" | title altered | C01 |

- Change read word by word: 69 word replacements on 67 lines, all "moment" → "momentum" in the sense of the symplectic map or its value; none in a Lean identifier, file path, or moment of a measure.
- Record kept: the 5 layers of the README at the merge base are all at the head with their ids and subjects; Layer 2's title changes by the renamed word only; no item removed.
- Source locators checked against the text: 3 (Cannas da Silva Theorem 27.1 at printed p. 169; §27.1; Homework 21 at printed pp. 174–175), plus one title (Lerman).
- Library declarations opened at the pin: `TauCeti.SmoothTwoForm.IsMomentMap` with `add_const`, `comp` (`TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`), `IsEquivariantMomentMap`, `add_const_iff` (`EquivariantMomentMap/Basic.lean`), `IsEquivariantMomentMap.prod` (`EquivariantMomentMap/Prod.lean`), `weightMomentMap`, `hamiltonianVectorField_weightMomentMap`, `range_weightMomentMap` (`WeightModel.lean`): 9, all present under the unchanged names.
- Cross-roadmap citations resolved: the Layer 2 title cited by BordismFormalGroups (2 places) agrees at this head; the tools report no citation of this README that resolves nowhere.
- Elaboration of `Suggested.lean` at the pins: exit 0, five `sorry` warnings, nothing else; declarations and signatures identical to the merge base (comments and docstrings only). Dependency check output: `depcheck: 51 roadmaps, 231 edges, 0 problem(s)`.
- Pull request text against the head: "Lean identifiers … unchanged", "Only comments change in the Suggested.lean files" and the renamed Layer 2 cross-reference hold for this folder; "Cited paper titles" unchanged does not (C01). The downstream-use check belongs to a full review and was not repeated.
- The four other open pull requests that edit this README (lines 679, 711, 760, 943) touch no line this change touches.

Overlap check: read HamiltonianReduction, GeometricQuantization, SymplecticGeometry (family index); nothing shared: the rename moves no ownership, and each cites this roadmap's sections (§1.1, §3.1, §4.2; T1, T2, T4) by ids that are unchanged.

Source independence: changed passages only; 3 passages compared with 2 sources (Cannas da Silva, Lerman), none shared; largest share Cannas da Silva, 13 of about 63 locators; arrangement not compared (the change adds, removes and reorders no layer).

Research link: the headline targets are the convexity theorems of Atiyah (1982), Guillemin–Sternberg (1982) and Kirwan (1984), the Duistermaat–Heckman theorem (1982), and the classifications of Delzant (1988) and Lerman–Tolman (1997); from the README's references and overview.

## Not verifiable

- The reported conflict of this pull request with four other open pull requests in the family's generated status file: their heads were not available to merge here; only this folder's README was compared.
- The Hilgert–Neeb–Plank and Kirwan locators stand in sentences the change does not touch and were not opened.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the completed AnalyticToricGeometry README; that is a roadmap folder the pull request renames in like the others (one word, in a scope sentence, declared in the description), not a stray file.

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** `Completed/AnalyticToricGeometry/README.md` changes by one word ("symplectic moment maps" → "symplectic momentum maps", in its scope sentence). The description declares it; no folder review covers it.
- **Terminology.** The pull request replaces the term "moment map" by "momentum map" across the symplectic roadmaps while Tau Ceti's declarations keep `MomentMap` in their names; README prose and library names then differ. Whether to adopt the term is yours.
- **Licence.** Cannas da Silva's notes were read from the ETH page the README links (`~acannas`); the sources service accepted it as an author's page only after I supplied the account name as a name variant. Please confirm the host.
