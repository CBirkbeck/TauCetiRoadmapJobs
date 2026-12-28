# Review of PadicHodgeTheory (pull request #7831 at be11d26)
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `cf6e843`: one sentence added to the supplier contracts under "From NoncommutativeAndEquivariantIwasawa", naming item 1 of that roadmap's §0.13a as an input of §4.4. The sentence agrees with §0.13a as it stands on `main`, hypothesis by hypothesis, and repairs the previous review's C01; the title and description agree with this head. Accepted with no findings; one small correction, on untouched text and for a separate pull request, and no format note. Nothing is left for a human to decide.

## C01 — Untouched text: §4.4, the paragraph "Zero Sen operator and inertia" (README line 842), uses Sen's theorem as a route input, and no section on `main` states it as a target

The paragraph says "Use Sen's theorem", that the Lie algebra of the inertia image is the smallest `ℚ_p`-subspace of `End(V)` whose extension to `C` contains the Sen operator, and derives the zero-Sen criterion from it; the theorem itself is not among the statements §4.4 asks to be proved, and no README on `main` states it. The *Needs:* line and the new sentence of the supplier contracts supply the Lie algebra (NoncommutativeAndEquivariantIwasawa §0.13a, item 1) and, rightly, name no owner of Sen's theorem, since there is none. A separate pull request could add "Prove Sen's theorem …" to that paragraph; this pull request need not touch it.

## Previous findings

The previous report had no findings (R); its two small corrections are accounted for here.

- C01 (previous) — repaired: "Section 4.4 uses the supplier's §0.13a, item 1, for the image of inertia in its zero-Sen criterion: a closed subgroup of `GL_n(ℤ_p)` is a compact p-adic analytic group, and its Lie algebra is the `ℚ_p`-span …" (line 1608).
- C02 (previous) — not repaired, untouched text: "Use Sen's theorem (also Ohkubo, Theorem 3.1 for perfect residue field) that the Lie algebra of the inertia image is the smallest `ℚ_p`-subspace …" (line 842). Written again as C01 above.

## Verified sound

| statement | instances tried | values computed (this side / other side) | result | change |
|---|---|---|---|---|
| New sentence of the supplier contracts against NoncommutativeAndEquivariantIwasawa §0.13a, item 1 (span of logarithms, any k) | n=1: G=1+pℤ_p, k=1,2,3; G=μ_(p−1) | log(1+p^kℤ_p)=p^kℤ_p, span ℚ_p for each k; μ_(p−1)∩(1+pℤ_p)=1, span 0. §0.13a: "for every k≥1", same values | Agrees; span independent of k | none |
| Same sentence, the clause "`k≥2` when `p=2`" | p=2, G={±1}⊂ℤ₂^× | k=2: G∩(1+4ℤ₂)=1, span 0, G finite. §0.13a carries the same restriction `k≥2` at p=2 | Agrees with the supplier's hypothesis | none |
| Same sentence, non-abelian and degenerate cases | upper unipotent U⊂GL₂(ℤ_p); n=0 | log[[1,x],[0,1]]=[[0,x],[0,0]], span a line, U infinite; n=0: trivial group, Lie algebra 0, as §0.13a states explicitly | "compact analytic" and the span both as in item 1 | none |
| Sentence's use ("image of inertia in the zero-Sen criterion") against §4.4 | unramified χ; extension by logχ | χ(I_K)=1: span 0, Θ=0. Extension: inertia image infinite unipotent, span a line, Θ=[[0,1],[0,0]]≠0 | Zero span iff finite image, matching §4.4's Checks | none |

Rows for untouched statements stand as in the previous review, of `cf6e843`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 (supplier contracts sentence) | NoncommutativeAndEquivariantIwasawa §0.13a | yes (main, heading "0.13a Rational continuous cohomology and Lie algebra cohomology") | yes | item 1: closed subgroup of `GL_n(ℤ_p)` compact analytic, `L(G)` the span of `log(G∩(1+p^kM_n(ℤ_p)))`, k≥1 (k≥2 at p=2) |

- Changed passages: 1 sentence (README line 1608); it adds no section, target, source or Lean statement. The *Needs:* line of §4.4 (line 867) that it mirrors is unchanged since `cf6e843`.
- Direction of supply: NoncommutativeAndEquivariantIwasawa is at position 40 of the merge order and on `main`; this roadmap at 150. Dependency check, re-run: `depcheck: 170 roadmaps, 1043 edges, 0 problem(s)`. Section check, re-run: `sections: 0 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: exit 0, `declaration uses sorry` (line 70) the only warning. All automatic checks passed at this head.
- Fingerprint record: `PadicHodgeTheory.4.4` is `editorial`, read as editorial; against the merge base §4.4 gains only its *Needs:* line, no hypothesis or conclusion changes. The record file counts 13 editorial and 1 strengthened, as the description says.
- Record against the merge base: 4 lines inserted, none deleted; no layer, heading, item or Lean declaration removed or retitled; `metadata.toml` has `core = true`. Nothing changes outside the pull request's own folders and its record file.
- Pull request's text: the title and the sentence on this folder ("§4.4 lists its own inputs …; the supplier contracts under that roadmap name item 1 of §0.13a as an input of §4.4") agree with the head. Its statement about pull request #4629 was checked at that head: its line 1630 has a sentence on §0.13a at the same place naming §§4.4 and 4.7; the stated order (the second to merge keeps that sentence) is given.
- Seeded sample: none of its 15 targets lies in the changed passage; the README flags no locator as unverified; the changed sentence carries no source locator.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared beyond the cited sections (Lie algebra of a closed matrix group → NoncommutativeAndEquivariantIwasawa §0.13a). No cited id is dropped by an open pull request.
- Filed text: none found.

Source independence: changed passages only. 1 passage compared (the new sentence of the supplier contracts) with 1 text, the supplier's §0.13a: it restates the mathematics in its own words and holds no source wording; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4 compares the Robba, Sen and differential realizations of Berger's proof of p-adic monodromy (Berger 2002, B02) and its Wach lattices (Berger 2004, B04), linked to Fontaine–Laffaille (1982); from the README's statement of purpose and its sources.

Scope: mainstream mathematics — Fontaine, *Arithmétique des représentations galoisiennes p-adiques*, Astérisque 295 (2004) (venue read on the Numdam cover); Fontaine–Laffaille, Ann. Sci. ÉNS 15 (1982), per the Numdam item the README links; Bhatt–Morrow–Scholze (arXiv 1602.03148v3 read). The change adds no target.

## Not verifiable

- Published venue of BMS1 (Publ. Math. IHÉS): only the arXiv v3 text was read; no other venue claim depends on it.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
