# Review of PadicHodgeTheory (pull request #7907 at 1391e58)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `021968c`: the split of the `log_K` paragraph of §0.5 and the new clause of Layer 0's Dependencies. The previous report had no findings and two small corrections; the Dependencies one is repaired, the other is not and now covers `log_K` as well. The changed sentences are true, and PadicPeriodRings §5.5 at this head states everything the new paragraph takes from it. Accepted with no findings and one small correction, not blocking: the logarithms on all units and on `K̄ˣ` are restricted to residue fields algebraic over `𝔽_p`, although Brinon–Conrad Lemmas 9.2.2 and 9.2.6 give both for every perfect residue field. Nothing is left for a human to decide.

## C01 — `λ` on all units and `log_K` on `K̄ˣ` are stated only for `k` algebraic over `𝔽_p`, but the cited lemmas give both for every perfect residue field

In §0.5 the paragraph on `log_K` (line 224) now opens "For `k` algebraic over `𝔽_p`, `q∈m_K∖{0}` and `c∈K`, prove there is a unique extension `log_K:K̄ˣ→K̄` of the unit logarithm", and the extension of `λ` to `(O_C^♭)ˣ` (lines 203–205) and the `λ_st` formula (line 216) carry the same restriction. A reader concludes that these maps need the residues to be roots of unity. The lemma cited for `log_K`, Brinon–Conrad Lemma 9.2.6 (pp. 139–140), is stated for their general `K` with perfect residue field: the text before it defines the canonical logarithm on `O_K̄ˣ` as the usual one on 1-units and trivial on the Teichmüller lifts of `k̄ˣ`, and the lemma extends that map uniquely to `K̄ˣ` with `log_K(q)=c` (BC lines 5877 and 5882–5887). The same holds for `λ` after Lemma 9.2.2 (pp. 137–138). Each finite extension of `K` in `K̄` is complete with perfect residue field, so the Teichmüller lifts exist; for `k=𝔽_p(x)^perf` the class of `x` has infinite order, no `m` with `y^m` a 1-unit exists, and only the Teichmüller form applies. PadicPeriodRings §5.5, which this pull request also edits, already uses that unit logarithm for every perfect `k`: "the unit logarithm uses the Cohen/Teichmüller decomposition and the convergent logarithm on principal units".

Nothing stated is false, and no consumer is cut off: §§9.1–9.2 use `log_K(q)` for `K` finite over `ℚ_p`. The smallest change that brings the text to the generality of its sources: define the unit logarithm, and `λ`, as zero on the Teichmüller lifts of `k̄ˣ` for every perfect `k`, keep `m⁻¹log[y^m]` as the description when `k` is algebraic over `𝔽_p`, and drop "For `k` algebraic over `𝔽_p`" from the `log_K` and `λ_st` sentences; the matching sentences of PadicPeriodRings §§5.5 and 5.7 would follow. If the restriction is a deliberate choice of scope, one clause saying that Brinon–Conrad's lemmas hold for every perfect `k` and that the general case is outside this section would stop the reader from inferring a mathematical obstruction.

## Previous findings

The previous report (of `021968c`) had no finding; its two small corrections are accounted for here.

- C01 — not repaired: "For `k` algebraic over `𝔽_p`, `q∈m_K∖{0}` and `c∈K`, prove there is a unique extension `log_K`"; the restriction on `λ` stands and now covers `log_K` too. Written again above as C01.
- C02 — repaired: Layer 0's Dependencies now reads "PadicPeriodRings §5.7 for the principal-unit logarithm used in §0.5"; the six other units of Layer 0 that share the paragraph are recorded `editorial`, §0.5 `strengthened`.

## Verified sound

| statement | instances tried | values computed (this side / other side) | result | change |
|---|---|---|---|---|
| Unique `log_K` on `K̄ˣ` with `log_K(q)=c`, `k` algebraic over `𝔽_p` | `x` with `v_p(x)=(m/n)v_p(q)`; `k=𝔽_p(x)^perf` | `log_K(x)=(log(xⁿ/q^m)+mc)/n` / BC line 5898 same. General `k`: BC defines it, head does not | True; narrower than BC Lemma 9.2.6 | C01 |
| Change of `c` adds `v_p(x)(c'−c)/v_p(q)` | `x=q`; `x` a unit | `c'−c` / `log'_K(q)−log_K(q)=c'−c`. Unit: `0` / `0` | Agree with BC line 5886 | none |
| `log_K(π)=(c+log(v))/e` for `π^e=p·v` | `K=ℚ_p(√p)`, `π=√p`; `K=ℚ₂(i)`, `π=1+i` | `e=2,v=1`: `c/2` / `2·log_K(π)=c`. `π²=2i`, `log(i)=0` since `4·log(i)=log 1`: `c/2` | Agree; equals PadicPeriodRings §5.5 `ℓ_c(π)` | none |
| Image of `u_π`: `log_dR([π^♭]/π)+log_K(π)` | `π=p`, `c=0` | `log_dR([p^♭]/p)+0` / §5.5: `u↦ℓ_p+c`, `ℓ_p=log_dR([p^♭]/p)` | Agree | none |
| Consumers of `log_K` under the new restriction | §§9.1–9.2, `q∈Kˣ` | `H¹(K,ℚ_p(1))=ℚ_p⊕K` holds for `K` finite over `ℚ_p`, residue field finite / restriction admits it | No consumer loses its input | none |
| Supplier edge of §0.5 to PadicPeriodRings §5.7 | Dependencies paragraph, line 273 | "§5.7 for the principal-unit logarithm used in §0.5" present / §5.7 exists at this head | Edge stated | none |

The rows of the previous review for the untouched statements (the `λ` formula, `φλ=pλ`, `λ_st`, the `A_max` presentation, the principal-unit series at `p=2`, the headline `potentiallyMultiplicativeTwistReduction`) stand as in the previous review, of `021968c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | PadicPeriodRings §5.5 | yes (this head) | yes | Tensor embedding for every perfect `k` and every `p`; `u↦ℓ_p+c`; crystalline restriction, Galois equivariance, change of branch, pullback filtration; `ℓ_c(π)=(c+log(v))/e`; `u_π↦log_dR([π^♭]/π)+ℓ_c(π)` |
| 0.5 | PadicPeriodRings §5.7 | yes (this head) | yes | Principal-unit `log[x]` for every `C`, `p=2` included; now listed in Layer 0's Dependencies |

- Source locators checked against the text: 1 (BC Lemma 9.2.6 with the definition of the unit logarithm before it, printed pp. 139–140; hypotheses general perfect residue field).
- Cross-roadmap citations resolved: 2 rows above, PadicPeriodRings read at this head; its diff since `021968c` (§§5.2, 5.5, 7.5.3) changes nothing §0.5 uses except the one sentence of §5.5 that mirrors the restriction.
- Automatic checks: all passed at this head. Dependency check, re-run: `depcheck: 143 roadmaps, 732 edges, 0 problem(s)`. Section check, re-run: `sections: 0 finding(s) against 24c1923d74b6 (CYCLE, UNRESOLVED and HELD block)`. Elaboration: `sorry` at line 70 the only warning; the change touches no Lean.
- Fingerprint record: 7 units of this folder. `0.5` is `strengthened` (right: the section gained the §5.7 input and the residue-field hypotheses). `Layer0`, `0.1`–`0.4` and `0.6` are `editorial`: they change only through the shared Dependencies paragraph, whose new clause names an input of §0.5 alone, so what they require is unchanged.
- Record against the merge base: no layer, heading, item or Lean declaration removed, retitled or added. `metadata.toml` has `topic = "math.NT"` and `core = true`. Outside the folder the pull request changes only `TauCetiRoadmap/PadicPeriodRings/README.md` and its two record files.
- Seeded sample: none of its 15 targets falls in the changed passages; the README flags no locator as unverified.
- Overlap check: read PadicPeriodRings, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology; the branch interface and tensor embedding → PadicPeriodRings §5.5, the principal-unit series → PadicPeriodRings §5.7, the all-units `λ` and `log_K` on `K̄ˣ` → this roadmap §0.5; nothing else shared. The conflicts with #3027 and #6712 in this README are as in the previous review, outside §0.5; #4629, #6810 and #7831 merge cleanly.
- Pull request's text: the title and both bullets agree with the head ("the all-units extension for residue fields algebraic over `𝔽_p`" covers the new restriction on `log_K`). Filed text: none found.

Source independence: changed passages only. 1 passage compared with 1 source (BC, at Lemma 9.2.6), none shared; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §0.5 supplies the period logarithms from which `B_st` and its embedding in `B_dR` are built (Fontaine, *Le corps des périodes p-adiques*, 1994; Brinon–Conrad notes §9.2), used by the semistable comparison and Tate-curve periods of Layers 8–9. Rests on the README's sources and on BC §9.2 as read.

Scope: mainstream mathematics — the change adds no target. Its statements are in Brinon–Conrad, CMI summer school notes (author's page, read; unrefereed notes) and, per the README's references, Fontaine, Astérisque 223 (1994) and Colmez, J. Inst. Math. Jussieu 1 (2002); the last two venues not re-verified here.

## Not verifiable

- Fontaine–Ouyang (6.9), p. 119, cited beside BC for the image-independence statement: not opened in this review; the sentence that cites it is unchanged in substance.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
