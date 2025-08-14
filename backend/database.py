
from pymongo import MongoClient
import os
from dotenv import load_dotenv

load_dotenv()

client = MongoClient(os.getenv("mongodb+srv://freelancer_user:K3y1MUwp0nITEQNk@freelanceapp.by3zfqt.mongodb.net/?retryWrites=true&w=majority&appName=FreelanceApp"))
db = client["freelance_db"]
jobs = db["jobs"]

def save_job(data):
    jobs.insert_one(data)

def get_all_jobs():
    return list(jobs.find({}, {"_id": 0}))

