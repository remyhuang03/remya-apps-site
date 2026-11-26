import type { Metadata } from "next";
import { PolicyArticle } from "../policy-article";

export const metadata: Metadata = {
  title: "Privacy policy",
  description: "How Remy’a Apps handles information from your Google account.",
};

export default function Privacy() {
  return (
    <PolicyArticle>
      <h1>Privacy policy</h1>
      <p>
        This policy covers the Remy&apos;a Apps website and the optional Google
        account connection in Remy&apos;a desktop apps.
      </p>

      <h2>Google account information</h2>
      <p>
        Connecting a Google account is optional. Remy&apos;a Core opens
        Google&apos;s consent page in your browser. Core uses your Google account
        identifier to recognize the connected account and your email address
        to show which account is connected. If you enable profile picture sync,
        Core also reads your Google profile picture and caches it on your
        computer for use as your local account picture.
      </p>

      <h2>Google Calendar</h2>
      <p>
        When you connect Calendar in Bar Settings, Core requests{" "}
        <code>calendar.readonly</code>. It reads the calendar list and colors
        to show the calendar picker and color-code the agenda. It reads event
        titles, dates and times, locations, descriptions, meeting and event
        links, and your response status to show the agenda, mark dates with
        events, and provide shortcuts to meetings and the original events.
        Core reads recurring event instances as well as individual events.
      </p>
      <p>
        Calendar access is read-only. To create or edit events, Bar opens Google
        Calendar in your browser. Core caches calendars, events and sync tokens
        in an account-specific directory on your computer so Bar can show the
        agenda offline and refresh it incrementally.
      </p>

      <h2>Google Tasks</h2>
      <p>
        Builds that include the optional Google Tasks integration request{" "}
        <code>tasks</code> when you connect from Tasks settings. This allows
        Bar to display task lists, titles, notes, due dates and completion
        status and to sync changes you make to tasks and lists, including
        creating, editing, completing, moving and deleting them. Bar keeps a
        local account-specific cache, drafts and pending changes so you can
        continue to work offline and sync changes when connected.
      </p>

      <h2>Storage and sharing</h2>
      <p>
        Your desktop communicates directly with Google over HTTPS. Core stores
        the refresh token, account identifier, email address and granted
        permissions in your operating system&apos;s keyring. Bar gets connection
        status and the data it needs to display the features you authorize
        from Core on the same computer. Core keeps the refresh token within
        its local OAuth service.
      </p>
      <p>
        Remy&apos;a Apps does not send Google account, Calendar or Tasks data to
        this website or to Remy&apos;a servers. We do not sell this data, use it
        for advertising or share it with advertisers or data brokers, and we do
        not use Google Workspace API data to develop, improve or train
        generalized or non-personalized AI or machine-learning models.
        Remy&apos;a Apps&apos; use of information received from Google APIs
        adheres to the <a href="https://developers.google.com/terms/api-services-user-data-policy">
          Google API Services User Data Policy
        </a>, including its Limited Use requirements.
      </p>

      <h2>Data protection and security</h2>
      <p>
        Security procedures and technical safeguards are in place to protect the
        confidentiality and integrity of your Google user data:
      </p>
      <ul>
        <li>
          <strong>Encryption in transit:</strong> All communication between
          your desktop and Google OAuth, OpenID Connect, Calendar and Tasks APIs
          is encrypted using HTTPS/TLS directly to fixed Google endpoints,
          without passing through Remy&apos;a Apps servers.
        </li>
        <li>
          <strong>OAuth authorization safeguards:</strong> Desktop sign-in uses
          a temporary local loopback callback (<code>127.0.0.1</code>), a
          cryptographically random <code>state</code> parameter, PKCE (
          <code>S256</code>) and OpenID Connect <code>nonce</code> and ID token
          verification to protect the authorization flow.
        </li>
        <li>
          <strong>Encrypted credential storage and token handling:</strong>{" "}
          OAuth refresh tokens, account identifiers, email addresses and granted
          scopes are stored in your operating system&apos;s encrypted Secret
          Service keyring (<code>libsecret</code>). Short-lived access tokens
          are held only in memory and are cleared when an authorization grant is
          replaced or disconnected. Tokens are never written to settings files,
          exposed in API responses or D-Bus signals, or recorded in logs.
        </li>
        <li>
          <strong>Local cache isolation and access control:</strong> Offline
          caches for Calendar snapshots, profile pictures and Tasks are stored
          in private, user-only directories (<code>0700</code> permissions)
          separated by OAuth client and Google account identifier. Because
          Remy&apos;a Apps runs locally on your device with no backend servers
          storing your Google data, Remy&apos;a Apps developers and third
          parties have no access to your sensitive Google user data.
        </li>
      </ul>

      <h2>Disconnecting and deleting local data</h2>
      <p>
        In <strong>Bar Settings → Account</strong>, choose{" "}
        <strong>Disconnect</strong> to revoke the shared Google authorization
        and remove the connection from your keyring. Core clears its local
        Calendar and profile picture caches when it can write to their storage.
        Bar may keep local Tasks data and pending edits. You can discard pending
        changes when disconnecting, or remove local Tasks files from{" "}
        <code>remya/bar/tasks</code> in your XDG state directory while Bar
        is closed. Disconnecting does not delete events or tasks in Google.
      </p>
      <p>
        You can also revoke access in your{" "}
        <a href="https://myaccount.google.com/connections">
          Google Account connections
        </a>. To remove the local connection and caches, use Bar&apos;s
        Disconnect action. Contact us for help with data deletion or
        questions about this policy.
      </p>

      <h2>Website and support</h2>
      <p>
        The website does not have accounts, analytics scripts or tracking
        cookies. Your browser stores your theme preference locally. Website
        infrastructure may process ordinary request details, such as IP addresses,
        to deliver and protect the site. When you email
        support, we use the information you send to respond to your request.
      </p>
      <p>
        We will update this policy when our data practices change. If a feature
        needs new Google permissions, Bar will ask you to authorize them.
      </p>
      <p>
        For privacy questions, contact <a href="mailto:me@remya.top">me@remya.top</a>.
      </p>
    </PolicyArticle>
  );
}
