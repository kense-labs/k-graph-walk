---- MODULE Contract ----
\* sync: da95cc78a16be2c2a3ca812487b6e83a7e31dbab
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@da95cc7
\* anchor accepted: verification/model.k:5@da95cc7
\* anchor post: verification/model.k:5@da95cc7
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9,10,12,13,14,15,17,18,19,20}
Observed == {7,8,9,10,12,13,14,15,17,18,19,20}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@da95cc7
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
