
import csv

# Filter title.basics to keep movies only
with open("data/title.basics.tsv", encoding="utf-8") as source:
    reader = csv.DictReader(source, delimiter="\t")

    # Create a new file for movies
    with open("data/title.basics_movies.tsv", "w", encoding="utf-8", newline="") as output:
        writer = csv.DictWriter(output, fieldnames=reader.fieldnames, delimiter="\t")
        writer.writeheader()

        # Keep only rows where titleType is movie
        for row in reader:
            if row["titleType"] == "movie":
                writer.writerow(row)


# Get IDs of all movies
movie_ids = set()

with open("data/title.basics_movies.tsv", encoding="utf-8") as file:
    reader = csv.DictReader(file, delimiter="\t")

    for row in reader:
        movie_ids.add(row["tconst"])


# Filter title.principals to keep movie-related records
with open("data/title.principals.tsv", encoding="utf-8") as source:
    reader = csv.DictReader(source, delimiter="\t")

    # Create a new file for movie-related principals
    with open("data/title.principals_movies.tsv", "w", encoding="utf-8", newline="") as output:
        writer = csv.DictWriter(output, fieldnames=reader.fieldnames, delimiter="\t")
        writer.writeheader()

        # Keep only rows with movie IDs
        for row in reader:
            if row["tconst"] in movie_ids:
                writer.writerow(row)
