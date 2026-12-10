# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 0eb9d1b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 33 changed lines since `cc01c42`. The change is the supplier addition §7.10.3 (a rational point of a quasi-separated algebraic stack over a field lifts to a rational point of a smooth affine chart) with its three list lines; the statement, its route, both Checks, the Kisin–Zhou locator, the SchemeAndStackFoundations sections it cites and its use in ShimuraVarietiesPartII §6.3 were checked. The statement is true and stated for every field, not only for `F_q`, but the last step of its route, an étale neighbourhood of a point of a quasi-separated algebraic space with the same residue field, is stated by no cited section and by no roadmap on `main` (R01, P2), and the step producing a point over a separable extension cites nothing although SchemeAndStackFoundations §0.8 states it. Four small corrections (the *Needs:* line, a Check that tests nothing, an unused finiteness hypothesis, a description silent on this addition) and one format note on untouched text do not block; nothing is left for a human to decide.

## R01 (P2) — The route of §7.10.3 ends with a theorem on decent algebraic spaces that no cited section, no roadmap on `main` and neither pinned library states

The conclusion of §7.10.3 is a `k`-point on an affine smooth chart, and the route reaches it only through its last clause, "an affine étale neighbourhood of that point with the same residue field gives `Y` and `y`" (line 9469), applied to the twisted fibre power `W′`. This is the one place where the hypothesis that `𝒳` is quasi-separated is used, and it is not a formality: such neighbourhoods exist at every point of a decent algebraic space (Stacks, Decent Spaces, Lemma 11.4, tag 0BBP, p. 27; quasi-separated spaces are decent, Section 6, p. 13), while for a space that is not decent the Stacks Project notes, after Definition 11.5 (tag 0BGU), that there may be none. An implementer of §7.10.3 therefore has to prove the decent-space lemma first, and nothing in the plan owns it.

The *Needs:* line (lines 9473–9475) cites SchemeAndStackFoundations §§1.6–1.9 and 1.17–1.23. On `main`, §1.7 defines the space of points of an algebraic space (`points`, `opensEquiv`, `points_pullback`) and §1.9 quasi-separatedness. None of the cited sections defines decent spaces, residue fields of points of spaces or such neighbourhoods. On `main`, StackPointsAndResidualGerbes lists the same material as an open supplier gap (gap:decent-algebraic-spaces, README line 2129, asking SchemeAndStackFoundations §1.7 for decent spaces). Mathlib has no algebraic spaces, and Tau Ceti's `TauCeti/AlgebraicGeometry/AlgebraicSpace/` has no decent spaces or residue fields. The earlier step "so it has a point over a finite separable extension of `k`" (line 9463) also cites nothing. There, SchemeAndStackFoundations §0.8 `quasi_sections` (on `main`) gives what is needed: a smooth surjective morphism has a section after an étale surjective base change, applied to an étale chart of the fibre over `Spec k`.

The smallest repair is to state the neighbourhood lemma as a new unit at the end of SchemeAndStackFoundations Layer 1: a quasi-separated algebraic space is decent, and every point `x` of a decent space has an étale `(U, u) → (X, x)` with `U` affine, `u` the only point over `x` and `κ(x) ≅ κ(u)`. Then cite it, together with §0.8, in the *Needs:* line of §7.10.3 and in the sentence added to the Layer 7 Dependencies (line 9491).

## C01 — The *Needs:* line of §7.10.3 names §7.8, which neither the statement nor the route uses, and does not name the descent theorem the route does use

The chart `V → 𝒳` of the route is the smooth atlas that every algebraic stack has by definition (SchemeAndStackFoundations §1.19, `IsAlgebraicStack`). §7.8 constructs charts from Artin's axioms, and as written an implementer of §7.10.3 is listed as blocked behind §7.8 and, through it, §§2.3, 3.5, 6.1 and 7.1. Removing "§7.8 (Artin charts)" from line 9473 would fix this. The Galois twist of the fibre power is an effective descent of an algebraic space along the one-member covering `Spec k′ → Spec k`, which is SchemeAndStackFoundations §1.2 `spaceFppfDescent` (countable index set). Naming §1.2 would say this directly; at present it has to be derived from Artin's bootstrap in §1.17.

## C02 — The second Check of §7.10.3 holds for any statement, so it tests nothing

"For `𝒳=Spec k` the statement holds with `Y=Spec k`; for `𝒳` a smooth `k`-scheme with no `k`-point there is no `x`" (lines 9482–9483) is true of every candidate conclusion. A Check that the route's key step can fail would be this. In the first Check's example (`𝒳 = B(ℤ/2)` over `F_q`, `x` the torsor `P = Spec F_{q²}`), the fibre of the two-fold fibre power over `x` is `P × P`. Frobenius `φ` swaps the two points `u′, φu′` of `P`, so the untwisted action `(a, b) ↦ (φa, φb)` fixes no pair, and there is no `F_q`-point. The twisted action `(a, b) ↦ (φb, φa)` fixes `(u′, φu′)` and `(φu′, u′)`. So permuting the factors is what produces the rational point.

## C03 — The hypothesis that `𝒳` is locally of finite type over `k` is used nowhere

Neither the route nor the consumer needs it. The fibre `V ×_{𝒳,x} Spec k` is smooth, hence locally of finite presentation, over `k` whatever `𝒳` is; the separable point and the Galois twist use nothing more, and the neighbourhood step uses only quasi-separatedness. For example, with `𝒳 = Spec k[x₀, x₁, …]` and `x` the origin, the conclusion holds with `Y = 𝒳`. Would it be dropped from line 9460, or kept with a clause saying it is there for the consumer?

## C04 — The description does not say that this pull request adds §7.10.3 to this roadmap

The description counts "64 new units in 15 supplier roadmaps", and its table of new units has no row for AlgebraicModuliForArithmeticGeometry. At this head the folder gains §7.10.3, and ShimuraVarietiesPartII's contract gap:rational-stack-presentation is replaced by a citation of it. On `main` that contract asked this roadmap's Layer 4 for the statement over `F_q`. A row "AlgebraicModuliForArithmeticGeometry | §7.10.3" with the counts adjusted, and one sentence would be right: "In ShimuraVarietiesPartII, gap rational-stack-presentation, declared on AlgebraicModuliForArithmeticGeometry Layer 4, becomes a citation of that roadmap's new §7.10.3 at the end of Layer 7, stated for a quasi-separated algebraic stack locally of finite type over any field."

## N01 — Untouched text: README.md, §7.6a, line 9333: `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## Previous review

The previous review of this folder had no finding and no small correction; its one format note is accounted for here.

- N01 (`AlgebraicGeometry.Scheme.Pullback` in the *Needs:* line of §7.6a) — not repaired: line 9333 still reads "Mathlib `AlgebraicGeometry.Scheme.Pullback`". The change does not touch or affect it, so it is N01 above, as untouched text.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3, main statement | `𝒳 = B(ℤ/2)/F_q`, `x` = torsor `P = Spec F_{q²}`, chart `V = Spec F_q` | Fibre `P`: 0 `F_q`-points, 2 `F_{q²}`-points; `Γ = ℤ/2`; fibre of `V×_𝒳V` over `x` is `P×P`: 0 untwisted, 2 twisted fixed points | Holds; C02 suggests this as a Check |
| §7.10.3, separably closed `k` | `k = k^sep` | `Γ = 1`, fibre power `= V`, the separable point is already rational | Holds; none |
| §7.10.3, last step of the route | quasi-separated vs. non-decent `W′` | Stacks 0BBP gives `(U,u)` affine with `κ(u) = κ(x)` for decent spaces; remark after 0BGU: may not exist otherwise | Unowned input; R01 |
| §7.10.3, separable point step | nonempty smooth fibre `F/k` | SASF §0.8 `quasi_sections`: étale surjective `S′ → Spec k`, `S′ = ⊔ Spec k_i`, `k_i/k` finite separable | Provider exists, uncited; R01 |
| §7.10.3, "locally of finite type" | `𝒳 = Spec k[x₀,x₁,…]`, `x` = origin | `Y = 𝒳`, `y = x`, `f = id` smooth: conclusion holds; route uses no finiteness | Unused hypothesis; C03 |
| §7.10.3, smoothness clause | `𝒳 = B(ℤ/2)/F_q` | `Y → 𝒳` smooth (étale), `𝒳 → F_q` étale, so `Y → F_q` étale, smooth | Holds; none |
| §7.10.3, Check 1 | trivial-torsor chart of `B(ℤ/2)/F_q` | Fibre `Isom(triv, P) = P = Spec F_{q²}`: 0 `F_q`-points; `x: Spec F_q → BG` étale surjective with `y = id` | True; none |
| §7.10.3, Check 2 | `𝒳 = Spec k`; pointless smooth `𝒳` | `Y = Spec k`, `f = id`; no `x`, vacuous | True, tests nothing; C02 |
| §7.10.3, *Needs:* §7.8 | route's chart `V → 𝒳` | §7.8 builds charts from Artin's axioms; `V` is SASF §1.19 `IsAlgebraicStack.atlas` | Unused; C01 |
| Kisin–Zhou locator "Corollary 5.2.7 (p.53)" | arXiv v2 | Statement p. 52; proof pp. 52–53; step through LMB Théorème 6.3 (smooth `Y/F_q`, `ỹ ∈ Y(F_q)`) on p. 53 | Holds; none |
| Downstream consumers line (line 10249) | ShimuraVarietiesPartII at this head | §6.3 "Curves over the original residue field" *Needs:* §7.10.3; Layer 6 Dependencies; contract line 1448 | True; none |
| Consumer's hypotheses | KZ p. 53 stack `S̃ ×_M C` over `F_q` | quasi-separated, locally of finite type, smooth; needs smooth `Y` with `F_q`-point: §7.10.3 gives both | Covered; none |
| Layer 7 Dependencies sentence (line 9491) | against the *Needs:* line | Names SASF §§1.6–1.9 and 1.17–1.23, as the *Needs:* line does | True; R01 adds the provider |
| Generality vs. the gap it closes | merge-base contract | Asked for `F_q` and finite type, in Layer 4; stated for every field, quasi-separated, in Layer 7 | Not shaped by the consumer; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §1.6 | yes, on `main` | yes: étale presentations of algebraic spaces | |
| §7.10.3 | SchemeAndStackFoundations §1.7 | yes, on `main` | partly: points of spaces, but no residue fields, decency or étale neighbourhoods | R01 |
| §7.10.3 | SchemeAndStackFoundations §1.8 | yes, on `main` | yes: fibre products, smoothness after base change | |
| §7.10.3 | SchemeAndStackFoundations §1.9 | yes, on `main` | partly: defines quasi-separatedness, not decency | R01 |
| §7.10.3 | SchemeAndStackFoundations §1.17 | yes, on `main` | yes, indirectly: Artin's bootstrap gives the descended space | C01 (§1.2 direct) |
| §7.10.3 | SchemeAndStackFoundations §§1.18–1.20 | yes, on `main` | yes: 2-fibre products, atlas, representable diagonal, quasi-separated stacks, points | |
| §7.10.3 | SchemeAndStackFoundations §§1.21–1.23 | yes, on `main` | not used (quotient stacks, modules, moduli); harmless in a range | |

- **Changed passages.** §7.10.3 (lines 9457–9483), the sentence appended to the Layer 7 Dependencies (9491), the sentence appended to Downstream consumers (10249), the Kisin–Zhou reference (10536). `Suggested.lean` is unchanged since `cc01c42`.
- **Seeded sample.** Of the fifteen targets only §7.10.3 lies in the change; it was checked in full. The README flags no locator as unverified.
- **Source locators checked against the text:** 4 (Kisin–Zhou arXiv v2, Corollary 5.2.7 and its proof, pp. 52–53; Stacks, Decent Spaces, Lemma 11.4 (0BBP) p. 27, the remark after Definition 11.5 (0BGU), and Section 6 p. 13).
- **Library declarations opened at the pin:** Mathlib `Mathlib/AlgebraicGeometry/PullbackCarrier.lean` (namespace `AlgebraicGeometry.Scheme.Pullback`) and `Pullbacks.lean`; Tau Ceti `TauCeti/AlgebraicGeometry/AlgebraicSpace/` (no decency, no residue fields; no algebraic stacks anywhere in Tau Ceti).
- **Cross-roadmap citations resolved:** SchemeAndStackFoundations §§0.8, 1.2, 1.6–1.9, 1.17–1.20, 1.24 on `main`; StackPointsAndResidualGerbes §§1.1, 1.2, 6.4 and its decent-space contract on `main`; ShimuraVarietiesPartII §§6.2–6.3, Layer 6 Dependencies and supplier contract at this head and its merge-base contract; JacobianChallenge D.7 (its route cites Stacks 056U, it states no target).
- **Automatic checks and elaboration.** Every check passed (the bare `import Mathlib` note is not a finding). Dependency check: `depcheck: 31 roadmaps, 144 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else; its declarations and their elaborated types are unchanged since the merge base.
- **Record.** Against the merge base: 0 headings removed, 1 added (§7.10.3, numbered after §7.10.2, the layer's last unit); 9 layers kept under their ids; no Lean declaration added, removed or restated. Headline theorems (Hilbert–Serre §1.5, coherent dévissage §2.3, Hopf faithful flatness §4.22, Artin approximation §6.1) are stated in `Suggested.lean` as before; §7.10.3 is not a headline and needs algebraic stacks, absent at the pins.
- **Downstream use:** ShimuraVarietiesPartII §6.3, a rational point of a smooth chart over `x ∈ 𝒳(F_q)`, 5 clauses: quasi-separated algebraic stack → SASF §§1.19–1.20; smooth chart → SASF §1.19; point over a separable extension → SASF §0.8 (uncited, R01); Galois descent → SASF §1.2/§1.17; affine étale neighbourhood with the same residue field → no provider (R01).

Overlap check: read SchemeAndStackFoundations, StackPointsAndResidualGerbes, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero (on `main`); none states a rational point lifting to a smooth chart, StackPointsAndResidualGerbes §1.1 lifts finite type points to closed points of smooth charts without control of the residue field; decent spaces are owned by nobody (R01). No open pull request drops an id this roadmap cites, cites an id it drops, or adds §7.10.3 too.

Source independence: changed passages only; 3 passages compared with 1 source (the statement and route of §7.10.3 and its reference line against Kisin–Zhou, p. 53), at most two consecutive words shared ("a smooth"); largest share of the change's locators Kisin–Zhou, 1 of 1; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for their ℓ-independence of Frobenius conjugacy classes, which ShimuraVarietiesPartII §6.3 plans; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3, the source Kisin–Zhou give for the step: a paywalled book, not read; §7.10.3 does not cite it.

## Source issues

- none

## For the human reviewers

- none
