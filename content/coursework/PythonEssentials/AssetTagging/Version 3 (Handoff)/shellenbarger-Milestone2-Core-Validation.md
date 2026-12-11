# Milestone 2: Core Feature and Validation

**Project:** Python Asset Tagging and Lab Asset Directory  
**Contributors:** James T. Jordon and Cameron Shellenbarger  
**Written by:** Cameron Shellenbarger  
**Course:** Python Essentials, Fall 2026

## From the JL357 inventory to a working page

James and I each walked around JL357 and counted each type of equipment twice on our own. Then we walked the room together three more times to check our totals. That gave us a count we both agreed on. We still needed a way to tell two pieces of the same equipment apart once we put them online.

Our first Python script took the equipment we entered in `assets.csv` and made one HTML page for each row. For example, the first PC in the file is an Alienware Aurora R8. Python reads its asset ID, model, type, room, and department and puts those values into the HTML. It saves the page as `docs/PC-001.html`. The next PC gets its own file even if it’s another Aurora R8.

To run this version, I open a terminal in the folder that contains both `main.py` and `assets.csv` and type `python main.py`. The first few lines of output look like this.

```text
CSV Headers: ['asset_id', 'asset_name', 'asset_type', 'location', 'owner']
Created webpage for PC-001
Created webpage for PC-002
Created webpage for PC-003
```

[Version 1 inventory](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/Version%201/assets.csv) · [Version 1 Python script](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/Version%201/main.py)

## What happened in the lab

One of our early runs stopped at `asset["owner"]` with `KeyError: 'owner'`. I think we had left the `owner` column out of the CSV. James’s notes from November 16 record what happened on the retry. The terminal listed all five headers and reported creating pages for `PC-001` through `PC-010`. Once we had pages in the `docs` folder, James and I opened one in a browser. We both liked how it looked.

I showed our professor the list of HTML files we had created for JL357 and the list of JL354 assets we still needed to enter into a CSV. We explained how we had counted and checked the equipment. She approved the list and told us to keep going. She was interested in how we would get the equipment photos into the HTML for JL354. For JL357, I added the photos to the pages after we generated them. For JL354, James and I wanted the script to put the right photo on each page as it created the file.

## The mouse page we had to fix

James caught a duplicate asset ID in the mouse inventory. Two different mice had been assigned `MI-014`. The script uses the ID as the filename, so it could print a creation message for both mice while writing to `MI-014.html` twice. We gave one of the mice its own ID and created the missing page. In the JL357 inventory in my portfolio, the Zowie S2 is `MI-014` and the Dell MS116T1 is `MI-016`.

That changed what I’d look for after a run. If the terminal says it created two mouse pages, I’d also want to see two filenames and check which model is on each page.

## Test results for the portfolio copy


| What was entered or checked | Expected result | Actual result | Pass or fail |
| --- | --- | --- | --- |
| Run `python main.py` without a `docs` folder | Create the folder and save pages there | The script created `docs` and wrote the HTML files into it. | Pass |
| Compare the 75 CSV asset IDs with the output filenames | A separate file for each ID | All 75 filenames matched the inventory. | Pass |
| Check the generated page for `PC-001` | Show the PC details from its row | The page listed Alienware Aurora R8, PC, JL357, and Cybersecurity. | Pass |
| Check `KB-001` and `KB-002`, both Corsair K55 keyboards | Keep a separate record for each keyboard | Each file showed its own ID and the same model. | Pass |
| Check the two mouse records James and I had corrected | Give each model its own page | `MI-014.html` showed Zowie S2. `MI-016.html` showed Dell MS116T1. | Pass |
| Change the room for `PC-001` to `TEST-ROOM` and rerun | Update the existing page | `PC-001.html` showed the new room. The folder still held 75 pages. | Pass |
| Enter `Monitor <A&B>` as a test model name | Preserve the symbols as part of the name | The page text contained the complete model name, including the brackets and ampersand. | Pass |
| Give two mouse rows the same ID, `MI-014` | Keep a record for each mouse or report the duplicate | The terminal reported two writes. Only one file remained, containing the second mouse. | Fail |
| Remove the `owner` header from a one-row CSV | Tell the user which required column to add | The script stopped with `KeyError: 'owner'` and created no page. | Fail |
| Keep the `owner` header but leave the PC’s department blank | Flag the missing department | The script created the page with a blank Owner field. | Fail |

The last two tests helped explain the error I remembered from class. Leaving one PC’s department blank still produces a page. Removing the column header reproduces the error we saw.