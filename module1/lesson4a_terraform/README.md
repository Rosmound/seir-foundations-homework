# Lesson 4A: Terraform foundations (Week 9)

Student: rosbailey1 · Time zone: GMT (Europe/London)

## Week 7

- **Link to my Week 7 folder on GitHub:** (paste the link here, or write "finished this week")
- Week 7 items added or fixed since: (list them, or write "none")

## 7.4 Terraform build evidence

| Date (local) | Time zone | Region | VPC ID | CIDR | Terraform version | AWS provider version | `apply` result | Screenshots |
|---|---|---|---|---|---|---|---|---|
| 2026-12-12 | GMT | eu-west-1 | vpc-09dad77147e822c8d | 10.32.0.0/16 | 1.17.3 | 3.76.1 | Apply complete! Resources: 1 added, 0 changed, 0 destroyed. | `screenshots/tf_apply.jpg`, `screenshots/tf_vpc_console.jpg` |

## 8.6 Class 5 lab evidence

| Date (local) | Time zone | Bucket name (account number blurred) | State key | VPC ID | NAT gateway ID | Resources added (8.4) | Resources destroyed (8.5) | Screenshots |
|---|---|---|---|---|---|---|---|---|
| 2026-12-13 | GMT | seir-tfstate-XXXXXXXXXXXX-rosbailey1 | class5/terraform.tfstate | vpc-09dad77147e822c8d | nat-0b6a5069584c22cdc | 17 | 18 | `screenshots/tf_bootstrap.jpg`, `screenshots/tf_migrate.jpg`, `screenshots/tf_network_apply.jpg`, `screenshots/tf_network_console.jpg`, `screenshots/tf_destroy.jpg` |

## 10.5 The 21 runs

Fill in each row right after the run. The CIDRs below start at my Week 7 CIDR (10.195.0.0/16) and go up by one in the second octet each run.

| Run | Date (local) | Terraform resource | `Name` tag | VPC CIDR | Plan file | Plan says | Destroyed? | Screenshot |
|---|---|---|---|---|---|---|---|---|
| 01 | 2026-12-15 | `aws_vpc.run01` | run01 | 10.195.0.0/16 | `tfplan-1797307504.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run01/run01_resource_map.jpg` |
| 02 | 2026-12-15 | `aws_vpc.run02` | run02 | 10.196.0.0/16 | `tfplan-1797369207.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run02/run02_resource_map.jpg` |
| 03 | 2026-12-15 | `aws_vpc.run03` | run03 | 10.197.0.0/16 | `tfplan-1797371866.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run03/run03_resource_map.jpg` |
| 04 | 2026-12-15 | `aws_vpc.run04` | run04 | 10.198.0.0/16 | `tfplan-1797372748.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run04/run04_resource_map.jpg` |
| 05 | 2026-12-15 | `aws_vpc.run05` | run05 | 10.199.0.0/16 | `tfplan-1797374294.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run05/run05_resource_map.jpg` |
| 06 | 2026-12-15 | `aws_vpc.run06` | run06 | 10.200.0.0/16 | `tfplan-1797375485.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run06/run06_resource_map.jpg` |
| 07 | 2026-12-15 | `aws_vpc.run07` | run07 | 10.201.0.0/16 | `tfplan-1797377531.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run07/run07_resource_map.jpg` |

## 12. Evidence table

| Item | File | Done? |
|---|---|---|
| Maarek SAA, Section 12 (Amazon S3 Introduction) quiz completed | `screenshots/Maarek_Section12_quiz.jpg` | No |
| Maarek SAA, Section 13 (Advanced Amazon S3) quiz completed | `screenshots/Maarek_Section13_quiz.jpg` | No |
| Udemy, Terraform certification course, Sections 3-4 | `screenshots/Udemy_TFCert_Sections3-4.jpg` | No |
| Udemy, AWS Terraform course, Section 2 (videos 10-16) and Section 3 | `screenshots/Udemy_AWSTF_Sections2-3.jpg` | No |
| Week 7, everything, including BAM_7.1-7.7 | `../lesson4_vpc/` | No |
| Terraform prerequisite check, every check passing | `screenshots/tf_prereq_check.jpg` | No (retake with clock) |
| Terraform build: apply, state list, state show | `screenshots/tf_apply.jpg` | Yes |
| VPC `app1` in the console, `eu-west-1` | `screenshots/tf_vpc_console.jpg` | Yes |
| Terraform build evidence table (Section 7.4) | in this README | Yes |
| Notes: What Terraform did | `lesson4a_notes.md` | No |
| Class 5 lab: S3 bucket bootstrapped | `screenshots/tf_bootstrap.jpg` | No (finish blur) |
| Class 5 lab: state migrated to S3, exit code 0 | `screenshots/tf_migrate.jpg` | Yes |
| Class 5 lab: files 2-5 applied, 18 resources | `screenshots/tf_network_apply.jpg`, `screenshots/tf_network_console.jpg` | Yes |
| Class 5 lab: network destroyed with a reviewed plan | `screenshots/tf_destroy.jpg` | No (retake with plan line) |
| Class 5 lab evidence table (Section 8.6) | in this README | Yes |
| Notes: Remote state and the network | `lesson4a_notes.md` | No |
| 21 deployments: resource map + plan text for each run | `runs/run01/` ... `runs/run21/` | No |
| 21 deployments evidence table (Section 10.5) | in this README | No |
| Notes: 21 runs | `lesson4a_notes.md` | No |
| Terraform interview quiz (12 questions) | `terraform_interview_YourNameHere.txt` | No |
| **BAM_8.1**: my own VPC built, checked, and destroyed | `screenshots/BAM_8.1.jpg` | Yes |
| Notes: My own VPC (BAM_8.1) | `lesson4a_notes.md` | No |
