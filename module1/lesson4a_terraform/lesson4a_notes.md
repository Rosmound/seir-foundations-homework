# Lesson 4A notes

(Write every answer in your own words. The prompts below come from the homework. Delete each prompt once you have answered it.)

## What Terraform did
Write at least 5 sentences covering:
- What `terraform init` downloaded (AWS provider 3.76.1), and why it needed to.
- What `terraform plan` told you before anything changed (it said 1 to add).
- What `aws_vpc.app1` means: the type, the name, and how Terraform uses them.
- Where your state lived when you built it, and why you must not delete it.
- Anything that went wrong (screenshot blur, missing clock, wrong file) and how you fixed it.

### Mistakes I made
- Changing a file but forgetting to save it, so Terraform still saw the old VPC name (the error pointed at line 2 of `1-vpc.tf`).
- Not reading the error message properly. It names the file and the line, so I should read it before looking around.
- Leaving old names or CIDRs in some files (a typo, and a missed reference in `5-route.tf`), which I now catch by grepping before every plan.
- Reusing a stale `$PLAN` variable so a new plan overwrote the previous run's plan filenames.
- Taking screenshots without the menu-bar clock, or before the apply had finished.

### Commands I now know by heart
- `terraform init` downloads the AWS provider and sets up the folder so Terraform can run.
- `terraform validate` checks that the configuration is written correctly.
- `terraform fmt` tidies the formatting of my `.tf` files.
- `terraform apply` builds the infrastructure in AWS from my files.
- `terraform destroy` deletes everything Terraform built, so nothing keeps costing money.

## Remote state and the network
Write at least 5 sentences covering:
- Why the S3 bucket is built by a separate project (`bootstrap_state/`) instead of in `class_5/`.
- What `terraform init -migrate-state` moved, from where to where, and how `head-object` and exit code 0 proved it.
- Internet Gateway vs NAT gateway, and why the public and private route tables point at different ones.
- With one NAT gateway in 1a, what happens to the private subnets in 1b and 1c if 1a goes down?
- Why you destroyed the network at the end, and what you kept (the S3 bucket and `bootstrap_state/`) and why.

## My own VPC (BAM_8.1)
- VPC ID `vpc-00f1750fe37066fcb`, CIDR `10.195.0.0/16`.
- Where `Owner` and `Project` appear (`tags_all`, from `default_tags`) and where they don't (`tags`).
- 2-3 sentences: why a separate folder with its own state keeps the class VPC safe.
- One line: `app1` was already destroyed, so the console shows only the default VPC.

## 21 runs
My first run took about 30 to 40 minutes, because I was afraid of breaking something and having to troubleshoot errors. By around run 16 it was second nature: editing the configs and running the Terraform commands became routine, and by run 21 the whole process took about 2 minutes of my own time. That does not count the time Terraform spent applying and destroying or the time I spent on screenshots. The step that really got faster was my own part of the loop (editing the files and running init, plan, apply and destroy), not Terraform itself, because the NAT gateway still took roughly 2 minutes to create and about 1 minute to destroy every time.

The mistake that broke my runs most often was not saving a file after I changed it. For example, I changed the name from run15 to run16 and updated the CIDR, but I forgot to save, so Terraform's error said it could not find the old VPC name on line 2 of `1-vpc.tf`. I would open the file and still not notice it was unsaved, and sometimes I did not read the error message properly. What I learned is to save every file and read the error carefully, because it names the file and the line. I also started grepping for the old run name and CIDR before every plan to catch leftovers. Other slips along the way were a typo (`eun10`), a stale `$PLAN` variable that overwrote the previous run's plan filenames (I deleted the two mislabelled files, checked the earlier run's evidence was still in its folder, and re-planned), and screenshots without the menu-bar clock, which is why I redid run 20.

Renaming `aws_vpc.app1` to `aws_vpc.run01` would destroy and recreate the VPC because the resource address is its identity. The state file records what Terraform built under the address `aws_vpc.app1`. After the rename, the config no longer has `app1`, so Terraform plans to destroy it, and it sees a new `run01` that is not in state, so it plans to create it. Terraform does not know the two are the same VPC, because it compares the config (the desired state) with the state (what it has built), and it matches them by address.
