# Review of SelmerIwasawaCohomologyPartII (pull request #4856 at cb1d41f)

**Verdict:** accepted

**Summary.** An incremental re-review of 12 changed lines since `dcd4f41`. Accepted with no finding. Both small corrections of the previous review are repaired: the description now names this roadmap's change of supplier, and the contract places the definite/indefinite switch at ltxzz Definitions 4.4.1 and 5.2.6. The rest of the change comes from `main`, merged into the branch: gap hecke-finite-support is now a citation of IntegralHeckeAndGaloisDeterminants §3b.3, which was read and does state what §7.2 uses. One format note on untouched text stands, not blocking; nothing is left for a human to decide.

## N01 — Untouched text: 170 locators across the README (92 lines) cite lines of a text extraction that a reader does not have

Examples are "ltxzz line 6617" in §7.2 and "ltxzz line 196" in Scope and ownership. A reader holding the arXiv or published version cannot resolve them. Most stand beside a theorem, definition, condition or page number, so dropping the line numbers loses nothing. For a separate pull request.

## Previous findings

The previous review had no finding (R-numbered); its small corrections and format note are accounted for here.

- C01 (previous) — repaired: the description has the bullet "In SelmerIwasawaCohomologyPartII, gap hermitian-local-global, declared on AdelicAlgebraicGroups, becomes a citation of HermitianFormsAndLattices §§3.1–3.2 and 3.4 … AdelicAlgebraicGroups is no longer a supplier of that roadmap."
- C02 (previous) — repaired: the contract now reads "used in ltxzz Definitions 4.4.1 and 5.2.6 (with Definition 3.2.1 for the two kinds of standard space)"; both places invoke the Hasse principle (ltxzz lines 2014 and 2735, pp. 44 and 58).
- N01 (previous) — not repaired: untouched text; kept as N01 with the count at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.2 auxiliary-place comparison through IntegralHeckeAndGaloisDeterminants §3b.3 (changed) | H=T_O^(Σ⁺min), M=⊕ᵢMⁱ, φ=φΠ₁,O; W = places outside A∪Σ⁺p | §3b.3 needs V₀⊆W; A=Σ⁺min: W omits only Σ⁺p, chosen off V₀; p₂ edge: omits Σ⁺p₁∪Σ⁺p₂, both off V₀ | supplied at p, p₁, p₂ | none |
| "one finite set … valid at every exponent" | §3b.3: V₀ depends on α, φ, not on I | I=0 and I=λᵃOλ share V₀; J_{I,W}M=J_I M for all a≥1 | holds | none |
| Negative control (Check of §7.2) | T=Oλ[U], M=Oλ², U=diag(0,1), φ(U)=0, W=∅ | J M=Oλe₂, M/JM≅Oλ (rank 1); J_W=0, M/J_W M=Oλ² (rank 2) | not an isomorphism; V₀={U} needed | none |
| §3b.3 route, degenerate inputs | M=0; V finite; A=Oλ ramified | M=0: both quotients 0; V finite: V₀=V; no unramifiedness used (only noetherian A, finite M, finite B) | covers ramified Oλ as the contract says | none |
| Contract: PI6 over T_O^(Σ⁺I) on Oλ[Sh°_nα] | p₂ edge: Σ⁺I=Σ⁺min∪Σ⁺p₁, module depends on p₁ | V₀(PI6) is a function of p₁, V₀(PI8) of Sh₁ only; choosing p₂ after p₁ makes both avoidable | order of choice consistent | none |
| Locators PI6, PI8, PII8 "pp. 121, 136 and 141" | ltxzz lines 5880, 6617, 6856 | page markers 121, 136, 141; each is the stated quotient-map condition | correct | none |
| Contract locator "Definitions 4.4.1 and 5.2.6" (changed) | ltxzz lines 2014, 2735 | Hasse principle invoked after each definition, pp. 44 and 58 | correct | none |
| Layer 7 Dependencies and §7.2 *Needs:* | occurrences of hecke-finite-support at head | 0; §3b.3 named in both lines and in the contract | consistent | none |
| Gap declarations | "must provide" contracts at head; board plan | 17 and 17, same slugs | consistent | none |

The rows for untouched statements stand as in the previous review, of `dcd4f41`.

- Source locators read against the text: 5 (ltxzz conditions PI6, PI8, PII8; the passages after Definitions 4.4.1 and 5.2.6).
- Library declarations opened: none; the changed text names none and `Suggested.lean` declares none.
- Cross-roadmap citations resolved: IntegralHeckeAndGaloisDeterminants §3b.3 (the file at this head is identical to `main`'s; its consumer table names §7.2 of this roadmap); HermitianFormsAndLattices §§3.1–3.2, 3.4 as in the previous review.
- Dependency check output: `depcheck: 34 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. IntegralHeckeAndGaloisDeterminants is on `main` and earlier in the merge order.
- Record: against `main` the folder differs by 14 lines, all the hermitian citation; the 8 layers are present with their titles; the §7.2 and §3b.3 text is `main`'s own.
- Automatic checks: all pass on the worker's run; a rerun lists only the pull request's own other roadmap folders as changes outside this folder. No file outside those folders differs from `main`.
- Elaboration of `Suggested.lean`: exit 0, no output; the file is unchanged since `dcd4f41` and declares nothing, so the `#check` comparison and the one-tactic probe have no subject.
- Pull request text: the title and description were read against this head; the bullet on this roadmap matches the folder's change against `main`; nothing contradicted.

Overlap check: read IgusaVarietiesAndTorsionConcentrationPartII, PELModuliPartII, PotentialAutomorphyInfrastructurePartII (the third list is empty); the one object the change touches, finite support of Hecke congruence quotients, is owned by IntegralHeckeAndGaloisDeterminants §3b.3 and cited here; nothing else shared.

Source independence: changed passages only; 3 passages (§7.2 paragraph, the §3b.3 contract, the hermitian contract) compared with 2 texts (ltxzz at PI6, PI8, PII8 and Definitions 4.4.1, 5.2.6; IntegralHeckeAndGaloisDeterminants §3b.3), none shared beyond the formulas; largest share ltxzz; no layer added, removed or reordered, so contents not compared.

Research link: Layers 5–8 state the two explicit reciprocity laws and the rank-zero and rank-one theorems of Liu–Tian–Xiao–Zhang–Zhu (arXiv 2019, published 2022) toward the Beilinson–Bloch–Kato conjecture for Rankin–Selberg motives; the changed citation supplies Landherr's theorem behind their uniformization data. Rests on the README's references and ltxzz as read.

## Not verifiable

- Whether the 17 gaps still declared will be met is a contract on the suppliers, not certified here.
- The numbering of ltxzz Definitions 4.4.1 and 5.2.6 and the pages of PI6, PI8, PII8 in the published version were not compared; the arXiv text was read.

## Source issues

- none

## For the human reviewers

- none
