# Review of PotentialAutomorphyInfrastructurePartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 61 lines changed since `84083f4`, of which six README lines are this pull request's own and the rest came with merges of `main`. The earlier review had no finding; its three small corrections on the changed text are repaired (§0.5 now cites the totally real case, the routes of §§0.3 and 3.6 name the sections that state the polarization and the away-prime comparison, and the description no longer claims that every single-section citation was re-pointed), and the repairs introduce no new problem. No finding, so the verdict is accepted. Two small corrections and one format note remain, none blocking: the missing irreducibility premise in §§0.4 and 4.8, and two points on text this pull request does not change. Nothing is left for a human to decide.

## C01 — §§0.4 and 4.8 use the full comparison at `l` without its irreducibility premise or the section that proves it

AutomorphicGaloisRepresentationsPartII §AG2.6.10 assumes `ExtremelyRegularIrreducibility n` for `n ≥ 2`, and its §AG2.6.6 calls that proposition a hypothesis, not a target. The route of §0.4 (line 146) uses §AG2.6.10 for arbitrary `π_v`, and the route of §4.8 uses it to read the inertial type at `v ∈ S_l` (*Needs:* at line 894). Neither statement carries the premise, and neither *Needs:* line cites ModularityAndLanglandsExtensions §2.43 (BLGGT14, Theorem 5.5.2), which proves it. The premise is used: for `n = 2` and `π_v` the generic constituent of `n-Ind(χ₁ ⊗ χ₂)` with `χ₁` ramified on `O_{F_v}^×`, `π_v` can be `ι`-ordinary by §0.2 but has no Iwahori-fixed vector, so the Iwahori comparison of §AG2.6.3 does not apply.

The re-pointing of this pull request did not create this (the layer citation it replaced carried the same premise), and nothing changed here since the earlier review. Add ModularityAndLanglandsExtensions §2.43 to both *Needs:* lines and to the contract for AutomorphicGaloisRepresentationsPartII; ModularityAndLanglandsExtensions is on `main`, is already a supplier of this roadmap and does not cite it, so no cycle arises.

## C02 — Untouched text: README.md, supplier contracts (lines 2105–2174): eleven supplier gaps inherited from `main` remain

The contracts still list eleven statements that suppliers "must provide": equal-characteristic-projective-image, completed-product-components, semistable-stable-category, nonsplit-minimally-ramified, generic-tame-pcris-domain, two-adic-polarized-presentation, nonsplit-polarized-problems, square-zero-determinant-cotangent, group-equivariant-patching, bounded-denominator-determinant-lifts and unitary-shimura-integral-cohomology. (The twelfth of the earlier review, the conjugate self-duality of unitary modules, is closed on `main` by AutomorphicFormsOnReductiveGroups §2.26, which §0.9 now cites.) Each is closed by stating it as a new section at the end of the named layer of its supplier, or in this roadmap when it is special to it, and citing that section. This is for a separate pull request.

## N01 — Untouched text: README.md, the Mathlib and Tau Ceti supplier contracts: nine library citations carry a file line number

For example `Mathlib/FieldTheory/AbsoluteGaloisGroup.lean:42`. The number drifts with the next library commit; the declaration's name and file suffice.

## Previous findings

The previous review (at `84083f4`) had no finding (no R-numbered remark). Its small corrections and format note, for the record:

- C01 (§0.5 totally real) — repaired: line 162 cites "AutomorphicGaloisRepresentationsPartII §§AG2.6.3, AG2.6.27 (… over CM and over totally real fields: crystalline at unramified `π_v`)"; §AG2.6.27 states crystallinity at spherical coefficient-prime places over totally real `F`.
- C02 (route credits) — repaired: line 121 names §AG2.3.13 for the polarization (§AG2.6.34, §AG2.6.27 for totally real `F`); line 560 reads "local–global compatibility away from `l` is AutomorphicGaloisRepresentationsPartII AG2.5".
- C03 (description) — repaired: the description now says "the rest stay layer citations, which reach every section. About a hundred citations by title still name the layer".
- C04 (irreducibility premise) — not repaired: lines 146, 148 and 894 as before; written again as C01.
- C05 (inherited gaps) — partly repaired by `main`: eleven of twelve remain; written again as C02.
- N01 (library line numbers) — not repaired: nine remain; written again as N01.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| §0.5 (seeded; lines 156–160, statement at 158) against BLGGT14 §2.1 remark (7), p. 34; Ger19 Lemmas 5.1.6, 5.2.1, pp. 60–63 | level prime to `l`; soluble descent | BLGGT14 line 1558: level potentially prime to `l`, ordinary ⇒ `ι`-ordinary; Ger19 line 2808: totally real or CM, level prime to `l`; line 2692: descent `π_{L′}` ⇒ `π` | agree |
| §0.5 *Needs:* (line 162) against §§AG2.6.3, AG2.6.27 | `M` imaginary CM; `M` totally real | §AG2.6.3: "`F` CM", spherical ⇒ crystalline; §AG2.6.27: totally real essentially self-dual, crystalline at spherical places | covers both |
| §0.3 route (line 121) against §§AG2.3.13, AG2.6.34 | `n = 1, w = 1` | §AG2.3.13: `r^c ≅ r^∨ ⊗ ε_ℓ^{1−n}r(χ)`; §AG2.6.34: `µ(c_v) = (−1)^{n−1+w}χ_v(−1)`; with `χ_v(−1) = (−1)^{2} = 1`: `µ(c_v) = (−1)^{1} = −1` | agree, totally odd |
| §3.6 route (line 560) against AG2.5, §§AG2.6.3, AG2.6.10 | places `v ∤ l`; `v ∣ l` | AG2.5 (§AG2.5.3 full away-prime comparison): `v ∤ l`; §AG2.6.3: de Rham, `HT_τ = {a_{τ,i} + n − i}`, crystalline if spherical: `v ∣ l` | agree |
| §0.9 route (line 230) against AutomorphicFormsOnReductiveGroups §2.26 (seeded; text from `main`) | `σ = π ⊗ ‖det‖^{−w/4}`, `w = wt(χ)` | `σ^c ≅ σ^∨` gives `π^c‖det‖^{−w/4} ≅ π^∨‖det‖^{w/4}`, so `π^c ≅ π^∨ ⊗ ‖det‖^{w/2}`; `GL₁(ℝ)`, `|·|^{it}`: parameter `it ∉ ½ℤ`, not self-dual | agree; BLGGT14 Lemma 2.2.3 on printed p. 36 |
| §0.4 (lines 146, 148) against §AG2.6.10 | `n = 1`; `n = 2`, `χ₁` ramified | rank one: no premise; rank two: no Iwahori vector, §AG2.6.10 assumes `ExtremelyRegularIrreducibility 2` | C01 |

Rows for the untouched statements stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 route (line 121) | AutomorphicGaloisRepresentationsPartII §AG2.3.13 | yes | yes | polarization and sign of the constructed system |
| 0.3 route | AutomorphicGaloisRepresentationsPartII §§AG2.6.34, AG2.6.27 | yes | yes | polarization of the polarized system; totally real coefficient-prime descent; both inside layer AG2.6 of the *Needs:* line |
| 0.3 route | AutomorphicGaloisRepresentationsPartII §§AG2.6.3, AG2.6.10, AG2.5 | yes | yes | at `l`; away from `l` |
| 0.3 | ArithmeticGaloisRepresentations §7.4 | yes | yes | polarized representations with multiplier and the sign condition `ε = −µ(c)`, `𝒢_n`, total oddness; item unchanged, section read at this head |
| 0.3 | PotentialAutomorphyInfrastructure §§3.44, 3.45 | yes | yes | `ι`-ordinary `π` at each place above `l`; ordinarily automorphic `r` and `r̄`; items unchanged, sections read at this head |
| 0.4 (line 148) | AutomorphicGaloisRepresentationsPartII §§AG2.6.3, AG2.6.10 | yes | under a premise | C01 |
| 0.4 | PadicHodgeTheory §§3.4–3.5; PadicHodgeTheory §5.3 | yes | unchanged items, supplier name repeated only | section check resolves both |
| 0.4 | PotentialAutomorphyInfrastructure §3.44; EndoscopicTransferAndUnitaryTraceComparison §6.24 | yes | unchanged items, not re-read | |
| 0.5 (line 162) | AutomorphicGaloisRepresentationsPartII §§AG2.6.3, AG2.6.27 | yes | yes | CM and totally real |
| 0.5 | PotentialAutomorphyInfrastructure §§2.3, 2.5, 3.44, 3.47 | yes | unchanged items, not re-read | |
| 0.10 (line 232) | AutomorphicFormsOnReductiveGroups §2.26 | yes | yes | `π^c ≅ π^∨` for unitary half-integral modules of `GL_n(ℝ)`, `GL_n(ℂ)`; line from `main` |
| 0.10 | EndoscopicTransferAndUnitaryTraceComparison §§6.24, 6.26 | yes | yes | §6.24: prime-degree cyclic base change at every place, with the supplier's descent and self-twist alternative; §6.26: cyclic automorphic induction, whose base change is the isobaric sum of the Galois conjugates; items unchanged |
| 0.10 | ArithmeticGaloisRepresentations §§1.3, 5.3 | yes | yes | §1.3: continuous induction from an open subgroup, Frobenius reciprocity, transitivity, Mackey; §5.3: recognition from characteristic polynomials on a dense subset; items unchanged |
| Layer 0 Dependencies (line 267) | AutomorphicFormsOnReductiveGroups §2.26 | yes | yes | line from `main`; other items unchanged |
| 3.5 (line 548) | EndoscopicTransferAndUnitaryTraceComparison §§6.29 and 4.7a | yes | yes | weak base change and descent; Jacquet–Langlands at `S(B)`; form of the citation only changed |
| 3.5 | AutomorphicGaloisRepresentationsPartII §AG2.0.3 | yes | unchanged item, as in the previous review | |
| 3.6 (line 562) | EndoscopicTransferAndUnitaryTraceComparison §§6.29 and 4.7a | yes | yes | as in 3.5 |
| 3.6 | AutomorphicGaloisRepresentationsPartII §§AG2.3.1, AG2.6.3, AG2.6.10, AG2.2, AG2.5–AG2.6, AG2.7 | yes | unchanged items, as in the previous review | |

- The change since `84083f4`: six README lines are the pull request's own (121, 148, 162, 548, 560, 562: two route sentences, four *Needs:* lines); lines 232, 267 and 2183, `metadata.toml` (`core = true`), `PROGRESS.md` and `STATUS.md` came with merges of `main`. No heading, statement, Check or Lean declaration changed; no layer removed, retitled or added.
- Supplier sections read at this head: AutomorphicGaloisRepresentationsPartII §§AG2.3.13, AG2.6.3, AG2.6.10, AG2.6.27, AG2.6.34; AutomorphicFormsOnReductiveGroups §2.26; headings of EndoscopicTransferAndUnitaryTraceComparison §§4.7a, 6.29 and ModularityAndLanglandsExtensions §2.43.
- Source locators checked against the text, 4: BLGGT14 §2.1 remark (7) (p. 34) and Lemma 2.2.3 (p. 36); Ger19 Lemmas 5.1.6 (pp. 60–61) and 5.2.1 (p. 63). Of the 15 seeded targets, 0.5 lies in changed text and 0.9 in text `main` changed.
- Library declarations opened: none; `Suggested.lean` is unchanged and declares no theorem (its docstring names every headline as not statable), so there is nothing for the one-tactic probe or the `#check @name` comparison.
- Automatic checks: all pass. Dependency check: `depcheck: 152 roadmaps, 804 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s)`. `lake env lean` on `Suggested.lean` exits with no message.
- Files: against `main` the pull request changes 91 READMEs, 15 `Suggested.lean` files and its fingerprint-change record, as its description says; nothing outside the folders it names as its own.
- Overlaps: the one other open pull request that changes this folder merges cleanly with this head; no open pull request drops an id this README cites, and this change drops none.
- Filed text: none found.

Overlap check: read ModularityAndLanglandsExtensionsPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII and PotentialAutomorphyInfrastructure; the change adds no object; nothing shared.

Source independence: changed passages only. 2 passages (the statement of §0.5, the archimedean step of the route of §0.9) compared with 2 sources (BLGGT14, Ger19): none shared beyond the formula the mathematics forces; the six changed lines of the pull request are citation pointers. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the headlines are the automorphy lifting theorems of Thorne (2012, 2015, 2017) and Allen–Newton–Thorne (2020), the adjoint Selmer vanishing of Newton–Thorne (2023) and the rigid `R = T` theorem of Liu–Tian–Xiao–Zhang–Zhu (2021), used by Newton–Thorne's symmetric power functoriality; this rests on the README's Summary and References.

Scope: mainstream mathematics — number theory; headlines in Thorne, J. Inst. Math. Jussieu 11 (2012), J. Amer. Math. Soc. 28 (2015), Math. Z. 285 (2017); Allen–Newton–Thorne, Compositio Math. 156 (2020); Newton–Thorne, J. Eur. Math. Soc. 25 (2023); Liu–Tian–Xiao–Zhang–Zhu, Acta Math. Sinica 40 (2024); venues verified in Crossref's records; no source by the pull request's author.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.
- The fourteen seeded targets outside the text this pull request changed since `84083f4` (0.1, 0.8, 0.9 apart from its archimedean step, 0.11, 2.1, 3.12, 3.13, 5.9, 7.2, 7.9, 7.12, 8.14, 9.1, 10.4) were not reopened.
- The venue of BLGGT14 (Annals of Mathematics 179) was taken from the README's References; the cached text carries only the authors' running head.

## Source issues

- none

## For the human reviewers

- none
