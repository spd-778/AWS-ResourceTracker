# AWS Resource Tracker

A small shell script I wrote to get a quick list of what is running in my AWS account, without opening the console and checking each service one by one.

The script uses the AWS CLI to collect:

- EC2 instance IDs
- S3 buckets
- Lambda functions
- IAM users

It writes everything into a file called `resource_tracker.txt` in the folder where you run it. The EC2 list goes in first, and the S3, Lambda, and IAM output is added below it.

## Prerequisites

- Bash
- AWS CLI, installed and configured with credentials that can read EC2, S3, Lambda, and IAM (`aws configure`)
- `jq`, which the script uses to pull the instance IDs out of the EC2 output

## Usage

```bash
chmod +x aws-resource-tracker.sh
./aws-resource-tracker.sh
cat resource_tracker.txt
```

The script runs with `set -x`, so you will also see each command printed in the terminal as it runs. That is normal — the actual results are in `resource_tracker.txt`.

## Output

Illustrative example of what `resource_tracker.txt` contains (your values will be different):

```text
"<instance-id>"
"<instance-id>"
<date> <time> <bucket-name>
{
    "Functions": [
        ...
    ]
}
{
    "Users": [
        ...
    ]
}
```

## Known issue

The EC2 part currently uses a `jq` filter ending in `.InstanceId[]`, which fails because an instance ID is a single string, not a list. The S3, Lambda, and IAM sections still run. Removing the trailing `[]` from that filter fixes the EC2 list.

## Author

Sai Prathyusha Danthuluri
