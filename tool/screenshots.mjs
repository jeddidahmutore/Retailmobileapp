// Takes phone sized screenshots of every page of the web build.
// Usage: node tool/screenshots.mjs http://localhost:8080 docs/screenshots
// demo=1 fills the cart and order history with sample data.
import { chromium } from "playwright";

const [base, out] = process.argv.slice(2);
const pages = [
  ["01_shop", "/?demo=1"],
  ["02_product", "/product/f1?demo=1"],
  ["03_cart", "/cart?demo=1"],
  ["04_checkout", "/checkout?demo=1"],
  ["05_order_placed", "/order/MSK204811?placed=1&demo=1"],
  ["06_order_tracking", "/order/MSK198342?demo=1"],
  ["07_orders", "/orders?demo=1"],
  ["08_account", "/account?demo=1"],
];

const browser = await chromium.launch();
const context = await browser.newContext({ viewport: { width: 412, height: 915 }, deviceScaleFactor: 2 });
for (const [name, route] of pages) {
  const page = await context.newPage();
  await page.goto(`${base}/#${route}`, { waitUntil: "networkidle" });
  await page.waitForTimeout(4000);
  await page.screenshot({ path: `${out}/${name}.png` });
  console.log("saved", name);
  await page.close();
}
await browser.close();
