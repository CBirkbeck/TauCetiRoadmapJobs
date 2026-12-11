# Review of GSp4NonregularModularityLifting (pull request #4856 at 90c0e11)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `d2ef351`. I checked the new §2.9 (ordinary local–global compatibility at p) with its twist, route and three Checks against BCGP25 §1.8, its five supplier citations, the three list lines it grows, the earlier remarks, the elaboration and the dependency direction. No finding remains in this folder: the twist of §2.9 is now named and is the correct one (the sign BCGP25 prints is a misprint, which the README says and I recomputed), and the one earlier finding is deferred to AutomorphicGaloisRepresentationsPartII. There are four small corrections, three of them in untouched text, and no format note; none blocks. One question about BCGP25's publication status is left to the human reviewers.

## Deferred findings

- D01 — stands

## C01 — The route of §2.9 does not say which principal series πv is a constituent of, and the two natural readings give the wrong parameter

The route (line 419) says "By Frobenius reciprocity πv is a constituent of the principal series induced from χv". SmoothRepresentationsOfLocalGroups SR.2.2, which the *Needs:* line cites for this step, has a normalised pair (i_P, r_P) and an unnormalised one, so an implementer must choose, and the statement of §2.9 only fixes χv as "a character of its Jacquet module". The choice matters. Through the dual torus of BCGP25 §1.8.8 the Weil–Deligne parameter of the diagonal χ̃v is χv·|ρ_Gν^(−3/2)|, with valuations at p equal to (0,−1,−1,−2)+(0,1,2,3) = (0,0,1,1), as it must be for Frobenius values a, b, q_v/b, q_v/a. So recGT(πv|ν|^(−3/2))ss is the parameter of χv|ρ_G|·|ν|^(−3/2), which means that πv is a constituent of the normalised principal series i_B(χv|ρ_G|) (equivalently, χv lies in the unnormalised Jacquet module along the Borel opposite to B). Reading the sentence as i_B(χv) gives valuations (3/2,1/2,1/2,−1/2), and as the unnormalised induction from B, i_B(χv|ρ_G|⁻¹), gives (3,1,0,−2); neither is (0,0,1,1) up to the Weyl group.

Writing "of the normalised principal series i_B(χv|ρ_G|)" in that sentence would fix the convention; the valuations (0,0,1,1) could join the third Check.

## C02 — Untouched text: Exact supplier contracts, the 19 "What … must provide" paragraphs (lines 1514–1640)

These contracts are on `main`, and §2.9 uses one of them: its monodromy clause cites "SmoothRepresentationsOfLocalGroups SR.4.5 (the pure-monodromy uniqueness contract)" (line 1628), which SR.4.5 does not state at this head, so the N-bearing clause of §2.9 is as conditional as §2.6. In a separate change each contract would be stated in its supplier as a new section at the end of the layer whose subject it is, and cited; for the pure-monodromy uniqueness of BCGP25 Remark 1.8.20, the end of ArithmeticGaloisRepresentations Layer 2, whose §2.6 defines purity of Weil–Deligne representations, is a natural place.

## C03 — Untouched text: §2.5 relies on the same regular-weight input as the deferred finding (lines 341–355)

§2.5 retains "the four ordered ordinary characters" from the family over a totally real F⁺, and its *Needs:* line cites AutomorphicGaloisRepresentationsPartII AG2.P and AG2.5, whose GSp₄ construction is over ℚ. The unit that settles D01 would serve this route too.

## C04 — Untouched text: about ninety locators of the form "<source> line N" throughout the README

Examples are §2.4 ("M14 line 1677", line 324), §2.5 ("BCGP25 line 641", line 343) and §2.6 ("BCGP25 line 679", line 361). They point into a numbered extraction that a reader of the published or arXiv text does not hold; each already stands beside a theorem number and a printed page, so dropping them loses nothing. The new §2.9 has none.

## Verified sound

Earlier remarks, against this head:

- R01 — not repaired: deferred (D01)
- C01 (twist not named) — repaired: "its twist χ̃v=χv·λv·ρ_Gν^(−3/2)·|ρ_Gν^(−3/2)|, where λv=(1,1;2), ρ_G=(−1,−2;0)" (line 415), with the third Check (line 425) and the citation of Remark 1.8.15, p.13 (line 417). The sign of the absolute value differs from the one that review quoted from the source; the README's is the correct one (rows 1 and 2 below).
- C02 (first adjointness uncited) — repaired: "SmoothRepresentationsOfLocalGroups SR.2.2 (first adjointness)" in the *Needs:* line (line 427).
- C03, C04, C05 — untouched text, not repaired; carried as C02, C03, C04 above.
- N01 ("the attaching prime") — repaired: "also uses the ordinary local–global compatibility at p of §2.9" (line 1480).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.9 twist χ̃v is unit-valued | λ=(1,1;2), κ=ρ_Gν^(−3/2)=(−1,−2;−3), cocharacter μ, t=μ(p), \|p\|=p⁻¹ | v(χv(t))=−⟨λ,μ⟩; v(λ(t))=⟨λ,μ⟩; v(κ(t)\|κ(t)\|)=0; v(κ(t)\|κ(t)\|⁻¹)=2⟨κ,μ⟩ | README sign unit-valued; printed sign not | none |
| §2.9 twist against BCGP25 (1.8.14), weight (k,l;2) | ε∘Art(x)=x\|x\| (geometric); λ ↦ exponents ((2−k−l)/2,(k−l+2)/2,(l−k+2)/2,(k+l+2)/2); κ\|κ\| ↦ ε^(0,−1,−2,−3) | ε-powers 1−(k+l)/2, (k−l)/2, −1−(k−l)/2, (k+l)/2−2; at (1,1): 0,0,−1,−1 | equals (1.8.14) and (1.8.19) | none |
| §2.9 Check 3 | dual identification of §1.8.8 on (−1,−1;−2), (1,1;2), (−1,−2;−3) | (0,−1,−1,−2); (0,1,1,2); (0,−1,−2,−3); with \|·\|⁻¹ total (0,−2,−4,−6) | true | none |
| §2.9 semisimplified comparison at v\|p | unramified ordinary, weight two | WD(χ̃v)=χv\|κ\|: (0,−1,−1,−2)+(0,1,2,3)=(0,0,1,1) = valuations of a,b,q/b,q/a | agrees | none |
| §2.9 route, Frobenius reciprocity | i_B(χv); i_B(χv\|ρ_G\|⁻¹); i_B(χv\|ρ_G\|), each twisted by \|ν\|^(−3/2) | (3/2,1/2,1/2,−1/2); (3,1,0,−2); (0,0,1,1) | only the third matches | C01 |
| §2.9 Check 1 | q_v=5, a=2, b=3 | geometric 2, 3, 5/3, 5/2, products 5, 5; arithmetic 1/2, 1/3, 3/5, 2/5, products 1/5 | true | none |
| §2.9 Check 2 and monodromy clause | toric rank one: Frobenius 1, q, a, q/a | N≠0: weights 0 and 2 on gr₋₁, gr₁, pure of weight 1; N=0: weight 0 on gr₀, not pure; same semisimplification | purity fixes rank N=1 | none |
| §2.9 at p=2 | κ=(−1,−2;−3), parity −3≡−1−2 | integral character; \|ν\|^(−3/2) uses √2 fixed by ı | no break | none |
| §2.9 "§2.4 supplies only at spherical level" and sample §2.4 | M14 Theorem 4.14 (p.40), Proposition 4.16 (p.42) | 4.16: spherical at v\|p, distinct inverse roots of the geometric-Frobenius polynomial ⇒ crystalline | as §2.4 states; "only" accurate | none |
| List lines 435, 1544 | ModularityAndLanglandsExtensions §3.5 | each constituent of χ₁×χ₂⋊σ has rec_GT^ss=σ⊗(χ₁χ₂⊕χ₁⊕χ₂⊕1) | true, names only what §2.9 uses | none |
| List line 1480 | AbelianSurfacesModularity at this head | cites §2.9 (for instance its line 1052, "§2.6 at 2 and §2.9 at 3") | true | none |
| Deferred D01 | AutomorphicGaloisRepresentationsPartII on `main` and in this pull request | "Ordinary `GSp₄` triangular shape" unchanged; folder not changed here | stands | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.9 | §§2.5–2.6 (own) | yes | yes: the representation, its diagonal shape, the away-p upgrade | |
| §2.9 | PadicHodgeTheory §5.3 | yes, at this head | yes: Weil–Deligne parameter of D_pst with exactness; r_D on an arithmetic Frobenius lift, as Check 1 distinguishes | |
| §2.9 | ModularityAndLanglandsExtensions §3.5 | yes | yes: semisimplified parameters of principal-series constituents | normalised induction; see C01 |
| §2.9 (route) | ModularityAndLanglandsExtensions §3.5(vii) | yes | yes: a generic member exists iff L(s,adφ) is holomorphic at 1 | |
| §2.9 | SmoothRepresentationsOfLocalGroups SR.2.2 (first adjointness) | yes | yes: Hom_G(V, i_P σ) ≅ Hom_M(r_P V, σ), normalised and unnormalised | |
| §2.9 | SmoothRepresentationsOfLocalGroups SR.4.5 (pure-monodromy uniqueness contract) | section yes; the contract only in this README (line 1628) | no | contract inherited from `main`; C02 |
| §2.9 (route) | regular-weight ordinary diagonal over F⁺ | no provider | — | deferred, D01 |
| line 435 | ModularityAndLanglandsExtensions §3.5 | yes | yes | |
| line 1544 | ModularityAndLanglandsExtensions §3.5 | yes | yes | |
| line 1480 | AbelianSurfacesModularity (consumer) | yes | uses §2.9 | |

- Source locators checked against the text: BCGP25 §1.8.5 (p.9), §1.8.8 (p.10, lines 460–495), Definition 1.8.10 (p.11), §1.8.12 (p.12), Theorem 1.8.13 with (1.8.14) (pp.12–13), Remark 1.8.15 (p.13, lines 625–633), Theorem 1.8.17 (pp.13–14), Remark 1.8.20 (p.14); M14 Theorem 4.14 (p.40, line 1597) and Proposition 4.16 (p.42, line 1677). Pages are printed pages. The other targets of the seeded sample lie in text the change neither alters nor cites.
- Placement: §2.9 is the last unit of Layer 2, before its Examples and Dependencies, under the next free id; no tag, record line or gap wording in the added text; the three old list lines grow only at their ends; 12 layers at the merge base, 12 at the head, none retitled.
- Cross-roadmap citations resolved at this head: 8 (PadicHodgeTheory §5.3; ModularityAndLanglandsExtensions §3.5, §3.5(vii); SmoothRepresentationsOfLocalGroups SR.2.2, SR.4.5; AutomorphicGaloisRepresentationsPartII AG2.6 on `main`; AbelianSurfacesModularity; its use of §2.9).
- Automatic checks: all passed (19 supplier contracts inherited from `main`, noted once as C02). `lake env lean` on the unchanged `Suggested.lean`: no output, exit 0; it has no named declaration, §2.9 is not a headline, and no library declaration was needed. Dependency check: `depcheck: 28 roadmaps, 147 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Description: its table of new units lists "GSp4NonregularModularityLifting | §2.9" and its text names §2.9 as replacing AbelianSurfacesModularity's all-place surface comparison; both match the head, and the grown list lines fall under its sentence on entries added to suppliers' lists.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, PadicFamiliesPartII, AutomorphicBundlesPartII, GL2ModularityLiftingPartII, AlgebraicModularFormsAndSerreWeightsPartII; ordinary local–global compatibility at p for weight-two GSp₄ is owned by this roadmap (§2.9) alone; nothing shared. The other open pull request changing this folder merges cleanly with this one.
- Source independence: changed passages only; 7 passages (the statement of §2.9, its citation line, its route, three Checks, the three list sentences taken together) compared with 1 source (BCGP25 §1.8, lines 418–691), none shared beyond "an ordinary p-stabilization of πv", which the mathematics forces; largest share CG20, 109 of 255 source mentions; contents not compared again, since no layer is added, removed or reordered.
- Research link: §2.9 is the local–global compatibility at p for ordinary weight-two GSp₄ representations that Boxer–Calegari–Gee–Pilloni (2025, Theorem 1.8.17, Remarks 1.8.15 and 1.8.20) use for modularity of abelian surfaces; the headlines are those of Calegari–Geraghty (2020), Pilloni (2012) and BCGP (2025). Rests on the README Summary and BCGP25 §1.8.

## Not verifiable

- none

## Source issues

- **Misprint** in BCGP25 at Remark 1.8.15, p. 13: the source says the twisting character carries the inverse absolute value of ρν^(−3/2) and is unit-valued; it should carry the absolute value itself (|p| = p⁻¹), which alone is unit-valued and reproduces (1.8.14); affects nothing.

## For the human reviewers

- **Scope/licence.** The new §2.9 rests on BCGP25, as do the Layer 10–11 headlines; the README's References (line 1664) cite it as arXiv:2502.20645v1 with no journal reference, so whether it is refereed was not settled here.
