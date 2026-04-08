import os
import re

entity_dir = r"EvaluationPlatformBackend\evaluation-platform\src\main\java\com\governance\evaluation\entity"

with open("schema_dump.txt", "w", encoding="utf-8") as out:
    for filename in os.listdir(entity_dir):
        if not filename.endswith(".java"):
            continue
        filepath = os.path.join(entity_dir, filename)
        with open(filepath, "r", encoding="utf-8") as f:
            lines = f.readlines()
        
        out.write(f"--- {filename} ---\n")
        for line in lines:
            line_str = line.strip()
            if re.search(r'(class |enum |extends |implements |private |@OneToMany|@ManyToOne|@OneToOne|@ManyToMany|@JoinColumn|@DiscriminatorValue|@Inheritance)', line_str):
                out.write(line_str + "\n")
        out.write("\n")
