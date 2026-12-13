# Review of StringOrientation (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. Both changed citations point to sections that state what is used: EllipticCohomology E5.1 for MString, its G5.3 comparison and its E∞ map to MSpin (S2.1), and E5.2 for the orientation σ (S5.5). This pull request creates both sections. The S5.5 locators into McTague's two papers hold at Theorem 1 (p. 2) and at Theorem 1 and Corollary 2 (pp. 2–3). `Suggested.lean` is unchanged and elaborates with only the `sorry` warning, and the dependency check is clean. There is no finding, so the folder is accepted. It carries three small corrections (one about the description, two about untouched text) and one format note about untouched text, none blocking. Nothing is left for a human to decide.

## C01 — Five citations of a single section of EllipticCohomology Layer 5 stay layer citations, although the description says such citations now name their section

The description says that "Citations elsewhere that name a single section's title or object now name that section". In this folder only the two changed lines do. A reader who follows the others lands on all of Layer 5, including E5.3's surjectivity argument, for an object that one section states. The five are:
- the API bullet of S2.1, line 386: "E5's diagram of 7-connected covers", stated in E5.1;
- S2.3, line 462: "E5's stable-range identification `π₁₂(S⁹)≅π₃S`", stated in E5.3;
- Scope and ownership, line 1272: "the 7-connected-cover diagram that EllipticCohomology E5 Thomifies", in E5.1;
- Scope and ownership, lines 1302–1303: "its stable-range application in E5", in E5.3;
- the docstring of `nonempty_homotopyGroup_sphere_three_stem`, `Suggested.lean` line 49: "E5's `π₁₂(S⁹)` instance", in E5.3.

Nothing here is false, since a layer citation reaches every section. Either name E5.1 and E5.3 at these places, or say in the description that this README keeps them as layer citations. If they are narrowed, the *Needs:* line of S2.1 (line 398) could name E5.1 too, since that is all S2.1 uses.

## C02 — Untouched text: README, S5.5, third Check (lines 1157–1159): "the kernel" is false if read as ker σ_*, the kernel the paragraph above it defines

The Check says that integrally "the kernel contains the generator of `Ω₃^String≅ℤ/24`". The paragraph just above defines `ker(σ_*:Ω_*^String→π_*tmf)`, and that kernel does not contain the generator. The composite `S→MString→tmf` is tmf's unit, so σ_* sends ν to the generator of `π₃tmf≅ℤ/24`. S6.3 (line 1221) uses this for the left-framed S³. The Check holds for the kernel of the ℤ[[q]]-valued Witten genus, which kills the torsion class ν. That is also the kernel that its "so 6 must be inverted" and the overview's "Six must be inverted" refer to. Writing "the kernel of the Witten genus" would settle it. In degree 3 the integral proposition `ker σ_*=I_OP` holds, with both sides zero.

## C03 — Untouched text: README, References, line 1478: the Cheeger–Simons link points to a copy on a seminar's page

The link goes to a PDF in the notes archive of an MIT seminar (math.mit.edu, juvitop past seminars). That is a third party's copy of the Lecture Notes chapter, not a host the project reads sources from. The open pull request that replaces such links in this README (#2772) changes the Hovey entry and leaves this one. Cite the work by its publication (Lecture Notes in Mathematics 1167, 1985, as the entry already says) without the link, or link the publisher's page.

## N01 — Untouched text: README, Layers 3 and 5 and the Conventions: 41 locators give line numbers of a text extraction

Examples are "mctague-cayley-plane Theorem 1, line 58" (line 1145), "mctague-tmf-quotient Theorem 1, line 124; Corollary 2, line 146" (1150–1151), "argument at lines 1392–1419" (1103) and "cheeger-simons line 100" (629). A reader holding the arXiv or published text cannot follow them. Where a theorem number is given, the line number can simply go. Elsewhere the printed page would replace it: the Cayley-plane paper's Theorem 1 is on p. 2, and the tmf paper's Theorem 1 and Corollary 2 are on pp. 2 and 3.

## Verified sound

| # | Statement | Instances | Values computed on each side | Result |
|---|---|---|---|---|
| 1 | S2.1 (changed): transport E5.1's MString along `BString≃Ω^∞τ_(≥8)ko` | π₄, π₈–π₁₁ | `τ_(≥8)ko`: 0, ℤ, ℤ/2, ℤ/2, 0; BO⟨8⟩: 0, ℤ, π₈O=ℤ/2, ℤ/2, 0; Spin model `τ_(≥4)ko` has π₄=ℤ | Pass |
| 2 | S2.1 Check: λ is −1 on G5.0's generator | quaternionic Hopf line E over S⁴ | `V⊗ℂ=E⊕Ē`, p₁=−2c₂(E), λ=p₁/2=−c₂(E)=−1; the +1 model makes λ=c₂ | Pass |
| 3 | S2.1 Check: `H*(BString;ℚ)=ℚ[p₂,p₃,…]` | ranks in degrees 4, 8, 12, 16 | `ℚ[p₁,p₂,…]/(p₁)`: 0, 1, 1, 2; rational π of BString in degrees 8, 12, 16: one each | Pass |
| 4 | E5.1 states what S2.1 uses | E5.1 at head | E∞ Thom spectrum of `bstring→bo→bgl₁S`; comparison with G5.3's `BO⟨8⟩(n)→BO(n)` diagram; E∞ `MString→MSpin`: all present | Pass |
| 5 | E5.2 states σ, which S5.5 uses | E5.2 at head | E∞ `σ:MString→tmf`; genus to ℤ[[q]] with Witten's series; Tate-cusp and ABS comparisons | Pass |
| 6 | S5.5 (changed): `ker σ_*=I_OP`, degree 3 | ν∈Ω₃^String≅ℤ/24 | σ_*(ν)=ν generates π₃tmf≅ℤ/24, so the kernel is 0; I_OP lives in degrees ≥16, so it is 0 | Pass, both 0 |
| 7 | S5.5 Check 3 (C02) | ν; φ_W:Ω^String→ℤ[[q]] | φ_W(ν)=0 (torsion), ν∉I_OP: true for φ_W; ν∉ker σ_*: false for σ_* | C02 |
| 8 | S5.5 Theorem 1 (McTague), degrees 8, 12, 16 | rational ranks | MString⊗ℚ: 1, 1, 2; ℚ[c₄,c₆]: 1, 1, 1; kernel: 0, 0, 1; OP² genus in `M₈=ℚE₄²` with constant term Â(OP²)=0, so 0 | Pass |
| 9 | S5.5 locators | mctague-cayley-plane Thm 1; mctague-tmf-quotient Thm 1, Cor 2 | p. 2: away from 6, connected-group CaP² bundles give exactly the kernel of the Witten genus; p>3: no module isomorphism; no MO⟨8⟩-module isomorphism | Pass |
| 10 | S2.3 / E5.3 stable range (C01) | π₁₂(S⁹) | 12≤2·9−2=16, so stable; `π₁₂S⁹≅π₃S≅ℤ/24` is stated in E5.3, not in E5.1 or E5.2 | Pass |
| 11 | Headline in `Suggested.lean` | n=4, 5, 6 | n+3≤2n−2 ⟺ n≥5; π₈S⁵=π₉S⁶=ℤ/24; π₇S⁴=ℤ⊕ℤ/12, excluded; elaborated type unchanged | Pass |
| 12 | Headline S1: λ≠0 with p₁=0 | X=S³∪₂e⁴ | H⁴(X;ℤ)=ℤ/2; λ is an 8-equivalence, so [X,BSpin]≅H⁴(X;ℤ); nonzero λ, p₁=2λ=0 | Pass |
| 13 | Headline S2: Ω₃^String≅ℤ/24 | unit S→MString | the cofibre has cells in degrees ≥8, so the unit is an isomorphism on π_i for i≤6: π₃=ℤ/24; wrong model π₃MSpin=0 | Pass |
| 14 | Headline S6: Stolz in dimensions 4, 8, 12, 16, 20, 28 | weights 2, 4, 6, 8, 10, 14 | dim M_(2k)≤1 there, spanned by Eisenstein (constant term 1), M₂=0; Â=0 forces 0; weight 12 has Δ, so dimension 24 fails | Pass |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCohomology E5.1 (in text) | yes, at this head | yes: MString, its G5.3 comparison, E∞ map to MSpin | on main Layer 5 has no sections; this pull request creates E5.1 |
| 2.1 | EllipticCohomology Layer 5 (*Needs:*) | yes | yes (contains E5.1) | |
| 2.1 | GeneralizedCohomology G3.8 | yes (on main; unchanged here) | yes: connective covers `τ_(≥k)E` | |
| 2.1 | GeneralizedCohomology G5.0 | yes | yes: stable Spin classifier, block sum, basepoint | |
| 2.1 | GeneralizedCohomology G5.3 | yes | yes: sequential Thom spectra of bundle diagrams | |
| 5.5 | EllipticCohomology E5.2 (in text) | yes, at this head | yes: E∞ orientation σ and its genus | this pull request creates E5.2 |
| 5.5 | EllipticCohomology Layer 5 (*Needs:*) | yes | yes (contains E5.2) | |

- Previous review: the last report on this folder (for an earlier pull request) accepted it with no finding outstanding, so nothing awaited repair. Record: the README at `66d1f26` equals main's; the head has the same headings, layers and items, and no layer or id is removed or retitled.
- Source locators checked: 3, all holding: mctague-cayley-plane Theorem 1 (line 58, printed p. 2); mctague-tmf-quotient Theorem 1 (line 124, p. 2) and Corollary 2 (line 146, p. 3).
- Cross-roadmap citations resolved: 7 (table above). For the set-aside check, HomotopySpheres Layer 9.1 on main was also read: it imports the stem from S2.3.
- Overlaps: #2772 and #5417 change this README; both merge cleanly with this head and neither touches lines 382 or 1146. #5314 numbers new items in EllipticCohomology Layer 5 against an older base; the description states which one renumbers. Ownership against open pull requests without supplied files was not checked.
- Automatic checks, my run: every counter is 0 except two, both set aside. The diff outside the pull request's own folders is empty.
- Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. EllipticCohomology (order line 6) precedes StringOrientation (12).
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 52. The one theorem's elaborated type matches the README's S2.3 statement (n≥5, ℤ/24). There is no `set_option`, no sorry'd data and no definition.
- Downstream-use check: not run, as this is a review of a change; the headline rows 11–14 were recomputed.

Overlap check: read TangentialBordism, Orbifolds, EllipticCohomology; EllipticCohomology owns MString, σ and the third stable stem, cited here; this roadmap owns S1.3, S1.5, S2.2, S2.3 and S5.3, which TangentialBordism consumes; Orbifolds owns the manifold diffeology consumed in S3.5; nothing else shared.

Source independence: 2 changed passages compared with 2 sources (mctague-cayley-plane, mctague-tmf-quotient), changed passages only. The longest shared run is "the kernel of the Witten genus", which the mathematics forces. The largest share is mctague-cayley-plane, 12 of about 85 source mentions. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 5 states McTague's theorem (McTague, *The Cayley plane and String bordism*, 2014) that connected Cayley-plane bundles generate the kernel of the Witten genus away from 6, over the Ando–Hopkins–Rezk orientation EllipticCohomology owns. S5.5 cites McTague's result that tmf is not a ring-spectrum quotient of MString. The line rests on the README's S5.5 and both texts read.

## Not verifiable

- The texts behind the untouched locators (Milnor–Stasheff, Stong, Lee, Toda, Borel–Hirzebruch, Stolz) were not reopened: the change does not reach them.

Automatic checks set aside as false positives:
- A sentence in Scope and ownership names a roadmap that is on the list of roadmaps never to be cited as suppliers. It names it only to say that this roadmap does not consume it, and that roadmap in fact imports the stem from S2.3.
- My own run of the checks also flagged the changes in the other folders this pull request revises. Each of those folders has its own review.

## Source issues

- **Misprint** in mctague-cayley-plane at the sentence after Theorem 1, p. 2: the source says the genus obstructs representability "up to a powers of 2 and 3", with a stray article; it should read "up to powers of 2 and 3"; affects nothing.

## For the human reviewers

- none
