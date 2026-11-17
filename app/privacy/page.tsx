import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Privacy policy",
  description: "How Remy’a Apps handles information from your Google account.",
};

export default function Privacy() {
  return (
    <article className="policy">
      <h1>Privacy policy</h1>
      <p>
        This policy covers the Remy&apos;a Apps website and the optional Google
        account connection in Remy&apos;a desktop apps.
      </p>

      <h2>Google account information</h2>
      <p>
        When you connect a Google account, Remy&apos;a Core opens Google&apos;s
        consent page in your browser. Core uses your Google account identifier
        to recognize the connected account and your email address to show which
        account is connected. The connection works directly between your
        computer and Google.
      </p>

      <h2>Google Calendar and Tasks</h2>
      <p>
        Calendar and Tasks features are in development. In the account
        connection preview, authorized testers may be asked to grant read and
        write permissions to test the consent flow. The preview does not read
        or modify calendar events or tasks. The intended features are viewing
        calendar events and tasks in Bar and applying edits you make there.
      </p>

      <h2>Storage and sharing</h2>
      <p>
        Core saves the Google refresh token, account identifier, email address
        and granted permissions in your operating system&apos;s keyring. The
        information stays on your computer while the account is connected.
        Bar reads the email address and granted permissions from Core to show
        the connection status. Core keeps the refresh token within its local
        OAuth service.
        Remy&apos;a Apps does not upload it to this website or share it with
        advertisers or data brokers. Remy&apos;a Apps handles Google user data
        in accordance with the{" "}
        <a href="https://developers.google.com/terms/api-services-user-data-policy">
          Google API Services User Data Policy
        </a>, including its Limited Use requirements.
      </p>

      <h2>Disconnecting and deleting the connection</h2>
      <p>
        Open <strong>Bar Settings → Account</strong> and choose{" "}
        <strong>Disconnect</strong> to revoke the Remy&apos;a Apps authorization
        and remove the stored connection from your keyring. You can also revoke
        access in your{" "}
        <a href="https://myaccount.google.com/connections">
          Google Account connections
        </a>.
      </p>

      <h2>Website and support</h2>
      <p>
        The website does not have accounts, analytics scripts or tracking
        cookies. Website infrastructure may process ordinary request details,
        such as IP addresses, to deliver and protect the site. When you email
        support, we use the information you send to respond to your request.
      </p>
      <p>
        For privacy questions, contact <a href="mailto:me@remya.top">me@remya.top</a>.
      </p>
    </article>
  );
}
