# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2025_04_29_012147) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "annonces", force: :cascade do |t|
    t.string "titre"
    t.string "description"
    t.decimal "prix"
    t.string "etat"
    t.integer "user_id", null: false
    t.integer "categorie_id", null: false
    t.integer "ville_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["categorie_id"], name: "index_annonces_on_categorie_id"
    t.index ["user_id"], name: "index_annonces_on_user_id"
    t.index ["ville_id"], name: "index_annonces_on_ville_id"
  end

  create_table "categories", force: :cascade do |t|
    t.string "nom"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "description"
  end

  create_table "commentaires", force: :cascade do |t|
    t.decimal "note"
    t.string "contenu"
    t.integer "user_id", null: false
    t.integer "annonce_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["annonce_id"], name: "index_commentaires_on_annonce_id"
    t.index ["user_id"], name: "index_commentaires_on_user_id"
  end

  create_table "favoris", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "annonce_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["annonce_id"], name: "index_favoris_on_annonce_id"
    t.index ["user_id"], name: "index_favoris_on_user_id"
  end

  create_table "images", force: :cascade do |t|
    t.string "url"
    t.integer "annonce_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["annonce_id"], name: "index_images_on_annonce_id"
  end

  create_table "messages", force: :cascade do |t|
    t.string "contenu"
    t.datetime "date_envoi"
    t.integer "expediteur_id", null: false
    t.integer "destinateur_id", null: false
    t.integer "annonce_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["annonce_id"], name: "index_messages_on_annonce_id"
    t.index ["destinateur_id"], name: "index_messages_on_destinateur_id"
    t.index ["expediteur_id"], name: "index_messages_on_expediteur_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.string "item_type", null: false
    t.integer "item_id", null: false
    t.integer "user_id", null: false
    t.boolean "viewed", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["item_type", "item_id"], name: "index_notifications_on_item"
    t.index ["user_id"], name: "index_notifications_on_user_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.string "token"
    t.string "ip_address"
    t.string "user_agent"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "nom"
    t.string "email"
    t.string "password_digest"
    t.string "telephone"
    t.string "type_user"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "password_reset_token"
  end

  create_table "villes", force: :cascade do |t|
    t.string "nom"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "annonces", "categories", column: "categorie_id"
  add_foreign_key "annonces", "users"
  add_foreign_key "annonces", "villes"
  add_foreign_key "commentaires", "annonces"
  add_foreign_key "commentaires", "users"
  add_foreign_key "favoris", "annonces"
  add_foreign_key "favoris", "users"
  add_foreign_key "images", "annonces"
  add_foreign_key "messages", "annonces"
  add_foreign_key "messages", "destinateurs"
  add_foreign_key "messages", "expediteurs"
  add_foreign_key "notifications", "users"
  add_foreign_key "sessions", "users"
end
