# Review of RelativeFarguesFontaine (pull request #8323 at 914ad03)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `e7f0446`. The revised §0.12 is correct. The lift is now the unique natural map with ordinary ghosts `Q_n(a)`, as in Fargues–Fontaine Proposition 1.2.7. Its identification with the transport of `(a,0,…)` holds exactly when `Q(0)=0`, the Dwork route over `O_E[X]` is sound, and the new Check computes correctly. §0.14 and the RelativeFarguesFontainePartII contract for §0.12 are unaffected. Accepted, with one small correction and two format notes, none blocking. The correction is that the Conventions still call the lift "transported". Nothing is left for a human to decide.

## C01 — The Conventions still call the Q-Teichmüller lift "transported", which the revised §0.12 makes true only when `Q(0)=0`

The sentence "Its transported Teichmüller lift need not be multiplicative" (Conventions, coefficients and Witt vectors, line 31) describes the lift by the construction this change removes. A reader who stops at the Conventions will take `[a]_Q` to be the image of `(a,0,…)`, which for `Q=X^q+π` it is not: the new Check of §0.12 shows this. Would "Its Q-Teichmüller lift (§0.12) need not be multiplicative" do? The claim about multiplicativity itself is right.

## N01 — In the new Check of §0.12 (line 218), "second ghost" would read better as `w_2`

The same bullet names `w_1` by its index, and the discrepancy `π²` appears at `w_2` (at `w_1` both sides equal `π`). Writing the index makes the count from zero explicit.

## N02 — The *Needs:* line of §0.12 (line 226) lists the same supplier-contract link twice

One `[supplier contract](#ramified-coefficient-inputs)` is enough.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §0.12 lead: unique natural `[−]_Q:A→W_OE(A)` with `w_n([a]_Q)=Q_n(a)` | `A=O_E[X]`, `σ:X↦X^q`; `A=𝔽_q` | `Q=X^q+π`, n=1: `Q_2(X)−Q(X^q)=(X^q+π)^q−X^{q²}∈π²`. On `𝔽_q`, `(0,0,…)` and `(0,1,0,…)` have equal ghosts | exists; unique only among natural maps, as stated | none |
| new law: `Q(0)=0` ⇒ `[a]_Q` is the image of `(a,0,…)` | `Q=X^q`; `Q=(1+X)^p−1`; `Q=X^q+π` | first two: `Q_k(0)=0`, so twisted ghosts are `Q_n(a)`. Third: at n=2 the two sides differ by `πQ(0)=π²≠0` in `O_E` | true; hypothesis necessary and sufficient | none |
| `w_(n,Q)(a,0,…)=Q_n(a)+Σ_(1≤i≤n−1)π^iQ_(n−i)(0)` | n=0, 1, 2 | n=0: `a`. n=1: `Q(a)` (the `i=n` term `π^nQ_0(0)=0`). n=2: `Q_2(a)+πQ(0)` | true | none |
| new Check, `Q=X^q+π`, `A=O_E`, `a=0` | n=1, 2 | `w_1([0]_Q)=π`; `w_2([0]_Q)=Q(π)=π^q+π`; twisted `w_2(0,0,0)=Q_2(0)+πQ(0)=π^q+π+π²` | true | N01 (wording) |
| route: `Q_(n+1)(X)≡Q_n(X^q)` mod `π^(n+1)` | induction on k | `Q(X)≡X^q` mod π; each application of `Q` raises the exponent by one (FF Lemme 1.2.6, `i≥1`), giving `Q_k(Q(X))≡Q_k(X^q)` mod `π^(k+1)` | true | none |
| §0.2 headline `ramifiedDworkCriterion` applied to `O_E[X]` | `σ=aeval(X^q)` | `σ(Σc_iX^i)=Σc_iX^{iq}≡(Σc_iX^i)^q` mod π, since `c^q≡c` in `𝔽_q`; π is regular on `O_E[X]` | Lean hypotheses met | none |
| `Q([a]_Q)=[Q(a)]_Q` under the new definition | `Q=X^q+π`, `a=0` | ghosts are `Q_(n+1)(a)` on both sides; n=0: `Q(0)=π` on both sides | true | none |
| unique `V_π` expansion when `Q(0)≠0` | `Q=X^q+π`, `A=O_E` | `[0]_Q=(0,1,π^{q−2},…)`. The zeroth coordinate is `w_0=a`, which is all the recursion `x−[x_0]_Q∈V_πW` uses | true | none |
| perfect limit `[a]_Q=lim Q_n(â_n)` | `A=𝔽_q`, `a=0`, `Q=X^q+π` | `Q_n(0)` converges to `π+π^q+…`, the unique fixed point of `Q` in `πO_E`. That fixed point is `[0]_Q`, because `Q([0]_Q)=[0]_Q` | true, independent of `Q(0)` | none |
| §0.14 (consumer of §0.12) | `Q≡πX` mod `X²` | `Q(0)=0`, so the transport and ghost descriptions agree; its route uses the limit formula, unchanged | unaffected | none |
| Conventions line 31 ("transported" lift) | `Q=X^q+π` | transport of `(0,0,…)` has `w_2=π^q+π+π²`; `[0]_Q` has `w_2=π^q+π` | out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.12 | VectorBundlesAndIsocrystals Layer 0, “Ramified coefficient rings and coefficient changes” (through the supplier contract “Ramified coefficient inputs”) | yes, on main | yes: `W_OE(A)` for every `O_E`-algebra, universal operations, functoriality, Verschiebung | citation unchanged by this pull request |

- Source locators checked against FF (2017): Proposition 1.2.7 and Exemple 1.2.8 (printed pp. 57–58; FF2017 lines 2361–2380), and Proposition 1.2.4 with Lemmes 1.2.5–1.2.6 (printed pp. 56–57; lines 2324–2354). Each says what §§0.11–0.12 cite it for. The source states the lift as the unique natural map with ghost vector `(Q_n(a))`. None of the fifteen seeded-sample targets lies in the changed or affected passages (§0.12, §0.14, Conventions line 31), so none was checked in this mode. The README flags no locator as unverified.
- Library declarations opened: `TauCeti.RamifiedWittVector.dworkLift`, `ghostComponent_dworkLift` and `dworkLift_unique` (`TauCeti/RingTheory/WittVector/Ramified/DworkLift.lean`). Applied to `O_E[X]` with the endomorphism `X↦Q(X)`, they give the universal vector of §0.12 directly. A grep of the pinned Tau Ceti and Mathlib finds no Q-twisted Witt or Q-Teichmüller declaration. I also read the `ramifiedDworkCriterion` signature in `Suggested.lean`.
- Cross-roadmap citations resolved: RelativeFarguesFontainePartII cites §§0.11–0.12 in seven places on main. Its contract for §0.12 uses only the ghosts, the `Q` identity, the `V_π` expansion and the perfect limit, and the revised section keeps each of them. No other roadmap on main or at an open head cites §0.12. The open pull request that divides this roadmap's large layers leaves §0.12 as on main, and the two heads merge cleanly.
- Downstream use: the Q-Teichmüller lift as consumed by §0.14 and RelativeFarguesFontainePartII, 6 clauses: `E` of characteristic zero → §0.11 standing hypothesis; `Q≡X^q` mod π → §0.11 predicate; `W_OE(A)` with `V_π` on arbitrary `A` → VectorBundlesAndIsocrystals Layer 0 “Ramified coefficient rings and coefficient changes”; ghosts and uniqueness → §0.12 via §0.2 on `O_E[X]`; the `Q` identity → §0.12 universal ghosts; perfect limit → §0.11 congruence lemma.
- Automatic checks: all passed at this head. My own runs: the dependency check gave "94 roadmaps, 420 edges, 0 problem(s)", and the section check gave "0 finding(s) against e7f04467202c". Elaborating `Suggested.lean` with `lake env lean` gave 14 `sorry` warnings and nothing else. Of the signature leads, the "dropped" `hπ`/`hK` of the two Cohen statements appear as unnamed hypotheses, so they are false leads. The `IsScalarTower` binders of `ExactSquare` and `PatchingData` are in untouched, unaffected text, and the `kernel` clause already forces the square to commute.
- Fingerprint: §0.12 is recorded `strengthened`, which is right. The section now asserts uniqueness among natural maps and a new conditional law, and it names another object when `Q(0)≠0`.
- Pull request text: the title and description match the head, and each claim was checked (the counterexample, "only §0.12 changes", that PartII is the one consumer on main, and that §0.14 has `Q(0)=0`). No correction.
- Filed text: none found.

Overlap check: read RelativeFarguesFontainePartII, VectorBundlesAndIsocrystals, FarguesFontaineDiamonds, AInfCohomology and PadicHodgeTheory (main and open heads). The Q-twisted Witt vectors and the Q-Teichmüller lift are shared only with RelativeFarguesFontainePartII, which cites them; the owner is RelativeFarguesFontaine. Nothing else is shared.

Source independence: 4 passages compared (changed passages only: the lead statement, the new law, the route paragraph and the new Check) with 1 source, FF (2017) §1.2.2. The lead statement restates Proposition 1.2.7 in English in a form its content forces; no prose is rendered clause by clause. The other three passages have no counterpart in the source. Contents not compared: the change adds, removes and reorders no layer.

Research link: §0.12 is Fargues–Fontaine's Q-Teichmüller lift (Astérisque 406, 2018, Proposition 1.2.7). It feeds their Lubin–Tate lift (Lemme 1.2.9, Corollaire 1.2.10) and so the period rings of the Fargues–Fontaine curve that the roadmap's modification and G-bundle layers, and Fargues–Scholze geometrization, build on. This rests on the README Summary and on FF §1.2.2.

Scope: mainstream mathematics — the change corrects §0.12 against Fargues–Fontaine, *Courbes et fibrés vectoriels en théorie de Hodge p-adique*, Astérisque 406 (SMF, 2018), Proposition 1.2.7. I verified the venue on the SMF publication page and read the statement in the authors' 2017 copy. A correction adds no target; the author's name matches no source author.

## Not verifiable

- The description's references to a library error report and to a triage on the jobs board were not opened. Nothing in this review rests on them.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
