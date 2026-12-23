Triage (claude) of REPORT-RelativeFarguesFontaine~1 at 3a94d36
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/RelativeFarguesFontaine/README.md` §0.12 (the anchor is still
present on main, unchanged from the commit the reporter read) defines `[a]_Q` as the image of the twisted
vector `(a,0,…)` under the ghost-preserving comparison `W_(O_E,Q,π)(A)≃W_(O_E,π)(A)` of §0.11, and in the
same item requires `w_n([a]_Q)=Q_n(a)` and `Q([a]_Q)=[Q(a)]_Q`. The only hypothesis on `Q` in §0.11 and
§0.12 is the coefficientwise congruence `Q≡X^q` modulo `π`; `Q(0)=0` is not assumed (it enters only in
§0.14, through `Q≡πX` mod `X²`). The proof sketch line "Apply the twisted comparison
to coordinate-zero representatives" repeats the same definition.

**Checked by hand.** With the §0.11 twisted ghost `w_(n,Q)(x)=Σ_(i≤n)π^i Q_(n−i)(x_i)`, the vector
`x=(a,0,0,…)` has

- `w_(0,Q)(x)=a`, `w_(1,Q)(x)=Q(a)+π·Q_0(0)=Q(a)`,
- `w_(2,Q)(x)=Q_2(a)+π·Q(0)+π²·Q_0(0)=Q_2(a)+π·Q(0)`,
- in general `w_(n,Q)(x)=Q_n(a)+Σ_(1≤i≤n−1)π^i Q_(n−i)(0)`.

Since the comparison preserves ghosts, the transported vector has ordinary ghost components equal to these.
Take `Q=X^q+π` (it satisfies `Q≡X^q` mod `π`), `A=O_E`, `a=0`: the second ghost of the transported vector is
`Q_2(0)+π²`, while the required value is `Q_2(0)`; `π²≠0` in `O_E` (characteristic zero). So the transported
vector does not have ghosts `Q_n(a)`, and since `O_E` is `π`-torsion free the ghost map is injective there,
so the transported vector is a different element from the one with ghosts `Q_n(a)`. The two clauses of §0.12
are therefore inconsistent for this `Q`. Conversely, if `Q(0)=0` then `Q_k(0)=0` for all `k`, the extra sum
vanishes, and the transport description is correct. The roadmap's own checks (`Q=X^q`, `Q=(1+X)^p−1`) both
have `Q(0)=0`, which is why they do not detect the defect.

**Source.** I read the corrected Fargues–Fontaine text (fetched for this triage; §1.2.2, printed pp. 8–10).
The hypothesis on `Q` there is only `Q≡X^q` modulo `π`. Proposition 1.2.7 does not define `[−]_Q` by
transporting `(a,0,…)`: it asserts existence and uniqueness of a map `A→W_OE(A)`, natural in the
`O_E`-algebra `A`, with ghost vector `(Q_n(a))_n`, then lists `Q([a]_Q)=[Q(a)]_Q`, the unique `V_π`
expansion, and the perfect-case limit formula. Exemple 1.2.8 gives the two examples the roadmap lists. So
the transport definition is the roadmap's own wording, not the source's, and the source statement is the
ghost characterisation, valid for every `Q` with `Q≡X^q` mod `π`.

**Pinned libraries.** The pinned Tau Ceti has ramified Witt vectors (`TauCeti/RingTheory/WittVector/Ramified/`)
but no Witt-valued `Q`-Teichmüller lift, so nothing pinned contradicts or decides the claim;
`TauCetiRoadmap/RelativeFarguesFontaine/Suggested.lean` has no statement of `[a]_Q`.

**Taken from the reporter (as data, not relied on for the verdict).** The merged commit's message says the
lift was defined by ghost components `Q_n(a)` with universal coordinates from the ramified Dwork criterion,
and that the transport description (`ramifiedEquiv_symm_twistedTeichmuller`) is proved under `Q(0)=0`. This
agrees with the computation above. I did not elaborate those declarations.

## Correction

Layer 0, `TauCetiRoadmap/RelativeFarguesFontaine/README.md`, §0.12 "Q-Teichmuller lift" (no change to
`Suggested.lean`; the generality of the item, every `Q≡X^q` modulo `π`, is kept).

- Lead sentence. Replace the transport definition by the ghost characterisation: `[−]_Q:A→W_OE(A)` is the
  unique map natural in the `O_E`-algebra `A` whose ordinary ghost components are `w_n([a]_Q)=Q_n(a)`. Its
  coordinates are universal polynomials in `a` over `O_E`, obtained from the ramified Dwork criterion on the
  torsion-free algebra `O_E[X]` (the sequence `Q_n(X)` satisfies the Dwork congruences by the §0.11 lemma
  `Q(x)≡Q(y)` mod `π^(i+1)`), and specialised to arbitrary `A`; uniqueness is among natural maps, since the
  ghost map is not injective on algebras with `π`-torsion. The remaining clauses (`Q([a]_Q)=[Q(a)]_Q`, unique
  `V_π` expansion, perfect-case `π` expansion and limit, non-multiplicativity) stand as written.
- Add as a law, with its hypothesis: if `Q(0)=0`, then `[a]_Q` is the image of the twisted vector `(a,0,…)`
  under the comparison of §0.11. Without `Q(0)=0` this fails: in general the twisted coordinates of `[a]_Q`
  are not `(a,0,…)`, because `w_(n,Q)(a,0,…)=Q_n(a)+Σ_(1≤i≤n−1)π^i Q_(n−i)(0)`.
- Proof sketch. Replace "Apply the twisted comparison to coordinate-zero representatives" by: construct the
  universal vector over `O_E[X]` from the Dwork criterion and specialise; under `Q(0)=0` identify it with the
  transport of `(a,0,…)` by comparing ghosts over `O_E[X]`.
- Checks. Add: for `Q=X^q+π`, `A=O_E`, `a=0`, the transport of `(0,0,…)` has second ghost `Q_2(0)+π²`, not
  `Q_2(0)`, and `[0]_Q≠0` since `w_1([0]_Q)=π`.

No later item needs restating: §0.14 (Lubin–Tate Teichmüller lift) assumes `Q≡πX` mod `X²`, hence `Q(0)=0`, where both
descriptions agree.
