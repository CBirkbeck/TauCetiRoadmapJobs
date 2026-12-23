# Review of RelativeFarguesFontaine (pull request #8323 at 914ad03)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `e7f0446`. The revised §0.12 was recomputed and read against its source, and it is correct: the lift is the unique natural map with ordinary ghosts `Q_n(a)`, as Fargues–Fontaine Proposition 1.2.7 states it; it is the transport of `(a,0,…)` exactly when the extra sum `Σπ^iQ_(n−i)(0)` vanishes, in particular when `Q(0)=0`; the Dwork route over `O_E[X]` fits §0.2 as stated; the new Check computes as written. §0.14 and the one consumer on main, RelativeFarguesFontainePartII, are unaffected. Accepted, with one small correction (the Conventions still call the lift "transported") and two format notes, none blocking; the previous review made the same three remarks at this head, which is unchanged. Nothing is left for a human to decide.

## C01 — The Conventions still call the Q-Teichmüller lift "transported", which the revised §0.12 makes true only when `Q(0)=0`

The sentence "Its transported Teichmüller lift need not be multiplicative" (Conventions, coefficients and Witt vectors, line 31) describes the lift by the construction this change replaces. A reader who stops at the Conventions takes `[a]_Q` to be the image of `(a,0,…)`; for `Q=X^q+π` it is not, as the new Check of §0.12 shows (`w_2` of the transport of `(0,0,…)` is `π^q+π+π²`, that of `[0]_Q` is `π^q+π`). Would "Its Q-Teichmüller lift (§0.12) need not be multiplicative" do? The assertion about multiplicativity is right as it stands.

## N01 — In the new Check of §0.12 (line 218), "second ghost" would be clearer as `w_2`

The same bullet names `w_1` by its index, and the two vectors first differ at `w_2` (at `w_1` both give `π`); "second" read from `w_0` would point at `w_1`.

## N02 — The *Needs:* line of §0.12 (line 226) carries the same supplier-contract link twice

One `[supplier contract](#ramified-coefficient-inputs)` is enough.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §0.12 lead: unique natural `[−]_Q:A→W_OE(A)` with `w_n([a]_Q)=Q_n(a)` | `A=O_E[X]`, `σ:X↦X^q`; `A=𝔽_q` | A natural map is fixed by its value at `X∈O_E[X]`, where ghosts are injective. On `𝔽_q` all ghosts of `(0,1,0,…)` and `(0,0,…)` are 0 | exists; unique among natural maps only, as stated | none |
| route: `Q_(n+1)(X)≡Q_n(X^q)` mod `π^(n+1)` | n=0,1; `Q=X^q+π` | n=0: `Q(X)−X^q∈π`. n=1: `(X^q+π)^q−X^(q²)∈π²` since `q∈π`. General: Lemme 1.2.6 applied n times to `Q(X)≡X^q` | true | none |
| §0.2 criterion applied to `O_E[X]`, `σ=X↦X^q` | Lean hypotheses of `ramifiedDworkCriterion` | `σ(f)≡f^q` mod π since `c^q≡c` in `O_E/π`; π regular; image condition `π^(n+1)∣y_(n+1)−σ(y_n)` is the README congruence verbatim | hypotheses met | none |
| `w_(n,Q)(a,0,…)=Q_n(a)+Σ_(1≤i≤n−1)π^iQ_(n−i)(0)` | n=0,1,2 | n=0: `a`. n=1: `Q(a)+πQ_0(0)=Q(a)`. n=2: `Q_2(a)+πQ(0)`; the `i=n` term is `π^n·0` | true | none |
| new law: `Q(0)=0` ⇒ `[a]_Q` is the image of `(a,0,…)` | `Q=X^q`, `(1+X)^p−1`, `X^q+π` | first two: `Q_k(0)=0`, twisted ghosts `Q_n(a)`. Third: differ at n=2 by `πQ(0)=π²≠0` in `O_E` | true; hypothesis cannot be dropped | none |
| new Check: `Q=X^q+π`, `A=O_E`, `a=0` | n=1,2 | `w_1([0]_Q)=Q(0)=π≠0`; transport `w_2=Q_2(0)+π·π`; `[0]_Q` has `w_2=Q_2(0)=π^q+π` | true | N01 |
| `Q([a]_Q)=[Q(a)]_Q` | ghosts, any Q | `w_n` is an `O_E`-algebra map: left `Q(Q_n(a))`, right `Q_n(Q(a))`, both `Q_(n+1)(a)` | true over `O_E[X]`, hence all A | none |
| unique `V_π` expansion with `Q(0)≠0` | `Q=X^q+π` | coordinate 0 of `[a]_Q` is `w_0=a`, so `x−[x_0]_Q∈V_πW`; `[a]_Q≡[b]_Q` mod `V_π` iff `a=b` | true | none |
| perfect limit `[a]_Q=lim Q_n(â_n)` | A perfect over `𝔽_q` | in A, `Q(b)=b^q`, so `Q_n([a^(q^−n)]_Q)=[a]_Q`; other lifts agree mod `π^(n+1)` by Lemme 1.2.6 | true, no use of `Q(0)` | none |
| Check `[1]_Q=−1` at `p=2`, `Q=(1+X)²−1` | `a=b=1∈𝔽₂` | `[1]_Q=[0]−1=−1`; `[1·1]_Q=−1`, `[1]_Q²=1`; `−1≠1` in `ℤ₂` | true | none |
| §0.14 (needs §0.12) | `Q≡πX` mod `X²` | `Q(0)=0`: both descriptions agree; its route uses the limit formula only | unaffected | none |
| Conventions line 31, "transported" lift | `Q=X^q+π`, `a=0` | transport `w_2=π^q+π+π²`; lift `w_2=π^q+π` | out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.12 | VectorBundlesAndIsocrystals Layer 0, “Ramified coefficient rings and coefficient changes” (through the supplier contract “Ramified coefficient inputs”) | yes, on main | yes: `W_OE(A)` on every `O_E`-algebra, ghosts, functoriality, `V_π` | the citation is unchanged by this pull request |

- Source locators checked against the text, 2: FF (2017) Proposition 1.2.7 and Exemple 1.2.8 (printed pp. 57–58; FF2017 lines 2361–2380), and Proposition 1.2.4 with Lemmes 1.2.5–1.2.6 (printed pp. 56–57; lines 2324–2354), read in the copy on Fontaine's page. The proposition gives the lift as the unique natural map with ghost vector `(Q_n(a))`, the `Q` identity, the `V_π` expansion and the perfect limit. None of the fifteen seeded-sample targets lies in the changed or affected passages (§0.12, §0.14, Conventions line 31); the README flags no locator as unverified.
- Library declarations opened, 4: `TauCeti.RamifiedWittVector.dworkLift`, `ghostComponent_dworkLift`, `dworkLift_unique` (`TauCeti/RingTheory/WittVector/Ramified/DworkLift.lean`) and the roadmap's own `ramifiedDworkCriterion`. A search of the pinned Tau Ceti Witt-vector files finds no Q-twisted Witt ring and no Q-Teichmüller lift, so §0.12 restates nothing.
- Cross-roadmap citations resolved: RelativeFarguesFontainePartII is the only roadmap on main citing §§0.11–0.12; its supplier statement for §0.12 asks for the ghosts `Q_n(a)`, the `Q` identity, the `V_π` expansion and the perfect limit, all kept. The open pull request that divides this roadmap's large layers merges cleanly with this head.
- Downstream use: the Q-Teichmüller lift as §0.14 and RelativeFarguesFontainePartII consume it, 5 clauses: `Q≡X^q` mod π → §0.11; `W_OE(A)` and `V_π` on arbitrary `A` → VectorBundlesAndIsocrystals Layer 0; ghosts and uniqueness → §0.12 by §0.2 on `O_E[X]`; `Q` identity → §0.12; perfect limit → §0.11 congruence lemma.
- Automatic checks: all passed. My runs: dependency check "98 roadmaps, 424 edges, 0 problem(s)"; section check "0 finding(s) against e7f04467202c"; `lake env lean` on `Suggested.lean`: 14 `sorry` warnings and nothing else. The change touches no Lean declaration; the four signature leads lie in untouched, unaffected declarations.
- Fingerprint: §0.12 is recorded `strengthened`, correctly: it gains uniqueness among natural maps and a conditional law, and names another vector when `Q(0)≠0`.
- Pull request text: title and description agree with the head (the counterexample, "only §0.12 changes", `Suggested.lean` untouched, §0.14 has `Q(0)=0`, PartII the one citing roadmap on main). No remark.
- Filed text: none found.

Overlap check: read RelativeFarguesFontainePartII, VectorBundlesAndIsocrystals, FarguesFontaineDiamonds; the Q-Teichmüller lift is shared only with RelativeFarguesFontainePartII, which cites it; owner RelativeFarguesFontaine (characteristic zero), PartII §0.1 the equal-characteristic lift.

Source independence: 4 passages compared (changed passages only: the lead statement, the new law, the route paragraph, the new Check) with 1 source, FF (2017) §1.2.2; none shared: the lead restates Proposition 1.2.7 in a form its content forces, the other three have no counterpart there. Contents not compared: the change adds, removes and reorders no layer.

Research link: §0.12 is the Q-Teichmüller lift of Fargues–Fontaine (Astérisque 406, 2018, Proposition 1.2.7), which gives their Lubin–Tate lift (Lemme 1.2.9, Corollaire 1.2.10) and so the period rings of the curve that the roadmap's later layers and Fargues–Scholze use; rests on the README Summary and FF §1.2.2.

Scope: mainstream mathematics — the change corrects §0.12 against Fargues–Fontaine, *Courbes et fibrés vectoriels en théorie de Hodge p-adique*, Astérisque 406 (SMF, 2018), Proposition 1.2.7. I verified the venue on the SMF publication page and read the statement in the authors' 2017 copy. A correction adds no target; the author's name matches no source author.

## Not verifiable

- The description's references to a library error report and its triage were not opened; nothing in this review rests on them.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
