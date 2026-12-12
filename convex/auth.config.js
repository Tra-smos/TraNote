// IMPORTANT: Replace the Clerk domain below with YOUR OWN Clerk instance domain.
// Find it in the Clerk Dashboard -> your application -> API Keys -> "Clerk Domain"
// (it looks like: https://<your-app>.clerk.accounts.dev).
// The domain shipped here belongs to the original template author and will NOT
// work with your own Clerk/Convex setup until you replace it.
export default {
  providers: [
    {
      domain: "https://fitting-mastodon-90.clerk.accounts.dev",
      applicationID: "convex",
    },
  ],
};
