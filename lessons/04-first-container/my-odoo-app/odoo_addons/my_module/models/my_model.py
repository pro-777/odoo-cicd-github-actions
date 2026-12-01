from odoo import fields, models


class MyModel(models.Model):
    _name = "my.model"
    _description = "CI/CD Demo Model"

    name = fields.Char(required=True)
    note = fields.Text()
