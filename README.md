# OldSchoolDemo

A small old-school effects demo, available as both a Windows desktop app and a standalone browser experience.

## Run in a browser

Open [`index.html`](index.html) directly in a modern browser. It has no build step, dependencies, or server requirement. The canvas demo scales to the browser window and includes the animated starfield, C64-color raster bars, rotating cube, and scrolling text.

Use **Space** to pause or resume and **F** to toggle fullscreen. The on-screen buttons provide the same controls.

## Publish to GitHub Pages

Pushes to the `webversion` branch automatically publish `index.html` through the GitHub Actions workflow in `.github/workflows/pages.yml`.

In the repository's **Settings > Pages**, set **Source** to **GitHub Actions**. The live site will be available at:

<https://brinchbrinch.github.io/OldSchoolDemo/>.

## Run the Windows app

Open `OldSchoolDemo.sln` in Visual Studio and run the `OldSchoolDemo` project.
