from model import predict_age_gender
import glob

png_jpg_file = glob.glob("./images/*.png") + glob.glob("./images/*.jpg")
result_age = []
result_gender = []
for path in png_jpg_file:
    result = predict_age_gender(path)
    result_age.append(result['age'])
    result_gender.append(result['gender'])

for age, gender in zip(result_age, result_gender):
    print (f"Age:  {age}, Gendeg: {gender}")
#result = predict_age_gender("maxim.jpg")
#print(f"Age: {result['age']}, Gender: {result['gender']}")