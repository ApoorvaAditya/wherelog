/// <reference path="../pb_data/types.d.ts" />

// Wherelog's marks: one row per person and place. The app pushes whole
// rows and keeps the one changed last (`changed_at`), so a clear is a row
// with `removed` set rather than a delete.
migrate(
  (app) => {
    const users = app.findCollectionByNameOrId("users");
    const owner = "@request.auth.id != '' && user = @request.auth.id";
    const collection = new Collection({
      type: "base",
      name: "visits",
      listRule: owner,
      viewRule: owner,
      createRule: "@request.auth.id != '' && @request.body.user = @request.auth.id",
      updateRule:
        owner +
        " && (@request.body.user:isset = false || @request.body.user = @request.auth.id)",
      deleteRule: owner,
      fields: [
        {
          type: "relation",
          name: "user",
          required: true,
          collectionId: users.id,
          maxSelect: 1,
          cascadeDelete: true,
        },
        { type: "text", name: "uid", required: true, max: 64 },
        { type: "text", name: "place", required: true, max: 128 },
        { type: "text", name: "level", required: true, max: 32 },
        { type: "text", name: "source", required: true, max: 32 },
        { type: "text", name: "date", max: 10 },
        { type: "text", name: "changed_at", required: true, max: 40 },
        { type: "bool", name: "removed" },
        { type: "autodate", name: "created", onCreate: true },
        { type: "autodate", name: "updated", onCreate: true, onUpdate: true },
      ],
      indexes: [
        "CREATE UNIQUE INDEX idx_visits_user_place ON visits (user, place)",
      ],
    });
    app.save(collection);
  },
  (app) => {
    app.delete(app.findCollectionByNameOrId("visits"));
  },
);
