#!/bin/bash -e

# Writes a deployment summary to the GitHub Actions job summary ($GITHUB_STEP_SUMMARY).
#
# Required environment variables:
#   ENVIRONMENT         - name of the environment being deployed to
#   JOB_STATUS          - overall status of the job (e.g. ${{ job.status }})
#   AWS_REGION          - AWS region of the stack
#   GITHUB_STEP_SUMMARY - provided by GitHub Actions
#
# Optional environment variables:
#   STEP_OUTCOMES       - newline separated "Label=outcome" pairs, one table row per line, in display order
#   STACK_NAME          - CloudFormation stack name (AWS section shows NOT_FOUND if unset)

stack_name="${STACK_NAME:-unknown}"
stack_id=""
status="NOT_FOUND"

if [ -n "${STACK_NAME:-}" ]; then
  stack_id=$(aws cloudformation describe-stacks --stack-name "${stack_name}" \
    --query 'Stacks[0].StackId' --output text 2> /dev/null || true)

  status=$(aws cloudformation describe-stacks --stack-name "${stack_name}" \
    --query 'Stacks[0].StackStatus' --output text 2> /dev/null || echo "NOT_FOUND")
fi

if [ -n "${stack_id}" ] && [ "${stack_id}" != "None" ]; then
  encoded_id=$(jq -rn --arg v "${stack_id}" '$v|@uri')
  link="[Open stack in AWS console](https://${AWS_REGION}.console.aws.amazon.com/cloudformation/home?region=${AWS_REGION}#/stacks/stackinfo?stackId=${encoded_id})"
else
  link="n/a (stack not found)"
fi

function write_status_table {
  if [[ $STEP_OUTCOMES ]]; then
    echo $'\n| Step | Status |'
    echo "| --- | --- |"
    while IFS='=' read -r label outcome; do
      if [ -n "${label}" ]; then
        echo "| ${label} | ${outcome} |"
      fi
    done <<< "${STEP_OUTCOMES}"
  fi
}

cat >> "${GITHUB_STEP_SUMMARY}" << EOF
## Job Status

**Overall**: ${JOB_STATUS}
$(write_status_table)

## AWS

| Field | Value |
| --- | --- |
| Environment | ${ENVIRONMENT} |
| Stack name | ${stack_name} |
| CloudFormation status | ${status} |
| Console | ${link} |
EOF
