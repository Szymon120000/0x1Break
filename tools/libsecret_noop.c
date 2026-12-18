/* No-op libsecret shim for 0x1Break installer. Prevents Apple ID password persistence. */
#include <stdint.h>
static long ox1break_dummy_schema = 1;
long secret_attributes_build(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_attributes_buildv(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_backend_get(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_backend_get_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_backend_get_type(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_create(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_create_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_create_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_delete(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_delete_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_delete_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_for_alias(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_for_alias_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_for_alias_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_get_created(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_get_flags(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_get_items(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_get_label(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_get_locked(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_get_modified(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_get_service(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_get_type(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_load_items(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_load_items_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_load_items_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_new_for_dbus_path(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_new_for_dbus_path_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_new_for_dbus_path_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_refresh(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_search(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_search_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_search_for_dbus_paths(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_search_for_dbus_paths_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_search_for_dbus_paths_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_search_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_set_label(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_set_label_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_collection_set_label_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_get_schema(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_create(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_create_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_create_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_delete(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_delete_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_delete_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_get_attributes(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_get_created(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_get_flags(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_get_label(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_get_locked(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_get_modified(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_get_schema_name(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_get_secret(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_get_service(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_get_type(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_load_secret(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_load_secret_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_load_secret_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_load_secrets(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_load_secrets_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_load_secrets_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_new_for_dbus_path(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_new_for_dbus_path_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_new_for_dbus_path_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_refresh(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_set_attributes(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_set_attributes_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_set_attributes_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_set_label(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_set_label_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_set_label_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_set_secret(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_set_secret_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_item_set_secret_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_password_clear(long a, long b, long c, long d, long e, long f){ return 1; }
long secret_password_clear_finish(long a, long b, long c, long d, long e, long f){ return 1; }
long secret_password_clear_sync(long a, long b, long c, long d, long e, long f){ return 1; }
long secret_password_clearv(long a, long b, long c, long d, long e, long f){ return 1; }
long secret_password_clearv_sync(long a, long b, long c, long d, long e, long f){ return 1; }
long secret_password_free(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_password_lookup(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_lookup_binary_finish(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_lookup_binary_sync(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_lookup_finish(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_lookup_nonpageable_finish(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_lookup_nonpageable_sync(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_lookup_sync(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_lookupv(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_lookupv_binary_sync(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_lookupv_nonpageable_sync(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_lookupv_sync(long a, long b, long c, long d, long e, long f){ return 0; }
long secret_password_search(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_password_search_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_password_search_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_password_searchv(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_password_searchv_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_password_store(long a, long b, long c, long d, long e, long f, long g, long h){ return 1; }
long secret_password_store_binary(long a, long b, long c, long d, long e, long f, long g, long h){ return 1; }
long secret_password_store_binary_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 1; }
long secret_password_store_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 1; }
long secret_password_store_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 1; }
long secret_password_storev(long a, long b, long c, long d, long e, long f, long g, long h){ return 1; }
long secret_password_storev_binary(long a, long b, long c, long d, long e, long f, long g, long h){ return 1; }
long secret_password_storev_binary_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 1; }
long secret_password_storev_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 1; }
long secret_password_wipe(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_prompt_get_type(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_prompt_perform(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_prompt_perform_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_prompt_perform_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_prompt_run(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_retrievable_get_attributes(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_retrievable_get_created(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_retrievable_get_label(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_retrievable_get_modified(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_retrievable_get_type(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_retrievable_retrieve_secret(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_retrievable_retrieve_secret_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_retrievable_retrieve_secret_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_schema_attribute_get_type(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_schema_get_type(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_schema_new(long a, long b, long c, long d){ return (long)&ox1break_dummy_schema; }
long secret_schema_newv(long a, long b, long c){ return (long)&ox1break_dummy_schema; }
long secret_schema_ref(long a, long b, long c, long d){ return a; }
long secret_schema_unref(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_clear(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_clear_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_clear_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_create_collection_dbus_path(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_create_collection_dbus_path_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_create_collection_dbus_path_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_create_item_dbus_path(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_create_item_dbus_path_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_create_item_dbus_path_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_decode_dbus_secret(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_delete_item_dbus_path(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_delete_item_dbus_path_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_delete_item_dbus_path_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_disconnect(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_encode_dbus_secret(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_ensure_session(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_ensure_session_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_ensure_session_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_collection_gtype(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_collections(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_flags(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_item_gtype(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_secret_for_dbus_path(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_secret_for_dbus_path_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_secret_for_dbus_path_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_secrets_for_dbus_paths(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_secrets_for_dbus_paths_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_secrets_for_dbus_paths_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_session_algorithms(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_session_dbus_path(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_get_type(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_load_collections(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_load_collections_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_load_collections_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_lock(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_lock_dbus_paths(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_lock_dbus_paths_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_lock_dbus_paths_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_lock_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_lock_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_lookup(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_lookup_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_lookup_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_open(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_open_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_open_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_prompt(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_prompt_at_dbus_path(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_prompt_at_dbus_path_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_prompt_at_dbus_path_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_prompt_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_prompt_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_read_alias_dbus_path(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_read_alias_dbus_path_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_read_alias_dbus_path_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_search(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_search_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_search_for_dbus_paths(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_search_for_dbus_paths_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_search_for_dbus_paths_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_search_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_set_alias(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_set_alias_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_set_alias_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_set_alias_to_dbus_path(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_set_alias_to_dbus_path_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_set_alias_to_dbus_path_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_store(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_store_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_store_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_unlock(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_unlock_dbus_paths(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_unlock_dbus_paths_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_unlock_dbus_paths_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_unlock_finish(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_service_unlock_sync(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_value_get(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_value_get_content_type(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_value_get_text(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_value_get_type(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_value_new(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_value_new_full(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_value_ref(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_value_unref(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
long secret_value_unref_to_password(long a, long b, long c, long d, long e, long f, long g, long h){ return 0; }
