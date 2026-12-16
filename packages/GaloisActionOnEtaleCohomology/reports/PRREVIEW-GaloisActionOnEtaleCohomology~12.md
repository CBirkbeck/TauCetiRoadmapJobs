# Review of GaloisActionOnEtaleCohomology (pull request #6716 at 20775ea)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `4600424`. Every changed passage was checked: the theorem *Finiteness without an algebraic presentation* of §4.4 has the hypotheses of huber2007, Corollary 5.6 (printed page 996) and replaces the inherited gap; the new paragraph of §3.1 on the two topologies agrees with ClassicalAdicEtaleCohomology §1.11 at this head, and its example was recomputed; the rewritten account of PadicPeriodRings §§1.1 and 2.1 agrees with that roadmap on `main`. Accepted with no findings; two small corrections (where the new theorem lives, and its missing route) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The new finiteness theorem is a general theorem on adic spaces, stated in a roadmap about Galois actions

A later roadmap that needs finiteness for quasi-compact quasi-separated rigid spaces without an algebraic presentation would look in Layer 11 of ClassicalAdicEtaleCohomology, where §11.1 has the algebraic case, and not find it. The theorem itself says so in §4.4 (line 449): "the theorem belongs with it in Layer 11 of that roadmap", while the Scope (line 503) lists it as owned here. Nothing is duplicated: no roadmap on `main` or in an open pull request cites huber2007 or states its Corollary 5.6. ClassicalAdicEtaleCohomology is on `main` and this pull request already adds §1.11 to it, so the theorem could go there unchanged as §11.4 (the layer ends at §11.3), cited from (d), from the Needs line of §4.4, from Layer 4's Dependencies and from the §11 contract. If it stays here, the text is consistent as it stands.

## C02 — The new theorem names no route, and the Needs line it shares with §4.4 does not say what it rests on

An implementer learns only the locator of the heaviest statement in Layer 4. For it, the shared Needs line lists ClassicalAdicEtaleCohomology §§1.1 and 1.4 (cohomology and constructibility), which state the theorem but do not prove it. Huber's proof (huber2007, proof of Corollary 5.6, pages 996–997) has two inputs: Corollary 5.5, that the higher direct images of such a sheaf along the specialisation morphism from the generic fibre of a formal scheme locally of finite type over `Spf 𝒪_C` are constructible (this rests on the paper's Theorem 5.1), and Deligne's finiteness for constructible sheaves on schemes of finite type over a separably closed field (SGA 4½, [Th. finitude] 1.10). One sentence naming this route, and a Needs line of the theorem's own, would show what remains to be planned inside the target: the constructibility of the specialisation direct images is stated in no roadmap, and EtaleCohomologyFoundations §F.3 is where the scheme-side finiteness is cited.

## N01 — §§1.1, 1.2 and the contracts cite AdicSpacesPartIV "R4 (*proetale-site-functoriality*)" by layer

This pull request adds §§R4.4a, R4.4b and R4.10 to that layer and, in the other roadmaps it edits, narrows the same citation to its section. Naming the section at lines 103, 105, 126, 135, 144, 191, 508 and 555 would say which one is meant.

## N02 — The changed bullet (d) of §4.4 (line 447) still cites "hansenzavyalov2023, line 1708"

The published text has no line numbers. The place is the proof of Theorem 3.3.2, printed page 39: "(hansenzavyalov2023, proof of Theorem 3.3.2, page 39)" locates it.

## N03 — Untouched text: some forty further locators in the README carry line numbers a reader cannot resolve

For example "page 39, line 1706" in §3.1 and "page 143, line 5110" in §4.4 (a). The theorem number and printed page already locate each one.

## Previous findings

The previous review (same head) had no findings. Its remarks, as this head stands:

- Earlier C01 (PadicPeriodRings §§1.1, 2.1 misdescribed) and earlier C02 (the inherited gap): repaired at this head. Line 498 reads "PadicPeriodRings §1.1 is the complete discretely valued mixed-characteristic case with perfect residue field (*PadicFieldCompletion*)", matching `main`; no gap token and no "must provide" line remains in the README.
- Its C01 and C02 on the new theorem: not repaired; C01 and C02 here.
- Its N01–N03: not repaired; N01–N03 here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| New §4.4 theorem vs huber2007 Cor. 5.6 | hypotheses side by side | Huber: `k` alg. closed, `A` noetherian torsion, torsion prime to residue char., `X` quasi-separated of finite type, `F ∈ C(X)` ⊇ constructible (Def. 4.2), `L = X`. README: same | match | none |
| New theorem, degenerate | `Z = ∅`; `n = 1` (`B = 0`); `Z = Spa(C, 𝒪_C)`, `F` = f.g. `M` | `H^q = 0`; `0`; `H⁰ = M`, `H^{q>0} = 0` | holds | none |
| New theorem, negative controls | disc, `n = p`, `char C = 0`; `Z = ⊔_m` points; `B = 𝔽_ℓ[t]` at a point | `H¹(ℤ/p)` infinite, excluded (`p ∉ 𝒪_C^×`); `H⁰ = ∏ ℤ/ℓ` infinite, excluded (not qc); `H⁰ = B` f.g. but infinite | every hypothesis used; "finitely generated", not "finite", is right | none |
| "`n` invertible in `𝒪_C`" vs "prime to residue characteristic" | residue char `p > 0`; residue char 0 | `n ∈ 𝒪_C^×` ⇔ `p ∤ n`; every `n ≥ 1` a unit | equivalent | none |
| §4.4 (d), changed clause | `Z = X_C`, `B = F = ℤ/ℓ`, `ℓ ∈ 𝒪_K^×` | `X_C` qcqs, lft over `Spa(C, 𝒪_C)`; `ℓ ∈ 𝒪_C^×`; constant sheaf constructible ⇒ `H^i(X_C, ℤ/ℓ)` finite | holds | none |
| §3.1 new paragraph, qc case | `X_C` qc, `lim¹ = 0` | (ii) = initial topology of maps to discrete `H^i(X_C, ℤ/ℓ^n(j))`; `H_cont ≅ lim`; so (ii) = inverse-limit topology | homeomorphism | none |
| §3.1, "coarser, can be strictly coarser" | `X = ⊔_m Spa(K, 𝒪_K)`, `i = j = 0` | `lim¹ = 0` (surjective tower); (ii) kernels `{x_m ∈ ℓ^n ℤ_ℓ, m ≤ M}`: product topology; inverse-limit kernels `ℓ^n ∏ ℤ_ℓ`: `ℓ`-adic; `ℓ ∏ ℤ_ℓ` contains no `∏_{m>M} ℤ_ℓ` | strictly coarser; agrees with the second Check of §3.1 | none |
| Scope and contract: PadicPeriodRings §§1.1, 2.1 | `main` §1.1, §2.1; `K = 𝔽_p((t))` | §1.1 constructs *PadicFieldCompletion* with jointly continuous action, `completedGaloisAction` its `ℂ_p` specialisation; §2.1 compares with Mathlib's `ℂ_p`; equal characteristic outside both | agrees; "two narrower forms" right | none |
| Contract bullets §1.4, §1.11 | ClassicalAdicEtaleCohomology at head | §1.4 titled "Finite local systems, constructibility and twists"; §1.11 (i) `Rlim_m RΓ`, (ii) qc opens, `U = X` suffices for qc `X` | agree | none |
| Headline `exists_galois_continuousAut_equiv` (unchanged) | `K` alg. closed; `K = ℚ_3`, `σ(√3) = −√3` | `G_K = 1`, one automorphism; `σ̂ ≠ id`, isometric | holds; file unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 (new paragraph, Needs) | ClassicalAdicEtaleCohomology §1.11 | yes, at this head (added by this pull request) | yes: (i) the continuous group, (ii) its topology through quasi-compact opens, the non-quasi-compact Check | `X_C` is locally strongly sheafy; twist needs `ℓ` invertible, given by `ℓ ≠ char K` |
| §3.1 Needs; Layer 3 Dependencies | ClassicalAdicEtaleCohomology §§1.3, 1.4 | yes | yes | unchanged items |
| §3.1 Needs | EnhancedDerivedSheaves §0.3 | yes, on `main` | yes: derived limits and Milnor sequence, as §1.11 itself uses | unchanged item |
| §4.4 (d), changed clause | ClassicalAdicEtaleCohomology §11.1 | yes | yes: qcqs, locally algebraically of finite type over separably closed complete `k`, noetherian `B`, constructible `F`: finitely generated | — |
| §4.4 (d) | ClassicalAdicEtaleCohomology §11.2 | yes | yes: `cd_ℓ(X) ≤ 2 dim.tr(X/S)` over a geometric point | unchanged item |
| New §4.4 theorem; Needs | ClassicalAdicEtaleCohomology §§1.1, 1.4 | yes | yes: `H^q` of module sheaves; constructible sheaves | they state, not prove (C02) |
| §4.4 Needs (unchanged items) | ClassicalAdicEtaleCohomology §§8.4, 9.7, 10.4; AInfCohomology §AI.3.1; EtaleCohomologyFoundations §§F.3.0, F.3; SchemeAndStackFoundations §§2.6, 2.10–2.11 | yes (headings and contract text read) | yes | not altered by the change |
| Scope; contract | PadicPeriodRings §§1.1, 2.1 | yes, on `main` | yes | comparison of scope and a Check only |

- Source locators checked against the text: 2 (huber2007 Corollary 5.6 with §5's standing hypotheses and Definition 4.2, lines 709–719, 864–865, 951–976; hansenzavyalov2023 proof of Theorem 3.3.2, line 1708, printed page 39). Of the seeded sample, §3.1 and §4.4 fall in changed text; the other targets are untouched and unaffected.
- Library declarations opened at the pin: none (the diff names none; `Suggested.lean` unchanged).
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §§1.1, 1.3, 1.4, 1.11, 10.4, 11.1, 11.2 at this head; PadicPeriodRings §§1.1, 2.1 and EtaleCohomologyFoundations §§F.3.0, F.3 on `main`.
- Automatic checks: all passed (the bare `import Mathlib` note gets no remark). Elaboration of `Suggested.lean`: one `sorry` warning at line 120, nothing else; the three elaborated signatures compared with the README, unchanged.
- Dependency check output: `depcheck: 38 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: no layer, heading, item or Lean declaration removed; the deleted lines are the gap contract, the reference to Corollary 5.4 and the old PadicPeriodRings description. The pull request changes nothing outside its ten folders.
- Pull request text: its sentences on this folder (§4.4 states Huber's theorem and replaces `gap:proper-rigid-finiteness`; §3.1 cites §1.11) agree with the head; no section, headline or supplier is removed.
- Downstream use: not rerun (review of the change; no headline altered).

Overlap check: read ClassicalAdicEtaleCohomology (this head), EtaleCohomologyFoundations, DiamondEtaleCohomology. Shared objects: continuous `ℓ`-adic cohomology of `X_C` (group and topology owned by ClassicalAdicEtaleCohomology §1.11, the Galois action by §3.1 here); finiteness for qcqs spaces (ClassicalAdicEtaleCohomology §11.1 with an algebraic presentation, §4.4 here without one). Each names the other's part; no second owner. The two open pull requests that also change this folder merge cleanly with it.

Source independence: changed passages only; 3 passages compared with 2 sources (the new theorem and clause (d) with huber2007 §5; (d)'s dimension clause with hansenzavyalov2023 Theorem 3.3.2), none shared beyond forced terms; the §3.1 paragraph restates a roadmap section. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–4 give the `ℓ`-adic cohomology of qcqs rigid spaces its continuous Galois action and finiteness; Hansen–Zavyalov (2023), Theorem 3.3.2, study inertia on these groups, and §4.4 (d) rests on Huber (2007), Corollary 5.6. Based on README §§3.1, 4.4 and both sources as read.

## Not verifiable

- huber1996 (Proposition 6.1.1, Corollary 2.8.3, cited in §4.4 (d) through ClassicalAdicEtaleCohomology §§11.1–11.2), huber1994, sga4half, serreGC1997: recorded as uncertified, text not read.

## Source issues

- **Misprint** in huber2007 at Theorem 5.2, printed page 994: the source says "pseodo-adic" for the induced morphism; it should be "pseudo-adic"; affects nothing.
- **Misprint** in huber2007 at proof of Lemma 5.3, printed page 995: the source says "we my assume"; it should be "we may assume"; affects nothing.

## For the human reviewers

- none
