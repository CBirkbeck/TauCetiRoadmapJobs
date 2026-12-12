# Review of IntegralIwasawaTheory (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `8703658`. The change is two new units, §10.5a (kernels of localization as twisted coinvariants of the split Iwasawa module) and §12.3a (the special-value formula for characters of order prime to p over any abelian E of degree prime to p), one sentence under the downstream consumers and two reference entries; no Lean declaration changes. Both units are mathematically correct: every proof step and every Check was recomputed, and all four source locators were read (Schneider, Kolster–Movahhedi, Kolster 2009). Accepted, with one small correction and three format notes, none blocking; the host of the Kolster 2009 notes is left to the human reviewers.

## C01 — §10.5a assumes `μ_p⊂E`, while its first source states the result for every number field

A reader who needs the kernel of localization over a field without `μ_p` (a totally real field, say) finds no statement, although Schneider proves one. Schneider, §6, Lemma 1 (pp. 199–200) takes any number field k and the whole group `G=Gal(k(μ_{p^∞})/k)`, not only its pro-p part: for `n≠0` the kernel of localization in `H¹(O_k[1/p],ℚ_p/ℤ_p(n))` is the G-invariants of the n-th twist of the dual of the split module over `k(μ_{p^∞})`. Kolster–Movahhedi, p. 60, state the form with `μ_p` in the base, which is the form of §10.5a. The general form follows from the stated one in a line: for `K` arbitrary and `E=K(μ_p)`, the degree `[E:K]` is prime to p, so restriction identifies `Ш¹(K,ℚ_p/ℤ_p(1−i))` with the `Gal(E/K)`-invariants of `Ш¹(E,ℚ_p/ℤ_p(1−i))`, hence `Ш¹(K,ℚ_p/ℤ_p(1−i))^∨ ≅ X'_{S_p}(K(μ_{p^∞}))(i−1)_G`, and dually for `Ш²`. One sentence after the display of `twistedSplit_coinvariants` (line 1656) saying this would bring the unit to the generality of its source; the statement as written is correct and nothing else needs to change.

## N01 — Mathlib at the pin has a carrier for the `Ш¹` of §10.5a

Carried over; the passage is unchanged. `ContinuousCohomology.tateShafarevich` (Mathlib, `RepresentationTheory/Homological/ContCohomology/Sha.lean`) is the common kernel of the restrictions to a family of extensions. For p odd and `i≠1`, with the family of all completions, it is §10.5a's `Ш¹(K,ℚ_p/ℤ_p(1−i))`: an everywhere locally trivial class is unramified outside p, and an unramified class at `v∤p` is trivial because Frobenius acts on the divisible coefficients by `Nv^{1−i}≠1`. A clause in §10.5a could name it, if you wish.

## N02 — The `*Needs:*` line of §12.3a does not list what the passage to `E(μ_p)` uses

The last step of the route (line 1909) identifies the `χ⁻¹`-parts over E with those over `E(μ_p)` by restriction in degree prime to p, that is by `cor∘res=[E(μ_p):E]`, which is ProfiniteCohomology Layer 6 (change of groups). The line lists §§10.4, 10.5, 12.1, 12.3 and LFunctions Layer 5 only; "ProfiniteCohomology Layer 6 for restriction and corestriction" would complete it.

## N03 — Untouched text: README §3.5, the gloss "Leopoldt finiteness" in its `*Needs:*` line stands opposite §2.6, which is weak Leopoldt

Carried over from the previous review; the line (585) is `main`'s and this change does not affect it. "Weak Leopoldt" would match the cited section's title. For a separate pull request.

## Previous findings

The previous report, at `e47c8ec`, had no finding. Its two format notes and its question are accounted for here.

- N01 (Mathlib carrier for `Ш¹`) — not taken up (optional): §10.5a is unchanged; written again as N01.
- N02 (gloss in the `*Needs:*` line of §3.5) — not taken up; the line is now `main`'s text, so it is N03 above, a remark on untouched text.
- Question on Kolster 2009, Theorem 3.3 — settled by reading the notes: the theorem (p. 15) is stated for any finite S containing `S_p` and for E any finite abelian extension of F of degree prime to p containing the field of χ, without `μ_p⊂E`. The locator supports §12.3a as written.

Since `e47c8ec` the folder changed only by merges of `main`; against the merge base it differs by the 50 lines reviewed here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §10.5a second isomorphism, `Ш¹(E_m,ℚ_p/ℤ_p(1−i))^∨≅X'(i−1)_{Γ_m}` | local inflation term at `v∣p`; `i=1`; `i=0`; `i=2` | `H¹(Γ_v,A)=A/(u^{(1−i)p^k}−1)A=0` for `i≠1` (A divisible, scalar ≠1); `=ℚ_p/ℤ_p` at `i=1`; `Hom(X',A)^{Γ_m}=(X'(i−1)_{Γ_m})^∨` | holds for `i≠1`; fails to be provable at `i=1`, as the second Check says | none |
| §10.5a quotient of `𝔛_S(E_∞)` by decomposition groups above p | inertia ⊂ decomposition; `S=S_p∪S_∞`, p odd | inertia above p generates `ker(𝔛_S→X)`; `X/D_∞=X'_{S_p}` (§3.5, line 576; §2.3 second Check) | as stated | none |
| §10.5a first isomorphism, `Ш²(E_m,ℤ_p(i))≅X'(i−1)_{Γ_m}` | finite `A=ℤ/p^k(i)`, `Aᴰ=ℤ/p^k(1−i)`; limits | §2.0 pairs `Ш²(A)` with `Ш¹(Aᴰ)`; inverse limit on one side, direct limit on the other; real places vanish for p odd | dual of `Ш¹`, hence the same module; Schneider §2 Satz 5 (i), p. 186 | none |
| §10.5a against sources (sample target) | Schneider §6 Lemma 1 at `n=1−i`; Kolster–Movahhedi p. 60 at `i≥2` | Schneider: kernel `=H⁰(G,Z(n))`, Z the dual of the split module, `n≠0`, p odd, any k; K–M: `X'(i−1)_{Γ_n}≅WK^ét_{2i−2}(E_n)`, `E=F(μ_p)`; definition of `WK^ét` on p. 41 | supports the statement; README narrower in the base field | C01 |
| §10.5a Check, regular p, `E=ℚ(μ_p)` | p=3, 5, 7 | one prime above p, totally ramified; `Cl(E)(p)=0` gives `X=0`, so `X'=0` and both kernels vanish at every layer | true | none |
| §10.5a Check, `i=1` | `A=ℚ_p/ℤ_p` trivial | `H¹(Γ_m,ℚ_p/ℤ_p)=Hom(ℤ_p,ℚ_p/ℤ_p)=ℚ_p/ℤ_p≠0` | true | none |
| §12.3a formula `v_p(#H²_{χ⁻¹})=d_χv_p(L_S(1−n,χ))+v_p(#H⁰_{χ⁻¹})` | `F=ℚ`, `χ=1`, `n=2`, `p=3`, `E=ℚ`; pole branch `χ=ω^{−n}` | `v₃(ζ(−1))+v₃(24)=−1+1=0`, with `L_S=ζ·(1−3)` a 3-adic unit multiple, and `H²(ℤ[1/3],ℤ₃(2))=K₂(ℤ[1/3])⊗ℤ₃=(ℤ/2⊕ℤ/2)⊗ℤ₃=0`; `H⁰` acts by `ωⁿ`, so its `χ⁻¹`-part is nonzero iff `ψ=χωⁿ=1` | holds; Kolster 2009 Theorem 3.3, p. 15 | none |
| §12.3a parity and type | `ψ(c)=χ(c)ω(c)ⁿ` | `(−1)ⁿ(−1)ⁿ=1`; order divides `lcm(ord χ,p−1)`, prime to p; `E⁺∩F_∞=F`, so type S and the hypothesis `F∩k_∞=k` of §12.1 holds | ψ even of prime-to-p order, factoring through `Gal(E⁺/F)` | none |
| §12.3a added place v, `v∤p` | χ ramified at v; χ unramified at v | inertia acts trivially on `H¹(k_w,ℤ_p(n−1))`, so the `χ⁻¹`-part of the induced module is 0 and the Euler factor is 1; unramified: `χ⁻¹`-part `O_χ/(1−χ(v)Nv^{n−1})` | formula holds for every `S⊇S_p∪S_∞`, also with E ramified outside S | none |
| §12.3a passage to `E(μ_p)` | `[E(μ_p):E]` divides p−1 | `cor∘res` is a unit of ℤ_p; the `χ⁻¹`-part over `E(μ_p)` lies in the `Gal(E(μ_p)/E)`-invariants | parts over E and `E(μ_p)` agree | N02 |
| §12.3a second Check, `E=ℚ(μ₇)`, p=7, n=2, `χ=ω⁴` | prime 2 added to S | 2 has order 3 mod 7: two primes, residue field 𝔽₈, `H¹(𝔽₈,ℤ₇(1))=ℤ/7`; induced from `D=⟨2⟩` with character `ω∣_D`: constituents ω and `ω·ω³=ω⁴`; `1−2ω⁴(2)≡1−4≡4`, `1−2ω²(2)≡1−8≡0` mod 7 | true: χ-part grows, `χ⁻¹`-part (ω²) unchanged, in step with the unit Euler factor of χ | none |
| §12.3a first Check | `E=F(μ_p)`, χ through Δ | same ψ, same `H⁰` term, `X_ψ(−n)_Γ` dual to `H²_{χ⁻¹}` | is §12.3 | none |
| Downstream sentence on ArithmeticKTheory §6.9 | its `Sha²_(i',ℓ)` with coefficients `ℤ_ℓ(i'+1)`, `i'≥1` | `i'=i−1`, `ℓ=p`; its product over `S∪S_∞` loses the infinite places for p odd | exact for `i≥2` | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.5a | ProfiniteCohomology Layers 5–12 | yes, on main | yes: §5.4 is the inflation–restriction sequence | used for the local step at `v∣p` |
| §12.3a | LFunctions Layer 5 | yes, on main | yes: "finite-order Hecke L-functions", with the deleted Euler factors | carrier of `L_S(s,χ)`; the values at `1−n` are §6.0 through §12.3 |
| Downstream consumers | ArithmeticKTheory §6.9 | yes, at this head | consumer sentence, not a supplier; `cohomologicalWildKernel` defined there | degrees match for `i≥2` |

- Seeded sample: of the fifteen targets only §10.5a lies in the changed passages; its four locators were read (Schneider lines 236–243 and 729–756; KolsterMovahhedi2000 lines 232–242 and 870–884). The other fourteen lie in untouched text the change does not affect. The README flags no locator as unverified.
- Source locators checked against the text: 8 (Schneider §2 Satz 5, printed p. 186; §6 Lemma 1, printed pp. 199–200; Kolster–Movahhedi p. 41, p. 60; Kolster 2009 Corollary 2.2, p. 10; Proposition 3.1, p. 14; Proposition 3.2, p. 14; Theorem 3.3, p. 15). Printed pages read from the running heads.
- Library declarations opened at the pin: Mathlib `ContinuousCohomology.tateShafarevich` (`Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`).
- Cross-roadmap citations resolved: 3 (table above). Consumers at this head: BernoulliBoundsForClassGroupEigenspaces cites §12.3a (its 10.1 and 12.1), UniformWildKernelBounds cites §10.5a (its 1.1).
- Record: against the merge base, 13 layers kept, no heading removed or retitled, two added (10.5a, 12.3a); no Lean declaration removed, added or restated. No file outside the pull request's own roadmap folders is changed.
- Pull request text: the description names §12.3a as added here and cited by BernoulliBoundsForClassGroupEigenspaces 10.1 and 12.1, which the head does; §10.5a is covered by its general sentence on sections added to existing roadmaps. Nothing it says about this folder is contradicted by the head. The branch has moved past `61d121e` since; this review is of `61d121e`.
- Automatic checks: dependency check `depcheck: 37 roadmaps, 167 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, `declaration uses sorry` the only warning; no `set_option`. The file is unchanged by this pull request, so the elaborated signatures were not compared again.
- Downstream use: UniformWildKernelBounds 1.1, 3 clauses: `μ_ℓ⊂L`, ℓ odd → hypotheses of §10.5a; `Ш¹(L_m,ℓ,e)^∨≅(X'_∞⊗ℤ_ℓ(e))_{Γ_m}`, coefficients `ℚ_ℓ/ℤ_ℓ(−e)`, `e≠0` → second display of §10.5a at `i=e+1` (so `1−i=−e`, `i≠1`), every `m≥0`; split module `X'_∞` → §3.5. BernoulliBoundsForClassGroupEigenspaces 10.1, 3 clauses: χ of order prime to p with parity `(−1)ⁿ` → §12.3a; E abelian of degree prime to p → §12.3a; `L_S(1−n,χ)` → LFunctions Layer 5 and §6.0.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology; nothing shared with the changed passages. The wild kernel as an object is ArithmeticKTheory §6.9's, which the new downstream sentence cites; §10.5a describes it by Iwasawa modules and defines no second carrier. The open pull requests that also change this README merge cleanly with this one in this folder; none drops an id it cites.

Source independence: changed passages only; 7 passages (statement, definition of the kernels, proof plan and Checks of §10.5a; statement, proof plan and second Check of §12.3a) compared with 3 sources (Schneider, Kolster–Movahhedi, Kolster 2009), none shared beyond hypothesis lists the mathematics forces (longest shared run 8 words); largest share in the changed passages Kolster 2009, 5 of 9 locators; no layer is added, removed or reordered, so no arrangement was compared.

Research link: §10.5a is Schneider's (1979) description of the kernels of localization by twisted coinvariants of the split Iwasawa module, used by Kolster–Movahhedi (2000) for co-descent and capitulation of étale wild kernels; §12.3a is the character form of the cohomological Lichtenbaum formula, a consequence of Wiles's main conjecture (Kolster 2009, Theorem 3.3). Rests on the README and the three texts read.

## Not verifiable

- none in the changed passages. Kolster 2009 was read from a text extraction only; no page image was available to confirm glyphs.

Automatic checks set aside as false positives: the four reported uses of `sorry` inside a definition or instance of `Suggested.lean` are proofs of propositions (closedness and openness of the layer subgroup, and the `Prop`-valued classes `IsAbelianGalois` and `FiniteDimensional`), so no data is admitted; they lie in a file this pull request does not change.

## Source issues

- **Misprint** in Kolster 2009 at Lecture 2, §3, the reformulation after Proposition 3.2, p. 14: the source says the formula holds provided χ differs from the n-th power of ω; it should be the (−n)-th power, since χ is ψ times the (−n)-th power of ω and the condition is ψ ≠ 1; affects nothing.

## For the human reviewers

- **Licence.** Kolster 2009, cited for §12.3a (README References, labelled "Author notes"), is hosted on the Maine–Québec conference site (`maine-quebec.mat.ulaval.ca`), not on the author's own page.
- The decision that published theorems of the RiemannHypothesisForDirichletLFunctions family live in general roadmaps was applied: §§10.5a and 12.3a state in full what UniformWildKernelBounds 1.1 and BernoulliBoundsForClassGroupEigenspaces 10.1 cite.
