# Review of AbelianDualityOnTori (pull request #9832 at 149600b)
**Verdict:** accepted

**Summary.** Accepted: there are no findings. The folder is unchanged since the head the previous review accepted; what changed is the two supplier additions it cites, and the four cited sections still state what 1.2, 1.13, 2.14 and 3.11 (e) use, with the trace identity of ArithmeticGaloisDuality §R02.4.10 recomputed in its new fibre convention. The title and description agree with this head except in one omission. There are two small corrections (a supplier contract that still carries a hypothesis the supplier dropped, and the record file the description does not mention) and three format notes, none blocking. One licence question stays with the human reviewers.

## C01 — The supplier contract for ArithmeticGaloisDuality §R02.4.10 still carries the hypothesis `H¹(U_k̄, 𝔾_m) = 0`, which that section no longer has.

A reader of the contract would take the trace to exist only on curves whose geometric Picard group vanishes. In the list under "From TauCetiRoadmap.ArithmeticGaloisDuality" (line 1208) the entry reads "a smooth geometrically connected affine curve over `𝔽_q` with `H¹(U_k̄, 𝔾_m) = 0`". At this head §R02.4.10 is stated for every complement `U = X ∖ {x_1, …, x_r}`, `r ≥ 1`, in a smooth projective geometrically connected curve: its degree is now defined on `Div(U_k̄) ⊕ ⊕_i (K̂_i ⊗ k̄)^×` modulo the pairs `(div f, f⁻¹)`, and its new Check on `E ∖ {O}` is a case with `Pic(U_k̄) ≠ 0`. Nothing stated here becomes false, since `U_p` has `Pic(Spec G_k) = 0`.

Deleting "with `H¹(U_k̄, 𝔾_m) = 0`" from the entry makes it describe the section as it is. In 3.11 (e) (line 866) the clause "and `Pic(Spec G_k) = 0` (1.5 (b), (c))" then verifies a hypothesis nobody asks for; it can go, or stay as a remark.

## C02 — The description does not say that the pull request adds a fingerprint-change record.

The description lists the roadmap folder and the two supplier additions and says of the latter "nothing else in those folders changes"; the pull request also adds `goals/fingerprint-changes/ArithmeticGaloisDuality-c52afb79.toml`, which classifies 16 fingerprint changes of ArithmeticGaloisDuality (the units of Layer R02.4, through the two new Dependencies bullets) as editorial. A sentence would do: "It also adds the fingerprint-change record `goals/fingerprint-changes/ArithmeticGaloisDuality-c52afb79.toml`, which classifies as editorial the 16 fingerprint changes the two Dependencies bullets make in Layer R02.4."

## N01 — The dictionary of 3.11 (e) could say that the two fibre conventions differ.

The Conventions here take the fibre with differential `(dx, f(x) − dy)` and connecting map `y ↦ (0, −y)`; §R02.4.10 now takes `(dx, −f(x) − dy)` and `y ↦ (0, y)`, and says the statement reads the same in the other convention through `(x, y) ↦ (x, −y)`. One clause in 3.11 (e) pointing at that sentence would spare the reader the comparison.

## N02 — The needs lines could cite the two CrystalsAndSyntomicWindows roadmaps by section.

As in the previous review: 1.1, 1.4, 1.5, 1.13, 2.7, 2.8 and 3.11 send the reader to the layer's Dependencies for these sections; both roadmaps now have a §1.1 that could be cited directly.

## N03 — `k` names two things.

As in the previous review: an algebraic closure of `𝔽_p` in the Conventions, and a commutative ring in the extension criteria (Conventions, *Named statements*, and after 3.12 (d)).

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no findings (R01, …); its small corrections and format notes are accounted for here.

- C01 — repaired: the description now reads "…are in the merge order below, together with the pull request that adds CrystalsAndSyntomicWindows", and the chain lists that pull request.
- C02 — not repaired: deferred (D01)
- N01 — not repaired: needs lines unchanged; N02 above.
- N02 — not repaired: `k` unchanged; N03 above.
- N03 — repaired: the needs line of §R02.4.10 no longer lists §R02.4.9.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §R02.4.10 (b), trace identity in the new convention | fibre `d(x, y) = (dx, −f(x) − dy)`; cocycle `(a₁, a₂)` of `RΓ_c/n` | `da₂ = −n·a₁`; `d(a₁, −u₁) = (0, −h a₁ + du₁) = 0`; `d(−a₂, −u₂) = (n·a₁, z − n·u₁)`; so `δ_h[z] = −n·t`, `w(t) = deg[z]/n` | true | none |
| §R02.4.10, the two fibre conventions | `ψ(x, y) = (x, −y)` | `ψ(dx, f x − dy) = (dx, −f x + dy) = d′(x, −y)`; `(0, −y) ↦ (0, y)`; `h(x) = (x_k̄, 0)` fixed | isomorphic, compatible | N01 |
| §R02.4.10, `deg̅` on `H¹(C̄)` | relation `(div f, f⁻¹)`; `E ∖ {O}`, `div f = m[P] − m[O]`; `([P], 1)` | `ord(f⁻¹) − deg(div f on U) = −deg(div f on X) = 0`; `m − m = 0`, orders alone `m`; degree `−1` | well defined; Check true | none |
| §R02.4.10 Check, `tr′` from `+deg` | `𝔾_m`, `n = 3`, `u = (T, 1)` | (b) asks `1/3`; `tr′` gives `−1/3 = 2/3` | excluded by (b) | none |
| 3.11 (e) against §R02.4.10 at this head | `U_p`, ends of degree `1`; `u = (T, 1)`, `(T, T)`, `n = 6` | gcd `1`; `1/6`, `2/6 = 1/3`; hypothesis `H¹(U_k̄, 𝔾_m) = 0` gone, `Pic(Spec G_k) = 0` anyway | (a)–(c) still give goodness, calibration, richness | C01 |
| §R02.4.9 (cited by 2.14) | statement before and after | five clauses unchanged; only the parenthesis on Milne's generality added | unchanged | none |
| §F.0.A3, pullback of specialization (cited by 1.2) | `g = id`; constant sheaf | both maps the same `sp`; both the identity of the value | true; Stacks 0GJ6 | none |
| §F.9 Check (cited by 1.13) | `k(T)` for `K^h_∞`, `k` separably closed | classes of `T − a`, `a ∈ k`, independent in `k(T)^×/ℓ`: infinitely many | true | none |
| Description, supplier paragraph | diff of the two supplier folders against the base | AGD: 2 Dependencies bullets, 1 Tau Ceti entry, 2 roadmap entries; ECF: 1 reference; other F.9 at end of Layer EC.3 of the other pull request | agrees | none |
| Description, files changed | diff of the whole pull request | 6 files; one record file under `goals/fingerprint-changes/` not named | omission | C02 |

The rows for the untouched statements stand as in the previous review, of `3f6cbd8`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | EtaleCohomologyFoundations §F.0.A3 | this pull request | yes | criterion unchanged; pullback compatibility added |
| 1.13 | EtaleCohomologyFoundations §F.9 | this pull request | yes | statement unchanged; a Check reworded |
| 2.14 | ArithmeticGaloisDuality §R02.4.9 | this pull request | yes | five clauses unchanged |
| 3.11 | ArithmeticGaloisDuality §R02.4.10 | this pull request | yes | (a), (b), (c); now without the Picard hypothesis |
| §R02.4.10 | GaloisActionOnEtaleCohomology Layer 2 (Frobenius fibre sequence) | head of the pull request that writes §2.7 there | yes | (a): every abelian sheaf after derived reduction modulo `m`, quasi-compact quasi-separated `X` |
| §R02.4.10 | SchemeAndStackFoundations Layer 2 (Godement cochains) | head of the RankGapsOnThickCrosses pull request, §2.28 | yes | — |
| §R02.4.10 | SchemeAndStackFoundations §§2.11, 2.15, 2.16 | main | yes | as before |

- Change since `3f6cbd8`: 0 lines in the folder; ArithmeticGaloisDuality §§R02.4.9, R02.4.10 with their list entries, EtaleCohomologyFoundations §§F.0.A3, F.9 with one reference, and the record file. Every passage of this README that names the four sections (Conventions, 1.2, 1.13, 2.14, 3.11, Dependencies, scope, contracts) was read against them.
- Source locators checked against the text: Stacks 4 (0GJ6 at Stacks line 6211; 03RI, 03RK, 03RL at Stacks lines 5064, 5109, 5114, for a smooth curve over an algebraically closed field, as used).
- Cross-roadmap citations resolved: 7 rows above. GaloisActionOnEtaleCohomology at that open head does not cite ArithmeticGaloisDuality, so the new edge closes no cycle; ArithmeticGaloisDuality stands before GaloisActionOnEtaleCohomology in the merge order, which is for the review of that folder.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 167 roadmaps, 1147 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s)`. Supplier-gap check: passed. No change outside the folder other than the two supplier additions and the record file.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses 'sorry'` at line 79; the file is unchanged, so the signature and one-tactic probes of the previous review stand.
- `metadata.toml`: `topic = "math.AG"`, `core = true`.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: no section compared (the folder's diff is empty); departures: none.

Overlap check: read AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVI, TwistedBundlesAndHermitianPencils (as in the previous review; the folder is unchanged); pockets, frames and end classes are owned by CrystalsAndSyntomicWindowsPartVI and cited here, `(W_p)` is defined here and proved by AbelianDualityOnToriPartII. Nothing has two owners.

Source independence: changed passages only — 3 passages compared with 1 source (Stacks: the pullback sentence of §F.0.A3 against Lemma 59.75.4; the divisor sequence and the two vanishing statements of §R02.4.10 against 59.68.1–59.68.4), none shared beyond the formula of the exact sequence; largest share OAI26lib, as in the previous review; arrangement not compared again (no layer added, removed or reordered).

Research link: Layer 3 states, in the form of the OpenAI formal library, the duality for abelian schemes over an open curve over a finite field (Milne, ADT II Theorem 5.2; Suzuki 2020), which OAI26TCD §13.2.1 uses toward its Theorem 1.2, Birch–Swinnerton-Dyer over function fields; from the README's provenance section and those texts, read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): the duality class, calibrated trace, pairing and step are carried by OAI26lib (read at 25d68c0), meeting the published-mathematics test; field arithmetic geometry; no cited author matches CBirkbeck; the compact-support headline rests on Milne, ADT (Academic Press 1986; second edition BookSurge 2006, read).

## Not verifiable

- Suzuki's published numbering (Nagoya Math. J. 240) of Proposition 3.2.1 and Theorem 3.1.3: only arXiv v4 was read (as in the previous review).
- About half of the OAI26lib file-and-line locators of the provenance section were not opened line by line (as in the previous review).

## Source issues

- none

## For the human reviewers

- Licence: `Splits` and `Lock` in `TauCetiRoadmap/AbelianDualityOnTori/Suggested.lean` agree in name, binder names and statement with github.com/openai/math (commit 25d68c0), CompactSupportDuality/Splits.lean and Lock.lean; `splits_of_forall_prime_lock` restates its `Lock.assemble`. Repository licence: Apache 2.0, copyright placeholder unfilled.
- Not tested: OAI26lib holds the largest share of the locators; its files were read at the cited lines, but its whole tree was not compared with the roadmap's arrangement beyond the folder and file list.
