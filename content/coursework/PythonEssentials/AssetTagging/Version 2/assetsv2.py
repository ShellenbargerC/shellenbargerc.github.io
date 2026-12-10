import csv 
from pathlib import Path

csv_file = Path("C:\\Users\\james\\OneDrive\\Documents\\CLASSES\\Fall 2026 Semester\\Python Essentials\\Milestone\\assets354.csv")
with csv_file.open("r", encoding="utf-8-sig", newline= "") as file: 

    reader = csv.DictReader(file)
    print("CSV Headers:", reader.fieldnames)
    
    #This creates a folder for HTML pages
    output_folder = Path("docs")
    output_folder.mkdir(exist_ok=True)

    for asset in reader:
        asset_id = asset["asset_id"]
        asset_name = asset["asset_name"]
        asset_type = asset["asset_type"]
        location = asset["location"]
        owner = asset["owner"]

        # Create HTML webpage
        from html import escape
        image_file = ""

        model_name = asset_name.strip().lower()
        image_file = ""

        if model_name == "acer nitro d20e2":
            image_file = "Acer-Nitro-D20E2.png"
        elif model_name == "sansui es-g27c1":
            image_file = "Sansui-ES-G27C1.png"
        elif model_name == "dell s2417dg":
            image_file = "Dell-S2417DG.png"
        elif model_name == "dell s2721dgf":
            image_file = "Dell-S2721DGF.png"
        elif model_name == "logitech g502 hero":
            image_file = "logitech-g502-hero.png"
        elif model_name == "acer moanuoa":
            image_file = "Acer-MOANUOA.png"
        elif model_name == "acer pr1101v":
            image_file = "Acer-PR1101V.png"
        elif model_name == "dell kb216t1":
            image_file = "Dell-KB216t1.png"
        elif model_name == "dell kb522":
            image_file = "Dell-KB522.png"
        elif model_name == "dell ms116t1":
            image_file = "Dell-MS116T1.png"
        elif model_name == "rs gaming":
            image_file = "RS-Gaming.png"
        image_html = ""
        if image_file:
           image_html = (
             f'<img src="images/{escape(image_file)}" '
             f'alt="{escape(asset_name)}" width="350">'
           )

        webpage = f"""
        <!DOCTYPE html>
        <html>
        <head>
            <meta charset="UTF-8">
            <meta name="viewport"
                  content="width=device-width, initial-scale=1">
            <title>{escape(asset_id)}</title>
        <style>html{{color-scheme:light;background:#fff;color:#142923}}body{{background:#fff;color:#142923;font:16px/1.6 system-ui,sans-serif;max-width:760px;margin:32px auto;padding:0 20px;overflow-wrap:anywhere}}img{{max-width:100%;height:auto}}</style>
        </head>
        <body>
            <h1>Asset: {escape(asset_id)}</h1>
            <hr>
            {image_html}
            <p><b>Asset Name:</b> {escape(asset_name)}</p>
            <p><b>Asset Type:</b> {escape(asset_type)}</p>
            <p><b>Location:</b> {escape(location)}</p>
            <p><b>Owner:</b> {escape(owner)}</p>
        </body>
        </html>
        """

        # Save each asset webpage
        filename = Path("C:\\Users\\james\\OneDrive\\Documents\\CLASSES\\Fall 2026 Semester\\Python Essentials\\Milestone\\docs") / f"354-{asset_id}.html"
        filename.write_text(webpage, encoding="utf-8")

        print(f"Created webpage for {asset_id}")
        
