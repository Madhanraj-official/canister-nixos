from django.db import models

class {{*camel_case_file*}}(models.Model):
    name = models.CharField(max_length=255)
    created_at = models.DateTimeField(auto_now_add=True)
    
    # {{*cursor*}}
    def __str__(self):
        return self.name
{{*end*}}