# Lesson 4A notes

(Write every answer in your own words. The prompts below come from the homework. Delete each prompt once you have answered it.)

## What Terraform did
Terraform init downloaded the AWS provider plugin that Terraform uses to communicate with AWS, at the version my 0-Auth.tf allows, and created the lock file that pins that version.

Terraform plan showed the desired environment I configured in my .tf files. It showed 1 resource that was going to be added (the VPC), and nothing in AWS had changed yet.

When I ran terraform apply it created the configured environment that was shown in the terraform plan output. It finished with "Apply complete! Resources: 1 added, 0 changed, 0 destroyed."

Afterwards I opened the VPC in the AWS console in eu-west-1 (Ireland). It showed vpc-09dad77147e822c8d named app1, state Available, with CIDR 10.32.0.0/16. The tags Name, Owner, Service and Planet matched what I had written in my Terraform file, which is how I knew this VPC was the one Terraform built.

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
I built the S3 bucket in a separate `bootstrap_state/` folder to solve the chicken-and-egg problem: Terraform needs the bucket to already exist before it can store a state file in it. Separating them also protects the state during cleanup: when I run `terraform destroy` inside `class_5/`, Terraform tears down the lab environment without trying to delete the S3 bucket that is holding its state file.

`terraform init -migrate-state` transferred the state from the local `terraform.tfstate` file on my machine to the remote S3 bucket, under the key `class5/terraform.tfstate`. `head-object` checked the state file's metadata inside the S3 bucket, and exit code `0` confirmed the command succeeded without a "not found" error, which proves the file is there.

The internet gateway lets the subnets send outbound traffic to, and receive inbound traffic from, the public internet, with the route table playing its part as well. The NAT gateway lets the private subnets send outbound traffic to the public internet without exposing their resources and servers to it. The public and private route tables point at different gateways because the private subnets hold resources that should stay private, while the public subnet needs to communicate with the public internet.

With one NAT gateway in 1a, if 1a goes down the private subnets in 1b and 1c lose outbound access to the public internet, because that one NAT was what they both relied on. One NAT gateway is a single point of failure.

I destroyed the network resources at the end to stop the hourly NAT billing, while keeping the S3 bucket and `bootstrap_state/` because storage costs practically nothing and lets me reuse the remote backend later.

## My own VPC (BAM_8.1)
- VPC ID `vpc-00f1750fe37066fcb`, CIDR `10.195.0.0/16`.
- Where `Owner` and `Project` appear (`tags_all`, from `default_tags`) and where they don't (`tags`).
- 2-3 sentences: why a separate folder with its own state keeps the class VPC safe.
- One line: `app1` was already destroyed, so the console shows only the default VPC.

## 21 runs
My first run took about 30 to 40 minutes, because I was afraid of breaking something and having to troubleshoot errors. By around run 16 it was second nature: editing the configs and running the Terraform commands became routine, and by run 21 the whole process took about 2 minutes of my own time. That does not count the time Terraform spent applying and destroying or the time I spent on screenshots. The step that really got faster was my own part of the loop (editing the files and running init, plan, apply and destroy), not Terraform itself, because the NAT gateway still took roughly 2 minutes to create and about 1 minute to destroy every time.

The mistake that broke my runs most often was not saving a file after I changed it. For example, I changed the name from run15 to run16 and updated the CIDR, but I forgot to save, so Terraform's error said it could not find the old VPC name on line 2 of `1-vpc.tf`. I would open the file and still not notice it was unsaved, and sometimes I did not read the error message properly. What I learned is to save every file and read the error carefully, because it names the file and the line. I also started grepping for the old run name and CIDR before every plan to catch leftovers. Other slips along the way were a typo (`eun10`), a stale `$PLAN` variable that overwrote the previous run's plan filenames (I deleted the two mislabelled files, checked the earlier run's evidence was still in its folder, and re-planned), and screenshots without the menu-bar clock, which is why I redid run 20.

Renaming `aws_vpc.app1` to `aws_vpc.run01` would destroy and recreate the VPC because the resource address is its identity. The state file records what Terraform built under the address `aws_vpc.app1`. After the rename, the config no longer has `app1`, so Terraform plans to destroy it, and it sees a new `run01` that is not in state, so it plans to create it. Terraform does not know the two are the same VPC, because it compares the config (the desired state) with the state (what it has built), and it matches them by address.
