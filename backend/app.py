from flask import Flask, request, jsonify
from flask_cors import CORS
from pymongo import MongoClient

app = Flask(__name__)
CORS(app)  # Allow cross-origin requests from Flutter

# MongoDB connection
client = MongoClient("mongodb+srv://freelancer_user:K3y1MUwp0nITEQNk@freelanceapp.by3zfqt.mongodb.net/?retryWrites=true&w=majority")
db = client['FreelanceApp']
job_posts = db['job_posts']

# Route to submit a job
@app.route('/submit_job', methods=['POST'])
def submit_job():
    try:
        data = request.get_json()
        if not data:
            return jsonify({"error": "No data provided"}), 400
        
        result = job_posts.insert_one(data)
        return jsonify({"message": "Job post submitted", "id": str(result.inserted_id)}), 200

    except Exception as e:
        print("❌ Error in /submit_job:", e)
        return jsonify({"error": "Internal server error"}), 500

# Route to get all jobs
@app.route('/get_jobs', methods=['GET'])
def get_jobs():
    try:
        jobs = list(job_posts.find({}, {'_id': 0}))  # exclude MongoDB's _id field
        return jsonify(jobs), 200
    except Exception as e:
        print("❌ Error in /get_jobs:", e)
        return jsonify({"error": "Internal server error"}), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
