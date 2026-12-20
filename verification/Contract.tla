---- MODULE Contract ----
\* sync: 24fb43fd68aaac85bfde338129306d2107c40af9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@24fb43f
\* anchor accepted: verification/model.k:5@24fb43f
\* anchor post: verification/model.k:5@24fb43f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,10,11,12,14,15,16,18,19,20,26,27,28,30,31,32,34,35,36,42,43,44,46,47,48,50,51,58,59,62,63}
Observed == {2,3,4,10,11,12,14,15,16,18,19,20,26,27,28,30,31,32,34,35,36,42,43,44,46,47,48,50,51,58,59,62,63}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@24fb43f
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
