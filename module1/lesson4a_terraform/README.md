# Lesson 4A: Terraform foundations (Week 9)

Student: rosbailey1 · Time zone: GMT (Europe/London)

## Week 7

- **Link to my Week 7 folder on GitHub:** https://github.com/Rosmound/seir-foundations-homework/tree/main/module1/lesson4_vpc
- Week 7 items added since: BAM_7.1, BAM_7.2a, BAM_7.2b, BAM_7.3a, BAM_7.3b and BAM_7.7 screenshots (`lesson4_vpc/screenshots/`). BAM_7.4, BAM_7.5 and BAM_7.6 are not finished yet.

## 7.4 Terraform build evidence

| Date (local) | Time zone | Region | VPC ID | CIDR | Terraform version | AWS provider version | `apply` result | Screenshots |
|---|---|---|---|---|---|---|---|---|
| 2026-12-12 | GMT | eu-west-1 | vpc-09dad77147e822c8d | 10.32.0.0/16 | 1.17.3 | 3.76.1 | Apply complete! Resources: 1 added, 0 changed, 0 destroyed. | `screenshots/tf_apply.jpg`, `screenshots/tf_vpc_console.jpg` |

## 8.6 Class 5 lab evidence

| Date (local) | Time zone | Bucket name (account number blurred) | State key | VPC ID | NAT gateway ID | Resources added (8.4) | Resources destroyed (8.5) | Screenshots |
|---|---|---|---|---|---|---|---|---|
| 2026-12-13 | GMT | seir-tfstate-XXXXXXXXXXXX-rosbailey1 | class5/terraform.tfstate | vpc-09dad77147e822c8d | nat-0b6a5069584c22cdc | 17 | 18 | `screenshots/tf_bootstrap.jpg`, `screenshots/tf_migrate.jpg`, `screenshots/tf_network_apply.jpg`, `screenshots/tf_network_console.jpg`, `screenshots/tf_destroy.jpg` |

## 10.5 The 21 runs

The CIDRs below start at my Week 7 CIDR (10.195.0.0/16) and go up by one in the second octet each run.

| Run | Date (local) | Terraform resource | `Name` tag | VPC CIDR | Plan file | Plan says | Destroyed? | Screenshot |
|---|---|---|---|---|---|---|---|---|
| 01 | 2026-12-15 | `aws_vpc.run01` | run01 | 10.195.0.0/16 | `tfplan-1797307504.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run01/run01_resource_map.jpg` |
| 02 | 2026-12-15 | `aws_vpc.run02` | run02 | 10.196.0.0/16 | `tfplan-1797369207.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run02/run02_resource_map.jpg` |
| 03 | 2026-12-15 | `aws_vpc.run03` | run03 | 10.197.0.0/16 | `tfplan-1797371866.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run03/run03_resource_map.jpg` |
| 04 | 2026-12-15 | `aws_vpc.run04` | run04 | 10.198.0.0/16 | `tfplan-1797372748.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run04/run04_resource_map.jpg` |
| 05 | 2026-12-15 | `aws_vpc.run05` | run05 | 10.199.0.0/16 | `tfplan-1797374294.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run05/run05_resource_map.jpg` |
| 06 | 2026-12-15 | `aws_vpc.run06` | run06 | 10.200.0.0/16 | `tfplan-1797375485.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run06/run06_resource_map.jpg` |
| 07 | 2026-12-15 | `aws_vpc.run07` | run07 | 10.201.0.0/16 | `tfplan-1797377531.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run07/run07_resource_map.jpg` |
| 08 | 2026-12-16 | `aws_vpc.run08` | run08 | 10.202.0.0/16 | `tfplan-1797461676.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run08/run08_resource_map.jpg` |
| 09 | 2026-12-16 | `aws_vpc.run09` | run09 | 10.203.0.0/16 | `tfplan-1797463015.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run09/run09_resource_map.jpg` |
| 10 | 2026-12-17 | `aws_vpc.run10` | run10 | 10.204.0.0/16 | `tfplan-1797528914.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run10/run10_resource_map.jpg` |
| 11 | 2026-12-17 | `aws_vpc.run11` | run11 | 10.205.0.0/16 | `tfplan-1797531357.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run11/run11_resource_map.jpg` |
| 12 | 2026-12-17 | `aws_vpc.run12` | run12 | 10.206.0.0/16 | `tfplan-1797534692.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run12/run12_resource_map.jpg` |
| 13 | 2026-12-17 | `aws_vpc.run13` | run13 | 10.207.0.0/16 | `tfplan-1797549977.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run13/run13_resource_map.jpg` |
| 14 | 2026-12-17 | `aws_vpc.run14` | run14 | 10.208.0.0/16 | `tfplan-1797550487.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run14/run14_resource_map.jpg` |
| 15 | 2026-12-17 | `aws_vpc.run15` | run15 | 10.209.0.0/16 | `tfplan-1797551794.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run15/run15_resource_map.jpg` |
| 16 | 2026-12-18 | `aws_vpc.run16` | run16 | 10.210.0.0/16 | `tfplan-1797556880.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run16/run16_resource_map.jpg` |
| 17 | 2026-12-18 | `aws_vpc.run17` | run17 | 10.211.0.0/16 | `tfplan-1797560040.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run17/run17_resource_map.jpg` |
| 18 | 2026-12-18 | `aws_vpc.run18` | run18 | 10.212.0.0/16 | `tfplan-1797560553.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run18/run18_resource_map.jpg` |
| 19 | 2026-12-18 | `aws_vpc.run19` | run19 | 10.213.0.0/16 | `tfplan-1797560970.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run19/run19_resource_map.jpg` |
| 20 | 2026-12-18 | `aws_vpc.run20` | run20 | 10.214.0.0/16 | `tfplan-1797569828.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run20/run20_resource_map.jpg` |
| 21 | 2026-12-18 | `aws_vpc.run21` | run21 | 10.215.0.0/16 | `tfplan-1797568353.txt` | 18 to add, 0 to change, 0 to destroy | Yes, 18 destroyed | `runs/run21/run21_resource_map.jpg` |

Max 7 runs per day (by plan timestamp, GMT): Dec 15 = 7 (runs 01-07), Dec 16 = 2 (runs 08-09), Dec 17 = 6 (runs 10-15), Dec 18 = 6 (runs 16-21). Run 21 was planned before run 20 because run 20 was redone for a missing screenshot clock.

## 12. Evidence table

| Item | File | Done? |
|---|---|---|
| Maarek SAA, Section 12 (Amazon S3 Introduction) quiz completed | `screenshots/Maarek_Section12_quiz.jpg` | Yes |
| Maarek SAA, Section 13 (Advanced Amazon S3) quiz completed | `screenshots/Maarek_Section13_quiz.jpg` | Yes |
| Udemy, Terraform certification course, Sections 3-4 | `screenshots/Udemy_TFCert_Section3_ticks.jpg` and `screenshots/Udemy_TFCert_Section4_ticks.jpg` (one per section, because both did not fit on one screen) | Yes |
| Udemy, AWS Terraform course, Section 2 (videos 10-16) and Section 3 | `screenshots/Udemy_AWSTF_Sections2-3.jpg` | No |
| Week 7, everything, including BAM_7.1-7.7 | `../lesson4_vpc/` | Partly (BAM_7.1, 7.2, 7.3 and 7.7 done; BAM_7.4, 7.5 and 7.6 still to do) |
| Terraform prerequisite check, every check passing | `screenshots/tf_prereq_check.jpg` | Yes |
| Terraform build: apply, state list, state show | `screenshots/tf_apply.jpg` | Yes |
| VPC `app1` in the console, `eu-west-1` | `screenshots/tf_vpc_console.jpg` | Yes |
| Terraform build evidence table (Section 7.4) | in this README | Yes |
| Notes: What Terraform did | `lesson4a_notes.md` | Yes |
| Class 5 lab: S3 bucket bootstrapped | `screenshots/tf_bootstrap.jpg` | Yes |
| Class 5 lab: state migrated to S3, exit code 0 | `screenshots/tf_migrate.jpg` | Yes |
| Class 5 lab: files 2-5 applied, 18 resources | `screenshots/tf_network_apply.jpg`, `screenshots/tf_network_console.jpg` | Yes |
| Class 5 lab: network destroyed with a reviewed plan | `screenshots/tf_destroy.jpg` | Yes |
| Class 5 lab evidence table (Section 8.6) | in this README | Yes |
| Notes: Remote state and the network | `lesson4a_notes.md` | Yes |
| 21 deployments: resource map + plan text for each run | `runs/run01/` ... `runs/run21/` | Yes |
| 21 deployments evidence table (Section 10.5) | in this README | Yes |
| Notes: 21 runs | `lesson4a_notes.md` | Yes |
| Terraform interview quiz (12 questions) | `terraform_interview_RosBailey.txt` | Partly (first version submitted; Q9-Q12 were AI-assisted and are being redone in my own words) |
| **BAM_8.1**: my own VPC built, checked, and destroyed | `screenshots/BAM_8.1.jpg` | Yes |
| Notes: My own VPC (BAM_8.1) | `lesson4a_notes.md` | Yes |

- **Link to my Week 7 folder on GitHub** (if Week 7 was already submitted): https://github.com/Rosmound/seir-foundations-homework/tree/main/module1/lesson4_vpc
- **Week 7 and Week 8 items I finished this week** (list them): Week 7: BAM_7.1, BAM_7.2a, BAM_7.2b, BAM_7.3a, BAM_7.3b and BAM_7.7 screenshots. Week 8: BAM_8.1 (my own VPC built, checked and destroyed). Still to do: BAM_7.4, BAM_7.5 and BAM_7.6, and the AWS Terraform Udemy screenshot.
- **My change control ticket key (BAM_9.4, extra credit):** not done
- **Did the prerequisite script pass on the first try? If not, what did you fix?** Yes, it passed on the first try. Nothing to fix.
- **My class VPC ID (`app1`) from Terraform:** vpc-09dad77147e822c8d
- **Confirmation that the class network (and its NAT gateway) is destroyed, and my S3 state bucket is kept:** Yes. The class network and its NAT gateway are destroyed, and my S3 state bucket is kept.
- **My practice VPC's CIDR (BAM_8.1), and confirmation that it's destroyed:** 10.195.0.0/16, destroyed (vpc-00f1750fe37066fcb)
