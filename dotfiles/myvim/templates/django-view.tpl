from django.shortcuts import render
from django.views import View
from django.http import HttpResponse

class {{*camel_case_file*}}View(View):
    def get(self, request):
        # {{*cursor*}}
        return HttpResponse("Django View template")
{{*end*}}