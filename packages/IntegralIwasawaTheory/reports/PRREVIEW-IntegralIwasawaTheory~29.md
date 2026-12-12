# Review of IntegralIwasawaTheory (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `61d121e`: the sentence that extends §10.5a to every number field, four proofs in `Suggested.lean` that replace admitted propositions of Layer 0, and four `*Needs:*` lines that arrived with the merge of `main`. The extension of §10.5a is correct (the descent from `K(μ_p)` was recomputed and Schneider's lemma read again), the file elaborates with `sorry` as its only warning, and every section id of the four `*Needs:*` lines resolves. Accepted with no finding and no small correction; three format notes are carried over, none blocking, and the host of the Kolster 2009 notes is still left to the human reviewers.

## N01 — Mathlib at the pin has a carrier for the `Ш¹` of §10.5a

Carried over; not taken up, and optional. `ContinuousCohomology.tateShafarevich` (Mathlib, `RepresentationTheory/Homological/ContCohomology/Sha.lean`) is the common kernel of the restrictions to a family of extensions; for p odd and `i≠1`, with the family of all completions, it is the `Ш¹(K,ℚ_p/ℤ_p(1−i))` of §10.5a. A clause in §10.5a could name it. The new sentence, which states the result over every number field, makes the remark apply to every K.

## N02 — The `*Needs:*` line of §12.3a does not list what the passage to `E(μ_p)` uses

Carried over; the line (1913) is unchanged. The last step of the route identifies the `χ⁻¹`-parts over E with those over `E(μ_p)` by restriction in degree prime to p, which is ProfiniteCohomology Layer 6 (change of groups); "ProfiniteCohomology Layer 6 for restriction and corestriction" would complete the line. The new sentence of §10.5a uses the same step, and there the `*Needs:*` line already covers it (ProfiniteCohomology Layers 5–12).

## N03 — Untouched text: in §3.5 the gloss "Leopoldt finiteness" stands opposite §2.6, which is weak Leopoldt

Carried over; the line (585) is `main`'s and this change does not affect it. "Weak Leopoldt" would match the title of the cited section. For a separate pull request.

## Previous findings

The previous report, at `61d121e`, had no finding. Its small correction and its three format notes are accounted for here.

- C01 (§10.5a narrower than its source) — repaired: "The statement extends to every number field K, with `Ш²` and `Ш¹` defined by the same formulas: for `E=K(μ_p)` the degree `[E:K]` divides `p−1`, so restriction identifies …" (line 1658). Recomputed below; no new problem.
- N01 (Mathlib carrier for `Ш¹`) — not taken up (optional): written again as N01.
- N02 (`*Needs:*` line of §12.3a) — not taken up: line 1913 is unchanged; written again as N02.
- N03 (gloss in the `*Needs:*` line of §3.5) — not taken up: `main`'s text; written again as N03.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §10.5a, new sentence: `Ш¹(K)=Ш¹(E)^Δ`, `E=K(μ_p)`, `Δ=Gal(E/K)` | `#Δ` divides `p−1`; E/K unramified outside p; local restriction at `v∣p` | `Hⁱ(Δ,·)=0` on p-primary modules, so `H¹(O_K[1/p],A)=H¹(O_E[1/p],A)^Δ`; `H¹(K_v,A)→⊕_{w∣v}H¹(E_w,A)` injective (`cor∘res` a unit) | a class over K is locally trivial iff its restriction is | none |
| §10.5a, new sentence: `Ш¹(K)^∨≅X'(i−1)_G`, `G=Gal(K(μ_{p^∞})/K)` | coinvariants in stages; `i≠1` | `(Ш¹(E)^Δ)^∨=(Ш¹(E)^∨)_Δ=(X'(i−1)_Γ)_Δ=X'(i−1)_G`, with `Γ=G∩(1+pℤ_p)`, `G/Γ=Δ`; `E_∞=K(μ_{p^∞})` | as stated, given the Δ-equivariant case `m=0` | none |
| §10.5a, new sentence, against Schneider §6 Lemma 1 | `n=1−i≠0`; any number field k; G the whole group | Schneider: kernel `=H⁰(G,Z(n))`, Z the dual of the split module; `H⁰(G,Z(1−i))=(X'(i−1)_G)^∨` | same statement; printed pp. 199–200 | none |
| §10.5a, new sentence: `Ш²(K,ℤ_p(i))≅Ш¹(K,ℚ_p/ℤ_p(1−i))^∨` | p odd, `S=S_p∪S_∞`, K arbitrary | §2.0 pairs `Ш²(A)` with `Ш¹(Aᴰ)` for finite A; limits; real places vanish for p odd | holds over every number field | none |
| §10.5a over `K=ℚ` | `p=3`, `i=2`; `p=37`, `i=32` | `p=3`: `WK₂^ét(ℚ)⊗ℤ₃=0` and `X'(ℚ(μ_{3^∞}))=0`. `p=37`: X lies in the ω⁵-part; `ω⁵·ω^{31}=1`, and `37∣B₃₂` | both sides vanish at p=3; both nonzero at p=37, i=32 | none |
| `layerSubgroup`, field `isClosed'` | proof read; rank arbitrary | image of the continuous `p^n`-power map on the compact Hausdorff product is compact, hence closed; preimage under `galEquiv` | proved, no `sorry`; statement unchanged | none |
| `layerOpenSubgroup`, field `isOpen'` | `[Finite ι]`; n=0 | product of closed balls of radius `p^{−n}` is a neighbourhood of 0 in finite rank and lies in `p^n·ℤ_p^ι`; n=0: whole group | proved; finiteness of ι is used, as README Layer 0 says | none |
| instance `FiniteDimensional K (E.layer n)` | `[Finite ι]`; n=0 | `finrank=p^{n·#ι}>0`; n=0 gives 1 | proved from `finrank_layer`, which now precedes it; type unchanged | none |
| instance `IsAbelianGalois K (E.layer n)` | any rank | from `isAbelianGalois` for L/K by instance search | proved; type unchanged | none |

The rows of the previous review for the untouched statements stand as in that review, of `61d121e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.0 | ClassFieldTheory Layer 5 and Layers 10–13 | yes, on main | yes | unchanged part of the line |
| §2.0 | ProfiniteCohomology Layers 0–12 | yes, on main | yes | unchanged part of the line |
| §2.0 | DerivedModuleAlgebra §§0.I.1, 0.2, 1.1, 1.1.1 | yes, each a heading | yes: §1.1 is the derived limit of towers, stated on `TauCeti.ModuleTower` | §1.T.1 is no longer cited; no such heading exists |
| §9.0 | ModularCurvesPartII §§13.4, 5.17, 9.1–9.2, 17.2 | yes, on main | yes | unchanged part of the line |
| §9.0 | ModularForms Layers 0–8; ModularCurves | yes, on main | yes | unchanged part of the line |
| §9.0 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, 0.11 | yes, each a heading at this head | yes: adic cohomology (F.4), traces and curve duality (0.11) | replaces the ranges "F.0–F.4" |
| §9.0 | PadicMeasuresIwasawaAlgebras §§1 and 4 | yes, Layers 1 and 4 | yes | unchanged part of the line |
| §9.5 | EtaleCohomologyFoundations, the same ids without 0.11 | yes | yes | as for §9.0 |
| §10.0 | ProfiniteCohomology Layers 5–12 | yes | yes | unchanged part of the line |
| §10.0 | DerivedModuleAlgebra §§0.I.1, 0.2, 1.1, 1.1.1, 1.E.0–1.E.1 | yes, each a heading | yes: §1.E.1 is effectivity of compatible perfect systems | §1.T.1 no longer cited |
| §10.0 | PadicMeasuresIwasawaAlgebras §§1 and 5 | yes | yes: §5.1 determinant lines, §5.2 compact inverse systems | unchanged part of the line |
| §10.5a | ProfiniteCohomology Layers 5–12 | yes | yes: §5.4 inflation–restriction, Layer 6 change of groups | covers the new sentence's restriction step |

- Seeded sample: none of the fifteen targets lies in the changed passages (§§2.0, 9.0, 9.5, 10.0, 10.5a); they stand as checked before. The README flags no locator as unverified.
- Source locators checked against the text: 1, the one the new sentence cites (Schneider §6 Lemma 1, Schneider1979 lines 729–756; printed pages 199 and 200 read from the running heads).
- Library declarations opened at the pin: Tau Ceti `TauCeti.ModuleTower` (`TauCeti/Algebra/Category/ModuleCat/Tower/Basic.lean`) and `TauCeti.ComplexTower` (`TauCeti/Algebra/Category/ModuleCat/Tower/Milnor/Basic.lean`), both named by the changed `*Needs:*` lines; Mathlib `ContinuousCohomology.tateShafarevich`.
- Cross-roadmap citations resolved: 12 rows above. Consumers at this head: UniformWildKernelBounds cites §10.5a for layers of a field containing `μ_ℓ`, which the unit still states.
- Record: against the merge base, 13 layers kept, no heading removed or retitled, two added (10.5a, 12.3a); no Lean declaration removed, added or restated. The four `*Needs:*` lines are `main`'s text, taken by the merge.
- Pull request text: the description says that this roadmap's `Suggested.lean` proves the Layer 0 closedness, openness and instances that `main` admits, which is what the head does (four propositions), and names §12.3a; §10.5a is covered by its general sentence on added sections, as before. The pull request's head has moved past `382c87f` since; this folder is identical at the newer head.
- Automatic checks: all passed on this head apart from the expected count of files changed in the pull request's other roadmap folders. Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, sixteen `declaration uses sorry` warnings and nothing else, none in a definition or an instance; no `set_option`.
- Other open pull requests: #5277 and #5447 merge cleanly with this folder (#5277 carries the same four proofs); #4628 and #4629 conflict in this README with `main` itself, in the `*Needs:*` lines `main` rewrote, not with a change of this pull request.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology; nothing shared with the changed passages.

Source independence: changed passages only; 1 passage (the new sentence of §10.5a) compared with 1 source (Schneider), none shared: the source proves its lemma by a diagram over `k(μ_{p^∞})`, the sentence by descent from `K(μ_p)`; no layer is added, removed or reordered, so no arrangement was compared.

Research link: §10.5a is Schneider's (1979) description of the kernels of localization by twisted coinvariants of the split Iwasawa module, used by Kolster–Movahhedi (2000) for co-descent and capitulation of étale wild kernels; §12.3a is the character form of the cohomological Lichtenbaum formula, a consequence of Wiles's main conjecture (Kolster 2009, Theorem 3.3). Rests on the README and the three texts read.

## Not verifiable

- none in the changed passages.

## Source issues

- **Misprint** in Kolster 2009 at Lecture 2, §3, the reformulation after Proposition 3.2, p. 14: the source says the formula holds provided χ differs from the n-th power of ω; it should be the (−n)-th power, since χ is ψ times the (−n)-th power of ω and the condition is ψ ≠ 1; affects nothing.

## For the human reviewers

- **Licence.** Kolster 2009, cited for §12.3a (README References, labelled "Author notes"), is hosted on the Maine–Québec conference site (`maine-quebec.mat.ulaval.ca`), not on the author's own page.
- The decision that published theorems of the RiemannHypothesisForDirichletLFunctions family live in general roadmaps was applied: §§10.5a and 12.3a state in full what UniformWildKernelBounds 1.1 and BernoulliBoundsForClassGroupEigenspaces 10.1 cite.
