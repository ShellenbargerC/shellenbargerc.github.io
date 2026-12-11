# Milestone 3 — Making the Asset Directory Usable

**Project** · Python Asset Tagging and Lab Asset Directory

**Contributors** · James T. Jordon and Cameron Shellenbarger

**Written by** · Cameron Shellenbarger

**Course** · Python Essentials, Fall 2026

## Adding the pictures to JL357

At the end of Milestone 2, our professor wanted to know how James and I were going to get the equipment pictures into the pages for JL354. I had already added pictures to JL357 the long way. I wanted to keep the original HTML files our Version 1 script had generated, so I bit the bullet and added the images to those pages by hand.

I put the model photos in the `images` folder under `docs`. Then I opened each HTML file I was adding a picture to and added an image tag pointing to the right filename. On the page for keyboard `KB-001`, the part that tells the browser where to look is `src="images/Corsair-K55.png"`. I could use that same picture for every Corsair K55 in the room, but I still had to put that line into each keyboard’s page. On November 30, I printed the JL357 labels with the room, asset ID, and a QR code linked to the page through TinyURL. Then I went back into the lab and tagged the equipment. [JL357 keyboard KB-001](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/KB-001.html)

## The first run in JL354

I counted the equipment in JL354, and James and I put those records into `assets354.csv`. We kept the five fields from our original `assets.csv`. The change I wanted in `assetsv2.py` was for the picture to be there the first time we opened a generated page.

James and I first ran the Version 2 files on **December 3**. It went surprisingly well. The HTML files came out with the pictures we wanted on the first run, and we were both happy with how the pages looked. James and I also printed the labels and tagged the equipment in JL354 together.

Here’s one of the rows that went through the new script.

```csv
asset_id,asset_name,asset_type,location,owner
CH-001,RS Gaming,Chair,JL354,Cybersecurity
```

The script takes `RS Gaming` from the row, strips off extra spaces, and converts it to lowercase for the lookup. When it finds `rs gaming`, it writes `images/RS-Gaming.png` into the page. We had 20 of those chairs in JL354. This time, one match in the Python script took care of the picture on all 20 pages. Each chair still had its own asset ID and QR label. [Version 2 inventory](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/Version%202/assets354.csv) · [Version 2 script](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/Version%202/assetsv2.py) · [Chair CH-001](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/354-CH-001.html)

![RS Gaming model photo used on the 20 JL354 chair pages](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/images/RS-Gaming.png)

*Figure 1. The photo is the same on all 20 chair pages. The ID on each page tells us which chair the label belongs to.*

## Why I added 354 to the filenames

When I started adding the JL354 pages to the directory, the files with duplicate names were trying to replace the ones we already had for JL357. Both rooms had a keyboard tagged `KB-001`. That worked fine on the physical labels because the room was printed right beside the ID. In the same folder, though, both pages wanted the filename `KB-001.html`.

I fixed that by adding `354-` to the front of the new room’s filenames. It was a temporary fix that let me get both rooms into the directory and keep the tags we had already assigned. You can see the difference by searching for `KB-001`.

| Room on the label | Model | Page in the directory |
| --- | --- | --- |
| JL357 | Corsair K55 | [KB-001.html](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/KB-001.html) |
| JL354 | Acer PR1101V | [354-KB-001.html](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/354-KB-001.html) |

## Using the finished directory

I built the first searchable directory on my portfolio. James and I polished it together, and I helped him get the shared project files onto his site. By December 10, both portfolios had the combined directory. James calls that stage Version 3. Version 2 is where we built the photo-supported pages for the second room. [My directory](https://shellenbargerc.github.io/asset-tagging.html) · [James’s directory](https://jjordon237.github.io/CYBR-2600-Professional-Portfolio/asset-tagging/index.html)

An instructor looking for the Acer keyboard can type `KB-001`, find the JL354 row, and select **Preview** to see the picture above the list. **Open page** opens that keyboard’s record on its own. **Copy link** gives the instructor the URL to send to somebody else. If they are already standing at the keyboard, they can scan its label and get straight to the same page. Searching part of a model works too. Typing `PR110` finds all nine Acer PR1101V keyboards.

The finished directory lists **157 pages**. There are 75 for JL357 and 82 for JL354. The uploaded Version 2 CSV accounts for 79 of the JL354 pages. The portfolio also has a thirteenth keyboard, `354-KB-013`, and two TVs, `354-TV-001` and `354-TV-002`. That explains the difference if someone compares the spreadsheet with the website. [Project files](https://shellenbargerc.github.io/files.html?folder=coursework%2FPythonEssentials%2FAssetTagging)

## How we checked the live directory and the tags

James and I pushed the files to my portfolio to see whether all the asset pages would load and show up in the directory. Once they were up, we went through the list one asset at a time and compared it with what we expected the scripts to produce. We opened asset pages through my File Library and through the directory. Then we tried searching the directory for assets we knew were there to see how easy they were to find.

We also scanned each QR tag as we made it in the labs. For each scan, we checked that the link opened the public page for the device in front of us. Someone scanning a keyboard tag should land directly on that keyboard’s information without having to pick it out of the full directory.

## Test results for the portfolio copy

The December 11 checks below used a copy of the saved project files. For the generator checks, the saved Windows paths pointed to temporary test folders. The search and button checks used the directory’s JavaScript and the rows from a local rebuild.

| What was checked | Expected result | Actual result |
| --- | --- | --- |
| Generate pages from `assets354.csv` | One page for each tagged item | All 79 rows produced separate pages. |
| Check the photo on every generated page | Find the matching image file | All 79 image paths resolved. The chair page referenced `RS-Gaming.png`. |
| Generate a page for an unfamiliar model | Keep its identifying details readable | The test chair’s page showed its model and omitted the photo. |
| Run the script on a different computer with the CSV beside it | Open the nearby CSV | The saved Windows input path caused `FileNotFoundError`. The run succeeded when both paths pointed to the test folders. |
| Rebuild the combined directory | Include both rooms and keep each record link valid | All 157 records pointed to existing pages. |
| Search `jL354` with spaces before and after it | Find the room despite capitalization and spacing | 82 records matched. |
| Search for part of the model, `PR110` | Find the Acer PR1101V keyboards | Nine records matched. |
| Search `KB-001`, then `354-KB-001` | Narrow the two rooms’ records to the JL354 keyboard | The first search found two records. The second found one. |
| Search `chair`, then `chairs` | Check which term finds the chairs | The singular found 20. The plural found zero. A full question containing “chairs” also returned zero. |
| Search for an unknown tag | Explain the empty result | The directory showed “No assets match your search.” |
| Clear the search | Restore the whole inventory | All 157 records returned. |
| Preview the JL354 keyboard | Select the same page as **Open page** | Both controls pointed to `354-KB-001.html`, which listed the Acer in JL354. |
| Copy the JL354 keyboard link | Copy a direct URL to its record | The copy action received the full URL ending in `354-KB-001.html`. |
| Block automatic copying | Give the user another way to copy the URL | The directory displayed the same URL in a field with the instruction “Select and copy the link below.” |

## User test

Our professor, Norma, tried the directory when it only had the JL357 equipment in it. She liked how intuitive it was and was pleased with the direction James and I were taking it.

The separate three-task classmate test is still undocumented. The planned tasks are to identify keyboard KB-001 in JL354, get a direct link for chair CH-001 in that room, and find how many Acer PR1101V keyboards are listed.

## How I’d add the next room

Now that Version 2 works, we can use the same scripts to tag another room. I’d start with a new CSV using the same five column names. The person counting equipment could fill it out in Excel or Google Sheets and save it as a CSV. I’d point the generator at that file and the new room’s output folder, change the room prefix, and add photos and filename matches for any models we hadn’t tagged before. Once the pages were ready, I could rebuild the searchable list with `python scripts/build_asset_tagging.py` from my portfolio root and use the page links to print the labels.

The first thing I’d change beyond this project is the folder structure. I’d give each room its own folder so we could have both `JL357/KB-001.html` and `JL354/KB-001.html`. The directory could list both records using the room and asset ID together. That would let each room keep its own numbering without my having to rename every new set of pages. I’d also keep the current links working for the labels we already printed.

Further down the road, I’d like authorized staff to be able to sign in and edit a record from the directory. If a keyboard moved rooms, the person responsible for it could update the location there. A password-protected editor is one possibility I’d like to explore. For this version, we make that change in the CSV, update the page, and rebuild the directory.