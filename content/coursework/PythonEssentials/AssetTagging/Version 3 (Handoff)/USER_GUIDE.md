# Lab Asset Directory User Guide

Use the directory to look up equipment in JL354 and JL357 in John Light Hall at Hocking College. If you’re standing beside an item, scan its QR tag. If someone gives you an asset ID or model, you can look it up from any browser.

## Find an asset online

1. Open the [Lab Asset Directory](https://shellenbargerc.github.io/asset-tagging.html).
2. Type `KB-001` into **Find an asset**. Both labs have a keyboard with that ID, so check the room before choosing a record.

   | Room | Keyboard | Directory entry |
   | --- | --- | --- |
   | JL357 | Corsair K55 | `KB-001` |
   | JL354 | Acer PR1101V | `354-KB-001` |

3. Choose **Preview** on the JL354 row. You should see the Acer keyboard, its asset ID, room JL354, and the Cybersecurity department. Choose **Open page** to open that record in its own tab.
4. To share the record, select **Copy link** on that row. If the browser asks you to copy the address manually, copy the URL it shows. Clear the search box to see all the equipment again.

You can also search by room, model, equipment type, or department. For example, `JL357` shows that room’s records and `Corsair` finds keyboards of that model.

## Scan a tag in the lab

Open your phone’s camera, point it at the QR code, and tap the link. The printed tags in both rooms open the individual asset pages on my portfolio. Compare the room and ID on the page with the printed label. If you’re reporting a problem, send that page link along with what you found.

## Open the finished directory from a fresh download

1. With Python 3 installed, open [my portfolio repository](https://github.com/ShellenbargerC/shellenbargerc.github.io) and choose **Code → Download ZIP**.
2. Extract the ZIP. Open the folder that contains both `asset-tagging.html` and the `scripts` folder. On Windows, click the File Explorer address bar, type `powershell`, and press Enter. This opens the terminal in that folder.
3. Run the following commands one at a time. The first builds the directory from both rooms’ saved HTML records. When it finishes, the second makes the built site available to your browser.

   ```text
   python scripts/build_site.py
   python -m http.server 8000 --bind 127.0.0.1 --directory _site
   ```

   If your computer uses `py` on Windows or `python3` on Linux or macOS, use that command in place of `python` on both lines.

4. Leave the terminal open and go to [the local directory](http://127.0.0.1:8000/asset-tagging.html). Search for `KB-001` and check that you see both keyboards listed above. Press **Ctrl+C** in the terminal when you’re finished.

Use the online directory when copying a link for a physical tag. The local address works only on the computer running the preview.

## Generate JL354 pages with photos using Version 2

James and I used Version 2 to put the model photo on each JL354 page as the script generated it. If the asset already has a page on my site and you just need a label, skip to **Print a QR label** below.

1. In the extracted portfolio, open `content/coursework/PythonEssentials/AssetTagging/`. From `Version 2`, copy `assetsv2.py` and `assets354.csv` into a new working folder.
2. In that working folder, create a folder named `docs`. Copy the whole `images` folder from the portfolio’s `AssetTagging/docs/` into your new `docs` folder. Keep `assetsv2.py` and `assets354.csv` side by side. From that folder, you should be able to open `docs/images/Acer-PR1101V.png`.
3. Open your working copy of `assetsv2.py`. The saved script points to folders on the computer we used in class. Change the `csv_file` line near the top to `csv_file = Path("assets354.csv")`. Near the bottom, change the `filename` line to `filename = output_folder / f"354-{asset_id}.html"`. Keep that line indented where it already is, then save the file.
4. Open a terminal in the working folder beside `assetsv2.py` and run `python assetsv2.py`. Open `docs/354-KB-001.html` in a browser. You should see the Acer PR1101V photo, asset ID `KB-001`, and room JL354. If a new model’s photo is missing, check that the script matches the CSV model name to the exact filename in `docs/images/`.
5. When a page is ready to publish, copy that HTML file into the portfolio’s `AssetTagging/docs/` folder. Copy any new model photo into its `images/` folder. Keep the other pages in place. The saved JL354 CSV generates 79 pages, and the finished directory also has `354-KB-013.html`, `354-TV-001.html`, and `354-TV-002.html`. Rebuild and publish your changes as described under **Update a record**.

## Print a QR label

1. Open the [online directory](https://shellenbargerc.github.io/asset-tagging.html) and find the asset by ID and room. For the Acer keyboard, choose the JL354 row for `354-KB-001`. Use **Open page** to check that you see the right model and photo.
2. Choose **Copy link** on that row. Use that public page URL as the destination for the QR code in your label tool. On the label, print the asset ID and room beside the code. For this keyboard, that’s `KB-001` and `JL354`.
3. Scan the printed code with your phone before attaching the tag. Check that it opens the same Acer keyboard page you just looked at. The photo is on the webpage the tag opens.

## Update a record

The [project files](https://shellenbargerc.github.io/files.html?folder=coursework%2FPythonEssentials%2FAssetTagging) include `Version 1/assets.csv` for JL357 and `Version 2/assets354.csv` for JL354. In your working copy, correct the item’s row and update its matching HTML page in `content/coursework/PythonEssentials/AssetTagging/docs/`. Keep the existing page’s filename so the printed QR tag continues to work. Photos belong in `docs/images/`.

Run `python scripts/build_site.py` from the portfolio folder, then check the edited page in the local directory. Commit and push the updated project files to the branch you publish from. Once the change is live, scan the tag and check the page against the equipment.