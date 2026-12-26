# Review of DefectOfValuedFields (pull request #9181 at dbf164f)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 106 changed lines since `2f47a83`. The added statements, routes, Checks, list entries, supplier citations and unchanged Lean interfaces were checked; the mathematics tested consistently, but §8.5 requests a result already stated by its supplier. One ownership finding requires changes; one small correction concerns stale fingerprint entries, and two format notes concern untouched text. The two deferred issues remain on record; no additional question needs a human decision.

## R01 (P2) — §8.5 asks for a comparison already stated by its cited supplier

The new target gives the same comparison two owners. In `TauCetiRoadmap/DefectOfValuedFields/README.md`, §8.5, lines 1621–1628, the requested equivalence is between absence of transcendence defect and `trdeg_k gr_v F = trdeg_k F`. In #9170, `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, §5.7(c), lines 1401–1404, already identifies equality in the graded transcendence-degree inequality with “the equality case of the Abhyankar inequality” for fields of finite transcendence degree over a trivially valued field. Its hypotheses cover exactly those here, in every characteristic; §8.1 defines absence of transcendence defect as that equality.

Keep the comparison and its Checks, but attribute the result to clause (c) of *The graded ring of a valuation and Gauss valuations*, interpreted using §8.1, instead of scheduling it again with “Prove”. This repair changes only this folder's ownership of the result.

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — The five Layer 8 fingerprint entries classify an earlier version of the Dependencies paragraph

The completion transitions for Layer 8 and §§8.1–8.4 are left unclassified. In `goals/fingerprint-changes/DefectOfValuedFields-bc7bad19.toml`, the Layer 8 destination is `e11d88c64c96`, whereas the paragraph at `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1647–1651, produces `29e28da76b7d`; the four section entries likewise have stale destinations. Their notes still name DerivedDeRhamCohomology §0.27, which this paragraph no longer adds. Refresh these five entries with `tauceti-roadmap fingerprints --pr 9181 --kinds FILE`. Editorial remains appropriate: the added sentence is explicitly scoped to the new §8.5 and changes none of the old sections' statements or inputs.

## N01 — Untouched text: the cross-references in §5.6's Checks still point at their old place

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1125–1128, “the second assertion of the second bullet” means §3.3's second bullet, and “§5.6, Checks” means a later Check of the present section. Those descriptions would be clearer in a separate pull request; this change does not affect them.

## N02 — Untouched text: §1.5's Checks do not distinguish multiplication by the residual defect from omitting it

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 384–386, both residual defects are `1`. A separate pull request could add a composite valuation on `k₀((π))` with a degree-`p` immediate defect extension of henselian `k₀`: then `d′ = 1`, `d̄ = p`, and `d = p`.

## Previous findings

- C01 — repaired. Layer 2 now says “§2.7 also uses LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.23 and Tau Ceti”; Layer 8 says “§8.5 also uses LocalFieldsRamificationPartII Layer 5”, followed by the section's title (lines 671–672 and 1650–1651). These match the revised sections.
- C02 — repaired as a coordination note. The description explicitly says “every pull request but the first to merge renumbers its addition and its citations” and names the colliding supplier ids. This folder no longer cites DerivedDeRhamCohomology §0.27. The eventual renumbering is not claimed to have occurred.
- C03 — repaired. §2.7(d), lines 619–620, now requires the values to be “linearly independent over 𝔽_p in Γ_W/pΓ_W”. The non-free case `Γ_W = ℤ[1/ℓ]`, `ℓ ≠ p`, is included.
- N01, N02 — not repaired, in untouched, unaffected text: retained as N01 and N02 above.
- The earlier R01 repair remains: route (b), lines 633–634, divides “by one of them and by suitable p-th powers” before taking residues. For `(t,y)` in `𝔽_p(y,t)`, the normalized monomials are `yʲ`, not `t·yʲ`.
- Earlier deferred C01 — not repaired: deferred (D01).
- Earlier deferred C02 — not repaired: deferred (D02).

## Verified sound

| Statement | Instances tried | Claimed side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §2.7 valuation-monomial formula | `𝔽_p(t)`, `t`-adic, `p=2,3`; family `(t)` | Minimum attained without cancellation | Term values `p·v(c_e)+e` occupy distinct classes modulo `p`; minimum is the sum's value | agrees | none |
| §2.7 formula, negative control | Same field, family `(1+t)` | Valuation p-basis fails | Coefficients `−1,1` give `t`; `v(t)=1`, minimum `0` | agrees | none |
| §2.7 empty family and nonzero restriction | Perfect `K`; family `(0)` separately | Empty basis allowed; (a) requires nonzero entries | Empty monomial is `1`, degree `1`; `(0)` satisfies the min formula but has zero symbol, excluded from (a) | restriction matters | none |
| §2.7 cited existence criterion | `𝔽_p(t)`; transcendental-series `𝔽_p(t,s)` | Basis exists iff `[K:Kᵖ]=ef` | `p=p·1`; respectively `p²>p·1`, so no basis in the second field | agrees | D02 retained |
| §2.7 height-one comparison | `𝔽₂(t)`, `t`-adic | Finite-set definition of §RD.0.48 | `1,t` form a basis over `𝔽₂(t²)`; valuations of its terms have opposite parity | agrees | none |
| §2.7 p-independent symbols | `gr=𝔽_p[τ,τ⁻¹]`; symbols `τ`, `1` | First independent; second dependent | Exponents `0,…,p−1` distinct modulo `p`; for `1`, coefficients `−1,1` give `0` | agrees | none |
| §2.7(a), both directions and field independence | `(t)` and `(tᵖ)` in `𝔽_p(t)` | Valuation independence iff symbol p-independence | `(t)` has `p` independent monomials; for `(tᵖ)`, `−tᵖ+tᵖ=0` and `−τᵖ+τᵖ=0` | agrees | none |
| §2.7(a), units | `𝔽_p(y,t)`, `t`-adic; `(y)` and `(1+t)` | Residues detect independence | Residues `y` and `1`; degrees over residue p-th powers are `p` and `1` | agrees | none |
| §2.7(a) homogeneous reduction | Relation in degree `δ` | Symbol cancellation increases valuation | Lifts give initial form `0`, hence value `>δ`; for `(1+t)−1`, `δ=0`, value `1` | agrees | none |
| §2.7(b), standard family | `𝔽_p(y,t)`; lexicographic `𝔽_p(s,t)` | `p^(ρ+τ)` independent monomials | `(ρ,τ)=(1,1)` and `(2,0)` both give `p²`; value classes separate the first indices | agrees | none |
| §2.7(b), maximal size | Transcendental-series example; perfect field | `m=log_p(ef)≤n` | `ef=p`, `n=2`, maximum `m=1`; perfect case `ef=1`, `m=n=0` | agrees | none |
| §2.7(b), converse normalization | `(t,y)` in `𝔽_p(y,t)` | At most `[κ:κᵖ]` per value coset | `t·yʲ/t=yʲ`; residues independent over `𝔽_p(yᵖ)`; each coset contains `p` monomials | agrees | none |
| §2.7(c), scaling and denominators | `K=𝔽_p(t)`, `A=𝔽_p[1/t]`, `p=2,3` | A basis can be moved into `A` | `t·(1/t)ᵖ=t^(1−p)`; values `−1,−2`, each nonzero modulo its `p`; `a/b·bᵖ=a·b^(p−1)` | agrees | none |
| §2.7(d), composite | Lexicographic `𝔽_p(s,t)`; coarse `s`-adic valuation | `(s,t)` has independent p-monomials | Values `(a,b)` for `0≤a,b<p` give `p²` distinct classes modulo `pℤ²` | agrees | none |
| §2.7(d), non-free value group | `p=2`, union `𝔽₂(t^(1/3ⁿ))`, `W=V`, residual trivial | Freeness unnecessary | `Γ=ℤ[1/3]`, `Γ/2Γ=𝔽₂`; values `2γ` and `2γ′+1` cannot coincide | agrees | previous C03 repaired |
| §2.7 Checks 1–3 | `p=2,3`, rational, series-induced and lexicographic cases | Basis; no basis; basis | p-degrees `p,p²,p²`; visible products `p,p,p²`; maximum family sizes `1,1,2` | agree | none |
| §8.5 and its supplier (c) | `F=k`; `k(t)`, `t`-adic; trivial valuation | Both identify the same equality | `0=0+0`; `1=1+0`; `1=0+1`; graded transcendence degrees `0,1,1` | true, duplicate | R01 |
| §8.5, strict case and Check 1 | Series-induced `𝔽_p(t,s)/𝔽_p` | Transcendence defect detected | `rr=1`, residue transcendence degree `0`; graded degree `1<2`, defect `1` | agrees | none |
| §8.5, finite transcendence degree without finite generation | Perfect hull of `𝔽_p(t)`, extended `t`-adic valuation | Same criterion applies | `Γ=ℤ[1/p]`, `rr=1`, residue `𝔽_p`; graded fraction field and field both have transcendence degree `1` | agrees | R01 still applies |
| §8.5 Check 2, both valuations | `𝔽_p(t)` | Both have no transcendence defect | `gr=𝔽_p[τ,τ⁻¹]` or `𝔽_p(t)` in degree `0`; both have transcendence degree `1` | agrees | none |
| N02, proposed separating Check | Residual immediate degree-`p` extension of `k₀((π))` | `d=d′d̄` | Coarse `e′=1,f′=p,d′=1`; residual `ē=f̄=1,d̄=p`; total `e=f=1,d=p` | separates formulas | separate PR |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | LocalFieldsRamificationPartII §5.1 | yes, main, line 1231 | yes: composites and convex kernel | applies to arbitrary height |
| 2.7 | LocalFieldsRamificationPartII §5.7 | yes, this head, line 1385 | yes: symbols and residue-field lines, clause (a) | underlying graded ring attributed to #9170's named section |
| 2.7 | DerivedDeRhamCohomology §0.23 | yes, main, line 296 | yes: p-monomial basis over p-th powers | agrees with `TauCeti.IsPBasis` |
| 2.7 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, main, line 1461 | yes: valuation p-basis | height-one comparison only |
| 8.5 | LocalFieldsRamificationPartII Layer 5, *The graded ring of a valuation and Gauss valuations* | yes, #9170 §5.7, line 1384 | yes: clause (c) includes the entire comparison | R01; revision explicitly named in description |

- Sources: 9 locators opened in 3 cached texts: BCK Definition 1.1, Lemmas 2.1, 2.2, 2.22, 2.23 and Proposition 3.1; K10a Theorem 3.5; K10b (1.2) and Corollary 2.6. No flagged unverified locator occurs in the additions; none of the 15 seeded targets has a changed or affected mathematical statement.
- Libraries: `TauCeti.IsPBasis` opened in `TauCeti/FieldTheory/Frobenius/PBasis.lean`, line 97; `pMonomial` in `TauCeti/FieldTheory/Frobenius/PIndependent.lean`, line 67; `Valuation.linearIndependent_of_map_smul_ne` in `TauCeti/RingTheory/Valuation/LinearIndependent.lean`, line 68. The last proves ordinary linear independence, not the new symbol comparison.
- Suppliers and lists: all 5 external Needs citations above and all 7 added list paragraphs and the new supplier heading read; ResolutionInPositiveCharacteristicPartII §§3.2–3.3 use the stated valuation-basis and symbol interfaces. The entries contain descriptions of supplied objects, not additional targets or instructions.
- Lean: unchanged file elaborated with 15 `sorry` warnings only; all 36 named declarations freshly checked with `#check @`; no binder changed or disappeared. Each of the 15 admitted theorems resisted `simp`, `rfl`, `infer_instance`, `assumption`, and `exact Iff.rfl` as single-tactic proofs.
- Checks: the automatic gate passed every check, including the targeted build and supplier-gap check; fresh dependency output: `depcheck: 154 roadmaps, 801 edges, 0 problem(s)`; fresh section output: `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`.
- Preservation and fingerprints: all old README lines remain in order; 11 layer ids retain their subjects; no old declaration removed; no unnamed outside file changed; `core = true` remains. Seven readable editorial classifications are correct; five stale Layer 8 destinations require C01.
- Pull-request prose: it correctly identifies the supplier additions, unchanged DefectOfValuedFields Lean file, added lists, #9170's ownership and shared-folder order; no contradictory description of this folder remains.
- Filed text: none found.

Headline coverage: the existing README's Ostrowski formula, henselization criterion, algebraic maximality, Kuhlmann characterization, independent-defect criterion, tameness, deep ramification, stability and inertial generation, henselian rationality, and integral-closure finiteness criteria remain represented by the same 15 Lean theorems. No new Lean declaration is added; §8.5's graded-ring comparison uses the supplier's planned carrier. The former existence headline is attributed to the section supplied by #9170, rather than replaced by a Lean stand-in.

Downstream use: ResolutionInPositiveCharacteristicPartII §3.3, 4 clauses: a nonzero orthogonal tuple → §2.7's formula, with additive valuation `v=−m`; p-independent symbols → §2.7(a); graded domain and embedded `k` → LocalFieldsRamificationPartII's named graded-ring section (a); algebraic independence over perfect `k` → DerivedDeRhamCohomology §0.27(a). For `p=2` and `(t)`, the symbol has degree `−1` in the consumer and `1` in this README, related by regrading; both have monomial basis `1,τ` over p-th powers.

Downstream use: the comparison of §8.5, 3 clauses: finite-transcendence-degree extension and absence of defect → §8.1; graded ring and its transcendence degree → LocalFieldsRamificationPartII's named section (a),(c); equivalence of equalities → that section's explicit conclusion (c). No consumer requires a second ownership of this comparison.

Overlap check: read LocalFieldsRamificationPartII (main, this head and #9170), LocalUniformization (main), GaloisCharacterizationOfPadicallyClosedFields (main), and PadicDifferentialEquationsAndRigidCohomology §RD.0.48 (main); valuation-ring graded rings and the comparison in R01 belong to LocalFieldsRamificationPartII; local uniformization belongs to LocalUniformization; height-one valuation p-bases belong to §RD.0.48; the general valuation p-basis criterion belongs to DefectOfValuedFields (#9170, D01/D02). The open-roadmap and package object searches found consumers of §2.7, not another owner of its symbol criterion.

Source independence: changed passages only; 6 passages compared with 3 sources (definition, cited existence criterion, standard-family construction, normalization route, scaling route, and transcendence-defect equality), with no reproduced prose beyond mathematical terminology and formulas; largest share K10a, 75 of 328 source-key mentions. No layer was added, removed or reordered, so arrangement comparison was not applicable.

Research link: the additions connect valuation independence (Blaszczok–Cubides Kovacsics–Kuhlmann, 2020) and Delon's inseparable-defect criterion (Kuhlmann, 2010, Theorem 3.5) to the Abhyankar equality used in local uniformization. This follows from the README's Summary, §§0.3, 2.5 and 8.1, and the opened sources BCK Proposition 3.1 and K10b §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §8.5(b)'s "only if" and count, carried by openai/math `OrthogonalPBasis.lean` (`OrthogonalPMonomials.isAbhyankar`, `IsAbhyankar.exists_orthogonal_pBasis`); §2.7(c) is K10a Theorem 3.5 (Illinois J. Math. 54, 2010) with BCK Proposition 3.1 (J. Algebra 555, 2020); field: mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- The prior Scope line is retained because the intervening changes remove targets or apply requested repairs without adding a source or an independent target. Its former §8.5(b) is now attributed to #9170's named section; the external formal development and venue metadata were not reopened.
- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 remain uncertified; no new locator into them was introduced.
- Named sections supplied by #9170 were read at that head; their presence after the shared-folder rebase is not tested here. D01 and D02 remain deferred, without a new finding about that rebase.

## Source issues

- none

## For the human reviewers

- none
