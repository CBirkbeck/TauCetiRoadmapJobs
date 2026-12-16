# Review of PadicLocalLanglandsForGL2QpPartII (pull request #4856 at 1b22acf)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 78 lines changed since `bdfdddf`, which replace the three inherited supplier gaps by statements of this roadmap and name the Tau Ceti declarations that realise §§1.3, 1.4, 4.3 and 6.3. One finding: the new §3.4 asks for three global forms with pairwise distinct period lines but gives neither a route nor a source, and the sections it cites produce one form, so §3.3(iii) and §7.3 rest on an unsupported statement. §4.15 and the use of §1.7 are sound, and the pull request's description agrees with this head for this folder. Two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — §3.4 states the existence of three forms with pairwise distinct period lines with no route and no source; what it cites gives one form

An implementer reaching §3.4 (line 472) has nothing to work from, and §3.3(iii), §7.3 and the headline "by the identification compatible with the Hyodo–Kato structure" depend on it: without a third line the matrix A of §3.3(iii) is only diagonal (the roadmap's own Check: A = diag(1, 2) fixes Le₁ and Le₂ and sends L(e₁+e₂) to L(e₁+2e₂)).

The section says "Prove that, after a finite extension of L, there are weight-two forms f₁, f₂, f₃ …" and then cites, in its *Needs:* line, §3.1, CompletedCohomologyAndLocalGlobalCompatibility §6.4 and GL2AutomorphicRepresentationsAndTransfer R16.1.8 and R17.3. §6.4 of that roadmap (unchanged by this pull request) constructs one form f with `π(f)_p ≅ π ⊗ (η_ur∘det)`, from one CM form with a prescribed Serre weight; R16.1.8 removes the twist and R17.3 transfers it. That is one line. DLB17 Remarque 11.13 obtains a second by varying the residual representation (DLB17 line 2774) and stops there, and §3.4 itself says that this "is not shown to give three". The Check of §3.3 explains why it cannot in general: only finitely many residual representations exist. So no cited section, no source and no argument in the text yields f₂ and f₃ with lines different from each other and from that of f₁; on `main` this was a contract asked of another roadmap, and it is now a theorem of this one with nothing under it.

The smallest change is a route for §3.4 with its inputs in the *Needs:* line. One that would do it, offered and not checked in detail: if the forms of type M at all auxiliary Taylor–Wiles levels had lines in a finite set, the framed potentially semistable deformation ring of that type would act on every patching stage through the quotient cut out by finitely many points of ℙ(M_dR), hence so on the patched module, which is supported on a whole component of dimension one more; so infinitely many lines occur. That route needs the patching construction for B̄ with a fixed type and the Taylor–Wiles hypothesis on r̄ (to be checked at p = 2 and 3, where irreducibility on G_ℚ_p does not give it), each as a named supplier section. If no route is available at every prime, §§3.3(iii) and 7.3 would instead carry the existence of three such forms as a stated hypothesis, with §3.4 proving it in the range where a route exists.

## C01 — Step three of the route of §4.15 uses that every Banach space over the discretely valued L is isomorphic to some c₀(I), which no cited section states

The *Needs:* line of §4.15 (line 759) cites PadicHodgeTheory §§0.1 and 4.4 and LocallyAnalyticDistributions §§0.0 and 0.2. Those give the Sen module, Tate's traces, the completed tensor product and the Fréchet open mapping theorem; none states the orthonormalisability of a Banach space over a discretely valued field (LocallyAnalyticDistributions §4.1 treats orthonormalisable modules as a hypothesis, not as a theorem about every Banach space). The fact is standard and true, so the statement of §4.15 is not affected. Say "proved here", as the route does for the Mittag-Leffler step, or cite it with a locator (it is in Schneider's *Nonarchimedean Functional Analysis*, §10; I did not open the text).

## C02 — Untouched text: README, throughout: source locators given as line numbers of a text extraction

Carried. The change drops five of them (in §3.3 and in E9 and E10); 242 of the form "line N" or "lines N–M" remain, for example "CDN20, Proposition 2.4, lines 844–853" in §4.5, in a paragraph this change rewrites. Where a numbered statement stands beside the line number the line number can be dropped. For a separate pull request.

## N01 — In the *Needs:* line of §3.3 (line 470) and the Dependencies of Layer 3 (line 484), R16.2.16 is still a second entry for GL2AutomorphicRepresentationsAndTransfer

Carried. "GL2AutomorphicRepresentationsAndTransfer R16.1.8, R16.2.10, R16.2.16 and R17.3" would list the supplier once.

## N02 — Two ids this pull request adds to suppliers are added by other open pull requests too

AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 and SmoothRepresentationsOfLocalGroups §SR.5.4 (and three ids of IgusaVarietiesAndTorsionConcentrationPartII): the second to merge renumbers its addition and its citations. This roadmap cites none of them.

## Previous findings

- The previous report had no finding (no R-numbered remark).
- Its C01 (Tau Ceti contract out of date) — repaired: §§1.3, 1.4, 4.3 and 6.3 carry *In Tau Ceti:* lines; the contract and the docstring say "has the Robba ring … but no (φ,Γ)-modules over it". All 30 names exist at the pin.
- Its C02 (description's count of Lean files) — repaired: the description says "51 README files and twelve Lean files"; the comparison with `main` lists 51 and 12.
- Its C03 (line-number locators) — not repaired: 242 remain; C02 above.
- Its C04 (three declared supplier gaps) — repaired, with a new problem: no `gap:` token or "must provide" contract remains; §1.7 and §4.15 carry their proofs, §3.4 does not (R01).
- Its N01 — not repaired; N01 above. Its N02 — stands; N02 above.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| §3.4 three forms | count the forms its cited sections give | 3 forms, pairwise distinct lines | CompletedCohomologyAndLocalGlobalCompatibility §6.4: 1 form; DLB17 line 2774: a 2nd; none gives a 3rd. A = diag(1,2): fixes Le₁, Le₂, moves L(e₁+e₂) | unsupported: R01 |
| §4.15 tensor comparison | V = L trivial with F = L and F = c₀(ℕ); V^∨ = L(1); V = 0; F = 0 | H¹(X)⊗F ≅ H¹(X⊗̂F) | H¹(G,C) = ℚ_p·log χ, dim 1: gives F on both sides (c₀(ℕ,W), W a line); H¹(G,C(1)) = 0: 0 = 0; V = 0 or F = 0: 0 = 0 | holds |
| §4.15 route, steps 2 and 4 | finite-codimension image; dense transitions | closed image, bounded section; lim¹ = 0 | H⁰ finite-dimensional so complemented, X/H⁰ → B¹ a Banach isomorphism; Milnor sequence: lim¹ of H⁰⊗F_n is 0, lim of W⊗F_n is W⊗F | holds |
| §§3.1, 3.3: vanishing of ∩(u⁺)^j on (Π^an/π)′_b from §1.7 | closed u⁺-stable subspace; v with (u(pⁿ)−1)²v = 0; trianguline V | 0 for non-trianguline V | intersection in a subspace lies in that of (Π^an)′_b = 0; u(pⁿx)v = v + x(u(pⁿ)−1)v so (u⁺)²v = 0; φ(t) = pt puts t in ∩φⁿ(R) | holds; no use of t-divisibility |
| §6.3 *In Tau Ceti:* line | A a field; ℤ; ℤ_p; ℤ localised away from {2,3} | field, or PID with infinitely many maximal ideals | pinned hypothesis `Ring.jacobson A = ⊥`: 0, 0, (p) ≠ 0, (6) ≠ 0 | same class |
| §1.3 *In Tau Ceti:* line | trivial representation, p ≠ 0 in L | not of infinite slope | S_n = pⁿ, (pⁿ)^k v = 0 only for v = 0; `infiniteSlope_trivial` has the hypothesis (p : L) ≠ 0 | agrees |

The rows of the previous review for untouched statements stand as in the previous review, of `bdfdddf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 | CompletedCohomologyAndLocalGlobalCompatibility §6.4 | yes, on `main` (unchanged here) | one form, up to an unramified twist; not three | R01 |
| §3.4 | GL2AutomorphicRepresentationsAndTransfer R16.1.8 | yes | yes: finite-order Hecke characters with prescribed local components | removes the twist |
| §3.4 | GL2AutomorphicRepresentationsAndTransfer R17.3 | yes (Layer R17.3) | yes: global Jacquet–Langlands | |
| §4.15 | PadicHodgeTheory §0.1 | yes | yes: normalised traces, Tate–Sen cohomology, H¹(G_K,C) = K·log χ | |
| §4.15, §4.5 | PadicHodgeTheory §4.4 | yes | yes: Sen module of any finite-dimensional semilinear C-representation | |
| §4.15, §4.5 | LocallyAnalyticDistributions §§0.0 and 0.2 | yes, on `main` | completed tensors, Fréchet open mapping: yes; c₀(I) form of a Banach space: no | C01 |

- Change since `bdfdddf` read in full: README 63 lines, `Suggested.lean` docstring 15 lines; two headings added (§§3.4, 4.15), none removed or retitled; no layer added, removed or reordered.
- Library declarations opened at the pin `f98bd9c`: the 30 names of the four *In Tau Ceti:* lines (files `RepresentationTheory/Mirabolic/FiniteVectors.lean`, `RepresentationTheory/Mirabolic/KirillovFunctions.lean`, `LinearAlgebra/LinearPMap/ExtendEigenbasis.lean`, `RepresentationTheory/Irreducible/Absolute/Rigidity.lean`), `TauCeti.RobbaRing`, `TauCeti.BanachRep`; no file mentions (φ,Γ)-modules, locally analytic representations, Iwasawa cohomology or the Drinfeld half-plane.
- Source locators checked against the cached texts: 3 (DLB17 Remarque 11.13, DLB17 lines 2731–2781; DLB17 line 2774 for the second form; CDN20 Proposition 2.4, CDN20 lines 844–853).
- Cross-roadmap citations resolved: 6 (table above), at this head and on `main`.
- Dependency check: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. §3.3 needs §3.4 and §4.5 needs §4.15, both forward inside a layer, neither a cycle (§3.4 needs §3.1 only; §4.15 needs suppliers only).
- Automatic checks: all passed in the worker's run. Elaboration of `TauCetiRoadmap/PadicLocalLanglandsForGL2QpPartII/Suggested.lean` exits 0 with no message; the file declares nothing, so the `#check` comparison and the one-tactic probe are empty.
- Pull request's text: title and live description read against this head; the paragraph on this folder (§1.7, §§3.4 and 4.15, R16.2.16, the *In Tau Ceti:* lines) and the file counts (51 and 12) agree with it.
- Overlaps: one other open pull request changes this roadmap (the marking of core roadmaps) and merges cleanly; no cited id is dropped or defined only by an open revision.

Overlap check: read PadicLocalLanglandsForGL2Qp, ProetaleCohomologyOfPAdicCurvesAndTowers, LocallyAnalyticRepresentationsOfLocalGroups, CompletedCohomologyAndLocalGlobalCompatibility; the two statements now stated here (§§3.4, 4.15) are stated in no roadmap on `main` or open (searched by object), and the README names PadicHodgeTheory Layer 4 and CompletedCohomologyAndLocalGlobalCompatibility Layer 6 as their place; nothing shared.

Source independence: changed passages only; 3 passages compared with 2 sources (§4.15 and §4.5 against CDN20 Proposition 2.4; §§3.3–3.4 and E10 against DLB17 Remarque 11.13), none shared (the four-step route of §4.15 is not in the source); largest share DLB17, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: §3.3 is the comparison of Dospinescu–Le Bras (2017, Théorème 1.2) freed from trivial central character, which Colmez–Dospinescu–Nizioł (2023, Proposition 5.7) use in general; the headline theorems are main results of Colmez–Dospinescu–Nizioł (2020, 2023). Rests on the README's References and the cached texts DLB17 and CDN23.

## Not verifiable

- The locator for the c₀(I) form of a Banach space over a discretely valued field (C01): no legal copy of Schneider's book was opened, so the remark asks for a locator and names none.

## Source issues

- none

## For the human reviewers

- none
