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
