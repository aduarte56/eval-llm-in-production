[33mcommit 98645f3354dcaec0c0d9a3debde76dacba3ab984[m[33m ([m[1;36mHEAD -> [m[1;32mfix/structured_logging[m[33m, [m[1;31morigin/fix/structured_logging[m[33m)[m
Author: Ubuntu <ubuntu@ip-172-31-20-79.eu-west-1.compute.internal>
Date:   Sat Dec 26 19:21:57 2026 +0000

    First attempt at exercise 3

[33mcommit 53b3fc41ed0479701be3c60a18327a86fb5c3f37[m
Author: Ubuntu <ubuntu@ip-172-31-20-79.eu-west-1.compute.internal>
Date:   Sat Dec 26 19:19:29 2026 +0000

    First attempt at exercise 3

[33mcommit be880754834eda385c5d6ef080692f2f22fe56cf[m[33m ([m[1;31morigin/main[m[33m, [m[1;31morigin/HEAD[m[33m, [m[1;32mmain[m[33m)[m
Author: Ubuntu <ubuntu@ip-172-31-28-137.eu-west-1.compute.internal>
Date:   Sat Dec 26 12:51:40 2026 +0000

    Exercise 1 solution

[33mcommit 82107ebbe646cd7a7b8ef5e8c0c05859ac2dce0a[m
Merge: e5ba452 d2f1894
Author: Sébastien SIME <70714156+ssime-git@users.noreply.github.com>
Date:   Thu Dec 10 08:18:14 2026 +0100

    Merge pull request #11 from DataScientest/fix/no-ref/env-example
    
    fix: #no-ref code de départ de l'examen : modèle par défaut, .env.example, compteur

[33mcommit d2f1894c0f5f8e2b490fb05d714181340257c992[m[33m ([m[1;31morigin/fix/no-ref/env-example[m[33m)[m
Author: Sebastien SIME <seb.sime@gmail.com>
Date:   Thu Dec 10 07:02:12 2026 +0000

    fix: #no-ref default model lookup when the request has no model

[33mcommit 2cd9c9d9206b261c4e09d68fb116d0c36640526d[m
Author: Sebastien SIME <seb.sime@gmail.com>
Date:   Thu Dec 10 06:54:12 2026 +0000

    fix: #no-ref count a blocked prompt only once in the security metrics

[33mcommit e1a26995948ecf7fa89bb72cdae4db81f25dc9c5[m
Author: Sebastien SIME <seb.sime@gmail.com>
Date:   Thu Dec 10 06:44:23 2026 +0000

    fix: #no-ref .env.example aligned with docker-compose and pydantic-settings

[33mcommit e5ba452a7c56b6b7435561b675ad01f73e958221[m
Merge: d2ee64d c028bf6
Author: Sébastien SIME <70714156+ssime-git@users.noreply.github.com>
Date:   Mon Nov 23 10:58:38 2026 +0100

    Merge pull request #10 from DataScientest/fix/no-ref/exam-required-bonus
    
    feat: required exercises 1-3, bonus 4-6, English instructions, working models

[33mcommit c028bf69859454b057a8c3368d6380ab19d76f0b[m[33m ([m[1;31morigin/fix/no-ref/exam-required-bonus[m[33m)[m
Author: ssime-git <seb.sime@gmail.com>
Date:   Mon Nov 23 10:44:55 2026 +0100

    feat: #no-ref required exercises 1-3, bonus 4-6, English instructions and checks
    
    - New order: required 1 secure config (30), 2 error handling and retry
      (35), 3 structured logging (35); bonus 4 graceful shutdown, 5 timeouts
      and limits, 6 health checks (+10 each). Validation at 60/100 on 1-3.
    - docs/EXAM.md is now in English, docs/EXAM_fr.md in French, with hints
      pointing to the related course chapters.
    - scripts/check_exercise.sh <1-6>: one check per exercise. Every check
      fails on the starting code and passes on the reference solution (the
      previous mise tests passed exercises 1 to 4 on the untouched code).
    - Starting points for the required exercises: utils/retry.py and
      middleware/request_id.py; TODO markers renumbered.
    - README: single grading rule, exercise table and testing section.

[33mcommit 327a67d3cff2e67084b810d5176ba8028d13c72a[m
Author: ssime-git <seb.sime@gmail.com>
Date:   Mon Nov 23 10:30:49 2026 +0100

    fix: #no-ref replace retired Groq models and broken container healthchecks
    
    - groq/moonshotai/kimi-k2-instruct and groq/llama3-8b-8192 no longer exist
      on Groq: every LLM call failed. Use production models gpt-oss-120b
      (groq-primary) and gpt-oss-20b (groq-backup), reasoning_effort low.
    - gemini-2.0-flash-exp replaced by gemini-2.5-flash.
    - API, LiteLLM and Qdrant healthchecks called curl, which is not installed
      in their images: containers stayed unhealthy forever.

[33mcommit d2ee64d039e8520890b540476a14c5494f447ba8[m
Author: ssime-git <sebastien.s@datascientest.com>
Date:   Fri Aug 7 17:10:38 2026 +0200

    LLMOps production readiness exam
    
    Stack LLMOps complete (FastAPI, LiteLLM, Qdrant, MLflow, monitoring)
    contenant 6 mauvaises pratiques a corriger. Voir docs/EXAM.md.
