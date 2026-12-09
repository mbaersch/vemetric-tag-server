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
  "displayName": "Vemetric (unofficial)",
  "categories": [
    "ANALYTICS"
  ],
  "brand": {
    "id": "mbaersch",
    "displayName": "mbaersch",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABABAMAAABYR2ztAAAAMFBMVEUAAACRavughv57d/6eY/yMYvmklf+RbPsAAP9/OP+ghv+hhv//AP////9+SfZ9SPas3OxtAAAAEHRSTlMA/fwGDl0VoAEDZKMBAaLlmkeJLQAAAxxJREFUeNqVlU9sFFUcxz8zb3a6Q7pkNwa9iIFHLIYCHVJjCLWwwJmzJ8oGDZLiAbiYYII1MehBzB48GENig0c9KJC0nNgEwq062IPlAA4acYgIIzTdle3uepiZ3ffebkl8l3lvft98f3/e7/d9MGCJMs9d5xDHhp9jH8e9OOqubRdMX5LbRHa0+hEn5sC50+rijXX+1Tngs1+i9Gxr1oPwTR2gURzkvbCbCgVXSikrtQH2jyscEwHBV1KOijWyk7MOcFSO9GeZf4c9l6QcLZcRXNwS9CXvMy2llHLEreG7fSHc9J1vZbJmgYpisgDGF9wLM+kPb0MciAW/C7CBtxemv8vs1O8vzrR8g+HEnOrv7JZJ3cXi0vtaQF6uqvSDgxh/WY+43tyonGxaP5o550Y0AO/NGICO3h4Ub8c6oB13NMBfD4wGPD8UaC50SqCBHsO6Zwbgy01GqcunT2p1WGrpDDT0IJuqHQuofRQqEKu9KTAYDt7UGPS5swHR1soUz5ou8h98rvx58ddnYj/23wAL6XX7B75Wru/UGZXBASj+pBbaFvbpdLs4nzAUbiiBHakt7s3SGIsDG2DldYUh4HA2d87TIHGh3cb1VnFXup0Is/H393dTcx5hFbJtqzvdYa8MXlczJnZ09WH+h0wOmJJvNZODc+vPLE3GnXUZIIyDzVkEQU9AznZdPKyRtINzOehp1HCj0BfjvjDoSdDyaqXX0UIlyESs/G+ax1T93XYEMDkUqSJWzjom5PuiSpAxXP8jl2yKn87fAph8KdSEVKSRuU+aFADn8aquk61r6beZcE68iaG0Y1YIYF+ZuhuB8/NdExBZEcDefPQghEk3MsXcS8R3LP7iUHqNJmB1GHAfWtZwt4iamIsOQPscNjhXjekGWN5eAdofbt8DE5/QD+B4CBxuVIo4V08OAkQxEOxerukEyoAMlUqlC16u9II3+C1zcqXSBk+sL/lVzNlM3gMrj72y1fptpb7Gc1i9Vwr96j2DQFn+rn/yVe93M4Leq7e0fudrcWfj1jVfXI9XvAHvaI+hI97oQIv/u/4Dh9Phi21CY0UAAAAASUVORK5CYII="
  },
  "description": "Unofficial Vemetric server tag: sends events with visitor IP / user agent, converts GA4 ecommerce. Uses Vemetric hub API (pageviews, events with user data, identify, update user).",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "GROUP",
    "name": "connectionGroup",
    "displayName": "Vemetric",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "token",
        "displayName": "Project token",
        "simpleValueType": true,
        "valueHint": "e.g. oylNWiM3...",
        "help": "Public token of your project (project settings).",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "TEXT",
        "name": "host",
        "displayName": "Hub URL",
        "simpleValueType": true,
        "valueHint": "https://hub.vemetric.com",
        "help": "Empty: https://hub.vemetric.com. Own proxy or self-hosted hub: its URL. Another URL also has to be added to permission 'Sends HTTP requests' of this template.",
        "valueValidators": [
          {
            "type": "REGEX",
            "args": [
              "^\\s*(https://\\S+|\\{\\{.+\\}\\})?\\s*$"
            ],
            "errorMessage": "https:// URL."
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "forwardClient",
        "checkboxText": "Forward IP address, user agent and referrer of visitor",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "From ip_override / user_agent / page_referrer of event or from request. Vemetric derives geo, device and same cookieless user and session as for browser events from them."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "actionGroup",
    "displayName": "Action",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "action",
        "displayName": "Action",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "track",
            "displayValue": "Track event"
          },
          {
            "value": "identify",
            "displayValue": "Identify (anonymous visitor becomes user)"
          },
          {
            "value": "update",
            "displayValue": "Update user"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "track",
        "alwaysInSummary": true
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "trackGroup",
    "displayName": "Event",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "eventName",
        "displayName": "Event name",
        "simpleValueType": true,
        "valueHint": "e.g. OrderCompleted",
        "help": "Empty: event_name of event. page_view is sent as pageview ($$pageView) with page_location as URL."
      },
      {
        "type": "RADIO",
        "name": "userMode",
        "displayName": "User",
        "radioItems": [
          {
            "value": "anonymous",
            "displayValue": "Visitor of IP address and user agent (matches browser events without cookies)"
          },
          {
            "value": "identified",
            "displayValue": "Identified user"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "anonymous",
        "help": "Identified: event belongs to user with this identifier, user is created if new. Vemetric stores no geo data for these events."
      },
      {
        "type": "TEXT",
        "name": "trackIdentifier",
        "displayName": "User identifier",
        "simpleValueType": true,
        "valueHint": "{{User ID}}",
        "help": "Empty: user_id of event.",
        "enablingConditions": [
          {
            "paramName": "userMode",
            "paramValue": "identified",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "paramsMode",
        "displayName": "Event parameters as custom data",
        "radioItems": [
          {
            "value": "none",
            "displayValue": "None"
          },
          {
            "value": "all",
            "displayValue": "All (except GA4 and request internals)"
          },
          {
            "value": "list",
            "displayValue": "Selected parameters"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "none"
      },
      {
        "type": "TEXT",
        "name": "paramsExcluded",
        "displayName": "Excluded parameters",
        "simpleValueType": true,
        "valueHint": "e.g. debug_mode, page_title",
        "help": "Comma separated.",
        "enablingConditions": [
          {
            "paramName": "paramsMode",
            "paramValue": "all",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "paramsIncluded",
        "displayName": "Parameters",
        "simpleValueType": true,
        "valueHint": "e.g. transaction_id, coupon",
        "help": "Comma separated.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "paramsMode",
            "paramValue": "list",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "eventProperties",
        "displayName": "Additional custom data",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add value"
      },
      {
        "type": "CHECKBOX",
        "name": "ecommerceEnabled",
        "checkboxText": "Convert GA4 ecommerce events",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "Adds value, currency and transaction data, summarizes items as flat values."
      },
      {
        "type": "GROUP",
        "name": "trackDataGroup",
        "displayName": "User data",
        "groupStyle": "ZIPPY_CLOSED",
        "subParams": [
          {
            "type": "SIMPLE_TABLE",
            "name": "trackSet",
            "displayName": "Set",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add value"
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "trackSetOnce",
            "displayName": "Set once",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add value"
          },
          {
            "type": "TEXT",
            "name": "trackUnset",
            "displayName": "Unset",
            "simpleValueType": true,
            "valueHint": "e.g. trial_end, coupon",
            "help": "Comma separated keys."
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "track",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "userGroup",
    "displayName": "User",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "identifier",
        "displayName": "User identifier",
        "simpleValueType": true,
        "valueHint": "{{User ID}}",
        "help": "Empty: user_id of event."
      },
      {
        "type": "TEXT",
        "name": "displayName",
        "displayName": "Display name",
        "simpleValueType": true,
        "valueHint": "e.g. {{User Name}}"
      },
      {
        "type": "TEXT",
        "name": "avatarUrl",
        "displayName": "Avatar URL",
        "simpleValueType": true,
        "valueHint": "https://example.com/avatar.png"
      },
      {
        "type": "GROUP",
        "name": "userDataGroup",
        "displayName": "User data",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "SIMPLE_TABLE",
            "name": "userSet",
            "displayName": "Set",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add value"
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "userSetOnce",
            "displayName": "Set once",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add value"
          },
          {
            "type": "TEXT",
            "name": "userUnset",
            "displayName": "Unset",
            "simpleValueType": true,
            "valueHint": "e.g. trial_end, coupon",
            "help": "Comma separated keys."
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "track",
        "type": "NOT_EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "advancedGroup",
    "displayName": "Advanced",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "timeout",
        "displayName": "Timeout (ms)",
        "simpleValueType": true,
        "valueHint": "2000",
        "valueValidators": [
          {
            "type": "POSITIVE_NUMBER"
          }
        ],
        "defaultValue": "2000"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

const getAllEventData = require('getAllEventData');
const getRemoteAddress = require('getRemoteAddress');
const getRequestHeader = require('getRequestHeader');
const getType = require('getType');
const JSON = require('JSON');
const logToConsole = require('logToConsole');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const Object = require('Object');
const sendHttpRequest = require('sendHttpRequest');

const DEFAULT_HOST = 'https://hub.vemetric.com';

// Event data keys that are mapped to Vemetric fields or only describe the request.
const INTERNAL_KEYS = ['event_name', 'page_location', 'page_referrer', 'ip_override', 'user_agent', 'client_id',
  'user_id', 'engagement_time_msec', 'ga_session_id', 'ga_session_number', 'session_engaged'];

const ECOMMERCE_EVENTS = ['add_payment_info', 'add_shipping_info', 'add_to_cart', 'add_to_wishlist', 'begin_checkout',
  'purchase', 'refund', 'remove_from_cart', 'select_item', 'select_promotion', 'view_cart', 'view_item',
  'view_item_list', 'view_promotion'];
const TRANSACTION_KEYS = ['transaction_id', 'tax', 'shipping', 'coupon', 'affiliation'];
const SINGLE_ITEM_KEYS = ['item_id', 'item_name', 'item_brand', 'item_category', 'item_variant', 'price', 'quantity'];

const eventData = getAllEventData();

/* ---------- helpers ---------- */

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value).trim() !== '';
}

function splitList(value) {
  if (getType(value) === 'array') return value.map(str).filter(isSet);
  return str(value).split(',')
    .map(function (s) { return s.trim(); })
    .filter(function (s) { return s !== ''; });
}

// Values from variables keep their type.
function tableToObject(rows) {
  const result = {};
  (rows || []).forEach(function (row) {
    const key = str(row.key).trim();
    if (key === '') return;
    result[key] = row.value === undefined || row.value === null ? '' : row.value;
  });
  return result;
}

function hasKeys(obj) {
  return Object.keys(obj).length > 0;
}

function isInternalKey(key) {
  return INTERNAL_KEYS.indexOf(key) >= 0 || key.indexOf('x-') === 0 || key.indexOf('x_') === 0;
}

// Empty field: user_id of the event, if any.
function identifier(fieldValue) {
  return str(isSet(fieldValue) ? fieldValue : eventData.user_id).trim();
}

// Vemetric validates url as URL; other values would reject the whole request.
function pageUrl() {
  const url = str(eventData.page_location).trim();
  return url.indexOf('https://') === 0 || url.indexOf('http://') === 0 ? url : '';
}

function userData(prefix) {
  const result = {};
  const set = tableToObject(data[prefix + 'Set']);
  const setOnce = tableToObject(data[prefix + 'SetOnce']);
  const unset = splitList(data[prefix + 'Unset']);
  if (hasKeys(set)) result.set = set;
  if (hasKeys(setOnce)) result.setOnce = setOnce;
  if (unset.length > 0) result.unset = unset;
  return result;
}

/* ---------- track ---------- */

function sourceEventName() {
  return str(eventData.event_name).trim();
}

function eventName() {
  const name = isSet(data.eventName) ? str(data.eventName).trim() : sourceEventName();
  return name === 'page_view' ? '$$pageView' : name;
}

function isEcommerceEvent() {
  return data.ecommerceEnabled !== false && ECOMMERCE_EVENTS.indexOf(sourceEventName()) >= 0;
}

function copyDefined(target, source, keys) {
  keys.forEach(function (key) {
    const value = source[key];
    if (value !== undefined && value !== null && value !== '') target[key] = value;
  });
}

// Flat summary instead of the items array, which is hard to filter by in Vemetric.
function addItemSummary(props) {
  const items = eventData.items;
  if (getType(items) !== 'array' || items.length === 0) return;
  const ids = [];
  const names = [];
  let count = 0;
  items.forEach(function (item) {
    if (getType(item) !== 'object') return;
    if (isSet(item.item_id)) ids.push(str(item.item_id));
    if (isSet(item.item_name)) names.push(str(item.item_name));
    const quantity = makeNumber(item.quantity);
    count += getType(quantity) === 'number' && quantity === quantity ? quantity : 1;
  });
  if (ids.length > 0) props.item_ids = ids.join(',');
  if (names.length > 0) props.item_names = names.join(',');
  props.item_count = count;
  if (items.length === 1 && getType(items[0]) === 'object') copyDefined(props, items[0], SINGLE_ITEM_KEYS);
}

function customData() {
  const props = {};
  const mode = data.paramsMode;
  if (mode === 'all') {
    const excluded = splitList(data.paramsExcluded);
    Object.keys(eventData).forEach(function (key) {
      if (isInternalKey(key) || excluded.indexOf(key) >= 0) return;
      if (key === 'items' && isEcommerceEvent()) return;
      const value = eventData[key];
      if (value !== undefined && value !== null) props[key] = value;
    });
  } else if (mode === 'list') {
    splitList(data.paramsIncluded).forEach(function (key) {
      const value = eventData[key];
      if (value !== undefined && value !== null) props[key] = value;
    });
  }
  if (isEcommerceEvent()) {
    copyDefined(props, eventData, ['value', 'currency']);
    addItemSummary(props);
    const name = sourceEventName();
    if (name === 'purchase' || name === 'refund') copyDefined(props, eventData, TRANSACTION_KEYS);
  }
  const extra = tableToObject(data.eventProperties);
  Object.keys(extra).forEach(function (key) { props[key] = extra[key]; });
  return props;
}

/* ---------- requests ---------- */

function buildRequest() {
  const action = data.action || 'track';

  if (action === 'track') {
    const name = eventName();
    if (name === '') return { error: 'event name is missing' };
    const url = pageUrl();
    if (name === '$$pageView' && url === '') return { error: 'pageview without page_location' };
    const payload = { name: name };
    if (url !== '') payload.url = url;
    // A user identifier makes it a backend request: the event belongs to that user (created if new).
    if (data.userMode === 'identified') {
      const id = identifier(data.trackIdentifier);
      if (id === '') return { error: 'user identifier is missing' };
      payload.userIdentifier = id;
    }
    const props = customData();
    if (hasKeys(props)) payload.customData = props;
    const user = userData('track');
    if (hasKeys(user)) payload.userData = user;
    return { path: '/e', payload: payload };
  }

  if (action === 'identify' || action === 'update') {
    const id = identifier(data.identifier);
    if (id === '') return { error: 'user identifier is missing' };
    const payload = {};
    if (isSet(data.displayName)) payload.displayName = str(data.displayName).trim();
    if (isSet(data.avatarUrl)) payload.avatarUrl = str(data.avatarUrl).trim();
    const user = userData('user');
    if (hasKeys(user)) payload.data = user;
    if (action === 'identify') {
      // Anonymous visitor of IP address and user agent becomes this user, with its earlier events.
      payload.identifier = id;
      return { path: '/i', payload: payload };
    }
    payload.userIdentifier = id;
    return { path: '/u', payload: payload };
  }

  return { error: 'unknown action ' + action };
}

function requestHeaders() {
  const headers = {
    'content-type': 'application/json',
    'Token': str(data.token).trim(),
    // The cookie of the Vemetric hub domain is not available here.
    'Allow-Cookies': 'false',
    'V-SDK': 'gtm-server'
  };
  // IP address and user agent of the visitor: Vemetric derives geo, device and the same cookieless
  // user and session as for browser events from them.
  if (data.forwardClient !== false) {
    const ip = str(eventData.ip_override || getRemoteAddress()).trim();
    const ua = str(eventData.user_agent || getRequestHeader('user-agent')).trim();
    if (ip !== '') headers['x-client-ip'] = ip;
    if (ua !== '') headers['user-agent'] = ua;
    if (isSet(eventData.page_referrer)) headers['v-referrer'] = str(eventData.page_referrer).trim();
  }
  return headers;
}

function hubUrl(path) {
  const base = isSet(data.host) ? str(data.host).trim() : DEFAULT_HOST;
  return (base.charAt(base.length - 1) === '/' ? base.slice(0, -1) : base) + path;
}

function log(msg, value) {
  if (value === undefined) {
    logToConsole('[Vemetric tag] ' + msg);
  } else {
    logToConsole('[Vemetric tag] ' + msg, value);
  }
}

const request = isSet(data.token) ? buildRequest() : { error: 'project token is missing' };

if (request.error) {
  log('ERROR: request not sent: ' + request.error);
  data.gtmOnFailure();
} else {
  sendHttpRequest(hubUrl(request.path), function (statusCode, headers, responseBody) {
    if (statusCode >= 200 && statusCode < 300) {
      data.gtmOnSuccess();
    } else {
      log('ERROR: Vemetric responded with status ' + statusCode, responseBody);
      data.gtmOnFailure();
    }
  }, {
    headers: requestHeaders(),
    method: 'POST',
    timeout: makeNumber(data.timeout) || 2000
  }, JSON.stringify(request.payload));
}


___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "read_event_data",
        "versionId": "1"
      },
      "param": [
        {
          "key": "eventDataAccess",
          "value": {
            "type": 1,
            "string": "any"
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
        "publicId": "send_http",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedUrls",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://hub.vemetric.com/*"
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
        "publicId": "read_request",
        "versionId": "1"
      },
      "param": [
        {
          "key": "headerWhitelist",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "headerName"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "user-agent"
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "headerName"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "forwarded"
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "headerName"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "x-forwarded-for"
                  }
                ]
              }
            ]
          }
        },
        {
          "key": "headersAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "remoteAddressAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "requestAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "headerAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "queryParameterAccess",
          "value": {
            "type": 1,
            "string": "any"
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
- name: Page view is sent as pageview with visitor IP, user agent and referrer
  code: |-
    runCode(mockData);

    assertThat(requests.length).isEqualTo(1);
    assertThat(requests[0].url).isEqualTo('https://hub.vemetric.com/e');
    assertThat(requests[0].options.method).isEqualTo('POST');
    assertThat(requests[0].options.headers).isEqualTo({
      'content-type': 'application/json',
      'Token': 'token-1',
      'Allow-Cookies': 'false',
      'V-SDK': 'gtm-server',
      'x-client-ip': '203.0.113.7',
      'user-agent': 'Mozilla/5.0 Test',
      'v-referrer': 'https://google.com/'
    });
    assertThat(requests[0].body).isEqualTo({name: '$$pageView', url: 'https://shop.example/p?x=1'});
    assertApi('gtmOnSuccess').wasCalled();
- name: IP and user agent fall back to request, forwarding can be switched off
  code: |-
    eventData.ip_override = undefined;
    eventData.user_agent = undefined;
    runCode(mockData);
    mockData.forwardClient = false;
    runCode(mockData);

    assertThat(requests[0].options.headers['x-client-ip']).isEqualTo('198.51.100.1');
    assertThat(requests[0].options.headers['user-agent']).isEqualTo('Request UA');
    assertThat(requests[1].options.headers['x-client-ip']).isEqualTo(undefined);
    assertThat(requests[1].options.headers['user-agent']).isEqualTo(undefined);
    assertThat(requests[1].options.headers['v-referrer']).isEqualTo(undefined);
- name: Pageview without valid page_location fails
  code: |-
    eventData.page_location = 'not a url';

    runCode(mockData);

    assertThat(requests.length).isEqualTo(0);
    assertApi('gtmOnFailure').wasCalled();
- name: Event with all parameters, exclusions, additional data and user data
  code: |-
    eventData.event_name = 'sign_up';
    eventData.method = 'Google';
    eventData.debug_mode = true;
    eventData.user_id = 'u-1';
    eventData['x-ga-measurement_id'] = 'G-1';
    mockData.paramsMode = 'all';
    mockData.paramsExcluded = 'debug_mode, page_title';
    mockData.eventProperties = [{key: 'plan', value: 'pro'}, {key: 'method', value: 'Mail'}];
    mockData.trackSet = [{key: 'plan', value: 'pro'}];
    mockData.trackUnset = 'trial, coupon';

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({name: 'sign_up', url: 'https://shop.example/p?x=1',
      customData: {language: 'de-de', method: 'Mail', plan: 'pro'},
      userData: {set: {plan: 'pro'}, unset: ['trial', 'coupon']}});
- name: Own event name and selected parameters
  code: |-
    eventData.coupon = 'XMAS';
    mockData.eventName = 'Signup';
    mockData.paramsMode = 'list';
    mockData.paramsIncluded = 'coupon, missing';

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({name: 'Signup', url: 'https://shop.example/p?x=1',
      customData: {coupon: 'XMAS'}});
- name: Identified user from event or field
  code: |-
    eventData.event_name = 'login';
    eventData.user_id = 'u-1';
    mockData.userMode = 'identified';
    runCode(mockData);
    mockData.trackIdentifier = ' u-2 ';
    runCode(mockData);
    eventData.user_id = undefined;
    mockData.trackIdentifier = '';
    runCode(mockData);

    assertThat(requests.length).isEqualTo(2);
    assertThat(requests[0].body).isEqualTo({name: 'login', url: 'https://shop.example/p?x=1', userIdentifier: 'u-1'});
    assertThat(requests[0].options.headers['x-client-ip']).isEqualTo('203.0.113.7');
    assertThat(requests[1].body.userIdentifier).isEqualTo('u-2');
    assertApi('gtmOnFailure').wasCalled();
- name: Purchase with transaction data and item summary
  code: |-
    eventData.event_name = 'purchase';
    eventData.value = 59.97;
    eventData.currency = 'EUR';
    eventData.transaction_id = 'T-1';
    eventData.tax = 9.58;
    eventData.coupon = '';
    eventData.items = [
      {item_id: 'SKU1', item_name: 'Shirt', price: 19.99, quantity: 2},
      {item_id: 'SKU2', item_name: 'Cap', price: 19.99}
    ];

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({name: 'purchase', url: 'https://shop.example/p?x=1', customData: {
      value: 59.97, currency: 'EUR', item_ids: 'SKU1,SKU2', item_names: 'Shirt,Cap', item_count: 3,
      transaction_id: 'T-1', tax: 9.58}});
- name: Single item fields and conversion switched off
  code: |-
    eventData.event_name = 'add_to_cart';
    eventData.value = 19.99;
    eventData.items = [{item_id: 'SKU1', item_name: 'Shirt', item_brand: 'Acme', price: 19.99}];
    runCode(mockData);
    mockData.ecommerceEnabled = false;
    runCode(mockData);

    assertThat(requests[0].body.customData).isEqualTo({value: 19.99, item_ids: 'SKU1', item_names: 'Shirt',
      item_count: 1, item_id: 'SKU1', item_name: 'Shirt', item_brand: 'Acme', price: 19.99});
    assertThat(requests[1].body.customData).isEqualTo(undefined);
- name: Identify sends identifier with visitor IP and user agent
  code: |-
    mockData.action = 'identify';
    eventData.user_id = 'u-1';
    mockData.displayName = 'Max';
    mockData.userSetOnce = [{key: 'first_seen', value: '2026-12-07'}];

    runCode(mockData);

    assertThat(requests[0].url).isEqualTo('https://hub.vemetric.com/i');
    assertThat(requests[0].options.headers['x-client-ip']).isEqualTo('203.0.113.7');
    assertThat(requests[0].body).isEqualTo({identifier: 'u-1', displayName: 'Max',
      data: {setOnce: {first_seen: '2026-12-07'}}});
- name: Update user uses backend identifier
  code: |-
    mockData.action = 'update';
    mockData.identifier = 'u-2';
    mockData.avatarUrl = 'https://example.com/a.png';
    mockData.userSet = [{key: 'orders', value: 3}];

    runCode(mockData);

    assertThat(requests[0].url).isEqualTo('https://hub.vemetric.com/u');
    assertThat(requests[0].body).isEqualTo({avatarUrl: 'https://example.com/a.png', data: {set: {orders: 3}},
      userIdentifier: 'u-2'});
- name: Identify and update without identifier fail
  code: |-
    mockData.action = 'identify';
    runCode(mockData);
    mockData.action = 'update';
    runCode(mockData);

    assertThat(requests.length).isEqualTo(0);
    assertApi('gtmOnSuccess').wasNotCalled();
- name: Own hub URL
  code: |-
    mockData.host = ' https://hub.example.com/ ';

    runCode(mockData);

    assertThat(requests[0].url).isEqualTo('https://hub.example.com/e');
- name: Error status and missing token call gtmOnFailure
  code: |-
    responseStatus = 401;
    runCode(mockData);
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();

    responseStatus = 200;
    mockData.token = '';
    runCode(mockData);
    assertThat(requests.length).isEqualTo(1);
setup: |-
  const JSON = require('JSON');

  let requests = [];
  let responseStatus = 200;

  const eventData = {
    event_name: 'page_view',
    page_location: 'https://shop.example/p?x=1',
    page_title: 'Product',
    page_referrer: 'https://google.com/',
    ip_override: '203.0.113.7',
    user_agent: 'Mozilla/5.0 Test',
    client_id: '123.456',
    language: 'de-de'
  };

  const mockData = {
    token: 'token-1',
    forwardClient: true,
    action: 'track',
    userMode: 'anonymous',
    paramsMode: 'none',
    ecommerceEnabled: true
  };

  mock('getAllEventData', function () {
    return eventData;
  });

  mock('getRemoteAddress', function () {
    return '198.51.100.1';
  });

  mock('getRequestHeader', function (name) {
    return name === 'user-agent' ? 'Request UA' : undefined;
  });

  mock('sendHttpRequest', function (url, callback, options, body) {
    requests.push({url: url, options: options, body: JSON.parse(body)});
    callback(responseStatus, {}, '{}');
  });


___NOTES___

Created on 07.12.2026, 23:52:37
