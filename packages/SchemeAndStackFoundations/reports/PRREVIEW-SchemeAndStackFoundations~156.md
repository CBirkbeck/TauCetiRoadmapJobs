# Review of SchemeAndStackFoundations (pull request #6668 at a8e83b5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `8768789`, together with the pull request's title and description read against this head. The change repairs the previous round's first small correction: the route of §4.12a now locates the immersion into affine space and the properties of strict transforms it uses, and each of the five Stacks locators it adds states what the route takes from it, at the generality used (a base that is quasi-compact and quasi-separated, not affine). No finding. One small correction and one format note are carried over from the previous round, both on text this change did not touch; neither blocks, and nothing is left for a human to decide.

## C01 — Untouched text: §4.12 states the module version of `flattening_by_blowup` without asking that `F` be flat over `U`, and §4.12a reads it with that hypothesis

Carried over unrepaired from the previous round (its C02). In §4.12 (`README.md` line 7767) the clause "and the module version for finite-type quasi-coherent `F`" carries over only that `f` is flat over `U`. The sentence at line 7780 and the comparison paragraph of §4.12a call that module version a case of §4.12a (ii), which asks that `F_U` be flat and of finite presentation. Read literally the clause is false: for `X = S = 𝔸²_k`, `f` the identity, `U = S` and `F = O/(x)`, the only `U`-admissible blow-up is the identity and the strict transform, `F` itself, is not flat. Writing "`F` flat over `U`" in §4.12 makes both sentences exact.

## N01 — The lines of §4.12 and §4.12a that name the targets of §§4.11–4.12 write proposed names in code font

Carried over from the previous round. `strictTransformModule`, `strictTransform`, `strictTransform_eq_blowup` (lines 7803–7804) and `flattening_by_blowup` (lines 7780, 7816) are in code font, which reads as a declaration of `Suggested.lean`; none is declared there. §4.12a's own proposed names are in italics, as is *blowupStrictTransformModule* in the sentence this change adds; italics here would mark these as proposals too.

## Previous findings

- C01 (small correction, previous round) — repaired: "These steps use three properties of *blowupStrictTransformModule*: … (Stacks, Lemma 31.33.12 (080A)) … (Lemma 31.34.6 (080I)) … (Lemma 31.34.3 (080F)) … (Lemma 31.34.4 (080G))", and "(Stacks, Lemma 29.40.2 (04II))" at the immersion. No new problem.
- C02 (small correction, previous round) — not repaired: §4.12, line 7767, still reads "and the module version for finite-type quasi-coherent `F`". Written again as C01 above.
- N01 (format note, previous round) — not repaired: lines 7780, 7803–7804 and 7816 unchanged. Written again as N01 above.

The previous report had no finding (R01, …) to account for.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| route: each affine `W` has an `S`-immersion into `𝔸^n_S` (04II) | `S` qcqs, not affine; `W` affine, finite type over `S` | 04II asks `X` quasi-affine and `π` locally of finite type, no hypothesis on `S`; `n = m + N` from generators over affine opens `V_j` of `S` | holds |
| blow-up in `J_1 J_2` = blow-up in `J_1`, then in the pullback of `J_2` (080A) | `I = J_1`, `J = J_2` quasi-coherent | 080A: `X'' → X` is the blow-up in `IJ`, with second centre `b⁻¹J·O_{X'}`; no finiteness needed | holds |
| strict transform along the composite is the iterated one (080I) | `Z = V(J_1)`, `Z' = V(b⁻¹J_2 O_{S'})`, `Y = V(J_1 J_2)` | 080I asks `Y = Z ∪ b(Z')` as sets: `b(Z') = V(J_2) ∩ b(S') ⊇ V(J_2) ∖ Z`, so the union is `V(J_1) ∪ V(J_2) = Y` | holds |
| strict transform of `F` flat at points over the centre is its pullback (080F) | piece `W` already flat over `S'`, further centre in `S'`; control `F = k[t]/(t)`, `J = (t)` | flat everywhere, so 080F (2) applies: `a`-power torsion of `N ⊗ A[I/a]` is `0`. Control: not flat at `t = 0`, strict transform `0 ≠` pullback | holds |
| strict transform commutes with affine pushforward (080G) | `g = i : W → V` closed immersion | 080G: `g'_* F'` is the strict transform of `g_* F`, `g'` the base change to `S'`; README says the same with `g` affine | holds |
| §4.12 module clause (C01) | `X = S = 𝔸²`, `U = S`, `F = O/(x)` | only admissible blow-up is the identity; strict transform `F`, torsion, not flat | fails as literally written; holds with `F` flat over `U` |

The rows for the statements this change does not touch stand as in the previous review, of `8768789`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.12a (*Needs* line, untouched; the route gains two sentences) | StableReduction Layer 4: blow-ups of finite-type ideals and strict transforms along them | yes, on main: the layer's opening and §4.1 | yes: blow-up of a quasi-coherent ideal of finite type, exceptional divisor, strict transforms | the added sentences use only Stacks lemmas about the module strict transform §4.12a itself defines; no new supplier |

- Stacks locators read at their tags: 5 added by the change (04II in Morphisms, `stacks-project` Morphisms lines 4093–4110; 080A, 080F, 080G, 080I in Divisors, lines 3819–3822, 3954–3960, 3972–3976, 3998–4011) and the proof of 081R (More on Flatness, lines 4256–4275), whose steps the route follows with the product ideal in place of Divisors Lemma 35.4. Chapter numbers 29 and 31 and the lemma numbers agree with the README.
- Cross-roadmap citations resolved: 1 (table above). The change adds none.
- Pull request text against this head: title and every sentence of the description's prose checked against the diff of the four folders; none contradicted. The five tags it lists for the route are those the README now carries; AdicCoefficientsAndComparisonsPartII §0.6 and §1.6, CrystallineCohomologyPartII §1.5, §1.6 and contracts (no citation of the adic roadmap remains), and the Scope entry of EtaleDualityAndPerverseSheavesPartII read as described. No Lean file changes, as it says.
- No change outside the four folders named as the pull request's own; README at the merge base against this head: no layer or item removed, retitled or renumbered, one heading added (§4.12a).
- Automatic checks: all passed. `Suggested.lean` elaborates: exit 0, 66 warnings, each `declaration uses sorry`, no error.
- Seeded sample: of the fifteen targets only §4.12 has text near the change, and the diff does not alter it; the changed text flags no locator as unverified.
- Scan of the added lines for hidden characters, HTML comments and TeX delimiters: none.

Dependency check: `depcheck: 39 roadmaps, 134 edges, 0 problem(s)`.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations; nothing shared. The six other open pull requests that change this roadmap merge cleanly with this head; no id cited here is dropped by an open pull request and this pull request drops none.

Source independence: changed passages only; 5 passages compared with 1 source (Stacks: 04II, 080A, 080F, 080G, 080I), none shared (each lemma is restated in one clause of the README's own; longest shared run under 10 words); largest share Stacks, all locators of the added text; contents not compared, no layer added, removed or reordered.

Research link: §§4.12–4.12a are Raynaud–Gruson's flattening by blow-up in the Stacks project's form; Bhatt–Scholze (2017, proof of Lemma 2.6) use it for v-descent, which CrystallineCohomologyPartII §1.5 follows. Rests on the README's consumers paragraph and that roadmap's §1.5.

Scope: mainstream mathematics — algebraic geometry of schemes and stacks; the change is a repair a review asked for and adds no target. Venues read on the texts: EGA IV₃, Publ. Math. IHÉS 28 (1966); Alper, Ann. Inst. Fourier 63 (2013). No cited manuscript is the author's.

## Not verifiable

- none

## Source issues

- **Misprint** in stacks-project at Lemma 38.31.1 (081R), proof, last paragraph (More on Flatness, p. 93 of the chapter): the source says the pushforward of the strict transform's structure sheaf is flat over the base S; it should be flat over the blow-up S′; affects nothing.

## For the human reviewers

- none
