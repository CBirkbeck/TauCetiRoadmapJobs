# Review of HilbertModularVarietiesAndShimuraCurves (pull request #4371 at a98a092)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `14cbec9`. The change rewrites the rational comparison H5.1 and three `F=ℚ` Checks (H1.6, H2.2, H2.2b) so that the tame `μ_N` level is the multiplicative curve `Y_μ(N)` directly, with the point-marked `Y₁(N)` reached only through `W_N⁻¹`, and it adds the dictionary between the source p-level action of H4.4 and the canonical adelic right action. I recomputed every frame, stabilizer and Tate-cusp claim of the new text and resolved its citations of ModularCurves §5.1a and ShimuraVarieties §§P.4, 8.14 at this head; all agree, and no layer or item of the README on `main` is lost. Accepted; two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The supplier paragraph credits ShimuraVarieties §P.4 with the transposed source p-level projection, which §P.4 does not state

Under "Convention comparison inputs" (line 4482) the README says §P.4 "supplies the canonical ρ realization for H5.1, including its distinct tame and transposed source p-level projections". A reader who opens §P.4 for the transposed projection finds only `ρ(A)=det(A)A⁻ᵗ`, the period map and the subgroups `K₀(N)`, `K₁(N)`, `K₁^{pt}(N)` with their retained data; the word "transpose" and the source p-level do not occur there. The transposition is derived inside H5.1 itself, from the H4.4 rule `γ·α=α∘adj(γ)` (for `F=(αe₁,αe₂)ᵗ` one gets `(dP−cQ,−bP+aQ)ᵗ=adj(γᵗ)F`), so nothing is unowned; the sentence only points at the wrong place.

The smallest change: say that §P.4 supplies ρ and the tame projections, and that the comparison with the transposed source p-level of H4.4 and H4.13 is made in H5.1.

## C02 — The pull request's description does not say that it revises this roadmap

The description lists the consumers whose citations were updated ("AdelicImagesAndModularCurves, ChromaticHomotopyTheory, PerfectoidShimuraVarieties and KatoEulerSystems") and closes with "Roadmap: ModularCurves"; it never names HilbertModularVarietiesAndShimuraCurves. A reader cannot tell from it that H5.1 on `main` is rewritten here: the former identification of the `μ_N` level with the point-marked `Y₁(N)` through a Cartier-dual quotient is replaced by the direct `Y_μ(N)` comparison, and ModularCurves §5.1a and ShimuraVarieties §P.4 become inputs of H5.1.

A sentence that would be right: "HilbertModularVarietiesAndShimuraCurves (a revision of the roadmap on main, README only): H5.1 and the `F=ℚ` Checks of H1.6, H2.2 and H2.2b now identify the tame `μ_N` level with `Y_μ(N)` of ModularCurves §5.1a directly, reach `Y₁(N)` only through `W_N⁻¹`, and relate the source p-level action of H4.4 to the canonical right action of ShimuraVarieties §P.4 by transposition; no section is removed or renumbered and `Suggested.lean` is unchanged."

## N01 — `K₁^{pt}` is written with TeX braces outside a code span

In H5.1 (lines 1192 and 1201) the point stabilizer appears as K₁^{pt}(N) in running text. Put it in a code span, as ShimuraVarieties §P.4 does.

## N02 — The `*Needs:*` line of H5.1 omits H4.4 and H4.13

The new proof route uses the H4.4 action and H4.13's `Γ₀(pᵐ,pⁿ)` by name, but the `*Needs:*` line (line 1212) lists only H0.2, H1.6, H4.6 and H4.8 among this roadmap's sections. Both are earlier, so no order changes; adding them makes the line complete.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| H5.1: tame `K₀(c,N)` retains `⟨Q⟩` under the canonical right action `F·g=adj(g)F` | `g=[[a,b],[0,d]]`, `F=(P,Q)ᵗ` | `F·g=(dP−bQ, aQ)ᵗ`; second entry `aQ`, a unit multiple of Q | true | none |
| H5.1: last-row `K₁(c,N)` retains α with `α(e_N(P,Q))=Q` | `g=[[a,b],[0,1]]` | `F·g=(P−bQ,aQ)ᵗ`, pairing `ζ^a`, new `α(ζ^a)=aQ` so `α(ζ)=Q` | true | none |
| H5.1: `K₁^{pt}` retains the point Q and is a separate level | `g=[[1,b],[0,d]]`; mod 5 `diag(1,2)`, `diag(2,1)` | `F·g=(dP−bQ,Q)ᵗ`; `diag(1,2)` fixes Q, `diag(2,1)` sends Q to 2Q | true | none |
| H5.1: source action `γ·α=α∘adj(γ)` is canonical right `γᵗ` on `F=(αe₁,αe₂)ᵗ` | general γ; `γ=[[1,1],[0,1]]` | `α(adj(γ)e₁)=dP−cQ`, `α(adj(γ)e₂)=−bP+aQ`; `adj(γᵗ)F` the same; example gives `(P,−P+Q)` both ways | true | none |
| H5.1: left action of γ matches right action of `γᵗ` | product `γδ` | `(γδ)ᵗ=δᵗγᵗ`, `F·(δᵗγᵗ)=(F·δᵗ)·γᵗ=γ·(δ·α)` | consistent | none |
| H5.1: source upper-triangular `Γ₀(pᵐ,pⁿ)` retains `⟨P⟩`; canonical upper-triangular `K₀` retains `⟨Q⟩` | `c≡0` | source: first entry `dP`; canonical: second entry `aQ` | true | none |
| H5.1: comparison by right translation by `J=[[0,1],[−1,0]]` | `K` upper triangular | `J⁻¹[[a,b],[0,d]]J=[[d,0],[−b,a]]` (lower triangular, the transposed group); `F·J=(−Q,P)ᵗ` | true | none |
| H5.1 Check: Tate frame `(q^(1/pⁿ),ζ_(pⁿ))` | `P=q^(1/pⁿ)`, `Q=ζ` | canonical `K₀`: `⟨Q⟩=μ_(pⁿ)`; source: `⟨P⟩=⟨q^(1/pⁿ)⟩`; the two differ, so the Check separates the conventions | true | none |
| H5.1: pairing multiplier under the dictionary | γ any | H4.4 multiplier `det γ`; canonical `det(adj(γᵗ))=det γ` | agree | none |
| H5.1 and H1.6 Check: `μ_N` level is `Y_μ(N)` at `K₁(N)={c≡0,d≡1}`; `Y₁(N)` via `W_N⁻¹` | `F=ℚ`, `c=ℤ`, `N≥4` | BHW23 Def. 5.2(3): `K₁(c,N)` has last row `(0,1)`; `K_c=GL₂(ℤ̂)`; ShimuraVarieties §8.14 `mu_iso` at `K₁(N)`; ModularCurves §5.1a `W_N:Y₁(N)≅Y_μ(N)` | agree | none |
| H2.2, H2.2b Checks: integral `Y_μ(N)` of ModularCurves §5.1a | `F=ℚ`, `N≥4` prime to p | §5.1a is over `ℤ[1/N]` with base change; `ℤ_(p)` is a base change when `p∤N`; fine scheme for `N≥4` | true | none |
| Source action convention against BHW23 | Def. 5.4(4), Rem. 5.8, Def. 8.17 | frame of `A∨[pⁿ]`, precomposition with `det(γ)γ⁻¹`, `Γ₀(pᵐ,pⁿ)` by `pᵐ∣c`; subgroup level from `α(1,0)`, and `adj(γ)(1,0)ᵗ=(d,−c)ᵗ` | agrees with `⟨P⟩` | none |

- Source locators checked against the text: 6 (BHW23 Definitions 5.2, 5.4, 5.7, Remark 5.8, §5.1.2, Definition 8.17, with printed pages 1741–1744 and 1773; BHW23 line 1266, 1296, 1370, 1383, 1391, 2479).
- Library declarations opened: none (the change adds no Lean and names no library declaration).
- Cross-roadmap citations resolved at this head: ModularCurves §5.1a (present in this pull request's ModularCurves folder, not yet on `main`); ShimuraVarieties §P.4 and §8.14; consumers of H5.1 (ShimuraCompactifications, PerfectoidShimuraVarieties) cite it by id only and remain valid.
- Record against the merge base: 13 layers, none removed, retitled or added; H5.1, H1.6, H2.2, H2.2b keep their ids and subjects; one supplier subsection heading added.
- Dependency check output: `depcheck: 51 roadmaps, 277 edges, 0 problem(s)`.
- Elaboration of `TauCetiRoadmap/HilbertModularVarietiesAndShimuraCurves/Suggested.lean`: no error and no warning; the file declares nothing (its docstring says why), unchanged by this pull request; no declaration to probe.
- No file outside the pull request's own roadmap folders is changed. Two other open revisions also touch this folder; their heads conflict with this one only in other folders.
- Overlap check: read AutomorphicGaloisRepresentations, PotentialModularityAndCompatibleSystems, EndoscopicTransferAndUnitaryTraceComparison, CompletedCohomologyAndLocalGlobalCompatibility, AutomorphyLiftingBeyondTaylorWiles; nothing shared in the changed text (`Y_μ(N)` and `W_N` are owned by ModularCurves §5.1a, ρ and the `K₁` levels by ShimuraVarieties §§P.4, 8.14, and H5.1 cites both).

Source independence: 5 passages compared with 1 source (BHW23), changed passages only, none shared; largest share BHW23, 45 of 264 locators; contents not compared (the change adds, removes and reorders no layer).

Research link: The roadmap states the Čerednik–Drinfeld uniformisation (Boutot–Zink), Ihara's lemma for Shimura curves (Manning–Shotton 2019), and Taylor's paired-torsion moduli used for potential modularity; its Hilbert level conventions are those of Birkbeck–Heuer–Williams 2023. Rests on the README summary and BHW23 §5.

## Not verifiable

- The seeded sample names its targets only by kind; of them I checked those that fall in changed or affected text (H1.6, H4.4, H4.13, H5.1). BHW23 §8.3.1 (pp. 1774–1775) for H4.13 was not read beyond Definition 8.17.

Automatic checks set aside as false positives: none (the one flagged point of form is N01).

## Source issues

- none

## For the human reviewers

- none
