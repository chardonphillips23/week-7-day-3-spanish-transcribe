# Week 7 Day 3: Spanish transcription with Terraform

Extends the Day 3 Transcribe project with a Spanish (`es-US`) custom vocabulary and vocabulary filter. Brief: [Spanish language support](https://github.com/codeplatoon-devops/aico-challenges-w7/blob/main/day-3-tf-transcribe/challenge-1-spanish-language-support.md).

## Run it

Set your own `project_name` in [`terraform.tfvars`](terraform.tfvars), then:

```bash
terraform init
terraform apply              # the vocabularies take a few minutes
./scripts/spanish-job.sh     # makes Spanish audio, transcribes it, prints the text
terraform destroy
```

The script reads every resource name from `terraform output`, and deletes its own job and S3 bucket when it ends.

## Result

| | Text |
|---|---|
| Spoken | la **clave** no debe aparecer... El **secreto** debe ocultarse. El **token** es confidencial y el **código secreto** no se comparte. |
| Transcript | la `***` no debe aparecer... El `***` debe ocultarse. El `***` es confidencial y el `*** ***` no se comparte. |

| Step | Evidence |
|---|---|
| Format, validate, plan | [`01-plan.txt`](evidence/01-plan.txt) |
| Apply | [`02-apply.txt`](evidence/02-apply.txt) |
| Outputs; vocabulary `READY` and filter found in AWS | [`03-outputs-and-lookup.txt`](evidence/03-outputs-and-lookup.txt) |
| Job `COMPLETED`, with the full transcript | [`04-transcription-job.txt`](evidence/04-transcription-job.txt) |
| Cleanup | [`05-destroy.txt`](evidence/05-destroy.txt) |

## Notes

- **Vocabulary format:** phrases can't contain spaces or digits, so `buckets S3` becomes `buckets-S.-tres`.
- **Filter format:** I listed single words. `código secreto` is covered by `código` and `secreto`, each masked separately. The downside is that `código` is masked everywhere, even in harmless sentences.
- **Known limit:** "EC2" was transcribed as "sectos". I tried `instancias-E.C.-dos` and then `E.C.-dos` as its own phrase, with the same result. The other AWS terms came out correctly.
