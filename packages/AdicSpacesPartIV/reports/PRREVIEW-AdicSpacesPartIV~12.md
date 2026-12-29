# Review of AdicSpacesPartIV (pull request #9941 at e1bce95)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 88 changed lines since `c622521`. I checked §F1.19's definitions, all clauses of (a)–(c), proof routes and Checks, its pinned library inputs, overlaps, preservation of the existing roadmap, and the pull request's description. No blocking finding remains; there are three small corrections and three format notes, including the competing §F1.19 and the description's reversed merge order. The earlier nonblocking remarks remain, and the possible identification with Monsky–Washnitzer's original relative definition could not be verified; no human decision is required for this verdict.

## C01 — The second pull request adding §F1.19 must renumber its addition and its citations

The two additions cannot retain the same identifier. Pull request #9802 adds “F1.19 algebraic and weakly complete Čech cochains on projective schemes over dagger-finite rings” at `TauCetiRoadmap/AdicSpacesPartIV/README.md`, line 6444. Its definitions at lines 6448–6458 are the case `C = ℤ` of this addition. Its consumer explicitly takes the relative construction from this pull request (`TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIII/README.md`, lines 65–69), and the merge order places AbelianDualityAndLiftingPartII first.

The description's generated `merge-order` block nevertheless includes #9802 among revisions “which must merge first”. Correct that block to put this addition first; #9802 then renumbers its addition and citations and cites these common definitions. In any event, the second to merge renumbers its addition and its citations. This folder needs no renumbering on the stated order.

## C02 — The description incorrectly says there are no changes outside the new roadmap's folder

The description must account for changes to supplier folders so readers can identify the full scope of the pull request. Its Validation paragraph incorrectly reports zero changed paths beyond the new roadmap’s folder. There are five changed files in the four supplier folders: the READMEs of AdicSpacesPartIV, AbelianSchemesAndArithmeticModuli, PadicDifferentialEquationsAndRigidCohomology and SchemeAndStackFoundations, and AbelianSchemesAndArithmeticModuli's `Suggested.lean`. The description already identifies those additions elsewhere. Replace the clause with “outside the new roadmap's folder, the diff changes only the four named supplier folders, in five files”.

## C03 — Untouched text: three PerfectoidSpaces citation lists in README.md omit the plural section sign

The *Needs:* line at line 1590 has “PerfectoidSpaces P1.10 and P2.10”; the Dependencies at lines 2652 and 2654 similarly list several ids after a bare roadmap name. These unchanged passages are outside this addition's dependencies. In a separate pull request, write `PerfectoidSpaces §§P1.10 and P2.10`, `PerfectoidSpaces §§P1.10, P2.9–P2.10 and P3.17a.1–P3.17b`, and `PerfectoidSpaces §§P1.1, P1.30–P1.31 and P3.17a.1–P3.17a.4`, so the dependency reader retains every supplier edge.

## N01 — The Nakayama declaration on the new Needs line has a replacement at the pin

At line 6518, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` is deprecated in favour of `Submodule.eq_bot_of_le_smul_of_le_jacobson` (`Mathlib/RingTheory/Nakayama.lean`, lines 120–129). The replacement would avoid a deprecation warning when checking the cited name.

## N02 — The downstream-consumer list does not mention the new section's consumer

A sentence under `## Downstream consumers`, line 6635, could name AbelianDualityAndLiftingPartII §1.1 as using §F1.19(a)–(b). This would document the addition's use alongside the existing consumers.

## N03 — Functoriality is a consequence of clause (a), but is named only in the route

The route lists “functoriality” at line 6489, and AbelianDualityAndLiftingPartII §1.1(a)(ii) cites it. Adding “Consequently weak completion is functorial” after the extension property in (a) would make that immediate consequence explicit; uniqueness already proves it.

## Questions for the author

- Is weak completeness relative to `C` intended to identify with Monsky–Washnitzer's relative definition in MW68 §1? A locator would clarify the connection. Van der Put (2.1), p. 35, defines only the finitely generated notion over a complete DVR; I could not obtain MW68 through the legal-source service. This does not affect the explicit derivations in §F1.19.

## Verified sound

The previous review had no R-findings. At this identical head, its C01 (competing “F1.19”), C02 (the claim of zero changed paths beyond the new roadmap’s folder), C03 (“PerfectoidSpaces P1.10 and P2.10”), N01 (the deprecated Nakayama name), N02 (the consumer list), and N03 (“functoriality”) are not repaired and are retained above. N01's additional suggestion to name Krull intersection is supported by `IsHausdorff.of_le_jacobson`, opened here; its omission is not an unowned prerequisite because Mathlib already supplies it.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Linear growth over a subring | `A = ℤ[T]`; `C = ℤ` versus `C = A`; `x_n = T^(n²)` | Over `ℤ`, degrees `n² > D(n+1)` eventually for every finite generating set; over `A`, `s = {1}` suffices. | Subring matters; ordinary completion is a wrong model. | none |
| Sum congruences and uniqueness | `A = ℤ`, `p = 2`, sequence `0,1,0,1,…` | Partial sums modulo `1,2,4,8,16`: `0,0,2,2,10`; limit `−2/3` has these residues; two sums differ in `⋂2ⁿA = 0`. | Definition and non-example agree. | none |
| Weak completeness; zero parameter | Any `A,C`, `p = 0` | `0⁰A = A`; `0ⁿA = 0` for `n ≥ 1`; every sum is `x_0`; `W ≅ A`. | Holds, including the zero ring. | none |
| Weak completeness; unit parameter | Any `A,C`, `p = 1`; also `A = ℤ[1/p]` | Every quotient is `0`, hence `W = 0`; intersection is `A`, so separatedness forces `A = 0`. | No implicit injectivity of `A → W`. | none |
| Dagger-finite definition | `B = ℤ`, prime `p`; `B = ℤ[1/p]`; parameters `0,1` | Respectively `B† = ℤ_p, 0`; at `0`, quotients are finite-type rings; at `1`, only `0`. | Degenerate quotients are allowed. | none |
| `W` is a subring | Two growth sequences with finite sets `s,t` | Cauchy coefficient `n` uses at most `n+2` factors; adjoining pairwise products reduces this to at most `n+1`. | Multiplication closes; addition uses `s ∪ t`. | none |
| (a) Reduction isomorphism | `A = ℤ`, `p = 2`, `n = 0,1,2`; a general vanishing reduction | Quotients are `0, 𝔽₂, ℤ/4` on both sides; a vanishing head is `pⁿb`, leaving a shifted growth tail. | Kernel exactly `pⁿW`; constants give surjectivity. | none |
| (a) Weak completeness of `W` | Nested sums; outer monomial has `r ≤ N+1` factors, inner indices total `m` | At exponent `k = N+m`, expanded products have at most `m+r ≤ k+1` factors in one finite union. | Flattened sum remains in `W`; reduction kernels give separation. | none |
| (a) Existence and uniqueness of extension | `ℤ → ℤ₂`; two extensions agreeing on `A` | Extension sends the alternating sequence to `−2/3`; their difference on every element is `0 mod pⁿ` for all `n`, hence `0`. | Well-defined extension; uniqueness gives identity and composition laws. | none |
| (a) Preservation of regularity | `A = ℤ`, `p = 2`; control `A = ℤ/4` | Multiplication by `2` has zero kernel on `ℤ₂`; on `ℤ/4`, kernel `{0,2}` already violates the hypothesis. | Holds; no torsion-free claim without the hypothesis. | none |
| (a) Geometric inverse and Jacobson radical | `A = ℤ₂`, `a = 2`, truncation `n = 2` | `(1−4)(1+4) = −15 = 1−16`; limiting inverse `−1/3`; in `ℤ`, `−3` is not a unit. | Correct sign and unit criterion. | none |
| (a) Integral extension | `A = ℤ_p`, `B = A[u]/(u²−p)`; control `A[T]` | Powers reduce to `p^j` and `p^j u`; two coefficient sums lie in `A`; `1−pT` has no polynomial inverse. | Finite integral equations preserve linear growth; integrality matters. | none |
| (a) Separation in integral clause | Square-zero extension `B = ℤ_p ⋉ (ℚ_p/ℤ_p)` | Every `(a,m)` satisfies `(X−a)²`; `⋂pⁿB = 0 ⋉ (ℚ_p/ℤ_p) ≠ 0`. | Integral alone is insufficient; the stated separation hypothesis excludes it. | none |
| Comparison with Tau Ceti's finite-type weak completion | Polynomial generators `x`; slope `c ∈ ℕ`; maximum degree `D` of a finite set | Degree `≤ c(j+1)` factors into `≤ j+1` monomials of degree `≤ c`; conversely degrees are `≤ D(n+1)`. | Exact comparison on the stated finite-type domain. | none |
| (b) Change of coefficients to `ℤ_p` | `B = ℤ[T]`, `p = 2`; digit expansions of coefficients | At exponent `n`, only `j ≤ n` contribute, with degree `≤ c(j+1) ≤ c(n+1)`; both rings are `ℤ₂⟨T⟩†`. | No growth is lost in digit expansion. | none |
| (b) Noetherianity and faithful flatness | `B = ℤ`, prime `p`; `B = ℤ[1/p]`; `B = ℤ[T]` | Completion maps respectively `ℤ_p → ℤ_p`, `0 → 0`, and `ℤ_p⟨T⟩† → ℤ_p⟨T⟩`; cited hypotheses hold. | General case follows from §F1.5 and pinned theorems. | none |
| (b) Quotients are weakly complete | `ℤ_p/(p²)`; `ℤ_p⟨T⟩†/(T−p)` | First: sums truncate to `x_0+px_1`; second: quotient `ℤ_p`; in general Krull intersection gives `⋂pⁿ(B†/J)=0`. | Lifting a finite generating set lifts every growth sequence. | none |
| (b) Finite-type extensions remain dagger-finite after completion | `R = ℤ_p`, `R′ = R[T]` or `R[1/p]` | Respectively `R′† = ℤ[T]†` and `0`; in the general image argument, inclusion composed with extension is `id`. | Image `D` equals `R′†`. | none |
| (c) Domain lifting | `R = ℤ_p`; control `R = ℤ/p²`; `x=pᵃx′`, `y=pᵇy′` | `v_p(xy)=a+b` for nonzero `x,y`; in the control, `p·p=0` although residue is a field, and `p` is not regular. | Regularity and separatedness supply the required cancellation. | none |
| (c) Freeness lifting | `R = ℤ_p⟨T⟩†`, `k = 𝔽_p[T]`; ranks `0,1,2` | Lifted map has reduction `id:k^r→k^r`; split kernel has `K/pK=0`; Nakayama gives `K=0`, so ranks remain `0,1,2`. | Noetherianity supplies finite presentation; flatness supplies projectivity. | none |
| Check: `ℤ† = ℤ_p` | Any integer coefficient sequence, prime `p` | With `s={1}`, all coefficients have degree `0`; digit sequences give every element of `ℤ_p`. | Both inclusions hold. | none |
| Check: `ℤ` is not weakly complete | `p=2`; `p≥3` | `1−2·2=−3 ∉ ℤˣ`; for `p≥3`, `1−p≤−2 ∉ ℤˣ`; alternating sum at `2` is `−2/3`. | Holds. | none |
| Check: the local ring is not weakly complete | `ℤ_(p)`, prime `p`; square-index sequence | Digit `1` occurs at `0,1,4,9,…`; successive gaps `1,3,5,…` are unbounded; sum is not rational, although `1−pa ≡ 1 mod p`. | Unit condition alone is insufficient. | none |
| C01: overlap at `C = ℤ` | Definitions in #9802 and this §F1.19 | Both use the same `n+1` bound, the same partial sums modulo `pⁿ`, and quotients of finite-type weak completions. | One owner, AdicSpacesPartIV; colliding additions need ordering. | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| F1.19 | No other roadmap in its Needs clause | — | — | §F1.5 is internal; the remaining inputs are pinned Tau Ceti and Mathlib declarations. |

- Source locators: opened vdP §2, (2.1), p. 35, and (2.2), p. 36, for §F1.5's quotient convention and Noetherianity; these do not claim arbitrary-subring generality. The addition has no external locator and gives its derivation.
- Library inputs: opened and `#check`-elaborated all 11 cited declarations plus Krull intersection. Tau Ceti files under `TauCeti/RingTheory/Dagger/WeakCompletion/`: `Basic.lean:222`, `Quotient.lean:158`, `Quotient.lean:179`, `Quotient.lean:192`, `Map.lean:78`, `Jacobson.lean:167`, `Jacobson.lean:190`, `Noetherian.lean:77`, `FaithfullyFlat.lean:64`; Mathlib `RingTheory/Flat/EquationalCriterion.lean:286`, `RingTheory/Nakayama.lean:126`, `RingTheory/AdicCompletion/Noetherian.lean:27`.
- Elaboration: direct `lake env lean` of `TauCetiRoadmap/AdicSpacesPartIV/Suggested.lean` exits 0, with 43 `sorry` warnings only. All 12 library checks elaborate; the deprecated alias produces the separate warning in N01. Finite-type, separatedness and Noetherian hypotheses are present in the elaborated library signatures.
- Automatic checks: the worker's targeted build and supplier-gap check pass. Independently rerun dependency and section checks pass, with the exact outputs below; the only reported scanner failure is the four library names set aside below.
- Record: deleting precisely the 88 added lines reproduces the merge-base README line for line; no old item, heading, tag or Lean declaration changes. §F1.19 follows §F1.18 before Examples. No existing fingerprint changes; `metadata.toml` retains `core = true`; no file changes outside the five authorised roadmap folders.
- Seeded sample: all 15 named targets are unchanged and do not depend on §F1.19; they were not re-reviewed. The actual §F1.5 prerequisites of the addition were read, including their complete-DVR and finite-type hypotheses.
- Headline/signature scope: the existing étale comparison, perfectoid–smooth product, coefficient sheaf/Kiehl results and dagger cohomology headlines are unchanged. No Lean declaration is added or affected, so there is no changed declaration for a one-tactic padding probe. §F1.19's general `W` construction exceeds the finite-type carrier in the pin; it is specified in the README, as are the adjacent later F1 sections.
- Filed text: none found.

```text
depcheck: 170 roadmaps, 1174 edges, 0 problem(s)
sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)
```

Downstream use: AbelianDualityAndLiftingPartII §1.1(a)(ii)–(iii), three clauses: functoriality and bijectivity for weakly complete inputs → §F1.19(a)'s unique extension; completion when `C=A` → its definition, with `s={1}`; prime-parameter Noetherianity, weak completeness and finite-type stability → §F1.19(b). The consumer states the extension to other natural-number parameters separately.

Downstream use: CrystalsAndSyntomicWindows §1.2 at #9840, two clauses: finite projective algebras remain weakly complete → §F1.19(a)'s integral clause plus the consumer's separation argument; regularity after weak completion → §F1.19(a). CrystalsAndSyntomicWindowsPartIII §3.3(c) and its supplier entry at #9802 use §F1.19(b)–(c) with prime `p`, a Noetherian base, regular `p` and the stated freeness hypothesis on the reduction.

Overlap check: read AdicSpacesPartII (main and #2772, #4629, #6810, #9165), AdicEtaleGeometry (main and #2772, #8113), ClassicalAdicEtaleCohomology and AdicSpacesPartIII on main. None owns relative weak completion. Their shared ambient geometry remains respectively morphisms/analytic comparisons, sites, étale cohomology, and formal/coherent geometry. Object searches across the open roadmaps, main, packages and pinned libraries identify finite-type weak completion with AdicSpacesPartIV §F1.5/Tau Ceti, the general relative construction with this §F1.19, and test-ring applications with AbelianDualityAndLiftingPartII and the CrystalsAndSyntomicWindows roadmaps. The competing addition in #9802 is C01; #6810 does not add this object. No cited id is dropped by the listed open revisions.

Source independence: changed passages only; seven passages compared with two sources: vdP §2 and pinned Tau Ceti weak-completion definitions, theorem statements and docstrings. No copied expression or reused table found. The addition has zero external source locators, so there is no largest source share in the changed text. Arrangement comparison is inapplicable: no layer is added, removed or reordered. The comparisons covered the definitions, finite-type identification, quotient/uniqueness clauses, units, Noetherianity, faithful flatness and quotient closure.

Research link: The README places Layer F1 in dagger geometry and overconvergent de Rham cohomology. Van der Put (1986), §§1–2, connects its weakly complete algebras to Monsky–Washnitzer cohomology and Frobenius formulas for zeta functions. The added relative construction supplies the lifting and test-ring consumers named above.

Scope: mainstream mathematics — §F1.19 extends §F1.5's Monsky–Washnitzer weak completion (van der Put, Mém. Soc. Math. France 23 (1986), venue read on Numdam) to subrings, its clauses derived in its route. The headline sources are unchanged: Grosse-Klönne, J. reine angew. Math. 519 (2000), verified on arXiv. A maintainer ruled the pull request in scope.

## Not verifiable

- MW68 §§1–2: the legal-source service's arXiv lookup returned HTTP 429; no text was obtained. Only the optional identification question above remains open, not any proof route of §F1.19.

Automatic checks set aside as false positives: the check requiring this roadmap's backticked declarations in `Suggested.lean` flags `TauCeti.Dagger.weakCompletion.algHom_ext`, `.algebraMap_mem_jacobson`, `.faithfullyFlat_piAdicCompletion` and `.isUnit_one_sub_algebraMap_mul`. These are pinned Tau Ceti declarations, opened and successfully elaborated, not proposed declarations of this roadmap.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
