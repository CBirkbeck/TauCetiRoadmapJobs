# Review of DefectOfValuedFields (pull request #9181 at 280cdfa)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 127 changed lines since `2f47a83`. The change adds two supplier sections, §2.7 (valuation p-bases) and §8.5 (valuation p-bases of function fields), and their two Lean theorems. Every added statement, Check and Lean signature was recomputed and holds. There is one finding (P2), on a proof route: in the converse of route (b) of §2.7, dividing by `p`-th powers cannot turn monomials whose values lie in a coset other than `pΓ` into units. There are five small corrections: the other open pull request #9170 also adds a §8.5 to this roadmap, with the same definition and criteria; the roadmap's lists were not extended for the new suppliers and consumer; a supplier is missing from §2.7's *Needs:*; and one sentence of the description is wrong. There are three format notes, two of them on untouched text. Nothing is left for the human reviewers.

## R01 (P2) — In the converse of route (b) of §2.7, dividing by `p`-th powers does not make the monomials of one coset of `pΓ` into units unless that coset is `pΓ` itself

The converse is the step that bounds `m` above, so it is what makes "the largest `m` in (a)" of §2.7(b), and with it the "only if" of (c), follow from the route. As written, the step does not go through. Lines 631–633 say that the monomials "whose values lie in one coset of `pΓ` become, after division by a `p`-th power of that value, units with residues linearly independent over `κᵖ`". Dividing by a `p`-th power `dᵖ` adds `−p·v(d)` to a value, so the value stays in its coset, and it can reach `0` only when the coset is `pΓ`.

A concrete case: take `K = 𝔽_p(y, t)` with the `t`-adic valuation, trivial on `𝔽_p(y)`, so `Γ = ℤ` and `κ = 𝔽_p(y)`. By (b), the family `(t, y)` has valuation-independent p-monomials. The `p` monomials `t·yʲ` all have value `1`, which lies in the coset `1 + pℤ`. For every `d`, the value of `t·yʲ/dᵖ` is `1 − p·v(d) ≠ 0`. The step works once a fixed member of the coset is divided out as well: `t·yʲ/t = yʲ` are units with residues `1, ȳ, …, ȳ^(p−1)` independent over `κᵖ`.

Smallest repair: "…those whose values lie in one coset of `pΓ` become, after division by one of them and by suitable `p`-th powers, units with residues linearly independent over `κᵖ`; so each coset holds at most `[κ : κᵖ]` of them."

## C01 — The open pull request #9170 also adds a §8.5 to this roadmap: the second to merge renumbers its addition and its citations

At its head `09aa2c4`, #9170 (ResolutionInPositiveCharacteristicPartIII) appends "8.5 Valuation p-bases of function fields over a perfect field" after §8.4, and it appends declarations after the closing `end` of `Suggested.lean`. This pull request does the same with its own §8.5 and its two theorems, so the two heads conflict in both files. The second to merge renumbers its addition and its citations. Here those citations are this README's own §8.5 and ResolutionInPositiveCharacteristicPartII's lines 35 and 826.

## C02 — §2.7's definition and clause (c), and §8.5(b), restate what #9170 adds to this roadmap as §8.5, and the description orders #9170 first

#9170's §8.5 defines a valuation p-basis, with the same valuation condition and the Lean predicate `IsValuationPBasis`. It also states:
- the criterion "a valuation p-basis exists exactly when `[K : Kᵖ] = (Γ_K : pΓ_K)·[κ_K : κ_Kᵖ]`, that is, exactly when `K` is inseparably defectless";
- the choice of entries in any subring with fraction field `K` (its (c));
- over a perfect `k`, the equivalence of a valuation p-basis with the absence of transcendence defect, with the count `trdeg` (its (b)).

These are §2.7's definition and (c), and §8.5(b) here. ResolutionInPositiveCharacteristicPartIII, at that head, gives #9170's §8.5 the ownership of valuation p-bases "for this roadmap and its consumers alike", ResolutionInPositiveCharacteristicPartII included. The merge-order paragraph of this pull request puts #9170 first. If both merged as they stand, this roadmap would define valuation p-bases twice and state the function-field criterion twice.

When this pull request is rebased on #9170, §2.7 would keep what #9170's §8.5 does not state (clause (a) on symbols, the standard family of (b), and (d) on composites) and cite §8.5 for the definition and the criterion. The function-field section would keep its clause (a), the `gr_v` criterion, and the equivalence with inseparable defectlessness. The other way round also works: #9170 cites this pull request's sections, with the order reversed.

## C03 — The new sections bring in a supplier and a consumer that the roadmap's lists do not name

§§2.7 and 8.5 use the following:
- DerivedDeRhamCohomology §§0.23 and 0.27, a roadmap that `## Exact supplier contracts` does not name at all;
- LocalFieldsRamificationPartII §5.7, which is not among the sections listed under that roadmap (line 2026);
- Tau Ceti `TauCeti.IsPBasis`, which is not under "From Tau Ceti" (line 2003);
- PadicDifferentialEquationsAndRigidCohomology §RD.0.48, as a comparison, which is not under "Comparisons only" (line 2071).

The Dependencies of Layer 2 (lines 662–668) and of Layer 8 (lines 1659–1663) leave out the same sections. `## Downstream consumers` does not name ResolutionInPositiveCharacteristicPartII, which uses §2.7.

A reader of the lists cannot see that the roadmap now rests on DerivedDeRhamCohomology. One entry in each list, naming the sections, would repair this. The rules for supplier additions allow exactly such lines.

## C04 — Route (d) of §2.7 uses composite valuations with a convex kernel, but §2.7's *Needs:* does not cite their supplier

Route (d) uses three facts:
- a composite `V = W ∘ V̄`;
- that the value group of `V̄` is convex in that of `V`, with quotient `Γ_W` (lines 637–641);
- that the residue of a `W`-unit carries its `V`-value.

These are LocalFieldsRamificationPartII §5.1, the exact sequence `0 → Γ_R → Γ_{V∘R} → Γ_V → 0` with convex kernel. §1.5 and §2.3 of this README cite it for the same purpose. §2.7's *Needs:* (lines 643–644) lists LocalFieldsRamificationPartII §5.7 only. §5.7 does not rest on §5.1, so §2.7 can be scheduled before §5.1 is done. Adding "LocalFieldsRamificationPartII §5.1" to the line repairs this.

## C05 — The description says nothing else in the supplier folders changes, but this folder's `Suggested.lean` gains two theorems and an import

The sentence "(new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)" leaves out `exists_valuation_pBasis_iff_isInseparablyDefectlessField` and `isWithoutTranscendenceDefect_iff_isInseparablyDefectlessField`. It also leaves out the new `import TauCeti.FieldTheory.Frobenius.PBasis`. All three are added to `TauCetiRoadmap/DefectOfValuedFields/Suggested.lean`. Would read: "new sections at the end of a layer, with their declarations appended to `Suggested.lean`, cited from this roadmap; nothing else in those folders changes".

## N01 — §2.7's comparison with PadicDifferentialEquationsAndRigidCohomology §RD.0.48 is not on its *Needs:* line

§0.3 lists its comparison with §RD.0.47 on its *Needs:* line, marked "(the comparison only)". The same could be done for §RD.0.48 in §2.7.

## N02 — Untouched text: in §5.6, the Checks under "Checks for §3.3." point at their old place

At lines 1120–1133, "the second assertion of the second bullet" reads as a bullet of §5.6, and "§5.6, Checks" points at the section the Check stands in. "§3.3's second bullet" and "a later Check of this section" would be unambiguous. For a separate pull request.

## N03 — Untouched text: both Checks of §1.5 have residual defect `1`, so they do not tell `d = d′·d̄` from `d = d′`

At lines 383–386, a Check that separates the two would use `k₀` henselian with an immediate Artin–Schreier defect extension `k₀(ϑ)` of degree `p`, `K = k₀((π))` with the composite valuation, and `L = K(ϑ)`. Then `d′ = 1`, `d̄ = p` and `d = p`. For a separate pull request.

## Previous findings

The previous report reviewed this folder at the head `c1192f0` of #9170, a different pull request whose text this head does not carry.
- Its R01, on #9170's p-degree bound for `κ_K`: does not arise here. The corresponding step of §8.5's route cites DerivedDeRhamCohomology §0.27(f), and §0.27(f) states `p-rank(K) ≤ p-rank(k) + trdeg(K/k)` for every `K ⊇ k`.
- Its C02, N01 and N02: concern #9170's wording, and do not apply here.
- Its C03 (restating Tau Ceti's p-basis predicate): does not arise. This head's Lean uses `TauCeti.IsPBasis` directly.
- Its C01 (the two §8.5s): stands, and is C01 and C02 here.
- Its C04 (the description's sentence): has the same wording here and is C05.
- Its N03 and N04, on untouched text: not repaired, the text being unchanged, and are N02 and N03 here.

## Verified sound

| Statement | Instances tried | README side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §2.7 definition | `𝔽_p(t)` `t`-adic: `(t)`, `(1+t)`; family `(0)` | `(t)` valuation p-basis; `(1+t)` p-basis, not one | `p·v(c)+e` distinct mod `p`; `c₀=−1,c₁=1`: `v(t)=1>0`; `(0)` satisfies formula vacuously | holds; zero entries excluded by "nonzero" in (a) | none |
| §2.7(a) ⇔ | `𝔽_p(t)` `t`-adic; trivial valuation | indep. monomials ⇔ p-indep. symbols | `gr=𝔽_p[τ,τ⁻¹]`, `1,…,τ^(p−1)` indep. over `𝔽_p[τ^±p]`; `sym(1+t)=1` p-dependent; units: residue `t` p-indep. in `𝔽_p(t)` | holds | none |
| §2.7(b) | lex `𝔽_p(s,t)`; `𝔽_p(t,s)` (Conventions) | `p^(ρ+τ)` indep. monomials; max `m ≤ n` | `ρ=2,τ=0`: `p²` cosets `(i,j)+pΓ`; `ρ=1,τ=0`: `m=1<n=2` | holds | none |
| §2.7(b) route, converse | `𝔽_p(y,t)` `t`-adic, family `(t,y)` | monomials of one coset become units after dividing by `p`-th powers | `v(t·yʲ/dᵖ)=1−p·v(d)≠0`; dividing by `t` gives units `yʲ` | false as written | R01 |
| §2.7(c) | `𝔽_p(t)`; `𝔽_p(t,s)`; subring `𝔽_p[1/t]` | exists ⇔ `[K:Kᵖ]=(Γ:pΓ)[κ:κᵖ]`; entries in `A` | `p=p·1`; `p²≠p·1`; `t·(1/t)^p=t^(1−p)∈A`, value `≡1` mod `p` | holds | none |
| §2.7(d) | lex `𝔽_p(s,t)`, `W` `s`-adic on `𝔽_p(t)(s)`, `V̄` `t`-adic; `p=2`, entry `s²` | `(s,t)` indep. for `V` | `Γ_W=ℤ` free on `w(s)=1`; `t̄` indep. for `V̄`; `s²∈Kᵖ` shows freeness is needed | holds | C04 |
| §2.7 Checks 1–3 | as written | `p=[ℤ:pℤ]·1`; `p²>p`; lex basis | recomputed: `1+t−1=t`; `Γ=ℤ,κ=𝔽_p` for `𝔽_p(t,s)`; `Γ/pΓ=(ℤ/p)²`, `κ` perfect | hold | none |
| §8.5(a) | `𝔽_p(t)` `t`-adic; `𝔽_p(t,s)`; `ℚ(t,e^t)` | no defect ⇔ `trdeg gr = trdeg` | `1=1+0`; `1+0<2`; `1<2` | holds (via LocalFieldsRamificationPartII §5.7(c)) | none |
| §8.5(b) | lex `𝔽_p(s,t)`; `𝔽_p(t,s)`; `Γ=ℤ[1/p]`, `ℤ²` | three-way equivalence; count; separating basis | `2=2+0`, `p²=p²·1`, basis `(s,t)`, 2 members; `p<p²`, defect 1; `(Γ:pΓ)=1≤p`, `p²≤p²` | holds | none |
| §8.5 Checks 1–3 | as written; imperfect `k=𝔽_p(u)`, `F=k(t)` | no basis; `t`; trivial "Gauss" `x`; 2 members vs `trdeg 1` | `[F:Fᵖ]=p²=p·p`, basis `(t,u)`, `1=1+0` | hold | none |
| Lean `exists_valuation_pBasis_iff_isInseparablyDefectlessField` | `n=0`; `V=⊤`; perfect `K` | as §2.7(c) | `n=0` valuation clause proved by `simp`, LHS ⇔ `K` perfect ⇔ RHS; `V=⊤`: any p-basis; `simp` on goal fails | holds | none |
| Lean `isWithoutTranscendenceDefect_iff_isInseparablyDefectlessField` | `F=k`; char `0` excluded by `CharP F p` | as §8.5(b) | `0=0+0`, `F` perfect so RHS true; `simp` makes no progress | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | LocalFieldsRamificationPartII §5.7 | yes, at this head (bold label at line 1385, added by this pull request) | yes: (a) graded domain, `sym` multiplicative, homogeneous elements are symbols, degree `0` is `κ`, pieces are lines | used in (a) |
| 2.7 | DerivedDeRhamCohomology §0.23 | yes, on main (line 296) | yes: finite p-basis of a field | the definition |
| 2.7 (route (d)) | LocalFieldsRamificationPartII §5.1 | yes, on main (line 1231) | yes: exact sequence with convex kernel | not cited (C04) |
| 2.7 (comparison) | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main (line 1461) | yes for finite sets in height one | not on *Needs:* (N01) |
| 8.5 | LocalFieldsRamificationPartII §5.3 | yes, on main (line 1285) | yes: `rr + trdeg ≤ trdeg` | used in (b) ⇐ |
| 8.5 | LocalFieldsRamificationPartII §5.7 | yes, at this head | yes: (c) `trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v` | used in (a) |
| 8.5 | DerivedDeRhamCohomology §0.27 | yes, at this head (line 409, added by this pull request) | yes: (f) p-rank bound for all `K ⊇ k`, equality when finitely generated, p-basis ⇔ separating transcendence basis over perfect `k` | used in (b) |

Downstream use: ResolutionInPositiveCharacteristicPartII 3.3, 5 clauses: log valuation `m` trivial on `k` → §2.7's valued field for `−m`; orthogonal nonzero tuple → valuation-independent p-monomials, §2.7 definition (with ResolutionInPositiveCharacteristicPartIII §2.1); p-independent principal symbols → §2.7(a); `gr_m K` a domain of characteristic `p` with `k` in degree `0` → LocalFieldsRamificationPartII §5.7(a); algebraic independence over perfect `k` → DerivedDeRhamCohomology §0.27(a).

- Seeded sample: none of its fifteen targets lies in the changed text or in text the change affects. The locators §2.7 rests on through §§0.3, 2.5 and 8.1 were opened instead: K10a Theorem 3.5 (printed p. 27); BCK Proposition 3.1 (pp. 12–13) and Definition 1.1 (p. 1); K10b Theorem 1.1 and Corollary 2.6. The added sections cite no source, and the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.IsPBasis` and `TauCeti.isPBasis_iff_fintype` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`), and `TauCeti.IsPIndependent` (`PIndependent.lean`).
- Lean: `Suggested.lean` elaborates with 17 `sorry` warnings and no other message. `#check @` of both new declarations matches the README (§2.7(c), §8.5(b)), with every binder explicit and none lost. `simp` probes on both statements fail; the `n = 0` case of the valuation clause closes by `simp`.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 152 roadmaps, 791 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`.
- The change: 127 inserted lines and no deleted line. §2.7 ends Layer 2 and §8.5 ends Layer 8, each before its Examples. Neither carries a record line, gap wording, HTML or hidden characters. No list line is added and no existing unit's fingerprint changes. `metadata.toml` (`core = true`) is unchanged.
- Cross-roadmap citations resolved: 7 (the table above), together with #9170's head `09aa2c4` (its §8.5 and ResolutionInPositiveCharacteristicPartIII lines 341–427, 1045) and ResolutionInPositiveCharacteristicPartII lines 34–35, 222–246 and 822–826 at this head.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII (this head and #9170's head), LocalUniformization (main), GaloisCharacterizationOfPadicallyClosedFields (main) and PadicDifferentialEquationsAndRigidCohomology §RD.0.48 (main). Ownership of each shared object:
- Valuation p-bases in height one: owned by §RD.0.48, and compared here.
- The graded ring of a valuation: owned by LocalFieldsRamificationPartII §5.7. LocalUniformization §1.1's graded ring is that of a local ring, a different object.
- Valuation p-bases of arbitrary height and the function-field criterion: added to this roadmap twice, by §§2.7 and 8.5 here and by #9170's §8.5 (C02).
- GaloisCharacterizationOfPadicallyClosedFields: shares nothing.

Source independence: changed passages only. Six passages were compared with four texts: the §2.7 definition with BCK Definition 1.1; §2.7(c) with K10a Theorem 3.5; route (b) with the proof of BCK Proposition 3.1; route (b) of §8.5 with K10b Corollary 2.6; §8.5(b) and the Lean docstrings with the module docstring of openai/math `OrthogonalPBasis.lean`. Nothing is shared beyond formulas. Largest share: K10a, 75 of 328 source-key mentions; the added sections cite no source. No layer was added, removed or reordered, so the contents were not compared.

Research link: §2.7(c) restates Delon's criterion for inseparably defectless fields of finite `p`-degree (K10a Theorem 3.5, 2010) through valuation bases (BCK Proposition 3.1, 2020). §8.5(b) links it with the Abhyankar condition, which K10b (2010) and KK05 use for local uniformization. ResolutionInPositiveCharacteristicPartII uses §2.7 toward resolution in positive characteristic. This rests on the README's summary, §§2.5 and 8.1, and the consumer's README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §8.5(b)'s "only if" and count, carried by openai/math `OrthogonalPBasis.lean` (`OrthogonalPMonomials.isAbhyankar`, `IsAbhyankar.exists_orthogonal_pBasis`); §2.7(c) is K10a Theorem 3.5 (Illinois J. Math. 54, 2010) with BCK Proposition 3.1 (J. Algebra 555, 2020); field: mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- The venues on the `Scope:` line are taken from the README's references and were not opened at the publishers. I found no refereed statement of §8.5(b)'s "only if" in the cached Kuhlmann texts (K10a, K10b, K11, K16, KK05, KK09, KN).
- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 are held as uncertified; the added sections cite none of them.
- The other four folders of the pull request have reviews of their own. LocalFieldsRamificationPartII §§5.1, 5.3, 5.7 and DerivedDeRhamCohomology §§0.23, 0.27 were read only where §§2.7 and 8.5 rely on them. DerivedDeRhamCohomology §0.27 refers to a section on p-bases of local rings that is not at this head; §8.5 uses only its clause (f), which does not depend on that section.

## Source issues

- none

## For the human reviewers

- none
