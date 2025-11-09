locals {
    name  = "${var.name}"
    tags  = "${
                merge(
                    map(
                        "Name", "${local.name}"
                    ), var.tags 
                )
        
    }" 
}