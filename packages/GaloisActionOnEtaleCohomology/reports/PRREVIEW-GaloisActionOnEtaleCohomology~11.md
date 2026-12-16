# Review of GaloisActionOnEtaleCohomology (pull request #6716 at 20775ea)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `4600424`. I checked every changed passage. The new theorem in §4.4, *Finiteness without an algebraic presentation*, replaces the inherited gap. Its hypotheses match huber2007, Corollary 5.6 (printed page 996), and no other roadmap owns it. The §3.1 paragraph on the topology agrees with ClassicalAdicEtaleCohomology §1.11 at this head. The rewritten description of PadicPeriodRings §§1.1 and 2.1 agrees with that roadmap on `main`. This repairs both small corrections of the previous review. Accepted, with no findings. Two small corrections (where the new theorem sits, and its missing route) and three format notes remain, none blocking. Nothing is left for a human to decide.

## C01 — The new finiteness theorem is a general theorem of ClassicalAdicEtaleCohomology's Layer 11, stated in a consumer

The theorem's last sentence says it "belongs with it in Layer 11 of that roadmap" (§4.4, line 449). Meanwhile the Scope (line 503) lists it as owned here. A later roadmap that needs Huber's finiteness for rigid spaces would therefore have to cite a roadmap about Galois actions, or would look in ClassicalAdicEtaleCohomology Layer 11 and not find it. No other roadmap, on `main` or in the open pull requests, states huber2007 Corollary 5.6, so this roadmap is its only owner and nothing is duplicated. ClassicalAdicEtaleCohomology is on `main`, and this pull request already edits it. The theorem could go there unchanged as §11.4, the next free id after §11.3. It would then be cited from (d), from the Needs line of §4.4, from Layer 4's Dependencies and from the §11 contract, and the ownership clause would leave the Scope. If the author prefers to keep it here, the text is already consistent and nothing needs to change.

## C02 — The new theorem has no route, and §4.4's shared Needs line does not show what it rests on

This is the heaviest target in Layer 4, yet an implementer learns only the locator. The Needs line it shares with §4.4 lists, for it, only ClassicalAdicEtaleCohomology §§1.1 and 1.4. Huber's proof (huber2007, proof of Corollary 5.6, pp. 996–997) does three things:
- it takes a formal model of `Z` of finite type over `Spf 𝒪_C`;
- it applies Corollary 5.5, which says that `Rλ_*` of a constructible sheaf is constructible on the formal model's étale site; that corollary rests on the paper's Theorem 5.1;
- it concludes with Deligne's finiteness theorem for constructible sheaves on schemes of finite type over a separably closed field (SGA 4½, [Th. finitude] 1.10).

One sentence naming this route, and a Needs line of the theorem's own, would let a reader see what is still to be planned inside the target. Its inputs could be ClassicalAdicEtaleCohomology §4.1, for the specialisation morphism of a formal scheme of type (S), and EtaleCohomologyFoundations §F.3, which states the scheme finiteness for finite coefficient rings. Corollary 5.5 itself is in no roadmap.

## N01 — §§1.1, 1.2 and the contracts cite AdicSpacesPartIV "R4 (*proetale-site-functoriality*)" by layer

This pull request adds §§R4.4a, R4.4b and R4.10 to that layer. In the other roadmaps it edits, it narrows the same citation to §R4.3, where the label sits. "AdicSpacesPartIV §R4.3 (*proetale-site-functoriality*)" at lines 103, 105, 126, 135, 144, 191, 508 and 555 would say which section is meant.

## N02 — The changed bullet (d) of §4.4 (line 447) still cites "hansenzavyalov2023, line 1708"

The text has no line numbers. That place is the proof of Theorem 3.3.2, printed page 39, so "(hansenzavyalov2023, proof of Theorem 3.3.2, page 39)" would locate it.

## N03 — Untouched text: about 38 further locators carry line numbers that a reader cannot resolve

Examples are "page 39, line 1706" in §3.1 and "page 143, line 5110" in §4.4 (a). The theorem number with the printed page already locates each one.

## Previous findings

The previous review had no findings (R).

- C01 (PadicPeriodRings §§1.1, 2.1 misdescribed): repaired. Line 498 now reads "Two narrower forms … PadicPeriodRings §1.1 is the complete discretely valued mixed-characteristic case with perfect residue field (*PadicFieldCompletion*) … its §2.1 compares that completion with Mathlib's `ℂ_p`", and the contract at line 584 matches it.
- C02 (inherited gap `gap:proper-rigid-finiteness`): repaired. The theorem is stated at line 449. The gap token is gone from the Needs line of §4.4, from Layer 4's Dependencies and from the contract, and no "must provide" line remains.
- N01 (AdicSpacesPartIV cited by layer): not repaired; it is N01 here.
- N02 (line numbers in locators): not repaired; it is N02 here for the changed line and N03 for the rest.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| New §4.4 theorem against huber2007 Cor. 5.6 | hypotheses side by side | Huber: `k` alg. closed, `A` noetherian torsion, torsion prime to residue char., `X` qs of finite type, `F ∈ C(X,L) ⊇` constructible, `L = X`. README: same; `nB = 0` with `n ∈ 𝒪_C^×` ⇔ `p ∤ n` | match | none |
| New theorem, degenerate cases | `Z = ∅`; `B = 0` (`n = 1`); `Z = Spa(C,𝒪_C)`, `F` = f.g. `M` | all `H^q = 0`; all `0`; `H⁰ = M`, `H^{q>0} = 0` | holds | none |
| New theorem, closed disc | `F = ℤ/n`, `p ∤ n` | `H⁰ = ℤ/n`, `H^{q>0} = 0` (CAEC §10.4): finitely generated, finite | holds | none |
| New theorem, negative controls | `n = p`, `char C = 0`, disc; `Z = ⊔_m` points; `B = 𝔽_ℓ[t]` | `H¹(ℤ/p)` infinite (§4.3 Check), excluded as `p ∉ 𝒪_C^×`; `H⁰ = ∏ℤ/ℓ` infinite, excluded by qc; `H⁰ = B`, f.g., infinite | each hypothesis needed; "finitely generated" right | none |
| §4.4 (d), changed clause | `Z = X_C`, `B = F = ℤ/ℓ`, `ℓ ∈ 𝒪_K^×` | `X_C` qcqs, finite type over `Spa(C,𝒪_C)`; `ℓ ∈ 𝒪_C^×`; constant `ℤ/ℓ` constructible (one stratum) ⇒ all `H^i(X_C,ℤ/ℓ)` finite, so §4.3 (a), (b) hold | holds | none |
| §3.1 new paragraph, qc case | `X_C` qc, `lim¹ = 0` | `H_cont ≅ lim_n H^i(X_C,ℤ/ℓ^n(j))`; (ii) for qc = initial topology of the projections = inverse-limit topology | homeomorphism | none |
| §3.1, "strictly coarser" | `X = ⊔_m Spa(K,𝒪_K)`, `i = j = 0` | (ii) kernels `{x : x_m ∈ ℓ^nℤ_ℓ, m ≤ M}`: product; inverse-limit kernels `ℓ^n∏ℤ_ℓ`: `ℓ`-adic; `ℓ∏ℤ_ℓ` not product-open | holds; agrees with CAEC §1.11 Check | none |
| Scope bullet and contract: PadicPeriodRings §§1.1, 2.1 | `main`'s Conventions, §1.1, §2.1 | §1.1: *PadicFieldCompletion*, char-0 complete DVF, perfect residue field, `completedGaloisAction` specialisation; §2.1: functoriality, comparison with `ℂ_p`; `K = 𝔽_p((t))` outside both | agrees; narrower than §0.2 | none |
| Contract §1.4, added clause | CAEC §1.4 at head | constructible `Λ`-sheaves, `Λ` noetherian, locally noetherian analytic `X`, affinoid-local stratifications | agrees | none |
| Contract §1.11 bullet | CAEC §1.11 at head; `X` a point | (i) `Rlim_m RΓ`; (ii) via qc opens, `U = X` enough for qc `X`; point: kernels `ℓ^mℤ_ℓ` both ways | agrees | none |
| Needs/Dependencies | §3.1 vs Layer 3; §4.4 vs Layer 4 | CAEC §§1.3, 1.4, 1.11 in both; §4.4's CAEC §§1.1, 1.4, 8.4, 9.7, 10.4, 11.1, 11.2 all in Layer 4; no gap token | consistent | none |
| Headline `exists_galois_continuousAut_equiv` (unchanged) | `K` alg. closed; `K = ℚ_p` | `G_K = {1}`, both sides `{id}`; `σ(√p) = −√p` extends to a non-identity isometry | holds; one `sorry` warning | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 (new paragraph) | ClassicalAdicEtaleCohomology §1.11 (i), (ii) | yes, at this head (added by this pull request) | yes: `RΓ_cont = Rlim_m RΓ`, topology via qc opens, `U = X` for qc `X` | twist condition `ℓ ∈ 𝒪(X)^×` for `j ≠ 0` is covered by `ℓ ≠ char K` |
| §3.1 Needs; Layer 3 Dependencies | ClassicalAdicEtaleCohomology §§1.3, 1.4, 1.11 | yes | yes | — |
| §3.1 (continuous group; Milnor bullet; Needs) | EnhancedDerivedSheaves §0.3 (*ClassicalDerived.inverseLimits*) | yes, on `main` (§0.3 *Tensor, internal Hom and derived limits*) | yes: `Rlim`, module comparison, Milnor sequence `0→lim¹H^{r−1}→H^r(Rlim)→lim H^r→0`, compatible group actions | tower `RΓ(X_C, ℤ/ℓ^n(j))` is the point-site case |
| §4.4 (d) (changed clause) | the §4.4 theorem; ClassicalAdicEtaleCohomology §11.1 | yes (line 449; CAEC §11.1 at head) | yes: §11.1 states the locally algebraically finite-type case over separably closed complete `k` | — |
| New §4.4 theorem | ClassicalAdicEtaleCohomology §1.4 | yes | yes: Huber's constructibility for noetherian `Λ` on locally noetherian analytic spaces | `Z` lft over `Spa(C,𝒪_C)` is locally noetherian |
| New §4.4 theorem | ClassicalAdicEtaleCohomology §§1.1, 11.1 | yes | yes: `H^q`; the special case it generalises | — |
| §4.4 (b); Needs | AInfCohomology §AI.3.1 (*Primitive mod-p comparison and finiteness*) | yes, on `main` (bold label inside §AI.3.1) | yes: `X` proper smooth over complete alg. closed `C ⊇ ℚ_p`, `𝔽_p`-local `L`: `H^i` finite, zero for `i > 2 dim X` | `L = ℤ/p` gives §4.3 (a), (d) at `ℓ = p` |
| §4.4 (c); Needs | EtaleCohomologyFoundations §§F.3.0, F.3 (`VanishingCycles.etaleCohomologicalDimension`, `VanishingCycles.etaleFiniteness`) | yes, on `main` | yes: finite type over separably closed `k`, torsion invertible: `H^q = 0`, `q > 2 dim`; proper: `H^i` finite over finite `Λ` | used for `Y_{K̄}`, `ℓ ≠ char K` |
| §4.4 (c), `ℓ = char K`; Needs | SchemeAndStackFoundations §§2.6, 2.10, 2.11 | yes, on `main` | yes: §2.6 coherent `H^q` finite for proper over noetherian base; §2.10 `H^q(X_Zar, F) = H^q(X_ét, F^a)`; §2.11 Artin–Schreier sequence | together give `H^q(Y_{K̄}, 𝔽_p)` as the `F = 1` kernel |
| Scope; PadicPeriodRings contract | PadicPeriodRings §§1.1, 2.1 | yes, on `main` | yes | `completedGaloisAction` is declared in PadicPeriodRings `Suggested.lean` |
| Import list; contracts | ClassicalAdicEtaleCohomology §§1.4, 1.11 | yes | yes | — |

- Source locators checked against the text: huber2007 Corollary 5.6 and the standing hypotheses of §5 (printed pages 994–997); hansenzavyalov2023 proof of Theorem 3.3.2 (page 39, line 1708). The seeded sample falls in the changed passages only at §3.1 (its new paragraph cites no source) and §4.4 (d) and the new theorem; the other sampled targets lie in untouched text.
- Library declarations opened at the pin: none new (the diff names none); `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §§1.1, 1.3, 1.4, 1.11, 10.4, 11.1, 11.2 (head); PadicPeriodRings §§1.1, 2.1 and Suggested.lean (`main` c37ec46); AdicSpacesPartIV §R4.3 (head); EtaleCohomologyFoundations §F.3 (`main`).
- Automatic checks: all passed; the bare `import Mathlib` note gets no remark. Elaboration of `Suggested.lean`: one `sorry` warning (line 120), nothing else; the 3 elaborated signatures are unchanged.
- Dependency check: `depcheck: 38 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: 5 layers at the merge base and at the head; no heading, item or Lean declaration removed; the removed lines are the gap contract, a reference to Corollary 5.4 and the old PadicPeriodRings description. No path changes outside the pull request's ten folders. This folder's README is identical to the one at #6292's head, as the description says.
- Pull request text: the sentence on this folder (§4.4 states Huber's finiteness theorem, replaces `gap:proper-rigid-finiteness` and cites only ClassicalAdicEtaleCohomology) and "GaloisActionOnEtaleCohomology §3.1 (1.11)" agree with the head. No section, headline or supplier is removed.
- Downstream use: not rerun (review of the change; no headline altered).

Overlap check: read ClassicalAdicEtaleCohomology (this head and `main`), EtaleCohomologyFoundations, DiamondEtaleCohomology. Two objects are shared. The continuous `ℓ`-adic cohomology of `X_C` has its group and topology owned by ClassicalAdicEtaleCohomology §1.11 and its Galois action by §3.1 here. Finiteness for qcqs spaces is owned by ClassicalAdicEtaleCohomology §11.1 with an algebraic presentation, and by §4.4 here without one. Each roadmap names the other's part. No roadmap, on `main` or open, cites huber2007 or states its Corollary 5.6. Both open pull requests that change this folder (#5417, #6292) merge cleanly with it; #6292 carries the same text.

Source independence: changed passages only. I compared 3 passages with 2 sources: the new theorem with huber2007 Cor. 5.6 and §5; the (d) clause with hansenzavyalov2023 Thm. 3.3.2; the §3.1 paragraph restates a roadmap section, not a source. They share only forced terms such as "noetherian torsion ring". Largest share stacks03N1, 15 of 68 locators. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 3–4 give the `ℓ`-adic groups of qcqs rigid spaces their Galois action and finiteness; Hansen–Zavyalov 2023 (Theorems 3.3.1–3.3.2) study the inertia action on these groups, and §4.4 (d) now rests on Huber 2007, Corollary 5.6, for their finiteness. This rests on the README (§§3.1, 4.4) and on hansenzavyalov2023 page 39 and huber2007 page 996 as read.

## Not verifiable

- huber1996 (Proposition 6.1.1, Corollary 2.8.3 in §4.4 (d)), huber1994, sga4half, serreGC1997: settled as uncertified; the changed clause cites huber1996 only through ClassicalAdicEtaleCohomology §§11.1–11.2.

## Source issues

- **Misprint** in huber2007 at Theorem 5.2, printed page 994: the source writes "pseodo-adic" for the induced morphism; it should be "pseudo-adic"; affects nothing.
- **Misprint** in huber2007 at proof of Lemma 5.3, printed page 995: the source writes "we my assume"; it should be "we may assume"; affects nothing.

## For the human reviewers

- none
