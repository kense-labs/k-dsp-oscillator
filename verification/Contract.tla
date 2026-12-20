---- MODULE Contract ----
\* sync: d23e38403ef7ffdc13ef8190c6181b1b11fa6a89
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d23e384
\* anchor accepted: verification/model.k:5@d23e384
\* anchor post: verification/model.k:5@d23e384
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,5,8}
Observed == {2,5,8}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d23e384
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
