import type { Metadata } from "next";
import Link from "next/link";
import { PolicyArticle } from "../policy-article";

export const metadata: Metadata = {
  title: "Terms of service",
  description: "Terms for using the Remy’a Apps website and desktop apps.",
};

export default function Terms() {
  return (
    <PolicyArticle>
      <h1>Terms of service</h1>
      <p>
        These terms cover the Remy&apos;a Apps website and its optional Google
        account connection.
      </p>

      <h2>Desktop software</h2>
      <p>
        Each Remy&apos;a app is distributed under the license included with that
        app. The license in its project repository describes the terms for
        using, copying or modifying the software.
      </p>

      <h2>Google account connection</h2>
      <p>
        The connection is optional. You can choose what to authorize in your
        Google account and disconnect at any time in Bar Settings. Use the
        connection only with an account and data you are authorized to access.
        Google services are subject to{" "}
        <a href="https://policies.google.com/terms">Google&apos;s terms</a>.
        See the <Link href="/privacy">Privacy policy</Link> for how Remy&apos;a Apps
        handles Google account information.
      </p>

      <h2>Availability</h2>
      <p>
        Preview features may change or be withdrawn. Google account features
        depend on Google&apos;s services and the permissions you grant.
      </p>

      <h2>Contact</h2>
      <p>Questions about these terms can be sent to <a href="mailto:me@remya.top">me@remya.top</a>.</p>
    </PolicyArticle>
  );
}
