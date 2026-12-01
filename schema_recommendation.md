# Recommendation
I chose **Option 2: Normalize the schema** by creating a `regions` table containing the region code, 
display name, and parent region, then adding a `region_id` column to the `listeners` table. 
This approach avoids adding region information to every row in `plays`, which is important because the table receives 
a new record every time someone listens to a song. Although the report will require an additional join between `plays`, `listeners`, and `regions`, 
that join cost is reasonable compared to the overhead of storing and indexing repeated region data across millions of play records. 
It also keeps the index size smaller because we do not need an additional region index on the high-volume `plays` table. 
From fixing Report A, I learned that indexes should match the columns used to filter records, 
so keeping region information in `listeners` allows us to optimize regional queries without unnecessarily 
increasing the storage and maintenance costs of the `plays` table.
