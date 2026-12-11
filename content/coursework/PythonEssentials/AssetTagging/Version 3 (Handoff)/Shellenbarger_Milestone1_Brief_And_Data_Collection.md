# Milestone 1: Project Brief and Starting Data

**Project:** Python Asset Tagging and Lab Asset Directory  
**Contributors:** James T. Jordon and Cameron Shellenbarger  
**Course:** Python Essentials, Fall 2026  
**Project option:** Lab asset inventory using the instructor-approved CSV-to-HTML approach

## The Client and the Problem

Our professor told me that neither cybersecurity lab in John Light Hall at Hocking College had a working equipment directory that instructors could access. James had already spent about a year and a half in those labs when our professor asked us to build a directory for JL354 and JL357. We started in JL357.

The Corsair K55 keyboards in JL357 show why we needed an ID for each item. If an instructor told me a Corsair K55 had a broken key, that model name alone would leave me with several keyboards to check. Giving each one its own ID meant the instructor could tell me it was `KB-001`. A student, instructor, or staff member standing at that keyboard could scan its QR label and open the matching page without searching a spreadsheet or looking for a serial number.

Our inventory covered PCs, monitors, keyboards, and mice, along with other equipment in the rooms, including gaming chairs and wall-mounted TVs. We also wanted other departments to be able to reuse the same approach with their own equipment.

## Why It Matters

If a monitor from JL357 turns up in JL354, the room listed on its page gives us something to check. Someone can compare the tag with the record and find out whether the monitor needs to go back or the inventory needs an update. The cybersecurity connection is clearest with the lab PCs. Before someone can check which computers need protection, they need to know which computers the department has.

The model and room we put on each page are two details [NIST lists for a hardware inventory](https://csrc.nist.gov/CSRC/media/Projects/risk-management/800-53%20Downloads/800-53r5/SP_800-53_v5_1-derived-OSCAL.pdf#page=113). Our `owner` field tells an instructor which department is responsible for a lab PC, something the [Center for Internet Security recommends recording for each device](https://cas.docs.cisecurity.org/en/latest/source/Controls1/).

## What the Tool Does

Our Python script reads one equipment record at a time from a CSV and creates an HTML page for that item. The page shows its asset ID, name or model, equipment type, room, and owning department. Later versions added locally hosted equipment photos and a searchable directory.

The page shows the information we entered. If someone moves a PC, the page will keep showing its recorded room until someone checks the equipment, updates the CSV, and regenerates the page. The script has no way to discover a new PC on the network or tell whether one is working.

## About the Data

We started with the equipment in JL357. The copy of `assets.csv` in my portfolio’s `Version 1` folder contains 75 equipment records for that room, each with its own asset ID. Here’s how I read the row for `KB-009`.

| CSV field | What it tells me | Example from JL357 |
| --- | --- | --- |
| `asset_id` | Which individual item I’m looking at | `KB-009` |
| `asset_name` | The equipment name or model | Corsair K55 |
| `asset_type` | What kind of equipment it is | Keyboard |
| `location` | Which room the item is assigned to | JL357 |
| `owner` | Which department is responsible for it | Cybersecurity |

The owner field identifies the department. The CSV contains no student names, passwords, or account details. Equipment photos, the JL354 inventory, and the finished directory came later.

## How to Run the Starting Version

1. Download the version 1 folder of the AssetTagging project from my repository under the file library.
2. Keep `main.py` and `assets.csv` together. The script looks for the CSV in the folder where you run it.
3. With Python installed, open a terminal in that folder and type the following command:

python main.py

The program creates a `docs` folder alongside the csv file and python script and saves the asset pages there.

Open `docs/KB-001.html` in a browser to see the record for one of the JL357 keyboards. For a fresh-download walkthrough of the completed website, see the [user guide](USER_GUIDE.md).

## What This Milestone Established

By the end of this milestone, we could follow one item from its row in the JL357 inventory to a page we could open in a browser. Using the asset ID as the filename gave each QR label a specific page to point to once the pages were online.

## From the Inventory to a Keyboard Page

Two rows in our JL357 inventory show why we gave each keyboard its own ID. The model, type, room, and owner are the same. [Open the starting inventory CSV](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/Version%201/assets.csv).

```csv
asset_id,asset_name,asset_type,location,owner
KB-001,Corsair K55,Keyboard,JL357,Cybersecurity
KB-002,Corsair K55,Keyboard,JL357,Cybersecurity
```

Our script reads those fields by their column names. When it saves the HTML, it uses the asset ID for the filename. That gives the two keyboards separate pages, `KB-001.html` and `KB-002.html`. These are the two lines that save each page in the [original Python script](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/Version%201/main.py).

```python
filename = output_folder / f"{asset_id}.html"
filename.write_text(webpage, encoding="utf-8")
```

![Corsair K55 keyboard shown on the JL357 asset pages](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/images/Corsair-K55.png)

**Figure 1. The Corsair K55 in JL357.** I added this model photo to the JL357 pages. Both keyboards use `images/Corsair-K55.png`, but each QR tag opens the record for its own keyboard. [Open KB-001 in JL357](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/KB-001.html) · [Open KB-002 in JL357](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/KB-002.html)

![Acer PR1101V keyboard shown on the JL354 asset page](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/images/Acer-PR1101V.png)

**Figure 2. The Acer PR1101V in JL354.** When James and I wrote the generator for JL354, we had it include the model photo as it created each page. JL354 also has a keyboard tagged `KB-001`. Its page is named `354-KB-001.html`, so both rooms’ records can sit in the same `docs` folder. [Open KB-001 in JL354](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/354-KB-001.html)

## Collaboration

James and I recorded the equipment in JL357 together, created its inventory CSV, and wrote both the Python script and the HTML it used for the first set of asset pages. After we generated those pages, I updated the HTML to add the equipment photos. I then printed the QR labels and went back to JL357 to tag the equipment.

I counted the equipment in JL354. James and I used that count to put together the CSV for the second room. We also wrote a new Python script together so the JL354 pages would include the equipment photos as soon as the script generated the HTML. We printed the QR labels and tagged the equipment in JL354 together.

I created the first version of the searchable directory on my portfolio site. James and I then revised and polished it together. I helped James add the project files we’d made together to his directory, so we each ended up with a working copy. Scanning a physical QR tag in either room opens that asset’s page on my site.