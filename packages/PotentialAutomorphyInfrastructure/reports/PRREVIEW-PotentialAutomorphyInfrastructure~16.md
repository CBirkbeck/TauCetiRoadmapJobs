# Review of PotentialAutomorphyInfrastructure (pull request #8424 at ff027a9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `5006ff2`. Accepted, with no finding: the change adds citations of HomogeneousBorelWeilBott §§4.5 and 7.1–7.2 to the *Needs:* lines of §§0.4 and 0.6, one sentence to the last interface item of §0.4 and one row to the supplier contracts, and I checked each against those sections at this head (the bound, the direction of the duality, the splitting of extensions, freeness and base change) and against the way the citation reader parses the two lines. There are two small corrections (one on untouched text) and two format notes on untouched text, none blocking; one licence point is left for the human reviewers.

## C01 — The Dependencies paragraph of Layer 0 does not name the new supplier of §§0.4 and 0.6

Layer 0's `### Dependencies` (line 418) still gives, "for the integral dual Weyl modules", only "Tau Ceti ReductiveGroups L7 and L9 and IHG §6.4". After this change §§0.4 and 0.6 also need HomogeneousBorelWeilBott §§4.5 and 7.1–7.2, so a reader who schedules the layer from that paragraph misses the supplier. A clause there, such as "and HomogeneousBorelWeilBott §§4.5 and 7.1–7.2 (§§0.4 and 0.6)", would make the paragraph agree with the two *Needs:* lines.

## C02 — Untouched text: three lists of another roadmap's sections after a bare opener, in `TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, Layer 0 Dependencies (line 418) and the *Needs:* line at line 432

"ReductiveGroups L7 and L9", "IgusaVarietiesAndTorsionConcentration IG.5.1, IG.6.6a–IG.6.6b, IG.7.4, IG.7.6 and IG.7.14" (line 418) and "ArithmeticLocallySymmetricSpaces ALS.1, ALS.4 and ALS.5a" (line 432) carry no sign, so the tools that build the merge order may drop every id after the first. The citations this pull request adds are not of this form: all five ids on lines 227 and 258 are read and kept. For a separate pull request: write `§§` (or `Layers`, where the ids are layers) after each roadmap's name.

## N01 — Untouched text: the README does not say that its code-font target names are proposed names

In `TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, Conventions: about 140 target names in code font (for example `siegel_coefficient_retract`) are declared nowhere, and `Suggested.lean` declares nothing. One sentence in Conventions would tell a reader that these are proposed names.

## N02 — Untouched text: Koshikawa and Caraiani–Newton are named but have no entry in References

§1.0 (line 428) names the Caraiani–Newton middle-degree export, and the IgusaVarietiesAndTorsionConcentration supplier row (line 2252) names Koshikawa's global vanishing. Neither work is in References. Either add them, or say once that they are cited as in IgusaVarietiesAndTorsionConcentration IG.7.14–IG.7.15.

## Previous findings

The previous report (of `ff00df2`, on another pull request) had no finding. Its two format notes are in untouched text and are carried as N01 and N02; its question for the author concerns a supplier row this change does not touch.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §0.4 last interface item: the `GLₙ` bound is the case of the supplier's bound `⟨λ+ρ, β^∨⟩ ≤ p` | `β = ε_i − ε_j`; `n = 2`, `λ = (p−1,0)`, `(p,0)`, `(p−2,0)` | value `λ_i − λ_j + j − i`, maximal at `(1,n)`: `λ₁ − λₙ + n − 1`. `(p−1,0)`: `p ≤ p`, Steinberg, simple; `(p,0)`: `p+1 > p`, `Sym^p` reducible; `(p−2,0)`: `p−1` | same bound; endpoint kept |
| The bound gives the supplier's admissibility (§4.1) | every `n_β ∈ {1,…,p}`; over `O` and over `k` | `n_β < p`: `c·p⁰`; `n_β = p`: `1·p¹`; `binom(n_β − 1, i)` with `n_β − 1 < p` is a unit of `O` | admissible on `Spec k` and `Spec O` |
| §0.4: simplicity of `V_λ ⊗ k` from §7.1 | `SL₂`, `n < p`; `n = p` | §7.1: `Δ(λ) ≅ ∇(λ)` absolutely simple when admissible; `n+1 ≤ p` admissible; `n = p`: `p+1` not of the form `c p^k`, `x^p, y^p` span a submodule | supplied |
| §0.4: `Ext¹ = 0` between two such reductions from §7.2 | extension `E` of `∇(λ)` by `∇(μ)`; `GL_n`, `End(kⁿ)`, `p = n` | dominant weights of `E` are `≤ λ` or `≤ μ`, all `p`-small by §7.2's bound, a finite set `Λ`; §7.2 splits every such sequence over an affine base. At `p = n` the adjoint weight has value `n + 1 > p`: not covered, and not semisimple | supplied |
| §0.6: `Hom_O(V_λ, O) ≅ V_{λ^∨}` from §7.2's canonical map | `GLₙ`, `−w₀λ = (−λₙ,…,−λ₁) = λ^∨`; `GL₂`, `(p,0)` | `Δ_S(μ) = ∇_S(−w₀μ)^∨ ≅ ∇_S(μ)`; at `μ = λ^∨` this is `V_λ^∨ ≅ V_{λ^∨}`; `λ^∨` has the same `λ₁ − λₙ`. `(p,0)` fails the bound, as §0.6 says | supplied, direction right |
| Induction convention on both sides | `SL₂`, fundamental weight | both: induction from `B⁻`, `f(gb) = λ(b)⁻¹f(g)`, nonzero for dominant `λ`; `∇(1)` of rank 2, weight `(0,1)` of `GL₂` gives zero | same convention |
| Supplier row: free of finite rank over `ℤ`, base change | `μ = 0`; `S = Spec R`, trivial torsor | §4.5: `∇_ℤ(μ)` free of finite rank; `h_*𝓛(μ) ≅ 𝒫 ×^G ∇_ℤ(μ)` compatibly with base change gives `ind μ` over `R` equal to `∇_ℤ(μ) ⊗ R`; `μ = 0`: rank 1 | as the row says |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | HomogeneousBorelWeilBott §4.5 | yes, at this head | yes | free of finite rank over `ℤ`; dominant-weight statement compatible with every base change |
| 0.4 | HomogeneousBorelWeilBott §7.1 | yes | yes | `∇(λ)` absolutely simple for admissible `λ` |
| 0.4 | HomogeneousBorelWeilBott §7.2 | yes | yes | the bound gives admissibility; short exact sequences split |
| 0.4 | ReductiveGroups Layer 9 | yes, on `main` | yes | pinned Chevalley–Demazure group schemes over `ℤ` and their base change along `ℤ → k` for every commutative ring `k`; clause unchanged by this pull request |
| 0.4 | ReductiveGroups Layer 1 | yes, on `main` | yes | comodules and the comparison of representations with comodules; clause unchanged by this pull request |
| 0.6 | HomogeneousBorelWeilBott §7.1 | yes | yes | simplicity |
| 0.6 | HomogeneousBorelWeilBott §7.2 | yes | yes | canonical map `Δ_S(λ) → ∇_S(λ)` an isomorphism over an admissible base |

- Change read: 3 changed lines and 1 added table row of the README; `Suggested.lean` and every other file of the folder equal to the merge base. No heading, layer, item or declaration removed; 6 layers before and after.
- Cross-roadmap citations resolved: 7 (table above): 2 in ReductiveGroups on `main`, on the unchanged part of the *Needs:* line of §0.4, and 5 in HomogeneousBorelWeilBott at this head, which the same pull request adds; its Scope section names §§0.4 and 0.6 of this roadmap as cases of its §§7.1–7.2 and names no section of this roadmap as a supplier.
- Citation reader on lines 227 and 258: `HomogeneousBorelWeilBott` 4.5, 7.1, 7.2 and 7.1, 7.2, all kept. The sign check reports 3 lists, all on untouched lines (C02).
- Dependency check, verbatim: `depcheck: 156 roadmaps, 834 edges, 0 problem(s)`. Section check, verbatim: `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head, the targeted build included; the Lean file declares nothing and is unchanged, so no one-tactic probe or signature comparison applies.
- Fingerprint record: units 0.4 and 0.6, both `editorial`; read at the merge base and at the head: hypotheses and conclusions word for word the same, a supplier citation added, nothing a unit rested on removed. The kind is right. No file changed outside the folders the pull request owns.
- Seeded sample: none of the fifteen targets lies in the changed or affected text. Source locators checked: 0 new (the change adds no locator). Description against the head: its entry for this roadmap ("§§0.4 and 0.6 cite the new roadmap … statements do not change … editorial") is true.
- Filed text: none found.

Overlap check: read CrystallineLocalGlobalCompatibilityCM, PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensions, PotentialModularityAndCompatibleSystems, AutomorphicGaloisRepresentationsPartII, GSp4NonregularModularityLifting; the first two cite this roadmap's §0.4 for the integral dual Weyl modules and state nothing of their own on them; the closed-bottom-alcove statements for a general split group are owned by HomogeneousBorelWeilBott §§7.1–7.2, with the case `GLₙ` over `O` kept here as items of §§0.4 and 0.6 that cite it. The three other open pull requests that touch this folder merge cleanly with this one.

Source independence: changed passages only. 4 passages (the two citation clauses, the added sentence of §0.4, the supplier row) compared with HomogeneousBorelWeilBott §§4.5, 7.1 and 7.2; they cite no outside source and share no sentence with those sections. Largest share `acc`, about 182 of 215 parenthesised locators, as in the previous review. Contents not compared again: the change adds, removes and reorders no layer.

Research link: Layers 1, 3 and 5 are the local–global compatibility and automorphy lifting theorems of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, Annals §§4–6); Layer 2's rank-two lemmas are those of ACC §7.1, BCGNT §6.1 and BCGP §9.1. Rests on the README's Summary and References and on `acc` §7.1.

Scope: mainstream mathematics — number theory; the headline lifting and compatibility theorems are those of Allen et al., Annals of Mathematics 197 (2023), 897–1113, venue read from the article's title page and running heads; BLGGT (Annals 179, 2014) and Qian (Inventiones 231, 2023) as the README's References give them. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- Jantzen, Part II, 5.5–5.6, pp. 220–221: no legal copy was read. The locator stands in untouched text; the added sentence that these statements are the case `GLₙ` of HomogeneousBorelWeilBott §§7.1–7.2 was checked against that roadmap's statements, not against Jantzen.
- Whether HomogeneousBorelWeilBott's routes for §§4.5, 7.1 and 7.2 are sound belongs to that folder's review; here only that the sections state what §§0.4 and 0.6 use.

## Source issues

- none

## For the human reviewers

- Licence: References link Geraghty's 2010 manuscript and Larsen's "Maximality of Galois actions for compatible systems" through web.archive.org snapshots of the authors' former pages (`TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, References), not a live author page or the publisher. Untouched by this change.
