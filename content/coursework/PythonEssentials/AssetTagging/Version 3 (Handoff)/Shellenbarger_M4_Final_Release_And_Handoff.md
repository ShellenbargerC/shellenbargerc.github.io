# Milestone 4: Final Release and Client Handoff

**Project:** Python Asset Tagging and Lab Asset Directory  
**Contributors:** James T. Jordon and Cameron Shellenbarger  
**Course:** Python Essentials, Fall 2026

## What We’re Handing Off

On December 10, James and I finished tagging the remaining equipment in JL354. I had already printed and attached the tags in JL357. I created the first version of the searchable directory on my portfolio, then James and I revised it together. I helped him get the files we worked on into his portfolio so we each ended up with a working copy. Scanning a physical QR tag in either room opens that asset’s page on my site.

The directory has 157 asset pages for the two cybersecurity labs in John Light Hall. All 82 JL354 pages link to a model image included with the site. The counts below show what’s in the project files.

| Room | Rows in the saved CSV | Pages in the directory |
| --- | ---: | ---: |
| JL357 | 75 | 75 |
| JL354 | 79 | 82 |
| **Total** | **154** | **157** |

## Using the Directory in the Lab

If an instructor asks, “Which keyboard is tagged KB-001 in JL354?”, they can type `KB-001` into **Find an asset** and check the room. In the portfolio copy, that search returned two records. The Acer PR1101V is in JL354 and the Corsair K55 is in JL357. Typing the whole question into the search box returned zero matches. The search works with the words and IDs on the records. [Open the JL354 keyboard page](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/354-KB-001.html).

An instructor planning a class can also check how many monitors are recorded for a room. Searching `Monitor JL354` returned 20 matching records. That gives the instructor a count to start with. Someone in the lab still needs to check whether the monitors are present and working.

James and I checked individual records through the directory and the File Library. As we made each tag, we scanned it to check that it opened the public page for the equipment in front of us. For example, the JL357 mouse tagged `MI-008` has its own record even though other mice in the room use the same model photo. [Open the MI-008 mouse record](https://shellenbargerc.github.io/content/coursework/PythonEssentials/AssetTagging/docs/MI-008.html).

## Instructor Feedback and Release Status

When James and I showed Norma the directory earlier in the course, she told us it already met her expectations and the requirements for the project. She didn’t ask us to make any changes in that feedback. For this milestone, we focused on making sure someone else could use what we built.

We’re preparing the `v1.0` GitHub release now. The [user guide](USER_GUIDE.md) explains how to run a downloaded copy, generate the JL354 pages with photos, and print a replacement label. The [release notes](RELEASE_NOTES.md) describe what’s included. The search results above came from the portfolio copy. Once we publish `v1.0`, we still need to download that release, follow the guide, and record the results of the handoff checks.

## Keeping the Inventory Current

There are three JL354 pages I’d keep in place during an update. The finished directory includes `354-KB-013.html`, `354-TV-001.html`, and `354-TV-002.html`, but those items are missing from the saved JL354 CSV. In JL357, the saved CSV calls monitors `MO-001` through `MO-010` HP Z22M, while their pages say HP Z22N. Before regenerating those pages, I’d check the equipment and correct the CSV so an old model name doesn’t get put back on the site. When a record changes, keeping the same filename lets the printed tag keep working.

## Service Learning Reflection

When we started, I was thinking about what to put in each row of the spreadsheet. Putting the labels on the equipment made me think about what an instructor would actually do with it. If a keyboard has a broken key, they can scan the tag and send IT the page for that exact keyboard. Our professor, Norma, tried the directory when we only had JL357 in it and told us she liked how intuitive it was. Someone away from the equipment can get to the same page with just the room and the ID.

One thing I’d take into an IT job is to check where a link actually goes. Both labs had a keyboard tagged `KB-001`, and both pages would have been saved under the same filename. I added `354-` to the JL354 filenames so the pages could sit in the same folder. If a technician is sent to update a lab PC, the room and asset ID only help if the link takes them to the right machine. That’s why we scanned the labels as we made them.

## Playbook Entry

**Python Asset Tagging and Lab Asset Directory.** James and I used Python and CSV inventories to build a webpage for each piece of lab equipment. Staff can search both rooms from my portfolio or scan the tag on an item to open its record.

[Project repository](https://github.com/ShellenbargerC/shellenbargerc.github.io) · [Portfolio projects](https://shellenbargerc.github.io/projects.html) · [Open the Lab Asset Directory](https://shellenbargerc.github.io/asset-tagging.html)