# Review of GeometricSatakeAndFusion (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `b1afaa5`. Checked: the two new units §0.40 and §0.41 with their Checks, locators and *Needs:* lines; the sentence added to the Layer GS0 dependencies; the new paragraph under Downstream consumers; the three new references; the README at the merge base against the head; and the pull request's text. No finding: both new statements are true. Their locators were read in GL (arXiv v1 and v2), GORGL and GORSP, the Checks were recomputed, and the cited sections of ReductiveGroupsPartII, SchubertGeometry and GeometricSatakeAndFusionPartII exist and say what is used. Accepted with two small corrections and no format notes. The human reviewers have one licence question, about the host of the GL link.

## C01 — The `SL_n` half of §0.41 cites a corollary that assumes the Schubert variety is normal, and the section does not say where normality comes from

A reader who checks the `SL_n` case at the cited locator finds a hypothesis that the statement does not have, and nothing in the section supplies it. GORGL Corollary 3.4.4 (p. 19) assumes that `X_w` is a normal Schubert variety (GORGL line 643), and GORGL's remark after it says that normality is only expected in general (GORGL line 655). Normality is supplied elsewhere. GORSP Theorem 3.3 (p. 9; Faltings) proves normality together with the compatible splitting, and GORSP §3.1 (p. 6) says the whole argument applies to `SL_n` as well (GORSP lines 218–219). PR Theorem 8.4 (p. 37), already a source of this README, gives normality for every tamely split group. The statement is therefore true. Only its locator is incomplete.

The smallest repair is one clause in the source line of §0.41, for instance: “GORGL Corollary 3.4.4, p. 19, whose normality hypothesis holds by GORSP Theorem 3.3, p. 9, with §3.1, p. 6, for `SL_n`”. Alternatively, cite GORSP Theorem 3.3 with §3.1 for both groups.

## C02 — §0.40 is stated only for `E/ℚ_p` finite, while its source and this README's affine flags cover every local field

GL Definition 1.1 takes `F` to be any local field, including `k((t))`, and the proof of Lemma 5.2 (Demazure resolutions and minimal coset representatives) does not depend on the characteristic. Here §0.31 builds the affine flags and §0.37 the admissible loci in both characteristics. The restriction leaves the equal-characteristic projection without a statement, although the source covers it. Neither the text nor the Checks use mixed characteristic. The one consumer, GeometricSatakeAndFusionPartII §7.5, is p-adic, so nothing breaks. The author could drop “Assume `E/ℚ_p` finite” or, if only the p-adic case is meant to be planned, say so in one clause.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.40 connected fibres | Split `GL₂`, `μ=(1,0)`, Iwahori → hyperspecial | `Adm(μ)`: `τ` and two length-one elements (RG2.4.3). `A_𝓘`: two `P¹` meeting at `τ`. Fibre over `x₀`: contracted `P¹ ∋ τ`; elsewhere a point | Connected | — |
| §0.40 against GL Lemma 5.2 | arXiv v1 p. 10 (GL v1 line 431); v2 p. 14 (line 568); Definition 1.1 | Source: any local field, Iwahori dilation, geometric fibres connected. README: `E/ℚ_p` only, nonempty fibres | Supported; narrower | C02 |
| §0.40, the map lands in `A_{𝓚,μ}` | `w ∈ Adm(μ)`, `𝓘 → 𝓚` | `L⁺𝓘 w L⁺𝓘/L⁺𝓘` maps into `L⁺𝓚 w L⁺𝓚/L⁺𝓚`; `W_K w W_K ⊂ Adm^K(μ)=W_K Adm(μ) W_K` (RG2.4.3) | Holds | — |
| §0.40 Check 1 | `μ=0` | `Adm(0)={1}`; `Adm^K(0)=W_K`, a single orbit, the base point; one fibre, a point | True | — |
| §0.40 Check 3, negative control | The two lines made disjoint | Fibre over `x₀` = `P¹ ⊔ {pt}`, two components | Disconnected, as stated | — |
| §0.40 degenerate | Central `μ`; a torus | `Adm(μ)={t^μ}`: both loci are points. For a torus the only parahoric is its Iwahori, so the map is the identity | Fibres are points | — |
| §0.41 splitting, `SL_n` | GORGL Cor. 3.4.4, p. 19 | Source assumes `X_w` normal; README has no such hypothesis. Normality: GORSP Thm 3.3 with §3.1; PR Thm 8.4, p. 37 | True; locator incomplete | C01 |
| §0.41 splitting, `Sp_2n` | GORSP Thm 3.3, p. 9 (GORSP line 352) | `Sp_2r` over algebraically closed `k` of char `p`: every Schubert variety normal, split compatibly with all Schubert subvarieties | Agrees | — |
| §0.41 consequence | Compatible ideals `I, J` | `σ(a+b)∈I+J`; `σ(F_*(I∩J))⊂I∩J`; `f^p∈I` gives `f=σ(F_*f^p)∈I`. `A=∅`: unit ideal, empty subscheme | Holds | — |
| §0.41 Check 1 | `SL_1`, `X=Spec k` | `σ(F_*a)=a^{1/p}σ(F_*1)=a^{1/p}`, forced by linearity and `σ(F_*1)=1` | Unique; true | — |
| §0.41 Check 2 | `SL₂`, `X_s=P¹`, `I_1=(x)` locally | `x^p∈(x²)` for `p≥2`, `σ(F_*x^p)=x∉(x²)` | `(x²)` never compatible; true | — |
| §0.41 Check 3 | `SL₂`, `w=s₀s₁` | Elements below `s₀`: `{1,s₀}`; below `s₁`: `{1,s₁}`; common: `{1}`. `X_w` a `P¹`-bundle; section and fibre meet transversally | Reduced point; true | — |
| Downstream-consumers paragraph | GeometricSatakeAndFusionPartII at this head | §7.5 reduces to Iwahori level and cites §0.40; §2.5 cites §0.41 for reduced Schubert intersections | Agrees | — |
| Headline: normalized integral Satake equivalence | Unchanged by the diff | Summary and module docstring unchanged; `Suggested.lean` declares nothing | Not statable, as before | — |

- Previous review (of the pull request that added this folder): accepted with no open finding; the passages it saw repaired (the §0.15 rank API and the FS page note) are unchanged at this head.
- Record: at the merge base and at this head the layers, ids and items are the same; the head only adds §§0.40–0.41, three references, one sentence and one paragraph; ids 0.40 and 0.41 did not occur at the merge base.
- Source locators read: 5 (GL Lemma 5.2 in arXiv v1 and v2; GORGL Cor. 3.4.4 p. 19; GORSP Thm 3.3 p. 9 and §3.1 p. 6; PR Thm 8.4 p. 37, PR line 1391).
- Cross-roadmap citations resolved: ReductiveGroupsPartII RG2.3.3, RG2.4.1 (Bruhat order), RG2.4.2, RG2.4.3 (admissible sets) and SchubertGeometry §5.2 (sums, intersections, reducedness) on main; GeometricSatakeAndFusionPartII §§2.5, 7.5 at this head: all found as cited. Library declarations opened: none (the change names none).
- Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line. SchubertGeometry and ReductiveGroupsPartII do not cite this roadmap.
- Gate: the worker's run passed every check. A rerun by hand gives 0 on every counter except the check for changes outside the roadmap folder, which lists exactly the 22 other folders this pull request owns. The diff outside those folders is empty.
- Elaboration of `TauCetiRoadmap/GeometricSatakeAndFusion/Suggested.lean`: exit 0, no message; zero declarations, so the `#check` inventory and the one-tactic probe have no candidates.
- Seeded sample: none of the fifteen targets lies in, or is cited by, the changed text.

Downstream use: GeometricSatakeAndFusionPartII §7.5 Iwahori reduction, 6 clauses: p-adic `F` → §0.40; parahoric `𝒢` and Iwahori dilation → RG2.3.3; geometric dominant `μ` → RG2.4.3; `A_{𝓘,μ}`, `A_{𝒢,μ}` → §0.37; projection → §0.40; connected nonempty fibres → §0.40 (surjectivity is proved in §7.5 itself).

Downstream use: GeometricSatakeAndFusionPartII §2.5 reducedness, 4 clauses: algebraically closed `k` of char `p` → §0.41; Iwahori Schubert models before perfection → §0.29; compatible splitting → §0.41; reduced scheme-theoretic intersections of Schubert unions → §0.41 consequence with SchubertGeometry §5.2.

Overlap check: read HeckeStacksAndLocalShtukas, GeometricSatakeAndFusionPartII, IgusaVarietiesAndTorsionConcentration, SheafTheoreticSmithTheory, SchubertGeometry, ReductiveGroups, KacMoody; nothing shared. SchubertGeometry §5.2 owns the compatible-ideal calculus for finite flag varieties, which §0.41 cites. No other roadmap states the affine-flag splitting or the Iwahori-to-parahoric fibre connectedness. The seven open pull requests that the overlap report lists against this roadmap conflict with this one only in other folders (BunGAndNewtonStrata, GeometricSatakeAndFusionPartII, PotentialAutomorphyDworkMotivesPartII and two more), not in this folder. None of them drops an id this README cites.

Source independence: changed passages only; 7 passages compared with 3 sources (GL, GORGL, GORSP), none shared beyond standard terms (“compatibly split”, “geometric fibres … connected”); largest share FS, 78 of 146 locators; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: the headlines are the Fargues–Scholze geometric Satake equivalence (2021) and Zhu's Witt-vector Satake equivalence (2017). The new §§0.40–0.41 are the inputs that Gleason–Lourenço (2022, Theorem 1.3, unibranch local models) and Görtz (2001, 2003, flatness of local models) use, consumed by GeometricSatakeAndFusionPartII. Based on the README summary and on GL, GORGL and GORSP.

## Not verifiable

- GL publication details (“Duke Mathematical Journal 173 (2024), pp. 723–743”): no legal page that I could reach confirms them. The 13-page text matches arXiv v1, where Lemma 5.2 is on printed p. 10.
- The linked GL copy on `rastrel.github.io`: the host is not on the service's list. Its `Lourenco` page shows only the author's name, so I could not confirm it is the author's own page. I read arXiv v1 and v2 instead.

Automatic checks set aside as false positives: the check that a pull request changes no file outside the roadmap folder under review (it keeps unreviewed edits from riding along with a roadmap), run by hand against `main`, flags the README files of the 22 other roadmap folders this pull request adds or revises; each of those has a review of its own, and the change outside them is empty.

## Source issues

- **Misprint** in GORGL at Corollary 3.3.7 i), p. 17 (arXiv math/9912064v1): the source sets the length of the shorter word equal to the word itself minus one; it should equate it with the length of the longer word minus one; affects nothing.

## For the human reviewers

- Licence: the README's GL link (References, Source GL) points to `rastrel.github.io/Lourenco/tubengbhd.pdf`, a host I could not confirm as an author's page. arXiv:2204.05526v1 is the same 13-page text, with Lemma 5.2 on p. 10.
