# Python Asset Tagging and Lab Asset Directory

**Contributors:** James T. Jordon and Cameron Shellenbarger  
**Course:** Python Essentials, Fall 2026  
**Labs:** JL357 and JL354, John Light Hall, Hocking College

[Open the searchable asset directory](https://shellenbargerc.github.io/asset-tagging.html) · [Browse the project files](https://shellenbargerc.github.io/files.html?folder=coursework%2FPythonEssentials%2FAssetTagging)

## The Client and the Problem

Our professor told me that neither cybersecurity lab in John Light Hall at Hocking College had a working equipment directory that instructors could access. She asked James and me to build one for JL354 and JL357. We started in JL357.

If an instructor told me a Corsair K55 had a broken key, I’d still have several keyboards to check. If they told me it was `KB-001` in JL357, I’d know which one they meant. We gave each item an asset ID and used that ID as the filename for its page. Once the pages were online, I could print a QR label for each piece of equipment and point it to the right record. [Open the JL357 page for KB-001](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/KB-001.html).

## Why It Matters

If a monitor from JL357 turns up in JL354, the room on its page gives us something to check. We can find out whether the monitor needs to go back or the inventory needs an update. NIST lists the model and physical location as useful details to keep for each piece of hardware. Those are two things an instructor can check while standing in the room. [NIST SP 800-53, CM-8, System Component Inventory](https://csrc.nist.gov/CSRC/media/Projects/risk-management/800-53%20Downloads/800-53r5/SP_800-53_v5_1-derived-OSCAL.pdf#page=113).

The cybersecurity connection is clearest with the lab PCs. Before someone can check which computers need protection, they need to know which ones the department has. The Center for Internet Security recommends recording the department responsible for each device. On our pages, the `owner` field tells an instructor who’s responsible for that PC. [CIS Control 1, Safeguard 1.1](https://cas.docs.cisecurity.org/en/latest/source/Controls1/).

## What the Tool Does

Version 1 reads one row at a time from `assets.csv` and creates an HTML page showing the asset ID, model, equipment type, room, and department. James and I used the same layout for every item. Later, I added photos to the JL357 pages, and we built a searchable directory for both rooms.

For JL354, James and I wrote `assetsv2.py` to read `assets354.csv` and put the matching model photo on each page as it was generated. Both labs used tags like `KB-001`. When I combined the rooms, I put `354-` at the front of the second room’s filenames so the two keyboards could keep their own pages.

Each page shows the information we entered. If someone moves a PC, its page keeps showing the recorded room until we check the equipment, update the CSV and the page, and refresh the directory. The script can’t tell whether a PC is online or working.

## Using the Finished Directory

1. Open the directory in a browser and type `KB-001` into **Find an asset**. You’ll see a Corsair K55 in JL357 and an Acer PR1101V in JL354.
2. Choose **Preview** on the JL354 row to see the Acer’s photo and details. **Open page** takes you to its individual record. **Copy link** gives you that record’s URL to share with someone.
3. If you’re standing at the keyboard, scan its QR label with your phone. The page should show the asset ID and room printed beside the code. You can also open that same record directly. [JL354 keyboard KB-001](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/354-KB-001.html)

## About the Data

James and I each walked around JL357 and counted each type of equipment twice on our own. Then we walked the room together three more times to check our totals. I showed our professor the list of pages we had generated for JL357 and the list of assets we still needed to enter for JL354. She approved the list and told us to keep going.

The Version 1 CSV contains **75 JL357 records** covering 19 PCs, 21 monitors, 18 keyboards, and 17 mice. The row for the first keyboard looks like this.

```csv
asset_id,asset_name,asset_type,location,owner
KB-001,Corsair K55,Keyboard,JL357,Cybersecurity
```

That row tells me which keyboard I’m looking at, where it belongs, and which department is responsible for it. We recorded equipment details and kept student names, passwords, and account information out of the CSV.

The combined directory contains **157 asset pages**, with 75 in JL357 and 82 in JL354. The saved JL354 CSV has 79 rows. The directory also includes a keyboard (`354-KB-013`) and two TVs (`354-TV-001` and `354-TV-002`) that aren’t in that copy of the CSV. [JL354 inventory](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/Version%202/assets354.csv) · [Version 2 generator](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/Version%202/assetsv2.py)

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

In the lab, James and I opened one of the generated pages in a browser to see how it looked. The table records the checks on the Version 1 generator.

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

### Checking the two-room directory

After we pushed the files to my portfolio, James and I went through the list one asset at a time and compared it with what we expected. We opened records through the File Library and through the directory, then searched for equipment we knew was there. We also scanned each QR tag as we made it to make sure it opened the public page for the device in front of us.

## What We Learned From the Missing Mouse Page

James caught a duplicate ID when we were working on the mice. Two rows had been assigned `MI-014`. Since the ID determines the filename, the second row wrote over the first mouse’s page. We gave one mouse its own ID and created the missing page.

That’s why I’d check the files in `docs` before printing QR labels. Two lines in the terminal can say “Created webpage” and still leave us with one file. In the corrected inventory, I can open `MI-014.html` for the Zowie and `MI-016.html` for the Dell and see which tag belongs on each mouse.

## Service Learning Reflection

When James and I started counting equipment, I was thinking about getting the right make and model into each row. Once I started putting labels on the equipment, I had to think about what an instructor would actually have in front of them. Someone standing at a keyboard with a broken key can scan the label and send IT the page for that exact keyboard. Someone taking the report from another room needs to be able to find it with just the room and the ID. Our professor, Norma, tried the directory when it only had JL357 in it and told us she liked how intuitive it was. Those are the two ways I’d expect instructors, lab staff, and IT support to use what we built.

The filename issue in JL354 taught me something I’d take into an IT job. Both rooms could have a physical tag that said `KB-001` because the room was printed next to it. When I put the HTML files in the same folder, one keyboard’s page was about to replace the other. Adding the room prefix fixed the immediate problem. It also gave me a reason to check the whole path from the physical label to the online record. In cybersecurity, if a PC needs an update, an inventory like this gives the technician the device ID, its recorded room, and the department responsible for it. That information is only useful if the record still leads them to the right machine.