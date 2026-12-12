# Review of InertAnticyclotomicCMMainConjecture (pull request #5277 at e299e1e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 32 lines changed since `7dd32de`, and a check of the pull request's title and description against this head. The change closes the three supplier gaps the last review listed: Wiles reciprocity for every local unit is now AnticyclotomicLocalUnits §4.6, restriction of scalars along R/O is PadicMeasuresIwasawaAlgebras §4.8 (both added by this pull request), and the multiplicity at a character prime is two theorems of the pinned Tau Ceti; each states what §§2.2, 4.6 and 5.5 use, and the README declares no gap any more. The title and description agree with the head for this folder. There is no finding and no small correction; three format notes, none blocking. For the human reviewers: Brumer's paper is cited by locator only.

## N01 — Untouched text: README Summary, line 3, says the roadmap is "following" two papers

The sentence ending "following Burungale, Kobayashi and Ota (BKO21) and Agboola and Howard (AHII05)" presents sources as the plan, while the layers are arranged as neither paper is. "The results are those of …" would say what is meant.

## N02 — Untouched text: the route of §3.4, line 423, is one paragraph of about 1,100 words

It runs six separate arguments together. Paragraph breaks at those points would let an implementer find the step a later section cites.

## N03 — SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856

This roadmap does not cite that section; for the record of the pull request: the second to merge renumbers its addition and its citations.

## Previous findings

- The previous review (at `7dd32de`) had no finding. Its small correction C01 (three inherited gaps) — repaired: §2.2 "*Needs:* … AnticyclotomicLocalUnits §§0.5, 1.4, 4.4, 4.6", §4.6 "PadicMeasuresIwasawaAlgebras §§4.6, 4.8", §5.5 names the two Tau Ceti theorems; no `gap:` token or "must provide" line remains.
- N01, N02 (format notes on untouched text) — not repaired, carried above.
- Its question (whether this roadmap's gaps were among the requests left for a later pass) — settled: the roadmap has no gap at this head, and the description names all four of its closures.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.2 route (line 286) through AnticyclotomicLocalUnits §4.6: Σ_g χ(g)·exp*(g·κ_n(x)) = δ_χ(x)·ω_F | p=5, π=−5, n=0, χ=1 | left π⁻¹·Tr δ_0(x) = (−1/5)(π−1)δ(x) = (6/5)δ(x); right δ_1(x) = (1−π⁻¹)δ(x) = (6/5)δ(x) (supplier §§1.3–1.4) | agree; matches §2.2's δ_1(ξ)=(1+p⁻¹)L(φ̄,1)/Ω |
| §4.6 of the supplier on U∞*, not only V∞* | x=(σ−1)y, σ generating Γ⁺ | δ_χ(x)=(χ(σ)⁻¹−1)δ_χ(y) by δ_χ(gx)=χ(g)⁻¹δ_χ(x); 0 when χ trivial on Γ⁺, (ζ⁻¹−1)δ_χ(y) otherwise | consistent with the descent used in §2.2 (χ of Γ⁻) |
| §4.6 character formula from the level formula | any n, χ | Σ_g χ(g)·g(π^(−n−1)δ_n(x))·ω_F is the definition of δ_χ(x)·ω_F in supplier §1.3; ω_F fixed by Galois | follows |
| §4.6 (line 558) through PadicMeasuresIwasawaAlgebras §4.8: char over O⟦T⟧ is (N(f)) | d=2, f=T | N(T)=T²; Λ_R/(T) ≅ R, free of rank 2 over O with T=0, char (T²) | agrees with the Check of §4.6, (T²) not (T) |
| §4.8, ramified case | O′=O[√ϖ], f=T−√ϖ | N(f)=(T−√ϖ)(T+√ϖ)=T²−ϖ; matrix of T on basis 1,√ϖ is ((0,ϖ),(1,0)), char. polynomial T²−ϖ | agree |
| §4.8, vertical prime | O′/O unramified of degree 2, f=ϖ | N(ϖ)=ϖ²; M ≅ (Λ_O/ϖ)², μ_O=2, μ_{O′}=1 | norm, not contraction; README's "(L_p) replaced by its norm" holds |
| §4.8 hypotheses against the use | R integers of finite L/Φ, O of Φ | R finitely generated torsion-free over the principal ideal domain O, so free of rank [L:Φ]; residue fields finite | "finite free extension" covered |
| §5.5 route (line 652): coefficient of P_ρ = ord_ρ of a generator | X=Λ/(T²), ρ=1 | ζ−1=0, P_ρ=(T), length of X at (T) is 2; F_X=T², root multiplicity at 0 is 2 | agree |
| §5.5, vertical module (negative control) | X=Λ/(ϖ), any ρ | divisor supported at (ϖ), coefficient at P_ρ is 0; F_X=1, μ=1, root multiplicity 0; generator ϖ·1 nonzero at ζ−1 | agree; the factor ϖ^μ contributes no vanishing |
| §5.5, ρ of order p | X=Λ/(Φ_p(1+T)) | P_ρ=(Φ_p(1+T)), coefficient 1; ζ−1 a simple root of Φ_p(1+T) (characteristic 0) | agree |
| §5.5, "unit does not vanish" | u∈R⟦T⟧ˣ at T=ζ−1 | \|ζ−1\|<1, u(ζ−1)≡u(0) mod the maximal ideal, a unit | order of a generator ϖ^μ·u·F_X equals root multiplicity of F_X |
| Tau Ceti contract (line 807) against the declarations | hypotheses read at the pin | `charDivisor_apply_eq_rootMultiplicity_sub_one`: complete DVR O, `CharZero K`, p in the maximal ideal, ζ^(p^n)=1, φ(X)=ζ−1, 𝔭=ker φ, M torsion; `charIdeal_eq_span_C_pow_mul_charPoly`: ϖ irreducible, M torsion | README's hypotheses are exactly these |

Untouched statements stand as in the previous review, of `7dd32de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 route and Needs (lines 286, 294) | AnticyclotomicLocalUnits §4.6 | yes, added by this pull request at the end of Layer 4 | yes: dual exponential π^(−n−1)δ_n(x)·ω_F and the χ-sum δ_χ(x)·ω_F for every x∈U∞*⊗_O R, no auxiliary field | the use applies it to ξ̃ of §2.1 |
| §2.2 Needs | AnticyclotomicLocalUnits §§0.5, 1.4, 4.4 | yes | yes: V∞*; δ_1=(1−π⁻¹)δ and descent; values at nontrivial ν | unchanged items |
| §2.2 Needs | NonordinaryCMSpecialValues §2.8 | yes | yes, as in the previous review | unchanged item |
| Layer 2 Dependencies (line 355) | AnticyclotomicLocalUnits §§0.5, 1.3, 1.4, 4.2, 4.4, 4.6, 8.4 | yes, all | yes | §4.3 dropped from the list; no section of Layer 2 names §4.3 in its Needs any more |
| §4.6 route and Needs (lines 558, 566) | PadicMeasuresIwasawaAlgebras §4.8 | yes, added by this pull request at the end of Layer 4 | yes: char over Λ_O of a torsion Λ_{O′}-module with char (f) is (N(f)), O arbitrary | covers O→R |
| §4.6 Needs | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes: base change along finite free O→O′ | unchanged item |
| Layer 4 Dependencies (line 574) | PadicMeasuresIwasawaAlgebras §§4.6, 4.8; IntegralIwasawaTheory §§2.2, 4.6 | yes | yes | the other items unchanged |
| Scope (lines 791, 794) | AnticyclotomicLocalUnits §§4.3, 4.6; PadicMeasuresIwasawaAlgebras §§1.7, 4.6, 4.8 | yes | yes | — |
| Contracts (lines 813, 815, 857) | AnticyclotomicLocalUnits §§4.3, 4.6, §1.3; NonordinaryCMSpecialValues §3.5; PadicMeasuresIwasawaAlgebras §4.8 | yes | yes: line 815 restates §4.6 with the same carriers and normalisation λ′(0)=1 | — |

- Changed lines: 32 in `README.md` (12 sentences in §§2.2, 4.6, 5.5, three Dependencies lines, Scope and three contracts); `Suggested.lean` unchanged; no heading, layer or item removed or renumbered against the merge base.
- Source locators checked: 3, in the sampled and changed §2.2 and its neighbours: BKO21 Proposition 3.3 (BKO21 line 475, printed p.953), §6.0.1 (line 823, p.961), Theorem 6.1 (line 881, p.962); equations (3.4)–(3.6) at lines 423–469. The other sampled targets lie in text the change neither touches nor affects.
- Library declarations opened at the pin: `TauCeti.Iwasawa.charDivisor_apply_eq_rootMultiplicity_sub_one` (TauCeti/RingTheory/Iwasawa/RootMultiplicity.lean), `TauCeti.Iwasawa.charIdeal_eq_span_C_pow_mul_charPoly` (TauCeti/RingTheory/Iwasawa/LambdaInvariant.lean); both exist with the hypotheses the README gives.
- Cross-roadmap citations resolved at this head: 20 (table above).
- Supplier order: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message. The file declares nothing (its docstring names four headlines as not statable and why), so there is nothing to probe for padding; no `set_option`, no sorry'd data. The automatic checks all passed; nothing changes outside the folders the pull request owns.
- The pull request's text: its statements about this folder agree with the head — new units AnticyclotomicLocalUnits §4.6, IntegralIwasawaTheory §4.6 and PadicMeasuresIwasawaAlgebras §4.8 for this roadmap; `gap:character-prime-multiplicity` closed by the two Tau Ceti theorems; four tokens removed from this README (4 at the merge base, 0 at the head). Counted over the pull request: 34 tokens removed in 8 consumer READMEs, which is the 30 of the title with the four of IntegralIwasawaTheoryPartII the description lists separately; 26 files changed, as "23 README files and three Lean files" says.
- Overlap check: read AnticyclotomicLocalUnits, ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues; Wiles reciprocity in dual-exponential form is owned by AnticyclotomicLocalUnits (§§4.3, 4.6) and cited here; nothing shared. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: the 12 changed sentences compared with 1 source (BKO21 pp.952–953, 961–962), none shared (they are citations of supplier sections and of library declarations, and a route in the roadmap's notation); BRU67 not read. No layer added, removed or reordered, so the arrangement was not compared again; the earlier full review counted BKO21 as the largest share, 33 of 96 locators, contents independent.

Research link: The headline targets are Theorems 6.1 and 6.2 of Burungale–Kobayashi–Ota (2021), resting on Agboola–Howard (2005, 2006), Rubin (1991) and Billot (1986); Brumer's 1967 theorem (Ax–Brumer) discharges Billot's Leopoldt hypothesis. Rests on the README's References and BIL86 p.353.

## Not verifiable

- BRU67 (Brumer 1967, pp.121–124): recorded as waived, not read; untouched by this change.
- Kato93, Chapter II, Theorem 2.1.7, cited by AnticyclotomicLocalUnits §4.6: recorded there as uncertified, not read. The section was checked against its own route and Checks and against BKO21 equations (3.4)–(3.6).

## Source issues

- none

## For the human reviewers

- Not tested: BRU67 is cited by locator only (waived). Leopoldt for abelian extensions of imaginary quadratic fields (README lines 503, 851) was checked against IntegralIwasawaTheory §4.6's argument, not Brumer's text.
- Licence, carried over from the earlier reviews: the cached BKO21 text, recorded as an institutional-repository copy, carries a publisher-archive download footer on each page.
