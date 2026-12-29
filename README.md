# AppsFlyer Web SDK tag for Google Tag Manager (web)

Loads the [AppsFlyer Web SDK](https://support.appsflyer.com/marketers/docs/integrate-appsflyer-web-sdk), with or without Smart Banners and Advanced SDK Verification, sends events and sets the Customer User ID. This is not an official AppsFlyer template.

## Install

1. In your web container, open **Templates** > **Tag Templates** > **New**.
2. In the menu (three dots), select **Import** and choose `template.tpl`.
3. Save, then create a tag from the template.

## Tag types

| Tag type | What it does | Suggested trigger |
| --- | --- | --- |
| **Load the SDK** | Loads the SDK, which records the visit. Can also show Smart Banners and set the Customer User ID. | Initialization or All Pages, once per page |
| **Send an event** | Sends a standard, custom or Data Layer event. | Your event triggers |
| **Set the customer user ID** | Links the visitor to your internal user ID. | Login and sign-up |

Event and user ID tags can fire before the SDK loads. Their calls wait in AppsFlyer's queue.

If the page already has AppsFlyer's snippet, or the load tag fires twice, the tag doesn't load the SDK again. Remove any old AppsFlyer Custom HTML tag, because it doesn't have this check.

## Smart Banners

Turn on **Enable Smart Banners** and enter the key. The tag loads the plugin and calls `showBanner`. AppsFlyer only shows banners in mobile browsers. To limit them to some pages, use a variable for the key that returns `undefined` on the others.

## Advanced SDK Verification

AppsFlyer's verification has two steps:

1. The browser checks the hash of a small loader, using the `integrity` attribute.
2. The loader checks AppsFlyer's signature, and then the hash of the SDK itself.

GTM templates can't set the `integrity` attribute, so a template alone can only do step 2.

Select **Partial** to load the SDK this way. Someone who can replace the loader itself (for example, by compromising the CDN) can bypass the check.

If you need the complete protection AppsFlyer describes, load the SDK with [their Custom HTML snippet](https://support.appsflyer.com/marketers/docs/integrate-appsflyer-web-sdk#advanced-sdk-verification) instead of the **Load the SDK** tag type. You can still use this template for events and the Customer User ID. AppsFlyer's verified snippet with Smart Banners doesn't include `AF('banners', 'showBanner')`, so add that call to show the banner.

Verification needs HTTPS. If it fails, the SDK doesn't load and the console shows an `[AppsFlyer] loader:` error. The GTM tag can still show as succeeded.

## Events

**Map GA4 ecommerce data from the Data Layer** converts:

| Data Layer | AppsFlyer |
| --- | --- |
| `value`, `currency` on `af_purchase*` and `af_subscribe` | `eventRevenue`, `eventRevenueCurrency` |
| `value`, `currency` on other events | `af_price`, `af_currency` in `eventValue` |
| `transaction_id` | `af_order_id` |
| `items` | `af_order_info` |
| `search_term` | `af_search_string` |

Values in the tag's own fields take priority. Empty values and invalid revenue, such as `$10.50`, are left out. AppsFlyer cuts `eventValue` at 3,000 characters, so large carts can lose data.

## Consent

With **Wait for Consent Mode** on, nothing is loaded or sent until `ad_storage`, `analytics_storage` or both are granted. If consent comes later on the same page, the tag runs then, with the data it had when it fired. Use the same setting in all your AppsFlyer tags.

If a visitor withdraws consent, these tags stop sending. The template doesn't call AppsFlyer's `disableMeasurement()`.

## Content Security Policy

| Directive | Hosts |
| --- | --- |
| `script-src` | `https://websdk.appsflyersdk.com` |
| `connect-src` | `https://websdk.appsflyersdk.com` (verification), `https://wa.appsflyersdk.com`, `https://wa.onelink.me`, `https://banner.appsflyersdk.com` (Smart Banners) |

The `connect-src` hosts come from SDK version 0.0.70. Smart Banners also load images from other AppsFlyer hosts.

## Check that it works

In the browser's Network tab, filter by `appsflyer`. You should see one SDK request and an `events?site-id=` request with `eventType: LOAD`.

## Release a new version

Commit the changes, then add the commit's `sha` and change notes at the top of `versions` in `metadata.yaml`.

## License

Apache 2.0
