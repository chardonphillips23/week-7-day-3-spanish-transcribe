#!/bin/bash
# Creates Spanish audio with Polly, transcribes it with the Terraform-managed
# vocabulary and filter, prints the transcript, then deletes the job and bucket.
# Run from the project folder after terraform apply.
set -euo pipefail

REGION=$(terraform output -raw aws_region)
PROJECT=$(terraform output -raw project_name)
LANGUAGE=$(terraform output -raw spanish_language_code)
VOCABULARY=$(terraform output -raw spanish_vocabulary_name)
FILTER=$(terraform output -raw spanish_vocabulary_filter_name)

RUN_ID=$(date +%s)
JOB="${PROJECT}-spanish-job-${RUN_ID}"
BUCKET="${PROJECT}-spanish-audio-${RUN_ID}"
AUDIO=spanish-audio.mp3
TEXT="Amazon Web Services ofrece instancias EC2, funciones Lambda, buckets S3 y logs CloudWatch. Durante la revisión de seguridad, la clave no debe aparecer en la transcripción. El secreto debe ocultarse. El token es confidencial y el código secreto no se comparte."

cleanup() {
  aws transcribe delete-transcription-job --transcription-job-name "$JOB" --region "$REGION" 2>/dev/null || true
  aws s3 rb "s3://$BUCKET" --force --region "$REGION" >/dev/null 2>&1 || true
  echo "Deleted job $JOB and bucket $BUCKET"
}
trap cleanup EXIT

echo "Spoken text: $TEXT"
aws polly synthesize-speech --engine neural --voice-id Lupe --language-code es-US \
  --output-format mp3 --text "$TEXT" --region "$REGION" "$AUDIO" >/dev/null
aws s3 mb "s3://$BUCKET" --region "$REGION"
aws s3 cp "$AUDIO" "s3://$BUCKET/audio/$AUDIO" --region "$REGION" --no-progress

aws transcribe start-transcription-job \
  --transcription-job-name "$JOB" \
  --language-code "$LANGUAGE" \
  --media "MediaFileUri=s3://$BUCKET/audio/$AUDIO" \
  --settings "VocabularyName=$VOCABULARY,VocabularyFilterName=$FILTER,VocabularyFilterMethod=mask" \
  --region "$REGION" --query 'TranscriptionJob.TranscriptionJobStatus' --output text

STATUS=IN_PROGRESS
for _ in $(seq 1 60); do
  STATUS=$(aws transcribe get-transcription-job --transcription-job-name "$JOB" --region "$REGION" \
    --query 'TranscriptionJob.TranscriptionJobStatus' --output text)
  [[ "$STATUS" == COMPLETED || "$STATUS" == FAILED ]] && break
  sleep 5
done

aws transcribe get-transcription-job --transcription-job-name "$JOB" --region "$REGION" --output json \
  --query 'TranscriptionJob.{Job:TranscriptionJobName,Status:TranscriptionJobStatus,Language:LanguageCode,Settings:Settings,FailureReason:FailureReason}'
[[ "$STATUS" == COMPLETED ]] || exit 1

# The transcript URL is a temporary signed link, so it is never printed.
URL=$(aws transcribe get-transcription-job --transcription-job-name "$JOB" --region "$REGION" \
  --query 'TranscriptionJob.Transcript.TranscriptFileUri' --output text)
echo "Transcript:"
curl -fsS "$URL" | python3 -c 'import json,sys; print(json.load(sys.stdin)["results"]["transcripts"][0]["transcript"])'
