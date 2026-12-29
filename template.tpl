___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "AppsFlyer Web SDK by Creative Geek",
  "categories": [
    "ATTRIBUTION",
    "ANALYTICS",
    "ADVERTISING"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "Creative Geek",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAEeElEQVR4nO2bQUgUURjHX10N6lIdMz0WaRBFXapDeCnSDnUJyi5eiqQOdkqzk4LkoSIoSMFLEdYxCdFLeZG0KG9pdjBUaAPZ1nR1+/4jE9u2u87M+958A/v9YOvNIt/h/3vvm/dm2C2moSlnFDFUgDAqQBgVIIwKEEYFCKMChFEBwqgAYVSAMCpAGBUgjAoQRgUIowKEUQHCqABhVIAwKkAYFSCMChBGBQijAoRRAcKoAGFUgDAqQBgVIEziBOzYVmXqaqrN7Pyi+Tq/QN/YcfzAPrZaLhAXcPboYXOCQqqv3Uv/76dvNrgz8Mx00CcMqOHXs60VFyICMMuvN542l0+dNNW7d9E3/xMmtEtUp+PiBZZacRO7AASPsCChHEFCazx2xNxraS4ZvE+QWlLEJgAhvbzd5rWJIJQLDfKe3rjqCQhCuVrSxCIAoY90dXrBBaVUaGFFglK1koBzAbgZIrAw4YNioSH0sCJBsVpJwamAqIGBwtBQY+JBj7cCwlJYK0k4E2ATGCgMbaS701tNUSislSScCUDbCXqTLEZ+aNg1tdMnKvm1koYTAZipmLE2+KFhBWElYUVFxa+VRJwIQPiQYIMfWt/Na95Bywa/VhJhF4DgIcAWhNb3ZsTM9D+iKztQq2IEcMxYgNB+ptN00r1CV3agVsUIyL0epH/tQWh4sIatrC2oVRECuNoP6Ho+aNrOn6ORPRUjwHa7mE8/9X+OVgYqRgBX/wdD4xOm4dBBGtlTMQJGu+96b6A4GP34yWtpHKiACKiACCRVQMNQnxnbmaGRPWszKfPr8TiNeFABIUm0gKTehDkFZN/PmcyLzzTigVVAUrehnAJWhqfN7+EvNOKBVQBaRhIPYpwCMk/GTXY6RSMeWAUAzkcReJ9QV1NtbGETsJw1S50jNOCDXQDXfQACuB7GcQng7v+AXQBXG4IArsfRXAK42w9gFwA4tqMQgMMTx4riEMC9/fRxIoBjFfgC8Epy8mGP2V5VRd9Gg0OAi9kPnAgAr9pvec/zo+ILALbbW1sB2alFkxmYpBE/zgTgJfokvUzfQzM4CvkCgE1bsxGQSy2b9P0xk8tk6YofZwIA3maNUiuK0j4KBUAoJNRF2JZGFkDbTvT9te9LdOEGpwJAVAmFAkDUWpEExBA+cC4ARAmumACAmzLuL2FWQmgBMYUPYhEAwgZXSgBAO+qlA1rQ7WkYAesUembgg1lPBft7W2IT4NPatPEDjc1WQzkBPnhU0dvSvOmNPpAAmvV4yLby9htdxEfsAgBmcGvjxk+USoUXRIAP6rQ2nSm5usoJwC5nlR4xrLybdbbTKYeIgHwwi/Gjuvqavf9sM8MI8MG9ppHOHjgI1tdW/11lhQJwqkWryU4tODlchUFcQDEQIH5Wio8tkPJj66qZW0uLh12MRAqoJFSAMCpAGBUgjAoQRgUIowKEUQHCqABhVIAwKkAYFSCMChBGBQijAoRRAcKoAGFUgDAqQBgVIIwKEEYFCKMChFEBwqgAYVSAMCpAGBUgzB+QVc8fFZ/xIQAAAABJRU5ErkJggg=="
  },
  "description": "Loads the AppsFlyer Web SDK, with optional Smart Banners and Advanced SDK Verification, sends events and sets the customer user ID. Documentation and support: https://github.com/Creative-Geek-IL/appsflyer-web-sdk",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "tagType",
    "displayName": "Tag type",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "init",
        "displayValue": "Load the SDK"
      },
      {
        "value": "event",
        "displayValue": "Send an event"
      },
      {
        "value": "setCustomerUserId",
        "displayValue": "Set the customer user ID"
      }
    ],
    "simpleValueType": true,
    "defaultValue": "init",
    "alwaysInSummary": true,
    "help": "Use one \u003cb\u003eLoad the SDK\u003c/b\u003e tag per page. Visits are recorded automatically when the SDK loads. The other tag types can fire before it: their calls wait in a queue."
  },
  {
    "type": "GROUP",
    "name": "initGroup",
    "displayName": "SDK setup",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "webSdkId",
        "displayName": "Web SDK ID",
        "simpleValueType": true,
        "help": "Also called Web Dev Key. In AppsFlyer, open \u003cb\u003eApp Settings\u003c/b\u003e, select your web app (the one with the \u003ci\u003ewebsite-\u003c/i\u003e prefix) and copy the \u003cb\u003eWeb SDK ID\u003c/b\u003e from \u003cb\u003eSDK authentication\u003c/b\u003e.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "CHECKBOX",
        "name": "enableSmartBanners",
        "checkboxText": "Enable Smart Banners",
        "simpleValueType": true,
        "help": "Loads the Smart Banners plugin and shows the banner. AppsFlyer only shows banners in mobile browsers.",
        "defaultValue": false,
        "subParams": [
          {
            "type": "TEXT",
            "name": "smartBannerKey",
            "displayName": "Smart Banner key",
            "simpleValueType": true,
            "help": "In AppsFlyer, open \u003cb\u003eEngage\u003c/b\u003e \u0026gt; \u003cb\u003eWeb to App\u003c/b\u003e \u0026gt; \u003cb\u003eSmart Banners\u003c/b\u003e and copy the key.\u003cbr/\u003e\u003cbr/\u003eTo show banners on some pages only, use a variable that returns undefined on the others.",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "enableSmartBanners",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "tagType",
        "paramValue": "init",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "verificationGroup",
    "displayName": "SDK verification",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "RADIO",
        "name": "sdkVerification",
        "displayName": "Advanced SDK verification",
        "radioItems": [
          {
            "value": "off",
            "displayValue": "Off (standard SDK)"
          },
          {
            "value": "loader",
            "displayValue": "Partial: verify the SDK, but not its loader",
            "help": "Loads AppsFlyer\u0027s verification loader, which checks the signature and hash of the SDK before running it. GTM templates can\u0027t set the \u003ci\u003eintegrity\u003c/i\u003e attribute, so the loader itself is not checked. An attacker who can replace the loader can bypass this."
          }
        ],
        "simpleValueType": true,
        "defaultValue": "off",
        "help": "Checks that the SDK is exactly what AppsFlyer published. It needs HTTPS and adds about 250 ms to the loading time. \u003ca href=\"https://support.appsflyer.com/marketers/docs/integrate-appsflyer-web-sdk#advanced-sdk-verification\" target=\"_blank\"\u003eAppsFlyer documentation\u003c/a\u003e"
      },
      {
        "type": "LABEL",
        "name": "partialVerificationLabel",
        "displayName": "\u003cb\u003ePartial verification:\u003c/b\u003e the SDK\u0027s signature and hash are checked before it runs, but the loader that does the checking is not verified, because GTM templates can\u0027t set the \u003ci\u003eintegrity\u003c/i\u003e attribute. For AppsFlyer\u0027s complete verification, use their Custom HTML snippet instead of this tag type.\u003cbr/\u003e\u003cbr/\u003e",
        "enablingConditions": [
          {
            "paramName": "sdkVerification",
            "paramValue": "loader",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "cspNonce",
        "displayName": "CSP nonce (optional)",
        "simpleValueType": true,
        "help": "Only for sites whose Content Security Policy uses a nonce. Select a variable that returns the nonce of the current page. The loader adds it to the SDK script.",
        "enablingConditions": [
          {
            "paramName": "sdkVerification",
            "paramValue": "loader",
            "type": "EQUALS"
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "tagType",
        "paramValue": "init",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "customerUserId",
    "displayName": "Customer user ID",
    "simpleValueType": true,
    "help": "Your internal user ID, the same one your mobile apps send to AppsFlyer. Don\u0027t use an email address, phone number or other personal data. Empty values are not sent. Optional when loading the SDK.",
    "enablingConditions": [
      {
        "paramName": "tagType",
        "paramValue": "init",
        "type": "EQUALS"
      },
      {
        "paramName": "tagType",
        "paramValue": "setCustomerUserId",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "eventGroup",
    "displayName": "Event",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "eventNameSetup",
        "displayName": "Event name setup method",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "standard",
            "displayValue": "Standard event"
          },
          {
            "value": "custom",
            "displayValue": "Custom event"
          },
          {
            "value": "inherit",
            "displayValue": "Inherit from Data Layer"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "standard",
        "help": "\u003cb\u003eInherit from Data Layer\u003c/b\u003e converts these GA4 names:\u003cbr/\u003e\u003cbr/\u003e\u003cul\u003e\u003cli\u003e\u003ci\u003epurchase\u003c/i\u003e -\u003e \u003ci\u003eaf_purchase\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003ebegin_checkout\u003c/i\u003e -\u003e \u003ci\u003eaf_initiated_checkout\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003eadd_payment_info\u003c/i\u003e -\u003e \u003ci\u003eaf_add_payment_info\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003eadd_to_cart\u003c/i\u003e -\u003e \u003ci\u003eaf_add_to_cart\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003eadd_to_wishlist\u003c/i\u003e -\u003e \u003ci\u003eaf_add_to_wishlist\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003eview_item\u003c/i\u003e -\u003e \u003ci\u003eaf_content_view\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003eview_item_list\u003c/i\u003e -\u003e \u003ci\u003eaf_list_view\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003esearch\u003c/i\u003e -\u003e \u003ci\u003eaf_search\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003esign_up\u003c/i\u003e -\u003e \u003ci\u003eaf_complete_registration\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003elogin\u003c/i\u003e -\u003e \u003ci\u003eaf_login\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003esubscribe\u003c/i\u003e -\u003e \u003ci\u003eaf_subscribe\u003c/i\u003e\u003c/li\u003e\u003cli\u003e\u003ci\u003estart_trial\u003c/i\u003e -\u003e \u003ci\u003eaf_start_trial\u003c/i\u003e\u003c/li\u003e\u003c/ul\u003e\u003cbr/\u003eOther names are sent as they are. Built-in events such as \u003ci\u003egtm.js\u003c/i\u003e are not sent."
      },
      {
        "type": "SELECT",
        "name": "eventNameStandard",
        "displayName": "Event name",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "af_purchase",
            "displayValue": "af_purchase"
          },
          {
            "value": "af_initiated_checkout",
            "displayValue": "af_initiated_checkout"
          },
          {
            "value": "af_add_payment_info",
            "displayValue": "af_add_payment_info"
          },
          {
            "value": "af_add_to_cart",
            "displayValue": "af_add_to_cart"
          },
          {
            "value": "af_add_to_wishlist",
            "displayValue": "af_add_to_wishlist"
          },
          {
            "value": "af_content_view",
            "displayValue": "af_content_view"
          },
          {
            "value": "af_list_view",
            "displayValue": "af_list_view"
          },
          {
            "value": "af_search",
            "displayValue": "af_search"
          },
          {
            "value": "af_complete_registration",
            "displayValue": "af_complete_registration"
          },
          {
            "value": "af_login",
            "displayValue": "af_login"
          },
          {
            "value": "af_subscribe",
            "displayValue": "af_subscribe"
          },
          {
            "value": "af_start_trial",
            "displayValue": "af_start_trial"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "af_purchase",
        "enablingConditions": [
          {
            "paramName": "eventNameSetup",
            "paramValue": "standard",
            "type": "EQUALS"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "TEXT",
        "name": "eventNameCustom",
        "displayName": "Event name",
        "simpleValueType": true,
        "help": "Use the same names as in your mobile app.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "eventNameSetup",
            "paramValue": "custom",
            "type": "EQUALS"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "CHECKBOX",
        "name": "enableDataLayerMapping",
        "checkboxText": "Map GA4 ecommerce data from the Data Layer",
        "simpleValueType": true,
        "help": "Reads \u003ci\u003evalue\u003c/i\u003e, \u003ci\u003ecurrency\u003c/i\u003e, \u003ci\u003etransaction_id\u003c/i\u003e, \u003ci\u003eitems\u003c/i\u003e and \u003ci\u003esearch_term\u003c/i\u003e. The value is sent as revenue only for \u003ci\u003eaf_purchase\u003c/i\u003e (and names that start with it) and \u003ci\u003eaf_subscribe\u003c/i\u003e. For other events it is sent as \u003ci\u003eaf_price\u003c/i\u003e. The fields below take priority.",
        "defaultValue": true,
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "enableCurrentDataLayerOnly",
            "checkboxText": "Use data only from the most recent Data Layer push (ignore recursive merges)",
            "simpleValueType": true,
            "defaultValue": true,
            "enablingConditions": [
              {
                "paramName": "enableDataLayerMapping",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "eventRevenue",
        "displayName": "Revenue",
        "simpleValueType": true,
        "help": "Only for events where money was actually paid. A plain number with no currency symbol, for example 49.99.",
        "valueHint": "49.99"
      },
      {
        "type": "TEXT",
        "name": "eventRevenueCurrency",
        "displayName": "Revenue currency",
        "simpleValueType": true,
        "help": "A 3-letter ISO 4217 code. AppsFlyer uses USD if it is empty.",
        "valueHint": "USD"
      },
      {
        "type": "TEXT",
        "name": "eventId",
        "displayName": "Event ID",
        "simpleValueType": true,
        "help": "Sent as \u003ci\u003eaf_customer_event_id\u003c/i\u003e. Use a unique value per event, and the same value in the server-to-server API, so the event can be deduplicated."
      }
    ],
    "enablingConditions": [
      {
        "paramName": "tagType",
        "paramValue": "event",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "eventValueGroup",
    "displayName": "Event parameters",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "LABEL",
        "name": "eventValueLabel",
        "displayName": "Sent in \u003cb\u003eeventValue\u003c/b\u003e. AppsFlyer cuts it at 3,000 characters.\u003cbr/\u003e\u003cbr/\u003e"
      },
      {
        "type": "SELECT",
        "name": "eventValueFromVariable",
        "displayName": "Load parameters from variable",
        "macrosInSelect": true,
        "selectItems": [],
        "simpleValueType": true,
        "notSetText": "-",
        "help": "A variable that returns an object. Parameters in the table below take priority."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "eventValueList",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Parameter name",
            "name": "name",
            "type": "TEXT",
            "isUnique": true,
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Parameter value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add parameter"
      }
    ],
    "enablingConditions": [
      {
        "paramName": "tagType",
        "paramValue": "event",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "consentGroup",
    "displayName": "Consent settings",
    "groupStyle": "ZIPPY_OPEN_ON_PARAM",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableConsentMode",
        "checkboxText": "Wait for Consent Mode",
        "simpleValueType": true,
        "help": "Nothing is loaded or sent until consent is granted. If it is granted later on the same page, the tag then runs with the data it had when it fired. Use the same setting in all your AppsFlyer tags.",
        "defaultValue": false,
        "subParams": [
          {
            "type": "SELECT",
            "name": "consentType",
            "displayName": "Required consent",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "ad_storage",
                "displayValue": "ad_storage"
              },
              {
                "value": "analytics_storage",
                "displayValue": "analytics_storage"
              },
              {
                "value": "both",
                "displayValue": "Both"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "ad_storage",
            "enablingConditions": [
              {
                "paramName": "enableConsentMode",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const addConsentListener = require('addConsentListener');
const callInWindow = require('callInWindow');
const copyFromDataLayer = require('copyFromDataLayer');
const copyFromWindow = require('copyFromWindow');
const createQueue = require('createQueue');
const encodeUriComponent = require('encodeUriComponent');
const getTimestampMillis = require('getTimestampMillis');
const getType = require('getType');
const injectScript = require('injectScript');
const isConsentGranted = require('isConsentGranted');
const logToConsole = require('logToConsole');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const makeTableMap = require('makeTableMap');
const Object = require('Object');
const setInWindow = require('setInWindow');
const templateStorage = require('templateStorage');

const SDK_BASE_URL = 'https://websdk.appsflyersdk.com';
const LOADER_URL = SDK_BASE_URL + '/manifestLoader.v1.js';
const CONSENT_CALLBACKS_KEY = 'appsflyer_consent_callbacks';

// Call-once methods. They share one flag, so only the first call of either one reaches GTM.
let isTagExecutionFinished = false;

const gtmOnSuccess = () => {
  if (isTagExecutionFinished) return;
  isTagExecutionFinished = true;
  data.gtmOnSuccess();
};

const gtmOnFailure = () => {
  if (isTagExecutionFinished) return;
  isTagExecutionFinished = true;
  data.gtmOnFailure();
};

/*==============================================================================
==============================================================================*/

const action = getAction();
if (!action) return gtmOnFailure();

const isConsentPending = !runWhenConsentGranted(action);

if (isConsentPending) {
  // The action runs later, if consent is granted. Finish now to avoid the 'Still running' status.
  return gtmOnSuccess();
}

/*==============================================================================
  Vendor related functions
==============================================================================*/

// Reads all the tag's inputs now, and returns the function to run once consent allows it.
function getAction() {
  if (data.tagType === 'event') {
    const eventName = getEventName();
    if (!eventName) {
      log('Event not sent: the event name is empty or is a built-in GTM event.');
      return;
    }
    const eventData = getEventData(eventName);
    return () => {
      callSdk('event', eventData);
      gtmOnSuccess();
    };
  }

  const customerUserId = getCustomerUserId();

  if (data.tagType === 'setCustomerUserId') {
    return () => {
      if (customerUserId) callSdk('setCustomerUserId', customerUserId);
      else log('Customer User ID not set: the value is empty.');
      gtmOnSuccess();
    };
  }

  if (!hasValue(data.webSdkId)) {
    log('SDK not loaded: the Web SDK ID is empty.');
    return;
  }
  return () => initSdk(customerUserId);
}

function initSdk(customerUserId) {
  // Set by this template and by AppsFlyer's own snippets. Loading the SDK twice breaks it.
  if (copyFromWindow('AppsFlyerSdkObject')) {
    log('SDK not loaded: it is already on this page.');
    return gtmOnSuccess();
  }

  const smartBannerKey = data.enableSmartBanners ? data.smartBannerKey : undefined;
  const hasSmartBanners = hasValue(smartBannerKey);
  const webSdkId = makeString(data.webSdkId).trim();
  const plugins = hasSmartBanners ? ['banners', 'pba'] : ['pba'];

  const sdkConfig = { pba: { webAppId: webSdkId } };
  if (hasSmartBanners) sdkConfig.banners = { key: makeString(smartBannerKey).trim() };

  createSdkQueue();
  setInWindow('AppsFlyerSdkObject', 'AF', true);
  setInWindow('AF.id', sdkConfig, false);
  setInWindow('AF.plugins', {}, true);

  if (customerUserId) callSdk('setCustomerUserId', customerUserId);
  if (hasSmartBanners) callInWindow('AF', 'banners', 'showBanner');

  loadSdk(webSdkId, plugins);
}

function loadSdk(webSdkId, plugins) {
  if (data.sdkVerification !== 'loader') {
    return injectSdkScript(
      SDK_BASE_URL + '/?st=' + plugins.join(',') + '&af_id=' + encodeUriComponent(webSdkId)
    );
  }

  // Partial verification: the loader checks the SDK's signature and hash before running it.
  // The loader itself is not checked, because injectScript can't set the integrity attribute.
  const loaderConfig = { baseUrl: SDK_BASE_URL, plugins: plugins };
  if (hasValue(data.cspNonce)) loaderConfig.nonce = data.cspNonce;
  setInWindow('AF_LOADER_CONFIG', loaderConfig, true);

  injectSdkScript(LOADER_URL);
}

function injectSdkScript(url) {
  injectScript(url, gtmOnSuccess, () => {
    // Lets another tag execution try again.
    setInWindow('AppsFlyerSdkObject', undefined, true);
    gtmOnFailure();
  });
}

// Same queue as in AppsFlyer's snippet. The SDK replaces window.AF and replays AF.q when it starts.
function createSdkQueue() {
  if (getType(copyFromWindow('AF')) === 'function') return;

  setInWindow(
    'AF',
    function (plugin, method, params) {
      const command = [getTimestampMillis(), plugin, method];
      if (params !== undefined) command.push(params);
      callInWindow('AF.q.push', command);
    },
    true
  );
  createQueue('AF.q');
}

function callSdk(method, params) {
  createSdkQueue();
  callInWindow('AF', 'pba', method, params);
}

function getCustomerUserId() {
  if (!hasValue(data.customerUserId)) return;
  const customerUserId = makeString(data.customerUserId).trim();
  if (['undefined', 'null'].indexOf(customerUserId) !== -1) return;
  return customerUserId;
}

function getEventName() {
  if (data.eventNameSetup !== 'inherit') {
    const eventName =
      data.eventNameSetup === 'custom' ? data.eventNameCustom : data.eventNameStandard;
    return hasValue(eventName) ? makeString(eventName).trim() : undefined;
  }

  const dataLayerEventName = copyFromDataLayer('event');
  if (!hasValue(dataLayerEventName)) return;
  if (makeString(dataLayerEventName).indexOf('gtm.') === 0) return;

  const mapEventName = {
    add_payment_info: 'af_add_payment_info',
    add_to_cart: 'af_add_to_cart',
    add_to_wishlist: 'af_add_to_wishlist',
    begin_checkout: 'af_initiated_checkout',
    login: 'af_login',
    purchase: 'af_purchase',
    search: 'af_search',
    sign_up: 'af_complete_registration',
    start_trial: 'af_start_trial',
    subscribe: 'af_subscribe',
    view_item: 'af_content_view',
    view_item_list: 'af_list_view'
  };
  return mapEventName[dataLayerEventName] || makeString(dataLayerEventName);
}

function getEventData(eventName) {
  const eventData = { eventType: 'EVENT', eventName: eventName };
  const mapped = data.enableDataLayerMapping
    ? getDataLayerEventData(eventName)
    : { eventValue: {} };

  const revenue = toNumber(hasValue(data.eventRevenue) ? data.eventRevenue : mapped.revenue);
  if (revenue) {
    const currency = hasValue(data.eventRevenueCurrency)
      ? data.eventRevenueCurrency
      : mapped.currency;
    eventData.eventRevenue = revenue;
    if (hasValue(currency)) {
      eventData.eventRevenueCurrency = makeString(currency).trim().toUpperCase();
    }
  }

  const eventValue = mapped.eventValue;
  if (getType(data.eventValueFromVariable) === 'object') {
    mergeObjects(eventValue, data.eventValueFromVariable);
  }
  if (data.eventValueList && data.eventValueList.length) {
    mergeObjects(eventValue, makeTableMap(data.eventValueList, 'name', 'value'));
  }
  if (hasValue(data.eventId)) eventValue.af_customer_event_id = makeString(data.eventId);

  const cleanEventValue = removeEmptyValues(eventValue);
  if (Object.keys(cleanEventValue).length) eventData.eventValue = cleanEventValue;

  return eventData;
}

// Maps GA4 ecommerce data to AppsFlyer's parameters.
function getDataLayerEventData(eventName) {
  const ecommerceFromDataLayer = getDL('ecommerce');
  const ecommerce = getType(ecommerceFromDataLayer) === 'object' ? ecommerceFromDataLayer : {};
  const getValue = (key) => (hasValue(ecommerce[key]) ? ecommerce[key] : getDL(key));

  const value = toNumber(getValue('value'));
  const currency = getValue('currency');
  const items = getValue('items');
  const eventValue = {
    af_order_id: getValue('transaction_id'),
    af_search_string: getDL('search_term')
  };

  if (getType(items) === 'array' && items.length) {
    eventValue.af_order_info = items.map((item) =>
      removeEmptyValues({
        sku: item.item_id,
        revenue: toNumber(item.price),
        qty: toNumber(item.quantity) || 1,
        content_name: item.item_name,
        content_category: item.item_category,
        brand: item.item_brand
      })
    );
  }

  // Only realized revenue goes to eventRevenue. Anything else would be counted as revenue too.
  const isRevenueEvent = eventName.indexOf('af_purchase') === 0 || eventName === 'af_subscribe';
  if (isRevenueEvent) return { revenue: value, currency: currency, eventValue: eventValue };

  if (value) {
    eventValue.af_price = value;
    eventValue.af_currency = currency;
  }
  return { eventValue: eventValue };
}

function getDL(name) {
  return copyFromDataLayer(name, data.enableCurrentDataLayerOnly ? 1 : 2);
}

/*==============================================================================
  Consent
==============================================================================*/

// Returns true if the callback ran right away, false if it waits for consent.
function runWhenConsentGranted(callback) {
  const consentTypes = getRequiredConsentTypes();

  if (consentTypes.every((type) => isConsentGranted(type))) {
    callback();
    return true;
  }

  const callbacks = templateStorage.getItem(CONSENT_CALLBACKS_KEY) || [];
  callbacks.push({ consentTypes: consentTypes, run: callback });
  templateStorage.setItem(CONSENT_CALLBACKS_KEY, callbacks);
  consentTypes.forEach(listenToConsent);
  return false;
}

function getRequiredConsentTypes() {
  if (!data.enableConsentMode) return [];
  if (data.consentType === 'both') return ['ad_storage', 'analytics_storage'];
  return [data.consentType || 'ad_storage'];
}

function listenToConsent(consentType) {
  const listenerKey = 'appsflyer_consent_listener_' + consentType;
  if (templateStorage.getItem(listenerKey)) return;
  templateStorage.setItem(listenerKey, true);

  addConsentListener(consentType, (changedType, granted) => {
    if (changedType !== consentType || !granted) return;

    const isReady = (item) =>
      item.consentTypes.every((type) => type === changedType || isConsentGranted(type));
    const callbacks = templateStorage.getItem(CONSENT_CALLBACKS_KEY) || [];
    templateStorage.setItem(
      CONSENT_CALLBACKS_KEY,
      callbacks.filter((item) => !isReady(item))
    );
    callbacks.filter(isReady).forEach((item) => item.run());
  });
}

/*==============================================================================
  Helpers
==============================================================================*/

function hasValue(value) {
  return value !== undefined && value !== null && value !== '';
}

function toNumber(value) {
  if (!hasValue(value)) return;
  const number = makeNumber(value);
  // NaN is the only value that isn't equal to itself.
  return number === number ? number : undefined;
}

function mergeObjects(target, source) {
  Object.keys(source).forEach((key) => {
    target[key] = source[key];
  });
  return target;
}

function removeEmptyValues(object) {
  const result = {};
  Object.keys(object).forEach((key) => {
    if (hasValue(object[key])) result[key] = object[key];
  });
  return result;
}

function log(message) {
  logToConsole('[AppsFlyer Web SDK tag] ' + message);
}


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AF"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AF.q"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AF.q.push"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AF.id"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AF.plugins"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AF_LOADER_CONFIG"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AppsFlyerSdkObject"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://websdk.appsflyersdk.com/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "read_data_layer",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedKeys",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "keyPatterns",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "event"
              },
              {
                "type": 1,
                "string": "ecommerce"
              },
              {
                "type": 1,
                "string": "value"
              },
              {
                "type": 1,
                "string": "currency"
              },
              {
                "type": 1,
                "string": "transaction_id"
              },
              {
                "type": 1,
                "string": "items"
              },
              {
                "type": 1,
                "string": "search_term"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_template_storage",
        "versionId": "1"
      },
      "param": []
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: '[Init] Standard SDK without Smart Banners'
  code: |-
    runCode(mockData);

    assertThat(injectedUrls).isEqualTo(['https://websdk.appsflyersdk.com/?st=pba&af_id=web-sdk-id']);
    assertThat(win.AppsFlyerSdkObject).isEqualTo('AF');
    assertThat(win['AF.id']).isEqualTo({ pba: { webAppId: 'web-sdk-id' } });
    assertThat(win['AF.plugins']).isEqualTo({});
    assertThat(win.AF_LOADER_CONFIG).isUndefined();
    assertThat(sdkCalls.length).isEqualTo(0);
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: '[Init] Standard SDK with Smart Banners shows the banner'
  code: |-
    mockData.enableSmartBanners = true;
    mockData.smartBannerKey = 'banner-key';

    runCode(mockData);

    assertThat(injectedUrls).isEqualTo(['https://websdk.appsflyersdk.com/?st=banners,pba&af_id=web-sdk-id']);
    assertThat(win['AF.id']).isEqualTo({ pba: { webAppId: 'web-sdk-id' }, banners: { key: 'banner-key' } });
    assertThat(sdkCalls).isEqualTo([['banners', 'showBanner']]);
    assertApi('gtmOnSuccess').wasCalled();
- name: '[Init] Smart Banners are skipped when the key resolves to undefined'
  code: |-
    mockData.enableSmartBanners = true;
    mockData.smartBannerKey = undefined;

    runCode(mockData);

    assertThat(injectedUrls).isEqualTo(['https://websdk.appsflyersdk.com/?st=pba&af_id=web-sdk-id']);
    assertThat(win['AF.id']).isEqualTo({ pba: { webAppId: 'web-sdk-id' } });
    assertThat(sdkCalls.length).isEqualTo(0);
- name: '[Init] The Smart Banner key is ignored when Smart Banners are off'
  code: |-
    mockData.enableSmartBanners = false;
    mockData.smartBannerKey = 'banner-key';

    runCode(mockData);

    assertThat(win['AF.id']).isEqualTo({ pba: { webAppId: 'web-sdk-id' } });
- name: '[Verification] Loader mode without Smart Banners injects the manifest loader'
  code: |-
    mockData.sdkVerification = 'loader';

    runCode(mockData);

    assertThat(injectedUrls).isEqualTo(['https://websdk.appsflyersdk.com/manifestLoader.v1.js']);
    assertThat(win.AF_LOADER_CONFIG).isEqualTo({ baseUrl: 'https://websdk.appsflyersdk.com', plugins: ['pba'] });
    assertApi('gtmOnSuccess').wasCalled();
- name: '[Verification] Loader mode with Smart Banners and a CSP nonce'
  code: |-
    mockData.sdkVerification = 'loader';
    mockData.enableSmartBanners = true;
    mockData.smartBannerKey = 'banner-key';
    mockData.cspNonce = 'abc123';

    runCode(mockData);

    assertThat(win.AF_LOADER_CONFIG).isEqualTo({
      baseUrl: 'https://websdk.appsflyersdk.com',
      plugins: ['banners', 'pba'],
      nonce: 'abc123'
    });
    assertThat(sdkCalls).isEqualTo([['banners', 'showBanner']]);
- name: '[Init] Does not load the SDK twice'
  code: |-
    win.AppsFlyerSdkObject = 'AF';

    runCode(mockData);

    assertThat(injectedUrls.length).isEqualTo(0);
    assertThat(win['AF.id']).isUndefined();
    assertApi('gtmOnSuccess').wasCalled();
- name: '[Init] A failed load calls gtmOnFailure and allows a retry'
  code: |-
    scriptLoads = false;

    runCode(mockData);

    assertThat(win.AppsFlyerSdkObject).isUndefined();
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: '[Init] An empty Web SDK ID fails the tag'
  code: |-
    mockData.webSdkId = undefined;

    runCode(mockData);

    assertThat(injectedUrls.length).isEqualTo(0);
    assertApi('gtmOnFailure').wasCalled();
- name: '[Init] Sets the Customer User ID as a string'
  code: |-
    mockData.customerUserId = 663274;

    runCode(mockData);

    assertThat(sdkCalls).isEqualTo([['pba', 'setCustomerUserId', '663274']]);
- name: '[Queue] Creates a stub that stores commands with a timestamp'
  code: |-
    win.AF = undefined;
    mockData.tagType = 'setCustomerUserId';
    mockData.customerUserId = 'user-1';

    runCode(mockData);
    win.AF('banners', 'showBanner');

    assertThat(sdkQueue).isEqualTo([
      [1700000000000, 'pba', 'setCustomerUserId', 'user-1'],
      [1700000000000, 'banners', 'showBanner']
    ]);
    assertThat(injectedUrls.length).isEqualTo(0);
    assertThat(win.AppsFlyerSdkObject).isUndefined();
- name: '[Customer User ID] Empty values are not sent'
  code: |-
    mockData.tagType = 'setCustomerUserId';

    [undefined, null, '', ' ', 'undefined', 'null'].forEach((value) => {
      mockData.customerUserId = value;
      runCode(mockData);
    });

    assertThat(sdkCalls.length).isEqualTo(0);
- name: '[Event] Standard event with revenue, event ID and parameters'
  code: |-
    mockData.tagType = 'event';
    mockData.eventNameSetup = 'standard';
    mockData.eventNameStandard = 'af_purchase';
    mockData.eventRevenue = '49.99';
    mockData.eventRevenueCurrency = 'eur';
    mockData.eventId = 'evt-1';
    mockData.eventValueFromVariable = { af_order_id: 'from-variable', color: 'blue', empty: '' };
    mockData.eventValueList = [{ name: 'af_order_id', value: 'from-table' }];

    runCode(mockData);

    assertThat(sdkCalls).isEqualTo([
      [
        'pba',
        'event',
        {
          eventType: 'EVENT',
          eventName: 'af_purchase',
          eventRevenue: 49.99,
          eventRevenueCurrency: 'EUR',
          eventValue: { af_order_id: 'from-table', color: 'blue', af_customer_event_id: 'evt-1' }
        }
      ]
    ]);
    assertApi('gtmOnSuccess').wasCalled();
- name: '[Event] Custom event leaves out revenue, currency and parameters that are empty or invalid'
  code: |-
    mockData.tagType = 'event';
    mockData.eventNameSetup = 'custom';
    mockData.eventNameCustom = 'newsletter';
    mockData.eventRevenue = '$10.50';
    mockData.eventRevenueCurrency = 'USD';

    runCode(mockData);

    assertThat(sdkCalls).isEqualTo([['pba', 'event', { eventType: 'EVENT', eventName: 'newsletter' }]]);
- name: '[Event] GA4 purchase maps to revenue and order details'
  code: |-
    mockData.tagType = 'event';
    mockData.eventNameSetup = 'inherit';
    mockData.enableDataLayerMapping = true;
    dataLayerData = {
      event: 'purchase',
      ecommerce: {
        transaction_id: 'T-1',
        value: 30,
        currency: 'ILS',
        items: [{ item_id: 'SKU1', item_name: 'Shirt', price: '15', quantity: 2, item_brand: 'CG' }]
      }
    };

    runCode(mockData);

    assertThat(sdkCalls[0][2]).isEqualTo({
      eventType: 'EVENT',
      eventName: 'af_purchase',
      eventRevenue: 30,
      eventRevenueCurrency: 'ILS',
      eventValue: {
        af_order_id: 'T-1',
        af_order_info: [{ sku: 'SKU1', revenue: 15, qty: 2, content_name: 'Shirt', brand: 'CG' }]
      }
    });
- name: '[Event] GA4 add_to_cart value is a price, not revenue'
  code: |-
    mockData.tagType = 'event';
    mockData.eventNameSetup = 'inherit';
    mockData.enableDataLayerMapping = true;
    dataLayerData = { event: 'add_to_cart', ecommerce: { value: 15, currency: 'USD' } };

    runCode(mockData);

    assertThat(sdkCalls[0][2]).isEqualTo({
      eventType: 'EVENT',
      eventName: 'af_add_to_cart',
      eventValue: { af_price: 15, af_currency: 'USD' }
    });
- name: '[Event] Unmapped names pass through and built-in GTM events are rejected'
  code: |-
    mockData.tagType = 'event';
    mockData.eventNameSetup = 'inherit';

    dataLayerData = { event: 'demo_booked' };
    runCode(mockData);
    assertThat(sdkCalls[0][2].eventName).isEqualTo('demo_booked');
    assertApi('gtmOnFailure').wasNotCalled();

    dataLayerData = { event: 'gtm.js' };
    runCode(mockData);
    assertThat(sdkCalls.length).isEqualTo(1);
    assertApi('gtmOnFailure').wasCalled();
- name: '[Consent] Nothing loads until consent is granted'
  code: |-
    mockData.enableConsentMode = true;
    mockData.consentType = 'ad_storage';
    consentState = { ad_storage: false };

    runCode(mockData);

    assertThat(injectedUrls.length).isEqualTo(0);
    assertThat(win.AppsFlyerSdkObject).isUndefined();
    assertApi('gtmOnSuccess').wasCalled();

    changeConsent('ad_storage', true);
    assertThat(injectedUrls.length).isEqualTo(1);

    changeConsent('ad_storage', true);
    assertThat(injectedUrls.length).isEqualTo(1);
- name: '[Consent] Both types are needed when both are selected, and events keep their data'
  code: |-
    mockData.tagType = 'event';
    mockData.eventNameSetup = 'custom';
    mockData.eventNameCustom = 'lead';
    mockData.enableConsentMode = true;
    mockData.consentType = 'both';
    consentState = { ad_storage: false, analytics_storage: false };

    runCode(mockData);
    changeConsent('ad_storage', true);
    assertThat(sdkCalls.length).isEqualTo(0);

    changeConsent('analytics_storage', true);
    assertThat(sdkCalls).isEqualTo([['pba', 'event', { eventType: 'EVENT', eventName: 'lead' }]]);
- name: '[Consent] Runs right away when consent is already granted'
  code: |-
    mockData.enableConsentMode = true;
    mockData.consentType = 'both';
    consentState = { ad_storage: true, analytics_storage: true };

    runCode(mockData);

    assertThat(injectedUrls.length).isEqualTo(1);
    assertApi('addConsentListener').wasNotCalled();
- name: '[Consent] A script failure after a consent wait reports to GTM only once'
  code: |-
    mockData.enableConsentMode = true;
    consentState = { ad_storage: false };
    scriptLoads = false;

    runCode(mockData);
    changeConsent('ad_storage', true);

    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
setup: |-
  // A small fake window. Nested keys such as 'AF.id' are stored under their full path.
  const win = {};
  let sdkCalls = [];
  let sdkQueue = [];
  win.AF = (plugin, method, params) => {
    sdkCalls.push(params === undefined ? [plugin, method] : [plugin, method, params]);
  };

  mock('copyFromWindow', (key) => win[key]);
  mock('setInWindow', (key, value, overrideExisting) => {
    if (win[key] !== undefined && !overrideExisting) return false;
    win[key] = value;
    return true;
  });
  mock('callInWindow', (key, first, second, third) => {
    if (key === 'AF.q.push') return sdkQueue.push(first);
    if (key === 'AF') return win.AF(first, second, third);
  });

  mock('createQueue', () => () => {});

  let scriptLoads = true;
  let injectedUrls = [];
  mock('injectScript', (url, onSuccess, onFailure) => {
    injectedUrls.push(url);
    if (scriptLoads) onSuccess();
    else onFailure();
  });

  let dataLayerData = {};
  mock('copyFromDataLayer', (key) => dataLayerData[key]);

  mock('getTimestampMillis', 1700000000000);

  let consentState = {};
  let consentListeners = [];
  mock('isConsentGranted', (type) => !!consentState[type]);
  mock('addConsentListener', (type, listener) => {
    consentListeners.push({ type: type, listener: listener });
  });
  const changeConsent = (type, granted) => {
    consentState[type] = granted;
    consentListeners.forEach((item) => {
      if (item.type === type) item.listener(type, granted);
    });
  };

  const storage = {};
  mockObject('templateStorage', {
    getItem: (key) => storage[key],
    setItem: (key, value) => {
      storage[key] = value;
    }
  });

  const mockData = {
    tagType: 'init',
    webSdkId: 'web-sdk-id',
    enableSmartBanners: false,
    sdkVerification: 'off',
    enableDataLayerMapping: false,
    enableCurrentDataLayerOnly: true,
    enableConsentMode: false
  };


___NOTES___

2026-12-29 - Change Notes:
  - First version.
