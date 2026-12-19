using UnityEngine;
using System;

namespace GroznyRP
{
    public class GroznyRPLauncherBridge : MonoBehaviour
    {
        public static string LaunchToken { get; private set; }

        private void Awake()
        {
            DontDestroyOnLoad(gameObject);

            Application.deepLinkActivated += OnDeepLink;

            if (!string.IsNullOrEmpty(Application.absoluteURL))
                OnDeepLink(Application.absoluteURL);
        }

        private void OnDestroy()
        {
            Application.deepLinkActivated -= OnDeepLink;
        }

        private void OnDeepLink(string url)
        {
            if (!Uri.TryCreate(url, UriKind.Absolute, out Uri uri))
                return;

            if (uri.Scheme != "groznyrp" || uri.Host != "play")
                return;

            LaunchToken = null;

            foreach (string item in uri.Query.TrimStart('?').Split('&'))
            {
                string[] pair = item.Split(new char[] { '=' }, 2);

                if (pair.Length == 2 && pair[0] == "token")
                {
                    LaunchToken = Uri.UnescapeDataString(pair[1]);
                    break;
                }
            }

            Debug.Log("GROZNY RP launch link received.");
        }
    }
}
