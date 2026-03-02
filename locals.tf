locals {
    common_tags = {
        Project = var.project
        Environment = var.environment
        Terrfaform = "true"
    }

    vpc_final_tags = merge(
        local.common_tags,
        {
            Name = "${var.project}-${var.environment}"
        },
        var.vpc_tags
    )
}