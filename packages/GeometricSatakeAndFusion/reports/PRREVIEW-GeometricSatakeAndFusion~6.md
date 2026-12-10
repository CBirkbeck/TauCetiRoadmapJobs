# Review of GeometricSatakeAndFusion (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `b1afaa5`. Checked: the two new units §0.40 and §0.41 with their Checks, locators and *Needs:* lines, the sentence added to the Layer GS0 dependencies, the paragraph added under Downstream consumers, the three new references, the README at the merge base against the head, and the pull request's text. No finding: both new statements are true, their locators were read again in GL (arXiv v1 and v2), GORGL and GORSP, every Check was recomputed, and the cited sections of ReductiveGroupsPartII, SchubertGeometry and GeometricSatakeAndFusionPartII exist and say what is used. Accepted with two small corrections and no format notes; the head is the one the previous review read, so both corrections are the ones it made and neither is repaired. The human reviewers have one licence question, about the host of the GL link.

## C01 — The `SL_n` half of §0.41 cites a corollary that assumes the Schubert variety is normal, and the section does not say where normality comes from

A reader who checks the `SL_n` case at the cited locator finds a hypothesis the statement does not have, and nothing in the section supplies it. GORGL Corollary 3.4.4 (p. 19) begins by assuming that `X_w` is a normal Schubert variety (GORGL line 643), and the remark after it says that normality is only expected in general (GORGL line 655). Normality is available elsewhere: GORSP Theorem 3.3 (p. 9; Faltings) proves normality together with the compatible splitting, and GORSP §3.1 (p. 6) says that everything there works for `SL_n` as well (GORSP lines 218–219); PR Theorem 8.4 (p. 37), already a source of this README, gives normality for every tamely split group. So the statement is true and only its locator is incomplete.

The smallest repair is one clause in the source line of §0.41 (line 949), for instance: “GORGL Corollary 3.4.4, p. 19, whose normality hypothesis holds by GORSP Theorem 3.3, p. 9, with §3.1, p. 6, for `SL_n`”. Citing GORSP Theorem 3.3 with §3.1 for both groups would also do.

## C02 — §0.40 is stated only for `E/ℚ_p` finite, while its source and this README's affine flags cover every local field

GL Definition 1.1 takes `F` to be any local field (GL line 35), and the proof of Lemma 5.2 (equivariance, a minimal coset representative, Demazure resolutions; GL lines 570–575) does not use the characteristic. Here §0.31 builds the affine flags in mixed and in equal characteristic, and §0.37 the admissible loci for any parahoric. The opening “Assume `E/ℚ_p` finite” (line 921) therefore leaves the equal-characteristic projection without a statement although the source covers it; neither the text nor the Checks use mixed characteristic. The one consumer, GeometricSatakeAndFusionPartII §7.5, is p-adic, so nothing breaks. The author could drop the restriction (and “Witt” before “affine flags”), or say in one clause that only the p-adic case is planned here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.40 connected fibres | Split `GL₂`, `μ=(1,0)`, Iwahori → hyperspecial | `Adm(μ)={τ,s₀τ,s₁τ}`; `A_𝓘`: two `P¹` meeting at `τ`; `A_𝓚=Gr_{≤μ}=P¹`. Fibre over `x₀`: contracted `P¹∋τ`; elsewhere one point | Connected | — |
| §0.40 against GL Lemma 5.2 | arXiv v1 p. 10 (GL v1 line 431); v2 p. 14 (line 568); Definition 1.1 | Source: any local field, Iwahori dilation, geometric fibres connected. README: `E/ℚ_p` only, nonempty geometric fibres | Supported; narrower | C02 |
| §0.40, the map lands in `A_{𝓚,μ}` | `w∈Adm(μ)` | `L⁺𝓘wL⁺𝓘/L⁺𝓘` maps into `L⁺𝓚wL⁺𝓚/L⁺𝓚`; label `W_K w W_K` lies in the parahoric image of `Adm(μ)` used by §0.37 | Holds | — |
| §0.40 Check 1 | `μ=0` | `Adm(0)={1}` (§0.37 Check); image is the single orbit of the base point; one fibre, a point | True | — |
| §0.40 Check 2 | Identity of an Iwahori; torus | Map is the identity; each fibre one point. Torus: `Adm(μ)={t^μ}`, loci are points | True | — |
| §0.40 Check 3, negative control | The two lines made disjoint | Fibre over `x₀` = `P¹ ⊔ {pt}`: two components | Disconnected, as stated | — |
| §0.41 splitting, `SL_n` | GORGL Cor. 3.4.4, p. 19 (line 643) | Source assumes `X_w` normal; README has no such hypothesis. Normality: GORSP Thm 3.3 with §3.1; PR Thm 8.4 (PR line 1391) | True; locator incomplete | C01 |
| §0.41 splitting, `Sp_2n` | GORSP Thm 3.3, p. 9 (line 352) | Algebraically closed `k`, char `p>0`: every Schubert variety normal, split compatibly with all Schubert subvarieties | Agrees | — |
| §0.41 consequence | Compatible ideals `I,J`; `A=∅` | `σ(F_*(I+J))⊂I+J`; `σ(F_*(I∩J))⊂I∩J`; `f^p∈I ⇒ f=σ(F_*f^p)∈I`. `A=∅`: unit ideal, empty subscheme = empty union | Holds | — |
| §0.41 “In particular” | `u,v≤w` | Support of `X_u∩X_v`: strata `y≤u`, `y≤v`, a downward-closed set, so the union of those `X_y`; ideal `I_u+I_v` compatible, hence radical | Holds | — |
| §0.41 Check 1 | `SL_1`, `X=Spec k` | `σ(F_*a)=a^{1/p}σ(F_*1)=a^{1/p}`: forced by linearity and `σ(F_*1)=1` | Unique; true | — |
| §0.41 Check 2 | `SL₂`, `X_s=P¹`, `I_1=(x)` locally | `x^p∈(x²)` for `p≥2`, yet `σ(F_*x^p)=x∉(x²)` | `(x²)` never compatible; true | — |
| §0.41 Check 3 | `SL₂`, `w=s₀s₁` | Below `s₀`: `{1,s₀}`; below `s₁`: `{1,s₁}`; common: `{1}`; reduced by the consequence | Reduced point; true | — |
| Dependencies sentence, Downstream paragraph | SchubertGeometry §5.2 on `main`; GeometricSatakeAndFusionPartII §§2.5, 7.5 at this head | §5.2 states sums, intersections, reducedness of compatible ideals. §7.5 reduces to Iwahori level; §2.5 needs line cites §0.41 | Agrees | — |
| Headline: normalized integral Satake equivalence | Unchanged by the diff | Module docstring names it not statable; the file declares nothing | As on `main` | — |

- Previous review (same head): accepted, no finding. Its C01 and C02 concern the new units and are not repaired, since the head has not moved; they are repeated above.
- Record: the diff removes one line (the GS0 Dependencies line, re-added with a sentence appended) and no heading; every layer, id and item of the README at the merge base is at the head; ids 0.40 and 0.41 are new.
- Source locators read: 5 (GL Lemma 5.2 in arXiv v1 p. 10 and v2 p. 14, with Definition 1.1; GORGL Cor. 3.4.4 p. 19 with its remark; GORSP Thm 3.3 p. 9 and §3.1 p. 6; PR Thm 8.4).
- Cross-roadmap citations resolved: ReductiveGroupsPartII RG2.3.3, RG2.4.1, RG2.4.2, RG2.4.3 and SchubertGeometry §5.2 on `main`; GeometricSatakeAndFusionPartII §§2.5, 7.5 at this head: all found as cited. Neither SchubertGeometry nor ReductiveGroupsPartII cites this roadmap. Library declarations opened: none (the change names none).
- Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks, run again by hand: every counter 0 except the one for changes outside the roadmap folder (below).
- Elaboration of `TauCetiRoadmap/GeometricSatakeAndFusion/Suggested.lean`: exit 0, no message; zero declarations, so the `#check` inventory and the one-tactic probe have no candidates.
- Seeded sample: none of the fifteen targets lies in, or is cited by, the changed text.

Downstream use: GeometricSatakeAndFusionPartII §7.5 Iwahori reduction, 6 clauses: p-adic `F` → §0.40; parahoric `𝒢` and Iwahori dilation → RG2.3.3; geometric dominant `μ` → RG2.4.3; `A_{𝓘,μ}`, `A_{𝒢,μ}` → §0.37; projection → §0.40; connected nonempty fibres → §0.40 (surjectivity is proved in §7.5 itself).

Downstream use: GeometricSatakeAndFusionPartII §2.5 reducedness, 4 clauses: algebraically closed `k` of characteristic `p` → §0.41; Iwahori Schubert models before perfection → §0.29; compatible splitting → §0.41; reduced scheme-theoretic intersections of Schubert unions → §0.41 consequence with SchubertGeometry §5.2.

Overlap check: read HeckeStacksAndLocalShtukas, GeometricSatakeAndFusionPartII, IgusaVarietiesAndTorsionConcentration, SheafTheoreticSmithTheory, SchubertGeometry; nothing shared. SchubertGeometry §5.2 owns the compatible-ideal calculus (finite flag varieties), which §0.41 cites; GeometricSatakeAndFusionPartII consumes both new units and states neither. The seven open pull requests that also touch this pull request's files conflict with it in other folders only; none changes this folder or drops an id this README cites.

Source independence: changed passages only; 7 passages compared with 3 sources (GL, GORGL, GORSP), none shared beyond standard terms; largest share FS, 78 of 146 locators; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: the headlines are the Fargues–Scholze geometric Satake equivalence (2021) and Zhu's Witt-vector Satake equivalence (2014). The new §§0.40–0.41 are inputs of Gleason–Lourenço (2022, Theorem 1.3, connected tubes of local models) and of Görtz (1999, 2000, flatness of local models), consumed by GeometricSatakeAndFusionPartII. Based on the README summary and on GL, GORGL, GORSP.

## Not verifiable

- The publication details of GL in the reference list (“Duke Mathematical Journal 173 (2024), pp. 723–743”): the arXiv versions do not carry them and no other legal page was read. The 13-page text matches arXiv v1, where Lemma 5.2 is on printed p. 10.
- The linked GL copy itself: its host is not one the sources service knows and was not confirmed as an author's page; arXiv v1 and v2 were read instead.

Automatic checks set aside as false positives: the check that a pull request changes no file outside the roadmap folder under review (it keeps unreviewed edits from riding along with a roadmap) flags README files of other roadmap folders that this same pull request revises; each of those folders has a review of its own, and the pull request changes nothing outside its 23 folders.

## Source issues

- **Misprint** in GORGL at Corollary 3.3.7 i), p. 17: the source sets the length of the shorter word equal to the word itself minus one; it should equate it with the length of the longer word minus one; affects nothing.

## For the human reviewers

- Licence: the README's GL link (References, Source GL) points to `rastrel.github.io/Lourenco/tubengbhd.pdf`, a host not confirmed as an author's page. arXiv:2204.05526v1 is the same 13-page text, Lemma 5.2 on p. 10.
