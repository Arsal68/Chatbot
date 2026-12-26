from typing import List
from sentence_transformers import SentenceTransformer
import numpy as np

class SortSourceService:
    def __init__(self):
        self.embedding_model = SentenceTransformer("all-miniLM-L6-v2")

    def sort_sources(self, query: str, search_results: List[dict]):
        relevant_docs = []
        query_embedding = self.embedding_model.encode(query)

        valid_results = []

        # 1️⃣ Filter out None/empty items
        for res in search_results:
            content = res.get("content")

            if not content:
                continue

            res_embedding = self.embedding_model.encode(content)

            valid_results.append({
                "data": res,
                "embedding": res_embedding
            })

        print("Valid results:", len(valid_results))

        # 2️⃣ Compute similarity ONLY using valid_results
        for item in valid_results:
            res = item["data"]          # ⬅ Correct res for THIS item
            res_embedding = item["embedding"]

            similarity = float(np.dot(query_embedding, res_embedding) / (
                np.linalg.norm(query_embedding) * np.linalg.norm(res_embedding)
            ))

            res["relevance_score"] = float(similarity)

            relevant_docs.append(res)

        # 3️⃣ Sort by relevance score
        relevant_docs = sorted(
            relevant_docs,
            key=lambda x: x["relevance_score"],
            reverse=True
        )

        return relevant_docs
