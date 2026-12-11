# Python Asset Tagging and Lab Asset Directory

**Contributors:** James T. Jordon and Cameron Shellenbarger  
**Course:** Python Essentials, Fall 2026  
**Milestones 1 and 2:** JL357 inventory and the first CSV-to-HTML generator

## The Client and the Problem

Our professor told me that neither cybersecurity lab in John Light Hall at Hocking College had a working equipment directory that instructors could access. She asked James and me to build one for JL354 and JL357. We started in JL357.

If an instructor told me a Corsair K55 had a broken key, I’d still have several keyboards to check. If they told me it was `KB-001` in JL357, I’d know which one they meant. We gave each item an asset ID and used that ID as the filename for its page. Once the pages were online, I could print a QR label for each piece of equipment and point it to the right record. [Open the JL357 page for KB-001](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/KB-001.html).

## Why It Matters

If a monitor from JL357 turns up in JL354, the room on its page gives us something to check. We can find out whether the monitor needs to go back or the inventory needs an update. NIST lists the model and physical location as useful details to keep for each piece of hardware. Those are two things an instructor can check while standing in the room. [NIST SP 800-53, CM-8, System Component Inventory](https://csrc.nist.gov/CSRC/media/Projects/risk-management/800-53%20Downloads/800-53r5/SP_800-53_v5_1-derived-OSCAL.pdf#page=113).

The cybersecurity connection is clearest with the lab PCs. Before someone can check which computers need protection, they need to know which ones the department has. The Center for Internet Security recommends recording the department responsible for each device. On our pages, the `owner` field tells an instructor who’s responsible for that PC. [CIS Control 1, Safeguard 1.1](https://cas.docs.cisecurity.org/en/latest/source/Controls1/).

## What the Tool Does

Version 1 reads one row at a time from `assets.csv` and creates an HTML page showing the asset ID, model, equipment type, room, and department. James and I used the same layout for every item. Later, I added photos to the JL357 pages, and we built a searchable directory for both rooms.

Each page shows the information we entered. If someone moves a PC, its page keeps showing the recorded room until we check the equipment, update the CSV, and run the script again. The script can’t tell whether a PC is online or working.

## About the Data

James and I each walked around JL357 and counted each type of equipment twice on our own. Then we walked the room together three more times to check our totals. I showed our professor the list of pages we had generated for JL357 and the list of assets we still needed to enter for JL354. She approved the list and told us to keep going.

The Version 1 CSV contains **75 JL357 records** covering 19 PCs, 21 monitors, 18 keyboards, and 17 mice. The row for the first keyboard looks like this.

```csv
asset_id,asset_name,asset_type,location,owner
KB-001,Corsair K55,Keyboard,JL357,Cybersecurity
```

That row tells me which keyboard I’m looking at, where it belongs, and which department is responsible for it. We recorded equipment details and kept student names, passwords, and account information out of the CSV.

## How to Run Version 1

1. With Python 3 installed, download the two Version 1 files into the same folder. Save them as `main.py` and `assets.csv`. [Python script](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/Version%201/main.py) · [JL357 inventory CSV](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/Version%201/assets.csv).
2. Open a terminal in that folder and run `python main.py`. If your system uses the `python3` command, run `python3 main.py`.
3. Open the new `docs` folder and double-click `KB-001.html`. You should see Corsair K55, Keyboard, JL357, and Cybersecurity on the page.

The terminal output starts like this.

```text
CSV Headers: ['asset_id', 'asset_name', 'asset_type', 'location', 'owner']
Created webpage for PC-001
Created webpage for PC-002
Created webpage for PC-003
```

## Test Results

In the lab, James and I opened one of the generated pages in a browser to see how it looked.   These tests also got ran. 

| What was entered or checked | Expected result | Actual result | Pass or fail |
| --- | --- | --- | --- |
| Run `python main.py` in a folder containing only the script and CSV | Create `docs` and save the pages there | The script created the folder and wrote the HTML files. | Pass |
| Compare the 75 asset IDs with the filenames in `docs` | One matching filename per ID | All 75 IDs had a matching file. | Pass |
| Open the generated record for `PC-001` | Show the details from the first PC row | The page showed Alienware Aurora R8, PC, JL357, and Cybersecurity. | Pass |
| Compare `KB-001` and `KB-002` | Give two keyboards of the same model separate records | Both pages showed Corsair K55. Each showed its own ID. | Pass |
| Check the corrected mouse records | Give the Zowie and Dell mice separate pages | `MI-014.html` showed Zowie S2. `MI-016.html` showed Dell MS116T1. | Pass |
| Change the room for `PC-001` to `TEST-ROOM` and rerun | Update the existing page | The room changed and the folder still had 75 pages. | Pass |
| Enter `Monitor <A&B>` as a model name | Display the whole model name | The page kept the brackets and ampersand. | Pass |
| Give two mouse rows the ID `MI-014` | Report the duplicate or preserve both records | Two creation messages appeared, but only the second mouse had a page. | Fail |
| Remove the `owner` column header from a one-row CSV | Tell the user which column to add | The run stopped with `KeyError: 'owner'` before creating a page. | Fail |
| Keep the `owner` header and leave the department blank | Flag the missing department | The script created a page with an empty Owner field. | Fail |

## What We Learned From the Missing Mouse Page

James caught a duplicate ID when we were working on the mice. Two rows had been assigned `MI-014`. Since the ID determines the filename, the second row wrote over the first mouse’s page. We gave one mouse its own ID and created the missing page.

That’s why I’d check the files in `docs` before printing QR labels. Two lines in the terminal can say “Created webpage” and still leave us with one file. In the corrected inventory, I can open `MI-014.html` for the Zowie and `MI-016.html` for the Dell and see which tag belongs on each mouse.