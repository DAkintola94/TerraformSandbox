resource random_string foodBar{
length = 8
upper = false
special = true
}

resource random_string anotherFood {
    length = 7
    upper = false
    special = true
}

locals {
  university_place = "${var.school_attended}-degree abtained: ${var.degree_gained}"
}