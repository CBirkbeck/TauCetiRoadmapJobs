# Review of QuantumEnvelopingAlgebras (pull request #9797 at 1ca695b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 172 changed lines since `ce70b86`. Every replaced locator (44 distinct theorem, section and page numbers in seven sources) was read again in the source and matches the number printed on the page, including Lentner's pages from §6 on, where the printed number is one less than the page count of the file. The new Check of 5.3 is true: with the projection `T` the substituted elements satisfy every listed relation except the left module relation for `F`, which fails on `1_λF₁F₂`; the clause that the `1_λ` are common to both generator families follows from the `a = b = 0` case of the commutation relations, so the record's kind `editorial` is right for every unit. No findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

The previous review, of this same head, had no finding and no remark. Its conclusions were checked again here from the sources and by computation, and stand.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.3 new Check: the relation that fails | `A₁ × A₁`, `R ≠ 0`, `i = 1`, `n = 1`, `u = F₂` | left `1_λT(F₁F₂) = 0`; right `(1_λT(F₁))(1_(λ+α₁)T(F₂)) = 1_λF₁F₂`, a basis element of the free module `1_λ R U^-`, nonzero | fails, as stated | none |
| 5.3 new Check: the relations kept | idempotent products; `i ≠ j` and `i = j` commutation; `U^+` module relations; right `F` relation | `T(1) = 1`, `T(Fⱼ^(b)) = Fⱼ^(b)` (degree `−bαⱼ ≠ −(α₁+α₂)`), so each first-family term is unchanged; second family untouched | all hold | none |
| 5.3 new Check in `A₂`; zero ring | degree `−(α₁+α₂)` of `U_A^-` in `A₂`; `R = 0` | rank 2 (`F₁F₂`, `F₂F₁`), `T` kills both, left `0`, right `1_λF₁F₂ ≠ 0`; over `R = 0` both sides `0` | holds; `R ≠ 0` needed and stated | none |
| 5.3 `1_λ` the same in both families | rank one and `i ≠ j`, `a = b = 0` | `Eᵢ^(0)1_λFⱼ^(0) = Fⱼ^(0)1_λEᵢ^(0)`; rank one: sum has the one term `t = 0`, coefficient `1` | already implied at the merge base: editorial | none |
| Conventions: `ℓᵢ` against Lentner2014 Definition 2.3, p. 6 | `ord ζ = 8, dᵢ = 2`; `ord ζ = 9, dᵢ = 3`; `ord ζ = 6, dᵢ = 1` | Lentner `8/gcd(8,4) = 2`, `9/gcd(9,6) = 3`, `6/gcd(6,2) = 3`; README `4/gcd(4,2) = 2`, `9/gcd(9,3) = 3`, `3/gcd(3,1) = 3` | agree | none |
| Conventions: Lentner2014 Definition 3.2, p. 11, coproduct | the formula on the page | `Δ(E) = E ⊗ K + 1 ⊗ E` (Lentner2014 line 427, printed p. 11; the definition opens on p. 10) | as stated | none |
| 5.1 (sample): `ℓᵢ` and Lusztig's conditions, McGerty2006 §2, p. 7 | `G₂`, `ℓ = 2` | source: least `lᵢ` with `lᵢ(i·i) ∈ 2ℓℤ`; conditions (1), (2); second fails for `G₂` at `2` (McGerty2006 lines 335–343) | match | none |
| 5.2 (sample): GrosKaneda2013 §1.3 and §1.4, p. 2; Lentner2014 §6, p. 25 | generator values | `Fr` kills `n` not divisible by `l`, `K ↦ 1` (lines 57–82); splitting `X^(n) ↦ E^(nl)` in §1.4 (line 84); Lentner line 1102 | match | none |
| 5.3 (sample): McGerty2006 Lemma 2.2, Definition 2.4 p. 4; Theorem 2.6, Lemma 2.7 p. 5; Theorem 2.9, Remark 2.10, Lemma 2.11 p. 6 | running heads | lines 161, 176 under head “4”; 208, 215 under “5”; 288, 292, 307 under “6” | match | none |
| 5.4: Lentner2014 Theorem 5.4 p. 19, Theorem 6.1 p. 25, end of proof p. 26; rows of the Checks | `G₂`, `𝓁 = 9`; `B₂`, `𝓁 = 4`, `𝓁 = 8` | printed 19, 25, 26 (file pages 19, 26, 27); rows: `G₂`/`G₂`; `A₁^×n`/`C_n`; `B_n`/`C_n` | match | none |
| 1.2, 2.1, 2.2, 3.2, 3.3, 4.2 (samples 2.1, 3.2, 3.3, 4.2): LusztigJAMS1990 | printed heads | §1.3 on 261; Proposition 4.1 on 284; Theorem 4.5, Proposition 4.8 on 287; §6.7 on 294–295 | match | none |
| 1.4, 1.5 (sample 1.5): HeckenbergerDoubles2010 v2 | printed heads | §4.1 p. 18; Proposition 4.3 (`η(Eᵢ,Fⱼ) = −δᵢⱼ`) p. 21; Remark 4.4 (`aᵢδᵢⱼ`) p. 22; Definition 4.5, Proposition 4.6 (`δᵢⱼ(Kᵢ − Lᵢ)`) p. 23; Proposition 4.14 p. 27 | match | none |
| 7.1 (sample), 7.2: GrosKaneda2013 v2 | printed heads | §1.1 (`l` prime to the Cartan entries, `ℤ[1/2][v]/(Φ_l)`) p. 1; §1.2 p. 2; §6.1 p. 22; (6.4.4), Lemma 6.8 p. 23 | match | none |
| 4.1, 4.2 (samples), 8.2, 3.3: AndersenPoloWen1991, AndersenWen1992 | scan heads | §1.20 under head “10”, Proposition 1.22 under “11”; AndersenWen1992 §1.2 under “37” | match | none |
| 1.2, 1.3, 2.2, 3.1, 3.2: Lentner2014 Layers 1–3 | printed numbers | Theorem 3.3 p. 11; Definition 3.4 p. 12; Theorem 3.5, Definition 3.6 p. 13; Theorem 3.8 p. 14 | match | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | HopfologicalAlgebra Layer 7 §7.3 | yes, main | yes | line unchanged by the diff |
| 1.5 | KacMoody Layer 0 | yes, main | yes | unchanged |
| 2.1 | KacMoody Layer 2 §2.1 | yes, main | yes | unchanged |
| 2.2 | RootSystems Layers 1, 3 and 4 | yes, main | yes | unchanged |
| 3.3 | ReductiveGroups Layer 9 §9A | yes, main | yes | unchanged |
| 4.1 | LieHighestWeight Layers 3–6 | yes, main | yes | unchanged |
| 4.2 | ReductiveGroups Layer 9 §9A and Layer 10 §10B; LieHighestWeight Layers 3–6 | yes, main | yes | unchanged |
| 5.1 | KacMoody §0.1 | yes, main | yes | unchanged |
| 5.4 | KacMoody §0.1; HopfologicalAlgebra Layer 7 §7.3 | yes, main | yes | unchanged |

- Sources: the 44 distinct replaced locators read at the text and at the printed page, in 7 sources; the sampled targets 1.5, 2.1, 3.2, 3.3, 4.1, 4.2, 5.1, 5.2, 5.3 and 7.1 fall in changed text and are in the table; the samples 0.1, 1.0, 1.1, 2.3 and 8.1 lie in text the change neither alters nor affects.
- Library: no Lean change. `Suggested.lean` elaborates with 16 `sorry` warnings and no other message.
- Automatic checks: all passed at this head. Run again: `depcheck: 165 roadmaps, 1108 edges, 0 problem(s)`; `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: 54 units, one roadmap-wide entry, recorded and read as editorial. Outside 5.3 the units change locators only; in 5.3 the added clause is implied by the relations at the merge base and the Check adds nothing to prove.
- Record: no layer, section or item removed, retitled or renumbered; no Lean declaration added, removed or restated.
- Pull request text: the title and description agree with the head; no extraction-line locator remains in the README or the Lean file; `core = true` is set; nothing outside the folder changes except the fingerprint record.
- Downstream use: the presentation of `R dot U` (5.3), 4 clauses: generators → 5.3 over the halves of 3.1–3.2; idempotents → 5.3; Gaussian coefficients → 0.3; two-sided module relations → 5.3. The citations of 5.3 in QuantumGroupsAtRootsOfUnity and KacMoodyPartII on main read as before.
- Filed text: none found.

Overlap check: read KacMoodyPartII, QuantumGroupsAtRootsOfUnity, GenericQuantumGroupTensorCategories; nothing shared. The change adds no object and drops no id; both roadmaps that use the modified algebra cite 5.3 as its owner. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only: 2 passages compared (the generator clause and the new Check of 5.3) with 1 source, McGerty2006 Lemma 2.2, p. 4; none shared; the other changed passages are locator numbers. Largest share McGerty2006, 22 of 104 mentions of a source key. Arrangement not compared: no layer added, removed or reordered.

Research link: 5.3 is Lusztig's quantum Frobenius for the modified form (Lusztig 1993, Chapter 35), rebuilt in the nondivisible case by McGerty (2010) and extended on the halves to all roots of unity by Lentner (2014, Theorem 6.1); QuantumGroupsAtRootsOfUnity uses 5.3's sign comparison. Rests on the README's statement of purpose and on McGerty2006 §2 and Lentner2014 §6.

Scope: mainstream mathematics — the change replaces locators and adds one Check; no target or source added. Headline sources: McGerty, Duke Math. J. 154 (2010), per the earlier Project Euclid check; Lusztig, J. Amer. Math. Soc. 3 (1990), and Andersen–Polo–Wen, Invent. Math. 104 (1991), re-read on the scans' headers; Lusztig, Birkhäuser 1993.

## Filed text

Filed text: none found.

## Not verifiable

- Lusztig1993 and Lusztig1990 are cited by locator without the text; no changed locator points into them.
- The page numbers are those of the arXiv versions the References name (McGerty v4, Lentner v4, Gros–Kaneda v2, Heckenberger v2); they were not compared with the journal versions.

## Source issues

- none

## For the human reviewers

- none
