import requests

url = 'http://localhost:8000/predict'

# client = {
#     "lead_source": "organic_search",
#     "number_of_courses_viewed": 4,
#     "annual_income": 80304.0
# }


client = {
    "lead_source": "organic_search",
    "number_of_courses_viewed": 4,
    "annual_income": 80304.0
}

response = requests.post(url, json=client).json()
predictions = response

print(predictions['conversion_probability'])
if predictions['converted']:
    print('customer is likely to subscribe')
else:
    print('customer is not likely subscribe, send promotional offers')
