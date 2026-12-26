# Review of DefectOfValuedFields (pull request #9181 at 8031c14)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 147 changed lines since `2f47a83`. The change adds §2.7 (valuation p-bases) and §8.5 (valuation p-bases of function fields), their two Lean theorems, and five list entries; every added statement, route, Check, list line and Lean signature was recomputed, and the previous finding on the converse of route (b) of §2.7 is repaired. Accepted, with no finding; three small corrections and two format notes (both on untouched text), none blocking. Nothing is left for the human reviewers.

## C01 — The Dependencies of Layers 2 and 8 do not name the suppliers that §§2.7 and 8.5 bring in

A reader who schedules a layer from its `### Dependencies` paragraph does not see that Layer 2 now rests on LocalFieldsRamificationPartII §5.7 and DerivedDeRhamCohomology §0.23 (§2.7's *Needs:*, lines 645–647), or that Layer 8 rests on LocalFieldsRamificationPartII §5.7 and DerivedDeRhamCohomology §0.27 (§8.5's *Needs:*, lines 1644–1645). The paragraph of Layer 2 (lines 667–671) lists LocalFieldsRamificationPartII §§1.3, 1.4, 2.8, 3.5, 5.1 and no section of DerivedDeRhamCohomology; that of Layer 8 (lines 1664–1666) lists LocalFieldsRamificationPartII §§1.3, 2.1, 2.3, 2.5, 5.1, 5.3 and none either. `## Exact supplier contracts` was extended at this head; the two paragraphs were not.

One sentence at the end of each paragraph would do, for instance "§2.7 also uses LocalFieldsRamificationPartII §5.7 and DerivedDeRhamCohomology §0.23." and "§8.5 also uses LocalFieldsRamificationPartII §5.7 and DerivedDeRhamCohomology §0.27."

## C02 — LocalFieldsRamificationPartII §5.7 and DerivedDeRhamCohomology §0.27, which §§2.7 and 8.5 cite, are each added under the same id by several open pull requests

LocalFieldsRamificationPartII §5.7 is added by #8690, #9170 and this pull request; DerivedDeRhamCohomology §0.27 by #7897, #9143, #9165, #9170 and this pull request. For each id, the second to merge renumbers its addition and its citations. Here the citations that follow are the *Needs:* lines and routes of §§2.7 and 8.5, and the entries under "From TauCetiRoadmap.LocalFieldsRamificationPartII" (lines 2045–2047) and "From TauCetiRoadmap.DerivedDeRhamCohomology" (lines 2085–2088).

## C03 — Clause (d) of §2.7 asks for a free value group `Γ_W`, while its route uses only that the values of the `t_i` are independent modulo `pΓ_W`

Clause (b) is stated for values that "form a basis of `Γ/pΓ` over `𝔽_p`"; clause (d) asks that `Γ_W` be "free of finite rank on the values of `t_1, …, t_ρ`" (lines 618–619). The route of (d) (lines 639–640) uses one fact about `Γ_W`: terms with distinct `t`-exponents have `W`-values in distinct cosets of `pΓ_W`. That holds whenever the `W`-values of the `t_i` are linearly independent over `𝔽_p` in `Γ_W/pΓ_W`. So (d) as stated does not contain (b): for `W = V` and `V̄` trivial, (d) gives (b) only when `Γ` is free of finite rank, and for `Γ = ℤ[1/ℓ]` (`ℓ ≠ p`, `t` of value `1`) (b) applies and (d) does not. The statement is true as written; an implementer who needs a coarsening with a non-free value group has to redo the route.

The hypothesis would read: "with `W` a coarsening for which the `W`-values of `t_1, …, t_ρ` are linearly independent over `𝔽_p` in `Γ_W/pΓ_W`". The route stands unchanged.

## N01 — Untouched text: in §5.6, the Checks under "Checks for §3.3." point at their old place

At lines 1124–1127, "the second assertion of the second bullet" reads as a bullet of §5.6, and "§5.6, Checks" points at the section the Check stands in. "§3.3's second bullet" and "a later Check of this section" would be unambiguous. For a separate pull request.

## N02 — Untouched text: both Checks of §1.5 have residual defect `1`, so they do not tell `d = d′·d̄` from `d = d′`

At lines 384–386. A Check that separates the two: `k₀` henselian with an immediate Artin–Schreier defect extension `k₀(ϑ)` of degree `p`, `K = k₀((π))` with the composite valuation, `L = K(ϑ)`; then `d′ = 1`, `d̄ = p`, `d = p`. For a separate pull request.

## Previous findings

- R01 — repaired. Route (b) of §2.7 now reads "become, after division by one of them and by suitable `p`-th powers, units with residues linearly independent over `κᵖ`" (lines 631–633). Recomputed on `𝔽_p(y, t)`, `t`-adic, family `(t, y)`: `t·yʲ/t = yʲ` are units with residues `1, ȳ, …, ȳ^(p−1)`, independent over `κᵖ`.
- C01 — not repaired: deferred (D01)
- C02 — not repaired: deferred (D02)
- C03 — partly repaired. `## Exact supplier contracts` now names `TauCeti.IsPBasis`, LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §§0.23 and 0.27(f), and §RD.0.48 under "Comparisons only"; `## Downstream consumers` names ResolutionInPositiveCharacteristicPartII. The Dependencies of Layers 2 and 8 are as before (C01 here).
- C04 — repaired. §2.7's *Needs:* reads "LocalFieldsRamificationPartII §§5.1 and 5.7" (line 645).
- C05 — repaired. The description now says "with their declarations appended to `Suggested.lean`" and names the new import.
- N01 — repaired. §RD.0.48 stands on §2.7's *Needs:* line, marked "(the comparison only)".
- N02, N03 — not repaired, in untouched text the change does not affect: N01 and N02 here.

## Deferred findings

- D01 — stands
- D02 — stands

## Verified sound

| Statement | Instances tried | README side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §2.7 definition | `𝔽_p(t)` `t`-adic: `(t)`, `(1+t)` | `(t)` valuation p-basis; `(1+t)` a p-basis, not one | values `p·v(c_e)+e` distinct mod `p`; `c₀=−1, c₁=1`: `v(t)=1 > 0 = min` | holds | none |
| §2.7(a) | `𝔽_p(t)` `t`-adic; units (trivial valuation on `𝔽_p(t)`) | independent monomials ⇔ p-independent symbols | `gr = 𝔽_p[τ^±1]`: `1,…,τ^(p−1)` free over `𝔽_p[τ^±p]`; `sym(1+t)=1` dependent; degree-`δ` relation = `Dᵖ`·relation in `κ` | holds | none |
| §2.7(b) | lex `𝔽_p(s,t)`; `𝔽_p(t,s)` of the Conventions; `Γ=ℤ[1/ℓ]` | `p^(ρ+τ)` independent monomials; largest `m ≤ n` | `ρ=2, τ=0`: `p²` cosets; `ρ=1, τ=0`, `n=2`: `m=1<2`; `(Γ:pΓ)=p` for `ℤ[1/ℓ]` | holds | none |
| §2.7(b) route, converse | `𝔽_p(y,t)` `t`-adic, `(t,y)`, coset `1+pℤ` | dividing by one monomial and `p`-th powers gives units, residues independent over `κᵖ` | `t·yʲ/t = yʲ`, residues `ȳʲ` independent over `𝔽_p(ȳᵖ)`; at most `[κ:κᵖ]=p` per coset | holds (R01 repaired) | none |
| §2.7(c) | `𝔽_p(t)`; `𝔽_p(t,s)`; perfect `K` (`n=0`); `A=𝔽_p[1/t]` | exists ⇔ `[K:Kᵖ]=(Γ:pΓ)[κ:κᵖ]`; entries in `A` | `p=p·1` yes; `p²≠p·1` no; `1=1·1`, empty basis; `t·(1/t)ᵖ=(1/t)^(p−1)∈A`, value `≡1` mod `p` | holds | none |
| §2.7(d) | lex `𝔽_p(s,t)`: `W` `s`-adic, `V̄` `t`-adic; `W=V`, `V̄` trivial; `Γ_W=ℤ[1/ℓ]` | `(s,t)` independent for `V` | `Γ_W=ℤ·w(s)`; `t̄` independent for `V̄`; `V̄` trivial gives (b) for free `Γ`; `ℤ[1/ℓ]` not free, route still applies | holds | C03 |
| §2.7 Checks 1–3 | as written | `p=[ℤ:pℤ]·1`; `p²>p`; lex basis | `(1+t)−1=t`; `Γ=ℤ, κ=𝔽_p` for `𝔽_p(t,s)`; `Γ/pΓ=(ℤ/p)²`, `κ=𝔽_p` perfect | hold | none |
| §8.5(a) | `𝔽_p(t)`; `𝔽_p(t,s)`; `F=k` | no defect ⇔ `trdeg gr = trdeg` | `1+0=1`; `1+0<2`; `0=0` | holds | none |
| §8.5(b) | lex `𝔽_p(s,t)`; `𝔽_p(t,s)`; `F=k`; torsion-free rank `r`: `dim Γ/pΓ ≤ r` | three-way equivalence; `trdeg` members | `2=2+0`, `p²=p²·1`; `p<p²`, defect; `0` members; `ℤ[1/p]`: `1 ≤ p` | holds | none |
| §8.5 Checks 1–3 | as written; `k=𝔽_p(u)`, `F=k(t)` | no basis; `t`; Gauss `x`; imperfect `k` | `1+0<2`; `[F:Fᵖ]=p²=p·p`, basis `(u,t)`, 2 members, `trdeg=1`, `1=1+0` | hold | none |
| Lean `exists_valuation_pBasis_iff_isInseparablyDefectlessField` | `n=0`; `V=⊤` | §2.7(c) | `n=0`: one `e`, sum = sup; left side ⇔ `K` perfect ⇒ right side; `simp`, `rfl`, `infer_instance`, `Iff.rfl` all fail | matches README | none |
| Lean `isWithoutTranscendenceDefect_iff_isInseparablyDefectlessField` | `F=k` | §8.5(b), first and third conditions | `0=0+0` and `F` perfect: both sides true; `simp` makes no progress, `rfl` fails | matches README | none |
| K10a Theorem 3.5 (cited by §2.5, used by §2.7(c)) | read at the locator | finite `p`-degree: inseparably defectless ⇔ `[K:Kᵖ]=(vK:pvK)[Kv:Kvᵖ]` | K10a line 1075: property a) is that equality | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | LocalFieldsRamificationPartII §5.1 | yes, on main (heading, line 1231) | yes: composites, convex kernel of `Γ_V → Γ_W` | route (d) |
| 2.7 | LocalFieldsRamificationPartII §5.7 | yes, at this head (bold label, line 1385) | yes: (a) graded domain, `sym` multiplicative, degree `0` is `κ`, nonzero pieces are lines | route (a) |
| 2.7 | DerivedDeRhamCohomology §0.23 | yes, on main (line 296) | yes: p-basis of a field as a `kᵖ`-basis of p-monomials | definition |
| 2.7 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main (line 1461) | yes: monomials of a set form a valuation basis over `κᵖ` | comparison only |
| 8.5 | LocalFieldsRamificationPartII §5.3 | yes, on main (line 1285) | yes: Abhyankar inequality | route (b), converse |
| 8.5 | LocalFieldsRamificationPartII §5.7 | yes, at this head | yes: (c) `trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v` | route (a) |
| 8.5 | DerivedDeRhamCohomology §0.27 | yes, at this head (line 409) | yes: (f) `p-rank(K) ≤ p-rank(k) + trdeg(K/k)` for every `K ⊇ k`, equality when finitely generated; p-bases are separating transcendence bases over perfect `k` | route (b) |

- Added list lines read against their objects: 5 entries (lines 1895–1897, 2031–2033, 2045–2047, 2083–2088, 2095). ResolutionInPositiveCharacteristicPartII §3.2 cites DefectOfValuedFields §§0.3 and 2.7 and §3.3 cites §2.7(a) (its lines 228–243); `TauCeti.IsPBasis` is defined in `TauCeti/FieldTheory/Frobenius/PBasis.lean` as p-independence plus spanning by p-monomials over `(frobenius k p).fieldRange`. Each is true and carries no statement, instruction or gap wording.
- Source locators opened: K10a Theorem 3.5 (line 1075), BCK Definition 1.1 (line 39) and Proposition 3.1 with its proof (lines 718–736), K10b Corollary 2.6 (line 256). The added sections cite no source and derive from their *Needs:*; the README flags no locator as unverified; none of the fifteen seeded targets lies in changed or affected text.
- Lean: `Suggested.lean` elaborates with 17 `sorry` warnings and no other message; `#check @` of both new declarations shows every binder (`CharP`, `PerfectField`, the finiteness hypotheses) present; four one-tactic probes on each fail.
- Checks run: dependency check `depcheck: 150 roadmaps, 774 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`; the automatic checks all passed at this head.
- The change: 147 inserted lines, none deleted; §2.7 ends Layer 2 and §8.5 ends Layer 8, before their Examples; no record line, no gap wording, no hidden text; no layer or item of the README at the merge base removed or retitled; all other changed files lie in the pull request's four other roadmap folders. `metadata.toml` (`core = true`) unchanged.
- Description read against the head: its sentences on this folder (two sections, appended declarations, the new import, the contracts and consumer entries, the conflict with #9170) agree with the diff.
- Downstream use: ResolutionInPositiveCharacteristicPartII §3.3, 4 clauses: valuation-independent p-monomials for `−m` → §2.7 definition; p-independent principal symbols → §2.7(a); `gr_m K` a domain with `k` in degree `0` → LocalFieldsRamificationPartII §5.7(a); algebraic independence over perfect `k` → DerivedDeRhamCohomology §0.27(a).
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII (this head), LocalUniformization (main), GaloisCharacterizationOfPadicallyClosedFields (main) and PadicDifferentialEquationsAndRigidCohomology §RD.0.48 (main); graded rings of valuations are owned by LocalFieldsRamificationPartII §5.7, valuation p-bases in height one by §RD.0.48 (compared in §2.7), valuation p-bases of arbitrary height by this roadmap, also added by #9170 (D01, D02); nothing else shared.

Source independence: changed passages only; 5 passages compared with 3 sources (the §2.7 definition with BCK Definition 1.1; §2.7(c) with K10a Theorem 3.5; route (b) with the proof of BCK Proposition 3.1; route (b) of §8.5 with K10b Corollary 2.6; the first Lean docstring with K10a Theorem 3.5), none shared beyond formulas; largest share K10a, 75 of 328 source-key mentions; no layer added, removed or reordered, so contents not compared.

Research link: §2.7(c) is Delon's criterion for inseparably defectless fields of finite `p`-degree (Kuhlmann, K10a Theorem 3.5, 2010) read through valuation bases (Blaszczok–Cubides Kovacsics–Kuhlmann, BCK Proposition 3.1, 2020); §8.5(b) ties it to the Abhyankar equality of K10b (2010) and KK05, used for local uniformization. Rests on the README's Summary and §§2.5, 8.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §8.5(b)'s "only if" and count, carried by openai/math `OrthogonalPBasis.lean` (`OrthogonalPMonomials.isAbhyankar`, `IsAbhyankar.exists_orthogonal_pBasis`); §2.7(c) is K10a Theorem 3.5 (Illinois J. Math. 54, 2010) with BCK Proposition 3.1 (J. Algebra 555, 2020); field: mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- The `Scope:` line is the previous report's, written again because the change since the head it read adds no section, target or source; the venues and the openai/math declarations it names were not opened in this round.
- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 are held as uncertified; the added sections cite none of them.
- LocalFieldsRamificationPartII §§5.1, 5.3, 5.7 and DerivedDeRhamCohomology §§0.23, 0.27 were read only for what §§2.7 and 8.5 use; those folders have reviews of their own. DerivedDeRhamCohomology §0.27 refers to a section on p-bases of local rings; §8.5 uses only its clause (f), whose route does not depend on that section.

## Source issues

- none

## For the human reviewers

- none
