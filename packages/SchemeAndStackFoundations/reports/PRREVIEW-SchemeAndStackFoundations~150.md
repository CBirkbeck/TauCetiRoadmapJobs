# Review of SchemeAndStackFoundations (pull request #6668 at 8768789)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 81 changed lines since `05dde72`. I checked the new §4.12a, the sentence added to §4.12 and the lines added to Downstream consumers and Scope and ownership; the head is the one the previous review read, which had no finding to repair. Parts (i) and (ii) of §4.12a agree with Stacks Lemma 38.31.1 (081R) and Theorem 38.30.7 (0815) hypothesis by hypothesis, and the comparison with §4.11, the deduction of §4.12's case, the proof route and the five Checks all hold on recomputation. No finding; two small corrections (one on untouched text of §4.12) and one format note, none blocking, and nothing for a human to decide.

## C01 — The route for (i) rests on three facts about strict transforms of modules, and on an embedding lemma, that §4.12a neither states nor locates

An implementer following the route must find these in Stacks, because §4.12a defines the strict transform of a module along a blow-up itself and neither §4.11 nor StableReduction Layer 4 states them for it. The step "along a further blow-up the strict transform of a piece that is already flat is its base change" (line 7831) uses that the strict transform along a composite blow-up is the strict transform of the strict transform (Stacks, Lemma 31.34.6 (080I)) and that a module flat at the points over the centre has the pullback as strict transform (Lemma 31.34.3 (080F)). Passing from the pushforward of `O_W` back to `W` uses that strict transforms commute with affine pushforward (Lemma 31.34.4 (080G)). The immersion of an affine `W` into `𝔸^n_S` (line 7826) is Stacks, Lemma 29.40.2 (04II). One sentence listing the three facts as properties of *blowupStrictTransformModule* with their tags, and the tag 04II at the immersion, would do; the domination by the product ideal is already Tau Ceti's `Scheme.IdealSheafData.blowupMulFst`.

## C02 — Untouched text: `README.md` §4.12, line 7767, states the module version of `flattening_by_blowup` without asking that `F` be flat over `U`, and the new sentences read it with that hypothesis

The sentence added at line 7780 and the last sentence of §4.12a's comparison paragraph (line 7822) call §4.12's module version a case of (ii), which asks that `F_U` be flat and of finite presentation. The clause "and the module version for finite-type quasi-coherent `F`" carries over only that `f` is flat over `U`; read so it is false: for `X = S = 𝔸²_k`, `f` the identity, `U = S` and `F = O/(x)`, the only `U`-admissible blow-up is the identity and the strict transform, `F` itself, is not flat. Writing "`F` flat over `U`" in §4.12 makes both new sentences exact. This is a repair of §4.12's own statement, for a separate change.

## N01 — The new lines write the proposed names of §§4.11–4.12 in code font

`strictTransformModule`, `strictTransform`, `strictTransform_eq_blowup` (lines 7803–7804) and `flattening_by_blowup` (lines 7780, 7816) are in code font, which reads as a declaration of `Suggested.lean`; none is declared there. This follows the untouched §§4.11–4.12; §4.12a's own proposed names are in italics, and italics here would mark these as proposals too.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §4.12a `U`-admissible blow-up | `U = S`; `J = (t)` on `𝔸¹`, `U = 𝔾_m` | `V(J) = ∅` gives `J = O_S`, `b = id`; invertible ideal gives `b = id`. Agrees with Stacks 080K (finite-type ideal, centre off `U`) | holds |
| §4.12a strict transform of `F` and of `X` | `F = k[t]/(t)`, `F = k[t]` on `𝔸¹`, `J = (t)` | `t`-power torsion is `F`, resp. `0`; quotient `0`, resp. `k[t]`. Complement of `pr⁻¹E` retrocompact, kernel quasi-coherent (text before 080D) | holds |
| agreement with §4.11 when `S ∖ V(J)` dense | `J = (x,y)` on `𝔸²`; `J = 0` | `b` proper, iso off `V(J)`, `S' ∖ E` dense (`E` Cartier): a §4.11 witness, same closure. `J = 0`: empty open, excluded by density | holds |
| (i) *flattening_by_admissibleBlowup* | Stacks 081R; `U = S` | Hypotheses (1)–(2) and conclusion identical; `U = S`: identity blow-up, flat + lfp + qc + qs gives fp | holds |
| (ii) *flattening_by_admissibleBlowup_module* | Stacks 0815; `F = O/(x)` on `𝔸²`, `U = S` | Hypotheses (1)–(5) and conclusion identical; control: `F_U` not flat, identity only, strict transform `F` not flat | holds |
| deduction of §4.12's case | `S` Noetherian integral, `U` dense, `f` proper | `U` quasi-compact; `f` finite type, separated, lfp; `J ≠ 0`, `S'` integral; `g ≠ 0`, `gⁿs = 0`, flat over a domain gives `s = 0`; closure of `X ×_S b⁻¹(U)` | holds |
| route for (i) | `W` affine in `X`; centre `∏ J_W` | 04II immersion, `V` qc open, fp over qs `S`; `i_*O_W` finite type, fp and flat over `U`; `V(∏J_W) = ∪V(J_W)` misses `U`; 080I, 080F, 080G | holds (C01) |
| route: generic-flatness sentence | `S` Noetherian integral versus integral | Stacks 052A gives dense `U`; quasi-compact, and `X_U → U` lfp, when `S` is Noetherian, as written | holds |
| Check 1 (node) | `k[x,y]/(xy)`, `J = (x,y)` | `S' = 𝔸¹ ⊔ 𝔸¹`; `X ×_S S' = Δ ⊔ 2 points` over `E`; quotient by `E`-supported sections is `Δ ≅ S'`, flat | holds |
| Check 2 (`Bl_0 𝔸² ∖ {p}`) | fibre over `0` | `ℙ¹ ∖ p`, so not proper; strict transform is the graph, mapping to `S'` by an open immersion, flat | holds |
| Check 3 (total transform) | `Bl ×_{𝔸²} Bl` | components `Δ` and `E × E`, both of dimension 2; `E × E` lies over `E`, not dominant on integral `S'`, so not flat | holds |
| Check 4 (`U = S`) | `V(J) = ∅` | only the identity; statement reduces to lfp + qc + qs = fp | holds |
| Check 5 (`k[t]/(t)`) | `S = X = 𝔸¹`, `U = 𝔾_m` | `F_U = 0`; strict transform `0`, flat; `F` torsion, not flat | holds |
| §4.12 added sentence (line 7780) | intended versus literal module clause | case of (ii) when `F` is flat over `U`; literal clause fails on `F = O/(x)`, `U = S` | holds as intended (C02) |
| Downstream consumers lines | the two cited sections at this head | CrystallineCohomologyPartII §1.5 step 3 cites §4.12a (i) over reduced affine Noetherian `Y`; AdicCoefficientsAndComparisonsPartII §0.6 takes (i) and (ii) as stated | true |
| Scope and owned-here lines | search of main and open heads for 081R, 0815, Raynaud–Gruson | only §§4.12, 4.12a state scheme flattening; AdicSpacesPartIII names Stacks 0815 as this roadmap's; the adic §0.6 cites §4.12a | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.12a (definition and *Needs*) | StableReduction Layer 4: blow-ups of finite-type ideals, strict transforms along them | yes, on main: layer opening and §4.1 | yes: Tau Ceti's `IdealSheafData.blowup`, properness for locally finitely generated ideals, exceptional divisor and strict transforms of schemes | the module strict transform is defined in §4.12a itself; its route facts are C01 |
| §4.12 (*Needs* line, untouched; the section gains one sentence) | StableReduction Layers 2, 4 | yes, on main: Layer 2 (coherent curve theory, duality, positivity) and Layer 4 with its §4.1 | Layer 4 yes: blow-ups of quasi-coherent ideals of finite type, exceptional divisor, strict transforms (Tau Ceti's `IdealSheafData.blowup`). Layer 2: the line does not say which statement is used | untouched text, cited for `generic_flatness`, `flattening_by_blowup` and `modification_domination` only; the added sentence uses neither layer |
| §4.12 (*Needs* line, untouched) | JacobianChallenge Layer C | yes, on main: §C.1, proper coherence of higher direct images | yes, as a consumer: §C.1 reduces the proper case by `chow_lemma` and lists SchemeAndStackFoundations §4.12 in its *Needs* | not a supplier edge: named to record that `chow_lemma` needs only §0.9 and §4.11, so no cycle |
| Downstream consumers | CrystallineCohomologyPartII §1.5 | yes, at this head | consumer of (i) | not a supplier edge |
| Downstream consumers | AdicCoefficientsAndComparisonsPartII §0.6 | yes, at this head | consumer of (i) and (ii) | not a supplier edge |

Downstream use: CrystallineCohomologyPartII §1.5's flattening step, 6 clauses: qcqs base → `Y` affine; quasi-compact `U` → `Y` Noetherian; `f` flat over dense `U` → §4.12 generic flatness on the integral open pieces; finite type and quasi-separated → `f` proper; `X_U → U` lfp → Noetherian base; admissible blow-up with flat strict transform → §4.12a (i).

- Stacks locators read in the cached chapter texts: 9 (080D, 080E, 080F, 080G, 080I, 080K in Divisors; 0815, 081R in More on Flatness; 04II in Morphisms); `stacks-project` (More on Flatness) lines 4209–4218 and 4263–4288.
- Library declarations opened at the Tau Ceti pin: `blowupMulFst` (`TauCeti/AlgebraicGeometry/Blowup/Product.lean`), `ker_blowupBaseChangeHom`, `ker_blowupMap` (`Blowup/StrictTransform/Basic.lean`); no flattening theorem and no admissible-blow-up flattening statement in the pinned Tau Ceti or Mathlib algebraic geometry.
- Cross-roadmap citations resolved: 5 (table above), plus the ownership search over main and the open heads.
- README at the merge base against this head: no layer or item removed, retitled or renumbered; one heading added (§4.12a); §4.12 gains one sentence. No file changes outside the four folders named as the pull request's own.
- The pull request's title and description agree with the head (one new section, one sentence in §4.12, five Checks, no Lean change).
- Automatic checks: all passed. `Suggested.lean` elaborates: exit 0, 66 warnings, each `declaration uses sorry`, no error. The change touches no Lean file.
- Seeded sample: of the fifteen targets only §4.12a lies in changed or affected text, and it is checked above; the changed text flags no locator as unverified.
- Scan of the added lines for hidden characters, HTML comments and TeX delimiters: none.

Dependency check: `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations; nothing shared (none states flattening by blow-up). Also read AdicCoefficientsAndComparisonsPartII §0.6 and AdicSpacesPartIII: scheme flattening has the single owner SchemeAndStackFoundations §§4.12–4.12a. The five other open pull requests that change this roadmap merge cleanly with this head and add no §4.12a.

Source independence: changed passages only; 6 passages compared with 1 source (Stacks: 080K, 080D–080E, 081R, 0815, the proof of 081R), none shared beyond the hypothesis lists the mathematics fixes (longest run about 14 words, the conclusion of (i)); largest share Stacks, all locators of the added text; contents not compared, no layer added, removed or reordered.

Research link: §§4.12–4.12a are Raynaud–Gruson's flattening by blow-up in the Stacks project's form; Bhatt–Scholze (2017, proof of Lemma 2.6) use it for v-descent, which CrystallineCohomologyPartII §1.5 follows. Rests on the README's consumers paragraph and that roadmap's §1.5.

## Not verifiable

- none

## Source issues

- **Misprint** in stacks-project at Lemma 38.31.1 (081R), proof, last paragraph (More on Flatness, p. 93 of the chapter): the source says the pushforward of the strict transform's structure sheaf is flat over the base S; it should be flat over the blow-up S′; affects nothing.

## For the human reviewers

- none
