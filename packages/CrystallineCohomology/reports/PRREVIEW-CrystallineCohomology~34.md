# Review of CrystallineCohomology (pull request #6510 at 7e15d3b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 71 lines changed since `39a3c85`: §CR.3.6 now states parts (1)–(3) of the crystalline projective-bundle formula over any PD scheme over `Z_(p)` and keeps the perfect field in part (4), and the description was brought into line. I recomputed the generalised statement and its proof sketch on a non-smooth X, on a base where p is not nilpotent and on the three consumers' uses, and read the title and description against this head. Nothing blocks: the folder is accepted, with two small corrections (both left by the generalisation) and one format note on untouched text. Nothing is left for a human to decide.

## C01 — Over a non-affine PD scheme S, the products and pullbacks that §CR.3.6 uses are not those of the targets it cites, which are stated over PD rings

A reader who follows the *Needs:* line to build `ξ^i∪π^*x` in `H^*_crys(P/S)`, or the compatibility of part (3), finds the inputs only for an affine base.

*Crystalline cup products* (CR.3.3) opens "Let (A,I,γ) be a PD ring with A a Z_(p)-algebra, S=Spec A", and its naturality (part (2) and the last API bullets) is for squares over homomorphisms of PD rings; *Derived crystalline base change*, which the proof sketch cites for part (3) (line 3603), is also over a homomorphism of PD rings, and what part (3) needs is the pullback along the morphism of crystalline topoi of *Morphisms and comparisons of crystalline sites*, not a base-change isomorphism. Nothing stated is false: the product in part (1) of the cup-product target is the cup product of the ringed crystalline topos, which exists and is natural over any PD scheme, and all three consumers use an affine base.

The smallest change is one sentence in §CR.3.6: for a PD scheme S the product is the cup product of the ringed topos `((P/S)_crys, O_(P/S))`, natural for the morphisms `f_cris` of *Morphisms and comparisons of crystalline sites*, and it is the product of *Crystalline cup products* when S is affine. Alternatively, parts (2)–(3) could take S=Spec A.

## C02 — The isomorphism of part (4) is now part (2) for S=Spec W(k), so it does not need X proper and smooth

The statement as generalised makes part (4) partly redundant, and its hypotheses and proof sketch suggest that properness is what gives the formula over `W(k)`.

By the conventions (line 251) and *Small and big crystalline sites* (line 708), p need not be nilpotent on S, so `(Spec W(k),(p),γ)` is a PD scheme over `Z_(p)` and every k-scheme X is an instance of parts (1)–(2): the proof sketch works at each object (U,T,δ), where p is nilpotent whatever S is. So `⊕_i H^(j−2i)_crys(X/W(k))≅H^j_crys(P/W(k))` holds for every k-scheme X. What properness and smoothness give in (4) is the other clause: that ξ over `W(k)` is the compatible system of the classes over `W_n`, with `H²_crys(P/W(k))=lim_n H²_crys(P/W_n)` (part (6) of the first Chern class), and that the groups are finitely generated, so that the Check on a ruled surface has ranks.

The author could say in (4) that the isomorphism is the case S=Spec W(k) of (2), and keep "proper and smooth" for the description of ξ as a compatible system and for perfectness (lines 3568–3571 and 3604–3606).

## N01 — Untouched text: the *Needs:* line of the Gysin target in Layer CR.3:duality (lines 7629–7631)

The line cites SchemeAndStackFoundations Layer 2 by two italic titles, *Coherent Grothendieck duality* and *Tor-independent base change for quasi-coherent complexes*, that are not headings or labels of that roadmap; its §§2.18–2.19 hold the statements. For a separate pull request; this one did not write the line.

## Previous findings

The previous report had no finding; its two small corrections and its format note are accounted for here.

- C01 (previous) — repaired: "Let (S,I,γ) be a PD scheme over Z_(p), S₀=V(I), X an S₀-scheme on which p is locally nilpotent"; the perfect field and proper smooth X stay in (4), smooth X in the Check for `W_1`. The repair leaves C01 and C02 above.
- C02 (previous) — repaired: the description now reads "which needs Layers CR.1, CR.2 and CR.3, EnhancedDerivedSheaves Layer E1 and SchemeAndStackFoundations §5.4 (projective bundles); §5.4 is new among the suppliers of CrystallineCohomology."
- N01 (previous) — not repaired: the line is unchanged (now lines 7629–7631); written again as N01.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.3.6 *Crystalline projective-bundle formula*, *Needs:* | SchemeAndStackFoundations §5.4 | yes, on main: `### 5.4 Projective bundles and Chern classes` | yes: `projectiveBundle E` for E locally free of constant rank on any scheme, `O(1)`, `pullback`, the dual convention | no hypothesis on X beyond a scheme, so the wider X is covered |
| CR.3.6, *Needs:* | EnhancedDerivedSheaves Layer E1 (derived pushforward) | yes: §E1.4 | yes, on ringed sites | unchanged since the previous review |

| statement | instances tried | values computed (one side / other side) | result |
|---|---|---|---|
| CR.3.6 (1)–(2), new hypotheses | S=Spec W_n(k), X=Spec k[ε]/(ε²), E=O², r=1 | at each (U,T,δ): H^q_dR(ℙ¹_T/T)=O_T, 0, O_T / ⊕O[−2i]: O_T at q=0, 2 | (1) holds; X not smooth, lift ℙ¹_T is |
| CR.3.6 (1)–(2), p not nilpotent on S | S=Spec W(k), X=Spec k, r=1 | objects T lie over some W_n; local value O_T in degrees 0, 2 / same | holds; this is the isomorphism of (4) (C02) |
| Proof sketch, "T is affine and p nilpotent on T" | (U,T,δ), U affine, J_T a PD ideal, p locally nilpotent on T | x^n=n!·δ_n(x), so J_T is nil and U→T a homeomorphism / T affine, quasi-compact, p^N=0 | holds; smooth-lift comparison (1) applies to Γ(T,O_T) |
| Proof sketch, localisation over a PD scheme | (U′,T′,δ′) of Cris(P/S) over (U,T,δ) | T′→T a PD map, so an object of Cris(P_U/T) / conversely T→S is a PD map, so δ′ is compatible with γ | the two categories agree |
| Proof sketch, ξ restricts to h | c₁ (4) over (T,J_T,δ), Y=ℙ^r_T | hypothesis of (4): p nilpotent on the base, here T / class dlog(s_μ/s_λ)=h | applies; (5) gives the restriction |
| CR.3.6 (3), reductions | S′=Spec W_n→S=Spec W_(n+1), X′=X, g=id | PD morphism ((p),γ)→((p),γ); ℙ(g^*E)=P / pullback of ξ is ξ by c₁ (5) | covers the reductions, as stated |
| CR.3.6 (3), route (C01) | S non-affine | cup products and base change cited: PD rings only / ringed-topos product and f_cris: any PD scheme | true; cited inputs narrower than the statement |
| CR.3.6 (4) | curve of genus g, rank 2 | ranks 1, 2g, 2, 2g, 1 / χ=4−4g=χ(ℙ¹)·χ(C) | holds |
| Second Check (S=Spec W_1(k)) | X=ℙ¹_k, E=O⊕O(1) | formula: 1, 0, 2, 0, 1 / Hodge numbers of F₁: 1, 2, 1 | agree; smooth X now stated in the Check |
| API bullet 3, ξ^(r+1)=0 | E trivial; E=O⊕O(1) on ℙ¹ | trivial: h^(r+1)∈H^(2r+2)(ℙ^r)=0 / F₁: ξ² of degree ±1≠0 | true for trivial E only, as stated |
| Consumers' uses | MotivesAndAlgebraicCycles §2.9; CrystallineCohomologyPartII §4.7; CohomologyComparisons §6.8 | X smooth projective or proper over perfect k, base W_n or W / instance S=Spec W_n(k) of (2), and (4) | all inside the new statement |

The rows for untouched statements stand as in the previous review, of `39a3c85`.

- The change since `39a3c85`: `TauCetiRoadmap/CrystallineCohomology/README.md` only, 40 insertions and 31 deletions, all inside §CR.3.6 (statement, Hypotheses, API, proof sketch, two Checks). No heading, id or *Needs:* item changes; `Suggested.lean` is unchanged. The files changed outside the folder lie in the five folders named as the pull request's own; the diff against main outside the six folders is empty.
- Source locators: Gros, Chapitre I, (5.1.3)–(5.1.4), printed pp. 23–24 (Gros lines 693–702) and Chapitre III §2.1 (Gros line 344: E locally free of rank r+1 on X) read again; the added clause "Gros takes X smooth over k throughout" is right. No target of the seeded sample lies in the changed text; the README flags no locator as unverified.
- Internal citations opened, 9: conventions on crystalline sites; *Small and big crystalline sites*; *Morphisms and comparisons of crystalline sites*; *Smooth-lift comparison and PD filtration* (1); *Derived crystalline base change*; *Proper smooth crystalline perfectness and reductions* (3); *The crystalline first Chern class and the hyperplane class* (4)–(6); *Crystalline cup products*; CR.3.5 (a) with Stacks 0FMI, 0FMJ over any ring.
- Other mentions of §CR.3.6 in the README (overview table, scope paragraph, supplier bullet, opening of Layer CR.3, consumer bullet) state no hypotheses and remain true.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared (as in the previous review; the change adds no object). No cited id is dropped by an open pull request; the three other open pull requests that change this roadmap do not conflict in this folder.
- Title and description read in full against this head: the §CR.3.6 bullet ("parts (1)–(3) are stated over any PD scheme (S,I,γ), for any V(I)-scheme on which p is locally nilpotent; part (4) gives the form over W(k)"), the table row, the order of supply and the effect on stated needs agree with the head; no sentence is contradicted and no change of this folder is unstated.
- Supplier order: `depcheck: 35 roadmaps, 137 edges, 0 problem(s)`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: two `sorry` warnings (lines 49 and 82), nothing else.

Source independence: 4 passages compared with 1 source (changed passages only: the statement of (1)–(3), the Hypotheses, the proof sketch, the Checks, against Gros I §5.1 and III §2.1, which are in French and over a perfect field), none shared; largest share: the Stacks Project, about 255 of the README's source mentions (rough count by name, as in the previous review); no layer is added, removed or reordered, so contents were not compared.

Research link: §CR.3.6 is the projective-bundle theorem of Berthelot–Illusie (1970) as Gros (1985) uses it to build crystalline Chern and cycle classes, the input of a crystalline Weil realization; the roadmap's later layers reach Hyodo–Kato (1994) and Bhatt–Lurie–Mathew (2018). Rests on the README's references and Gros I §5.1, III §2.1.

## Not verifiable

- Berthelot–Illusie, *Classes de Chern en cohomologie cristalline* (C. R. Acad. Sci. Paris, 1970), Thm 2.5, the original of part (1) and the place to read its generality: not opened; the README cites Gros's statement of it, which was read. The generality over a PD scheme was checked by the README's own proof sketch.

## Source issues

- none

## For the human reviewers

- none
